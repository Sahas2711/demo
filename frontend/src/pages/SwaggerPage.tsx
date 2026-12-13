import SwaggerUI from 'swagger-ui-react'
import 'swagger-ui-react/swagger-ui.css'
import { Link } from 'react-router-dom'
import { ArrowLeft, BookOpen } from 'lucide-react'

const apiBaseUrl = (import.meta.env.API_BASE_URL || '/api').replace(/\/$/, '')
const specUrl = `${apiBaseUrl.replace(/\/api$/, '')}/v1/api-docs`

export default function SwaggerPage() {
  return (
    <div style={{ minHeight: '100vh', background: '#F5F6F8' }}>
      <header
        style={{
          position: 'sticky',
          top: 0,
          zIndex: 10,
          background: '#fff',
          borderBottom: '1px solid #E7E9ED',
          padding: '14px 24px',
          display: 'flex',
          alignItems: 'center',
          gap: 16,
        }}
      >
        <Link
          to="/"
          style={{
            display: 'inline-flex',
            alignItems: 'center',
            gap: 6,
            fontSize: 13,
            fontWeight: 600,
            color: '#4B5563',
            textDecoration: 'none',
          }}
        >
          <ArrowLeft size={16} />
          Back to app
        </Link>
        <div style={{ display: 'inline-flex', alignItems: 'center', gap: 8 }}>
          <BookOpen size={18} color="#724B68" />
          <span style={{ fontSize: 15, fontWeight: 700, color: '#1F2933', fontFamily: 'Poppins, Inter, sans-serif' }}>
            Inventra API Docs
          </span>
        </div>
        <span style={{ marginLeft: 'auto', fontSize: 12, color: '#6B7280', fontFamily: 'monospace' }}>
          {specUrl}
        </span>
      </header>
      <main style={{ maxWidth: 1200, margin: '0 auto', padding: '24px 16px 64px' }}>
        <SwaggerUI url={specUrl} />
      </main>
    </div>
  )
}
