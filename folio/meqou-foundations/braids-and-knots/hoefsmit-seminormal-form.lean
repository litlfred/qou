/-
  Hoefsmit seminormal form, checked on H_3(q).

  For each partition λ ⊢ n, the Hoefsmit form (Hoefsmit 1974, Ram 1997;
  the relations for general λ are `QOU.BraidKnot.SeminormalGeneral.gen_sq`,
  `gen_braid`, `gen_comm`, ring-first) gives an explicit
  matrix representation ρ_λ: H_n(q) → M_{d_λ}(R) on the basis of
  standard Young tableaux. The diagonal entry for generator T_i is
  a_ρ = h/(1 - q^{-2ρ}) where ρ is the axial distance.

  **Algebraic form.** The Hoefsmit form is rational in
  `q^±1` over any field `R ⊇ ℚ(q)`; the off-diagonal entry is the
  formal square root `b` of `a · a' + 1`, supplied as data — there
  is no `Real.sqrt` in the algebraic statement.  The Archimedean
  evaluation `q ↦ q₀ ∈ ℝ` is performed downstream
  (`QOU.Calculations`).

  Ref: [hoefsmit1974] P.N. Hoefsmit, "Representations of Hecke algebras
       of finite groups with BN-pairs of classical type", PhD thesis, 1974.
       [wenzl1988] https://doi.org/10.1007/BF01404457
       [leitner2026] §5.5, prop:hoefsmit-seminormal-form
-/

import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic

namespace QOU.BraidKnot

universe u

/-- The diagonal entry in the Hoefsmit seminormal form
    (axial-distance `ρ`).  Specialised to `ℝ` per §7c.  The
    positivity hypothesis `hq : q > 1` is carried for uniformity
    with the downstream lemmas (it is not used in the body). -/
noncomputable def hoefsmitEntry
    (q : ℝ) (_hq : q > 1) (rho : ℤ) : ℝ :=
  let h := q - q⁻¹
  h / (1 - q ^ (-2 * rho))

/-- The off-diagonal entry of the Hoefsmit seminormal form is the
    formal square root `b` of `a · a' + 1`.  Rather than
    introducing `Real.sqrt`, we supply `b` as data and require
    the algebraic identity `b² = a·a' + 1` as a hypothesis on the
    caller's side. -/
structure HoefsmitOffDiag (q : ℝ) (hq : q > 1) (rho : ℤ) where
  b : ℝ
  b_sq : b ^ 2 = hoefsmitEntry q hq rho * hoefsmitEntry q hq (-rho) + 1

/-- The off-diagonal entry as the Archimedean square root.  Used by
    the block-determinant lemma below, where the non-negativity of the
    radicand `a·a' + 1` is established for `q > 1`, `ρ ≠ 0`. -/
noncomputable def hoefsmitOffDiag (q : ℝ) (hq : q > 1) (rho : ℤ) : ℝ :=
  Real.sqrt (hoefsmitEntry q hq rho * hoefsmitEntry q hq (-rho) + 1)

/-- Helper: q^n ≠ 1 for q > 1 and n : ℤ with n ≠ 0. -/
private theorem hoefsmit_zpow_ne_one {q : ℝ} (hq : q > 1) {n : ℤ} (hn : n ≠ 0) :
    q ^ n ≠ 1 := by
  intro h_eq
  rcases lt_or_gt_of_ne hn with hn_neg | hn_pos
  · -- n < 0: q^n = (q^(-n).toNat)⁻¹ < 1, contradicts h_eq = 1
    have hnn : 0 ≤ -n := by omega
    have hpos : 0 < (-n).toNat := by omega
    have hn_eq : n = -(↑((-n).toNat) : ℤ) := by
      rw [Int.toNat_of_nonneg hnn]; ring
    rw [hn_eq, zpow_neg, zpow_natCast] at h_eq
    have hpow : 1 < q ^ (-n).toNat := one_lt_pow₀ hq (Nat.pos_iff_ne_zero.mp hpos)
    have hlt : (q ^ (-n).toNat)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hpow
    linarith [hlt, h_eq.ge]
  · -- 0 < n: q^n > 1, contradicts h_eq = 1
    have hnn : 0 ≤ n := by omega
    have hpos : 0 < n.toNat := by omega
    have hn_eq : n = (↑(n.toNat) : ℤ) := (Int.toNat_of_nonneg hnn).symm
    rw [hn_eq, zpow_natCast] at h_eq
    have hpow : 1 < q ^ n.toNat := one_lt_pow₀ hq (Nat.pos_iff_ne_zero.mp hpos)
    linarith [hpow, h_eq.le]

/-- Helper: for `q > 1` and `n ≥ 1`, we have `q ≤ q^n`. -/
private theorem hoefsmit_self_le_pow {q : ℝ} (hq : 1 < q) :
    ∀ n : ℕ, 1 ≤ n → q ≤ q ^ n := by
  intro n hn
  calc q = q ^ 1 := (pow_one q).symm
    _ ≤ q ^ n := pow_le_pow_right₀ (le_of_lt hq) hn

/-- Helper: for `q > 1` and `ρ : ℤ` with `ρ ≠ 0`, the squared difference
    `(q^ρ - q^{-ρ})²` dominates `(q - q⁻¹)²`. -/
private theorem hoefsmit_zpow_diff_sq_ge {q : ℝ} (hq : q > 1) {ρ : ℤ} (hρ : ρ ≠ 0) :
    (q - q⁻¹) ^ 2 ≤ (q ^ ρ - q ^ (-ρ)) ^ 2 := by
  have hq_pos : (0 : ℝ) < q := lt_trans zero_lt_one hq
  have hq0 : q ≠ 0 := ne_of_gt hq_pos
  have hq_inv_lt : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h_h_pos : 0 < q - q⁻¹ := by linarith
  -- Reduce to natural-number power: let n := |ρ| ≥ 1.
  set n := ρ.natAbs with hn_def
  have hn_pos : 0 < n := Int.natAbs_pos.mpr hρ
  have hn_ge_one : 1 ≤ n := hn_pos
  -- The squared difference is symmetric under ρ ↔ -ρ, and equals (q^n - q^(-n))²
  have h_sq_eq : (q ^ ρ - q ^ (-ρ)) ^ 2 = (q ^ n - (q ^ n)⁻¹) ^ 2 := by
    rcases Int.natAbs_eq ρ with h_pos | h_neg
    · -- ρ = ↑n
      rw [show ρ = (↑n : ℤ) from h_pos, zpow_natCast, zpow_neg, zpow_natCast]
    · -- ρ = -↑n
      rw [show ρ = -(↑n : ℤ) from h_neg, neg_neg, zpow_natCast, zpow_neg, zpow_natCast]
      ring
  rw [h_sq_eq]
  -- Now: (q - q⁻¹)² ≤ (q^n - (q^n)⁻¹)² with n ≥ 1.
  have hqn_ge : q ≤ q ^ n := hoefsmit_self_le_pow hq n hn_ge_one
  have hqn_pos : (0 : ℝ) < q ^ n := pow_pos hq_pos n
  have hqn_ge_one : (1 : ℝ) ≤ q ^ n := le_trans (le_of_lt hq) hqn_ge
  -- Inverse direction: (q^n)⁻¹ ≤ q⁻¹  ⇔  q ≤ q^n  (both positive)
  have hqn_inv_le : (q ^ n)⁻¹ ≤ q⁻¹ := by
    rw [inv_le_inv₀ hqn_pos hq_pos]; exact hqn_ge
  -- Both base differences are non-negative
  have h_diff1_nn : 0 ≤ q - q⁻¹ := le_of_lt h_h_pos
  have h_diff2_nn : 0 ≤ q ^ n - (q ^ n)⁻¹ := by linarith
  -- Squares preserve order on non-negatives: x ≤ y → x² ≤ y² (both ≥ 0)
  have h_diff_le : q - q⁻¹ ≤ q ^ n - (q ^ n)⁻¹ := by linarith
  exact pow_le_pow_left₀ h_diff1_nn h_diff_le 2

/-- The 2×2 Hoefsmit block has determinant -1 (from the Hecke relation).
    This is the product of eigenvalues: q · (-q⁻¹) = -1. -/
theorem hoefsmit_block_det (q : ℝ) (hq : q > 1) (rho : ℤ) (hrho : rho ≠ 0) :
    let a := hoefsmitEntry q hq rho
    let a' := hoefsmitEntry q hq (-rho)
    let b := hoefsmitOffDiag q hq rho
    a * a' - b ^ 2 = -1 := by
  -- The proof reduces to: b² = a*a' + 1, since b = √(a*a'+1) and a*a'+1 ≥ 0.
  -- Then a*a' - b² = a*a' - (a*a'+1) = -1 by ring.
  -- Non-negativity of a*a' + 1 reduces (by algebraic manipulation) to the
  -- inequality (q^ρ - q^{-ρ})² ≥ (q - q⁻¹)², proved as
  -- `hoefsmit_zpow_diff_sq_ge` above.
  have hq_pos : (0 : ℝ) < q := lt_trans zero_lt_one hq
  have hq0 : q ≠ 0 := ne_of_gt hq_pos
  -- Side facts on denominators
  have h2r : (2 * rho : ℤ) ≠ 0 := by intro h; exact hrho (by omega)
  have h_den1 : (1 : ℝ) - q ^ (-2 * rho) ≠ 0 := by
    have h_ne : q ^ (-2 * rho) ≠ 1 := by
      have : (-2 * rho : ℤ) ≠ 0 := by intro h; exact h2r (by omega)
      exact hoefsmit_zpow_ne_one hq this
    intro h; exact h_ne (by linarith)
  have h_den2 : (1 : ℝ) - q ^ (-2 * -rho) ≠ 0 := by
    have h_ne : q ^ (-2 * -rho) ≠ 1 := by
      have : (-2 * -rho : ℤ) ≠ 0 := by intro h; exact h2r (by omega)
      exact hoefsmit_zpow_ne_one hq this
    intro h; exact h_ne (by linarith)
  -- Key inequality on q^ρ - q^{-ρ}
  have h_zpow_diff_pos : (q ^ rho - q ^ (-rho)) ^ 2 > 0 := by
    have h_ne : q ^ rho ≠ q ^ (-rho) := by
      intro h_eq
      -- q^rho = q^{-rho} ⇒ multiplying both sides by q^rho gives q^(2*rho) = 1
      have hmul : q ^ rho * q ^ rho = q ^ (-rho) * q ^ rho := by rw [h_eq]
      have h_lhs : q ^ rho * q ^ rho = q ^ (2 * rho) := by
        rw [show (2 * rho : ℤ) = rho + rho from by ring, zpow_add₀ hq0]
      have h_rhs : q ^ (-rho) * q ^ rho = (1 : ℝ) := by
        rw [← zpow_add₀ hq0, neg_add_cancel, zpow_zero]
      rw [h_lhs, h_rhs] at hmul
      exact hoefsmit_zpow_ne_one hq h2r hmul
    exact sq_pos_of_ne_zero (sub_ne_zero.mpr h_ne)
  -- Compute a * a' + 1 explicitly:
  --   a * a' = h² / [(1-q^{-2ρ})(1-q^{2ρ})] = -h² / (q^ρ - q^{-ρ})²
  --   so a * a' + 1 = ((q^ρ - q^{-ρ})² - h²) / (q^ρ - q^{-ρ})²
  have h_ineq : (q - q⁻¹) ^ 2 ≤ (q ^ rho - q ^ (-rho)) ^ 2 :=
    hoefsmit_zpow_diff_sq_ge hq hrho
  -- a * a' + 1 ≥ 0 via algebraic identity
  have h_nn : 0 ≤ hoefsmitEntry q hq rho * hoefsmitEntry q hq (-rho) + 1 := by
    simp only [hoefsmitEntry]
    -- Express the product algebraically.  Key identity (over ℝ with denominators ≠ 0):
    --   h/(1-q^{-2ρ}) · h/(1-q^{2ρ}) + 1
    --     = ((q^ρ - q^{-ρ})² - (q-q⁻¹)²) / (q^ρ - q^{-ρ})²
    have h_alg : (q - q⁻¹) / (1 - q ^ (-2 * rho)) * ((q - q⁻¹) / (1 - q ^ (-2 * -rho))) + 1
        = ((q ^ rho - q ^ (-rho)) ^ 2 - (q - q⁻¹) ^ 2) / (q ^ rho - q ^ (-rho)) ^ 2 := by
      have h_id1 : q ^ (-2 * rho) = (q ^ rho)⁻¹ * (q ^ rho)⁻¹ := by
        rw [show (-2 * rho : ℤ) = -rho + -rho by ring, zpow_add₀ hq0, zpow_neg]
      have h_id2 : q ^ (-2 * -rho) = q ^ rho * q ^ rho := by
        rw [show (-2 * -rho : ℤ) = rho + rho by ring, zpow_add₀ hq0]
      have h_id3 : q ^ (-rho) = (q ^ rho)⁻¹ := zpow_neg q rho
      rw [h_id1, h_id2, h_id3]
      have hqr0 : q ^ rho ≠ 0 := zpow_ne_zero _ hq0
      have hdiff_ne : q ^ rho - (q ^ rho)⁻¹ ≠ 0 := by
        rw [← h_id3]
        intro h
        have := h_zpow_diff_pos
        rw [h] at this
        simp at this
      have hden1' : (1 : ℝ) - (q ^ rho)⁻¹ * (q ^ rho)⁻¹ ≠ 0 := by
        rw [← h_id1]; exact h_den1
      have hden2' : (1 : ℝ) - q ^ rho * q ^ rho ≠ 0 := by
        rw [← h_id2]; exact h_den2
      have hsq_ne : (q ^ rho - (q ^ rho)⁻¹) ^ 2 ≠ 0 := pow_ne_zero _ hdiff_ne
      -- The atomic denominator after clearing is `s² - 1` (s := q^rho); supply its nonzero.
      have hs2_ne : (q ^ rho) ^ 2 - 1 ≠ 0 := by
        intro h
        apply hden2'
        have hsq : q ^ rho * q ^ rho = (q ^ rho) ^ 2 := by ring
        rw [hsq]; linarith
      have hs2_ne' : (1 : ℝ) - (q ^ rho) ^ 2 ≠ 0 := fun h => hs2_ne (by linarith)
      field_simp [hqr0, hden1', hden2', hsq_ne, hdiff_ne, hs2_ne, hs2_ne']
      ring
    rw [h_alg]
    apply div_nonneg
    · linarith
    · exact sq_nonneg _
  -- Now finish: rewrite b² = a*a' + 1 via Real.sq_sqrt
  show hoefsmitEntry q hq rho * hoefsmitEntry q hq (-rho) -
       hoefsmitOffDiag q hq rho ^ 2 = -1
  unfold hoefsmitOffDiag
  rw [Real.sq_sqrt h_nn]
  ring

-- Helper `hoefsmit_zpow_ne_one` is defined above (before `hoefsmit_block_det`).

/-- The trace of the 2×2 block equals h = q - q⁻¹.
    Proved: a_ρ + a_{-ρ} = h for all ρ ≠ 0. -/
theorem hoefsmit_block_trace (q : ℝ) (hq : q > 1) (rho : ℤ) (hrho : rho ≠ 0) :
    hoefsmitEntry q hq rho + hoefsmitEntry q hq (-rho) = q - 1/q := by
  simp only [hoefsmitEntry]
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  -- Rewrite the exponents: -2 * -rho = 2 * rho, and -2 * rho = -(2 * rho)
  have neg_exp : (-2 : ℤ) * -rho = 2 * rho := by ring
  have neg_rho_exp : (-2 : ℤ) * rho = -(2 * rho) := by ring
  rw [neg_exp, neg_rho_exp, zpow_neg]
  -- Let x := q^(2 * rho)
  set x := q ^ (2 * rho) with hx_def
  -- Non-zero conditions
  have hx0 : x ≠ 0 := zpow_ne_zero _ hq0
  have h2r : (2 * rho : ℤ) ≠ 0 := by intro h; exact hrho (by omega)
  have hx1 : x ≠ 1 := hoefsmit_zpow_ne_one hq h2r
  have h1x : (1 : ℝ) - x ≠ 0 := sub_ne_zero.mpr hx1.symm
  have h1xi : (1 : ℝ) - x⁻¹ ≠ 0 := by
    have : x⁻¹ ≠ 1 := fun h => hx1 (inv_eq_one.mp h)
    intro h; exact this (by linarith)
  have hx1' : x - 1 ≠ 0 := sub_ne_zero.mpr hx1
  field_simp [hq0, hx0, h1x, h1xi, hx1']
  ring

/-- The product α·γ for axial distance 2 (the [2,1] case):
    α·γ = -1/([3]_q + 1). Key identity for the figure-eight trace. -/
theorem hoefsmit_product_rho2 (q : ℝ) (hq : q > 1) :
    let α := hoefsmitEntry q hq (-2)
    let γ := hoefsmitEntry q hq 2
    let n3 := (q ^ 3 - (1/q) ^ 3) / (q - 1/q)  -- [3]_q
    α * γ = -1 / (n3 + 1) := by
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq_pos : (0 : ℝ) < q := lt_trans zero_lt_one hq
  -- Reduce hoefsmitEntry at rho = ±2 to natural-number powers
  have hα : hoefsmitEntry q hq (-2) = (q - q⁻¹) / (1 - q ^ 4) := by
    simp only [hoefsmitEntry]
    have he : (-2 : ℤ) * (-2 : ℤ) = ((4 : ℕ) : ℤ) := by norm_num
    rw [he, zpow_natCast]
  have hγ : hoefsmitEntry q hq 2 = (q - q⁻¹) / (1 - (q ^ 4)⁻¹) := by
    simp only [hoefsmitEntry]
    have he : (-2 : ℤ) * (2 : ℤ) = -((4 : ℕ) : ℤ) := by norm_num
    rw [he, zpow_neg, zpow_natCast]
  -- Side conditions
  have hq4 : (1 : ℝ) < q ^ 4 := one_lt_pow₀ hq (by norm_num)
  have h1q4 : (1 : ℝ) - q ^ 4 ≠ 0 := by linarith
  have h1q4i : (1 : ℝ) - (q ^ 4)⁻¹ ≠ 0 := by
    have : (q ^ 4)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq4
    linarith
  have hh : q - 1/q ≠ 0 := by
    have : 1/q < q := (div_lt_iff₀ hq_pos).mpr (by nlinarith)
    linarith
  have hq2p1_ne : q ^ 2 + 1 ≠ 0 := by positivity
  have hq2p1sq_ne : (q ^ 2 + 1) ^ 2 ≠ 0 := pow_ne_zero _ hq2p1_ne
  -- Atomic denominators `q²-1` and `q⁴-1` that field_simp forms after clearing.
  have hq2_ne : q ^ 2 - 1 ≠ 0 := by nlinarith [hq, hq_pos]
  have hq2_ne'' : (-1 : ℝ) + q ^ 2 ≠ 0 := fun h => hq2_ne (by linarith)
  have hq4_ne'' : (-1 : ℝ) + q ^ 4 ≠ 0 := fun h => h1q4 (by linarith)
  -- Rewrite the denominator `n3 + 1` into closed form `(q²+1)²/q²`, then
  -- `-1 / ((q²+1)²/q²) = -q² / (q²+1)²`.
  have key : (q ^ 3 - (1/q) ^ 3) / (q - 1/q) + 1 = (q ^ 2 + 1) ^ 2 / q ^ 2 := by
    field_simp [hq2_ne, hq2_ne'']
    ring
  have hrhs : (-1 : ℝ) / ((q ^ 3 - (1/q) ^ 3) / (q - 1/q) + 1)
      = -q ^ 2 / (q ^ 2 + 1) ^ 2 := by
    rw [key, div_div_eq_mul_div, neg_one_mul]
  show hoefsmitEntry q hq (-2) * hoefsmitEntry q hq 2 =
       -1 / ((q ^ 3 - (1/q) ^ 3) / (q - 1/q) + 1)
  rw [hα, hγ, hrhs]
  -- Goal: ((q-q⁻¹)/(1-q⁴)) * ((q-q⁻¹)/(1-(q⁴)⁻¹)) = -q² / (q²+1)²
  -- First eliminate the `(q⁴)⁻¹` in the second denominator: rewrite
  -- `1 - (q⁴)⁻¹ = (q⁴ - 1)/q⁴`.
  have hq4_pos : (0 : ℝ) < q ^ 4 := by positivity
  have hq4_0 : q ^ 4 ≠ 0 := ne_of_gt hq4_pos
  rw [div_mul_div_comm,
      div_eq_div_iff (mul_ne_zero h1q4 h1q4i) hq2p1sq_ne]
  field_simp
  ring

/-- The arithmetic step behind the figure-eight trace
    `tr(ρ_{[2,1]}(T₁ T₂⁻¹ T₁⁻¹ T₂)) = 2 - [3]_q`: rewriting `2 - [3]_q` as
    `-1 - h²`. The trace value itself is not computed here. -/
theorem figure_eight_hoefsmit_trace (q : ℝ) (hq : 1 < q) :
    let h := q - q⁻¹
    let n3 := (q ^ 3 - q⁻¹ ^ 3) / h
    2 - n3 = -1 - h ^ 2 := by
  -- Both sides equal 1 - q² - q⁻²:
  --   2 - [3] = 2 - (q²+1+q⁻²) = 1 - q² - q⁻²
  --   -1 - h² = -1 - (q-q⁻¹)² = -1 - q² + 2 - q⁻² = 1 - q² - q⁻²
  -- Ref: [leitner2026] §5.9, verified by SymPy
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq_pos : (0 : ℝ) < q := lt_trans zero_lt_one hq
  have hh : q - q⁻¹ ≠ 0 := by
    have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hq2_ne : q ^ 2 - 1 ≠ 0 := by nlinarith [hq, hq_pos]
  have hq2_ne' : (-1 : ℝ) + q ^ 2 ≠ 0 := fun h => hq2_ne (by linarith)
  -- Unfold let-bindings; α and γ do not appear in the conclusion
  show 2 - (q ^ 3 - q⁻¹ ^ 3) / (q - q⁻¹) = -1 - (q - q⁻¹) ^ 2
  field_simp [hq0, hh, hq2_ne, hq2_ne']
  ring

end QOU.BraidKnot

/-! ## The Hoefsmit form of `H₃(q)`, checked against the Hecke and braid relations

For every partition of `3` the Hoefsmit generators are written out as endomorphisms of
`R × R` on the standard tableaux and the defining relations of `H₃(q)` are proved, over any commutative ring in
which `q` and `1 + q²` are units and `a₋₂ a₂ + 1` has a square root `b`
(`real_instance` shows such data exist over `ℝ`). Ring-first: `qi = q⁻¹` and
`u = (1 + q²)⁻¹` are carried with their defining equations, so no division appears.
The general-`λ` statement is cited (Hoefsmit 1974, Thm. 2.3.1; Ram 1997, Thms. 3.22–3.23).
-/

set_option autoImplicit false

namespace QOU.BraidKnot
namespace HoefsmitH3

variable {R : Type*} [CommRing R]

/-- In any `2 × 2` block of the rational seminormal form the off-diagonal entries
`q⁻¹ + a_ρ` and `q⁻¹ + a_{−ρ}` multiply to `a_ρ a_{−ρ} + 1`, given only
`a_ρ + a_{−ρ} = q − q⁻¹`; this is what lets a rescaling of `v_{sᵢ s}` make the block
symmetric with `b² = a_ρ a_{−ρ} + 1`. -/
theorem offdiag_product {q qi a a' : R} (hq : q * qi = 1) (htr : a + a' = q - qi) :
    (qi + a) * (qi + a') = a * a' + 1 := by
  linear_combination qi * htr + hq

/-- Hoefsmit diagonal entry at axial distance `ρ = −2`: `a₋₂ = −q⁻¹ (1 + q²)⁻¹`
(`qi = q⁻¹`, `u = (1 + q²)⁻¹`). -/
def aNeg2 (qi u : R) : R := -qi * u

/-- Hoefsmit diagonal entry at axial distance `ρ = +2`: `a₂ = q³ (1 + q²)⁻¹`. -/
def aPos2 (q u : R) : R := q ^ 3 * u

/-- `ρ_{(2,1)}(σ₁)` on the standard tableaux `s = [[1,2],[3]]`, `t = [[1,3],[2]]`, as an
endomorphism of `R × R` (first coordinate `v_s`, second `v_t`): `1, 2` share a row in `s`
(eigenvalue `q`) and a column in `t` (eigenvalue `−q⁻¹`), so `(x, y) ↦ (q x, −q⁻¹ y)`. -/
def sigma1 (q qi : R) : Module.End R (R × R) :=
  (q • LinearMap.fst R R R).prod ((-qi) • LinearMap.snd R R R)

/-- `ρ_{(2,1)}(σ₂)`: `t = s₂ s` is the swap of `2, 3`; the axial distance
`c(3) − c(2)` is `−2` in `s` and `+2` in `t`; `b` is the off-diagonal coefficient, so
`(x, y) ↦ (a₋₂ x + b y, b x + a₂ y)`. -/
def sigma2 (q qi u b : R) : Module.End R (R × R) :=
  (aNeg2 qi u • LinearMap.fst R R R + b • LinearMap.snd R R R).prod
    (b • LinearMap.fst R R R + aPos2 q u • LinearMap.snd R R R)

@[simp] theorem sigma1_apply (q qi : R) (v : R × R) :
    sigma1 q qi v = (q * v.1, -qi * v.2) := rfl

@[simp] theorem sigma2_apply (q qi u b : R) (v : R × R) :
    sigma2 q qi u b v = (aNeg2 qi u * v.1 + b * v.2, b * v.1 + aPos2 q u * v.2) := rfl

section
variable {q qi u b : R} (hq : q * qi = 1) (hu : u * (1 + q ^ 2) = 1)
include hq hu

/-- The two diagonal entries are Hoefsmit's `a_ρ = (q − q⁻¹)/(1 − q^{−2ρ})` at `ρ = ∓2`,
in division-free form `a_ρ · (1 − q^{−2ρ}) = q − q⁻¹`. -/
theorem entries_hoefsmit :
    aNeg2 qi u * (1 - q ^ 4) = q - qi ∧ aPos2 q u * (1 - qi ^ 4) = q - qi := by
  unfold aNeg2 aPos2
  constructor
  · linear_combination (-qi * (1 - q ^ 2)) * hu + q * hq
  · linear_combination (q - qi) * hu + q * u * hq
      - qi * u * (q ^ 2 * qi ^ 2 + q * qi + 1) * hq

/-- Trace of the `2 × 2` block: `a₋₂ + a₂ = q − q⁻¹`. -/
theorem trace_block : aNeg2 qi u + aPos2 q u = q - qi := by
  unfold aNeg2 aPos2; linear_combination (q - qi) * hu + q * u * hq

omit hu in
/-- Hecke relation for `σ₁`. -/
theorem hecke_sigma1 : sigma1 q qi * sigma1 q qi = (q - qi) • sigma1 q qi + 1 := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, sigma1_apply, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
  · linear_combination v.1 * hq
  · linear_combination v.2 * hq

variable (hb : b ^ 2 = aNeg2 qi u * aPos2 q u + 1)
include hb

/-- Hecke relation for `σ₂`. -/
theorem hecke_sigma2 :
    sigma2 q qi u b * sigma2 q qi u b = (q - qi) • sigma2 q qi u b + 1 := by
  have htr := trace_block hq hu
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, sigma2_apply, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
  · linear_combination v.1 * (hb + aNeg2 qi u * htr) + v.2 * (b * htr)
  · linear_combination v.1 * (b * htr) + v.2 * (hb + aPos2 q u * htr)

/-- **Braid relation** `σ₁σ₂σ₁ = σ₂σ₁σ₂` in the Hoefsmit form of `(2,1)`. -/
theorem braid :
    sigma1 q qi * sigma2 q qi u b * sigma1 q qi
      = sigma2 q qi u b * sigma1 q qi * sigma2 q qi u b := by
  have htr := trace_block hq hu
  have haq : aNeg2 qi u * (1 + q ^ 2) = -qi := by
    unfold aNeg2; linear_combination (-qi) * hu
  have hcq : aPos2 q u * qi = aNeg2 qi u * q + 1 := by
    unfold aNeg2 aPos2; linear_combination (q * qi) * hu + hq
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, sigma1_apply, sigma2_apply]
  · linear_combination v.1 * (qi * hb + aNeg2 qi u * hcq + haq)
      + v.2 * (b * hcq - b * hq)
  · linear_combination v.1 * (b * hcq - b * hq)
      + v.2 * (-q * hb + aPos2 q u * hcq + qi * hcq + htr + aNeg2 qi u * hq)

end

/-- The one-dimensional Hoefsmit representations of `H₃` (shapes `(3)` and `(1,1,1)`):
`σᵢ ↦ q` and `σᵢ ↦ −q⁻¹` satisfy the Hecke quadratic (the braid relation is automatic
for scalars). -/
theorem hecke_one_dim {q qi : R} (hq : q * qi = 1) :
    q * q = (q - qi) * q + 1 ∧ (-qi) * (-qi) = (q - qi) * (-qi) + 1 := by
  constructor <;> linear_combination hq

/-- The hypotheses are satisfiable for every real `q ≠ 0`: with `qi = q⁻¹`,
`u = (1 + q²)⁻¹`, the radicand `a₋₂ a₂ + 1 = (q⁴ + q² + 1)/(1 + q²)²` is positive, so the
off-diagonal entry `b` exists. -/
theorem real_instance (q : ℝ) (hq0 : q ≠ 0) :
    q * q⁻¹ = 1 ∧ (1 + q ^ 2)⁻¹ * (1 + q ^ 2) = 1 ∧
      ∃ b : ℝ, b ^ 2 = aNeg2 q⁻¹ (1 + q ^ 2)⁻¹ * aPos2 q (1 + q ^ 2)⁻¹ + 1 := by
  have h1 : (1 + q ^ 2) ≠ 0 := by positivity
  refine ⟨mul_inv_cancel₀ hq0, inv_mul_cancel₀ h1, ?_⟩
  have hval : aNeg2 q⁻¹ (1 + q ^ 2)⁻¹ * aPos2 q (1 + q ^ 2)⁻¹ + 1
      = (q ^ 4 + q ^ 2 + 1) / (1 + q ^ 2) ^ 2 := by
    unfold aNeg2 aPos2; field_simp; ring
  refine ⟨Real.sqrt ((q ^ 4 + q ^ 2 + 1) / (1 + q ^ 2) ^ 2), ?_⟩
  rw [hval, Real.sq_sqrt (by positivity)]

end HoefsmitH3
end QOU.BraidKnot

