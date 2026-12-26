import HeckeTemperleyLieb.RTL.JonesWenzl

/-!
# The Jones–Wenzl idempotent fixes what the cups kill

In any algebra with elements `e 1, e 2, …`, Wenzl's recursion
`p_{k+2} = p_{k+1} − (Δ_k/Δ_{k+1}) p_{k+1} e_{k+1} p_{k+1}` gives `p_n x = x` for every `x` with
`e_i x = 0` for `1 ≤ i < n`, and `x p_n = x` for every `x` with `x e_i = 0`. No relation among the
`e_i` and no genericity of the Chebyshev numbers is used: by induction `p_{k+1} x = x`, and then the
correction term is `p_{k+1} e_{k+1} (p_{k+1} x) = p_{k+1} (e_{k+1} x) = 0`.

So an idempotent `f` with `e_i f = 0 = f e_i` satisfies `p_n f = f = f p_n`: `f ≤ p_n`. With
enough independent vectors in the range of `f` this gives `f = p_n`
(`HeckeTemperleyLieb.Sl3JimboTower.eq_of_le_of_linearIndependent`).
-/

namespace RTL

namespace JW

variable {𝕜 A : Type*} [CommRing 𝕜] [Ring A] [Algebra 𝕜 A] {δ : 𝕜} {e : ℕ → A}

/-- `p_n x = x` when `e_i x = 0` for `1 ≤ i < n`. -/
theorem p_mul_of_kill {x : A} : ∀ n : ℕ, (∀ i, 1 ≤ i → i < n → e i * x = 0) → p δ e n * x = x
  | 0, _ => by simp [p]
  | 1, _ => by simp [p]
  | k + 2, h => by
    have ih := p_mul_of_kill (k + 1) (fun i h1 h2 => h i h1 (by omega))
    rw [p, sub_mul, smul_mul_assoc, mul_assoc, ih, mul_assoc, h (k + 1) (by omega) (by omega),
      mul_zero, smul_zero, sub_zero]

/-- `x p_n = x` when `x e_i = 0` for `1 ≤ i < n`. -/
theorem mul_p_of_kill {x : A} : ∀ n : ℕ, (∀ i, 1 ≤ i → i < n → x * e i = 0) → x * p δ e n = x
  | 0, _ => by simp [p]
  | 1, _ => by simp [p]
  | k + 2, h => by
    have ih := mul_p_of_kill (k + 1) (fun i h1 h2 => h i h1 (by omega))
    rw [p, mul_sub, mul_smul_comm, ← mul_assoc, ← mul_assoc, ih, h (k + 1) (by omega) (by omega),
      zero_mul, smul_zero, sub_zero]

end JW

end RTL
