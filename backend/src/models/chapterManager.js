const db = require("./index");

const findOneChapter = (id) => {
  const SQL = "SELECT * FROM chapter WHERE id = ?";
  return db.query(SQL, [id]);
};

module.exports = {
  findOneChapter,
};
