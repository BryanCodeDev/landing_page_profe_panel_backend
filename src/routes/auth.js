import express from 'express'
import { login, verify } from '../controllers/authController.js'
import { verifyToken, authLimiter } from '../middleware/auth.js'
import { body, validationResult } from 'express-validator'

const router = express.Router()

const validateLogin = [
  body('username').trim().isLength({ min: 1, max: 50 }).withMessage('Username required'),
  body('password').isLength({ min: 1 }).withMessage('Password required'),
  (req, res, next) => {
    const errors = validationResult(req)
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() })
    }
    next()
  }
]

router.post('/login', authLimiter, validateLogin, login)
router.get('/verify', verifyToken, verify)

export default router