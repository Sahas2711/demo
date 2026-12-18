import { describe, expect, it } from 'vitest'
import { extractApiError } from '@/api/apiError'

describe('extractApiError', () => {
  it('returns the server message when the response carries one', () => {
    const err = { response: { data: { message: 'Out of stock' } } }

    expect(extractApiError(err)).toBe('Out of stock')
  })

  it('uses the default message when the error has no response', () => {
    expect(extractApiError(new Error('network down'))).toBe(
      'Something went wrong. Please try again.',
    )
  })

  it('honours a custom fallback message', () => {
    expect(extractApiError({}, 'Try again shortly')).toBe('Try again shortly')
  })
})
