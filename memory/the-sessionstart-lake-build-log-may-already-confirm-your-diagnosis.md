---
$schema: folio-memory/v1
id: the-sessionstart-lake-build-log-may-already-confirm-your-diagnosis
label: stable
summary: "the SessionStart `lake build` log may already CONFIRM your diagnosis"
createdAt: 2026-09-12
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
AGENTS.md notes `/tmp/qou-lake-build.log` is kept; the point worth having is that it is an
**independent second opinion from the canonical path**, free. Verifying one new file, the
background build (not commissioned by me, and *failed* — status `attempts: 5`) had reached
`✖ [6641/6642] Building QOU.MathlibExt.HeckeTowerWitness` with the **identical** error my
lean-direct gate found, at the same `188:59`. One `grep '✖'` turned a single-harness claim
into two agreeing methods, and simultaneously showed the other **6641** modules building.
A `status: failed` in that JSON is therefore not a reason to ignore the log — read it
*first* and check whether the sole failure is the file you were sent to verify.

**🛑 DATE THE LOG BEFORE BELIEVING IT — measured the SAME DAY, on the same file.** The
entry above is true of the run that produced it and reads as though the log is always
current. It is not: it is written **once per session start** and never refreshed. Second
pass on `HeckeTowerWitness.lean`, the log was stamped **18:43 UTC** against a fix commit at
**19:00** and a further edit at **19:08**, so its `✖` — same module, same `188:59`, same
`Set.image_subset` deprecation — described a file **two revisions dead**. Quoting it would
have reported a fixed defect as live, with the authority of "two agreeing methods".
Discriminator, three cheap fields: `ls -la /tmp/qou-lake-build.log` vs
`git log -1 --format=%ci` on the file **and** its `ls -la` mtime. Older than either ⇒ it is
history, not a second opinion. (The `timestamp` in `/tmp/qou-lean-build-status.json` dates
the same run.)

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
