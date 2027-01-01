---
# qou-vr3q
$schema: bean/1.0.0
title: 'Deep-dive 1: G3 monodromy/Stokes-constant keystone — derive A_ω (odd-face Q_β/Φ_b) as GGM 3d-index integer count'
status: todo
type: task
priority: high
tags:
    - alien-habiro
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-07-18T17:08:37Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-avg2
targets:
    - 'conj:stokes-dt-bps-bridge'
---

CORRECTED FRAMING (2026-07-18): A_ω≈3.8884 (=4√2·e^{-3/8}) is the EVEN-face, q=1 BINDING-period Stokes constant (co-equational, bar-even, binding a_D only) — NOT the odd-face keystone. Do not conflate.

G3 keystone = the bar-ODD (Q_β/Φ_b) monodromy datum z(q0)→S whose archimedean eval must reproduce S(muon)=+0.00968298, S(proton)=-0.03945936. UN-MEASURED. It is a categorical Stokes/monodromy datum (irregular q-difference connection), NOT a resummation constant.

Derivation candidate (not fit): the exact GGM 4₁ Stokes matrix integer 3 (S⁰=[[1,0],[-3,1]]), singularity at ω=Vol(4₁)/π≈0.646. computations/probes/qbeta_g3_ggm_stokes_41.py certifies det W_m=2, q-diff eq 49, eq-59a sandwich EXACT. Open 'step 3': identify that integer's substrate eval with Im 𝔙→N_odd (falsifiable). Trace-field H1 (qou-t3jv): Stokes -3 = disc(ℚ(√-3))=-3 unifying even(√3)/odd(√-3) via ℚ(ζ12) — NOT verified.

Lean scaffold ALREADY present: CyclicDilogPentagon.lean faddeevPhi_unique_of_pentagon (sorry-free), MonodromyDatumRigidity.lean monodromy_datum_rigidity (sorry-free) ⇒ A_ω carries NO fitting freedom IF pentagon holds. SINGLE open input = PentagonRigidity.uniqueUpToScalar (Faddeev-Volkov 'doubly-periodic⇒constant' Liouville step, Mathlib gap, no instance).

FORMALIZE-FIRST target: prove PentagonRigidity (Liouville step) → discharges uniqueness leg, converts G3 from 'find a function' to 'verify pentagon pins the proved inversion/unitarity/self-duality bundle'. k=21 singularity now CONFIRMED structurally unresolvable by fixed-order Borel-Leroy through k=31 (gap persists 0.172); needs Φ_b state-integral/GGM route. Full memo: docs/audits/2026-07-18-g3-stokes-keystone-evidence-base.md

---

## 2026-08-11 TAKEOVER + status refresh (this bean was stale; owner-authorised takeover of the stalled leg)

Last A_ω commit was 10 days prior (`caf115a24`); substantive work 3 weeks prior. Owner authorised takeover. On takeover the leg is verified worked to its genuine research frontier — every tractable sub-step below is ALREADY LANDED. The three claims above are superseded:

1. **Uniqueness leg CLOSED (sorry-free), NOT "single open input = PentagonRigidity Mathlib gap".** `MathlibExt/DoublyPeriodicLiouville.lean` proves the "doubly-periodic entire ⇒ constant" Liouville step from Mathlib primitives (no longer a carried hypothesis). Uniqueness is discharged sorry-free via the regularity-carrying `FaddeevPhiPhysical` (`QBeta/FaddeevPhiFullUniqueness.lean`, `faddeevPhi_uniqueUpToScalar`, class fields `hStripGrowth` + `hNF : MeromorphicNFOn`). The abstract-`FaddeevPhi`-ratio route (beans qou-cons/qou-rp5f) hit a real wall — the bare class has no regularity field (`faddeevPhi_mul_latticeIndicator` witnesses closure under pathological doubly-periodic multipliers) — and is superseded by the `FaddeevPhiPhysical` route.

2. **Trace-field H1 REFUTED, not "unverified".** Reading GGM 2012.00062 directly, the 4₁ off-diagonal DT spectrum is the PAIR {3,4} (eq 98); the co-occurring 4 has no discriminant meaning, so `Stokes -3 = disc(ℚ(√-3))` is refuted (scope-(a), `docs/audits/2026-07-18-aomega-stokes3-is-dt-invariant-not-tracefield-disc.md`). Do not resurrect.

3. **`A_ω=3` conditional adoption LANDED.** `mass-theory/aomega-fourone-dt-count.md` (Theorem conditional on `conj:stokes-dt-bps-bridge`); value 3 from the sorry-free decidable `QOU.QBeta.StokesQZeroDTCount` (eq-60 `S⁺(0)=[[1,3],[0,1]]`); bridge asserts no value. Passed the non-degeneracy gate on the CLOSED GPPV/GGM sector; the OPEN-HOMFLY Gukov–Stošić sector (`det(4₁)=5 ∉ {3,4}`) was correctly rejected. Symmetry-constant-vs-spectrum fork RESOLVED against a universal scalar by the 5₂ cross-knot test (`FiveTwoDTSpectrumSplit.lean`, sorry-free): 5₂ chiral, 3×3 block splits {3,4} across chirality — the real fork is which spectrum member the observable inherits via chirality.

**REMAINING OPEN PIECE — literature-open, NOT a QOU wiring gap (honest terminus).** The internal derivation of the q→0 3d-index DT count from QOU Hecke/Bring data (Wedderburn mult of H_n(q), Markov-trace, Bring embedding) reproducing S⁺(0)₁₂=3 for 4₁ AND the companion 4 / surviving the 5₂ test is an **open problem in the categorification of DT / 3d-index invariants — open in the DT/state-integral literature itself** (per `2026-08-02-aomega-internal-derivation-symmetry-constant-target.md` §B). Recomputing the q→0 index "internally" via the QOU colored Jones / state integral IS re-importing GGM, not a categorical shortcut. Until such a formula exists, `A_ω=3` is certified-as-GGM-DT-count (imported, proven-for-4₁, conditionally adopted) but NOT internally derived; claiming a closure would violate the anti-laundering rule. Consolidated frontier map: `docs/audits/2026-08-11-g3-and-qdifference-slope-frontier-consolidation.md`.

Status left `in-progress` (not `done`): the QOU-actionable content is exhausted, but the naming leg (internal derivation) is a genuine open problem — closing it is a human/owner call, not an agent's, and it awaits a literature advance in DT categorification.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-11 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: OPEN.** Open: an internal derivation of 3 is literature-open. Correct item 2: eq (98) is the 5₂ matrix, so "a 4 co-occurs for 4₁" is false. H1 is refuted only conditionally, via 9f527376. The adopted block must not say GGM proved Conj 3.

Evidence: Lean: `MathlibExt/DoublyPeriodicLiouville.lean` and `QBeta/FaddeevPhiFullUniqueness.lean` contain no `sorry`/`axiom` tokens. They are not compiled here because Mathlib oleans are absent. `StokesQZeroDTCount.lean` uses `decide` on 2×2 data. Item 2 ("H1 refuted, 4₁ spectrum {3,4} eq 98") rests on the misattribution. Item 3's adopted block overclaims Conj 3 (finding 3).

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## Round 55 Implementation Progress (PR #8277)
- **Status:** `in-progress` (per no-unilateral-closure policy)
- **PR:** https://github.com/litlfred/qou/pull/8277 (head `8f4f568482d5a937ac700b4605cc7c48271faae8`, Commit 1 `0a62bee9d3e501101e220bcafa8c3a9fee1d0d25`)
- **Lean 4 Module & Theorems:** `QOU/QBeta/StokesMonodromyGGMSandwichAndTrivialFlatConnection.lean` (`ggm_unipotent_sandwich_invariance`, `four_one_vs_five_two_dt_spectrum_split`)
- **80-dps Witness:** `computations/probes/round55-tau-loop-markov-nucleon-stokes-monodromy.witness.json` (`scriptHash: 1de39a3b3d7c`, `allPassed: true`, `0` raw `float64`)

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8277, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

**Review before closing:** a main commit subject names this bean with a closing word (2026-07-18: "vr3q T1: hspan CLOSED — period lattice basis from b²∉ℝ (lean exit 0)"). The work may be partly or fully done. Read the bean before you close it.

## 2026-11-27 — A_ω = 3 read from the 3d index (PR #9849)

Corrects the 2026-08-15 note that "A_ω is not a coefficient read-off of I_41". Through the gauge fixed by GGM eqs Sp-41, W41rec (m=−1), W41xm (m=0) and WW41, S⁺(x;q) = L·N·R with N the DGG two-tetrahedron index matrix. At q→0, S⁺(x;0) = [[1, x⁻¹+1+x],[0,1]] and S⁺₁₂(1;0) = 3 = 2·[I₄₁(0,0)]_q⁰ − [I₄₁(1,−2)]_q^½ (the vacuum with gauge weight 2, plus one flux-1 BPS state).
- Probe `computations/probes/qbeta_g3_stokes_from_3d_index_41.py`, 8/8 exact through q¹⁰ (det = 1, GGM symmetry, printed x-series, equal to the W-route).
- Lean `QOU/Nuclear/StokesIndexCount41.lean`, exit 0, no sorry: gauge closed forms, S⁺₁₁ = N₁₁ for every N, the q⁰ reading, tie to StokesQZeroDTCount.
- Fixed `I41` flux-scan early stop (I₄₁(0,10), I₄₁(1,10) were 0 at D=30).
- GGM eq (S11v) misprint found.
Open: conj.41M (shared with W-route); Lean proof of the two index coefficients (I_Δ min-degree bound); 5₂ test via WW52; internal Hecke derivation unchanged.

## 2026-11-28 — 5₂ cross-knot test: the 4 and the 3 read from the 3d index (PRs #9872 merged, #9910)

- #9872 (merged): half-longitude GHRS index engine `half_class_3d_index.py`; fixed the `borromean_3d_index.admissible_lattice` early shell stop (m015 b=8μ+λ lost a q² term); reran `aomega-m3-rotated-index-three-knots` (m015/m016 nonzero-longitude rows were missing mirror terms; 17/17 still pass).
- #9910: `qbeta_g3_stokes_from_3d_index_52.py` (9/9 through q⁶). S⁺ = L·E·N·E⁻¹·R from the m015 index. E = diag((−q^k x²)^k) is measured from GGM's own holomorphic blocks at 40 digits (not chosen against the target); the gauge is checked index-free against GGM's W-route. S⁺(x;0) = [[1,s+1,0],[0,1,0],[−s,−s²,1]] (S0px52), det = 1, and at x=1 all nine entries equal the 2007.10190 W-route. Lean `StokesIndexCount52.lean` (exit 0): 3×3 gauge, S⁺₁₁ = N₁₁, q⁰ factorisation with 4, −3, −9.
- Reading: 4 = 2 + (−1+2+1) + cancelling flux-1/flux-2 pairs. Unlike 4₁ these are signed sums with cancellation, not positive counts.
- Correction: the GGM S11v misprint was already in docs/audits/2026-08-11-m1-adjudicated-erratum-and-the-three.md.
Next: Lean I_Δ minimal-degree bound. Note: the paper's proof (1208.1663 Lemma lem.degID) does the cone m≤0,e≥0 directly and the other cones by the triality symmetry (Prop prop.S3); the naive per-summand bound is far too weak in the m>0 cones (true degree comes from cancellation), so the Lean route needs triality as a theorem or a named cited input.

## 2026-11-28 — the 4₁ index inputs proved in Lean (PR #9916)

`QOU/Nuclear/TetIndexDegree.lean`: tetrahedron-index coefficients as an honest finite sum; cone m≤0≤e degree and leading coefficient proved; every cone via triality (1208.1663 Prop prop.S3, cited as hypothesis `Triality`, checked on 3025 coefficients). In the DGG 4.18 sum only e=e₂=0 reaches q⁰ in N₁₁ and only e=−2, e₂=0 in N₁₂; values 1 and −1, so `StokesIndexCount41`'s i00, i1 are theorems and 3 = 2·1 − (−1). lean exit 0, no sorry.
Remaining: (1) prove triality in Lean (two q-recursions + rank-1 uniqueness, 1208.1663 §4.2–4.4); (2) conj.41M / 5₂ region conjectures (GGM, shared with the W-route); (3) 5₂ attribution in Lean needs the m015 gluing data; (4) internal QOU (Hecke/Markov) derivation of the index, unchanged.

## 2026-11-28 — triality proved in Lean (PR #9925)

`QOU/Nuclear/TetIndexTriality.lean`: `triality_holds : TetIndexDegree.Triality`
from 1208.1663 eq rec1 (telescoping) and eq rec2 (termwise), a uniqueness lemma
for solutions vanishing at (0,0),(0,1), and the S-transform. The 4₁ Stokes
constant 3 is now unconditional (`stokes41_three_unconditional`). No sorry;
axioms propext/Classical.choice/Quot.sound. Head 7e453f6cdfd36d75c82de93dc3a298ab402d46a1.

## 2026-11-28 — 5₂ Stokes 4 and 3 computed in Lean (PR #9968)

`QOU/Nuclear/FiveTwoStokesIndex.lean` (+ `FiveTwoIndexBase`, `FiveTwoDegree0/1/2`):
m015 index as I(m,e) = Σ_{a,b} (−1)^{b+m} t^{−b} I_Δ(b−m,e−a) I_Δ(b,2a−e−b) I_Δ(b+m,−a)
(matches the probe on 45 charge pairs); quadratic degree bound 12·fdeg ≥ a²+b²+e² (−36 at
flux ±2) gives honest finite sums; gauge entries at x=1 as num/den with q-expansions;
`stokes52_12_from_index` = 4, `stokes52_31_from_index` = −3, matched to splus0. Still named:
GGM region conjecture, block-to-index identity. No sorry, standard axioms.
Head 558bafebb7b7dea340b202894ace097d958737f7.

**2026-11-28 (PR #9989).** One-tetrahedron block identity proved in Lean
(`TetBlockFactorisation.lean`): Euler's two identities as convergence of finite
products, and `block_eq_Fc` / `tet_block`. The 5₂ three-block identity stays
open (not a product of tetrahedron blocks). Next: GGM Conjecture 5.2 needs Borel
resummation defined in Lean, or a class carrying it as free data is trivially
instantiable — put to Carl on a card.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## 2026-12-15 — received by the resurgence lane (hand-off from card R3-B)
Knot-side result (5_2/4_1 GGM Stokes data) stands under D; its odd-face Q_beta use is void (qou-3qla verdict V3). Remaining work is the resummation in Lean. Grouped with the knot-side beans (card R2) on card R4.

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.

## 2026-12-22 — joined the knot-side work (owner card R4, option B). Parked with the other knot-side beans of card R2 until that work needs it.


## 2027-01-01 18:2xZ claimed (thread "Mine new main merges and restart siblings")
Sorting conj:stokes-dt-bps-bridge under the owner's 2027-01-01 rule (choice or programme -> definition; reading -> remark; proved fact plus reading -> proposition plus remark; real open question stays). Content change goes to the owner on a card before any PR.
