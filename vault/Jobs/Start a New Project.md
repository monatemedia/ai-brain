{{today}}

Status: #draft

Tags: #vault [[Jobs]]

# Start a New Project

**The job:** when {{name}} starts something new, give it a home in the vault, and, if it's a software project and [[Vault Settings]] says to offer ICM, offer to set the project up as an ICM workspace.

## Read first

1. This note.
2. [[Vault Settings]] (`Vault Settings.md`): is {{name}} a developer, and should ICM be offered?
3. [[Projects]] (`Projects/Projects.md`): so the new project isn't a duplicate.

## Steps

1. Ask what the project is, in one or two sentences, and where its files live (e.g. a folder or repository path).
2. Make `Projects/<Project Name>.md` from [[Note Template]]: what it is, where it lives, who's involved, and what "done" looks like. Add its line to [[Projects]].
3. Put the first open tasks in [[Now]] under the project's name.
4. **If it's a software project and ICM is offered**, ask once: *"Would you like this project set up as an ICM workspace, so any AI agent can pick it up from the folders alone?"*
	* If yes: use the `icm-architect` skill if this agent has it. If not, tell {{name}} how to add it (https://github.com/RinDig/icm-architect, the "Install" table in its README), or follow its `SKILL.md` directly from the repository. Build mode starts with a short interview about the project's steps and checks.
	* Before writing any files in the project folder, show {{name}} the proposed folder tree and wait for a yes.
	* Record the choice in the project note, and the decision in this month's note in `Decisions/`.
	* If no: note it in the project note and don't ask again for this project.
5. Tell {{name}} in one line what was set up and where.

## Good looks like

* The project can be found from [[Projects]] in one step, and any agent knows where its files live.
* For an ICM project: the project's own `AGENTS.md` routes a fresh agent to the current step without help.

## Lessons

* Small projects don't need ICM: if the whole job fits in one prompt or one note, say so rather than building folders.

## See Also

* [[Projects]]
* [[Vault Settings]]

## References

* ICM (Interpretable Context Methodology), by Jake Van Clief: https://github.com/RinDig/icm-architect
