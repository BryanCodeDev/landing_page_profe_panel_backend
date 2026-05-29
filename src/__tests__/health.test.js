import express from 'express'

const app = express()

describe('Health Check', () => {
  it('should have express app configured', () => {
    expect(app).toBeDefined()
  })
})