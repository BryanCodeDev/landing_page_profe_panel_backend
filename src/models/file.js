import { DataTypes } from 'sequelize'
import sequelize from './database.js'

export const File = sequelize.define('File', {
  id: {
    type: DataTypes.STRING,
    primaryKey: true
  },
  name: {
    type: DataTypes.STRING,
    allowNull: false
  },
  originalName: {
    type: DataTypes.STRING,
    field: 'originalName'
  },
  url: {
    type: DataTypes.STRING,
    allowNull: false
  },
  folder: {
    type: DataTypes.STRING,
    defaultValue: 'general'
  },
  fileType: {
    type: DataTypes.STRING
  },
  size: {
    type: DataTypes.INTEGER
  },
  slug: {
    type: DataTypes.STRING
  },
  description: {
    type: DataTypes.TEXT
  },
  level: {
    type: DataTypes.STRING
  },
  skills: {
    type: DataTypes.STRING
  }
}, {
  tableName: 'files',
  timestamps: true
})

export const WindowsShortcut = sequelize.define('WindowsShortcut', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true
  },
  categoryId: {
    type: DataTypes.STRING,
    field: 'category_id'
  },
  categoryTitle: {
    type: DataTypes.STRING,
    field: 'category_title'
  },
  categoryDescription: {
    type: DataTypes.TEXT,
    field: 'category_description'
  },
  categoryIcon: {
    type: DataTypes.STRING,
    field: 'category_icon'
  },
  categoryColor: {
    type: DataTypes.STRING,
    field: 'category_color'
  },
  shortcutKeys: {
    type: DataTypes.STRING,
    field: 'shortcut_keys'
  },
  shortcutDesc: {
    type: DataTypes.TEXT,
    field: 'shortcut_desc'
  },
  sortOrder: {
    type: DataTypes.INTEGER,
    field: 'sort_order',
    defaultValue: 0
  }
}, {
  tableName: 'windows_shortcuts',
  timestamps: false
})

export default { File, WindowsShortcut }