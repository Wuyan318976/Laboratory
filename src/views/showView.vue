<template>
  <div class="dashboard-container">
    <!-- Statistics Cards Section -->
    <div class="statistics-section">
      <el-card 
        v-for="(card, index) in cards" 
        :key="index" 
        class="statistic-card"
        shadow="hover">
        <div class="card-content">
          <div class="card-icon-container">
            <img :src="card.icon" alt="icon" class="card-icon">
          </div>
          <div class="card-info">
            <div class="card-title">{{ card.title }}</div>
            <div class="card-count">
              <count-to
                :start-val="0"
                :end-val="card.count"
                :duration="2000"
                :separator="','"
                :decimal="'.'"
                :autoplay="true"
                :suffix="card.suffix || ''"
              />
            </div>
          </div>
        </div>
      </el-card>
    </div>

    <!-- Lab Equipment Chart -->
    <el-card class="chart-card full-width" shadow="hover">
      <div slot="header" class="chart-header">
        <span>不同实验室可用设备总数</span>
      </div>
      <div id="lab-equipment-chart" class="chart-container"></div>
    </el-card>

    <!-- Dual Chart Section -->
    <div class="dual-charts-section">
      <el-card class="chart-card" shadow="hover">
        <div slot="header" class="chart-header">
          <span>设备状态比例</span>
        </div>
        <div id="equipment-status-pie" class="chart-container"></div>
      </el-card>
      
      <el-card class="chart-card" shadow="hover">
        <div slot="header" class="chart-header">
          <span>不同学院实验室数量</span>
        </div>
        <div id="college-lab-pie" class="chart-container"></div>
      </el-card>
    </div>

    <!-- Announcements Section -->
    <el-card class="announcement-card" shadow="hover">
      <div slot="header" class="announcement-header">
        <span>通知公告</span>
      </div>
      <div class="announcement-content">
        <el-timeline>
          <el-timeline-item 
            v-for="(announcement, index) in announcements" 
            :key="index" 
            :timestamp="announcement.time" 
            placement="top"
            :type="getTimelineItemType(index)">
            <el-card shadow="never" class="announcement-item">
              <h4 class="announcement-title">{{ announcement.title }}</h4>
              <p class="announcement-text">{{ announcement.content }}</p>
            </el-card>
          </el-timeline-item>
        </el-timeline>
      </div>
    </el-card>
  </div>
</template>

<script>
import { Timeline, TimelineItem, Card, Button } from 'element-ui';
import CountTo from 'vue-count-to'
import Request from '../utils/request.js'
import * as echarts from 'echarts';

export default {
  name: 'HomeView',
  components: {
    [Card.name]: Card,
    [Timeline.name]: Timeline,
    [TimelineItem.name]: TimelineItem,
    [Button.name]: Button,
    CountTo
  },
  inject: ['userInfo'],
  data() {
    return {
      noticeLimit: 10,
      announcements: [
        {
          title: '通知公告1',
          content: '通知公告内容1',
          time: '2024-01-01'
        }
      ],
      cards: [
        { icon: require('@/assets/card1.svg'), title: '实验室总数', count: 19, suffix: '个' },
        { icon: require('@/assets/card2.svg'), title: '可用设备总数', count: 6, suffix: '台' },
        { icon: require('@/assets/card3.svg'), title: '预约总数', count: 8, suffix: '次' },
        { icon: require('@/assets/card4.svg'), title: '设备种类数量', count: 7, suffix: '种' }
      ],
      labEquipmentData: [
        { labName: '实验室A', equipmentCount: 10 },
        { labName: '实验室B', equipmentCount: 15 },
        { labName: '实验室C', equipmentCount: 8 },
        { labName: '实验室D', equipmentCount: 9 },
        { labName: '实验室E', equipmentCount: 8 },
        { labName: '实验室F', equipmentCount: 6 },
        { labName: '实验室G', equipmentCount: 15 },
        { labName: '实验室H', equipmentCount: 10 },
        { labName: '实验室I', equipmentCount: 12 },
        { labName: '实验室J', equipmentCount: 11 },
        { labName: '实验室K', equipmentCount: 18 },
        { labName: '实验室L', equipmentCount: 6 },
        { labName: '实验室M', equipmentCount: 2 },
      ],
      equipmentStatusOption: {
        title: {
          show: false
        },
        tooltip: {
          trigger: 'item',
          formatter: '{b}: {c} ({d}%)'
        },
        legend: {
          orient: 'vertical',
          left: 'left',
          type: 'scroll',
          data: ['可用设备', '正在维修设备', '停用设备']
        },
        series: [
          {
            name: '设备状态',
            type: 'pie',
            radius: '60%',
            center: ['60%', '50%'],
            data: [
              { value: 1048, name: '可用设备' },
              { value: 735, name: '正在维修设备' },
              { value: 580, name: '停用设备' }
            ],
            emphasis: {
              itemStyle: {
                shadowBlur: 10,
                shadowOffsetX: 0,
                shadowColor: 'rgba(0, 0, 0, 0.5)'
              }
            },
            label: {
              show: true,
              formatter: '{b}: {c} ({d}%)'
            },
            color: ['#4BC0C0', '#FFCD56', '#FF6384']
          }
        ]
      },
      labEquipmentOption: {
        title: {
          show: false
        },
        tooltip: {
          trigger: 'axis',
          axisPointer: {
            type: 'shadow'
          }
        },
        grid: {
          left: '3%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        legend: {
          data: '',
          bottom: 0,
          type: 'scroll'
        },
        xAxis: {
          type: 'category',
          data: '',
          axisLabel: {
            interval: 0,
            rotate: 35
          }
        },
        yAxis: {
          type: 'value',
          name: '设备数量'
        },
        series: [{
          data: '',
          type: 'bar',
          showBackground: true,
          backgroundStyle: {
            color: 'rgba(220, 220, 220, 0.1)'
          },
          label: {
            show: true,
            position: 'top',
            fontSize: 12
          },
          itemStyle: {
            borderRadius: 5,
            color: function(params) {
              const colorList = [
                '#36A2EB', '#FF6384', '#4BC0C0', '#FF9F40', '#9966FF',
                '#FFCD56', '#C9CBCF', '#7BCCC4', '#BAE4BC', '#F0F9E8'
              ];
              return colorList[params.dataIndex % colorList.length];
            }
          },
          emphasis: {
            itemStyle: {
              shadowBlur: 10,
              shadowOffsetX: 0,
              shadowColor: 'rgba(0, 0, 0, 0.5)'
            }
          }
        }]
      },
      collegeLabOption: {
        title: {
          show: false
        },
        tooltip: {
          trigger: 'item',
          formatter: '{b}: {c} ({d}%)'
        },
        legend: {
          orient: 'vertical',
          left: 'left',
          type: 'scroll',
          data: ['学院A', '学院B', '学院C', '学院D', '学院E']
        },
        series: [
          {
            name: '学院实验室',
            type: 'pie',
            radius: '60%',
            center: ['60%', '50%'],
            data: [
              { value: 335, name: '学院A' },
              { value: 310, name: '学院B' },
              { value: 234, name: '学院C' },
              { value: 135, name: '学院D' },
              { value: 1548, name: '学院E' }
            ],
            emphasis: {
              itemStyle: {
                shadowBlur: 10,
                shadowOffsetX: 0,
                shadowColor: 'rgba(0, 0, 0, 0.5)'
              }
            },
            label: {
              show: true,
              formatter: '{b}: {c} ({d}%)'
            },
            color: ['#FF6384', '#36A2EB', '#FFCD56', '#4BC0C0', '#9966FF']
          }
        ]
      }
    };
  },
  mounted() {
    this.fetchData();
    this.loadCardData();
    this.loadAvailableLaboratoryEquipmentCount();
    this.loadEquipmentStatusCount();
    this.loadCollegeLaboratoryCount();
    
    // Handle responsive charts
    window.addEventListener('resize', this.handleResize);
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.handleResize);
  },
  methods: {
    getTimelineItemType(index) {
      const types = ['primary', 'success', 'warning', 'danger'];
      return types[index % types.length];
    },
    handleResize() {
      // Resize all charts
      this.initLabEquipmentChart();
      this.initEquipmentStatusPieChart();
      this.initCollegeLabPieChart();
    },
    loadCardData() {
      Request.get("/show/getCardData").then(response => {
        if (response.code === '0') {
          this.cards[0].count = response.data.labCount;
          this.cards[1].count = response.data.availableEquipmentCount;
          this.cards[2].count = response.data.applicationCount;
          this.cards[3].count = response.data.equipmentCategoryCount;
        }
      });
    },
    loadAvailableLaboratoryEquipmentCount() {
      Request.get("/show/getAvailableLaboratoryEquipmentCount").then(response => {
        if (response.code === '0') {
          this.labEquipmentData = Object.entries(response.data).map(([labName, equipmentCount]) => ({
            labName,
            equipmentCount
          }));
          this.initLabEquipmentChart();
        }
      });
    },
    loadEquipmentStatusCount() {
      Request.get("/show/getEquipmentStatusCount").then(response => {
        if (response.code === '0') {
          this.equipmentStatusOption.series[0].data = [
            { value: response.data[0], name: '可用设备数' },
            { value: response.data[1], name: '维修中设备数' },
            { value: response.data[2], name: '报废设备数' }
          ];
          this.initEquipmentStatusPieChart();
        }
      });
    },
    loadCollegeLaboratoryCount() {
      Request.get("/show/getCollegeLaboratoryCount").then(response => {
        if (response.code === '0') {
          this.collegeLabOption.series[0].data = Object.entries(response.data).map(([collegeName, laboratoryCount]) => ({
            value: laboratoryCount,
            name: collegeName
          }));
          this.initCollegeLabPieChart();
        }
      });
    },
    fetchData() {
      Request.get("/notice/limit", {
        params: {
          count: this.noticeLimit,
        }
      }).then(response => {
        if (response.code === '0') {
          this.announcements = response.data;
        }
      });
    },
    initLabEquipmentChart() {
      const chartDom = document.getElementById('lab-equipment-chart');
      if (!chartDom) return;
      
      const myChart = echarts.init(chartDom);
      
      this.labEquipmentOption.legend.data = this.labEquipmentData.map(item => item.labName);
      this.labEquipmentOption.xAxis.data = this.labEquipmentData.map(item => item.labName);
      this.labEquipmentOption.series[0].data = this.labEquipmentData.map(item => item.equipmentCount);
      
      myChart.setOption(this.labEquipmentOption);
    },
    initEquipmentStatusPieChart() {
      const chartDom = document.getElementById('equipment-status-pie');
      if (!chartDom) return;
      
      const myChart = echarts.init(chartDom);
      this.equipmentStatusOption.legend.data = this.equipmentStatusOption.series[0].data.map(item => item.name);
      
      myChart.setOption(this.equipmentStatusOption);
    },
    initCollegeLabPieChart() {
      const chartDom = document.getElementById('college-lab-pie');
      if (!chartDom) return;
      
      const myChart = echarts.init(chartDom);
      this.collegeLabOption.legend.data = this.collegeLabOption.series[0].data.map(item => item.name);
      
      myChart.setOption(this.collegeLabOption);
    }
  }
};
</script>

<style lang="less" scoped>
@import "../assets/less/scroller-bar.less";

.dashboard-container {
  display: flex;
  flex-direction: column;
  gap: 24px;
  width: 100%;
  padding: 8px;
}

// Statistics Cards Section
.statistics-section {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  width: 100%;
  
  @media (max-width: 1200px) {
    grid-template-columns: repeat(2, 1fr);
  }
  
  @media (max-width: 768px) {
    grid-template-columns: 1fr;
  }
}

.statistic-card {
  border-radius: 12px;
  transition: transform 0.3s, box-shadow 0.3s;
  overflow: hidden;
  background-color: #fff;
  
  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  }
}

.card-content {
  display: flex;
  align-items: center;
  padding: 16px;
}

.card-icon-container {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 64px;
  height: 64px;
  border-radius: 12px;
  background-color: rgba(0, 123, 255, 0.1);
  margin-right: 16px;
  flex-shrink: 0;
}

.card-icon {
  width: 40px;
  height: 40px;
}

.card-info {
  flex: 1;
}

.card-title {
  font-size: 14px;
  color: #606266;
  margin-bottom: 8px;
}

.card-count {
  font-size: 24px;
  font-weight: 600;
  color: #1772B4;
}

// Chart Section
.chart-card {
  border-radius: 12px;
  overflow: hidden;
  
  &.full-width {
    width: 100%;
  }
}

.chart-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.chart-container {
  width: 100%;
  height: 400px;
}

.dual-charts-section {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  width: 100%;
  
  @media (max-width: 992px) {
    grid-template-columns: 1fr;
  }
}

// Announcement Section
.announcement-card {
  width: 100%;
  border-radius: 12px;
  overflow: hidden;
}

.announcement-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.announcement-content {
  max-height: 500px;
  overflow-y: auto;
  padding: 0 16px;
}

.announcement-item {
  border-radius: 8px;
  border-left: 3px solid #1772B4;
  margin-bottom: 16px;
}

.announcement-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px 0;
}

.announcement-text {
  font-size: 14px;
  color: #606266;
  margin: 0;
  line-height: 1.6;
}

// ScrollBar customization
.announcement-content {
  .scroll-bar();
  
  &::-webkit-scrollbar {
    width: 6px;
  }
  
  &::-webkit-scrollbar-thumb {
    background-color: rgba(0, 0, 0, 0.2);
    border-radius: 3px;
  }
}

// Animation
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

.statistic-card, .chart-card, .announcement-card {
  animation: fadeIn 0.5s ease-out forwards;
}

.statistics-section .statistic-card:nth-child(1) { animation-delay: 0.1s; }
.statistics-section .statistic-card:nth-child(2) { animation-delay: 0.2s; }
.statistics-section .statistic-card:nth-child(3) { animation-delay: 0.3s; }
.statistics-section .statistic-card:nth-child(4) { animation-delay: 0.4s; }

// Card styling overrides
:deep(.el-card__body) {
  padding: 16px;
}

:deep(.el-timeline-item__node) {
  left: -1px;
}

:deep(.el-timeline-item__tail) {
  left: 4px;
}

:deep(.el-timeline-item__wrapper) {
  padding-left: 20px;
}
</style>