import QOU.Transcendental.Electrical.ElectricalNilpotent
import Mathlib.Analysis.Normed.Algebra.Exponential

/-!
# The electrical relations for the analytic exponential (Lam–Pylyavskyy, Theorem 4.1)

Let `A` be a normed algebra over `ℝ` or `ℂ`, for example real matrices, or the bounded operators
of a representation of the electrical Lie algebra on a normed space. Generators with the
electrical relations (`t ≠ 0`) are nilpotent (`pow_eq_zero_of_serrePair`), so they have divided
powers and their exponential series is the finite sum `DivPow.exp`. The three relations of
Theorem 4.1 for the exponential series are then those of
`MathlibExt.Electrical.ElectricalExpBraid`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 4.1 and Remark 4.1. [lam-pylyavskyy2015]
-/

namespace QOU.Transcendental.Electrical

open MathlibExt.Electrical.ExpBraid

/-- **Lam–Pylyavskyy, Theorem 4.1** (`t = 1`) and **Remark 4.1** (`t ≠ 0`) for the exponential
series in a normed algebra. The generators are not assumed to be nilpotent.
Ref: [lam-pylyavskyy2015] Theorem 4.1. Cited result: arxiv-1103.3475v3#theorem:4.1 -/
theorem theorem_4_1_analytic {𝕜 A : Type*} [RCLike 𝕜] [NormedRing A] [NormedAlgebra 𝕜 A]
    {t : 𝕜} (ht : t ≠ 0) {m : ℕ} (hm : 2 ≤ m) {ε : Fin m → A} (h : SerreFamily t ε) :
    (∀ i (a b : 𝕜), NormedSpace.exp 𝕜 (a • ε i) * NormedSpace.exp 𝕜 (b • ε i)
        = NormedSpace.exp 𝕜 ((a + b) • ε i)) ∧
    (∀ i j : Fin m, ((i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) → ∀ a b : 𝕜,
      NormedSpace.exp 𝕜 (a • ε i) * NormedSpace.exp 𝕜 (b • ε j)
        = NormedSpace.exp 𝕜 (b • ε j) * NormedSpace.exp 𝕜 (a • ε i)) ∧
    (∀ i j : Fin m, ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) → ∀ a b c : 𝕜,
      a + c + t * a * b * c ≠ 0 →
      NormedSpace.exp 𝕜 (a • ε i) * NormedSpace.exp 𝕜 (b • ε j) * NormedSpace.exp 𝕜 (c • ε i)
        = NormedSpace.exp 𝕜 ((b * c / (a + c + t * a * b * c)) • ε j)
          * NormedSpace.exp 𝕜 ((a + c + t * a * b * c) • ε i)
          * NormedSpace.exp 𝕜 ((a * b / (a + c + t * a * b * c)) • ε j)) := by
  have hnil : ∀ {e f : A}, SerrePair t e f → IsNilpotent e := fun {e f} hp => by
    obtain ⟨n, hn⟩ := exists_nat_gt (‖e * f - f * e‖ / ‖t‖)
    exact ⟨n, pow_eq_zero_of_serrePair hp ((div_lt_iff₀ (norm_pos_iff.mpr ht)).mp hn)⟩
  have hn : ∀ i, IsNilpotent (ε i) := by
    intro i
    by_cases hi : (i : ℕ) + 1 < m
    · exact hnil (h.near i ⟨i + 1, hi⟩ rfl)
    · exact hnil (h.near ⟨i - 1, by omega⟩ i (by simp; omega)).symm
  have hc : ∀ {n : ℕ}, n ≠ 0 → (n : 𝕜) ≠ 0 := fun hn => Nat.cast_ne_zero.mpr hn
  haveI : IsAddTorsionFree A := ⟨fun n hn x y hxy => by
    have h1 : (n : 𝕜) • x = (n : 𝕜) • y := by simpa only [Nat.cast_smul_eq_nsmul] using hxy
    simpa only [smul_smul, inv_mul_cancel₀ (hc hn), one_smul] using
      congrArg ((n : 𝕜)⁻¹ • ·) h1⟩
  letI : DivisibleBy A ℕ :=
    { div := fun x n => (n : 𝕜)⁻¹ • x
      div_zero := fun x => by simp
      div_cancel := fun {n} x hn => by
        rw [← Nat.cast_smul_eq_nsmul 𝕜, smul_smul, mul_inv_cancel₀ (hc hn), one_smul] }
  let E : ∀ i, DivPow (ε i) := fun i => DivPow.ofDivisible (hn i).choose_spec
  have hx : ∀ i (a : 𝕜), NormedSpace.exp 𝕜 (a • ε i) = (E i).exp a := by
    intro i a
    have hs : ∀ n : ℕ, ((n.factorial : 𝕜)⁻¹) • (a • ε i) ^ n = a ^ n • (E i).pow n := by
      intro n
      rw [smul_pow, ← (E i).factorial_nsmul n, ← Nat.cast_smul_eq_nsmul 𝕜, smul_comm, smul_smul
        (n.factorial : 𝕜)⁻¹, inv_mul_cancel₀ (hc n.factorial_ne_zero), one_smul]
    rw [NormedSpace.exp_eq_tsum]
    change ∑' n : ℕ, ((n.factorial : 𝕜)⁻¹) • (a • ε i) ^ n = _
    rw [tsum_congr hs, tsum_eq_sum (s := Finset.range (E i).top), DivPow.exp]
    intro n hn'
    rw [(E i).eq_zero n (not_lt.mp (Finset.mem_range.not.mp hn')), smul_zero]
  simp only [hx]
  refine ⟨fun i a b => (E i).exp_mul_exp a b, fun i j hij a b => h.commute_exp E hij a b,
    fun i j hij a b c hS => ?_⟩
  rw [div_eq_mul_inv, div_eq_mul_inv]
  exact h.braid E hij a b c (mul_inv_cancel₀ hS)

end QOU.Transcendental.Electrical
