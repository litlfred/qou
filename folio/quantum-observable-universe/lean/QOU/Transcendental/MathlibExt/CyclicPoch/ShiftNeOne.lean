import QOU.Transcendental.MathlibExt.CyclicPoch.QEqOne

/-!
# `q^{z+k} ≠ 1` for `1 ≤ k ≤ N` and `z ≠ 0` in the strip

Archimedean step: T3 shift_ne_one
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex

/-- `q^{z+k+1} ≠ 1` for `k < N`, `|Re z| < 1` and `z ≠ 0`. -/
theorem shift_ne_one {N k : ℕ} (hk : k < N) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 1) (h0 : z ≠ 0) :
    cexp (2 * Real.pi * I / N * (z + (k + 1))) ≠ 1 := fun h => by
  obtain ⟨n, hn⟩ := (Q_eq_one_iff (by omega : N ≠ 0) _).1 h
  have e : z = ((n * N - (k + 1) : ℤ) : ℂ) := by push_cast; linear_combination hn
  rw [e, intCast_re] at h1 h2
  have h1 : -1 < (n * N - (k + 1) : ℤ) := by exact_mod_cast h1
  have h2 : (n * N - (k + 1) : ℤ) < 1 := by exact_mod_cast h2
  exact h0 (by rw [e, show (n * N - (k + 1) : ℤ) = 0 by omega, Int.cast_zero])

end QOU.MathlibExt.CyclicPoch
