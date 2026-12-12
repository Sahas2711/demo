import api from "./axiosInstance";
import type { LoginRequest, RegisterRequest, TokenResponse, MessageResponse, ForgotPasswordRequest } from "./types";

const BASE = "/v1/auth";

export const authApi = {
  register: (data: RegisterRequest) =>
    api.post<TokenResponse>(`${BASE}/register`, data),

  login: (data: LoginRequest) =>
    api.post<TokenResponse>(`${BASE}/login`, data),

  refresh: () => {
    const token = localStorage.getItem('refreshToken')
    return api.post<TokenResponse>(`${BASE}/refresh`, null, {
      headers: token ? { 'X-Refresh-Token': token } : {},
    })
  },

  logout: () =>
    api.post<MessageResponse>(`${BASE}/logout`),

  forgotPassword: (data: ForgotPasswordRequest) =>
    api.post<MessageResponse>(`${BASE}/password/forgot`, data),
};
