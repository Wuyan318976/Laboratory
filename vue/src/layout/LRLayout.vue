<template>
  <div id="lab-container">
    <div class="left-panel">
      <div class="logo-container">
        <img src="@/assets/imgs/lab-logo.png" alt="Laboratory Logo" class="lab-logo">
        <h1 class="system-name">实验室预约管理系统</h1>
        <p class="system-slogan">高效管理 · 智能预约 · 资源共享</p>
      </div>
    </div>
    <div class="right-panel">
      <router-view />
    </div>
  </div>
</template>

<style scoped>
#lab-container {
  display: flex;
  height: 100vh;
  width: 100%;
  overflow: hidden;
}

.left-panel {
  flex: 1;
  background-image: url('~@/assets/imgs/loginBg.jpg');
  background-size: cover;
  background-position: center;
  position: relative;
  display: flex;
  justify-content: center;
  align-items: center;
}

.left-panel::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 51, 102, 0.7); /* Dark blue overlay */
  z-index: 1;
}

.logo-container {
  position: relative;
  z-index: 2;
  text-align: center;
  color: white;
  padding: 2rem;
}

.lab-logo {
  width: 120px;
  height: auto;
  margin-bottom: 1.5rem;
}

.system-name {
  font-size: 2rem;
  font-weight: 600;
  margin-bottom: 1rem;
  letter-spacing: 1px;
}

.system-slogan {
  font-size: 1rem;
  opacity: 0.9;
  letter-spacing: 1px;
}

.right-panel {
  flex: 1;
  background-color: #f8f9fa;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 2rem;
}

@media (max-width: 768px) {
  #lab-container {
    flex-direction: column;
  }
  
  .left-panel {
    height: 30vh;
  }
  
  .right-panel {
    height: 70vh;
  }
}
</style>