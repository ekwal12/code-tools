---
name: new-repo
description: Creates one or more GitHub repositories with the user's own GitHub sign-in, and can upload a project to them. Use when the user asks to make a repo, put a project on GitHub, or runs /new-repo. Always shows the plan and waits for a yes first.
---

# New repo

Request: $ARGUMENTS

This uses GitHub's `gh` tool on the user's own computer.

## 1. Check
Run `gh --version` and `gh auth status`. If `gh` is missing, point the user to https://cli.github.com. If it is not signed in, ask them to run `gh auth login` themselves in a terminal. Never ask for a password or token, never print one, and stop until this works. Some cloud sessions do not allow creating repos; if GitHub refuses, say so and do not look for a way around it.

Get the account name with `gh api user --jq .login`. For each repo, run `gh repo view OWNER/NAME`. If it already exists, leave it alone and tell the user.

## 2. Look before uploading
Skip this if the repos will be empty. Otherwise check the folder that will be uploaded, including git history, for `.env` files, keys, tokens, webhooks, passwords, real names, emails and very large files. Name the file and kind of anything found, never the value. Do not upload until it is dealt with. A `.gitignore` does not remove something already committed.

## 3. Show the plan and wait
Show a table: name, public or private, description, and which folder will be uploaded or "empty". Use private unless the user said public. If any is public, say that anyone can see and copy it.

Then ask for a yes and end your turn. The first request is not the yes. Create only what was in the approved plan; if it changes, show it again.

## 4. Create
One at a time, for an empty repo:

```bash
gh repo create OWNER/NAME --private --description "TEXT"
```

Use `--public` in place of `--private` where that was approved. To upload a folder that already has commits, add `--source "FOLDER" --remote origin --push`. If the folder has no commits yet, run `git init -b main`, add the checked files and commit first. If it already has an `origin`, ask before changing it.

Stop at the first error and report what was and was not created. Never delete, rename, overwrite, force-push or change the visibility of a repo with this skill.

## 5. Report
List each repo with its link, whether it is public or private, and whether files were uploaded. Confirm with `gh repo view` rather than assuming.
