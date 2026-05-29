# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability, please report it responsibly by emailing security@servysol.com. Include:

- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

## Security Measures Implemented

### Authentication & Authorization
- JWT-based authentication with configurable secret
- Rate limiting on authentication endpoints (5 attempts per 15 minutes)
- Protected routes requiring valid JWT tokens

### Input Validation
- All user inputs validated using express-validator
- File type restrictions on uploads
- Request size limits enforced

### Security Headers
- Helmet.js for HTTP security headers
- CORS configuration with credentials support
- Content Security Policy headers

### Rate Limiting
- General: 100 requests per 15 minutes per IP
- Auth endpoints: 5 attempts per 15 minutes per IP

### File Upload Security
- Allowed file types: .xlsx, .xls, .docx, .doc, .pdf, .png, .jpg, .jpeg
- Maximum file size: 50MB
- Multer S3 for direct-to-S3 uploads

## Environment Variables

Never commit the following to version control:
- `JWT_SECRET` - Should be a strong random string
- `AWS_ACCESS_KEY_ID` - AWS credentials
- `AWS_SECRET_ACCESS_KEY` - AWS credentials
- `ADMIN_PASSWORD` - Admin user password