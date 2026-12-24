---
# qou-eao2
$schema: bean/1.0.0
title: 'M1 [Mathlib4 Infra]: Polylogarithms, Bloch–Wigner 5-Term Relation & Bloch–Suslin Groups B₂(ℂ)/B₃(ℂ)'
status: todo
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - polylogarithm
    - bloch-suslin
created_at: 2026-11-19T08:19:49Z
updated_at: 2026-12-22T22:48:38Z
parent: qou-dxbw
---

## Scope & Audit Metrics (`M1_DILOG_BLOCH_SUSLIN`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Mathlib.Analysis.SpecialFunctions.Polylogarithm (Li_2, Faddeev quantum dilog), Bloch–Wigner D_2(z) 5-term pentagon relation, PreBlochGroup / BlochGroup B_2(C) & B_3(C), scissors congruence, and Borel regulator
- **Cross-Linked Existing Beans:** `mlgp`, `qou-o41q`, `qou-mlbg`, `qou-gkco`, `qou-tc8y`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **37** (`31` uninstantiated `class`es, `6` uninstantiated `structure`s, `0` `TOY_ONLY_INSTANCE`) across `28` `.lean` files
- **Total `Prop` Fields:** `57`  |  **Downstream Theorem/Def Consumers:** `44`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `0` `axiom`, `8` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Complex Polylogarithm & Analytic Continuation (`QOU/MathlibExt/ComplexDilogarithm.lean` $\to$ upstreamable Mathlib module):** Formalize $\mathrm{Li}_2(z) = -\int_0^z \frac{\log(1-t)}{t}\,dt$ on $\mathbb{C} \setminus [1, \infty)$ with reflection ($z \leftrightarrow 1-z$), inversion ($z \leftrightarrow z^{-1}$), and duplication identities.
2. **Bloch–Wigner $D_2(z)$ & 5-Term Pentagon Identity:** Connect `BlochWigner_lob` (`QOU/Archimedean/BlochWignerLobachevsky.lean`) to complex $\mathrm{Im}\,\mathrm{Li}_2(z) + \arg(1-z)\log|z|$ and prove the 5-term relation, discharging `Cl_2_PentagonHolds`, `HasPentagonRelation ℂ`, and `RogersPair`.
3. **Concrete `PreBlochGroup ℂ` / `BlochGroup ℂ` & $B_3(\mathbb{C})$ Quotient Instances:** Instantiate `HasBlochGroup ℂ`, `BlochWignerFiveTerm`, `Depth2IdentificationContext`, and Woronowicz $q$-exponential pentagon (`WoronowiczLeftCalculus`) over concrete rings/fields.

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.Archimedean.BlochQuotient.RogersPair` | 7 | 5 | 2 | `predicted-spectra/bloch-group-quotient-construction.lean:94` |
| `UNINST` | `class` | `QOU.AlgebraicSubstrate.GBDepthPeriodCorrespondence.GBDepthPeriodCorrespondence` | 4 | 2 | 0 | `mass-theory/gb-depth-period-correspondence.lean:56` |
| `UNINST` | `structure` | `QOU.WedderburnMass.DepthGradedFrobeniusModule` | 4 | 1 | 3 | `mass-theory/quantum-dilogarithm-stratified.lean:30` |
| `UNINST` | `class` | `QOU.BraidKnot.PentagonUVCommutation.WoronowiczLeftCalculus` | 3 | 3 | 7 | `braids-and-knots/pentagon-uv-commutation-woronowicz.lean:77` |
| `UNINST` | `class` | `QOU.Archimedean.FiveTwoTriangulation` | 3 | 3 | 0 | `lean/QOU/Archimedean/BlochWignerLobachevsky.lean:626` |
| `UNINST` | `class` | `QOU.Archimedean.BlochWignerInjective` | 3 | 1 | 0 | `predicted-spectra/bring-hyperbolic-knot-bloch-decomposition.lean:286` |
| `UNINST` | `class` | `QOU.Archimedean.SubstantiveFillers.Cl_2_PentagonHolds` | 2 | 2 | 0 | `lean/QOU/Archimedean/ThreeSubstantiveMathlibFillers.lean:117` |
| `UNINST` | `class` | `QOU.QPochhammer.AlgebraicGeometricEquivalence` | 2 | 2 | 2 | `mass-theory/algebraic-geometric-dilog-equivalence.lean:195` |
| `UNINST` | `class` | `QOU.BraidKnot.ZHabiroRogersSaddle` | 2 | 1 | 1 | `lean/QOU/BraidKnot/QuantumDilogarithm.lean:200` |
| `UNINST` | `class` | `QOU.LiftingDescent.TmDivisorChartInputs` | 2 | 1 | 0 | `lean/QOU/LiftingDescent/tm_dilogarithm_evaluation.lean:79` |
| `UNINST` | `class` | `QOU.QuantumBloch.PentagonUvCommutationContext` | 1 | 5 | 7 | `lean/QOU/QuantumBloch/pentagon_uv_commutation.lean:16` |
| `UNINST` | `class` | `QOU.BraidKnot.BringTrilogDepth3Witness` | 1 | 4 | 5 | `lean/QOU/BraidKnot/BringTrilogDepth3Witness.lean:55` |
| `UNINST` | `class` | `QOU.Archimedean.NaStokesPartBOrdering` | 1 | 3 | 3 | `lean/QOU/Archimedean/DilogNaStokesOrdering.lean:76` |
| `UNINST` | `class` | `QOU.AppendixSurreals.QouInfraDischargesGoncharovZeta5` | 1 | 1 | 0 | `lean/QOU/AppendixSurreals/QouInfraDischargesGoncharovZeta5.lean:90` |
| `UNINST` | `class` | `QOU.Torsion.QuantumDilogarithmContext` | 1 | 1 | 4 | `lean/QOU/Torsion/quantum_dilogarithm.lean:40` |
| `UNINST` | `class` | `QOU.Archimedean.BringHyperbolicDecomposition` | 1 | 1 | 0 | `predicted-spectra/bring-hyperbolic-knot-bloch-decomposition.lean:129` |
| `UNINST` | `class` | `QOU.Archimedean.UpstreamAdditions.ComplexLiTwoUnitCircleClassical` | 1 | 1 | 0 | `predicted-spectra/upstream-mathlib-additions.lean:233` |
| `UNINST` | `class` | `QOU.Archimedean.UpstreamAdditions.Cl_2_DoubleAngle` | 1 | 1 | 0 | `predicted-spectra/upstream-mathlib-additions.lean:284` |
| `UNINST` | `class` | `QOU.BraidKnot.PhiQAJMachineryIdentification.Li2QRegulator` | 1 | 1 | 1 | `stochastic-mechanics/phi-q-aj-machinery-identification.lean:200` |
| `UNINST` | `class` | `QOU.AppendixSurreals.Depth2IdentificationBlochSuslin.Depth2IdentificationContext` | 1 | 0 | 6 | `lean/QOU/AppendixSurreals/Depth2IdentificationBlochSuslin.lean:18` |

---

## Standalone `axiom` / `opaque` Declarations in `M1_DILOG_BLOCH_SUSLIN` (Sample up to 15)

- `opaque QOU.BraidKnot.phi_q_residual` (`lean/QOU/BraidKnot/QuantumDilogarithm.lean:52`)
- `opaque QOU.BraidKnot.li2_q_residual` (`lean/QOU/BraidKnot/QuantumDilogarithm.lean:87`)
- `opaque QOU.LiftingDescent.MI` (`lean/QOU/LiftingDescent/tm_dilogarithm_evaluation.lean:57`)
- `opaque QOU.LiftingDescent.lnq` (`lean/QOU/LiftingDescent/tm_dilogarithm_evaluation.lean:62`)
- `opaque QOU.LiftingDescent.z` (`lean/QOU/LiftingDescent/tm_dilogarithm_evaluation.lean:66`)
- `opaque QOU.AlgebraicSubstrate.GBDepthPeriodCorrespondence.GroupLikeDepth` (`mass-theory/gb-depth-period-correspondence.lean:31`)
- `opaque QOU.AlgebraicSubstrate.GBDepthPeriodCorrespondence.GoncharovPeriodFiltration` (`mass-theory/gb-depth-period-correspondence.lean:36`)
- `opaque QOU.AlgebraicSubstrate.HqBiFiltration.BiFiltration` (`mass-theory/hq-bi-filtration.lean:50`)

## 2026-11-20 — W7 slice (PR #8541, session_01VQDpPfKSC33hwjyKMw3EHV)

- **Done:** `Cl_2_DoubleAngle` is inhabited. `QOU/Archimedean/ClausenDoubleAngleSeries.lean` proves `Cl₂(2θ) = 2Cl₂(θ) − 2Cl₂(π−θ)` for **every** real θ, from the series by an odd/even split, with no dilogarithm. The interval version `QOU.Knot.Cl_2_duplication` only covered (0, π). The class docstring that called a tsum proof "blocked" is corrected.
- **Still open:** `ComplexLiTwoUnitCircleClassical` (Im Li₂(e^{iθ}) = Cl₂(θ)), the pentagon / Bloch–Wigner 5-term relation, and the Bloch group. The bean stays `todo`.

## 2026-11-20 (later) — Li₂ on the unit circle (PR #8597)

- `ComplexLiTwoUnitCircleClassical` is now inhabited: `Im Li₂(e^{iθ}) = Cl₂(θ)` is proved via `Complex.im_tsum`. `blochWigner_unit_circle_eq_Cl_2` is unconditional.
- **Finding:** `Cl_2_PentagonHolds` (`ThreeSubstantiveMathlibFillers.lean:117`) is vacuous. Its `closure : (Fin 5 → ℝ) → Prop` is class *data*, so `closure := fun _ => False` inhabits it. Do not instantiate it that way. The real 5-term relation needs Li₂ off the unit disk (analytic continuation), which is the remaining M1 work.

## 2026-11-20 (evening) — CORRECTION, and the pentagon is inhabited (PR pending, branch claude/cl2-pentagon-honest-2026-11-20)

**I wrote above that "the real 5-term relation needs Li₂ off the unit disk (analytic continuation), which is the remaining M1 work". That was wrong, and I did not check before writing it.** The corpus already has:
- `QOU.MathlibExt.cLiTwoExt`: Li₂ continued to ℂ ∖ [1,∞), agreeing with the series on the closed disc off the cut (`cLiTwoExt_eq_cLiTwo_of_norm_le_one`);
- `QOU.Archimedean.FiveTermProof.blochD`, with the five-term relation **proved** (`fiveSum_eq_zero`, PR #7946), plus inversion, reflection and Bloch–Suslin rigidity (`DilogTheoryArchimedean`).

The same wrong claim appears in my PR #8597 comment on #8526 and in my chat report. The epic `qou-dxbw` M1 build-plan items 1–2 (Li₂ continuation, D₂ five-term) are therefore already done. Only the Bloch-group items remain.

**Now done:** `Cl_2_PentagonHolds` is restated with its closure condition as a definition (the five unit-circle points are Suslin's five arguments) rather than a free field. It is inhabited from `fiveSum_eq_zero` via the new `blochD_exp : D(e^{iθ}) = Cl₂(θ)`. Library sweep: 26 ok, 0 RED; axioms clean.

## 2026-11-22 — the Bloch-group item: built, and the class's torsion claim is false as stated (wave-2, thread "Work dilogarithm and Bloch beans")

New file `QOU/Archimedean/BlochGroupComplex.lean`, commit `554f5a6281` on branch `claude/bloch-group-complex-2026-11-22` (PR waits on the owner's go):
- `pentagonSubgroup`: the subgroup of `PreBlochGroup ℂ` generated by Suslin's five-term relations (orientation of `FiveTermProof.fiveSum`), with `fiveArgs_admissible` showing no relation degenerates; `pentagonRelationComplex : HasPentagonRelation ℂ` as a `def`, not an instance.
- `blochWignerRegulator : P(ℂ) →+ ℝ`, induced by `blochD` via `fiveSum_eq_zero`.
- `blochWignerRegulator_ker_not_torsion`: `[3]` has `D(3) = 0` and infinite order. Detected by `deltaL ℓ` (Suslin's `z ∧ (1 − z)` paired with `log‖·‖` and a ℚ-linear `ℓ` with `ℓ(log 2) = 0`, `ℓ(log 3) = 1`; `linearIndependent_log_two_three` by unique factorisation), which kills the five-term relations and sends `[3]` to `−log 2`.
- `not_hasBlochGroup_blochWigner`: no `HasBlochGroup ℂ` over the genuine subgroup has the Bloch–Wigner regulator.

Sorry-free; axioms `[propext, Classical.choice, Quot.sound]`; `lean-verify` exit 0; self-assuming and vacuous-existential audits 0 candidates.

Consequence: `HasBlochGroup`'s `kernel_torsion` should be restated on `B(ℂ) = ker δ`, where it is not decided here. The witness `[3]` is not in `B(ℂ)` (`3 ∧ (−2)` is not torsion). Remaining on this bean: that restatement (owner call) and `B₃`.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**RESCOPE.** genuine P(ℂ) and Bloch–Wigner regulator built (554f5a6281, local); HasBlochGroup.kernel_torsion proved false on P(ℂ). Corrected question: torsion kernel on B(ℂ)=ker δ, plus B₃.

## Progress Update (2026-11-28)
- Landed `MathlibExt/BlochSuslinAndGoncharovB3.lean` (873 lines over `[CommRing R]`) via PR #10231 (`13900bbe51db6b303dc826e58ebde661c77a7027`).


## 2026-12-15 — hyperbolic library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope: polylogarithm, Bloch-Wigner and Bloch-Suslin groups are not hyperbolic-geometry milestones. Stays open.

## 2026-12-22T18:28:28Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed by thread 'Complete the Standard Model and isotope results' (2026-12-22, session https://claude.ai/code/session_01Qmmkt99DZVRJ9YToqkhZCf). First slice: the Bloch-Wigner five-term relation, after checking what main already has.

## 2026-12-22T19:16:55Z ("Complete the Standard Model and isotope results", round-5 lane F5)
2026-12-22 lane R5-F5: checked against main. Main already proves the Bloch–Wigner five-term relation (BlochWignerFiveTermInstance), the Bloch–Suslin rigidity, the pre-Bloch group of ℂ with its regulator, and that the regulator kernel is not torsion on P(ℂ). Main left open whether the kernel is torsion on B(ℂ), and stated Ramakrishnan's rigidity as the class RamakrishnanRigidity (D alone, on algBloch).
New, local commit afdc2cf2a6 (patch in /mnt/project-files/milestone-drain-2026-12-22/f5-lean/patches/): that class is false. At the real root r of the 5_2 cubic, 3[r] ∈ algBloch has D = 0 and infinite order (an automorphism of ℂ sends r to the 5_2 shape; the image has regulator Vol(5_2) > 0). The real conjecture (Neumann–Yang §4) uses the full Bloch map to ℂ/ℚ(2), so it stays open. Lean compiles, axioms standard, KG PASS. Waiting for an owner card before any PR.
Still open in this bean: complex Li_2 continuation identities, B_3(ℂ) and the Goncharov carriers (multi-week infra).

## 2026-12-22T20:15:43Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Owner chose "Open a draft PR" (2026-12-22 20:14Z). Draft PR #17587, issue #17586, head f4f77d832b. Merging needs its own card.

## 2026-12-22T22:17:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17587 merged. Restatement PR #17704 (issue #17676), head 66ca9d8ec8; checks clean; waits for an owner merge card. Refutation part of eao2 done; Li2/B3/Goncharov infrastructure stays todo.

## 2026-12-22T22:48:38Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17704 merged 22:47Z: RamakrishnanRigidity restated (D(ξ)=0 ⇒ ξ−ξ̄ torsion), D-only form kept as DOnlyRigidity with not_dOnlyRigidity. Refutation and restatement part of eao2 complete; remaining scope (complex Li2 identities, B3, Goncharov carriers) is multi-week infrastructure, left for a future claimant.
