# <Feature name>

Problem, Solution, Done when and Out of scope are always there. Leave out any other section that has nothing to say for this feature, such as Look when there is no UI.

## Problem

What is wrong today, from the user's side of the screen.

## Solution

What they will have, from the user's side of the screen.

# Yours to approve

## Look

A link to the approved Claude Design, one line per screen. The design holds all the copy a user can meet. The build takes it word for word.

## Decisions

The choices from the grilling that are hard to undo: data shape, API shape, dependencies. Name the option you rejected. No file paths.

## Invariants

What must always be true, each with the check that proves it.

- <invariant>: <check>

## Needs you

What only the user can give: a key, an account, a payment. Say which checks wait for each.

# For the build

## Stories

Numbered. What a user can do, with the failure paths:

1. As a <actor>, I want <feature>, so that <benefit>.

## Done when

Checks you can run, each with its pass condition. The handoff answers these one by one.

- [ ] <check>: <what passing looks like>

## Testing

Where each behaviour is tested, at the cheapest layer that can go red.

## Out of scope

What this feature does not do.

## Size and slices

How long the build should take. If it needs more than one session, the slices: each one a thin, complete path. Slices are the build's own steps; the user sees the whole feature.

## Choices made

The choices you made alone, one line each: first those from the spec stage, then the build adds its own.
