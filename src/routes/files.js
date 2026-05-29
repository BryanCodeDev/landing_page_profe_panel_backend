import express from 'express'
import { File } from '../models/file.js'
import { Op } from 'sequelize'

const router = express.Router()

router.get('/', async (req, res) => {
  try {
    const { folder } = req.query
    const where = folder ? { folder: { [Op.startsWith]: folder } } : {}
    const files = await File.findAll({ where })
    
    const formattedFiles = files.map(f => ({
      key: f.url,
      fileName: f.name,
      size: f.size,
      folder: f.folder
    }))
    
    res.json(formattedFiles)
  } catch (error) {
    // Devolver vacío si hay error de BD
    res.json([])
  }
})

export default router