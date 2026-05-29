import bcrypt from 'bcryptjs'
import { generateToken } from '../middleware/auth.js'

const ADMIN_USER = {
  id: '1',
  username: process.env.ADMIN_USER || 'admin',
  password: process.env.ADMIN_PASSWORD ? bcrypt.hashSync(process.env.ADMIN_PASSWORD, 10) : ''
}

export const login = async (req, res) => {
  const { username, password } = req.body

  if (!username || !password) {
    return res.status(400).json({ message: 'Username and password required' })
  }

  if (username === ADMIN_USER.username && ADMIN_USER.password && await bcrypt.compare(password, ADMIN_USER.password)) {
    const token = generateToken(ADMIN_USER.id)
    return res.json({
      token,
      user: { id: ADMIN_USER.id, username: ADMIN_USER.username }
    })
  }

  return res.status(401).json({ message: 'Invalid credentials' })
}

export const verify = (req, res) => {
  res.json({ valid: true })
}