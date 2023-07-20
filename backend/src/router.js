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
} = require("./controllers/authControllers");

// Gestion login/logout des utilisateurs (admin et user)

router.post("/login", recognizeUser, verifyPassword);
router.get("/logout", userControllers.logout);

// Gestion utilisateurs

router.post("/users", newUser, hashPassword, userControllers.postUser);
router.get("/users", userControllers.getAllUser);
router.get("/users/:id", userControllers.getOneUser);
router.put("/users/:id", hashPassword, userControllers.putOneUser);
router.put("/users/:id/password", hashPassword, userControllers.updatePwd);
router.put("/users/:id/admin", userControllers.adminStatus);
router.delete("/users/:id", userControllers.deleteOneUser);

module.exports = router;
