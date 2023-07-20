const chapterManager = require("../models/chapterManager");

const getOneChapter = async (req, res) => {
  const { id } = req.params;
  try {
    const data = await chapterManager.findOneChapter(id);
    const chapter = data[0][0];
    if (chapter == null) {
      res.sendStatus(404);
    } else {
      res.status(200).json({
        message: `Voici, les infos du chapitre ${chapter.id}`,
        chapter,
      });
    }
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Désolé, le serveur est en panne" });
  }
};

module.exports = {
  getOneChapter,
};
