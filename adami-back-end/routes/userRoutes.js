const express = require('express');
const { getUsers, createUser, updateUser, loginUser, signupUser } = require('../controllers/userController');
const router = express.Router();

router.route('/').get(getUsers).post(createUser);
router.route('/:id').put(updateUser);
router.post('/login', loginUser);
router.post('/register', signupUser);

module.exports = router;
