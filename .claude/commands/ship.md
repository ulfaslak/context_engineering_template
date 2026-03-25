# Ship

Merge the current branch's PR and clean up.

1. Check that all CI checks are passing on the PR.
2. Merge the PR (via `gh pr merge --merge`).
3. Switch back to main and pull: `git checkout main && git pull`.
4. Clean up the branch: `git branch -d <branch-name>`.
5. If the change affects user-facing behavior, add an entry to `AGENTS/UNTESTED.md`. Skip for docs-only, config, or trivial changes.
6. Move the corresponding issue to **Done** in the issue tracker.
7. Clean up any worktrees created for this issue (`git worktree list`, then `git worktree remove <path>`).
