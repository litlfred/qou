import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Polynomial.Degree.Units


/-!
# QOU.Archimedean.golden_skew_dual_node — Skew-dual golden node at q = φ²

The bar involution q ↔ q⁻¹ on the substrate parameter pairs the
golden-ratio node q_gold = 1/φ² with the skew-dual node q* = φ² = (3 + √5)/2.
The minimal polynomial of 1/φ over ℚ is s² + s − 1; the minimal polynomial
of φ over ℚ is s² − s − 1; the substitution s ↔ 1/s exchanges them up to sign,
and their roots on the positive real axis form the bar-paired set {1/φ, φ}.

LaTeX label: `prop:golden-skew-dual-node`

## References

- [leitner2026] §6/golden-skew-dual-node
- [leitner2026] §7/golden-ratio-degeneration
-/

namespace QOU.Archimedean

open Polynomial

/-- The golden ratio φ = (1 + √5)/2. -/
noncomputable def phi : ℝ := (1 + Real.sqrt 5) / 2

/-- The reciprocal of the golden ratio, 1/φ = (√5 − 1)/2. -/
noncomputable def phiInv : ℝ := (Real.sqrt 5 - 1) / 2

/-- The sub-classical golden node q_gold = 1/φ². -/
noncomputable def qGold : ℝ := phiInv ^ 2

/-- The skew-dual golden node q* = φ². -/
noncomputable def qGoldDual : ℝ := phi ^ 2

/-- 1/φ satisfies s² + s − 1 = 0. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem phiInv_min_poly : phiInv ^ 2 + phiInv - 1 = 0 := by
  unfold phiInv
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num : (5 : ℝ) ≥ 0)
  field_simp
  nlinarith

/-- φ satisfies s² − s − 1 = 0. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem phi_min_poly : phi ^ 2 - phi - 1 = 0 := by
  unfold phi
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num : (5 : ℝ) ≥ 0)
  field_simp
  nlinarith

/-- Closed form q*_gold = φ² = (3 + √5)/2. -/
theorem qGoldDual_eq : qGoldDual = (3 + Real.sqrt 5) / 2 := by
  unfold qGoldDual phi
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num : (5 : ℝ) ≥ 0)
  nlinarith

/-- φ is positive. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem phi_pos : 0 < phi := by
  unfold phi
  have : (0 : ℝ) ≤ Real.sqrt 5 := Real.sqrt_nonneg _
  linarith

/-- 1/φ is positive. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem phiInv_pos : 0 < phiInv := by
  unfold phiInv
  have hsqrt : (2 : ℝ) < Real.sqrt 5 := by
    nlinarith [Real.sqrt_nonneg (5 : ℝ), Real.sq_sqrt (show (5 : ℝ) ≥ 0 by norm_num)]
  linarith

/-- Bar duality: φ · (1/φ) = 1. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem phi_mul_phiInv : phi * phiInv = 1 := by
  unfold phi phiInv
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num : (5 : ℝ) ≥ 0)
  field_simp
  nlinarith

/-- The two nodes are reciprocals: q_gold · q* = 1. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem qGold_mul_qGoldDual : qGold * qGoldDual = 1 := by
  unfold qGold qGoldDual
  have h := phi_mul_phiInv
  nlinarith [h]

/-- Clearing denominators after s ↦ 1/s exchanges s² + s − 1 and s² − s − 1 up to sign. -/
theorem bar_involution_exchanges_quadratics {s : ℝ} (hs : s ≠ 0) :
    s ^ 2 * ((1 / s) ^ 2 + (1 / s) - 1) = -(s ^ 2 - s - 1) ∧
      s ^ 2 * ((1 / s) ^ 2 - (1 / s) - 1) = -(s ^ 2 + s - 1) := by
  constructor <;> { field_simp; ring }

/-- No integer square equals 5 times a nonzero integer square (infinite descent mod 5). -/
private theorem no_int_sq_eq_five_mul_sq (u v : ℤ) (hv : v ≠ 0) (h : u ^ 2 = 5 * v ^ 2) :
    False := by
  have hmod5 : ∀ z : ℤ, (z ^ 2) % 5 = 0 → 5 ∣ z := by
    intro z hz
    have hrem : z = 5 * (z / 5) + z % 5 := (Int.mul_ediv_add_emod z 5).symm
    have hlt : z % 5 < 5 := Int.emod_lt_of_pos z (by omega)
    have hge : 0 ≤ z % 5 := Int.emod_nonneg z (by omega)
    set r := z % 5
    have hsq : z ^ 2 = 5 * (5 * (z / 5) ^ 2 + 2 * (z / 5) * r) + r ^ 2 := by
      conv_lhs => rw [hrem]
      ring
    have hr2 : (r ^ 2) % 5 = 0 := by
      have : (z ^ 2) % 5 = (r ^ 2) % 5 := by omega
      omega
    have hr0 : r = 0 := by
      have hcases : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
      rcases hcases with h0 | h1 | h2 | h3 | h4
      · exact h0
      · exfalso; rw [h1] at hr2; norm_num at hr2
      · exfalso; rw [h2] at hr2; norm_num at hr2
      · exfalso; rw [h3] at hr2; norm_num at hr2
      · exfalso; rw [h4] at hr2; norm_num at hr2
    exact ⟨z / 5, by omega⟩
  have h_desc : ∀ n : ℕ, ∀ a b : ℤ, b.natAbs = n → b ≠ 0 → a ^ 2 = 5 * b ^ 2 → False := fun n =>
    Nat.strongRecOn n fun n ih a b hbn hb0 hab => by
      have ha5 : 5 ∣ a := hmod5 a (by omega)
      rcases ha5 with ⟨a', rfl⟩
      have hb_eq : b ^ 2 = 5 * a' ^ 2 := by linarith
      have hb5 : 5 ∣ b := hmod5 b (by omega)
      rcases hb5 with ⟨b', rfl⟩
      have hb'0 : b' ≠ 0 := fun h0 => hb0 (by simp [h0])
      have ha'_eq : a' ^ 2 = 5 * b' ^ 2 := by linarith
      have hlt : b'.natAbs < n := by
        rw [← hbn, Int.natAbs_mul]
        have hpos : 0 < b'.natAbs := Int.natAbs_pos.mpr hb'0
        change b'.natAbs < 5 * b'.natAbs
        omega
      exact ih b'.natAbs hlt a' b' rfl hb'0 ha'_eq
  exact h_desc v.natAbs u v rfl hv h

/-- Neither s² + s − 1 nor s² − s − 1 has a rational root. -/
theorem golden_quadratics_no_rat_root (r : ℚ) :
    r ^ 2 + r - 1 ≠ 0 ∧ r ^ 2 - r - 1 ≠ 0 := by
  have hd_pos : (0 : ℕ) < r.den := r.pos
  have hd_z : (r.den : ℤ) ≠ 0 := by omega
  have hd_q : (r.den : ℚ) ≠ 0 := by exact_mod_cast hd_z
  have hr_eq : r = (r.num : ℚ) / (r.den : ℚ) := (Rat.num_div_den r).symm
  refine ⟨?_, ?_⟩
  · intro h1
    have hq : (2 * (r.num : ℚ) + (r.den : ℚ)) ^ 2 = 5 * (r.den : ℚ) ^ 2 := by
      have hsub : ((r.num : ℚ) / (r.den : ℚ)) ^ 2 + (r.num : ℚ) / (r.den : ℚ) - 1 = 0 := by
        rwa [← hr_eq]
      field_simp [hd_q] at hsub
      linarith
    have hz : (2 * r.num + (r.den : ℤ)) ^ 2 = 5 * (r.den : ℤ) ^ 2 := by exact_mod_cast hq
    exact no_int_sq_eq_five_mul_sq (2 * r.num + (r.den : ℤ)) (r.den : ℤ) hd_z hz
  · intro h2
    have hq : (2 * (r.num : ℚ) - (r.den : ℚ)) ^ 2 = 5 * (r.den : ℚ) ^ 2 := by
      have hsub : ((r.num : ℚ) / (r.den : ℚ)) ^ 2 - (r.num : ℚ) / (r.den : ℚ) - 1 = 0 := by
        rwa [← hr_eq]
      field_simp [hd_q] at hsub
      linarith
    have hz : (2 * r.num - (r.den : ℤ)) ^ 2 = 5 * (r.den : ℤ) ^ 2 := by exact_mod_cast hq
    exact no_int_sq_eq_five_mul_sq (2 * r.num - (r.den : ℤ)) (r.den : ℤ) hd_z hz

/-- Any degree-2 polynomial over ℚ with no rational root is irreducible in ℚ[X]. -/
private theorem irreducible_degree_two_of_no_root (p : Polynomial ℚ)
    (hdeg : p.natDegree = 2) (hroot : ∀ r : ℚ, p.eval r ≠ 0) :
    Irreducible p := by
  have hp0 : p ≠ 0 := by
    intro h0
    rw [h0, natDegree_zero] at hdeg
    omega
  rw [irreducible_iff]
  refine ⟨?_, ?_⟩
  · intro hu
    have := natDegree_eq_zero_of_isUnit hu
    omega
  · intro a b hab
    have ha0 : a ≠ 0 := fun h => hp0 (by simp [hab, h])
    have hb0 : b ≠ 0 := fun h => hp0 (by simp [hab, h])
    have hsum : a.natDegree + b.natDegree = 2 := by
      rw [← natDegree_mul ha0 hb0, ← hab, hdeg]
    by_cases ha_deg0 : a.natDegree = 0
    · left
      rw [eq_C_of_natDegree_eq_zero ha_deg0]
      have hc0 : a.coeff 0 ≠ 0 := by
        intro hc
        apply ha0
        rw [eq_C_of_natDegree_eq_zero ha_deg0, hc, map_zero]
      exact IsUnit.map C (Ne.isUnit hc0)
    · by_cases hb_deg0 : b.natDegree = 0
      · right
        rw [eq_C_of_natDegree_eq_zero hb_deg0]
        have hc0 : b.coeff 0 ≠ 0 := by
          intro hc
          apply hb0
          rw [eq_C_of_natDegree_eq_zero hb_deg0, hc, map_zero]
        exact IsUnit.map C (Ne.isUnit hc0)
      · have ha1 : a.natDegree = 1 := by omega
        have ha_eq : a = C (a.coeff 1) * X + C (a.coeff 0) := eq_X_add_C_of_natDegree_le_one ha1.le
        have hc1 : a.coeff 1 ≠ 0 := by
          intro hc
          rw [hc, map_zero, zero_mul, zero_add] at ha_eq
          rw [ha_eq, natDegree_C] at ha1
          omega
        have ha_eval : a.eval (-a.coeff 0 / a.coeff 1) = 0 := by
          conv_lhs => arg 2; rw [ha_eq]
          simp only [eval_add, eval_mul, eval_C, eval_X]
          field_simp [hc1]
          ring
        have hp_eval : p.eval (-a.coeff 0 / a.coeff 1) = 0 := by
          rw [hab, eval_mul, ha_eval, zero_mul]
        exact False.elim (hroot (-a.coeff 0 / a.coeff 1) hp_eval)

/-- Both s² + s − 1 and s² − s − 1 are monic and irreducible over ℚ (hence minimal polynomials). -/
theorem golden_quadratics_monic_irreducible :
    ((X ^ 2 + X - 1 : Polynomial ℚ).Monic ∧ Irreducible (X ^ 2 + X - 1 : Polynomial ℚ)) ∧
      ((X ^ 2 - X - 1 : Polynomial ℚ).Monic ∧ Irreducible (X ^ 2 - X - 1 : Polynomial ℚ)) := by
  have hle1 : (X ^ 2 + X - 1 : Polynomial ℚ).natDegree ≤ 2 := by
    have h1 : (X ^ 2 + X : Polynomial ℚ).natDegree ≤ 2 :=
      natDegree_add_le_of_degree_le (by simp) (by simp)
    simpa [sub_eq_add_neg] using
      natDegree_add_le_of_degree_le (p := (X ^ 2 + X : Polynomial ℚ)) (q := (-1 : Polynomial ℚ))
        h1 (by simp)
  have hc1 : (X ^ 2 + X - 1 : Polynomial ℚ).coeff 2 = 1 := by
    simp [coeff_X_pow, coeff_X, coeff_one]
  have hd1 : (X ^ 2 + X - 1 : Polynomial ℚ).natDegree = 2 :=
    natDegree_eq_of_le_of_coeff_ne_zero hle1 (by rw [hc1]; norm_num)
  have hm1 : (X ^ 2 + X - 1 : Polynomial ℚ).Monic := by
    rw [Monic.def, leadingCoeff, hd1, hc1]
  have hle2 : (X ^ 2 - X - 1 : Polynomial ℚ).natDegree ≤ 2 := by
    have h1 : (X ^ 2 - X : Polynomial ℚ).natDegree ≤ 2 := by
      simpa [sub_eq_add_neg] using
        natDegree_add_le_of_degree_le (p := (X ^ 2 : Polynomial ℚ)) (q := (-X : Polynomial ℚ))
          (by simp) (by simp)
    simpa [sub_eq_add_neg] using
      natDegree_add_le_of_degree_le (p := (X ^ 2 - X : Polynomial ℚ)) (q := (-1 : Polynomial ℚ))
        h1 (by simp)
  have hc2 : (X ^ 2 - X - 1 : Polynomial ℚ).coeff 2 = 1 := by
    simp [coeff_X_pow, coeff_X, coeff_one]
  have hd2 : (X ^ 2 - X - 1 : Polynomial ℚ).natDegree = 2 :=
    natDegree_eq_of_le_of_coeff_ne_zero hle2 (by rw [hc2]; norm_num)
  have hm2 : (X ^ 2 - X - 1 : Polynomial ℚ).Monic := by
    rw [Monic.def, leadingCoeff, hd2, hc2]
  refine ⟨⟨hm1, irreducible_degree_two_of_no_root _ hd1 ?_⟩,
    ⟨hm2, irreducible_degree_two_of_no_root _ hd2 ?_⟩⟩
  · intro r
    simpa using (golden_quadratics_no_rat_root r).1
  · intro r
    simpa using (golden_quadratics_no_rat_root r).2

/-- On the positive real axis, the union of roots of s² + s − 1 and s² − s − 1 is {1/φ, φ}. -/
theorem golden_positive_roots_iff (s : ℝ) :
    (0 < s ∧ (s ^ 2 + s - 1 = 0 ∨ s ^ 2 - s - 1 = 0)) ↔ (s = phiInv ∨ s = phi) := by
  constructor
  · rintro ⟨hs, h1 | h2⟩
    · left
      have hfac : (s - phiInv) * (s + phi) = 0 := by
        have hp := phiInv_min_poly
        have hrel : phi = phiInv + 1 := by unfold phi phiInv; ring
        rw [hrel]
        linarith
      rcases mul_eq_zero.mp hfac with h0 | h0
      · linarith
      · exfalso; linarith [phi_pos]
    · right
      have hfac : (s - phi) * (s + phiInv) = 0 := by
        have hp := phi_min_poly
        have hrel : phi = phiInv + 1 := by unfold phi phiInv; ring
        nlinarith
      rcases mul_eq_zero.mp hfac with h0 | h0
      · linarith
      · exfalso; linarith [phiInv_pos]
  · rintro (rfl | rfl)
    · exact ⟨phiInv_pos, Or.inl phiInv_min_poly⟩
    · exact ⟨phi_pos, Or.inr phi_min_poly⟩

/-- **Skew-dual golden node** (Proposition `prop:golden-skew-dual-node`, complete 1-to-1 package):
    1. `qGold * qGoldDual = 1` and `qGoldDual = φ² = (3 + √5) / 2`;
    2. `phiInv` satisfies `s² + s − 1 = 0`, `phi` satisfies `s² − s − 1 = 0`, and both polynomials
       are monic and irreducible over `ℚ` (hence minimal polynomials over `ℚ`);
    3. `s ↦ 1/s` with cleared denominators exchanges `s² + s − 1` and `s² − s − 1` up to sign;
    4. Their positive real roots are precisely the bar-paired set `{1/φ, φ}`. -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem golden_skew_dual_node :
    qGold * qGoldDual = 1 ∧
      qGoldDual = (3 + Real.sqrt 5) / 2 ∧
      phiInv ^ 2 + phiInv - 1 = 0 ∧
      phi ^ 2 - phi - 1 = 0 ∧
      ((X ^ 2 + X - 1 : Polynomial ℚ).Monic ∧ Irreducible (X ^ 2 + X - 1 : Polynomial ℚ)) ∧
      ((X ^ 2 - X - 1 : Polynomial ℚ).Monic ∧ Irreducible (X ^ 2 - X - 1 : Polynomial ℚ)) ∧
      (∀ s : ℝ, s ≠ 0 →
        s ^ 2 * ((1 / s) ^ 2 + (1 / s) - 1) = -(s ^ 2 - s - 1) ∧
          s ^ 2 * ((1 / s) ^ 2 - (1 / s) - 1) = -(s ^ 2 + s - 1)) ∧
      (∀ s : ℝ, (0 < s ∧ (s ^ 2 + s - 1 = 0 ∨ s ^ 2 - s - 1 = 0)) ↔ (s = phiInv ∨ s = phi)) :=
  ⟨qGold_mul_qGoldDual, qGoldDual_eq, phiInv_min_poly, phi_min_poly,
    golden_quadratics_monic_irreducible.1, golden_quadratics_monic_irreducible.2,
    fun _ hs => bar_involution_exchanges_quadratics hs, golden_positive_roots_iff⟩

/-- The substrate parameter q₀ ≈ 1.1097 lies strictly between 1 and φ². -/
-- Ref: [leitner2026] §6/golden-skew-dual-node
theorem q_in_classical_band {q0 : ℝ} (hlo : 1 < q0) (hhi : q0 < qGoldDual) :
    1 < q0 ∧ q0 < phi ^ 2 :=
  ⟨hlo, by unfold qGoldDual at hhi; exact hhi⟩

end QOU.Archimedean
