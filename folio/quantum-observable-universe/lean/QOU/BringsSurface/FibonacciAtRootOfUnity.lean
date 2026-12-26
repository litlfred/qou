import QOU.BringsSurface.DegreeFiveForcing
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Data.Rat.Lemmas

/-!
# Where the Fibonacci pentagon solution sits relative to the associator tower

`DegreeFiveForcing` solves the pentagon for the fusion rule `τ ⊗ τ = 1 ⊕ τ`: the solutions are
exactly `E = 1`, `A² + A = 1`, `D = −A`, `B C = A` (`fib_pentagon_iff`). This file asks whether
QOU's associator tower (`RationalAssociator/`, a compatible sequence of truncations of one
group-like series `Φ ∈ ℚ⟨⟨X, Y⟩⟩`, the formal KZ associator being the model case) contains that
solution. The answer has three parts.

## 1. Not as a formal object (`fib_rigid_powerSeries`, `no_fib_pentagon_rat`)

The tower is `ħ`-adic: every entry of every evaluation of `Φ` on a Drinfeld–Kohno family over
`K` is a formal power series in `ħ` over `K`. The Fibonacci point admits **no** `ħ`-deformation:
over any field `K` of characteristic `≠ 5`, a power series `A ∈ K⟦ħ⟧` with `A² + A = 1` is a
constant (`fib_rigid_powerSeries`). This is Ocneanu rigidity in its smallest case. Over `ℚ`
there is not even a constant, since `x² = 5` has no rational root (`no_fib_pentagon_rat`,
`no_golden_powerSeries_rat`). So no truncation level, and no `ħ`-adic limit, of a rational
associator tower can contain the Fibonacci solution. (The fusion rule also differs: in `Rep 𝔰𝔩₂`
the spin-1 square is `0 ⊕ 1 ⊕ 2`, three channels, not two.)

## 2. Yes, at a root of unity, algebraically (`fib_pentagon_of_primitive_five`)

Put `ζ = q²` and write the quantum dimensions of spin `1` and spin `2` as
`[3] = ζ⁻¹ + 1 + ζ`, `[5] = ζ⁻² + ζ⁻¹ + 1 + ζ + ζ²`. For every unit `ζ` the Clebsch–Gordan rule
`1 ⊗ 1 = 0 ⊕ 1 ⊕ 2` holds on dimensions: `[3]² = 1 + [3] + [5]` (`qdim3_sq`). When `ζ` is a
primitive fifth root of unity (`q` a primitive tenth root, the level `k = 3` of `SU(2)`,
`k + 2 = 5`), spin `2` has quantum dimension zero (`qdim5_eq_zero`): it is negligible, and the
semisimplified spin-1 object obeys `τ ⊗ τ = 1 ⊕ τ`. On dimensions this is `[3]² = [3] + 1`
(`qdim3_golden`), and `A = [3]⁻¹`, `B = 1`, `C = A`, `D = −A`, `E = 1` solves the pentagon
(`fib_pentagon_of_primitive_five`). `√5 = 2[3] − 1 = ζ − ζ² − ζ³ + ζ⁴` is the quadratic Gauss
sum (`gauss_sqrt_five`). The two Galois orbits `ζ` and `ζ²` give the Fibonacci and the Yang–Lee
solutions, `[3](ζ) + [3](ζ²) = 1` and `[3](ζ) · [3](ζ²) = −1` (`qdim3_galois_pair`), matching
`fib_galois_swap`.

Everything in §2 is algebra in a field containing a primitive fifth root of unity: roots of unity
are used only by their algebraic definition, and no analysis enters.

## 3. The bridge from §1 to §2 is analytic (cited, not formalised)

The KZ associator evaluated on `Rep 𝔰𝔩₂` at the number `ħ = 1/(k + 2)` gives the associativity
constraint of `U_q 𝔰𝔩₂`-modules at `q = e^{πiħ}` (Drinfeld 1989/90; Kazhdan–Lusztig 1993–94), and
at `k ∈ ℕ` the level-`k` fusion category is the semisimplified quotient (Finkelberg 1996). At
`k = 3` its integer-spin part is the Fibonacci category. This step needs convergence of the KZ
holonomy at a numerical `ħ`, so it belongs in `QOU/Transcendental/` and is not claimed here. The
degree-≥ 6 pentagon of the tower (once a named hypothesis, Bar-Natan's Conjecture 1; the tower is
now proved in `RationalAssociator/AllLevels.lean`) plays no role: §2 does not use the tower at all.
-/

namespace QOU.BringsSurface.FibonacciAtRootOfUnity

open QOU.BringsSurface.DegreeFiveForcing PowerSeries

/-! ## 1. Rigidity: no `ħ`-deformation, no rational point -/

/-- **Rigidity.** Over an integral domain with `5 ≠ 0`, a power series solving the golden
equation `A² + A = 1` is the constant `C a₀`. So the Fibonacci point has no `ħ`-deformation. -/
theorem fib_rigid_powerSeries {K : Type*} [CommRing K] [IsDomain K] (h5 : (5 : K) ≠ 0) (A : K⟦X⟧)
    (hA : A ^ 2 + A = 1) : A = C (constantCoeff A) := by
  set a := constantCoeff A with ha
  have ha2 : a ^ 2 + a = 1 := by
    have := congrArg constantCoeff hA
    simpa [map_add, map_pow] using this
  have hfac : (A - C a) * (A + C a + 1) = 0 := by
    have e : (A - C a) * (A + C a + 1) = (A ^ 2 + A) - C (a ^ 2 + a) := by
      simp only [map_add, map_pow]; ring
    rw [e, hA, ha2, map_one, sub_self]
  have hne : A + C a + 1 ≠ 0 := by
    intro h0
    have := congrArg constantCoeff h0
    simp only [map_add, constantCoeff_C, map_one, map_zero, ← ha] at this
    -- `2a + 1 = 0` while `(2a + 1)² = 4(a² + a) + 1 = 5`
    have h2 : 2 * a + 1 = 0 := by linear_combination this
    exact h5 (by linear_combination (2 * a + 1) * h2 - 4 * ha2)
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right hne)

/-- `x² = 5` has no rational solution: `5` is not a square in `ℚ`, because a
rational square has square numerator and denominator (`Rat.isSquare_iff`) and
`5` is not a square in `ℕ` (`r ≤ 2`, then cases).  No real numbers are involved. -/
theorem rat_sq_ne_five (x : ℚ) : x ^ 2 ≠ 5 := by
  intro hx
  have h5 : IsSquare (5 : ℚ) := ⟨x, by rw [← hx, sq]⟩
  rw [Rat.isSquare_ofNat_iff] at h5
  obtain ⟨r, hr⟩ := h5
  have hr2 : r ≤ 2 := by nlinarith
  interval_cases r <;> omega

/-- The golden equation has no rational solution. -/
theorem no_golden_rat (A : ℚ) : A ^ 2 + A ≠ 1 := by
  intro h
  exact rat_sq_ne_five (2 * A + 1) (by linear_combination 4 * h)

/-- **No rational Fibonacci pentagon.** -/
theorem no_fib_pentagon_rat (A B C D E : ℚ) : ¬ FibPentagon A B C D E := by
  intro h
  obtain ⟨-, hA, -, -⟩ := (fib_pentagon_iff A B C D E).mp h
  exact no_golden_rat A hA

/-- **No golden power series over `ℚ`**: the constant term would be a rational solution. -/
theorem no_golden_powerSeries_rat (A : ℚ⟦X⟧) : A ^ 2 + A ≠ 1 := by
  intro h
  apply no_golden_rat (constantCoeff A)
  have := congrArg constantCoeff h
  simpa [map_add, map_pow] using this

/-! ## 2. The Fibonacci solution at a primitive fifth root of unity -/

variable {K : Type*} [CommRing K] [IsDomain K]

/-- If `a b = 1` then `Ring.inverse a = b` (over a field, `a⁻¹ = b`). -/
private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b := by
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = (Ring.inverse a * a) * b := by ring
    _ = b := by rw [Ring.inverse_mul_cancel _ (isUnit_of_mul_eq_one _ _ h), one_mul]

/-- Quantum dimension of spin `1`, `[3]_q = q⁻² + 1 + q²`, written in `ζ = q²`. -/
noncomputable def qdim3 (ζ : K) : K := Ring.inverse ζ + 1 + ζ

/-- Quantum dimension of spin `2`, `[5]_q`, written in `ζ = q²`. -/
noncomputable def qdim5 (ζ : K) : K := Ring.inverse ζ ^ 2 + Ring.inverse ζ + 1 + ζ + ζ ^ 2

/-- **Clebsch–Gordan on dimensions**, `1 ⊗ 1 = 0 ⊕ 1 ⊕ 2`, for every unit `ζ`. -/
theorem qdim3_sq {ζ : K} (hζ : IsUnit ζ) : qdim3 ζ ^ 2 = 1 + qdim3 ζ + qdim5 ζ := by
  unfold qdim3 qdim5
  linear_combination 2 * Ring.mul_inverse_cancel _ hζ

/-- The cyclotomic relation `1 + ζ + ζ² + ζ³ + ζ⁴ = 0` for a primitive fifth root. -/
theorem cyclo_five {ζ : K} (h : IsPrimitiveRoot ζ 5) : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 := by
  have := h.geom_sum_eq_zero (by norm_num)
  simpa [Finset.sum_range_succ, add_assoc] using this

/-- At a primitive fifth root, `ζ⁻¹ = ζ⁴`. -/
theorem inverse_eq_pow_four {ζ : K} (h : IsPrimitiveRoot ζ 5) : Ring.inverse ζ = ζ ^ 4 :=
  inverse_eq_of_mul_eq_one (by rw [← pow_succ']; exact h.pow_eq_one)

/-- **Spin 2 is negligible** at a primitive fifth root: `[5] = 0`. -/
theorem qdim5_eq_zero {ζ : K} (h : IsPrimitiveRoot ζ 5) : qdim5 ζ = 0 := by
  have hc := cyclo_five h
  have h5 : ζ ^ 5 = 1 := h.pow_eq_one
  unfold qdim5
  rw [inverse_eq_pow_four h]
  linear_combination hc + ζ ^ 3 * h5

/-- **The golden relation** `[3]² = [3] + 1` at a primitive fifth root. -/
theorem qdim3_golden {ζ : K} (h : IsPrimitiveRoot ζ 5) : qdim3 ζ ^ 2 = qdim3 ζ + 1 := by
  rw [qdim3_sq (h.isUnit (by norm_num)), qdim5_eq_zero h]; ring

theorem qdim3_ne_zero {ζ : K} (h : IsPrimitiveRoot ζ 5) : qdim3 ζ ≠ 0 := by
  intro h0
  have := qdim3_golden h
  rw [h0] at this
  norm_num at this

/-- **Link to `pentad_fibonacci`**: `[3]⁻¹ = ζ + ζ⁴` for the same `ζ`, so the solution
`A = [3]⁻¹` below is the solution `A = ζ + ζ⁴` of `DegreeFiveForcing.pentad_fibonacci`. -/
theorem qdim3_inv {ζ : K} (h : IsPrimitiveRoot ζ 5) : Ring.inverse (qdim3 ζ) = ζ + ζ ^ 4 := by
  -- `[3] ([3] − 1) = [3]² − [3] = 1`
  have hd : qdim3 ζ * (qdim3 ζ - 1) = 1 := by linear_combination qdim3_golden h
  rw [inverse_eq_of_mul_eq_one hd]
  unfold qdim3
  rw [inverse_eq_pow_four h]; ring

/-- **The Fibonacci pentagon solution from a primitive fifth root of unity**:
`A = [3]⁻¹`, `B = 1`, `C = A`, `D = −A`, `E = 1`. -/
theorem fib_pentagon_of_primitive_five {ζ : K} (h : IsPrimitiveRoot ζ 5) :
    FibPentagon (Ring.inverse (qdim3 ζ)) 1 (Ring.inverse (qdim3 ζ))
      (-Ring.inverse (qdim3 ζ)) 1 := by
  rw [qdim3_inv h]
  exact pentad_fibonacci ζ (by linear_combination cyclo_five h)

/-- `fib_pentagon_of_primitive_five` and `pentad_fibonacci` give the same pentagon solution. -/
theorem fib_pentagon_of_primitive_five_eq_pentad {ζ : K} (h : IsPrimitiveRoot ζ 5) :
    FibPentagon (Ring.inverse (qdim3 ζ)) 1 (Ring.inverse (qdim3 ζ)) (-Ring.inverse (qdim3 ζ)) 1 ↔
      FibPentagon (ζ + ζ ^ 4) 1 (ζ + ζ ^ 4) (-(ζ + ζ ^ 4)) 1 := by
  rw [qdim3_inv h]

/-- The same statement as Mac Lane's pentagon on all `2⁹` label choices. -/
theorem isPentagon_of_primitive_five {ζ : K} (h : IsPrimitiveRoot ζ 5) :
    IsPentagon (fibF (Ring.inverse (qdim3 ζ)) 1 (Ring.inverse (qdim3 ζ))
      (-Ring.inverse (qdim3 ζ)) 1) :=
  (isPentagon_fibF_iff _ _ _ _ _).mpr (fib_pentagon_of_primitive_five h)

/-- **Gauss sum**: `√5 = 2[3] − 1 = ζ − ζ² − ζ³ + ζ⁴` lies in `ℚ(ζ₅)`. -/
theorem gauss_sqrt_five {ζ : K} (h : IsPrimitiveRoot ζ 5) :
    (2 * qdim3 ζ - 1) ^ 2 = 5 ∧ 2 * qdim3 ζ - 1 = ζ - ζ ^ 2 - ζ ^ 3 + ζ ^ 4 := by
  have hc := cyclo_five h
  refine ⟨by linear_combination 4 * qdim3_golden h, ?_⟩
  unfold qdim3
  rw [inverse_eq_pow_four h]
  linear_combination hc

/-- **Galois pair** `ζ ↦ ζ²`: the two values of `[3]` are the roots of `d² = d + 1`, the
Fibonacci one and the Yang–Lee one. -/
theorem qdim3_galois_pair {ζ : K} (h : IsPrimitiveRoot ζ 5) :
    qdim3 ζ + qdim3 (ζ ^ 2) = 1 ∧ qdim3 ζ * qdim3 (ζ ^ 2) = -1 := by
  have hc := cyclo_five h
  have h5 : ζ ^ 5 = 1 := h.pow_eq_one
  have hinv2 : Ring.inverse (ζ ^ 2) = ζ ^ 3 :=
    inverse_eq_of_mul_eq_one (by rw [← pow_add]; exact h5)
  unfold qdim3
  rw [inverse_eq_pow_four h, hinv2]
  constructor
  · linear_combination hc
  · linear_combination 2 * hc + (ζ + ζ ^ 2) * h5

/-- `ζ²` is again a primitive fifth root, so `fib_pentagon_of_primitive_five` applies to both
members of the Galois pair. -/
theorem primitive_five_sq {ζ : K} (h : IsPrimitiveRoot ζ 5) : IsPrimitiveRoot (ζ ^ 2) 5 :=
  h.pow_of_coprime 2 (by norm_num)

/-- **Level three.** If `q` is a primitive tenth root of unity (`q = e^{πi/5}` as a label,
`k + 2 = 5`), then `ζ = q²` is a primitive fifth root, and the Fibonacci solution follows. -/
theorem fib_pentagon_of_primitive_ten {q : K} (h : IsPrimitiveRoot q 10) :
    FibPentagon (Ring.inverse (qdim3 (q ^ 2))) 1 (Ring.inverse (qdim3 (q ^ 2)))
      (-Ring.inverse (qdim3 (q ^ 2))) 1 :=
  fib_pentagon_of_primitive_five (h.pow (by norm_num) (by norm_num : 10 = 2 * 5))

end QOU.BringsSurface.FibonacciAtRootOfUnity
