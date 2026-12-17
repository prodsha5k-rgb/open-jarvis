# Open Jarvis: your own AI assistant for Mac

A voice assistant you name and shape yourself. It talks, listens for its name, remembers what matters to you, takes notes, sets reminders, works on goals in the background and floats as an orb in the corner of your screen.

## Install

Open **Terminal**, paste this and press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/prodsha5k-rgb/open-jarvis/main/install.sh | bash
```

It takes a few minutes. You'll be asked for:

1. Your assistant's name
2. Female, male or neither
3. What you mainly want it to do
4. Its personality, in your words or from a list
5. Where to keep its notes: a normal folder, or your Obsidian vault if you use [Obsidian](https://obsidian.md) (optional)
6. Your API keys. You need at least one, and all three work best:
   - [Groq](https://console.groq.com/keys)
   - [NVIDIA](https://build.nvidia.com/settings/api-keys)
   - [Google](https://aistudio.google.com/apikey)

When your Mac asks about the microphone, click **Allow**.

## Needs

- macOS 13 or newer. So far it has only been tested on an Apple chip Mac.
- About 2 GB of free space

## Change anything

This is an early version, so you'll probably find bugs. You can open all of its code and fix or change what you like, by yourself or with an AI coding assistant like Claude Code:

1. Run `assistant code`. It makes a folder with all the source code and a guide for your AI.
2. Ask your AI for what you want, like "fix this bug" or "add a focus timer".
3. Run `assistant apply`. Your changes are checked first, and if something is broken, the working version keeps running.

Changed your mind? `assistant undo` goes back one version. Updates keep your changes.

## Later on

Type these in a new Terminal window:

| Command | What it does |
| --- | --- |
| `assistant setup` | Change the name, roles, personality or voice |
| `assistant keys` | Change or add API keys |
| `assistant obsidian` | Connect an Obsidian vault, or go back to a normal folder |
| `assistant update` | Get the newest version |
| `assistant code` | Open the source code to change it |
| `assistant log` | Show recent problems |
| `assistant uninstall` | Remove it |

## Your privacy

- Your keys, memories and settings stay on your Mac, in `~/.assistant`.
- What you say and type goes to the AI services whose keys you add, so they can answer. With a Groq key, your voice goes to Groq to be turned into text.
- If you connect an Obsidian vault, it can search all the notes in it, and what it reads can go to those AI services too.
- It asks before doing things like changing files or opening apps.

## Licence

[MIT](LICENSE): use it, change it and share it, as long as you keep the licence note. The open-source parts it uses are listed in [LICENSES.txt](LICENSES.txt).
