import QOU.Transcendental.MathlibExt.Polylog.Sign

/-!
# `SingleValued`, `correctedPolylog_conj`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 correctedPolylog_conj
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The imaginary part in even weight, the real part in odd weight. -/
noncomputable def svPart (n : ℕ) : ℂ →ₗ[ℝ] ℝ := if Even n then Complex.imLm else Complex.reLm

/-- `f_c` on the disc: the part `svPart n` of `∑_{r<n} c_r (log|z|)^r Li_{n-r}(z) + c_n (log|z|)^n`. -/
noncomputable def correctedPolylog (n : ℕ) (c : ℕ → ℝ) (z : ℂ) : ℝ :=
  svPart n (∑ r ∈ Finset.range n, ((c r * Real.log ‖z‖ ^ r : ℝ) : ℂ) * polylog (n - r) z + ((c n * Real.log ‖z‖ ^ n : ℝ) : ℂ))

/-- `f_c` continued to the plane by `f_c(1/z) = (-1)^{n+1} f_c(z)`. -/
noncomputable def reflectedPolylog (n : ℕ) (c : ℕ → ℝ) (z : ℂ) : ℝ :=
  if ‖z‖ ≤ 1 then correctedPolylog n c z else (-1) ^ (n + 1) * correctedPolylog n c z⁻¹

/-- Zagier's coefficients: `(-1)^r / r!` for `r < n`, and `1 / (2 n!)` for `r = n`. The last one counts only for odd `n`. -/
noncomputable def ramakrishnanCoeff (n r : ℕ) : ℝ := if r < n then (-1) ^ r / r.factorial else 1 / (2 * n.factorial)

/-- **The single-valued polylogarithm `D_n`** (Zagier 1990, §1). For `n = 1` the series on the unit circle is not the value of the function. -/
noncomputable def singleValued (n : ℕ) : ℂ → ℝ := reflectedPolylog n (ramakrishnanCoeff n)

/-- The corrected polylogarithm changes by the sign `(-1)^{n+1}` under complex conjugation. -/
theorem correctedPolylog_conj (n : ℕ) (c : ℕ → ℝ) (z : ℂ) :
    correctedPolylog n c (starRingEnd ℂ z) = (-1) ^ (n + 1) * correctedPolylog n c z := by
  have h : ∀ w : ℂ, svPart n (starRingEnd ℂ w) = (-1) ^ (n + 1) * svPart n w := fun w => by
    unfold svPart
    split_ifs with h
    · rw [h.add_one.neg_one_pow]; simp
    · rw [(Nat.not_even_iff_odd.1 h).add_one.neg_one_pow]; simp
  rw [correctedPolylog, correctedPolylog, ← h]
  simp only [map_add, map_sum, map_mul, conj_ofReal, polylog_conj, RCLike.norm_conj]

end Polylog
