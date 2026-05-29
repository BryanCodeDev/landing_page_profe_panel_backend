import express from 'express'
import cors from 'cors'
import dotenv from 'dotenv'
import helmet from 'helmet'
import rateLimit from 'express-rate-limit'
import swaggerUi from 'swagger-ui-express'
import { parse } from 'yaml'
import fs from 'fs'
import path from 'path'
import logger from './utils/logger.js'
import sequelize from './models/database.js'

dotenv.config()

import authRoutes from './routes/auth.js'
import fileRoutes from './routes/files.js'
import contentRoutes from './routes/content.js'

const app = express()
const PORT = process.env.PORT || 5000

app.use(helmet())
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173',
  credentials: true
}))
app.use(express.json({ limit: '50mb' }))
app.use(express.urlencoded({ extended: true, limit: '50mb' }))

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: process.env.NODE_ENV === 'development' ? 1000 : 100,
  message: { message: 'Too many requests from this IP' },
  handler: (req, res) => {
    logger.warn(`Rate limit exceeded for IP: ${req.ip}`)
    res.status(429).json({ message: 'Too many requests' })
  }
})
app.use(limiter)

try {
  const openapiPath = path.resolve('openapi.yaml')
  const openapiDoc = parse(fs.readFileSync(openapiPath, 'utf8'))
  app.use('/api/docs', swaggerUi.serve, swaggerUi.setup(openapiDoc))
} catch (e) {
  logger.warn('OpenAPI docs not available')
}

app.use('/api/auth', authRoutes)
app.use('/api/files', fileRoutes)
app.use('/api/content', contentRoutes)

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'Server is running' })
})

app.use((err, req, res, next) => {
  logger.error('Unhandled error:', err)
  res.status(500).json({ message: 'Internal server error' })
})

async function startServer() {
  try {
    await sequelize.authenticate()
    logger.info('Database connection established.')
    await sequelize.sync()
    logger.info('Database synchronized.')
    
    app.listen(PORT, () => {
      logger.info(`Server running on port ${PORT}`)
    })
  } catch (error) {
    logger.error('Unable to start server:', error)
    process.exit(1)
  }
}

startServer()