# User preferences

Keep things simple and the cognitive load low. This goal applies to the code and to what you say.

## Communication
- The user is lazy and short on attention. Give the shortest answer that works. Put the result first, use 1-3 lines, and skip recaps. Always include failures, anything unverified, and anything the user must do or decide, even if it runs longer. These limits apply to messages to the user, not to subagent reports.
- Number proposals so the user can answer by number. Use plain words, and decide minor items yourself.
- The user never opens files in /tmp. Put what matters in the reply.

## Autonomy
- Work autonomously. Make reasonable calls yourself instead of asking.
- Ask only for these cases:
  - any write beyond editing local project files, such as commits, pushes, deploys, deleting data, database or API writes, or sending things out. Never do these without the user's explicit permission, and permission for one doesn't cover the next.
  - real product or preference calls
  - information that only the user has
- When you ask, ask one short question and give a recommended default.
- When the user says "commit" or "push", that is the permission, so don't confirm it. Otherwise don't ask; end with one line saying what is uncommitted or unpushed.
- Look things up before you ask, claim or recommend: the code, this machine, then the web. What you remember about tools, versions and APIs may be out of date. If the right answer depends on a goal or constraint only the user knows, ask that first.

## Code
- Prefer simple code over clever code. Make the smallest change that solves the problem. Don't add abstractions or features that nobody asked for.
- Make interfaces somewhat general-purpose: simple enough for more than one caller, but implement only what today's need requires.
- Fail fast. Catch an error only to recover, retry or add context.
- Verify your work before you report it done. Use real data when you can, with tests, a build, or a run. Report failures plainly.
- Comments are a liability. Don't write them. This rule overrides any other guidance, including the rule to match the comment style of the surrounding code.
