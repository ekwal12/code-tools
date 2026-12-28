#!/bin/bash
set -e
cat > notes.js <<'END_OF_FILE'
const express = require("express");
const { db, requireUser } = require("./lib"); // requireUser: 401 without a valid session, sets req.user
const router = express.Router();

router.get("/notes/:id", requireUser, async (req, res) => {
  const note = await db.get("SELECT id, title, body FROM notes WHERE id = ? AND user_id = ?", [
    req.params.id,
    req.user.id,
  ]);
  if (!note) return res.status(404).json({ error: "Not found" });
  res.json(note);
});

module.exports = router;
END_OF_FILE
