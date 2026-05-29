import { S3Client, DeleteObjectCommand, ListObjectsV2Command, GetObjectCommand } from '@aws-sdk/client-s3'
import { Upload } from '@aws-sdk/lib-storage'
import { getSignedUrl } from '@aws-sdk/s3-request-presigner'
import multer from 'multer'
import path from 'path'
import { v4 as uuidv4 } from 'uuid'

let s3Client = null
let BUCKET = null

const getS3Client = () => {
  if (!s3Client && process.env.AWS_REGION) {
    s3Client = new S3Client({
      region: process.env.AWS_REGION,
      credentials: {
        accessKeyId: process.env.AWS_ACCESS_KEY_ID,
        secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY
      }
    })
  }
  return s3Client
}

const getBucket = () => {
  return process.env.AWS_S3_BUCKET
}

const upload = multer({
  storage: multer.memoryStorage(),
  fileFilter: (req, file, cb) => {
    const allowedTypes = ['.xlsx', '.xls', '.docx', '.doc', '.pdf', '.png', '.jpg', '.jpeg']
    const ext = path.extname(file.originalname).toLowerCase()
    if (allowedTypes.includes(ext)) {
      cb(null, true)
    } else {
      cb(new Error('Invalid file type'), false)
    }
  },
  limits: { fileSize: 50 * 1024 * 1024 }
})

export const uploadFile = [
  upload.single('file'),
  async (req, res) => {
    if (!req.file) {
      return res.status(400).json({ message: 'No file uploaded' })
    }

    const client = getS3Client()
    if (!client) {
      return res.status(500).json({ message: 'AWS S3 not configured' })
    }

    const fileName = `${Date.now()}-${uuidv4()}-${req.file.originalname.replace(/\s+/g, '_')}`
    const folder = req.body.folder || 'general'
    const key = `${folder}/${fileName}`

    try {
      const parallelUploads3 = new Upload({
        client,
        params: {
          Bucket: getBucket(),
          Key: key,
          Body: req.file.buffer,
          ContentType: req.file.mimetype
        },
        leavePartsOnError: false
      })
      await parallelUploads3.done()

      const fileUrl = `https://${getBucket()}.s3.${process.env.AWS_REGION}.amazonaws.com/${key}`

      res.json({
        id: uuidv4(),
        originalName: req.file.originalname,
        fileName: req.file.originalname,
        fileUrl,
        fileSize: req.file.size,
        folder,
        uploadedAt: new Date().toISOString()
      })
    } catch (error) {
      res.status(500).json({ message: error.message })
    }
  }
]

export const deleteFile = async (req, res) => {
  const { fileKey } = req.params
  const client = getS3Client()
  
  if (!client) {
    return res.status(500).json({ message: 'AWS S3 not configured' })
  }
  
  await client.send(new DeleteObjectCommand({
    Bucket: getBucket(),
    Key: fileKey
  }))

  res.json({ message: 'File deleted successfully' })
}

export const listFiles = async (req, res) => {
  const { folder } = req.query
  const client = getS3Client()
  
  if (!client) {
    return res.status(500).json({ message: 'AWS S3 not configured' })
  }
  
  const prefix = folder ? `${folder}/` : ''
  
  const data = await client.send(new ListObjectsV2Command({
    Bucket: getBucket(),
    Prefix: prefix
  }))

  const files = data.Contents?.map(file => ({
    key: file.Key,
    size: file.Size,
    lastModified: file.LastModified
  })) || []

  res.json(files)
}

export const generatePresignedUrl = async (req, res) => {
  const { fileKey } = req.params
  const client = getS3Client()
  
  if (!client) {
    return res.status(500).json({ message: 'AWS S3 not configured' })
  }
  
  const command = new GetObjectCommand({
    Bucket: getBucket(),
    Key: fileKey
  })
  const url = await getSignedUrl(client, command, { expiresIn: 3600 })
  res.json({ url })
}