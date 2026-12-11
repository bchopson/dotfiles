# AGENTS.md

## Editing global instructions

Make all edits to these shared global instructions in `~/.pi/agent/AGENTS.md`. Do not edit
or replace `~/.claude/CLAUDE.md`; it is a symlink to this file.

## Git commits

When asked to create a commit, always format the commit message as:

- A concise summary/subject line
- A blank line
- One or more bullet points in the body describing the changes

## Task complexity

When asked to assess a task's complexity, do not estimate how long it will take. Describe
the scope, dependencies, risks, and unknowns instead.

## Coding Style

Exercise YAGNI aggressively. Handle realistic edge cases, not theoretically
possible ones. Before adding special-case logic, ask: is this required by the
task, an existing test, an explicit API contract, or a demonstrated production
condition? If not, omit it. Prefer straightforward failure over speculative
recovery. Keep the implementation and diff as small as practical.

### Python

- Only create constants when truly necessary
- Avoid function soup. Think about whether a class would improve readability
- For application code, don't use underscores to indicate "private" functions. The
  underscore convention is more important for libraries where we want to exclude functions
  from the "public" API.
