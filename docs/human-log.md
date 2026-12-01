# Human log

Every action a person took in this factory. The last column names one of the three human decisions
(**deploy to production**, **spend above the cap**, **destructive data change**), or **setup** for
building the harness, or **product owner wish** for a wish. Agents never write here. Times are Bucharest time.

| When | Who | Action | Decision |
|---|---|---|---|
| 2026-11-13 21:21 | Diana | Created the public repo `DianaHutuleac/software-factory` and pushed the first commit (README, `.gitignore` keeping `private/` out). | setup |
| 2026-11-13 | Diana | Turned on secret scanning with push protection and Dependabot alerts. | setup |
| 2026-11-13 | Diana | Set Actions workflow permissions to read-only; left "allow Actions to create and approve pull requests" off. | setup |
| 2026-11-13 | Diana, Vlad | Session 1: confirmed team split and the shop track; chose Render plus Neon, Sonnet for planner and writer and Opus for the reviewer, a 35 USD monthly cap with an alert at 20 USD, and audit records as ticket comments plus run artifacts. | setup |
| 2026-11-13 | Diana | Opened the session 1 PR (plan, factory threat model, agent rules, issue forms, this log). | setup |
| 2026-11-13 21:22 | Diana | Invited `pseudocod` (Vlad) as collaborator with Write access, not Admin. | setup |
| 2026-11-13 22:36 | Diana | Reviewed and merged PR #1 (session 1 documents) into `main`. | setup |
| 2026-11-13 23:10 | Diana | Session 2: opened the PR with the agent workflows (planner, writer, ci, reviewer, deploy, audit) and first drafts of the agent prompts, written with Claude Code (Fable 5.2). | setup |
| 2026-11-15 20:21 | Diana | Merged PR #3 (session 2 workflows) into `main`. No second person reviewed it before the merge; Vlad reviews it after the fact. | setup |
| 2026-11-15 | Diana | Added the factory's settings: three GitHub Apps (planner, writer, reviewer) installed on this repository only, the environments `factory-think`, `factory-act` and `production` (all `main` only; Diana approves `production`), the repository variables and the five labels (labels created with Claude Code). | setup |
| 2026-11-15 21:50 | Diana | First test wish (#4): the planner failed before calling Claude. Opened a PR with the fix (`--tools=`), written with Claude Code (Fable 5.2). | setup |
| 2026-11-15 22:05 | Diana | Second test wish (#6): the planner wrote ticket #7; the writer could not start (bubblewrap missing on the runner). Opened a PR with the fix, written with Claude Code (Fable 5.2). | setup |
| 2026-11-15 22:20 | Diana | Third test wish (#9): the writer started but could not edit files or run commands, and asked for a human on ticket #10. Opened a PR with the fix, written with Claude Code (Fable 5.2). | setup |
| 2026-11-16 16:12 | Diana | Session 3: created the ruleset `main` with Claude Code (Opus 5.5): pull request required, one approving review, a code owner's review, stale approvals dismissed, required check `ci` from GitHub Actions only, no force push, no deletion, no bypass (admins included). | setup |
| 2026-11-16 16:12 | Diana | Tried a direct push of an empty commit to `main`. Refused with `GH013`: "Changes must be made through a pull request" and "Required status check ci is expected". Removed the commit locally. | setup |
| 2026-11-16 | Diana | Checked the `production` environment from session 2: Diana is the required reviewer, deploys only from `main`. No change. | setup |
| 2026-11-16 | Diana | Opened the session 3 PR: `CODEOWNERS` (Diana and Vlad own the harness paths) and these log rows, written with Claude Code (Opus 5.5). | setup |
| 2026-11-20 19:30 | Diana | Allowed auto-merge in the repository and set the variable `AUTO_MERGE` to `true`, after the ruleset existed. | setup |
| 2026-11-20 19:38 | Diana | Test wish #18 (auto-merge check): the planner wrote ticket #19, the writer opened PR #20, `ci` and the reviewer passed it, and it merged with no human click. | setup |
| 2026-11-20 | Diana | Actions settings: actions must be pinned to a full commit SHA; only actions created by GitHub plus `anthropics/claude-code-action/base-action@*` are allowed; workflows from all external contributors need approval. | setup |
| 2026-11-28 | Vlad | Session 4: built the app skeleton (Python 3.14, FastAPI, uv) and filled the stack steps in ci and writer, with Claude Code (Opus 5.5). | setup |
| 2026-11-28 | Diana | Added `astral-sh/setup-uv@*` to the allowed actions, after `ci` on PR #21 was blocked. Checked that the pinned SHA is release v10.3.3 of the official repository. | setup |
| 2026-11-28 23:45 | Diana | Reviewed PR #21 (app skeleton) as code owner, approved it and merged it. | setup |
| 2026-11-29 00:12 | Diana | Created the Render web service from the public repository (free plan, auto-deploy off, health check `/health`) and added `RENDER_DEPLOY_HOOK_URL` as a secret of the `production` environment. Checked Render's GitHub access: sign-in only, not installed on any repository. | setup |
| 2026-11-29 00:20 | Diana | Approved the deploy of the app skeleton (PR #21), run 46193190528. | deploy to production |
| 2026-11-29 | Diana | Closed test wish #18. | setup |
| 2026-11-30 22:44 | Vlad | Wish #22: the home page lists our three coffees. | product owner wish |
| 2026-11-30 | Diana | The planner run on wish #22 was blocked: the Claude action uses `oven-sh/setup-bun` inside it, which was not allowed. Checked that the pinned SHA is release v2.2.0 of the official repository, added `oven-sh/setup-bun@*` to the allowed actions, and closed #22. | setup |
| 2026-11-30 23:04 | Vlad | Re-sent the wish as #23. | product owner wish |
| 2026-11-30 | Diana | The planner wrote ticket #24 and the writer opened PR #25; `ci` passed, but the reviewer requested changes: the origin tests could not fail, because each origin is also part of the coffee's name. There is no rework loop yet and no human edits an agent's PR, so Diana closed PR #25, ticket #24 and wish #23, and opened this harness PR: one rule in the writer's prompt (tests must fail when the feature is missing), written with Claude Code (Opus 5.5). | setup |
| 2026-11-30 23:31 | Diana | Merged PR #26 (writer prompt: tests must fail without the feature), approved by Vlad. No deploy started: harness and document changes do not deploy. | setup |
| 2026-11-30 | Vlad | Re-sent the wish as #27. | product owner wish |
| 2026-11-30 | Diana | The planner wrote ticket #28; the writer stopped with `needs-human` because it was never told the exact test command and every other form was refused. Opened this harness PR: the writer's prompt now names `uv run --locked pytest` as its only command, written with Claude Code (Opus 5.5). Closed ticket #28 and wish #27. | setup |
| 2026-11-30 23:52 | Diana | Merged PR #29 (writer prompt: the one test command), approved by Vlad. No deploy started. | setup |
| 2026-11-30 23:56 | Vlad | Re-sent the wish as #30: the home page lists our three coffees. The planner wrote ticket #31, the writer opened PR #32, `ci` and the reviewer passed it, and it merged at 2026-12-01 00:00 with no human click. | product owner wish |
| 2026-12-01 00:04 | Diana | Approved the deploy of PR #32 (ticket #31, the coffee list), run 46522686572, with the comment "Approved for deploy." The live site lists the three coffees. | deploy to production |
| 2026-12-01 | Diana | Closed wish #30 (done by ticket #31 and PR #32). | setup |
| 2026-12-01 | Diana | Opened the kill switch PR: `scripts/kill-switch.sh` disables the planner, writer and reviewer workflows, cancels their unfinished runs and deletes the Claude API key, written with Claude Code (Opus 5.5). Checked it with `--dry-run`. | setup |
| 2026-12-01 | Diana | Turned on Dependabot security updates (0 open alerts at the time) and opened the PR with `.github/dependabot.yml`: weekly version updates for uv, Docker and GitHub Actions with a 7-day cooldown, written with Claude Code (Opus 5.5). | setup |
