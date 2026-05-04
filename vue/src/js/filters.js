export function formatDate(date, isShowTime = true) {
    if (!date) {
      return '';
    }
    const standardDate = new Date(date);
  
    const options = {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit',
    };
  
    if (isShowTime) {
      Object.assign(options, {
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hour12: false, // 使用24小时制
      });
    }
  
    return new Intl.DateTimeFormat('zh-CN', options).format(standardDate);
  }