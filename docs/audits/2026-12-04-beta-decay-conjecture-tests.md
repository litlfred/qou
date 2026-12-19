# β-decay conjectures: which carry content, what is derived, what needs restating

**Date:** 2026-12-04 · **Thread:** "Test the beta decay conjectures" · **Base:** PR #11340 ·
**Lean:** `QOU/Nuclear/BetaDecayConjectureAudit.lean` · **Probe:**
`computations/probes/beta_decay_conjecture_tests_probe.py` (mpmath, 50 dps, proton q₀; no
measured value used) · **Witness:** `computations/probes/beta-decay-conjecture-tests.witness.json`

Scope: the eleven conjectures behind the rows `q_beta_free_neutron`, `q_beta_nine_strand`,
`q_beta_nine_strand_weyl_sinh`, `q_beta_tritium_15_strand`, `v_weak`, `g_a_zero`, `v_ud_cayley`,
`tau_n_bare`, `tau_n_coulomb` (CONJECTURES map in `computations/scorecard_epistemic_status.py`).
No alternative was chosen by its miss; no comparison with measurement is made here except where a
scored row already feeds a measured value in, which is reported as a finding.

## 0. Literature first

| topic | source | bearing |
|---|---|---|
| Neutron rate law | Czarnecki, Marciano, Sirlin, PRL 120 (2018) 202002, [arXiv:1802.01804](https://arxiv.org/abs/1802.01804); Seng et al. [arXiv:1907.06737](https://arxiv.org/abs/1907.06737) | the standard law is `1/τ_n = G_F²|V_ud|²m_e⁵(1+3g_A²) f (1+δ_R′)(1+Δ_R^V)/(2π³)`; the radiative factor is ≈ 3.9 % |
| ³He–³H binding difference | Nogga et al., PRC 67 (2003) 034004, [nucl-th/0202037](https://arxiv.org/abs/nucl-th/0202037); Miller, Opper, Stephenson, [nucl-ex/0602021](https://arxiv.org/abs/nucl-ex/0602021); Machleidt–Müther [nucl-th/0011057](https://arxiv.org/abs/nucl-th/0011057) | of the 764 keV mirror difference, point+EM Coulomb gives ≈ 650–690 keV; the rest (≈ 70 keV) is charge-symmetry breaking of the strong force (Okamoto–Nolen–Schiffer) |
| g_A in quark models | SU(6) 5/3; relativistic (Melosh / light-front) depletion to ≈ 1.25: Brodsky & Schlumpf, Phys. Lett. B 329 (1994) 111, [hep-ph/9402214](https://arxiv.org/abs/hep-ph/9402214) (`brodsky-schlumpf1994`; attribution corrected 2026-12-18, it was given as "Ma"); review [hep-ph/9607254](https://arxiv.org/abs/hep-ph/9607254) | `g_A⁽⁰⁾(1) = 5/4` below is the classical value of the same depletion; whether 3/4 is exactly the light-front factor was not checked |
| Cabibbo | Cabibbo 1963; Gatto–Sartori–Tonin 1968 | first-row unitarity with three generations is `|V_ud|² + |V_us|² + |V_ub|² = 1` |
| Borromean volume | Thurston notes: Vol(S³ ∖ Borromean) = 7.32772… = 8G | already in corpus (C9-Λ = Vol(𝓑₃)) |

## 1. Results per conjecture

### C1 `decay-functional-weight-trace`, C2 `nucleon-elements-gamma-gamma-base`: definitions, not conjectures

`decayFunctionalIsWeightTrace_of_def` and `nucleonElementsAreGammaGammaBase_of_def` inhabit both
classes by `rfl`: C1 quantifies over a free functional ε and C2 over free elements, so each is
satisfied by the object it names. A class that cannot be false is a definition (C1) or a
selection (C2). The content that is genuinely open is one sentence: *the β-decay amplitude is
this functional on these elements*, which needs an independent definition of the weak amplitude
(the one-sided vertex placement is open, `2026-11-15-one-sided-weak-vertex.md`). **Restatement
proposed (card).**

### C3 `decay-energy-scale`

Has content (it fixes Q_β up to E₀). Unchanged; the scale question is the owner's open U-1 item
(2026-12-04 ruling).

### C9-F `nine-strand-saddle-factorises`, C9-H `nine-strand-hopf-quantum`: each is one equation

* `saddleFactorises_iff`: `NineStrandSaddleFactorises L Λ q ΔF ↔ ΔF = 2Λ·L(q)`. The existential
  over saddle weights is always witnessed (all weights 1, Z_p = q²) and every witness gives the
  same release, so the factorisation clause says nothing beyond the value.
* `hopfQuantum_iff`: `NineStrandHopfQuantum ↔ Q_β = ΔF`.
* `c9F_and_c9H_iff`: together they are `Q_β = 2Λ·L(q)` and nothing else.

So "the saddle factorises" is not what the class asserts. To make C9-F a real statement the
weights must be pinned (the quark weights `kWeight q 1 3 · t_c`, `kWeight q 2 3 · t_c` and the
lepton words used in `nine_strand_conditional_discharge_package`), not existentially quantified.
**Restatement proposed (card).**

### C9-Λe `nine-strand-electron-anchor`, `weyl-balanced-finite-qdilog-scale`

Both have content and are rivals for one number Λ/m_e (scored: Λe, ruling 2026-12-03; 8G·m_e and
its Weyl-balanced form are labelled backups). Jointly they force `ln τ_e = −1/(8G_q^sinh)`, which
fails already at q = 1 (`τ_e → 1/2`, `8G ln 2 ≈ 5.08 ≠ 1`), so the two may never be asserted
together. This is the existing round-2 finding (`2026-12-03-c9-lambda-anchor-findings.md` §1);
no new result.

### `tritium-mirror-coulomb-closure`: the class is a definition, and the scored row is circular

* `tritiumMirrorCoulombClosure_of_def`: the class `dE = E_C(³He) − E_C(³H)` is inhabited by
  naming dE.
* `qValueTritium_eq_kinematic`: `Q_β(³H) = Q_β(n) − (B(³H) − B(³He))` for **every** binding,
  no Coulomb or charge-symmetry input.
* `tritium_closure_iff_strong_equal`: with B = B_strong − E_C, the closure holds **iff**
  B_strong(³H) = B_strong(³He). On the K₃ model that is the hypothesis `χpp = χnn` of
  `fifteen_strand_tritium_qbeta_reduction`.

The real conjecture is therefore charge symmetry of the strong bond, `χpp = χnn`, and the
literature (§0) says it fails by about 10 % of the mirror difference. Separately, the scored row
`q_beta_tritium_15_strand` feeds **the AME2020 mirror binding difference 0.76375 MeV** in as
ΔE_C (ACCURACY.md row; probe `qbeta_nine_strand_stinespring_volume_probe.py`). By the kinematic
identity that makes the row `Q_β(n)` minus a measured number: it re-tests the neutron row and
nothing else. **Restatement and re-scoring proposed (card).**

### `electroweak-vev-fixed-point`: the fixed point is unique (derived)

`cubic_root_unique` and `ew_fixed_point_unique`: the cubic `ℏ_q²Hα³ − Hα² + Tα − 1` is strictly
increasing when `H < 3ℏ_q²T`, so two positive fixed points coincide. Identity used:
`12a·g = (3a s − 2H)² + 3a²d² + 4(3aT − H²)`. At q₀ the margin `3ℏ_q²T − H = 7.6486` and the
cubic has exactly one real root, α_v = 0.0038107117525420; the margin vanishes at
q* = 1.011798, so the theorem covers all q ≥ q*. At q = 1 (ℏ_q = 0) the cubic drops to a
quadratic with two positive roots (0.0052, 2416.7): the uniqueness is a q ≠ 1 phenomenon. The
class names one number, so no root selection is hidden in it. **Derivation; no restatement.**

### `weak-axial-cabibbo-cayley`

* `gAZero_one`: `g_A⁽⁰⁾(1) = 5/4`, the SU(6) 5/3 depleted by 3/4 (classical-formula recovery; a
  remark per the 2026-12-03 highlighting ruling). At q₀: 1.2545035.
* `cabibbo_one`: at q = 1, `|V_ud|² = 1`, `|V_us|² = 0`; tan θ_C = 2h/[2]_q = 2 tanh(ln q), so
  mixing is a pure q-effect. At q₀: |V_us| = 0.2035734.
* The proved `|V_ud|² + |V_us|² = 1` is first-row unitarity of a 2×2 block, i.e. it asserts
  `V_ub = 0`. The block should say so. **Wording restatement proposed (card).**

### `neutron-lifetime-weak-bridge`

The class claims the model couplings enter "the standard rate law unchanged", and its law is
`Γ·4p³ħm_p⁴ = α_v⁴m_e⁵|V_ud|²(1+3g_A²)f`, which with `G_F = α_v²/(√2 m_p²)` is the standard law
**without** the radiative factor `(1+δ_R′)(1+Δ_R^V)`. The factor is a QED computation, an input of
the rate law like f, not of the model. As stated the class asserts a tree-level law under the name
of the standard one. **Restatement proposed (card):** either add the radiative factor as a
labelled rate-law input, or call the law tree-level.

## 2. Summary

| conjecture | verdict |
|---|---|
| C1 | definition (Lean) → restate |
| C2 | selection (Lean) → restate |
| C3 | content; unchanged |
| C9-F | ≡ `ΔF = 2ΛL(q)` (Lean) → restate or pin weights |
| C9-H | ≡ `Q_β = ΔF` (Lean) → restate |
| C9-Λe / Weyl 8G | content; rivals, already documented |
| tritium closure | definition (Lean); true hypothesis is χpp = χnn, contradicted in literature; scored row circular |
| EW vev | **unique fixed point derived** for q ≥ 1.0118 |
| g_A + Cabibbo | classical limits derived (5/4; no mixing); unitarity means V_ub = 0 |
| τ_n bridge | tree-level law named "standard" → restate |

## 3. Owner decisions applied (cards, 2026-12-04 16:40–16:41Z)

| card | applied |
|---|---|
| C1 definition, C2 selection | `def:decay-functional-weight-trace`, `def:nucleon-elements-gamma-gamma-base`; rows `q_beta_free_neutron`, `m_n`, `delta_m_np` rest on `conj:decay-energy-scale` plus the named open reading |
| Pin saddle weights in C9-F | `NineStrandSaddleFactorises` now names the core sectors `kWeight q 1 3` / `kWeight q 2 3` with charge-graded lepton weight 1; `pinned_release`; C9-H prose is `Q_β = ΔF` |
| Restate as χpp = χnn, re-score | class `StrongChargeSymmetryK3` replaces `TritiumMirrorCoulombClosure`; `tritium_qbeta_of_charge_symmetry`; row scored on the production derived Coulomb |
| Add RC input, state V_ub = 0 | `NeutronLifetimeWeakBridgeClass` takes `radCorr`; labelled unscored τ_n with the radiative factor (bare 922.85 s, with f_C 894.11 s); Cabibbo block names V_ub = 0 |

**Tritium re-score.** The production derived Coulomb difference (`coulomb_energy.mirror_displacement_mev(2, 1, 3)`, shape "derived") is ΔE_C = 0.94817 MeV. With the Weyl-balanced neutron release 0.78156 MeV this gives Q_β(³H) = −0.16661 MeV: the model, under charge symmetry and its own Coulomb, predicts tritium stable. The production Coulomb at A = 3 exceeds the whole measured mirror split (0.764 MeV) and the literature's Coulomb part (≈ 0.65–0.69 MeV) by about 40 % at c = 1 (see the cell-coefficient note below). That is a finding about the A = 3 Coulomb term, reported here, not fitted.

**Cell coefficient (added 16:59Z, from the Coulomb-radius thread).** The 0.94817 MeV above uses the cell coefficient c = 1 that is on main. With the owner-tapped c = q₀² (PR #11344, not yet merged), E_C scales by 1/q₀²: ΔE_C = 0.76958 MeV and Q_β(³H) = +0.01198 MeV (−35.6 % against 0.01859 MeV), so tritium decays. The −0.167 MeV result is a c = 1 result. The scored row stays on main's c = 1 until #11344 merges; both values are in the witness and the row.
