import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogZero

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_charPolylog`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Sum over all `a`.** For a primitive `ψ`, `Σ_a Li_n(ψ(a)) = K^{1-n} ζ(n)`, written as
`K / K^n · ζ(n)`: summing `ψ(a m)` over `a` gives `K` when `K ∣ m` and `0` otherwise, and the
surviving terms `m = K j` contribute `K / (K j)^n`. -/
theorem sum_charPolylog (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, charPolylog ψ n a = (K : ℂ) / (K : ℂ) ^ n * zetaNat n := by
  have hsum : ∀ a : ZMod K, Summable fun m : ℕ => ψ (a * m) / (m : ℂ) ^ n :=
    fun a => summable_char_div_pow _ (fun m => (AddChar.norm_apply ψ _).le) hn
  simp only [charPolylog]
  rw [← Summable.tsum_finsetSum fun a _ => hsum a]
  simp_rw [← Finset.sum_div]
  have hK : (K : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Fact.out : K.Prime).ne_zero
  set f : ℕ → ℂ := fun m => (∑ a : ZMod K, ψ (a * m)) / (m : ℂ) ^ n with hf
  have hfm : ∀ m : ℕ, f m = if (m : ZMod K) = 0 then (K : ℂ) / (m : ℂ) ^ n else 0 := by
    intro m
    simp only [hf, AddChar.sum_mulShift (m : ZMod K) hψ, ZMod.card]
    split_ifs <;> simp
  have hinj : Function.Injective fun j : ℕ => K * j :=
    fun _ _ h => Nat.eq_of_mul_eq_mul_left (Fact.out : K.Prime).pos h
  have hsupp : Function.support f ⊆ Set.range fun j : ℕ => K * j := by
    intro m hm
    rw [Function.mem_support, hfm] at hm
    split_ifs at hm with h
    · obtain ⟨j, rfl⟩ := (ZMod.natCast_eq_zero_iff m K).mp h
      exact ⟨j, rfl⟩
    · exact absurd rfl hm
  rw [← hinj.tsum_eq hsupp, zetaNat, ← tsum_mul_left]
  congr 1
  funext j
  rw [hfm]
  simp only [Nat.cast_mul, ZMod.natCast_self, zero_mul, if_true, mul_pow]
  field_simp

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
