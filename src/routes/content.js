import express from 'express'
import { File, WindowsShortcut } from '../models/file.js'
import { Op } from 'sequelize'

const router = express.Router()

router.get('/:folder', async (req, res) => {
  const { folder } = req.params
  try {
    if (folder === 'windows') {
      const dbShortcuts = await WindowsShortcut.findAll({ order: [['sort_order', 'ASC']] })
      if (dbShortcuts.length > 0) {
        const grouped = dbShortcuts.reduce((acc, s) => {
          const existing = acc.find(c => c.id === s.categoryId)
          if (existing) {
            existing.shortcuts.push({
              keys: s.shortcutKeys,
              description: s.shortcutDesc
            })
          } else {
            acc.push({
              id: s.categoryId,
              title: s.categoryTitle,
              shortcuts: [{ keys: s.shortcutKeys, description: s.shortcutDesc }]
            })
          }
          return acc
        }, [])
        return res.json(grouped)
      }
      const { windowsShortcuts } = await import('../data/windowsContent.js')
      return res.json(Array.isArray(windowsShortcuts) ? windowsShortcuts : [])
    }

    const data = await import(`../data/${folder}Content.js`)
    const modules = data[`${folder}Modules`] || data.windowsShortcuts || []
    return res.json(Array.isArray(modules) ? modules : [])
  } catch (error) {
    res.status(500).json({ message: error.message })
  }
})

router.post('/', async (req, res) => {
  try {
    const { id, name, originalName, url, folder, fileType, size, slug, description, level, skills } = req.body
    
    const [file, created] = await File.upsert({
      id: id || Date.now().toString(),
      name,
      originalName,
      url,
      folder,
      fileType,
      size,
      slug,
      description,
      level,
      skills: Array.isArray(skills) ? skills.join(',') : skills
    })
    
    res.json({ file, created })
  } catch (error) {
    res.status(500).json({ message: error.message })
  }
})

export default router