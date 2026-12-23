import QOU.Transcendental.Observations.SpectralMeasure.MemClosureRange

/-!
# The spectral measure of a bounded self-adjoint operator

`K` is a bounded self-adjoint operator on a complex Hilbert space and `x` a vector. `IsSpectral K x ν`
says that `ν` is a finite measure on `ℝ`, carried by a bounded set, with
`∫ f dν = ⟨x, f(K) x⟩` for every continuous `f`, where `f(K)` is Mathlib's continuous functional
calculus.

* `exists_isSpectral`: it exists (Riesz–Markov–Kakutani);
* `norm_cfc_sq`: `‖f(K) x‖² = ∫ f² dν`; so `ν` has total mass `‖x‖²`: no state is missing;
* `atom`: the mass of a point `t` is `‖e‖²`, for `e` the part of `x` in the eigenspace of `t`;
* `gap`: `ν` has no mass near a `t` at which `K − t` is bounded below;
* `ae_nonneg`: a lower bound `a‖v‖² + b⟨v, K v⟩ ≥ 0` for all `v` gives `a + b s ≥ 0` for `ν`-almost
  every `s`.

Archimedean step: T3 atom_eq_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

/-- If `K − t` is injective, `t` carries no mass. -/
theorem atom_eq_zero {t : ℝ} (ht : ∀ e, K e = t • e → e = 0) (h : IsSpectral K x ν) :
    ν.real {t} = 0 := by
  have hx := mem_closure_range hK (t := t) (y := x) fun e he => by rw [ht e he, inner_zero_left]
  have := atom hK (e := 0) (y := x) (t := t) (ν := ν) (by simp) hx (by simpa using h)
  simpa using this

end QOU.Transcendental.Observations.SpectralMeasure
