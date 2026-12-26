import QOU.Transcendental.Zeta.HaberlandPairing.EqZeroOfOdd
import QOU.Transcendental.Zeta.HaberlandPairing.HaberlandEven
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Haberland's formula

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 haberland_formula
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **Haberland's formula.** For cusp forms `f, g` of level one and weight `k ≥ 1`,
`6 (-2i)^{k-1} (f, g) = ⟨r_f | (T - T⁻¹), conj r_g⟩`. -/
theorem haberland_formula {k : ℕ} (hk : k ≠ 0) (hf : IsLevelOneCuspForm k f)
    (hg : IsLevelOneCuspForm k g) :
    6 * (-2 * I) ^ (k - 1) * petersson k f g
      = haberlandForm (k - 2) (periodPolynomial k f) (conjPoly (periodPolynomial k g)) := by
  rcases Nat.even_or_odd k with he | ho
  · obtain ⟨w, rfl⟩ : ∃ w, k = w + 2 := ⟨k - 2, by rcases he with ⟨m, rfl⟩; omega⟩
    exact haberland_even ((Nat.even_add.mp he).mpr even_two) hf hg
  · have h0 : ∀ z : ℂ, 0 < z.im → f z = 0 := fun z hz => eq_zero_of_odd ho hf hz
    have h1 : petersson k f g = 0 := by
      rw [petersson, setIntegral_congr_fun (g := fun _ => (0 : ℂ)) ?_ ?_]
      · simp
      · exact ((measurableSet_lt measurable_const measurable_im).inter
          ((measurableSet_le (continuous_abs.measurable.comp measurable_re) measurable_const).inter
            (measurableSet_le measurable_const measurable_norm)))
      · intro z hz; simp [h0 z hz.1]
    have h2 : periodPolynomial k f = 0 := by
      refine Finset.sum_eq_zero fun n _ => ?_
      rw [periodCoeff, setIntegral_congr_fun (g := fun _ => (0 : ℂ)) measurableSet_Ioi
        fun t (ht : 0 < t) => by simp [h0 (I * t) (by simpa using ht)]]
      simp
    rw [h1, h2]
    simp [haberlandForm, slashT, slashTinv, pairing]

end QOU.Transcendental.Zeta.Haberland
