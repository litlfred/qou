# Two Selected choices: the rung k_H and "Higgs midpoint (closest of six)"

Date: 2027-01-01. Branch `claude/selected-kH-higgs-midpoint-2027-01-01`. This is research only.
No content block, label or ACCURACY row is edited, and no PR is opened. Every change listed here
needs the owner's tap first.

**Owner tap, part (A).** Carl, 2027-01-01 20:47:25Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMBgLaCzd5o6imXdAMUcYd7v,
verbatim option "k_H free, show the family" on "k_H is proved independent; how should its two rows read?".
Applied on branch `claude/kH-free-family-2027-01-01`: the "sin2 thetaW (3 stage)" row shows the k_H = 1..k_R range
(selected = none) and the m̄_b row labels its value the k_H = 2 display row and lists the k_H family. Part (B), the Higgs
midpoint, was research only at that point.

**Owner tap, part (B).** Carl, 2027-01-01 20:47:31Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1qTusCVtozQs8PujM16EXV,
verbatim option "Tree, as the premise reads" on "Drop the Higgs midpoint; which Higgs mass should the row show?"
(consequence: "Show 124.9034 GeV: the Plancherel premise read on-shell, as its Lean class states; no scale or loop order
chosen."). This is rule R-lit below. Applied on the same branch: the m_H (Plancherel) row shows 124.9034 GeV (-2.70σ, was
the midpoint 125.2474 GeV at +0.43σ), the other versions are listed as computed members, and the row stays Selected
because the reading is independent of the premise (`higgs_reading_independent`). The producer still emits the key
`m_H_tree_1loop_midpoint_*`; no reader uses it now.

**Owner tap, m̄_b display row.** Carl, 2027-01-01 21:42:58Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKGL6cw53rsZ1ApvEqqwRFz,
verbatim option "Stop counting it" on "Should the m̄_b k_H = 2 display row still count in the summaries?" (consequence:
"Category 1 summaries, headline and paper table drop the m̄_b display row (it is not a prediction); small follow-up PR.").
Applied on the same branch through the generator: the ACCURACY row keeps its value and shows no pull ("—", no agreement
verdict); the Category 1 row goes from 8 to 7 observables (within 1σ 2/8 → 2/7, within 3σ 3/8 → 2/7, Derived-within-1σ
0/8 → 0/7) and drops the "two-stage 4L m_b" headline; the key-results table, the dashboard table (Part 2, 21 → 20 rows)
and the five m_b keys of `accuracy-headlines.witness.json` drop it.

- Preregistration (committed before any Lean was compiled):
  [`docs/audits/2027-01-01-selected-kH-higgs-midpoint/PREREGISTRATION.md`](2027-01-01-selected-kH-higgs-midpoint/PREREGISTRATION.md)
- Lean:
  [`QOU/StandardModel/SelectedKHAndHiggsMidpointIndependence.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SelectedKHAndHiggsMidpointIndependence.lean)
  (`0 sorry`, no new axioms; only `propext`, `Classical.choice` and `Quot.sound` appear, all from
  Mathlib tactics; no `classical` tactic, no division, no `Matrix`)
- Source map: `/mnt/project-files/selected-to-derived-2027-01-01/map.md` (lines 53, 78, 81)

## Verdicts

| Choice | Row | Route | Verdict |
|---|---|---|---|
| (A) k_H = 2 | sin²θ_W (3 stage), ACCURACY line 836, footnote [18]; the same rung feeds the m̄_b row (line 533, footnote [78]) | (b) independence | **Independent.** Two integer models satisfy every premise the row uses and differ only in k_H. Proved in Lean. |
| (B) Higgs midpoint (closest of six) | m_H (Plancherel + 1L/2L Degrassi), ACCURACY line 471, footnote [16] | map route (b): a rule stated without data, giving a reduction (c) | **The midpoint is dropped.** No reading of the premise produces it (proved in Lean). The six versions reduce to one smaller named choice, the *reading* of the Plancherel premise, which is independent (proved in Lean). Two data-free rules each fix one version, and they disagree. |

All preregistered expectations held.

## Literature

- **Heavy second doublet.** Gunion and Haber, "The CP-conserving two-Higgs-doublet model: the
  approach to the decoupling limit", Phys. Rev. D 67 (2003) 075019, hep-ph/0207010. Branco et
  al., "Theory and phenomenology of two-Higgs-doublet models", Phys. Rep. 516 (2012) 1,
  arXiv:1106.0034. In the general 2HDM the heavy-doublet mass (set by m₁₂² or M²) is a free
  parameter. The decoupling limit holds for every value, and the tree-level unitarity and
  stability conditions involve only the quartics. So nothing in the standard theory fixes the
  heavy-doublet scale. Any fixing must come from QOU structure.
- **Intermediate thresholds in running couplings.** Georgi, Quinn and Weinberg, Phys. Rev. Lett.
  33 (1974) 451. An intermediate scale cannot be fixed by one-loop running without low-energy
  coupling input. This is the corpus's `intermediate_scale_free` and the K1-kH route R11.
- **Higgs mass from a quartic.** Sirlin and Zucchini, Nucl. Phys. B 266 (1986) 389, for the
  one-loop relation between λ(μ) and the pole mass. Degrassi et al., "Higgs mass and vacuum
  stability in the Standard Model at NNLO", JHEP 08 (2012) 098, arXiv:1205.6497. Buttazzo et
  al., "Investigating the near-criticality of the Higgs boson", JHEP 12 (2013) 089,
  arXiv:1307.3536. In these works λ is an MS-bar coupling matched at μ₀ = M_t, at the highest
  loop order available. The residual dependence on μ₀ is treated as a theory uncertainty and is
  never averaged with a lower order. No reference takes a mean of the tree and one-loop pole
  masses as a prediction.

## Corpus

- **K1-kH no-go** (`/mnt/project-files/quark-mass-conditionals-2026-12-26/K1-kH.md`). Eleven
  preregistered routes were tried and none fixes k_H from structure alone. The (2,1)-hook Schur
  element [3]_q has no pole at q = ±1. The bar involution fixes at most the parity of k_H, and
  only once a bar character is declared.
- **Owner tap 2026-12-26 22:48Z.** k_H is a free named integer, scanned over 1..k_R, and k_H = 2
  is a display row only. The ACCURACY witness line 1499 and footnote [18] already say this.
  Footnote [18] lists the family k_H = 0, 1, 2, 3, 7, 14.
- **H₂.** H₂ is the (2,1)-hook idempotent of H₃(q), a non-carrier UV state
  (`Sm36HookIdempotent.lean` `row28_hook`, `docs/audits/2026-12-26-h2-second-doublet.md`).
- **Three-stage Lean.** `QOU/StandardModel/TwoStageWeinbergThreeStageRG.lean`, class
  `ThreeStageWeinbergThresholdRGClass`. The log-steps t_UV, t_mid, t_IR are free parameters, and
  the rung enters only through the split of t_mid + t_IR.
- **m_H producer.** `computations/standard_model/higgs_quartic_plancherel_rg_probe.py` with witness
  `higgs-quartic-plancherel-rg.witness.json`, Arm A. The top mass is now the QOU 172.5135 GeV
  (`_qou_mt_pole_gev`). The 2026-12-17 stage-T2 fit audit flagged the earlier PDG input and
  listed the same six values. The Lean class `HiggsPlancherelAndCriticalityClass`
  (`HiggsPlancherelAndSpectralTrace.lean`) states the premise as `six_mHPl_eq : 6 * mHPl =
  [3]_q * v`, documented as the *tree-level* relation.

## (A) k_H: proof of independence

**Premises the row uses.** The three-stage class fields (GQW projective pair, three-stage
one-loop running, EM sum, the neutron-rate fields), the Sweedler ladder, and N12/F18 (two
doublets on [M_H₂, M_R], one below). The ladder sets M_H₂ = M_Z s^(−k_H) and M_R = M_Z s^(−k_R),
which in scaled log-steps reads `SweedlerRungSplit`: t_IR = k_H ℓ and t_mid = (k_R − k_H) ℓ.

**Lean.**
- `kH_triangle_rung_law`. The coupling triangle equals
  −(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV − 1320 (k_R − k_H) ℓ.
- `kH_triangle_rung_difference` and `kH_triangle_rung_difference_ne_zero`. Changing the rung
  shifts the triangle by 1320 (k_H − k_H′) ℓ. The shift is nonzero in any characteristic-zero
  domain when ℓ ≠ 0.
- `kH_weinberg_slopes` and `kH_weinberg_cross_ratio_law`. One rung moves 3α₂⁻¹ by −15ℓ and
  5α₁⁻¹ + 3α₂⁻¹ by −30ℓ. The cross difference is
  𝒩𝒟′ − 𝒩′𝒟 = 15 ℓ (k − k′)(2𝒩₀ − 𝒟₀). So sin²θ_W = 𝒩/𝒟 depends on the rung unless
  sin²θ_W = 1/2.
- `kH_one_instance`, `kH_two_instance` and `kH_independent`. Two ℤ-instances of
  `ThreeStageWeinbergThresholdRGClass` together with the ladder split share inv_aU = 1290, the
  triplet-seesaw LR content (3, 1, 0, 1), t_UV = 2, k_R = 4, ℓ = 1 and the doublet counts 2 and
  1. They differ only in k_H ∈ {1, 2}, both inside 1 ≤ k_H ≤ k_R. Their triangles are −39240
  and −37920, and their projective ratios differ (the cross difference is nonzero).
- `hook_schur_no_s_power`. At q = q⁻¹ = 1 we have [3]_q = 3 and s = 0. So [3]_q = s^k u has no
  solution for k ≥ 1, and no such identity holds in every ring with q q⁻¹ = 1. The hook block
  carries no rung. This is the ring form of K1-kH §1.1.

**Why this covers every premise.** The H₃(q) facts (the hook idempotent, the Schur element
[3]_q, twist neutrality, the bar-even character) do not involve the ladder exponent, as K1-kH
§3 shows. N12/F18 fixes the doublet *counts* and not the scale. N70 needs a torus knot, which H₂
does not have. The 2HDM stability and unitarity conditions do not depend on the heavy mass
(Gunion–Haber). So the two models also satisfy those premises: nothing in them refers to k_H.

**Verdict.** k_H is independent of the premises the row uses. This agrees with the owner's
2026-12-26 ruling, and now it is proved.

**What would change (owner tap needed).**
- Row "sin2 thetaW (3 stage)". The choice "k_H = 2" becomes "k_H free, independent
  (`kH_independent`)". The value cell would show the k_H = 1..k_R family with selected = none,
  as footnote [18] already lists, instead of the k_H = 2 member. The title
  "M_H₂^(k_H=2)" would lose "=2".
- Row m̄_b (two-stage Sweedler, line 533, footnote [78]). It also reads k_H = 2, so the same
  label applies.
- The conditional premise "k_H" in `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture`
  can cite `kH_independent`.

## (B) "Higgs midpoint (closest of six)": reduction and a data-free rule

**The versions** (witness Arm A, computed with the QOU top mass; spin-one premise
6 m = [3]_q v, λ = [3]_q²/72):

| # | version | reading of the premise | m_H (GeV) |
|---|---|---|---|
| 1 | tree | on-shell: m is the pole mass | 124.9034 |
| 2 | 1L at μ₀ = M_t | MS-bar λ(M_t), Sirlin–Zucchini | 125.5914 |
| 3 | **midpoint of 1 and 2 (shown)** | none | 125.2474 |
| 4 | 2L at μ₀ = M_t | MS-bar λ(M_t), Degrassi NNLO | 126.0211 |
| 5 | 1L at μ₀ = m̄_t(M_t) | MS-bar λ(m̄_t) | 124.8642 |
| 6 | 2L at μ₀ = m̄_t(M_t) | MS-bar λ(m̄_t) | 125.3926 |

The footnote's "six" matches the stage-T2 audit's list: 1, 2, 3, 4, 6 and the single-sheet H₃
value. The single-sheet variant ([3]_q + 3)/12 changes the tree premise itself (the witness
gives bare 124.0066, 1L 124.6914 and 2L at M_t 125.1242 GeV). It is not a reading of the
spin-one premise. It is a separate named choice and should be its own row or be dropped. Arm B
(downward Coleman–Weinberg flow from λ(M_R) = h²/24) is a different premise and carries the
free rung k_R.

**Lean.**
- `HiggsPlancherelReading`. The premise 6 m_Pl = [3]_q v, 72λ = [3]_q², plus a reported mass
  with 36 m² = (72λ − d) v². Here d = 72δ is the cleared radiative shift: d = 0 is the on-shell
  reading, and d ≠ 0 is an MS-bar reading at some μ₀ and loop order.
- `higgs_reading_onShell_instance`, `higgs_reading_msbar_instance` and
  `higgs_reading_independent`. Two ℤ-models agree on q, v, m_Pl and λ, differ only in d (0 and
  −7), and report different masses (3 and 4). **The premise does not fix its own reading.**
- `higgs_reading_tree_of_zero_shift`. With d = 0 the reported mass squares to the tree mass.
- `higgs_midpoint_neither_reading`. For 0 < m₀ < m₁ and 2m = m₀ + m₁ we get
  4m₀² < 4m² < 4m₁². **The midpoint solves neither the tree relation nor the one-loop relation.**
  It is the output of no reading, no order and no scale.

**Data-free rules** (stated in the preregistration before any comparison):
- **R-lit**: use the reading the premise states. The Lean class calls m_H^(Pl) a tree-level
  mass, so this gives version 1, **124.9034 GeV**. It needs no μ₀ and no loop order.
- **R-cite**: use the highest order the producer computes, at the matching scale of the cited
  method (Degrassi 2012 and Buttazzo 2013 match at μ₀ = M_t). This gives version 4,
  **126.0211 GeV**, with the μ₀ spread |#4 − #6| = 0.63 GeV as a theory uncertainty.

The two rules disagree, so "closest of six" **reduces to one smaller named choice: the reading of
the Plancherel premise** (on-shell, or MS-bar at the cited method's scale). Each rule fixes one
version without data. The midpoint is excluded under both.

**What would change (owner tap needed).**
- Row m_H (line 471). Drop "closest of six" and the midpoint value. Then either
  - show R-lit (124.9034 GeV, choice "on-shell reading"), or
  - show R-cite (126.0211 ± 0.63 GeV theory, choice "MS-bar at μ₀ = M_t, 2L"), or
  - show every version with selected = none.
- Footnote [16]. Replace "the value shown is the closest of the six computed, a midpoint of the
  tree and one-loop results" with the rule chosen, and move the single-sheet variant to its own
  choice.
- Producer. `mh_pl_tree_1l_midpoint` (probe line 854) should stop being reported as a value.

## Comparison (reference only; no rule above used it)

Against PDG m_H = 125.20 ± 0.11 GeV:
- the withdrawn midpoint was +0.43σ;
- R-lit gives −2.70σ;
- R-cite gives +7.5σ (with a 0.63 GeV theory spread, it is about 1.3 theory-σ).

For k_H, footnote [18] lists sin²θ_W from 0.230087 (k_H = 14) to 0.231109 (k_H = 0).
Dropping the midpoint makes the m_H row worse under both rules. That is the expected cost of not
selecting a version by its miss.

## Checks

See the branch head commit message for the check output (Lean compile, `kg-update-check.sh
--check`, `strangler-ratchet-diff.py --base origin/main`).
