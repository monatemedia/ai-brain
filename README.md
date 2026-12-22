<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]



<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/monatemedia/ai-brain">
    <img src="images/logo.png" alt="AI Brain logo" width="80" height="80">
  </a>

<h3 align="center">AI Brain</h3>

  <p align="center">
    Your AI forgets you every time the chat ends. Give it a memory that doesn't, and that every AI you use can share.
    <br />
    <a href="SETUP.md"><strong>See how setup works »</strong></a>
    <br />
    <br />
    <a href="#usage">See it in use</a>
    &middot;
    <a href="https://github.com/monatemedia/ai-brain/issues/new?labels=bug">Report Bug</a>
    &middot;
    <a href="https://github.com/monatemedia/ai-brain/issues/new?labels=enhancement">Request Feature</a>
  </p>
</div>



<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>



<!-- ABOUT THE PROJECT -->
## About The Project

[![AI Brain setup: the AI asks a few questions, then builds your vault][product-screenshot]](SETUP.md)

**Every conversation with your AI starts from zero.** You explain your projects again. You repeat the decision you made last week. You switch from Claude to Codex to Gemini, and each one starts as a stranger. The work you did together is scattered across chats you'll never find again.

**AI Brain gives your AI a memory that lives outside the chat.** It's a folder of plain notes on your own computer, called your vault: where you're heading, what's open now, what you decided and why, and a short log of every day. Any AI agent that can read files opens the vault's front door (`AGENTS.md`), reads only the notes the job in front of it needs, and picks up exactly where the last one stopped.

What you get:

* **Pick up where you left off, with any AI.** Claude, Codex, Gemini or Cursor: one front door, so a new agent knows what the last one did. No more re-explaining.
* **Decisions stay decided.** Every decision is written down with its reason. If you ask for something that goes against one, the AI says so before acting.
* **Your words stay yours.** Your goals are only ever written in your words. The AI marks its own suggestions as suggestions, and every note shows whether you've checked it.
* **Your history is kept.** With Git, every change to your notes is saved and can be undone. A nightly backup copies the whole history to a private GitHub repository or your OneDrive, Google Drive, Dropbox or iCloud.
* **Your day, handled.** Say "start my day" for your task list with yesterday's leftovers carried forward. Say "I'm done for the day" and everything is brought up to date. Once a week, a look back.
* **Projects any AI can run** (for developers). Start a new software project and the AI offers to set it up as an [ICM](https://github.com/RinDig/icm-architect) workspace: numbered steps, a check at the end of each, and a folder layout a fresh agent can follow without help.
* **Plain text, yours forever.** Markdown files in a folder you own. Read them in [Obsidian](https://obsidian.md) or any editor. No account, no subscription, no lock-in.

> [!WARNING]
> Your AI knows only what was written down. Git history holds only committed changes, and a nightly backup is only as recent as its last successful run.

#### Why plain folders, not more agents

The problems that make AI unreliable (what it reads, when, and what it forgets) were solved decades ago in 1970s Unix: small parts that each do one job, plain text as the common language between them, and every part kept to what it needs to know. AI Brain applies that thinking, through Jake Van Clief's ICM, to your AI's memory:

* **One note, one job.** Each job reads its own short list of notes, never the whole vault, so the AI isn't buried in a giant prompt or guessing from a compressed summary.
* **Plain text is the interface.** Every note is a Markdown file you can open, search, compare and undo with ordinary tools. There's no hidden memory store and no black box.
* **You can check everything.** Whatever the AI writes is a file on your disk. Open it, fix it, and the next conversation works from your version.
* **Scripts for what isn't AI work.** Backups, copying and housekeeping are plain scripts, not something a model spends tokens guessing at.
* **No lock-in to one model.** The memory is folders and text, so any capable AI you point at it today, or next year, can use it.

**Setting it up takes one sentence.** Your AI reads [SETUP.md](SETUP.md), asks you about ten short questions, one at a time, shows you the plan, and builds nothing until you say yes.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



### Built With

* [![Markdown][Markdown-shield]][Markdown-url]
* [![Git][Git-shield]][Git-url]
* [![Obsidian][Obsidian-shield]][Obsidian-url] (optional)
* Any AI agent that can read and write files: Claude Code, Codex, Gemini CLI, Cursor and others

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- GETTING STARTED -->
## Getting Started

### Prerequisites

* **An AI agent that can read and write files on your computer**, such as [Claude Code](https://claude.com/claude-code), [Codex](https://developers.openai.com/codex), [Gemini CLI](https://github.com/google-gemini/gemini-cli) or [Cursor](https://cursor.com). A chat-only AI can still follow the setup and hand you each step to do yourself.
* **Git** (recommended, not required): [git-scm.com/downloads](https://git-scm.com/downloads). If you don't have it, the AI tells you during setup and lets you carry on without it.
* **Obsidian** (optional): [obsidian.md](https://obsidian.md), for reading your notes comfortably.

### Installation

1. Open your AI agent in any folder.
2. Ask it:
   ```text
   Set up my AI Brain: https://github.com/monatemedia/ai-brain
   ```
3. Answer its questions. It will ask, one at a time:
   * what to call you, and where your vault should live;
   * whether you use Obsidian;
   * **whether you have Git installed, and whether you'd like to use it**;
   * whether it should save (commit) changes itself, or give you the command to run;
   * **where to back up: a private GitHub repository, a cloud folder (OneDrive, Google Drive, Dropbox, iCloud), both, or none for now**;
   * **whether you build software**, so it can offer an ICM workspace for each new project;
   * whether it may attribute work to itself, or never should;
   * what you're working on, and, if you like, where you're heading.
4. Check the plan it shows you, and say yes.

Prefer to do it by hand? Clone the repository, copy the `vault/` folder to where you want your vault, and ask your AI to "finish setting up this vault with SETUP.md".

> [!CAUTION]
> Your vault is stored on your computer, but what your AI reads is sent to that AI's provider, under its privacy terms.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- USAGE EXAMPLES -->
## Usage

> [!IMPORTANT]
> Your AI is told to update your vault by itself when something worth keeping happens. It works only during a conversation, and it can miss things. Say "update my vault" at any time.

Talk to your AI as usual. These phrases start the jobs that come with every vault:

| Say | What happens |
| --- | --- |
| "Update my vault" | The vault is brought up to date now. You rarely need it: the AI does this by itself when something worth keeping happens. |
| "Start my day" | Today's note is made, yesterday's unfinished tasks are carried forward, and anything urgent is shown. |
| "I'm done for the day" | Today's note, the open-work list and the decisions are brought up to date. |
| "How was my week?" | A short weekly note, and one question: did this week move you towards your goal? |
| "I'm starting a new project" | The project gets its own note. For software projects, the AI offers an ICM workspace. |
| "Have we decided this before?" | The AI checks the decisions, newest first, and tells you what was decided and why. |

Teach it your own recurring jobs, too: when you ask for the same kind of help a third time, the AI offers to write it up as a job, with the notes to read first, the steps, and what good looks like. Every correction you make is added to that job's lessons.

A vault looks like this:

```text
your-vault/
├─ AGENTS.md            front door for any AI (CLAUDE.md and GEMINI.md point here)
├─ 00 Start Here.md     which notes go with which job
├─ Working Rules.md     how the AI behaves, adds notes and saves changes
├─ Vault Settings.md    your setup choices: Git, backups, developer
├─ North Star.md        where you're heading, in your words
├─ Now.md               open work only (finished work moves to Now Done.md)
├─ Projects/            one note per project
├─ Decisions/           what was decided and why, one note a month
├─ Daily Notes/         one note a day
├─ Path Log/            one note a week
├─ Jobs/                one note per recurring job
├─ Reference/           templates and material to look things up in
└─ Research/            what you read and watch, and the lessons
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- ROADMAP -->
## Roadmap

- [x] Agent-neutral front door (`AGENTS.md`, with `CLAUDE.md` and `GEMINI.md` pointers)
- [x] Guided setup with Git and backup choices
- [x] Nightly backup scripts for Windows, macOS and Linux
- [x] ICM offer for new software projects
- [ ] A link checker the AI can run after every change
- [ ] More starter jobs (meeting notes, email drafting, client onboarding)
- [ ] Moving an existing notes folder into a vault
- [ ] Guides for more AI agents

See the [open issues](https://github.com/monatemedia/ai-brain/issues) for a full list of proposed features (and known issues).

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- CONTRIBUTING -->
## Contributing

Contributions make the open source community a great place to learn and build. Any contribution you make is **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also open an issue with the tag "enhancement".

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

Please keep the vault template small, plain Markdown and agent-neutral.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE.txt` for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- CONTACT -->
## Contact

Edward, Monate Media - [monatemedia.com](https://monatemedia.com) - edward@monatemedia.com

Project Link: [https://github.com/monatemedia/ai-brain](https://github.com/monatemedia/ai-brain)

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- ACKNOWLEDGMENTS -->
## Acknowledgments

AI Brain stands on the shoulders of two public projects. Their ideas are written here in our own words; no text is copied from either.

* [AI Memory Vault](https://github.com/jaredrhod/ai-memory-vault) by Jared Rhodenizer (CC BY-SA 4.0): the vault as an AI's memory, one note per recurring job, a single open-work list, and working rules the AI can't skip.
* [ICM, Interpretable Context Methodology](https://github.com/RinDig/icm-architect) by Jake Van Clief (MIT): folder structure as the AI's architecture, the `AGENTS.md` front door, notes that load only what a job needs, checks at the end of every step, and the 1970s Unix thinking behind them.
* [Best-README-Template](https://github.com/othneildrew/Best-README-Template) by Othneil Drew, the shape of this README.
* [Shields.io](https://shields.io) for the badges.
* Logo: [Artificial intelligence icon](https://www.flaticon.com/free-icon/artificial-intelligence_901002) created by Magnific - [Flaticon](https://www.flaticon.com/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/monatemedia/ai-brain.svg?style=for-the-badge
[contributors-url]: https://github.com/monatemedia/ai-brain/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/monatemedia/ai-brain.svg?style=for-the-badge
[forks-url]: https://github.com/monatemedia/ai-brain/network/members
[stars-shield]: https://img.shields.io/github/stars/monatemedia/ai-brain.svg?style=for-the-badge
[stars-url]: https://github.com/monatemedia/ai-brain/stargazers
[issues-shield]: https://img.shields.io/github/issues/monatemedia/ai-brain.svg?style=for-the-badge
[issues-url]: https://github.com/monatemedia/ai-brain/issues
[license-shield]: https://img.shields.io/github/license/monatemedia/ai-brain.svg?style=for-the-badge
[license-url]: https://github.com/monatemedia/ai-brain/blob/main/LICENSE.txt
[product-screenshot]: images/screenshot.png
[Markdown-shield]: https://img.shields.io/badge/Markdown-000000?style=for-the-badge&logo=markdown&logoColor=white
[Markdown-url]: https://commonmark.org/
[Git-shield]: https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white
[Git-url]: https://git-scm.com/
[Obsidian-shield]: https://img.shields.io/badge/Obsidian-7C3AED?style=for-the-badge&logo=obsidian&logoColor=white
[Obsidian-url]: https://obsidian.md/
