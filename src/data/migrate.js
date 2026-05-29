import { File, WindowsShortcut } from '../models/file.js'
import sequelize from '../models/database.js'
import logger from '../utils/logger.js'
import { excelModules } from '../data/excelContent.js'
import { wordModules } from '../data/wordContent.js'
import { windowsShortcuts } from '../data/windowsContent.js'

async function migrate() {
  try {
    await sequelize.authenticate()
    logger.info('Database connected')
    
    // Sync tables
    await sequelize.sync({ force: true })
    logger.info('Tables synchronized')
    
    // Seed excel files
    for (const module of excelModules) {
      for (const exercise of module.exercises) {
        await File.create({
          id: exercise.id,
          name: exercise.fileName,
          originalName: exercise.title,
          url: exercise.fileUrl,
          folder: module.id,
          fileType: exercise.fileName.split('.').pop(),
          size: parseInt(exercise.fileSize) || 0,
          slug: exercise.slug,
          description: exercise.description,
          level: exercise.level,
          skills: exercise.skills?.join(','),
        })
      }
    }
    logger.info(`Seeded ${excelModules.reduce((t, m) => t + m.exercises.length, 0)} Excel exercises`)
    
    // Seed word files
    for (const module of wordModules) {
      for (const exercise of module.exercises) {
        await File.create({
          id: exercise.id,
          name: exercise.fileName,
          originalName: exercise.title,
          url: exercise.fileUrl,
          folder: module.id,
          fileType: exercise.fileName.split('.').pop(),
          size: parseInt(exercise.fileSize) || 0,
          slug: exercise.slug,
          description: exercise.description,
          level: exercise.level,
          skills: exercise.skills?.join(','),
        })
      }
    }
    logger.info(`Seeded ${wordModules.reduce((t, m) => t + m.exercises.length, 0)} Word exercises`)
    
    // Seed windows shortcuts
    for (const category of windowsShortcuts) {
      for (let i = 0; i < category.shortcuts.length; i++) {
        const shortcut = category.shortcuts[i]
        await WindowsShortcut.create({
          categoryId: category.id,
          categoryTitle: category.title,
          keys: shortcut.keys,
          description: shortcut.description,
          sortOrder: i
        })
      }
    }
    logger.info(`Seeded Windows shortcuts`)
    
    logger.info('Migration completed successfully')
    process.exit(0)
  } catch (error) {
    logger.error('Migration failed:', error)
    process.exit(1)
  }
}

migrate()