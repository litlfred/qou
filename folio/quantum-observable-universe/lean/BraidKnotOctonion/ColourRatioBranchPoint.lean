import BraidKnotOctonion.ColourRatioBranchAlgebra
import BraidKnotOctonion.ColourRatioBranchIrreducible
import Mathlib.Analysis.Complex.Norm
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

/-!
# The colour ratio at a branch point of the colour tube cubic

`colour_ratio_branch_every_item` states every claim of the page: the discriminant, its irreducibility and its six roots, the
double root, the two sheets over `z + t²`, the first-order Möbius form of their ratio, the degree of the field of `ϖ = ρ / C`,
and that the Möbius matrix with trace `1 + ϖ` and determinant `2 ϖ` is loxodromic at every branch point. The last item is exact:
`y = ϖ²` satisfies `32 y⁶ - 135 y⁴ + 100 y² + 100 = 0`. This has no real root, and no root whose inverse is also a root.
-/

namespace QOU.BraidKnot.ColourRatioBranch

open PowerSeries

theorem eval_sextic (z : AlgebraicClosure ℚ) : Polynomial.aeval z sextic = D z := by
  simp only [sextic, D, map_add, map_mul, map_pow, Polynomial.aeval_X, map_ofNat]

theorem mem_roots (z : AlgebraicClosure ℚ) : z ∈ sextic.rootSet (AlgebraicClosure ℚ) ↔ D z = 0 := by
  rw [Polynomial.mem_rootSet, eval_sextic]; exact and_iff_right sextic_irreducible.ne_zero

section
variable {K : Type*} [CommRing K] [CharZero K]

/-- Two roots of the cubic collide exactly over the zeros of the sextic. -/
theorem collide (hK : IsField K) (z : K) : D z = 0 ↔ ∃ r, T r z = 0 ∧ Tc r z = 0 := by
  constructor
  · intro h
    obtain ⟨t, ht⟩ := hK.mul_inv_cancel (a := (20 : K)) (by norm_num)
    obtain ⟨r, hr⟩ : ∃ r, 20 * r = 16 * z ^ 5 + 56 * z ^ 4 + 51 * z ^ 3 + 56 * z ^ 2 + 21 * z :=
      ⟨t * (16 * z ^ 5 + 56 * z ^ 4 + 51 * z ^ 3 + 56 * z ^ 2 + 21 * z), by rw [← mul_assoc, ht, one_mul]⟩
    have cancel : ∀ x : K, 20 * x = 0 → x = 0 := fun x hx => by
      linear_combination t * hx - x * ht
    unfold D at h
    refine ⟨r, cancel _ (cancel _ (cancel _ ?_)), cancel _ (cancel _ ?_)⟩
    · unfold T
      rw [show 20 * (20 * (20 * (r ^ 3 + (4 * z + 1) * r ^ 2 + (6 * z ^ 2 + 3 * z + 1) * r + (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1)))) =
        (20 * r) ^ 3 + 20 * (4 * z + 1) * (20 * r) ^ 2 + 400 * (6 * z ^ 2 + 3 * z + 1) * (20 * r) +
          8000 * (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) by ring, hr]
      linear_combination (256*z^9 + 2304*z^8 + 7840*z^7 + 13200*z^6 + 14185*z^5 + 13634*z^4 + 8936*z^3 + 2770*z^2 + 775*z + 500) * h
    · unfold Tc
      rw [show 20 * (20 * (3 * r ^ 2 + 2 * (4 * z + 1) * r + (6 * z ^ 2 + 3 * z + 1))) =
        3 * (20 * r) ^ 2 + 40 * (4 * z + 1) * (20 * r) + 400 * (6 * z ^ 2 + 3 * z + 1) by ring, hr]
      linear_combination (48*z^4 + 264*z^3 + 393*z^2 + 90*z + 25) * h
  · rintro ⟨r, h0, h1⟩; exact D_zero h0 h1
end

/-- `[ℚ(z, ϖ) : ℚ] ≤ 12`. -/
theorem degree_le {z w : AlgebraicClosure ℚ} (hz : D z = 0)
    (h : 20 * w ^ 2 = -48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 84 * z ^ 2 - 79 * z + 4) :
    Module.finrank ℚ (IntermediateField.adjoin ℚ {z}) = 6 ∧
    Module.finrank ℚ (IntermediateField.adjoin ℚ {z, w}) ≤ 12 := by
  have hi : IsIntegral ℚ z := Algebra.IsIntegral.isIntegral z
  have h6 : Module.finrank ℚ (IntermediateField.adjoin ℚ {z}) = 6 := by
    rw [IntermediateField.adjoin.finrank hi, ← minpoly.eq_of_irreducible sextic_irreducible (by rw [eval_sextic, hz]),
      Polynomial.natDegree_mul_C (by simp [sextic_irreducible.ne_zero]), sextic_natDegree]
  refine ⟨h6, ?_⟩
  set F := IntermediateField.adjoin ℚ {z}
  let g : F := IntermediateField.AdjoinSimple.gen ℚ z
  have hg : algebraMap F (AlgebraicClosure ℚ) g = z := IntermediateField.AdjoinSimple.algebraMap_gen ℚ z
  let c : F := (-48 * g ^ 5 - 104 * g ^ 4 - 89 * g ^ 3 - 84 * g ^ 2 - 79 * g + 4) / 20
  have hc : algebraMap F (AlgebraicClosure ℚ) c = w ^ 2 := by
    simp only [c, map_div₀, map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, hg]
    rw [← h]; exact mul_div_cancel_left₀ _ (by norm_num)
  have hw : IsIntegral F w := Algebra.IsIntegral.isIntegral w
  have h2 : Module.finrank F (IntermediateField.adjoin F {w}) ≤ 2 := by
    rw [IntermediateField.adjoin.finrank hw]
    refine (Polynomial.natDegree_le_of_dvd (minpoly.dvd F w (p := Polynomial.X ^ 2 - Polynomial.C c) ?_)
      (Polynomial.X_pow_sub_C_ne_zero two_pos c)).trans (Polynomial.natDegree_X_pow_sub_C).le
    rw [map_sub, map_pow, Polynomial.aeval_X, Polynomial.aeval_C, hc, sub_self]
  have hm := Module.finrank_mul_finrank ℚ F (IntermediateField.adjoin F {w})
  have he : (IntermediateField.adjoin F {w}).restrictScalars ℚ = IntermediateField.adjoin ℚ {z, w} := by
    rw [IntermediateField.adjoin_adjoin_left, Set.singleton_union]
  rw [← he]
  calc _ = Module.finrank ℚ F * Module.finrank F (IntermediateField.adjoin F {w}) := hm.symm
    _ ≤ 6 * 2 := by rw [h6]; exact Nat.mul_le_mul_left 6 h2

/-- At a branch point the trace invariant of the Möbius matrix is not real. -/
theorem loxodromic {w : ℂ} (h : 32 * (w ^ 2) ^ 6 - 135 * (w ^ 2) ^ 4 + 100 * (w ^ 2) ^ 2 + 100 = 0) :
    (w ^ 2).im ≠ 0 ∧ w.im ≠ 0 ∧ ‖w‖ ≠ 1 := by
  have hr : ∀ x : ℝ, w ^ 2 ≠ x := fun x hx => by
    rw [hx] at h
    have h' : 32 * x ^ 6 - 135 * x ^ 4 + 100 * x ^ 2 + 100 = 0 := by exact_mod_cast h
    nlinarith [mul_nonneg (sq_nonneg x) (sq_nonneg (x ^ 2 - 23 / 10)), sq_nonneg (x ^ 2 - 173 / 61), sq_nonneg x]
  have h1 : (w ^ 2).im ≠ 0 := fun hi => hr (w ^ 2).re (Complex.ext (by simp) (by simpa using hi))
  refine ⟨h1, fun hi => h1 (by rw [sq, Complex.mul_im, hi]; ring), fun hn => ?_⟩
  have hv : w ^ 2 * (starRingEnd ℂ) (w ^ 2) = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_pow, hn]; norm_num
  have h' := congrArg (starRingEnd ℂ) h
  simp only [map_add, map_sub, map_mul, map_pow, map_ofNat, map_zero] at h'
  rw [map_pow] at hv
  exact absurd (no_reciprocal hv h h') (by norm_num)

theorem real_iff {w : ℂ} (hw : w ≠ 0) : ((w + 2 + w⁻¹) / 2).im = 0 ↔ w.im = 0 ∨ ‖w‖ = 1 := by
  have hn : Complex.normSq w ≠ 0 := by simpa using hw
  have e : ((w + 2 + w⁻¹) / 2).im = w.im * (Complex.normSq w - 1) / (2 * Complex.normSq w) := by
    rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, Complex.div_ofReal_im, Complex.add_im, Complex.add_im, Complex.inv_im, Complex.ofReal_im]
    rw [div_eq_div_iff two_ne_zero (mul_ne_zero two_ne_zero hn)]
    linear_combination 2 * div_mul_cancel₀ (-w.im) hn
  rw [e, div_eq_zero_iff, or_iff_left (by positivity), mul_eq_zero, sub_eq_zero, Complex.normSq_eq_norm_sq,
    pow_eq_one_iff_of_nonneg (norm_nonneg w) two_ne_zero]

/-- The exact equation of `ϖ²` over a domain of characteristic zero. -/
theorem sext {K : Type*} [CommRing K] [IsDomain K] [CharZero K] {r z C₀ w : K} (h0 : T r z = 0) (h1 : Tc r z = 0)
    (hC : C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z) (hw : w * C₀ = r) :
    32 * (w ^ 2) ^ 6 - 135 * (w ^ 2) ^ 4 + 100 * (w ^ 2) ^ 2 + 100 = 0 :=
  (mul_eq_zero.1 (omega_sextic (D_zero h0 h1) (omega_sq h0 h1 hC hw))).resolve_left (by norm_num)

/-- **The colour ratio at a branch point of the colour tube cubic.** -/
theorem colour_ratio_branch_every_item :
    -- the discriminant of the cubic, over every commutative ring
    (∀ (R : Type*) [CommRing R] (z : R), (4 * z + 1) ^ 2 * (6 * z ^ 2 + 3 * z + 1) ^ 2 - 4 * (6 * z ^ 2 + 3 * z + 1) ^ 3 -
      4 * (4 * z + 1) ^ 3 * (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) - 27 * (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) ^ 2 +
      18 * (4 * z + 1) * (6 * z ^ 2 + 3 * z + 1) * (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) = -D z) ∧
    -- the sextic is irreducible over `ℚ`, so it has six conjugate roots
    Irreducible sextic ∧ (∀ z, z ∈ sextic.rootSet (AlgebraicClosure ℚ) ↔ D z = 0) ∧
    (sextic.rootSet (AlgebraicClosure ℚ)).ncard = 6 ∧
    (∀ (K : Type*) [CommRing K] [CharZero K], IsField K →
      -- two roots collide exactly there
      (∀ z : K, D z = 0 ↔ ∃ r, T r z = 0 ∧ Tc r z = 0) ∧
      ∀ r z : K, T r z = 0 → Tc r z = 0 →
        -- the double root is rational in `z` and is not zero; the third root; the half second derivative
        4 * z ^ 2 + 2 * z + 4 ≠ 0 ∧ (4 * z ^ 2 + 2 * z + 4) * r = -(12 * z ^ 3 + 9 * z ^ 2 + 11 * z + 8) ∧ r ≠ 0 ∧
        (∀ Y, T Y z = (Y - r) ^ 2 * (Y - (-(4 * z + 1) - 2 * r))) ∧
        3 * r + 4 * z + 1 = r - (-(4 * z + 1) - 2 * r) ∧ 3 * r + 4 * z + 1 ≠ 0 ∧ Tz r z ≠ 0 ∧
        ∀ C₀ : K, C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z → C₀ ≠ 0 ∧
          -- the two sheets over `z + t²`, and the ratio to first order
          (∃ x y b : K⟦X⟧, (∀ Y, T Y (C z + X ^ 2) = (Y - x) * (Y - y) * (Y - b)) ∧
            constantCoeff x = r ∧ coeff 1 x = C₀ ∧ constantCoeff y = r ∧ coeff 1 y = -C₀ ∧
            constantCoeff b = -(4 * z + 1) - 2 * r ∧ y = rescale (-1) x ∧
            ∀ w : K, w * C₀ = r → X ^ 2 ∣ x * (C w - X) - y * (X + C w)) ∧
          ∀ w : K, w * C₀ = r →
            (∀ t, (r + C₀ * t) * (-t + w) = (t + w) * (r - C₀ * t)) ∧ r + C₀ * -w = 0 ∧ r - C₀ * w = 0 ∧
            -- `ϖ²` is a polynomial in `z`, and its exact equation
            20 * w ^ 2 = -48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 84 * z ^ 2 - 79 * z + 4 ∧
            32 * (w ^ 2) ^ 6 - 135 * (w ^ 2) ^ 4 + 100 * (w ^ 2) ^ 2 + 100 = 0) ∧
    -- the field of definition
    (∀ r z C₀ w : AlgebraicClosure ℚ, T r z = 0 → Tc r z = 0 → C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z → w * C₀ = r →
      Module.finrank ℚ (IntermediateField.adjoin ℚ {z}) = 6 ∧ Module.finrank ℚ (IntermediateField.adjoin ℚ {z, w}) ≤ 12) ∧
    -- trace `1 + ϖ` and determinant `2 ϖ`: when parabolic, and when the normalised squared trace is real
    (∀ w s : ℂ, s ^ 2 = 2 → ((1 + w) ^ 2 - 4 * (2 * w) = w ^ 2 - 6 * w + 1 ∧
      ((1 + w) ^ 2 - 4 * (2 * w) = 0 ↔ w = 3 + 2 * s ∨ w = 3 - 2 * s))) ∧
    (∀ w : ℂ, w ≠ 0 → (1 + w) ^ 2 / (2 * w) = (w + 2 + w⁻¹) / 2 ∧
      (((1 + w) ^ 2 / (2 * w)).im = 0 ↔ w.im = 0 ∨ ‖w‖ = 1)) ∧
    -- at every branch point the matrix is loxodromic
    (∀ r z C₀ w : ℂ, T r z = 0 → Tc r z = 0 → C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z → w * C₀ = r →
      (w ^ 2).im ≠ 0 ∧ w.im ≠ 0 ∧ ‖w‖ ≠ 1 ∧ ((1 + w) ^ 2 / (2 * w)).im ≠ 0 ∧ (1 + w) ^ 2 - 4 * (2 * w) ≠ 0) := by
  have real : ∀ w : ℂ, w ≠ 0 → (1 + w) ^ 2 / (2 * w) = (w + 2 + w⁻¹) / 2 := fun w hw => by
    rw [div_eq_div_iff (mul_ne_zero two_ne_zero hw) two_ne_zero]
    linear_combination (-2) * mul_inv_cancel₀ hw
  refine ⟨fun R _ z => by unfold D; ring, sextic_irreducible, mem_roots, sextic_six_roots, fun K _ _ hK => ⟨collide hK, ?_⟩,
    fun r z C₀ w h0 h1 hC hw => degree_le (D_zero h0 h1) (omega_sq h0 h1 hC hw), fun w s hs => ⟨by ring, ?_⟩,
    fun w hw => ⟨real w hw, by rw [real w hw]; exact real_iff hw⟩, fun r z C₀ w h0 h1 hC hw => ?_⟩
  · intro r z h0 h1
    haveI := hK.isDomain
    have ne : ∀ {a b : K} {n : ℕ} [n.AtLeastTwo], a * b = OfNat.ofNat n → a ≠ 0 ∧ b ≠ 0 := fun {a b n _} h =>
      mul_ne_zero_iff.1 (h ▸ OfNat.ofNat_ne_zero n)
    have hm := (ne (morse h0 h1)).2
    have hz := (ne (smooth h0 h1)).2
    have hr : r ≠ 0 := fun h => by have := nonzero h0 h1 h; norm_num at this
    have ha : 3 * r + 4 * z + 1 ≠ 0 := fun h => hm (by linear_combination 2 * h)
    have unit : ∀ {a : K}, a ≠ 0 → IsUnit a := fun {a} h => let ⟨b, hb⟩ := hK.mul_inv_cancel h; isUnit_iff_exists_inv.2 ⟨b, hb⟩
    have hD := D_zero h0 h1
    refine ⟨fun h => ?_, linear h0 h1, hr, fun Y => ?_, by ring, ha, hz, fun C₀ hC => ⟨?_, ?_, fun w hw => ⟨?_, ?_, ?_, ?_, ?_⟩⟩⟩
    · unfold D at hD
      have : (200 : K) = 0 := by
        linear_combination (-48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 124 * z ^ 2 - 129 * z - 6) * h + (12 * z + 14) * hD
      norm_num at this
    · unfold T at h0 ⊢; unfold Tc at h1
      linear_combination h0 + (Y - r) * h1
    · rintro rfl
      exact hz (by linear_combination hC)
    · exact sheets h0 h1 (unit hm) (unit (mul_ne_zero two_ne_zero hz)) C₀ hC
    · intro t; linear_combination 2 * t * hw
    · linear_combination -hw
    · linear_combination -hw
    · exact omega_sq h0 h1 hC hw
    · exact sext h0 h1 hC hw
  · rw [show (1 + w) ^ 2 - 4 * (2 * w) = (w - (3 + 2 * s)) * (w - (3 - 2 * s)) by linear_combination 4 * hs, mul_eq_zero,
      sub_eq_zero, sub_eq_zero]
  · obtain ⟨i2, i1, n1⟩ := loxodromic (sext h0 h1 hC hw)
    have w0 : w ≠ 0 := fun h => i1 (by rw [h]; rfl)
    refine ⟨i2, i1, n1, fun h => ?_, fun h => ?_⟩
    · rw [real w w0, real_iff w0] at h; exact h.elim i1 n1
    · have h6 : w ^ 2 - 6 * w + 1 = 0 := by linear_combination h
      have e1 := congrArg Complex.im h6
      have e2 := congrArg Complex.re h6
      simp only [sq, Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.one_im,
        Complex.one_re, Complex.zero_im, Complex.zero_re, Complex.im_ofNat, Complex.re_ofNat, zero_mul, add_zero, sub_zero] at e1 e2
      have e3 : w.re = 3 := mul_left_cancel₀ i1 (by linear_combination e1 / 2)
      rw [e3] at e2
      nlinarith [mul_self_nonneg w.im]

end QOU.BraidKnot.ColourRatioBranch
