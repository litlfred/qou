import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The "Gabriel's horn" split of the 4₁ tower terms: divergent area vs summable volume

Owner idea (2026-12-04): use Gabriel's horn to give the transcendental error terms structure.
Gabriel's horn has finite volume (`π∫x⁻² = π`, weight-two-like, `Σ 1/n²` converges) and infinite
area (`∫x⁻¹`, weight one, `Σ 1/n` diverges logarithmically).

The 4₁ tower term `∏_{j ≤ k} (2 sin(πj/N))²` splits exactly the same way. Write
`2 sin x = 2x · sinc x` with `sinc x = sin x / x`:

  `log ∏_{j≤k} (2 sin(jπ/N))² = 2·(log k! + k·log(2π/N)) + 2·Σ_{j≤k} log sinc(jπ/N)`

(`log_kashaevProd_horn`).

* **Area (cusp) part** `log k! + k·log(2π/N)`: the logarithmic singularity of `log sin` at the
  cusp `θ = 0`, i.e. the horn's divergent area. It is carried **exactly** by the divided powers
  `k!` (the same `j!` as in the Hermite–Niven core for `π`) and one `log` of the circle
  constant `2π/N`. Weight one.
* **Volume (bulk) part** `Σ log sinc(jπ/N)`: smooth, nonpositive (`sinc ≤ 1`,
  `sum_log_sinc_nonpos`). Classically `log sinc x = −Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})` for
  `|x| < π` (Euler's sine product; cited, not formalised here), so the bulk is a convergent
  series of even zeta values (split, pure-Tate periods of weight `2n`) times power sums of `j`.

Consequence (`log_kashaevProd_le_area`): every tower term is bounded **in closed form** by its
area part, `log kashaevProd N k ≤ 2·(log k! + k·log(2π/N))`. The bulk only lowers it.

Structural remark (literature): summing the bulk over `j ≤ k ≈ 5N/6` and the area part via
Stirling reproduces `Cl₂(θ) = θ − θ·log|θ| + Σ ζ(2n)θ^{2n+1}/(n(2n+1)(2π)^{2n})` (checked numerically at `θ = π/3, 5π/6`) at `θ = 5π/3`, up to
the scale `N/π`: `Vol(4₁)` is an infinite series of weight-one (horn area) and even-weight
(horn volume) pieces, each finite truncation a split period. No finite truncation contains the
new weight-two period; it appears only in the limit, consistent with the dimension 2/3 ladder.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- `sinc x = sin x / x`. -/
noncomputable def sinc (x : ℝ) : ℝ := Real.sin x / x

theorem sinc_pos {x : ℝ} (h0 : 0 < x) (hπ : x < π) : 0 < sinc x :=
  div_pos (Real.sin_pos_of_pos_of_lt_pi h0 hπ) h0

theorem sinc_le_one {x : ℝ} (h0 : 0 < x) : sinc x ≤ 1 := by
  unfold sinc; rw [div_le_one h0]; exact Real.sin_le h0.le

theorem sum_log_nat_Icc (k : ℕ) :
    ∑ j ∈ Icc 1 k, Real.log (j : ℝ) = Real.log (k.factorial : ℝ) := by
  rw [← Real.log_prod]
  · congr 1
    rw [← Nat.Ico_succ_right, ← Finset.prod_Ico_id_eq_factorial]
    push_cast; rfl
  · intro j hj
    have := (Finset.mem_Icc.mp hj).1
    exact_mod_cast (by omega : j ≠ 0)

/-- **The horn split, exact.** For `k < N`. -/
theorem log_kashaevProd_horn {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      = 2 * (Real.log (k.factorial : ℝ) + k * Real.log (2 * π / N))
        + 2 * ∑ j ∈ Icc 1 k, Real.log (sinc ((j : ℝ) * (π / N))) := by
  rw [log_kashaevProd hkN]
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hterm : ∀ j ∈ Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      = Real.log (j : ℝ) + Real.log (2 * π / N) + Real.log (sinc ((j : ℝ) * (π / N))) := by
    intro j hj
    obtain ⟨hj1, hjk⟩ := Finset.mem_Icc.mp hj
    have hjpos : (0 : ℝ) < j := by exact_mod_cast hj1
    have hx0 : 0 < (j : ℝ) * (π / N) := by positivity
    have hxπ : (j : ℝ) * (π / N) < π := by
      have : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
      rw [mul_div_assoc', div_lt_iff₀ hN]
      nlinarith [Real.pi_pos]
    have hs := sinc_pos hx0 hxπ
    have h2 : 2 * Real.sin ((j : ℝ) * (π / N)) = (j : ℝ) * (2 * π / N) * sinc ((j : ℝ) * (π / N)) := by
      unfold sinc; field_simp
    rw [h2, Real.log_mul (by positivity) hs.ne', Real.log_mul hjpos.ne' (by positivity)]
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_add_distrib,
    sum_log_nat_Icc, Finset.sum_const, Nat.card_Icc, nsmul_eq_mul]
  push_cast
  ring_nf

/-- The bulk (horn volume) part is nonpositive. -/
theorem sum_log_sinc_nonpos {N k : ℕ} (hkN : k < N) :
    ∑ j ∈ Icc 1 k, Real.log (sinc ((j : ℝ) * (π / N))) ≤ 0 := by
  apply Finset.sum_nonpos
  intro j hj
  obtain ⟨hj1, hjk⟩ := Finset.mem_Icc.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hjpos : (0 : ℝ) < j := by exact_mod_cast hj1
  have hx0 : 0 < (j : ℝ) * (π / N) := by positivity
  have hxπ : (j : ℝ) * (π / N) < π := by
    have : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
    rw [mul_div_assoc', div_lt_iff₀ hN]
    nlinarith [Real.pi_pos]
  exact Real.log_nonpos (sinc_pos hx0 hxπ).le (sinc_le_one hx0)

/-- **Closed-form area bound.** Every tower term is bounded by its horn-area part. -/
theorem log_kashaevProd_le_area {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k) ≤ 2 * (Real.log (k.factorial : ℝ) + k * Real.log (2 * π / N)) := by
  rw [log_kashaevProd_horn hkN]
  linarith [sum_log_sinc_nonpos hkN]

end QOU.Knot.FigureEightVolume
