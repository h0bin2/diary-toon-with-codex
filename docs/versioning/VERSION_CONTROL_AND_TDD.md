# Version Control and TDD Operating Guide

## 1. Git bootstrap
Use this once for initial repository setup.

```bash
echo "# diary-toon-with-codex" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/h0bin2/diary-toon-with-codex.git
git push -u origin main
```

## 2. Branch and development unit policy
- Default branch: `main`
- Work unit: one feature or one bounded unit per branch
- Branch naming:
  - `codex/feat/<feature-name>`
  - `codex/fix/<issue-name>`
  - `codex/chore/<task-name>`
- Every unit must include:
  - code change
  - tests
  - handoff record update

## 3. TDD policy (required)
For each unit, follow Red -> Green -> Refactor.

1. Red:
- Write failing tests first
- Describe expected behavior in test names

2. Green:
- Implement minimal code to pass tests

3. Refactor:
- Improve structure while keeping tests green
- Re-run full related test suite

## 4. Agent collaboration flow
1. Agent reads:
- `PRD.md`
- `docs/collaboration/PROCESS.md`
- `docs/collaboration/INTERFACE.md`
- `contracts/*`

2. Agent writes delivery note:
- `docs/handoffs/YYYY-MM-DD-<agent>-<unit>.md`

3. Delivery note must include:
- feature/unit scope
- tests added/updated
- test commands
- contract impact
- breaking change check
- next actions

4. Manager agent (Codex) actions:
- read delivery note
- run declared tests
- if pass, commit and push
- if fail, return failure report and block merge

## 5. Commit message standard (Conventional Commits)
Use Conventional Commits for all commits.

Format:
`<type>(<scope>): <subject>`

Allowed types:
- `feat`
- `fix`
- `refactor`
- `test`
- `docs`
- `chore`
- `ci`

Examples:
- `feat(auth): add social login entry flow`
- `test(toon): add generation retry policy tests`
- `docs(process): update collaboration gate`

Breaking changes:
- Add `!` after type/scope, or add `BREAKING CHANGE:` in body.
- Example: `feat(api)!: change review response schema`

## 6. Commit log policy
Every commit must append one line to:
- `docs/versioning/COMMIT_LOG.md`

Required fields:
- date (YYYY-MM-DD)
- commit hash
- type/scope
- summary
- tests result
- pushed status

Operational note:
- Because commit hash is created after commit, log the previous commit hash in the next commit cycle.

## 7. Push gate checklist
Before push, confirm all checks below.

- [ ] PRD aligned
- [ ] Contract aligned
- [ ] Tests pass
- [ ] Handoff updated
- [ ] Commit log updated
- [ ] Conventional Commit message used

## 8. Manager execution rule
When agent submits a delivery note, manager agent executes this sequence:

1. Validate scope against PRD and contracts
2. Run test commands from delivery note
3. Update `docs/versioning/COMMIT_LOG.md`
4. Commit with Conventional Commit message
5. Push to `origin/main` or approved branch

If any step fails, stop and return blocker details.
