---
# qou-k6x5
$schema: bean/1.0.0
title: 'qou-mass mirror --check is RED on main: 125 .witness.json + 9 .py + 1 missing — and the 9 is the exact population qou-hp3g was COMPLETED on'
status: completed
type: task
priority: normal
created_at: 2026-12-04T16:00:39Z
updated_at: 2026-12-04T20:20:00Z
---

Measured on `main` `36dceb9d9b7`, 2026-12-04T16:00:39Z, with
`python3 scripts/sync-qou-mass-vendor.py --check`.

## The claim

`--check` is red, and the shape of the red separates two different facts:

    MISSING from qou-mass/src/qou_mass/_internal (1):  hoefsmit_mpmath
    DRIFTED from source (134):   =  125 .witness.json  +  9 .py

## Why this is not "the mirror got worse"

* **The 9 `.py` is the same population `qou-hp3g` closed on.** That bean's title reads
  *"1 missing + 9 drifted, sources moved 2-4 days ago"* and its status is `completed`.
  Same 1 missing, same 9 `.py`. It was closed without the drain holding — which is
  exactly what the (now `scrapped`) `qou-78bm` predicted: *"qou-hp3g's drain does not
  hold, because nothing blocks on --check"*.
* **The +125 is newly VISIBLE, not newly created.** `qou-cdj8` — also `completed` —
  recorded that `sync-qou-mass-vendor` *"checks 42 .py and ignores 157 .witness.json
  — 122 disagree with source"*. That widening has since landed, so the witness JSON
  the checker used to skip is now reported. 122 → 125 over the interval.

So three beans (`qou-hp3g`, `qou-cdj8`, `qou-78bm`) describe this condition and none is
live, while the condition is red. Nothing is tracking it.

## Why it is NOT drained in this pass

`--apply` regenerates all mirrored modules, so it would sweep in pre-existing drift
across 134 files and 125 of those are **witness JSON — recorded numbers**, not code.
Under the 2026-09-07 ask-first rule neither exemption applies: it does not increase
precision, and the corpus does not fix which side is right for a drifted witness
(the mirror is generated, but a regenerated witness is a re-recorded measurement).
**Owner scoping needed**, with the `.py` and `.witness.json` halves decided separately:

1. **`.py` only (9 files + the missing `hoefsmit_mpmath`)** — generated code, mirror is
   authoritative by construction, so this half IS corpus-derived and cheap. Recommended
   first step.
2. **`.witness.json` (125)** — needs a decision on whether a regenerated mirror witness
   is the same artifact as the source witness. Do not bulk-apply.
3. **Make `--check` block** — the standing diagnosis in `qou-78bm` is that the drain never
   holds *because nothing blocks on it*. Wiring it into the warn-only pre-commit hook
   changes a hook, not a number, so it also needs the owner.

## Recommendation (agent judgement, not a finding)

Do (1) now as a scoped commit; leave (2) alone until the witness question is answered;
offer (3) once, since without it this bean will be re-minted a fourth time.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Code half done on PR branch claude/repo-hygiene-batch1: 9 drifted .py regenerated and hoefsmit_mpmath added by sync-qou-mass-vendor.py --apply; --check now reports only the 125 witness JSON. qou-mass tests: same 7 pre-existing failures (test_p2_integration) before and after. Witness half measured: in 123/125 the source is newer (later computedAt), 120 raise output_dps 60->85, and 0 lower it; but many rows differ in content too (new keys, B_source L4->L2, prediction_MeV_50dps rows), so the mirror ships an older model. Syncing changes what the package ships; held for the owner's card.

2026-12-04 close (thread "Fix repo hygiene beans from watch batch 1"): PR #11422 merged. Both halves synced: 9 .py + hoefsmit_mpmath, and the 125 witness JSON (owner card, recommended "sync all", no witness value fitted or chosen by its miss). On main e47663fe1, `python3 scripts/sync-qou-mass-vendor.py --check` exits 0: "vendored copies are in sync (51 modules, 26 witness JSON, 122 package-data witness JSON)". Side effect: qou-mass tests went 7 -> 9 failures; the 2 new ones (test_8be_alpha_cluster, test_40ca_alpha_cluster) assert the old label "L2-alpha-cluster", which the synced witnesses now write differently. Item 3 (make --check block) changes a hook and stays an owner call, not done here.
