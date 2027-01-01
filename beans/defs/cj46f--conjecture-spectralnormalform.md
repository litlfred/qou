---
# cj46f
$schema: bean/1.0.0
title: 'Conjecture carrier: SpectralNormalForm (SpectralNormalForm.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T04:47:56Z
parent: qou-5p7n
---

§3b conjecture-class Lean carrier `instance : SpectralNormalForm := sorry` at folio/quantum-observable-universe/lean/QOU/AppendixSurreals/SpectralNormalForm.lean:49. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Verified on main 2ae54ab40: `QOU/AppendixSurreals/SpectralNormalForm.lean` now has **no instance** (line 131: 'No instance is provided — that is the honest open state'; the old `instance … := conj_spectral_normal_form` is commented out at line 134). This is the correct §3b-tax open state. The bean's text ('instance … := sorry' at line 49) is stale. Stays open: the conjecture itself is open.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 03:05Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier: find it on main, test for a trivial instance, check the literature, then prove it, refute it or restate it.



## 2026-12-27 03:48Z audit result (so(N) thread)
The class holds for the order exponent of every ordered field with an infinite element (proved). Rationality in ε and the transfinite cases are false: the exponents are rational, with denominator at most the degree. The draft and patch are in /mnt/project-files/six-conjecture-classes/. The owner card for corrections and retirements is pending; keep this bean open until that PR merges.



## 2026-12-27 04:20Z
The correction is in litlfred/qou#20438, which is with the merge manager. Close this bean when it merges.



## 2026-12-27 04:48Z closed
litlfred/qou#20438 is merged.
