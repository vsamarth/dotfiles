---
name: feature
description: "How a feature goes from idea to merge: research, design, grilling, spec, build, finish. Use when the user asks for a feature, or for a change too big to show them within the hour."
---

# Feature

A feature has two gates, and both belong to the user: they approve the **spec**, and they say **merge**. Between the gates you work alone. You stay the user's contact from start to end.

## 1. Spec, with the user

Work in the feature's worktree (git-craft), in one context from research to spec.

1. **Research.** Find the facts yourself: the repo, its product doc and glossary, its approved designs, outside docs. Run long reading in a background subagent. Done when every question you still have is a decision, not a fact.
2. **Draft the design**, when the feature has UI. Make a first draft of every screen in Claude Design, on the project's approved designs and scales. Put all the copy a user can meet in it, in its final words: every state, error and empty screen, and each email or message. Make a flow clickable when it must be tried. Give the user the link: they change the design there by tagging Claude. Go on to step 3 while they do. Done when the user says the design is done, and you have read it and its comments again and told them what you took from it.
3. **Grill.** Name the domain's terms and pin down what each one means. Then question the plan until nothing is left assumed. Ask only what belongs to the user: decisions that are hard to undo, and invariants (what must always be true). Decide the rest yourself and list it in the spec. Ask each round with the question tool, your recommendation first. Done when the user confirms that nothing of theirs is left assumed.
4. **Write the spec** from [SPEC-TEMPLATE.md](SPEC-TEMPLATE.md), as `SPEC.md` at the worktree root. It is synthesis only: a new question goes back to step 3. Done when the user approves it.

## 2. Build, alone

Hand the build to a fresh context with `SPEC.md` as its brief: a subagent in the worktree, or a session of its own for long work. Slices are your own steps: build them all, then finish once. The user looks at the whole feature, not at each slice. Take the copy from the design, word for word.

Go back to the user for three reasons only:

- a choice that is hard to undo and that the spec does not cover;
- the spec is wrong: it cannot be built as written, or it will pass twice its size;
- something only they can do: a key, an account, a payment.

For all else, decide, add the choice to the spec's "Choices made", and go on.

Done when every "Done when" check passes.

## 3. Finish, alone

The user will try the feature and will not read the code. So the pull request must need no reading: proven, reviewed and simple. Proof counts for one commit: after any change, run it again.

1. **Prove.** Run every "Done when" check, and use the feature in the running app as a user does (the repo's verify skill, if it has one). Keep the evidence: output and screenshots. Done when each check has evidence from the final commit, or says "not checked" with the reason.
2. **Review.** A reviewer with a fresh context reads the diff against the spec and against the repo's review rules as they are on main. Then run the security review. Fix each finding in every place its class occurs, or answer it with a reason. Later rounds read only what changed. If Important findings remain after three rounds, stop and tell the user what you tried. Done when a round finds nothing Important.
3. **Simplify.** Run the `simplify` skill on the diff, and clean the history as git-craft says. Done when a pass proposes no change and step 1 passes again.
4. **Open the pull request** as git-craft says. Add how to revert it, and each review finding with its answer. Done when CI is green on the final commit.

Then tell the user, in this order:

1. A link to try it, and what to click.
2. What you did not check.
3. The choices made, hard-to-undo ones first.
4. What needs them, as options.

The user comments, you fix, you run steps 1 to 4 again for what changed, and you show only what changed. When they say merge: move decisions that last into the glossary or docs, remove `SPEC.md` so it does not reach main, merge and clean up as git-craft says, then remove memory entries the merge made out of date.
