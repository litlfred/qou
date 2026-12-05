import MathlibExt.MertensConvolutionBound

/-!
# The `ε = 0` Mertens bound, beside the `ε`-form

Two integer statements about the Mertens function `M(n) = Σ_{k ≤ n} μ(k)` must not be
confused.

* `MertensSqrtBound` (in `MathlibExt.MertensConvolutionBound`): for every `k ≥ 1`,
  `M(n)^{2k} ≤ C n^{k+1}`, i.e. `M(n) = O(n^{1/2+ε})` for every `ε > 0`. By Littlewood (1912)
  it is equivalent to the Riemann hypothesis, and it is open.
* `MertensEpsZeroBound` (here, namespace `MertensFunction`): `M(n)^2 ≤ C n` for one constant `C`, i.e. `|M(n)| = O(√n)`.
  This is the `ε = 0` strengthening, the bounded form of the Mertens conjecture. Ingham (1942)
  showed it fails if the ordinates of the zeros of `ζ` are `ℚ`-linearly independent, and
  Odlyzko–te Riele (1985) disproved the original Mertens conjecture `|M(n)| < √n`. Whether
  `M(n)/√n` is unbounded remains open. Nothing in this file uses either result.

Proved here: the `ε = 0` bound implies the `ε`-form. The converse is not claimed.
Sorry-free, axiom-free; only `ℕ` and `ℤ`.
-/

namespace MertensFunction

open QOU.Infra.MertensConvolution

/-- **The `ε = 0` Mertens bound**, cleared of roots: one constant `C` with `M(n)^2 ≤ C n` for all
`n`, i.e. `|M(n)| ≤ √C · √n`. -/
def MertensEpsZeroBound : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, (mertens n) ^ 2 ≤ (C : ℤ) * (n : ℤ)

/-- The `ε = 0` bound implies the `ε`-form `MertensSqrtBound`:
`M(n)^{2k} = (M(n)^2)^k ≤ (C n)^k = C^k n^k ≤ C^k n^{k+1}`. -/
theorem MertensEpsZeroBound.mertensSqrtBound (h : MertensEpsZeroBound) : MertensSqrtBound := by
  obtain ⟨C, hC⟩ := h
  intro k hk
  refine ⟨C ^ k, fun n => ?_⟩
  have h0 : 0 ≤ (mertens n) ^ 2 := sq_nonneg _
  have step : (mertens n) ^ (2 * k) ≤ ((C : ℤ) * (n : ℤ)) ^ k := by
    rw [pow_mul]; exact pow_le_pow_left₀ h0 (hC n) k
  have hn : (n : ℤ) ^ k ≤ (n : ℤ) ^ (k + 1) := by
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · simp [Nat.pos_iff_ne_zero.mp hk]
    · exact pow_le_pow_right₀ (by exact_mod_cast hpos) (Nat.le_succ k)
  calc (mertens n) ^ (2 * k) ≤ ((C : ℤ) * (n : ℤ)) ^ k := step
    _ = (C : ℤ) ^ k * (n : ℤ) ^ k := mul_pow _ _ _
    _ ≤ (C : ℤ) ^ k * (n : ℤ) ^ (k + 1) :=
        mul_le_mul_of_nonneg_left hn (by positivity)
    _ = ((C ^ k : ℕ) : ℤ) * (n : ℤ) ^ (k + 1) := by push_cast; ring

end MertensFunction
