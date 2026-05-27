import { createServer as createViteServer } from 'vite'
import { createServer as createHttpServer } from 'http'
import { readFileSync, existsSync } from 'fs'
import { extname } from 'path'
import path from 'path'
import { fileURLToPath } from 'url'

const __filename = fileURLToPath(import.meta.url)
const __dirname = path.dirname(__filename)

const MIME_TYPES = {
  '.mp4': 'video/mp4',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.gif': 'image/gif',
  '.svg': 'image/svg+xml',
  '.css': 'text/css',
  '.js': 'application/javascript',
  '.json': 'application/json',
  '.html': 'text/html',
}

async function createServer() {
  const vite = await createViteServer({
    appType: 'spa',
  })

  const httpServer = createHttpServer(async (req, res) => {
    // Check if it's a static file
    if (req.url.startsWith('/vid/') || req.url.startsWith('/img/')) {
      const filePath = path.join(__dirname, '..', 'public', req.url)
      if (existsSync(filePath)) {
        const ext = extname(filePath)
        const mimeType = MIME_TYPES[ext] || 'application/octet-stream'
        res.setHeader('Content-Type', mimeType)
        res.end(readFileSync(filePath))
        return
      }
    }

    // Handle dynamic requests with Vite
    try {
      const url = req.url

      let template = readFileSync(path.resolve(__dirname, 'index.html'), 'utf-8')
      template = await vite.transformIndexHtml(url, template)
      res.setHeader('Content-Type', 'text/html')
      res.end(template)
    } catch (e) {
      vite.ssrFixStacktrace(e)
      console.error(e)
      res.statusCode = 500
      res.end(e.message)
    }
  })

  httpServer.listen(5173, () => {
    console.log('✅ Custom Vite server running on http://localhost:5173')
  })
}

createServer()
