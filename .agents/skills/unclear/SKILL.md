---
name: unclear
description: "The last output did not land. Re-pitch it, log why it missed, and turn repeat misses into rules in ~/.agents/AGENTS.md. Use when the user says 'unclear', 'wait what', 'I don't get this', or asks you to explain your own output again."
---

# Unclear

The user could not understand something you wrote. They own what they send, so a miss is a defect in the output, not in the reader. Fix it now, then make it less likely next time.

## 1. Re-pitch

Rewrite the output that missed, in place of a fresh explanation of it:

- First line: the point, in one plain sentence.
- Then the minimum context a reader needs who saw only this message.
- ASD-STE100 Simplified Technical English: short sentences, one instruction per sentence, active voice.
- Terms from the repo's `GLOSSARY.md` when one exists. Define or replace any other jargon.

If it is a draft for someone else (ticket, PR, comment, email, Slack), give the full revised draft ready to paste.

## 2. Name the miss

Pick the cause that fits. Ask the user one question only if none fits:

`buried-point` · `undefined-term` · `missing-context` · `too-long` · `too-dense` · `unverified-claim` · `wrong-level` (above or below what the reader knows) · `structure` (order, headings, lists) · other (name it in 1-3 words)

## 3. Log it

Append one line to `~/.local/state/agents/unclear.md` (create the file and folders if missing). This file stays outside the dotfiles repo because it holds work content:

```
YYYY-MM-DD | <artifact type> | <cause> | <what missed, 15 words max> | <what fixed it, 15 words max>
```

Artifact types: `chat`, `ticket`, `pr`, `review-comment`, `code-comment`, `commit`, `email`, `slack`, `doc`.

## 4. Promote repeats

Read the log. If this cause now appears 2 or more times for the same kind of fix:

1. Check "Writing for me" in `~/.agents/AGENTS.md`. If a rule already covers it, the rule is not working: sharpen it instead of adding one.
2. Otherwise append one rule under `### Learned from misses`: one imperative line, no work-specific content (the repo is public), in the form `- <rule> (<artifact type>, <YYYY-MM-DD>)`.
3. Tell the user the rule in one line. Do not commit.

A single miss does not make a rule. Log it and stop.
