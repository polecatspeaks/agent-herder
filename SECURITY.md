# Security Policy

Status: Current

## What this covers

Agent Herder is a folder of documents, three scripts, three hooks, and one agent
definition. Nothing here installs itself, but the scripts and hooks do run on your machine
once you wire them in. A security problem here is one of these:

- A script in `scripts/` or a hook in `hooks/` that could run something it should not,
  expose secrets or session transcripts, or be tricked by crafted input such as a file
  name or transcript content.
- A rule, a template, or the agent definition in `agents/` that could lead an agent to
  leak secrets, credentials, or private data, or to make a destructive change.
- Private details that were committed by mistake, such as a company name, a system name,
  or customer data.

A rule that is simply wrong or unhelpful is not a security problem, and neither is an
ordinary script bug. Open a normal issue for those. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Supported versions

Only the latest commit on `main` is supported. There are no releases to patch.

## How to report

Please do not open a public issue for a security problem.

Report it privately with GitHub's private vulnerability reporting:

1. Go to the [Security tab](https://github.com/polecatspeaks/agent-herder/security) of
   this repository.
2. Click **Report a vulnerability**.
3. Say which file is involved, what could go wrong, and how you found it.

Leave out company names, system names, and customer data. The report almost never needs
them.

## What happens next

This kit is kept by one person, so there is no promised response time. If the report holds
up, the fix lands on `main`.
