---
name: writing-for-agents
description: "How to write text that agents read: skills, AGENTS.md, CLAUDE.md, instructions.md and docs for agents. Use when creating or editing any of them."
---

# Writing for agents

An agent reads every word, takes it literally, and cannot ask what you meant.
Write for that reader.

## Say what to do
- Give the goal and the check that proves it is done ("Done when ..."). The
  agent picks the steps.
- Leave the exact command to the agent. Give it only when the exact form is
  the gotcha, and say why.
- Say each rule once, in the one place it belongs. Point to another skill by
  name; do not copy it.
- Give the reason for a rule in one clause, so the agent can handle a case the
  rule did not foresee.

## Keep it short
- Short sentences, one idea each. The same word for the same thing every time.
- Cut what an agent already does by default. A line that changes nothing still
  costs attention in every session.
- Put detail needed only sometimes in a separate file, linked from the point
  where it is needed.

## Skills
- The description decides when the skill loads. Start with what it does, then
  "Use when ..." with the words a user really types. Say when not to use it if
  a near case would trigger it.
- Keep SKILL.md under about 100 lines. Name only skills, tools and files that
  exist on every machine the skill runs on.
- Set `disable-model-invocation: true` on a skill the user must start.

## Check before you finish
- Read it as a new agent with no context: can it act on every line?
- In a public repo, leave out work names, hosts, people and tokens.
