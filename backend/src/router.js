const express = require("express");

const router = express.Router();

// const phoneControllers = require("./controllers/itemControllers");

// router.get("/items", itemControllers.browse);
// router.get("/items/:id", itemControllers.read);
// router.put("/items/:id", itemControllers.edit);
// router.post("/items", itemControllers.add);
// router.delete("/items/:id", itemControllers.destroy);

const userControllers = require("./controllers/userControllers");
const { newUser, recognizeUser } = require("./middlewares/userMiddlewares");
const {
  hashPassword,
  verifyPassword,
  verifyToken,
} = require("./middlewares/authMiddlewares");

const chapterControllers = require("./controllers/chapterControllers");

// Test route

router.get("/api", function (req, res) {
  res.send("hello world");
});

// Gestion login/logout des utilisateurs (admin et user)

router.post("/api/login", recognizeUser, verifyPassword);
router.get("/api/logout", userControllers.logout);

// Gestion inscription utilisateur

router.post("/api/users", newUser, hashPassword, userControllers.postUser);

// authentication wall : verifyToken is activated for each route after this line
router.use(verifyToken);

// Gestion des utilisateurs
router.get("/api/users", userControllers.getAllUser);
router.get("/api/users/:id", userControllers.getOneUser);
router.put("/api/users/:id", userControllers.putOneUser);
router.delete("/api/users/:id", userControllers.deleteOneUser);

// Gestion des chapitres

router.get("/api/chapters/:id", chapterControllers.getOneChapter);
router.put("/api/save/:id", userControllers.putSaveOneUser);

module.exports = router;
