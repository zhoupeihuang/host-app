import { createRouter, createWebHistory, type RouteRecordRaw } from 'vue-router'
import MainLayout from '@/layout/MainLayout.vue'
import Login from '@/views/Login.vue'
import { useUserStore } from '@/store/user'

// Import sub-app routes
// @ts-ignore
import userRoutes from '@/sub-apps/app-user/src/routes'
// @ts-ignore
import orderRoutes from '@/sub-apps/app-order/src/routes'
// @ts-ignore
import productRoutes from '@/sub-apps/app-product/src/routes'

const routes: Array<RouteRecordRaw> = [
  {
    path: '/login',
    name: 'Login',
    component: Login
  },
  {
    path: '/',
    component: MainLayout,
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: () => import('@/views/Dashboard.vue'),
        meta: { title: 'Dashboard' }
      },
      ...userRoutes,
      ...orderRoutes,
      ...productRoutes
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  if (to.name !== 'Login' && !userStore.isLoggedIn) {
    next({ name: 'Login' })
  } else {
    next()
  }
})

export default router
