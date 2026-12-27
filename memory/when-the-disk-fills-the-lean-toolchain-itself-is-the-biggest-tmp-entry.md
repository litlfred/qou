---
$schema: folio-memory/v1
id: when-the-disk-fills-the-lean-toolchain-itself-is-the-biggest-tmp-entry
label: trap
summary: "when the disk fills, the LEAN TOOLCHAIN ITSELF is the biggest /tmp entry, and deleting it breaks Lean"
createdAt: 2026-09-12
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Hit the 0-free state the TRAP above describes, and the instinct "clear the big
things in /tmp" is a trap of its own. Measured this container:

    2471 MB  /tmp/lean-v4.24.0          <- THE LIVE TOOLCHAIN. DO NOT DELETE.
     697 MB  /tmp/lean-v4.24.0-linux.zip  <- already extracted; safe
      56 MB  /tmp/claude-code.log         <- safe
     173 MB  /tmp/claude-0                <- task outputs + scratchpad

`~/.elan/toolchains/lean-v4.24.0` and `leanprover--lean4---v4.24.0` are both
**symlinks into `/tmp/lean-v4.24.0`**, so `rm -rf` on that directory removes the
compiler while leaving elan believing it is installed. Verify before deleting
anything large in /tmp:

    readlink -f ~/.elan/toolchains/*     # anything pointing into /tmp is LIVE

**The good reclaims, in order of value.** A merged sibling **git worktree** is
usually the largest safe one — 1500 MB here — because each carries its own
`.lake`. Check it is clean first, then use `git worktree remove` (not `rm -rf`,
which leaves a stale registration):

    git worktree list
    git -C <wt> status --short | wc -l       # must be 0
    git -C <wt> log --oneline @{u}..HEAD | wc -l   # must be 0
    git worktree remove <wt>

That removes the checkout, **not the branch ref** — so it does not violate the
never-delete-merged-branches rule. Zip + log + worktree freed 2.3 G here.

**Two harness facts that make this confusing while you are in it.** The Bash
tool writes its output capture under `/tmp/claude-*/tasks`, so at 0 free
*every* command reports "output could not be read" even when it ran fine —
issue deletes blind and check `df` afterwards. And a background job that was
mid-run when the disk filled dies with its output lost; re-run it after
clearing rather than assuming it finished.

**Cost of the cleanup, so budget it:** clearing `tasks/*.output` also removes
the subagent transcripts, and `rm -rf $SHADOW/QOU` removes the lean-direct
oleans — so the next `lean`-direct verification needs the dependency chain
rebuilt from the restored cache before the file under test will compile.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
