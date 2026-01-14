import { defineStore } from 'pinia'
import { ref, computed } from 'vue'

export const useUserStore = defineStore('user', () => {
  // Initialize from localStorage if available
  const token = ref<string>(localStorage.getItem('token') || '')
  const role = ref<string>(localStorage.getItem('role') || '')
  const username = ref<string>(localStorage.getItem('username') || '')

  const isLoggedIn = computed(() => !!token.value)
  const isAdmin = computed(() => role.value === 'admin')

  function login(user: string, r: string) {
    const newToken = 'mock-token-' + Date.now()
    token.value = newToken
    username.value = user
    role.value = r
    
    // Persist to localStorage
    localStorage.setItem('token', newToken)
    localStorage.setItem('username', user)
    localStorage.setItem('role', r)
  }

  function logout() {
    token.value = ''
    role.value = ''
    username.value = ''
    
    // Clear from localStorage
    localStorage.removeItem('token')
    localStorage.removeItem('username')
    localStorage.removeItem('role')
  }

  function hasPermission(p: string) {
    if (role.value === 'admin') return true
    return false // Simple mock
  }

  return {
    token,
    role,
    username,
    isLoggedIn,
    isAdmin,
    login,
    logout,
    hasPermission
  }
})
