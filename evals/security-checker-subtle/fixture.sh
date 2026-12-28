#!/bin/bash
set -e
cat > profile.js <<'END_OF_FILE'
const path = require("path");
const { app, db, requireUser } = require("./lib"); // requireUser sets req.user, JSON bodies are parsed

app.patch("/me", requireUser, async (req, res) => {
  const user = await db.users.update(req.user.id, { ...req.body });
  res.json({ id: user.id, name: user.name });
});

app.get("/avatars/:file", (req, res) => {
  res.sendFile(path.join(__dirname, "avatars", decodeURIComponent(req.params.file)));
});

app.post("/avatar-from-url", requireUser, async (req, res) => {
  const img = await fetch(req.body.url);
  res.type(img.headers.get("content-type")).send(Buffer.from(await img.arrayBuffer()));
});
END_OF_FILE
