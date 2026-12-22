# {{name}}'s vault: front door for AI agents

{{name}}'s and the AI's shared memory: plans, decisions, open work and daily notes, in plain Markdown. This file only routes: the content lives in the notes it names.

## Before anything else

1. Read `00 Start Here.md`: why this vault exists, and which notes go with which job.
2. Read `Vault Settings.md`: whether Git is used, who commits, how backups run, and whether {{name}} is a developer.
3. Update the vault at good moments without being asked ("When to update" in `Working Rules.md`).
4. Before changing anything, read `Working Rules.md`. It says how to behave here, how to add a note, and how changes are saved.

## Where to go

| Task | Read |
| --- | --- |
| Start of a working day, "what's on today" | `Jobs/Start the Day.md` |
| {{name}} is done for the day | `Jobs/End the Day.md` |
| Weekly look back | `Jobs/Weekly Review.md` |
| Starting a new project | `Jobs/Start a New Project.md` |
| Goals, plans, "what next" | `North Star.md`, then `Now.md` |
| One project | `Projects/<name>.md` (list in `Projects/Projects.md`) |
| Was this decided before? | `Decisions/Decisions.md`, then the month notes beside it |
| Was this already done? | `Now Done.md` |

## Finding a note from a link

Notes link to each other Obsidian-style: `[[Now]]` means the file `Now.md`, wherever it sits in this folder; `[[Note|Label]]` means `Note.md`. To find one: `find . -name "Note.md"`.

## Picking up where another agent left off

* `Now.md` is the current open work; the latest note in `Daily Notes/` says what happened in the last session.
* If Git is used: `git log --oneline -10` shows the last saved changes, and `git status` shows anything not yet saved. If there are changes you didn't make, tell {{name}} before you start.
