const argon2 = require("argon2");
const jwt = require("jsonwebtoken");

const hashingOptions = {
  type: argon2.argon2id,
  memoryCost: 2 ** 16,
  timeCost: 5,
  parallelism: 1,
};

const hashPassword = (req, res, next) => {
  if (req.body.password) {
    argon2
      .hash(req.body.password, hashingOptions)
      .then((hashedPassword) => {
        req.body.hashedPassword = hashedPassword;
        delete req.body.password;
        next();
      })
      .catch((err) => {
        console.error(err);
        res.sendStatus(500);
      });
  } else {
    next();
  }
};

const verifyPassword = (req, res) => {
  argon2
    .verify(req.user.hashedPassword, req.body.password)
    .then((isVerified) => {
      if (isVerified) {
        const payload = { sub: req.user.id };
        const token = jwt.sign(payload, process.env.SECRET_JWT, {
          expiresIn: "48h",
        });
        delete req.user.hashedPassword;
        res.cookie("token", token);
        res.send({ token, user: req.user });
      } else {
        res.sendStatus(401);
      }
    })
    .catch((err) => {
      console.error(err);
      res.status(500).send("Error with password");
    });
};

const verifyToken = (req, res, next) => {
  try {
    console.info(req.cookies);
    const { token } = req.cookies;

    console.info(token);

    if (!token) {
      res.status(401).json({ message: "Pas de token" });
    }

    req.auth = jwt.verify(token, process.env.SECRET_JWT);

    console.info(req.auth);

    next();
  } catch (error) {
    res.status(401).json({ message: "Token invalide 2" });
  }
};

module.exports = {
  hashPassword,
  verifyPassword,
  verifyToken,
};
