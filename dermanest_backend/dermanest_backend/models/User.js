const mongoose = require('mongoose');

// User ka khaka (Structure)
const userSchema = new mongoose.Schema({
  name: { 
    type: String, 
    required: true 
  },
  email: { 
    type: String, 
    required: true, 
    unique: true // Ek email se do account nahi ban sakte
  },
  password: { 
    type: String, 
    required: true 
  },
  profileImage: { 
    type: String, 
    default: "" 
  },
  createdAt: { 
    type: Date, 
    default: Date.now 
  }
});

// Is khake ko 'User' ke naam se export karna
module.exports = mongoose.model('User', userSchema);