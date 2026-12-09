---
name: git-craft
description: "How to work with git: a worktree per task, commits, pull requests and merging. Use when starting work on a change, committing, opening or describing a pull request, or merging."
---

# Git craft

The repo's own style wins over anything here.

## Start

Open a worktree for the task with the EnterWorktree tool, named after the change, such as `fix-sign-in-error`. Main stays free. A repo with no commits has nothing to branch from: make the first commit on main, then open the worktree.

## Commits

- One logical change per commit, and each commit passes the repo's checks on its own: the build, tests, linters and type-check that its CI or README runs. A rename, a refactor and a change in behaviour are separate commits; a change and its tests are one.
- To split one file across commits, use no patch files: commit everything as a safety commit S, run `git reset <base>`, then build each commit (Edit, or `git checkout S -- <path>`) and commit it. Finish with `git checkout S -- .` for the rest. `git diff S` must be empty.
- Check every commit: with nothing left in `git status`, check out each commit of `git rev-list --reverse <base>..HEAD` in turn and run the repo's checks on it, then switch back to the branch.
- Subject: lowercase, the effect, about 50 characters: `auth: reject sign-in for unverified emails`. Add a body only when there is a why to give: the problem, the alternative you rejected, and only the checks that actually ran.

## Pull requests

Short, in three parts:

1. What changed: the smallest view that shows it (a shaped diff, a call tree or a file tree), with a sentence.
2. Proof: what ran, with its real output; before and after where you can; what you did not verify.
3. Risk: what could break, and whether it is hard to undo.

## Merge and clean up

- Ask the user before merging into main. Merge by rebase: rebase the branch on main, then fast-forward main.
- Then remove the worktree (ExitWorktree) and delete the branch with `git branch -d`.
- Remove a subagent's worktree and branch as soon as its commits are on your branch.
- Rewrite history only on your own branches, and push those with `--force-with-lease`. On shared branches, add commits only.
