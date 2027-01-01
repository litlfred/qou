---
# qou-2szo
$schema: bean/1.0.0
title: 'Conjecture: kashaev_volume_conjecture (2 sorries)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:49:55Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---

kashaev-volume-conjecture.lean: 2 conjectural sorries about calibration algebraic mass. Genuine conjectures.

- **Round 91 (`https://github.com/litlfred/qou/pull/8413`, head `1d95d75db1b41a96e3b4987d5771f9fd945187c9`)**: Formalized theorem + 80-dps witness (`status: in-progress`).

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. `mass-theory/kashaev-volume-conjecture.lean` carries the conjecture as classes (`VolumeConjecture`, `PieceVolumeConjecture`) plus a `sorry` value in `pieceVolume`; genuine conjectures. The latest note above points at batch PR #8413, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: RESCOPE.** RESCOPE. The carrier `mass-theory/kashaev-volume-conjecture.lean` holds the Kashaev volume conjecture as classes (pure mathematics: APPLIES, and it stays open). But the bean's framing "calibration algebraic mass" and the file's line ~212 note (Catalan's constant "entering the proton mass formula") belong to the absolute-mass reading excised 2026-08-11 (qou-exam) and to the Vol(𝓑₃)·ρ form that AGENTS.md calls non-canonical (2026-06-24). Corrected scope: the volume conjecture as a mathematical statement; drop the mass framing (a comment edit that needs the owner, since it is not a precision fix).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P5-input: The volume target of KVC for 4_1 and 5_2 becomes unconditional at P5; the asymptotic side is out of library scope. Stays open.

_2027-01-01T16:55:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (epic qou-frv1 drain, Carl 2027-01-01 "drain open conjectures milestones"). Builds on open PR #21415 (5₂ and connected sums), does not duplicate it.

## 2027-01-01T17:30:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Sorted: the sorries are gone; the general conjecture stays a conjecture.** The two-sorry carrier `mass-theory/kashaev-volume-conjecture.lean` was moved to the Recycle Bin on 2026-12-27 (owner card, one definition per name). The only declaration is now `QOU/Transcendental/BraidKnotOctonion/Kashaev.lean`: KVC as the class `VolumeConjecture` (field `kvc_holds`), with no `sorry`, pinned by `kashaevLimit_spec` and the 4₁ and Borromean anchors. Block `conj:kashaev-volume-conjecture` is the general KVC, a real open question, so it stays a conjecture under the 2027-01-01 relabelling rule (#22398). Proved cases on main: 4₁, Borromean. 5₂ and connected sums: open PR #21415. Nothing left on this bean.
