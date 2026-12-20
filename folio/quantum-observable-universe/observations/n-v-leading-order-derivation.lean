/-
  # Leading-order N_v from Bring action + tower depth

  Combines the two upstream conjectures:
    conj:n-v-bring-action      (S_5 acts on H_n at EW slice)
    conj:n-v-tower-depth-ninety (depth from m_e to v = 90)

  to derive the leading-order closure
    N_v = |S_5| · q_0^90 = 120 · q_0^90

  This is a CONDITIONAL theorem: derived from the two upstream
  axioms, modulo the sub-leading correction (currently a separate
  conjecture for the residual 0.58%).

  Ref: [leitner2026] `conj:n-v-leading-order-derivation`,
       [leitner2026] `conj:n-v-bring-action`,
       [leitner2026] `conj:n-v-tower-depth-ninety`.
-/

import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic

namespace QOU.Observations

/- The decimals `q_0_real := 1.10998`, `m_e_real := 0.51099895069` and
   `v_ew_real := 246220` are retired from Lean (owner card 2026-12-11, "Named
   hypothesis, value in prose", superseding the 2026-11-22 "Keep it in Lean,
   labelled"; copy in fsh-guts `retired-lean/q0-measured-comparisons-2026-12-11/`).
   The substrate parameter `q`, the electroweak scale `v` and the electron mass
   `m` are now arguments, and the measured ratio enters only through the named
   hypothesis `v_over_m_e_bridge` below. -/

/-- Definition of N_v from `ex:hadron-half-life-verification`:
    N_v := 3 v / m_e, as a function of the electroweak scale `v` and the
    electron mass `m`. -/
noncomputable def N_v (v m : ℝ) : ℝ := 3 * v / m

/-- **Named hypothesis (depth + Bring rescaling → ratio).**

    `v_over_m_e_bridge q v m` says that the electroweak scale `v` and the
    electron mass `m` satisfy

      `v / m = (|S_5| / 3) · q^90 · (1 + ε₁) = 40 · q^90 · (1 + ε₁)`

    for some sub-leading correction `|ε₁| ≤ 6/1000`.

    The factor `40 = |S_5| / 3` is the intended contribution of the Bring
    fibre functor: the `|S_5| = 120` Markov-trace rescaling at the EW slice
    (`NVBringAction`) factors through the `3`-fold splitting
    `N_v := 3 · v / m_e`. The exponent `90` is the intended Coxeter tower
    depth from `m_e` to `v` (`conj:n-v-tower-depth-ninety`), with each Hecke
    generation rescaling the mass scale by `q`.

    **Status: a named hypothesis, not a theorem** (owner card 2026-12-11,
    "Named hypothesis, value in prose"). Lean no longer contains `v`, `m_e`
    or `q₀` as decimals, so nothing here is checked against measurement.

    ## The measured comparison (prose only)

    With PDG `v = 246.220 GeV`, CODATA 2022 `m_e = 0.51099895069 MeV` and
    `q = 1.10998`, recomputed 2026-09-03 in exact rational arithmetic and
    cross-checked at 50 dps:

      `v / m_e   = 481 840.5197…`
      `q^90      =  11 977.4350…`
      `ratio     =      40.2290…`
      `ε         =       0.0057255983…`

    so `|ε| ≤ 0.006` holds there with a headroom factor of 1.048. The
    integers `40` and `90` were found by matching this measured ratio and are
    NOT yet derived: until bean `qou-5lib` derives them they are a selection
    against the target, and nothing downstream may cite the comparison as a
    prediction.

    The open work is unchanged: (i) `BraneTowerLevel` as a GB filtration
    grade, (ii) the `q`-rescaling-per-generation lemma, (iii) the categorical
    derivation of the `|S_5| / 3` Bring fibre-functor contribution.

    Ref: [leitner2026] `def:hecke-mass-element`,
         `conj:mass-endomorphism`,
         `conj:n-v-bring-action`,
         `conj:n-v-tower-depth-ninety`. -/
def v_over_m_e_bridge (q v m : ℝ) : Prop :=
  ∃ ε₁ : ℝ, |ε₁| ≤ 6 / 1000 ∧ v / m = 40 * q ^ (90 : ℕ) * (1 + ε₁)

/-- **Theorem (Leading-order N_v), conditional on the named hypothesis.**

    For any substrate parameter `q`, electroweak scale `v` and electron mass
    `m` satisfying `v_over_m_e_bridge q v m`, the electroweak topological
    invariant `N_v = 3 v / m` admits the leading-order closure

      `N_v = 120 · q^90 · (1 + ε)`,  `|ε| ≤ 6/1000`,

    where `120 = 3 · 40 = |S_5|` recovers the full Bring-automorphism-group
    order from the explicit `3` in `N_v := 3 v / m_e`. Its meaning rests on
    `NVBringAction` and `tower_depth_m_e_to_v_is_ninety`; its proof uses only
    the named hypothesis. -/
theorem n_v_leading_order (q v m : ℝ) (h : v_over_m_e_bridge q v m) :
    ∃ ε : ℝ, |ε| ≤ 6 / 1000 ∧ N_v v m = 120 * q ^ (90 : ℕ) * (1 + ε) := by
  -- Extract v/m = 40 · q^90 · (1 + ε₁) from the named hypothesis.
  obtain ⟨ε₁, h_eps, h_ratio⟩ := h
  refine ⟨ε₁, h_eps, ?_⟩
  -- N_v := 3 · v/m = 3 · (40 · q^90 · (1+ε₁)) = 120 · q^90 · (1+ε₁)
  unfold N_v
  have hsplit : (3 * v / m : ℝ) = 3 * (v / m) := by ring
  rw [hsplit, h_ratio]
  ring

end QOU.Observations
