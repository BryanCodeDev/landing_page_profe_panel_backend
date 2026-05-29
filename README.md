# Servysol Backend

## Deployment to Railway

### 1. Create Railway Project
```bash
railway init
```

### 2. Add MySQL Plugin
En el dashboard de Railway:
- Click "New Plugin" → MySQL
- Railway crea las variables automáticamente

### 3. Configure Environment Variables
En Railway Variables, agrega:
```
JWT_SECRET=<mi64caracteresbase64aleatorio>
ADMIN_USER=admin
ADMIN_PASSWORD=<contraseña_segura>
AWS_ACCESS_KEY_ID=<aws-key>
AWS_SECRET_ACCESS_KEY=<aws-secret>
AWS_REGION=us-east-1
AWS_S3_BUCKET=<bucket-name>
FRONTEND_URL=https://your-frontend.railway.app
```

### 4. Database Migration
```bash
# Conéctate a MySQL de Railway
railway run mysql -h $MYSQL_HOST -u $MYSQL_USER -p$MYSQL_PASSWORD $MYSQL_DATABASE

# Ejecuta el schema
mysql -h $MYSQL_HOST -u $MYSQL_USER -p$MYSQL_PASSWORD $MYSQL_DATABASE < database.sql
```

### 5. Deploy
```bash
railway up
```

## Local Development

### 1. Install dependencies
```bash
npm install
```

### 2. Configure environment
```bash
cp .env.example .env
# Edit .env with your MySQL and AWS credentials
```

### 3. Create MySQL database
```bash
mysql -u root -p
CREATE DATABASE servysol;
EXIT;
mysql -u root -p servysol < database.sql
```

### 4. Import existing files to database
```bash
# Configure MySQL in .env, then run:
node scripts/import-files.js
```

### 5. Start development server
```bash
npm run dev
```

## API Documentation
http://localhost:5000/api/docs

## Commands
- `npm run dev` - Development server
- `npm run test` - Run tests
- `npm run hash <password>` - Generate bcrypt hash
- `npm run security-check` - Check for vulnerabilities
- `node scripts/import-files.js` - Import local files to database