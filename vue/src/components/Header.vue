<template>
  <div class="header-container">
    <div class="header-left">
      <BreadCrumbs />
    </div>
    <div class="header-right">
      <UserAvatar />
    </div>
  </div>
</template>

<script>
import BreadCrumbs from '../components/BreadCrumbs/index.vue'
import UserAvatar from '../components/UserAvatar/index.vue'

export default {
  name: 'AppHeader',
  components: {
    BreadCrumbs,
    UserAvatar
  }
}
</script>

<style scoped>
.header-container {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
  box-sizing: border-box;
}

.header-left {
  display: flex;
  align-items: center;
  overflow: hidden; /* Prevent overflow */
}

.header-right {
  display: flex;
  align-items: center;
  margin-left: auto; /* Push to the right */
  flex-shrink: 0; /* Prevent shrinking */
}

/* Media query for smaller screens */
@media (max-width: 768px) {
  .header-container {
    padding: 0 10px;
  }
}
</style>