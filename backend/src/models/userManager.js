const db = require("./index");

const createUser = (user) => {
  const SQL = "INSERT INTO user(name, email, hashedPassword) VALUES (?, ?, ?)";
  return db.query(SQL, [user.name, user.email, user.hashedPassword]);
};

const findByEmail = (user) => {
  const SQL = "SELECT * FROM user WHERE email = ?";
  return db.query(SQL, [user.email]);
};

const findAllUser = () => {
  const SQL = "SELECT * FROM user";
  return db.query(SQL);
};

const findOneUser = (id) => {
  const SQL =
    "SELECT id, lastname, firstname, email, birthday, adminStatus FROM user WHERE id = ?";
  return db.query(SQL, [id]);
};

const updateUser = (user) => {
  const SQL = "UPDATE user SET name = ?, email = ? WHERE id = ?";
  return db.query(SQL, [user.name, user.email, user.id]);
};

const updateSaveUser = (user) => {
  const SQL = "UPDATE user SET save = ? WHERE id = ?";
  return db.query(SQL, [user.save, user.id]);
};

const deleteUser = (id) => {
  const SQL = "DELETE FROM user WHERE id = ?";
  return db.query(SQL, [id]);
};

module.exports = {
  createUser,
  findByEmail,
  findAllUser,
  findOneUser,
  updateUser,
  updateSaveUser,
  deleteUser,
};
