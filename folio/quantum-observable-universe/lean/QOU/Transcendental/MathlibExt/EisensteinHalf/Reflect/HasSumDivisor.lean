import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent
import Mathlib.NumberTheory.ArithmeticFunction.Defs
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.ArithmeticFunction.Zeta
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import QOU.Transcendental.MathlibExt.MedianSum.QSeries.QserLocatedCut

/-!
# The jump of the double series: `hasSum_divisor`

A step of `Reflect`.

Archimedean step: T2 hasSum_divisor
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- Pairs `(m, j)` against divisor pairs of `(m + 1)(j + 1)`. -/
def pairEquiv : (Σ n : ℕ, Nat.divisorsAntidiagonal n) ≃ ℕ × ℕ where
  toFun x := (x.2.1.1 - 1, x.2.1.2 - 1)
  invFun q := ⟨(q.1 + 1) * (q.2 + 1), ⟨(q.1 + 1, q.2 + 1), by simp⟩⟩
  left_inv := by
    rintro ⟨n, ⟨k, l⟩, h⟩
    rw [Nat.mem_divisorsAntidiagonal] at h
    obtain ⟨rfl, h2⟩ := h
    obtain ⟨k', rfl⟩ := Nat.exists_eq_succ_of_ne_zero fun h : k = 0 => h2 (by simp [h])
    obtain ⟨l', rfl⟩ := Nat.exists_eq_succ_of_ne_zero fun h : l = 0 => h2 (by simp [h])
    rfl
  right_inv q := by simp

/-- Sums over divisors. -/
theorem hasSum_divisor {f : ℕ → ℂ}
    (h : Summable fun n : ℕ => (ArithmeticFunction.sigma 0 n : ℝ) * ‖f n‖) :
    HasSum (fun q : ℕ × ℕ => f ((q.1 + 1) * (q.2 + 1)))
      (∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * f n) := by
  have hcard : ∀ n : ℕ, Fintype.card (Nat.divisorsAntidiagonal n) =
      ArithmeticFunction.sigma 0 n := fun n => by
    rw [Fintype.card_coe, ArithmeticFunction.sigma_zero_apply, ← Nat.map_div_right_divisors,
      Finset.card_map]
  rw [← pairEquiv.hasSum_iff]
  have e : (fun q : ℕ × ℕ => f ((q.1 + 1) * (q.2 + 1))) ∘ pairEquiv = fun x => f x.1 := by
    funext x
    have := congrArg Sigma.fst (pairEquiv.left_inv x)
    exact congrArg f this
  rw [e]
  have hs : Summable fun x : (Σ n : ℕ, Nat.divisorsAntidiagonal n) => f x.1 := by
    refine .of_norm ((summable_sigma_of_nonneg fun _ => norm_nonneg _).2
      ⟨fun n => (hasSum_fintype _).summable, h.congr fun n => ?_⟩)
    rw [tsum_fintype]
    show _ = ∑ _ : Nat.divisorsAntidiagonal n, ‖f n‖
    rw [Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul]
  have h1 := hs.hasSum
  have h2 : ∀ n : ℕ, ∑' c : Nat.divisorsAntidiagonal n, f (Sigma.mk (β := fun n : ℕ =>
      Nat.divisorsAntidiagonal n) n c).1 = (ArithmeticFunction.sigma 0 n : ℂ) * f n := fun n => by
    rw [tsum_fintype]
    show ∑ _ : Nat.divisorsAntidiagonal n, f n = _
    rw [Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul]
  rwa [hs.tsum_sigma' fun n => (hasSum_fintype _).summable, tsum_congr h2] at h1

end MathlibExt.EisensteinHalf
