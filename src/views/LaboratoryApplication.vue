<template>
  <div class="laboratory-application-container">
    <div class="page-header">
      <h1 class="page-title">实验室申请</h1>
      <div class="page-actions">
        <!-- Search form -->
      </div>
    </div>
    
    <div class="search-bar">
      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="实验室名称">
          <el-input 
            v-model="searchForm.name" 
            placeholder="请输入实验室名称" 
            prefix-icon="el-icon-search"
            clearable
          />
        </el-form-item>
        
        <el-form-item label="所属院系">
          <el-select 
            v-model="searchForm.facultyId" 
            placeholder="请选择所属院系"
            clearable
          >
            <el-option 
              v-for="faculty in facultyList" 
              :key="faculty.id" 
              :label="faculty.name" 
              :value="faculty.id" 
            />
          </el-select>
        </el-form-item>
        
        <el-form-item>
          <el-button 
            type="primary" 
            icon="el-icon-search"
            @click="getLaboratoryCardData"
            round
          >
            查询
          </el-button>
          
          <el-button 
            type="info" 
            icon="el-icon-refresh"
            @click="onReset"
            round
            plain
          >
            重置
          </el-button>
        </el-form-item>
      </el-form>
    </div>
    
    <div class="laboratory-grid">
      <LaboratoryCard 
        v-for="lab in laboratoryCardData" 
        :key="lab.id" 
        :lab="lab"
        class="laboratory-grid-item" 
      />
    </div>
    
    <div class="pagination-container">
      <Pagination 
        :total="total" 
        :page.sync="searchForm.currentPage" 
        :limit.sync="searchForm.pageSize" 
        @pagination="getLaboratoryCardData" 
      />
    </div>
  </div>
</template>

<script>
import LaboratoryCard from '@/components/LaboratoryCard.vue'
import Pagination from '@/components/Pagination/index.vue'
import Request from '@/utils/request';

export default {
  name: 'LaboratoryApplication',
  components: {
    LaboratoryCard,
    Pagination
  },
  data() {
    return {
      laboratoryCardData: [],
      total: 0,
      searchForm: {
        name: '',
        facultyId: '',
        currentPage: 1,
        pageSize: 12,
      },
      facultyList: [],
      loading: false
    }
  },
  mounted() {
    this.getLaboratoryCardData();
    this.loadFacultyList();
  },
  methods: {
    loadFacultyList() {
      Request.get('/faculty').then(response => {
        if (response.code === '0') {
          this.facultyList = response.data;
        } else {
          this.$message.error('获取学院列表失败');
        }
      }).catch(err => {
        this.$message.error('获取学院列表失败: ' + err);
        console.error(err);
      });
    },
    getLaboratoryCardData() {
      this.loading = true;
      Request.get('/laboratory/page', {
        params: {
          currentPage: this.searchForm.currentPage,
          size: this.searchForm.pageSize,
          name: this.searchForm.name,
          facultyId: this.searchForm.facultyId
        }
      }).then(res => {
        if (res.code === '0') {
          this.laboratoryCardData = res.data.records;
          this.total = res.data.total;
        } else {
          this.$message.error('获取实验室列表失败');
        }
      }).catch(err => {
        this.$message.error('获取实验室列表失败: ' + err);
        console.error(err);
      }).finally(() => {
        this.loading = false;
      });
    },
    onReset() {
      this.searchForm.name = '';
      this.searchForm.facultyId = '';
      this.searchForm.currentPage = 1;
      this.searchForm.pageSize = 12;
      this.getLaboratoryCardData();
    }
  }
}
</script>

<style lang="less" scoped>
.laboratory-application-container {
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

.search-bar {
  background-color: #fff;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
}

.search-form {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  
  .el-form-item {
    margin-bottom: 0;
    margin-right: 16px;
  }
}

.laboratory-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 24px;
  margin-bottom: 24px;
}

.laboratory-grid-item {
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  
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

.laboratory-grid-item {
  animation: fadeIn 0.5s ease-out forwards;
}

.laboratory-grid-item:nth-child(1) { animation-delay: 0.05s; }
.laboratory-grid-item:nth-child(2) { animation-delay: 0.10s; }
.laboratory-grid-item:nth-child(3) { animation-delay: 0.15s; }
.laboratory-grid-item:nth-child(4) { animation-delay: 0.20s; }
.laboratory-grid-item:nth-child(5) { animation-delay: 0.25s; }
.laboratory-grid-item:nth-child(6) { animation-delay: 0.30s; }
.laboratory-grid-item:nth-child(7) { animation-delay: 0.35s; }
.laboratory-grid-item:nth-child(8) { animation-delay: 0.40s; }
.laboratory-grid-item:nth-child(9) { animation-delay: 0.45s; }
.laboratory-grid-item:nth-child(10) { animation-delay: 0.50s; }
.laboratory-grid-item:nth-child(11) { animation-delay: 0.55s; }
.laboratory-grid-item:nth-child(12) { animation-delay: 0.60s; }

/* Responsive adjustments */
@media (max-width: 768px) {
  .laboratory-grid {
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 16px;
  }
  
  .page-title {
    font-size: 20px;
  }
  
  .search-form {
    flex-direction: column;
    align-items: flex-start;
    
    .el-form-item {
      margin-bottom: 12px;
      width: 100%;
    }
  }
}
</style>

