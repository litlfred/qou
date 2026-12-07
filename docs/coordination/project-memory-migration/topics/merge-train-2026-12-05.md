---
name: merge-train-2026-12-05
description: Merge train PR 11812 (34 blocked PRs rebuilt linearly); PR 11748 deletes 147k files
---
- User 2026-12-05 10:03Z: "make merge train. just merge all then fix aftermath".
- PR 11812 (issue 11811), branch claude/project-thread-7xnjw2, thread cmsg_011bkBLBMGfXd4kzKFRJBWKuKXqkqaLwySQDeMWbbLQxAr. Holds 34 PRs; the other 59 of the original 93 merged directly via the merge thread's pass 2. All 93 got a comment; the 59 got a correction. Each commit has trailer Rebuilt-from: #N. Auto-resolution: union for md/bib/QOU.lean, smaller number for baseline json, PR side otherwise. No build/QA run.
- PR 11748: commit 3d0db4be1's tree has only 46 handover files (deletes 147,072). User tapped close; permission check blocked agents, user asked to close it on GitHub.
- references.ts ORDER drifts (new JSON files without ORDER lines, duplicate ids): fix with check-references-bib.ts --write.
- Trap: qou checkout is shallow (63 commits); fetch --shallow-since before computing origin/main..PR commit lists.
- Not in train: hold list; 16 PRs stacked on strangler branches.
