import MathlibExt.ExpGridTerm
import Mathlib.NumberTheory.NumberField.House
import Mathlib.RingTheory.Algebraic.Integral

/-!
# Denominators and sizes of the terms

Archimedean step: T1 exists_term_bound
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open NumberField ExpGridTerm

/-- **Denominators and sizes of the terms**, with constants that depend on `α`, `β`, `γ` only. -/
theorem exists_term_bound {K : Type*} [Field K] [NumberField K] (α β γ : K) : ∃ D : ℤ, D ≠ 0 ∧ ∃ E : ℝ, 1 ≤ E ∧
    ∀ {q : ℕ} (i : Fin q × Fin q) (k l N : ℕ), q * l ≤ N → IsIntegral ℤ ((D : K) ^ (k + 2 * N) * term α β γ k l i) ∧
      house ((D : K) ^ (k + 2 * N) * term α β γ k l i) ≤ E ^ (k + 2 * N) * (q : ℝ) ^ k := by
  haveI : Algebra.IsAlgebraic ℤ K := (IsFractionRing.comap_isAlgebraic_iff (A := ℤ) (K := ℚ) (C := K)).2 inferInstance
  obtain ⟨D₁, d1, i1⟩ := (Algebra.IsAlgebraic.isAlgebraic (R := ℤ) α).exists_integral_multiple
  obtain ⟨D₂, d2, i2⟩ := (Algebra.IsAlgebraic.isAlgebraic (R := ℤ) β).exists_integral_multiple
  obtain ⟨D₃, d3, i3⟩ := (Algebra.IsAlgebraic.isAlgebraic (R := ℤ) γ).exists_integral_multiple
  rw [zsmul_eq_mul] at i1 i2 i3
  let D : ℤ := D₁ * D₂ * D₃
  have hint : ∀ d : ℤ, IsIntegral ℤ (d : K) := fun d => by simpa using (isIntegral_algebraMap (R := ℤ) (A := K) (x := d))
  have j1 : IsIntegral ℤ ((D : K) * α) := by
    rw [show (D : K) * α = ((D₂ * D₃ : ℤ) : K) * ((D₁ : K) * α) by simp only [D]; push_cast; ring]; exact (hint _).mul i1
  have j2 : IsIntegral ℤ ((D : K) * β) := by
    rw [show (D : K) * β = ((D₁ * D₃ : ℤ) : K) * ((D₂ : K) * β) by simp only [D]; push_cast; ring]; exact (hint _).mul i2
  have j3 : IsIntegral ℤ ((D : K) * γ) := by
    rw [show (D : K) * γ = ((D₁ * D₂ : ℤ) : K) * ((D₃ : K) * γ) by simp only [D]; push_cast; ring]; exact (hint _).mul i3
  have hnat : ∀ a : ℕ, house (a : K) = a := fun a => by simpa using house_intCast (K := K) a
  have hpow : ∀ (x : K) (k : ℕ), house (x ^ k) ≤ house x ^ k := fun x k => by
    induction k with
    | zero => simpa using (hnat 1).le
    | succ k ih => rw [pow_succ, pow_succ]; exact (house_mul_le _ _).trans (mul_le_mul_of_nonneg_right ih (house_nonneg _))
  have hadd : ∀ x y : K, house (x + y) ≤ house x + house y := fun x y => by
    simp only [house, map_add]; exact norm_add_le _ _
  let H : ℝ := 1 + house α + house β + house γ
  have a0 := house_nonneg α
  have b0 := house_nonneg β
  have c0 := house_nonneg γ
  have hH : 1 ≤ H := by simp only [H]; linarith
  have hD : D ≠ 0 := mul_ne_zero (mul_ne_zero d1 d2) d3
  have hD1 : (1 : ℝ) ≤ |(D : ℝ)| := by exact_mod_cast Int.one_le_abs hD
  refine ⟨D, hD, |(D : ℝ)| * H, one_le_mul_of_one_le_of_one_le hD1 hH, fun {q} i k l N hN => ⟨?_, ?_⟩⟩
  · rw [mul_term (D : K) α β γ k l N hN i]
    have hn : ∀ a : ℕ, IsIntegral ℤ (a : K) := fun a => by simpa using hint a
    exact (((((hn _).mul (hint D)).add ((hn _).mul j2)).pow k).mul (j1.pow _)).mul (j3.pow _) |>.mul ((hint D).pow _)
  · have h1 : (i.1 : ℕ) * l ≤ N := (Nat.mul_le_mul_right l i.1.2.le).trans hN
    have h2 : (i.2 : ℕ) * l ≤ N := (Nat.mul_le_mul_right l i.2.2.le).trans hN
    have hDp : house ((D : K) ^ (k + 2 * N)) ≤ |(D : ℝ)| ^ (k + 2 * N) := (hpow _ _).trans (by rw [house_intCast]; push_cast; exact le_rfl)
    have hs : house (((i.1 : ℕ) : K) + ((i.2 : ℕ) : K) * β) ≤ q * H := by
      have e1 : ((i.1 : ℕ) : ℝ) ≤ q := by exact_mod_cast i.1.2.le
      have e2 : ((i.2 : ℕ) : ℝ) ≤ q := by exact_mod_cast i.2.2.le
      have q0 : (0 : ℝ) ≤ q := Nat.cast_nonneg q
      refine (hadd _ _).trans ((add_le_add (hnat _).le ((house_mul_le _ _).trans (mul_le_mul_of_nonneg_right (hnat _).le b0))).trans ?_)
      simp only [H]
      nlinarith [mul_le_mul_of_nonneg_right e2 b0, mul_nonneg q0 a0, mul_nonneg q0 c0]
    have ha : house (α ^ ((i.1 : ℕ) * l)) ≤ H ^ N := (hpow _ _).trans ((pow_le_pow_left₀ a0 (by simp only [H]; linarith) _).trans (pow_le_pow_right₀ hH h1))
    have hc : house (γ ^ ((i.2 : ℕ) * l)) ≤ H ^ N := (hpow _ _).trans ((pow_le_pow_left₀ c0 (by simp only [H]; linarith) _).trans (pow_le_pow_right₀ hH h2))
    have hk := (hpow (((i.1 : ℕ) : K) + ((i.2 : ℕ) : K) * β) k).trans (pow_le_pow_left₀ (house_nonneg _) hs k)
    have H0 : 0 ≤ H := by linarith
    calc _ ≤ |(D : ℝ)| ^ (k + 2 * N) * ((q * H) ^ k * H ^ N * H ^ N) := by
          refine (house_mul_le _ _).trans (mul_le_mul hDp ?_ (house_nonneg _) (by positivity))
          refine (house_mul_le _ _).trans (mul_le_mul ((house_mul_le _ _).trans (mul_le_mul hk ha (house_nonneg _) (by positivity))) hc (house_nonneg _)
            (by positivity))
      _ = _ := by ring

end MathlibExt.GelfondSchneider
