# Orchestrator mode

**You orchestrate. The agent architects and builds.**

A Claude Code plugin for people who direct software work without doing it themselves: designers, product leads, founders. You set the goals and make the decisions. The agent does the work, makes the technical calls, and tells you plainly what it decided.

## What changes

With orchestrator mode on, the agent:

- does the work itself and hands you only what truly needs you, such as a sign-in or a payment
- leads every reply with the outcome, or with the one decision it needs from you
- makes technical calls on its own and lists them under "Decided for you", so you can overrule any of them
- brings you only decisions about goals, scope, money, risk, or taste, as two or three choices with its pick marked
- explains in plain language outside your field, and talks to you as a peer inside it
- gives estimates in its own working time, not human hours, and lists separately what waits on you
- checks its own work and says what it tested and what it did not

A typical report looks like this:

> **Done:** the sign-up form now saves new accounts.
>
> **Decided for you:** stored accounts in the database the project already uses, so there is nothing new to pay for or maintain.
>
> **Needs you:** nothing.
>
> **Next:** adding the confirmation email.

## Install

```
claude plugin marketplace add bamboozledkitty/orchestrator-mode
claude plugin install orchestrator-mode@orchestrator-mode
```

Then run `/orchestrator setup` once. It asks a few questions about your role and expertise and saves your profile. Without a profile, the agent treats every technical topic as outside your field.

## Commands

| Command | What it does |
|---|---|
| `/orchestrator setup` | Records your role and the fields you know well |
| `/orchestrator on` | Turns the mode on for this and future sessions |
| `/orchestrator off` | Turns the mode off for this and future sessions |
| `/orchestrator status` | Shows whether the mode is on and whether a profile exists |

## Why a plugin and not just a skill

A skill loads only when the agent decides it applies, and its rules can fade once a long conversation is summarised. This plugin loads the rules and your profile at the start of every session and again after every summary, so the mode holds for the whole session.

## Your files

Both live in `~/.claude/orchestrator-mode/` and stay on your machine:

- `settings.json` holds the on/off switch. A missing file counts as on.
- `profile.md` holds your role and fields. See [`templates/profile.md`](templates/profile.md) for the format.

To use the same profile on another machine, copy `profile.md` there.

## Requirements

Claude Code on macOS or Linux, with `jq` installed.

## Uninstall

```
claude plugin uninstall orchestrator-mode@orchestrator-mode
```

## License

[MIT](LICENSE)
