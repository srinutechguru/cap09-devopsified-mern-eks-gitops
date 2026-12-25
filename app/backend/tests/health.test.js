const assert = require('assert');
const app = require('../src/server');

assert.strictEqual(typeof app, 'function', 'Express app should export a function');
console.log('[OK] cap09-mern-backend unit test passed.');
