# Agent Herder

Status: Current

**A starter kit of rules and worked examples for building software with AI coding agents.**

MIT license. Nothing to install. It is a folder of documents, three scripts, three
hooks, and one agent definition.

Looking for the troubleshooting side? See the sister kit,
[ops-herder](https://github.com/polecatspeaks/ops-herder).

## In plain words

AI coding agents are fast. They are also very sure of themselves, even when they are wrong.
If one agent writes the code and then checks its own code, it will tell you the work is
great.

Agent Herder is how one small shop keeps its agents honest. The ideas are simple:

- **One agent does the work. A different agent checks it.** The checker starts fresh, with
  no memory of how the work was made.
- **The checker can say no, and the no sticks.** A "REJECT" is a good result. It means the
  check did its job.
- **Work climbs a ladder.** Design, spec, plan, code, review, CI. Each step has its own
  check, and each check hunts a different kind of mistake.
- **Every step has a worked example.** Agents do much better when they can copy good work
  than when they only have rules to follow.
- **Every rule comes with its scar.** That is the story of the mistake that taught the
  rule, so you know why it is there.

You do not need all of it. Start small. Add a piece only when you hit the problem it
solves.

## Pick your path

| You are | Start with |
|---|---|
| New to working with agents | [New to agents? Start here](#new-to-agents-start-here) |
| Already running agents and subagents | [For people who already run agents](#for-people-who-already-run-agents) |

## New to agents? Start here

A few words you will see a lot:

| Word | What it means |
|---|---|
| **Agent** | An AI that can read files, run commands, and write code on its own. |
| **Dispatch** | Sending a second agent off to do one job. |
| **Brief** | The written instructions you give an agent for that job. |
| **Adversarial review** | A check by a fresh agent whose only job is to find what is wrong. |
| **Gate** | A check the work must pass before it moves to the next step. |
| **Ladder / rung** | The ladder is the list of steps work climbs. A rung is one step. |
| **Spec** | A written list of exactly what the work must do. |
| **Major** | A finding serious enough to force a REJECT. |
| **CI** | Continuous integration: the automatic build and test run that fires when code is pushed. |
| **Hook** | A small script your agent tool runs by itself at a set moment, such as the start of a session. |
| **REJECT / APPROVE** | The checker's answer. Both are good results. |
| **Car / train** | A car is one agent building one piece. A train is a set of cars that ship together. |
| **Conductor** | The main session that hands out the jobs. That may be you, or your main agent. |

Three steps to begin:

1. **Read [`ADOPTION.md`](ADOPTION.md), Stage 0.** It tells you what to take on day one.
   It also tells you what to leave alone for now.
2. **Read [`LESSONS.md`](LESSONS.md).** It has seventeen short lessons. Most have the
   story behind them.
3. **Copy the rules you want** from [`process/doctrine.md`](process/doctrine.md) into your
   agent's instruction file. In Claude Code that file is `CLAUDE.md`. Many other tools use
   `AGENTS.md`.

That is enough for your first week. Come back to `ADOPTION.md` when you are about to write
your first design. It will tell you what to pick up next.

**Does it work with my tool?** The documents work with any agent tool that reads written
instructions. The hooks and scripts were built for Claude Code on Windows. Treat them as
patterns to copy. See [Using the scripts and hooks](#using-the-scripts-and-hooks).

## For people who already run agents

**The prior art a new agentic project needs on day one, so it does not pay the founding tax
twice.**

Clone it, submodule it, or drop it in wholesale.

### The problem this exists to kill

A heavily-gated agentic development process is mostly **rules**: red-first, adversarial
review at every rung, honest stops, ledgers, gates. Rules travel easily - they are a
document, you copy it.

**Exemplars do not travel, and rules without exemplars do not bind.**

In a human shop nobody notices, because the exemplars are ambient: you do not need a design
template when you can open last month's design and imitate it. Port only the rules into a
new project and the gap is invisible until work starts failing at whichever rung had no
example to copy.

Then it fails *there specifically*, and it looks like the worker's fault.

> **The founding session that produced this repo spent five adversarial review rounds and
> twelve Major findings on a single design document** - not because the design was hard, but
> because the design rung was the only rung in its ladder with no artifact. Every rung that
> had one (car brief, reviewer brief, state ledger, gating matrix) ran clean on the first
> try. The failures were not randomly distributed. They landed exactly where the scaffolding
> was missing, at the most upstream rung, so everything downstream inherited them.

That is the class: **failure due to a missing workflow artifact**, and its cheapest fix is
prior art someone already wrote.

### The ladder

```
design → design review → spec → spec review → plan → plan review
       → implementer + its reviewer (per car)
       → whole-branch gate → CI
```

Each gate attacks a different failure class at the cheapest point that class can be caught.
The full table is in [`process/the-ladder.md`](process/the-ladder.md). Right-size first: a
small change takes one implementer and one reviewer, not the whole ladder.

### What is in here

| Directory | What it is |
|---|---|
| `process/` | The operating rules - the ladder, the doctrine, the healing loop, and a guide to writing your own constitution. **Rules.** |
| `templates/` | Worked exemplars for every rung: design, spec, plan, briefs, ledgers, gating, tickets, ops. **Examples.** |
| `agents/` | Agent-type definitions, including `car`, the no-delegation implementer. |
| `hooks/` | Session-start hooks that make standing checks unforgettable. |
| `scripts/` | Verdict landing and verification, doc-policy checks. |
| `LESSONS.md` | Every lesson, with the scar that earned it. Read this before adopting anything. |
| `ADOPTION.md` | **Start here.** The staged path, and what NOT to install. |

### Read `ADOPTION.md` first, and take the staging seriously

This repo can hurt you. Dropping all of it into a young project installs ceremony that has
never caught anything there, and an immune system that only adds gates goes autoimmune:
ritual, token cost, friction without catches.

The doctrine in here says explicitly *"start with the right-sized subset, let incidents
install the rest."* **A bootstrap kit that ignores its own doctrine is the first thing you
should distrust.** So `ADOPTION.md` is staged by trigger: what to take on day one, what to
take the first time you write a design, a spec, a plan, a train - and what to leave until
something goes wrong.

### Using the scripts and hooks

They were written for Claude Code and PowerShell. Port their *patterns*, not their syntax.

| File | What it needs |
|---|---|
| `hooks/goodnight-resume-check.sh` | Looks for a resume packet at `.claude/resume-packet.md` in the project. Set `HERDER_RESUME_PACKET` to point somewhere else. Nothing in this kit writes the packet. You, or an end-of-session routine you build, write it using `templates/worked-resume-packet.md`. |
| `hooks/session-start-*.sh` | A POSIX shell. Wire them in as session-start hooks in your agent tool. The CI one needs git and the GitHub `gh` CLI, signed in. The retro one reads `docs/friction-log.md` in your project (copy `templates/friction-log.md` there). |
| `scripts/Land-Verdict.ps1` | Reads the Claude Code session transcript for the current repo. Set `HERDER_TRANSCRIPT_DIR` or pass `-TranscriptPath` if yours lives elsewhere. Uses the [Entire](https://entire.io) checkpoint CLI when it is installed, to cite an independent public copy. Without it you still get the verbatim verdict and its hash, and the landed file says no independent copy is cited. The default transcript path is Windows-style. |
| `scripts/Verify-Verdict.ps1` | Re-checks the hash on a landed verdict. |
| `scripts/DocPolicy.Tests.ps1` | An example doc-policy test. Adapt the rules to your repo. |

### What this is not

- **Not a framework.** Nothing here executes your project. It is documents, briefs, and a
  handful of small scripts.
- **Not stack-specific.** The templates are language-agnostic. Some worked examples use
  `npm` commands; swap in your own.
- **Not a substitute for your own incidents.** Every rule in `LESSONS.md` carries the scar
  that earned it, in someone else's shop. A rule whose scar you cannot imagine happening to
  you is a pruning candidate, not a commandment.
- **Not finished.** Rungs its authors have not yet run are marked honestly. Building an
  artifact for a rung you have never run is inventing prior art you do not have - which is
  the same failure this repo exists to prevent, one rung over.

### Provenance and honesty

The material here comes from two places: a production multi-agent shop whose practice was
tacit and had to be transposed, and a founding session that paid the tax in public and wrote
down what it cost. Every scar in `LESSONS.md` is real. Where a lesson has not yet been
tested outside its origin, it says so.

The originating project is [StarCar](https://github.com/polecatspeaks/StarCar). Its review
verdicts - including five consecutive REJECTs on one document - are public in
[`artifacts/reviews`](https://github.com/polecatspeaks/StarCar/tree/main/artifacts/reviews).
REJECTs are credentials here, not embarrassments: a gate that never rejects is not a gate.

## License

MIT. See [`LICENSE`](LICENSE). Use it, change it, ship it.

Found a rule that did not hold up in your shop? Open an issue. A scar from a second shop is
the most useful thing this repo can get.
