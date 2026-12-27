---
$schema: folio-memory/v1
id: a-before-count-taken-from-the-tree-your-own-branch-is-mutating-is-not
label: trap
summary: "a \"before\" count taken from the tree your own branch is mutating is not a before count"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
AGENTS.md already records this for the witness-staleness sweep — *"baseline
from git (`git show origin/main:<witness>`), never from a tree your own sweep
writes to"* — and I broke it anyway, on 2026-09-03, in the same session where
I was quoting that rule.

**What happened.** Counting unstamped witnesses that carry a *near-miss* anchor
key (`q0_anchor` where the audits read `q0Anchor`), I measured the working
tree mid-session and got **14**, of which "4 are in this refill". Both numbers
reached a PR body, an audit doc and a commit message before being re-measured.

Against `origin/main`, a baseline the branch cannot write to: **17** — and this
branch fixed **11**, not 4. My own already-landed declarations had silently
removed their witnesses from the population I was counting.

**The tell was in the breakdown, not the total.** I recorded the sub-counts as
12 `q0_anchor` / 1 `anchor` / **1** `q0_pin`; the true split is 12 / 1 / **4**.
Three `q0_pin` witnesses were missing because I had already fixed them. A total
that is merely *low* looks like an honest count; a sub-count that has collapsed
to 1 is a fingerprint of self-contamination. **Always print the breakdown, and
look at the small buckets.**

**The rule, stated so it generalises:** any figure describing "the state before
this work" must be computed from a **revision**, not from a path. Concretely:

```python
blob = subprocess.run(['git','show',f'origin/main:{path}'], ...).stdout
```

and enumerate with `git ls-tree -r --name-only origin/main <dir>` rather than
`Path.rglob`, so the denominator is pinned to the revision too. Report both
ends (`before` at a named revision, `after` at `HEAD`) — a single number
without a revision attached cannot be checked by the next reader.

**Cost when it is not caught:** the wrong figure had already reached three
durable artifacts. Two were editable; the commit message was not.

**A second way to land in this trap, added 2026-09-05:** `git stash`. It
*looks* like it pins a revision — "put my changes aside and measure what was
there before" — and it does not: it reverts only the WORKING TREE, so any
change you have already committed on the branch stays in the measurement. See
"`git stash` is not a baseline" below; same rule, different mechanism, and the
stash form is more dangerous because it reads as revision-shaped.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
