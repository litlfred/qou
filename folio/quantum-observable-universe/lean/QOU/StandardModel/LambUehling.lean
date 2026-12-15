/-
  The vacuum-polarisation piece −1/5 of the Lamb constant 5/6 − 1/5, ring-first.

  Standard route (Uehling 1935; Källén–Sabry 1955; Berestetskii–Lifshitz–Pitaevskii §§113–114,
  §123). The q² slope of the subtracted photon self-energy is the second inverse moment of the
  pair spectral weight, `Π'(0) = (α/3π) ∫_{4m²}^∞ ds ρ(s)/s²`; a contact term of that strength,
  taken in an S state, shifts the level by `−1/5` of the Bethe unit `4α(Zα)⁴m/(3πn³)`.

  What is proved here, with no division and no analysis:

  * `spinor_angle_average`: the angle average of the spin-½ pair current
    `1 + cos²θ + (1 − β²) sin²θ` is `(2/3)(3 − β²)`, from the same trace fact
    `3 ⟨cos²θ⟩ = ⟨1⟩` that carries the Bethe `2/3` (`PhotonModeLatticeTrace.three_avg_zz`);
    `scalar_angle_average` gives `(2/3) β²` for a spin-0 pair;
  * `jacobian_spinor`, `jacobian_scalar`: under `4m²/s = 1 − β²` the measure `ds/s²` becomes
    `2β dβ / 4m²`, so the spinor integrand `2ρ = β(3 − β²)` becomes `2 β²(3 − β²)`;
  * `spinor_moment_certificate`: `F = 5β³ − β⁵` has `F' = 5 β²(3 − β²)` and `F(1) − F(0) = 4`,
    so `5 ∫₀¹ β²(3 − β²) dβ = 4`;
  * `feynman_certificate`: `G = 6x⁵ − 15x⁴ + 10x³` has `G' = 30 x²(1 − x)²` and
    `G(1) − G(0) = 1`, the Feynman-parameter route to the same `1/15`;
  * `scalar_moment_certificate`, `spin_ratio`: the spin-0 moment is `1/8` of the spin-½ one, so the
    number `−1/5` is the spin-½ value (a spin-0 pair would give `−1/40`);
  * `lamb_bracket`: `15 ΔE = −4K` and `3 E₀ = 4K` give `5 ΔE + E₀ = 0`.

  Premises not derived here (named, not measured): the spectral form (U-a), the spin-½ pair
  current (U-b) and the S-state contact density (U-c). Preregistration and exact probe:
  `computations/probes/lamb_uehling/`.

  Ring-first: any commutative ring; the average is any additive, `R`-homogeneous functional.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.LambUehling

open Polynomial

variable {R S : Type*} [CommRing R]

/-- **The spin-½ pair current, angle-averaged.** If `3 ⟨c²⟩ = ⟨1⟩` (the trace fact of the Bethe
`2/3`), the average of `1 + c² + (1 − β²)(1 − c²)` is `(2/3)(3 − β²)` times `⟨1⟩`. -/
theorem spinor_angle_average (avg : (S → R) → R)
    (hadd : ∀ f g, avg (f + g) = avg f + avg g)
    (hscal : ∀ (r : R) f, avg (fun s => r * f s) = r * avg f)
    (c : S → R) (β : R)
    (htr : 3 * avg (fun s => c s * c s) = avg (fun _ => 1)) :
    3 * avg (fun s => 1 + c s * c s + (1 - β ^ 2) * (1 - c s * c s))
      = 2 * (3 - β ^ 2) * avg (fun _ => 1) := by
  have hsplit : (fun s => 1 + c s * c s + (1 - β ^ 2) * (1 - c s * c s))
      = (fun s => (2 - β ^ 2) * (fun _ : S => (1 : R)) s) + fun s => β ^ 2 * (c s * c s) := by
    funext s
    simp only [Pi.add_apply]
    ring
  rw [hsplit, hadd, hscal, hscal]
  linear_combination β ^ 2 * htr

/-- **The spin-0 pair current, angle-averaged.** The average of `β² (1 − c²)` is `(2/3) β²`. -/
theorem scalar_angle_average (avg : (S → R) → R)
    (hadd : ∀ f g, avg (f + g) = avg f + avg g)
    (hscal : ∀ (r : R) f, avg (fun s => r * f s) = r * avg f)
    (c : S → R) (β : R)
    (htr : 3 * avg (fun s => c s * c s) = avg (fun _ => 1)) :
    3 * avg (fun s => β ^ 2 * (1 - c s * c s)) = 2 * β ^ 2 * avg (fun _ => 1) := by
  have hsplit : (fun s => β ^ 2 * (1 - c s * c s))
      = (fun s => β ^ 2 * (fun _ : S => (1 : R)) s) + fun s => (-β ^ 2) * (c s * c s) := by
    funext s
    simp only [Pi.add_apply]
    ring
  rw [hsplit, hadd, hscal, hscal]
  linear_combination (-β ^ 2) * htr

/-- **The Jacobian, spin ½.** With `w = 1 − β²` (that is `4m²/s`), `−w' = 2β`, and the spinor
integrand `β(3 − β²)` (twice the weight) times `−w'` is `2 β²(3 − β²)`. -/
theorem jacobian_spinor :
    (X * (3 - X ^ 2) : R[X]) * -derivative (1 - X ^ 2) = 2 * (X ^ 2 * (3 - X ^ 2)) := by
  simp only [derivative_sub, derivative_one, derivative_X_pow]
  simp only [Nat.cast_ofNat, map_ofNat, zero_sub, neg_neg]
  ring

/-- **The Jacobian, spin 0.** `β³` (four times the weight) times `−w'` is `2 β⁴`. -/
theorem jacobian_scalar :
    (X ^ 3 : R[X]) * -derivative (1 - X ^ 2) = 2 * X ^ 4 := by
  simp only [derivative_sub, derivative_one, derivative_X_pow]
  simp only [Nat.cast_ofNat, map_ofNat, zero_sub, neg_neg]
  ring

/-- **The spin-½ moment.** `F = 5β³ − β⁵` is an antiderivative of `5 β²(3 − β²)`, and
`F(1) − F(0) = 4`: so `5 ∫₀¹ β²(3 − β²) dβ = 4`. -/
theorem spinor_moment_certificate :
    derivative (5 * X ^ 3 - X ^ 5 : R[X]) = 5 * (X ^ 2 * (3 - X ^ 2)) ∧
      (5 * X ^ 3 - X ^ 5 : R[X]).eval 1 - (5 * X ^ 3 - X ^ 5 : R[X]).eval 0 = 4 := by
  refine ⟨?_, ?_⟩
  · rw [derivative_sub, derivative_mul, derivative_X_pow, derivative_X_pow]
    simp only [derivative_ofNat, zero_mul, zero_add, Nat.cast_ofNat, map_ofNat]
    ring
  · simp only [eval_sub, eval_mul, eval_pow, eval_X, eval_ofNat]
    ring

/-- **The spin-0 moment.** `H = β⁵` is an antiderivative of `5 β⁴`, and `H(1) − H(0) = 1`. -/
theorem scalar_moment_certificate :
    derivative (X ^ 5 : R[X]) = 5 * X ^ 4 ∧
      (X ^ 5 : R[X]).eval 1 - (X ^ 5 : R[X]).eval 0 = 1 := by
  refine ⟨?_, ?_⟩
  · rw [derivative_X_pow]
    simp only [Nat.cast_ofNat, map_ofNat]
  · simp only [eval_pow, eval_X]
    ring

/-- **The Feynman-parameter route.** `G = 6x⁵ − 15x⁴ + 10x³` is an antiderivative of
`30 x²(1 − x)²`, and `G(1) − G(0) = 1`: `2 ∫₀¹ x²(1 − x)² dx = 1/15`, the same slope. -/
theorem feynman_certificate :
    derivative (6 * X ^ 5 - 15 * X ^ 4 + 10 * X ^ 3 : R[X]) = 30 * (X ^ 2 * (1 - X) ^ 2) ∧
      (6 * X ^ 5 - 15 * X ^ 4 + 10 * X ^ 3 : R[X]).eval 1
        - (6 * X ^ 5 - 15 * X ^ 4 + 10 * X ^ 3 : R[X]).eval 0 = 1 := by
  refine ⟨?_, ?_⟩
  · rw [derivative_add, derivative_sub, derivative_mul, derivative_mul, derivative_mul,
      derivative_X_pow, derivative_X_pow, derivative_X_pow]
    simp only [derivative_ofNat, zero_mul, zero_add, Nat.cast_ofNat, map_ofNat]
    ring
  · simp only [eval_add, eval_sub, eval_mul, eval_pow, eval_X, eval_ofNat]
    ring

/-- **Spin fixes the number.** Writing `Iₛ` for `∫₀¹ β²(3 − β²)` (spin ½, times `1/4m²` and the
`1/2` of the weight cancelled by the Jacobian's `2`) and `I₀` for `(1/2) ∫₀¹ β⁴` (spin 0), the
certificates give `5 Iₛ = 4` and `10 I₀ = 1`; then `5 (Iₛ − 8 I₀) = 0`. -/
theorem spin_ratio (I_half I_zero : R) (h_half : 5 * I_half = 4) (h_zero : 10 * I_zero = 1) :
    5 * (I_half - 8 * I_zero) = 0 := by
  linear_combination h_half - 4 * h_zero

/-- **The two routes agree.** Dispersive slope `(1/3) · (1/4) · (4/5)`, Feynman slope
`2 · (1/30)`: from `3 · 4 · 5 · p = 4` and `30 · f = 2`, `60 (p − f) = 0`. -/
theorem routes_agree (p f : R) (hp : 3 * 4 * 5 * p = 4) (hf : 30 * f = 2) :
    60 * (p - f) = 0 := by
  linear_combination hp - 2 * hf

/-- **The Lamb bracket.** A contact shift `ΔE` with `15 ΔE = −4K` (the slope `1/15`, the factor
`4π` of the contact term and `π` of the S-state density cancelling) against the Bethe unit
`3 E₀ = 4K` is `−1/5` of it: `5 ΔE + E₀ = 0`, wherever `3` is not a zero divisor. -/
theorem lamb_bracket (ΔE E₀ K : R) (h3 : ∀ y : R, 3 * y = 0 → y = 0)
    (hΔ : 15 * ΔE = -4 * K) (hE : 3 * E₀ = 4 * K) :
    5 * ΔE + E₀ = 0 := by
  apply h3
  linear_combination hΔ + hE

end QOU.StandardModel.LambUehling
