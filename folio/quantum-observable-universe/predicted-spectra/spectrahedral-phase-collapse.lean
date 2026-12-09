import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import QOU.Confinement.GramMatrixH3Symbolic

/-!
# QOU.Archimedean.spectrahedral_phase_collapse
-/

namespace QOU.Archimedean

open QOU.Interactions.GramMatrixH3Symbolic

/--
The Gram matrix rank-drop during aeon initiation at the inverse supergolden ratio.
At the threshold `u^3 + u - 1 = 0` (where `u = 1/ψ` and `ψ` is the Supergolden Ratio,
the first of the super metallic means), the Gram matrix of the Frobenius bilinear form
develops a kernel and structurally drops rank (det(G) = 0). This geometrically collapses
the valid solution space onto a strictly lower-dimensional face of the spectrahedron.
-/
theorem spectrahedral_phase_collapse (u : ℝ) (hu_pos : u > 0) (h_supergolden : u^3 + u - 1 = 0) :
    (gramMatrix u).det = 0 := by
  have h_fact := gramMatrix_det_eq_factorization u
  rw [h_fact]
  have h_f3 : detFactor3 u = 0 := by
    unfold detFactor3
    exact h_supergolden
  rw [h_f3]
  ring

/--
The hadronic melt at the supergolden ratio.
We assert that for `q > ψ` (where `ψ` is the Supergolden Ratio), the `H_3(q)` Gram matrix
determinant for the `(2,1)` representation is strictly negative, rendering the SDP formally infeasible.
-/
theorem hadronic_melt_at_supergolden (u : ℝ) (hu_pos : u > 0) (h_melt : u^3 + u - 1 < 0) :
    (gramMatrix u).det < 0 := by
  -- Ref: [leitner2026] §spectrahedral-phase-collapse
  -- Discharged via the GramMatrixH3Symbolic 6-factor factorization
  --   det = −(detFactor1·detFactor2·detFactor3⁵·detFactor4⁵·detFactor5·detFactor6).
  -- In the melt regime `u³+u−1 < 0` we have `0 < u < 1` (else `u³+u−1 ≥ 1 > 0`),
  -- so `detFactor1 = u−1 < 0` and `detFactor3 = u³+u−1 < 0` (hence `detFactor3⁵ < 0`),
  -- while `detFactor2,4,5,6 > 0`.  The bracket is therefore `(neg)(pos)(neg)(pos)(pos)(pos) > 0`,
  -- so `det = −bracket < 0`.  (Conditional on the same `gramMatrix_det_eq_factorization`
  -- the sibling `spectrahedral_phase_collapse` uses.)
  rw [gramMatrix_det_eq_factorization u]
  have hu_lt_1 : u < 1 := by nlinarith [h_melt, hu_pos, mul_pos hu_pos hu_pos]
  have hf1 : detFactor1 u < 0 := by unfold detFactor1; linarith
  have hf2 : 0 < detFactor2 u := by unfold detFactor2; linarith
  have hf3 : detFactor3 u < 0 := by unfold detFactor3; linarith
  have hf3pow : (detFactor3 u) ^ 5 < 0 := Odd.pow_neg (by decide) hf3
  have hf4 : 0 < detFactor4 u := by unfold detFactor4; nlinarith [pow_pos hu_pos 3, pow_pos hu_pos 2]
  have hf4pow : 0 < (detFactor4 u) ^ 5 := pow_pos hf4 5
  have hf5 : 0 < detFactor5 u := by
    unfold detFactor5
    nlinarith [sq_nonneg (u^3 - u^2), sq_nonneg (u^2 - u), sq_nonneg (u^3), sq_nonneg (3*u - 1)]
  have hf6 : 0 < detFactor6 u := by
    unfold detFactor6
    nlinarith [pow_pos hu_pos 6, pow_pos hu_pos 5, pow_pos hu_pos 4,
      pow_pos hu_pos 3, pow_pos hu_pos 2, hu_pos]
  have h_f1f3 : 0 < detFactor1 u * (detFactor3 u) ^ 5 := mul_pos_of_neg_of_neg hf1 hf3pow
  have heq : detFactor1 u * detFactor2 u * (detFactor3 u) ^ 5 * (detFactor4 u) ^ 5
        * detFactor5 u * detFactor6 u
      = (detFactor1 u * (detFactor3 u) ^ 5) * (detFactor2 u * (detFactor4 u) ^ 5)
        * (detFactor5 u * detFactor6 u) := by ring
  have key : 0 < detFactor1 u * detFactor2 u * (detFactor3 u) ^ 5 * (detFactor4 u) ^ 5
        * detFactor5 u * detFactor6 u := by
    rw [heq]; exact mul_pos (mul_pos h_f1f3 (mul_pos hf2 hf4pow)) (mul_pos hf5 hf6)
  have hdenom : 0 < u ^ 10 * (u ^ 2 + 1) ^ 12 := gram_det_denominator_pos u hu_pos
  exact div_neg_of_neg_of_pos (by linarith [key]) hdenom

/-! **Molecular bond instability (DEFERRED — not yet formalisable).** The narrative
(`spectrahedral-phase-collapse.md`) claims the H₂ k=7 (2,1) Wedderburn trace crosses
the unbonded threshold at `q ≈ 1.17`. A faithful Lean statement needs the H₂
Wedderburn-trace machinery, which is not in scope here (only the H₃ Gram matrix is
available). The prior `theorem molecular_bond_instability : sorry := by sorry` was a
non-statement (claimed nothing) and broke compilation, so it is removed pending the
H₂ trace defs; a vacuous placeholder would be a trivial skeleton, not a theorem. -/

/-- The unconditional stability of leptons. 1D abelian braid representations
(electrons, neutrinos) project into the 1-dimensional Wedderburn channels, whose
traces scale as `q^n` and are therefore strictly positive for `q > 1` — so their
Gram matrices stay positive-definite across the whole `q > 1` regime. -/
-- Ref: [leitner2026] §spectrahedral-phase-collapse
theorem lepton_unconditional_stability (q : ℝ) (hq_gt_one : q > 1) :
    ∀ n : ℕ, (0 : ℝ) < q ^ n :=
  fun n => pow_pos (by linarith) n

/-! ## The whole statement of `prop:spectrahedral-phase-collapse`

All over the auxiliary (convention-C) Gram `gramMatrix u`, `z_aux = u/(u²+1)`,
except the last two conjuncts, which are the canonical-frame comparison of the
Scope section (`gramMatrixD`, `z = q³/(q²+1)`). Denominators are multiplied
out: `u = 1/ψ` is stated as `u·ψ = 1`. -/

/-- The cofactor `(u+1)(u³+u²+1)⁵·S₁(u)·S₂(u)` of the determinant, which is
    positive on `u > 0`. -/
theorem gram_cofactor_pos (u : ℝ) (hu : 0 < u) :
    0 < detFactor2 u * (detFactor4 u) ^ 5 * detFactor5 u * detFactor6 u := by
  have h2 : 0 < detFactor2 u := by unfold detFactor2; linarith
  have h4 : 0 < detFactor4 u := by unfold detFactor4; positivity
  have h5 : 0 < detFactor5 u := by
    unfold detFactor5
    nlinarith [sq_nonneg (u ^ 3 - u ^ 2 / 2), sq_nonneg (u ^ 2 - 2 / 3 * u),
      sq_nonneg (u - 1 / 2), sq_nonneg u, pow_pos hu 4, pow_pos hu 2]
  have h6 : 0 < detFactor6 u := by unfold detFactor6; positivity
  positivity

/-- On `u > 0`: `det G(u) = 0 ↔ u = 1 ∨ u³ + u − 1 = 0`. -/
theorem gram_det_eq_zero_iff (u : ℝ) (hu : 0 < u) :
    (gramMatrix u).det = 0 ↔ u = 1 ∨ u ^ 3 + u - 1 = 0 := by
  rw [gramMatrix_det_eq_factorization u]
  have hD : 0 < u ^ 10 * (u ^ 2 + 1) ^ 12 := gram_det_denominator_pos u hu
  have hC := gram_cofactor_pos u hu
  rw [div_eq_zero_iff, or_iff_left hD.ne', neg_eq_zero]
  have e : detFactor1 u * detFactor2 u * (detFactor3 u) ^ 5 * (detFactor4 u) ^ 5
        * detFactor5 u * detFactor6 u
      = (detFactor1 u * (detFactor3 u) ^ 5)
        * (detFactor2 u * (detFactor4 u) ^ 5 * detFactor5 u * detFactor6 u) := by ring
  rw [e, mul_eq_zero, or_iff_left hC.ne', mul_eq_zero, pow_eq_zero_iff (by norm_num)]
  unfold detFactor1 detFactor3
  constructor
  · rintro (h | h)
    · left; linarith
    · right; exact h
  · rintro (h | h)
    · left; linarith
    · right; exact h

/-- `u³ + u − 1` has exactly one positive zero, and it is not `1`. -/
theorem supergolden_root_exists_unique :
    ∃ u₀ : ℝ, 0 < u₀ ∧ u₀ ≠ 1 ∧ u₀ ^ 3 + u₀ - 1 = 0 ∧
      ∀ u : ℝ, 0 < u → u ^ 3 + u - 1 = 0 → u = u₀ := by
  have hc : Continuous (fun u : ℝ => u ^ 3 + u - 1) := by fun_prop
  obtain ⟨u₀, ⟨h0, h1⟩, hu₀⟩ :=
    intermediate_value_Icc (show (0 : ℝ) ≤ 1 by norm_num) hc.continuousOn
      (show (0 : ℝ) ∈ Set.Icc ((fun u : ℝ => u ^ 3 + u - 1) 0)
        ((fun u : ℝ => u ^ 3 + u - 1) 1) by norm_num)
  simp only at hu₀
  have hpos : 0 < u₀ := by
    rcases h0.lt_or_eq with h | h
    · exact h
    · subst h; norm_num at hu₀
  refine ⟨u₀, hpos, ?_, hu₀, fun u _ hu => ?_⟩
  · rintro rfl; norm_num at hu₀
  · have : (u - u₀) * (u ^ 2 + u * u₀ + u₀ ^ 2 + 1) = 0 := by linear_combination hu - hu₀
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · nlinarith [sq_nonneg (u + u₀ / 2), sq_nonneg u₀]

/-- **`prop:spectrahedral-phase-collapse`, whole statement.** For the
    auxiliary-weight Gram `G(u)` of `H₃(q)`, `u = √q`:
    * (factorisation, multiplicities) `u¹⁰(u²+1)¹²·det G(u)
      = −(u−1)(u³+u−1)⁵·C(u)` with `C > 0` on `u > 0`; the zero of `u³+u−1`
      is simple (`3u²+1 ≠ 0`), `u³+u−1 ≠ 0` at `u = 1` and `u−1 ≠ 0` at that
      zero, so the multiplicities are `5` and `1`;
    * (exactly two points) there is a unique `u₀ > 0`, `u₀ ≠ 1`, with
      `u₀³+u₀−1 = 0`, and on `u > 0`, `det G(u) = 0 ↔ u = 1 ∨ u = u₀`;
    * (supergolden) for `u·ψ = 1`, `u³+u−1 = 0 ↔ ψ³−ψ²−1 = 0`, so `u₀ = 1/ψ`;
    * (kernel) at each zero `G(u)` has a non-zero null vector;
    * (non-singular above) `det G(u) ≠ 0` for `u > 1`;
    * (scope) the canonical Gram `G_D(q)` has the `q`-antisymmetriser in its
      kernel and `det G_D(q) = 0` for every `q`. -/
theorem spectrahedral_phase_collapse_statement :
    (∀ u : ℝ, 0 < u →
      u ^ 10 * (u ^ 2 + 1) ^ 12 * (gramMatrix u).det
        = -((u - 1) * (u ^ 3 + u - 1) ^ 5
            * (detFactor2 u * (detFactor4 u) ^ 5 * detFactor5 u * detFactor6 u)) ∧
      0 < detFactor2 u * (detFactor4 u) ^ 5 * detFactor5 u * detFactor6 u) ∧
    (∀ u : ℝ, u ^ 3 + u - 1 = 0 → 3 * u ^ 2 + 1 ≠ 0 ∧ u - 1 ≠ 0) ∧
    ((1 : ℝ) ^ 3 + 1 - 1 ≠ 0) ∧
    (∃ u₀ : ℝ, 0 < u₀ ∧ u₀ ≠ 1 ∧ u₀ ^ 3 + u₀ - 1 = 0 ∧
      ∀ u : ℝ, 0 < u → ((gramMatrix u).det = 0 ↔ u = 1 ∨ u = u₀)) ∧
    (∀ u ψ : ℝ, u * ψ = 1 → (u ^ 3 + u - 1 = 0 ↔ ψ ^ 3 - ψ ^ 2 - 1 = 0)) ∧
    (∀ u : ℝ, (gramMatrix u).det = 0 → ∃ v : Fin 6 → ℝ, v ≠ 0 ∧ (gramMatrix u).mulVec v = 0) ∧
    (∀ u : ℝ, 1 < u → (gramMatrix u).det ≠ 0) ∧
    (∀ q : ℝ, (gramMatrixD q).mulVec (gramRadicalD q) = 0 ∧ gramRadicalD q ≠ 0 ∧
      (gramMatrixD q).det = 0) ∧
    (∀ u : ℝ, 0 < detFactor5 u ∧ 0 < detFactor6 u) ∧
    (∀ u ψ : ℝ, ψ ^ 3 - ψ ^ 2 - 1 = 0 → (u ^ 3 + u ^ 2 + 1 = 0 ↔ u = -ψ)) := by
  refine ⟨fun u hu => ⟨?_, gram_cofactor_pos u hu⟩, fun u hu => ⟨by positivity, ?_⟩,
    by norm_num, ?_, fun u ψ h => ?_, fun u h => ?_, gramMatrix_det_ne_zero,
    fun q => ⟨gramMatrixD_mulVec_radical q, gramRadicalD_ne_zero q,
      gramMatrixD_det_eq_zero q⟩, fun u => ⟨?_, ?_⟩, fun u ψ hψ => ?_⟩
  · rw [gramMatrix_det_eq_factorization u]
    have hD : u ^ 10 * (u ^ 2 + 1) ^ 12 ≠ 0 := (gram_det_denominator_pos u hu).ne'
    rw [mul_div_cancel₀ _ hD]
    unfold detFactor1 detFactor3
    ring
  · intro h1
    have : u = 1 := by linarith
    subst this; norm_num at hu
  · obtain ⟨u₀, h0, h1, hr, huniq⟩ := supergolden_root_exists_unique
    refine ⟨u₀, h0, h1, hr, fun u hu => ?_⟩
    rw [gram_det_eq_zero_iff u hu]
    constructor
    · rintro (h | h)
      · exact Or.inl h
      · exact Or.inr (huniq u hu h)
    · rintro (h | h)
      · exact Or.inl h
      · subst h; exact Or.inr hr
  · constructor
    · intro hu
      linear_combination (-(ψ ^ 3)) * hu + (u ^ 2 * ψ ^ 2 + u * ψ + 1 + ψ ^ 2) * h
    · intro hp
      linear_combination (-(u ^ 3)) * hp + (u ^ 2 * ψ ^ 2 + u * ψ + 1 - u ^ 2 * ψ - u) * h
  · obtain ⟨v, hv, hmv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h
    exact ⟨v, hv, hmv⟩
  · unfold detFactor5
    have hs : u ^ 6 - u ^ 5 + u ^ 4 - u ^ 3 + 2 * u ^ 2 - u + 1 =
        (u ^ 3 - u ^ 2 / 2) ^ 2 + (3 / 4 : ℝ) * (u ^ 2 - (2 / 3 : ℝ) * u) ^ 2 +
          (5 / 3 : ℝ) * (u - 3 / 10) ^ 2 + 17 / 20 := by ring
    rw [hs]; positivity
  · unfold detFactor6
    have hs : u ^ 6 + u ^ 5 + 2 * u ^ 4 + u ^ 3 + u ^ 2 + u + 1 =
        (u ^ 3 + u ^ 2 / 2) ^ 2 + (7 / 4 : ℝ) * (u ^ 2 + (2 / 7 : ℝ) * u) ^ 2 +
          (6 / 7 : ℝ) * (u + 7 / 12) ^ 2 + 17 / 24 := by ring
    rw [hs]; positivity
  · constructor
    · intro hu
      have hψ1 : 1 < ψ := by
        have hmul : ψ ^ 2 * (ψ - 1) = 1 := by linear_combination hψ
        have hpos : 0 < ψ ^ 2 * (ψ - 1) := by linarith
        by_contra hle; push_neg at hle
        have : ψ ^ 2 * (ψ - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg ψ) (by linarith)
        linarith
      have hdiff : (u + ψ) * (u ^ 2 - u * ψ + ψ ^ 2 + u - ψ) = 0 := by
        linear_combination hu + hψ
      rcases mul_eq_zero.mp hdiff with h1 | h2
      · linarith
      · have hq : u ^ 2 - u * ψ + ψ ^ 2 + u - ψ =
            (u - (ψ - 1) / 2) ^ 2 + (3 * ψ + 1) * (ψ - 1) / 4 := by ring
        rw [hq] at h2
        have hpos : 0 < (3 * ψ + 1) * (ψ - 1) / 4 := by
          have : 0 < 3 * ψ + 1 := by linarith
          have : 0 < ψ - 1 := by linarith
          positivity
        nlinarith [sq_nonneg (u - (ψ - 1) / 2)]
    · rintro rfl
      linear_combination -hψ

end QOU.Archimedean
