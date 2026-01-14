<template>
  <div>
    <h1>Dashboard</h1>
    <p>Welcome to the Host Application.</p>
    <el-row :gutter="20">
      <el-col :span="12">
        <el-card>
          <template #header>User Info</template>
          <p><strong>Username:</strong> {{ userStore.username }}</p>
          <p><strong>Role:</strong> {{ userStore.role }}</p>
          <p><strong>Permissions:</strong> {{ userStore.isAdmin ? 'Full Access' : 'Restricted Access' }}</p>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>System Status</template>
          <p>Host App Running</p>
          <p>Submodules Loaded: 3</p>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup lang="ts">
import { useUserStore } from '@/store/user'
const userStore = useUserStore()
</script>
