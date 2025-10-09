const { DataTypes } = require('sequelize');
const { connection } = require("./config.db");


const Profile = connection.define('profile', {
  nombre: {
    type: DataTypes.STRING,
    allowNull: false,
    unique: true
  }
}, {
  tableName: 'profiles'
})


module.exports = { Profile };
