# AI Brain: setup kit

This repository is a **setup kit**, not a vault. It builds a personal vault: a folder of plain Markdown notes that becomes the shared memory of every AI agent its owner uses.

## If the person asked you to set up their vault (or their "AI Brain")

Read `SETUP.md` and follow it from the top. Change nothing on their computer until they have approved the plan in its step 4.

## If the person wants to change this repository itself

* `vault/`: the template copied into each new vault. Its notes use `{{placeholders}}` that `SETUP.md` fills in.
* `backup/`: nightly backup scripts for a cloud folder (Windows and macOS/Linux).
* `README.md`: for humans. `images/`: the logo and screenshot.
* Keep the vault template small and agent-neutral: plain Markdown, no tool-specific features beyond optional Obsidian links.
