# DNA Cleanse

When invoked, ask the user: **shallow or deep?**

A software project is like a living organism. Its DNA must remain self-consistent and coherent over time, otherwise drift sets in and the project becomes incoherent. The purpose of a cleanse is to identify and fix inconsistencies between the DNA documents and the actual codebase.

## Shallow cleanse

Review the DNA documents against each other and glance at the implementation.

1. Read all files in `AGENTS/DNA/`.
2. Check internal consistency: do the DNA documents agree with each other? Are there contradictions, duplications, or references to things that don't exist in another doc?
3. Skim the implementation (file tree, key files) to catch anything obviously out of sync — a decision that the code clearly violates, a spec that doesn't match the actual code, etc. Don't read every file.
4. Check `AGENTS/DEFERRED.md` for items that have already been resolved but not removed.

## Deep cleanse

Thorough review of DNA against the full implementation.

1. Read all files in `AGENTS/DNA/`.
2. Do everything in the shallow cleanse.
3. Read every source file (except generated/vendored code). For each one, verify:
   - It follows decisions in TECH_DECISIONS.md (correct libraries, patterns, conventions).
   - If it has UI, it matches UI_SPEC.md (if that file exists).
   - Its location matches the structure described in ARCHITECTURE.md.
4. Check for orphaned code — files or exports that nothing imports.
5. Check for undocumented screens or routes that exist in code but have no spec.
6. Review `AGENTS/DEFERRED.md` for items that are stale, resolved, or now irrelevant.

## Output

Present all issues found with proposed fixes, then let the human reply. If the human approves, implement the fixes — create a branch, commit, open a PR.

If no problems are found, say so.

## Issue hygiene

As part of every cleanse, check the issue tracker for stale "In Review" issues:

1. Check whether the linked PR has been merged (via `gh pr view`).
2. If merged, move the issue to **Done** in the tracker.
3. Check for stale worktrees (`git worktree list`) and clean them up.
