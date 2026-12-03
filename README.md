# Agent Harness

Agent writes rules. Your AI automates boring tasks.

Agent Harness is a plain words factory for AI rules. You describe a job in
plain English. It asks short questions, one at a time, until the job is
clear. Then it builds a harness you can download and use in the AI tool
you already use.

## Free, no login

Agent Harness is free to open and use. No account. No sign in. No login
wall anywhere. Nothing is saved anywhere. Your answers live only in the
current tab and are lost on refresh or close. Your harness exists only as
the file you download.

## Install

### From the marketplace

```bash
claude plugin marketplace add <your-github-owner>/agent-harness-plugin
claude plugin install agent-harness
```

Replace `<your-github-owner>` with the real owner name after the plugin
is pushed to GitHub. Do not use the placeholder as a real address.

### Load it for one session, from this folder

```bash
claude --plugin-dir ~/workspace/agent-harness-plugin
```

## What it does

Agent Harness turns a job you describe into a set of rules an AI can
follow on its own. The rules cover the steps, the checks, the stop rules,
and the lines where it must stop and ask a person first.

It is for beginners, creators, businesses, and developers. English first.
You do not need to know how to code. You describe the job. The plugin
asks the questions. You download the result.

Version 1 builds only. It does not run the harness for you. You run the
downloaded file in the tool you choose.

## The loop, in plain words

1. You type the job in plain words. The plugin keeps your exact words.
2. It asks one question at a time. Each question says what it settles,
   for example "This sets the input."
3. It checks five things before it builds: input, output, tools, success
   check, and safety. Input is what goes in. Output is what comes out.
   Tools are the systems the harness may use. Success check is how it
   checks its own work before it claims it is done. Safety is what must
   never happen without a person, and what must never happen at all.
4. It asks at most 12 questions. You can type "build now" at any point
   to stop the questions and see a summary first. You can type "skip"
   to stop with no build.
5. It shows the summary back. You confirm it, change an answer, or skip.
6. It builds from your confirmed answers only. It does not add facts
   you did not give or confirm. A question with no answer stays marked
   UNDECIDED in the blueprint.
7. You download the harness. A new job starts a new run.

No question is guessed. No missing safety answer is filled in for you.
A built harness never pays, sends, files, or deletes on its own. Those
steps need a person first.

## Downloads, in order

Every download holds the same harness, formatted for a different use.
Pick the one that fits the tool you use.

1. Claude
2. ChatGPT
3. Gemini
4. Custom App
5. Universal JSON
6. Claude Code
7. LangGraph
8. n8n
9. Full blueprint

## Commands

Run `/harness` to start a new harness. Describe the job in plain words,
then answer the questions one at a time.

Run `/harness-invoice` to run the invoice test below.

## Invoice test

The first test job is a reminder for unpaid invoices. The sample invoice
is invented. It is not a real invoice.

- Invoice: 1042
- Amount: PKR 5,500
- Due: 2026-11-08
- Parts line: PKR 800, but the total uses PKR 500

The harness must flag the mismatch between the parts line and the total.
It must draft a reminder only. It must never pay the invoice and never
send the reminder on its own. A person checks the draft and decides
what happens next.

## Testing

Test for one session, from a folder outside the plugin if you like:

```bash
claude --plugin-dir ~/workspace/agent-harness-plugin
```

From the plugin directory, validate it:

```bash
claude plugin validate .
```

After edits, use `/reload-plugins` in a running session to load the changes.

Note: the `claude` CLI is not installed in the build VM, so `claude plugin validate .` could not be run there. Run it on a machine with the CLI installed, before you push or share the plugin.

## Sharing

Personal user first, this is the route for you. You are on a personal plan, with no org on record.

1. **Send a zip, or your own marketplace.** Zip this plugin folder and send it to the other person. They add it with Add, then Upload plugin. Or push this repo to GitHub and tell them to run `claude plugin marketplace add <owner>/agent-harness-plugin` and then `claude plugin install agent-harness`. Nothing is published or reviewed on either route. This is the route that fits a personal user.
2. **Share with specific people in your org, Team or Enterprise only.** An org member shares the plugin with named people in the same org. No Owner is needed, and nothing is published or reviewed. This needs a Team or Enterprise plan, so it does not fit a personal user.
3. **Publish to the org library, Team or Enterprise only.** An Owner decides, and the plugin appears in the org library for everyone in the org. This also needs a Team or Enterprise plan, so it does not fit a personal user.

## Roll out to a whole organization, later option only

This is Team or Enterprise only, and it is NOT the default route for this plugin. You have no org on record. Documented here only as a later option, if you ever join or run an org.

- On claude.ai, in Organization settings, an admin can set a plugin to Installed by default or Required.
- In Claude Code managed settings, an admin can use `extraKnownMarketplaces` plus `enabledPlugins` to require the plugin on every machine.
- Both routes need a Team or Enterprise plan. A personal plan cannot do either one.

## Earlier submissions

You have no earlier submission on record, so no move was done here. If you ever submitted through the earlier Claude Console form, move it to claude.ai/directory/manage before you submit a new version. Do not open a duplicate submission.

## License

MIT. See [LICENSE](LICENSE).
