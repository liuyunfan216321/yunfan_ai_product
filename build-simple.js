// 简单构建脚本，跳过TypeScript检查
const { execSync } = require('child_process');

try {
  console.log('跳过TypeScript检查，直接构建...');
  execSync('npx vite build', { stdio: 'inherit' });
  console.log('构建完成！');
} catch (error) {
  console.error('构建失败:', error.message);
  process.exit(1);
}