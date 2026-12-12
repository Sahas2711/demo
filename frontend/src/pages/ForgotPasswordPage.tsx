import { useState, useEffect, useRef } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { Mail, Package, ArrowLeft, AlertTriangle, CheckCircle, Loader } from 'lucide-react'
import { authApi } from '../api/authApi'
import { extractApiError } from '../api/apiError'

export default function ForgotPasswordPage() {
  const [email, setEmail] = useState('')
  const [emailFocus, setEmailFocus] = useState(false)
  const [loading, setLoading] = useState(false)
  const [alert, setAlert] = useState<{ type: 'success' | 'error'; message: string } | null>(null)
  const [countdown, setCountdown] = useState<number | null>(null)
  const navigate = useNavigate()
  const countdownRef = useRef<ReturnType<typeof setInterval> | null>(null)

  // Cleanup interval on unmount
  useEffect(() => {
    return () => {
      if (countdownRef.current) clearInterval(countdownRef.current)
    }
  }, [])

  function startCountdown() {
    setCountdown(30)
    countdownRef.current = setInterval(() => {
      setCountdown(prev => {
        if (prev === null || prev <= 1) {
          if (countdownRef.current) clearInterval(countdownRef.current)
          navigate('/login', { replace: true })
          return null
        }
        return prev - 1
      })
    }, 1000)
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    setLoading(true)
    setAlert(null)

    try {
      const res = await authApi.forgotPassword({ email })
      const msg = res.data.message

      if (msg === 'email_sent_successfully') {
        setAlert({
          type: 'success',
          message: 'Email sent successfully! Check your inbox.',
        })
        startCountdown()
      } else {
        setAlert({
          type: 'error',
          message: 'User does not exist.',
        })
        startCountdown()
      }
    } catch (err: unknown) {
      setAlert({
        type: 'error',
        message: extractApiError(err, 'User does not exist.'),
      })
      startCountdown()
    } finally {
      setLoading(false)
    }
  }

  const inputStyle: React.CSSProperties = {
    width: '100%',
    padding: '12px 14px 12px 42px',
    borderRadius: 8,
    border: `1.5px solid ${emailFocus ? '#724B68' : '#E7E9ED'}`,
    fontSize: 15,
    color: '#1F2933',
    background: emailFocus ? '#fdf9fc' : '#fff',
    outline: 'none',
    transition: 'border-color 0.2s, background 0.2s',
    boxSizing: 'border-box',
    fontFamily: 'Poppins, Inter, sans-serif',
  }

  return (
    <div style={{
      display: 'flex',
      minHeight: '100svh',
      fontFamily: 'Poppins, Inter, system-ui, sans-serif'
    }}>
      {/* Brand Panel */}
      <div className="login-brand" style={{
        flex: '0 0 480px',
        background: 'linear-gradient(135deg, #724B68 0%, #5A3A52 50%, #3F2539 100%)',
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        padding: '60px 48px',
        position: 'relative',
        overflow: 'hidden',
      }}>
        {/* Decorative circles */}
        <div style={{
          position: 'absolute', top: -80, right: -80,
          width: 300, height: 300,
          borderRadius: '50%',
          background: 'rgba(255,255,255,0.04)',
        }} />
        <div style={{
          position: 'absolute', bottom: -100, left: -60,
          width: 260, height: 260,
          borderRadius: '50%',
          background: 'rgba(255,255,255,0.03)',
        }} />

        <div style={{
          display: 'flex', alignItems: 'center', gap: 14, marginBottom: 32,
          position: 'relative', zIndex: 1,
        }}>
          <div style={{
            background: 'rgba(255,255,255,0.15)',
            borderRadius: 14,
            width: 54, height: 54,
            display: 'flex', alignItems: 'center', justifyContent: 'center',
            backdropFilter: 'blur(4px)',
          }}>
            <Package size={28} color="#fff" />
          </div>
          <span style={{ fontWeight: 800, fontSize: 28, color: '#fff', letterSpacing: '-0.5px' }}>
            Inventra
          </span>
        </div>

        <div style={{ textAlign: 'center', position: 'relative', zIndex: 1 }}>
          <h2 style={{
            fontSize: 26, fontWeight: 700, color: '#fff',
            margin: '0 0 12px', lineHeight: 1.3,
          }}>
            Forgot Your Password?
          </h2>
          <p style={{
            fontSize: 15, color: 'rgba(255,255,255,0.75)',
            margin: 0, lineHeight: 1.6, maxWidth: 340,
          }}>
            No worries! Enter your registered email and we'll help you reset it.
          </p>
        </div>
      </div>

      {/* Form Panel */}
      <div style={{
        flex: 1, display: 'flex', alignItems: 'center', justifyContent: 'center',
        padding: '40px 24px', background: '#F5F6F8', minHeight: '100svh',
      }}>
        <div style={{
          background: '#fff', borderRadius: 20, padding: '44px 40px',
          boxShadow: '0 8px 40px rgba(114,75,104,0.12)',
          border: '1px solid #E7E9ED',
          width: '100%', maxWidth: 440,
          animation: 'fadeInUp 0.5s ease both',
        }}>
          {/* Mobile logo */}
          <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 32, justifyContent: 'center' }} className="mobile-logo">
            <div style={{
              background: '#724B68', borderRadius: 10, width: 36, height: 36,
              display: 'flex', alignItems: 'center', justifyContent: 'center'
            }}>
              <Package size={20} color="#fff" />
            </div>
            <span style={{ fontWeight: 800, fontSize: 22, color: '#1F2933', fontFamily: 'Poppins, Inter, sans-serif' }}>
              Inventra
            </span>
          </div>

          {/* Header */}
          <div style={{ marginBottom: 28 }}>
            <h2 style={{
              fontSize: 28, fontWeight: 800, color: '#1F2933',
              margin: '0 0 8px', fontFamily: 'Poppins, Inter, sans-serif', letterSpacing: '-0.5px'
            }}>Reset Password</h2>
            <p style={{ fontSize: 15, color: '#4B5563', margin: 0 }}>
              Enter your email address and we'll send you a reset link.
            </p>
          </div>

          {/* Alert Banner */}
          {alert && (
            <div style={{
              display: 'flex', alignItems: 'center', gap: 10,
              padding: '14px 16px', borderRadius: 10, marginBottom: 20,
              background: alert.type === 'success'
                ? 'rgba(22,163,74,0.06)'
                : 'rgba(239,68,68,0.06)',
              border: alert.type === 'success'
                ? '1px solid rgba(22,163,74,0.2)'
                : '1px solid rgba(239,68,68,0.2)',
              animation: 'fadeInUp 0.3s ease both',
            }}>
              {alert.type === 'success' ? (
                <CheckCircle size={18} color="#16a34a" style={{ flexShrink: 0 }} />
              ) : (
                <AlertTriangle size={18} color="#ef4444" style={{ flexShrink: 0 }} />
              )}
              <div style={{ flex: 1 }}>
                <span style={{
                  fontSize: 13, fontWeight: 500,
                  color: alert.type === 'success' ? '#16a34a' : '#ef4444',
                }}>
                  {alert.message}
                </span>
                {countdown !== null && (
                  <span style={{
                    display: 'block',
                    fontSize: 12, fontWeight: 400, marginTop: 4,
                    color: alert.type === 'success' ? '#16a34a' : '#ef4444',
                    opacity: 0.8,
                  }}>
                    Redirecting to login in {countdown}s...
                  </span>
                )}
              </div>
            </div>
          )}

          {/* Form */}
          <form onSubmit={handleSubmit} style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
            {/* Email */}
            <div>
              <label style={{ fontSize: 13, fontWeight: 600, color: '#1F2933', display: 'block', marginBottom: 6 }}>
                Email Address
              </label>
              <div style={{ position: 'relative' }}>
                <Mail size={16} color={emailFocus ? '#724B68' : '#9ca3af'} style={{
                  position: 'absolute', left: 14, top: '50%', transform: 'translateY(-50%)', pointerEvents: 'none',
                }} />
                <input
                  aria-label="Email Address"
                  type="email" required placeholder="you@company.com"
                  value={email} onChange={e => setEmail(e.target.value)}
                  onFocus={() => setEmailFocus(true)}
                  onBlur={() => setEmailFocus(false)}
                  disabled={countdown !== null}
                  style={{
                    ...inputStyle,
                    opacity: countdown !== null ? 0.6 : 1,
                  }}
                />
              </div>
            </div>

            {/* Submit */}
            <button type="submit" disabled={loading || countdown !== null} style={{
              background: loading || countdown !== null ? '#9B6F92' : '#724B68',
              color: '#fff', padding: '14px', borderRadius: 10,
              fontSize: 16, fontWeight: 700, border: 'none',
              cursor: loading || countdown !== null ? 'not-allowed' : 'pointer',
              boxShadow: '0 4px 16px rgba(114,75,104,0.3)',
              transition: 'all 0.2s', fontFamily: 'Poppins, Inter, sans-serif',
              display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 8,
            }}
              onMouseEnter={e => {
                if (!loading && countdown === null) {
                  e.currentTarget.style.background = '#5A3A52'
                  e.currentTarget.style.transform = 'translateY(-1px)'
                  e.currentTarget.style.boxShadow = '0 8px 24px rgba(114,75,104,0.35)'
                }
              }}
              onMouseLeave={e => {
                e.currentTarget.style.background = loading || countdown !== null ? '#9B6F92' : '#724B68'
                e.currentTarget.style.transform = 'translateY(0)'
                e.currentTarget.style.boxShadow = '0 4px 16px rgba(114,75,104,0.3)'
              }}
            >
              {loading ? (
                <>
                  <Loader size={18} style={{ animation: 'spin 0.8s linear infinite' }} />
                  Sending...
                </>
              ) : (
                'Send Reset Link'
              )}
            </button>
          </form>

          {/* Back to login */}
          <p style={{ textAlign: 'center', fontSize: 14, color: '#4B5563', margin: '24px 0 0' }}>
            <Link to="/login" style={{
              color: '#724B68', fontWeight: 700, textDecoration: 'none',
              display: 'inline-flex', alignItems: 'center', gap: 6,
            }}
              onMouseEnter={e => e.currentTarget.style.color = '#5A3A52'}
              onMouseLeave={e => e.currentTarget.style.color = '#724B68'}
            >
              <ArrowLeft size={14} />
              Back to Login
            </Link>
          </p>
        </div>
      </div>
    </div>
  )
}
