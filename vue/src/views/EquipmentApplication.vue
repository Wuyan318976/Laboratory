<template>
  <div class="equipment-application-container">
    <div class="page-header">
      <h1 class="page-title">设备申请</h1>
      <div class="page-actions">
        <!-- You can add filters, search box, or other controls here if needed -->
      </div>
    </div>
    
    <div class="equipment-grid">
      <EquipmentCard 
        v-for="equipment in equipmentList" 
        :key="equipment.id" 
        :equipment="equipment"
        class="equipment-grid-item" 
      />
    </div>
    
    <div class="pagination-container">
      <Pagination 
        :total="total" 
        :page.sync="searchForm.currentPage" 
        :limit.sync="searchForm.pageSize" 
        @pagination="fetchData"
      />
    </div>
  </div>
</template>

<script>
import EquipmentCard from '@/components/EquipmentCard.vue'
import Pagination from '@/components/Pagination/index.vue'
import Request from '@/utils/request'

export default {
  inject: ['userInfo'],
  name: 'EquipmentApplication',
  components: {
    EquipmentCard,
    Pagination
  },
  data() {
    return {
      equipmentList: [],
      total: 0,
      searchForm: {
        currentPage: 1,
        pageSize: 12 // Increased for better grid display
      },
      loading: false
    }
  },
  mounted() {
    this.fetchData()
  },
  methods: {
    fetchData() {
      this.loading = true;
      Request.get('/equipment/page', {
        params: {
          currentPage: this.searchForm.currentPage,
          size: this.searchForm.pageSize
        }
      }).then(res => {
        if (res.code === '0') {
          this.equipmentList = res.data.records;
          this.total = res.data.total;
        } else {
          this.$message.error('获取设备列表失败');
        }
      }).catch(err => {
        this.$message.error('获取设备列表失败: ' + err);
      }).finally(() => {
        this.loading = false;
      });
    }
  }
}
</script>

<style lang="less" scoped>
.equipment-application-container {
  width: 100%;
  padding: 16px;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.page-title {
  font-size: 24px;
  font-weight: 600;
  color: #303133;
  margin: 0;
  position: relative;
  padding-left: 16px;
  
  &::before {
    content: '';
    position: absolute;
    left: 0;
    top: 50%;
    transform: translateY(-50%);
    width: 4px;
    height: 20px;
    background-color: #1772B4;
    border-radius: 2px;
  }
}

.equipment-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(330px, 1fr));
  gap: 24px;
  margin-bottom: 24px;
}

.equipment-grid-item {
  transition: transform 0.3s, box-shadow 0.3s;
  
  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  }
}

.pagination-container {
  display: flex;
  justify-content: center;
  margin-top: 32px;
}

/* Animation */
@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.equipment-grid-item {
  animation: fadeIn 0.5s ease-out forwards;
}

.equipment-grid-item:nth-child(1) { animation-delay: 0.05s; }
.equipment-grid-item:nth-child(2) { animation-delay: 0.10s; }
.equipment-grid-item:nth-child(3) { animation-delay: 0.15s; }
.equipment-grid-item:nth-child(4) { animation-delay: 0.20s; }
.equipment-grid-item:nth-child(5) { animation-delay: 0.25s; }
.equipment-grid-item:nth-child(6) { animation-delay: 0.30s; }
.equipment-grid-item:nth-child(7) { animation-delay: 0.35s; }
.equipment-grid-item:nth-child(8) { animation-delay: 0.40s; }
.equipment-grid-item:nth-child(9) { animation-delay: 0.45s; }
.equipment-grid-item:nth-child(10) { animation-delay: 0.50s; }
.equipment-grid-item:nth-child(11) { animation-delay: 0.55s; }
.equipment-grid-item:nth-child(12) { animation-delay: 0.60s; }

/* Responsive adjustments */
@media (max-width: 768px) {
  .equipment-grid {
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 16px;
  }
  
  .page-title {
    font-size: 20px;
  }
}
</style>
