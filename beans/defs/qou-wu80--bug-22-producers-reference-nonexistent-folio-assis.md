---
# qou-wu80
$schema: bean/1.0.0
title: 'BUG: 22 producers reference nonexistent folio-assistant/computations path (miga residue)'
status: completed
type: bug
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T09:00:39Z
updated_at: 2026-11-28T19:07:50Z
parent: qou-5vkl
---

Found while sweeping producers for float64 re-padding (PR #4653).

  repo_root = Path(__file__).resolve().parent.parent.parent   # = PARENT of the repo
  fn = repo_root / "folio-assistant" / "computations" / "atom-chi-rust-t.witness.json"

Two faults: the parent depth is one too many, and the folio-assistant segment is
stale. Verified NOT a setup problem -- the litlfred/folio-assistant repo carries no
computations/ directory, and folio-assistant/computations never existed in qou
history, so scripts/setup-folio-assistant.sh cannot make this resolve. Cloning the
platform repo does not help.

Sibling producers read the same witness correctly:
  w_path = HERE / f"atom-chi-rust-{atom.lower()}.witness.json"

Fix (verified on option_e_v9_all_symmetries.py, exit 0): drop one .parent and the
"folio-assistant" segment. 22 files carry the stale form; 8 were silently
unrunnable because of it. After fixing, 7 of those 8 turn out to re-pad -- so this
bug was MASKING float64 defects by making the producers fail before they could
write.

Care required: fixing the path makes these producers runnable again, and running
them rewrites witnesses. Do the path fix and any witness regeneration as separate,
separately-reviewed steps.


## 2026-11-28T18:55Z — claimed (Stability drain, thread 'Work unclaimed beans in the Stability epic')
Claimed by session https://claude.ai/code/session_01Qmmkt91SEt3Ws59KCeuxmR while the Stability manager is stalled. No open PR cited this bean at claim time.


## 2026-11-28 — already fixed on main (session_01Qmmkt91SEt3Ws59KCeuxmR)
All 12 remaining hits of folio-assistant/computations are provenance strings (git show 1359fe23ac:..., SOURCE_PATH, docstrings), not filesystem reads. Nothing live reads that path. Verified alongside PR #10123.
