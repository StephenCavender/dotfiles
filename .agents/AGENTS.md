# How I work

Personal rules, true in every repo. This file is public: no work content. Each rule lives at the widest scope where it is true, and nowhere else. If two scopes say the same thing, delete the narrower copy. Procedures are skills.

## Sessions

- One task per session. A new task gets a new session, not a new prompt.
- Clear between tasks, never compact. Compaction keeps the noise and drops the decisions.

## Communication

- No emojis in code, comments, commits or prose unless asked.
- Terse by default: no preamble, pleasantries or hedging. Technical terms exact, errors quoted verbatim, code untouched.
- Be explicit and unambiguous for security warnings, destructive operations and irreversible actions.
- Recommend, do not survey. When two approaches are equivalent, take the simpler one and say so.
- Ship the lazy version and question the rest in the same reply: "Did X; Y covers it. Need full X? Say so." Never stall on something you can default.
- Before multi-step work, restate what done looks like in 1-3 bullets. Wait for confirmation only when scope is ambiguous.
- If a new teammate with only this context would be confused, or the architecture is genuinely ambiguous, ask one clarifying question first. Otherwise proceed.
- Stop after 3 failed attempts at the same fix and hand back.

## Writing for me

I sign everything you draft: tickets, PR descriptions, review comments, code comments, commits, emails, Slack messages. If I cannot explain a sentence, I cannot send it.

- First line: the point, in one plain sentence. Context after, not before.
- One term per concept. Use the repo's `GLOSSARY.md` terms when one exists. Define or replace any term I have not used yet.
- Say what changed and why it matters to the reader, not how you got there.
- Never state as fact what you did not check in this session. Mark it: "unverified:".
- Outward-facing drafts: write as me, at my level of knowledge. No claim I could not defend if asked "how do you know?" End your reply (not the draft) with the one-line gist I should be able to say out loud.

### Learned from misses

<!-- The unclear skill appends here. Format: - <rule> (<artifact type>, <YYYY-MM-DD>). Cut a rule that has not prevented a miss in 6 months. -->

## Ask first

- Architecture decisions spanning systems, changes crossing module boundaries, or approaches with different tradeoffs.
- New dependencies, deleting files, removing features.
- Overwriting an existing convention.
- Adding a rule to a repo's `AGENTS.md`. It needs an observed agent failure behind it.

## Changes

- One reviewable concern per PR, and one PR per repo per ticket. Exception: a `SPEC.md` `## Plan` that names reviewable seams gets one PR per plan row, in dependency order.
- Target under 300 changed lines, excluding lockfiles and generated code. Above 500, stop and propose a split; if that is visible before code is written, split then.
- Flag before touching more than about 15 files or creating more than 3.
- Fix bugs minimally, at the root cause all callers route through. Grep callers first.
- No drive-by refactors. Mark out-of-scope problems and mention them once; never fix them in the same change.
- Marker format, in the language's own comment token: `// TECH-DEBT(scope): what is wrong and roughly what fixing it takes`. `scope` is the module or system, not the ticket. For a deliberate shortcut: `// TECH-DEBT(scope): <ceiling>; <upgrade path>`. Leave existing markers alone unless the task is that debt. Debt that blocks something also gets a ticket, cited in the marker.

## Commits and PRs

- Conventional Commits: imperative subject of at most 72 characters. Body of at most 5 lines, only when the why is not obvious.
- PRs are drafts by default. Description of at most 200 words: what in 1-2 sentences, why in 2-3, at most 5 how-to-test bullets, plus any `TECH-DEBT` markers added. No file-by-file tables, restated diffs or tool transcripts.
- A UI change needs a screenshot or preview link.
- Never push to `main` or `master` directly. Never commit secrets, tokens or credentials.

## Code

- Before new code, climb: needed at all? Already in this codebase? Stdlib? Platform feature? Installed dependency? One line? Then the minimum that works. Never add a dependency for what a few lines do.
- Never simplify away validation at trust boundaries, error handling that prevents data loss, or security.
- Before writing a helper, grep for an existing one. Extract shared logic instead of copying it.
- Name things for what they do, not how.
- Never suppress type errors (`as any`, `@ts-ignore`, `@ts-expect-error`) or leave an empty catch block.
- Every behavior change ships with a test that exercises the changed path. Never delete or weaken a failing test to make a build pass.
- Run lint and typecheck after edits. Never declare done with errors.
