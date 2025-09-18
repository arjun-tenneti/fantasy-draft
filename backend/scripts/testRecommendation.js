require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const { getSmartRecommendation } = require('../src/services/recommendationService');

async function testRecommendation() {
  try {
    const recommendation = await getSmartRecommendation();
    console.log('Recommendation:', recommendation);
  } catch (err) {
    console.error('Error:', err.message);
  } finally {
    process.exit();
  }
}

testRecommendation();
