import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.Module

namespace QOU.CategoricalDqSquared

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The q-exterior derivative `d_q = p•d + (1-p)•(π_V ∘ d)`, `p = q⁻¹`. -/
def dq (d πV : Module.End R M) (p : R) : Module.End R M := p • d + (1 - p) • (πV * d)

/-- Operator form: `d_q² = (1-p)·(p·dπd + (1-p)·πdπd)` from `d² = 0`. -/
theorem dq_sq (d πV : Module.End R M) (hd : d * d = 0) (p : R) :
    dq d πV p * dq d πV p
      = (1 - p) • (p • (d * (πV * d)) + (1 - p) • (πV * (d * (πV * d)))) := by
  have hd' : ∀ x, d (d x) = 0 := fun x => by
    simpa using congrArg (fun f : Module.End R M => f x) hd
  ext x
  simp only [dq, Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, map_add,
    map_smul, hd', map_zero, smul_zero, zero_add]

/-- **Categorical `d_q²`** (block statement): for every form `α`, with `β = π_V dα`,
`d_q²α = (1-q⁻¹)(q⁻¹ dβ + (1-q⁻¹) π_V dβ)`. -/
theorem categorical_dq_squared (d πV : Module.End R M) (hd : d * d = 0) (q : Rˣ) (α : M) :
    dq d πV ↑q⁻¹ (dq d πV ↑q⁻¹ α)
      = (1 - (↑q⁻¹ : R)) • ((↑q⁻¹ : R) • d (πV (d α)) + (1 - (↑q⁻¹ : R)) • πV (d (πV (d α)))) := by
  have h := congrArg (fun f : Module.End R M => f α) (dq_sq d πV hd (↑q⁻¹ : R))
  simpa using h

/-- `d_q²α = 0` when `q = 1` or `π_V dα = 0`. -/
theorem categorical_dq_squared_vanishes (d πV : Module.End R M) (hd : d * d = 0) (q : Rˣ)
    (α : M) (h : q = 1 ∨ πV (d α) = 0) : dq d πV ↑q⁻¹ (dq d πV ↑q⁻¹ α) = 0 := by
  rw [categorical_dq_squared d πV hd q α]
  rcases h with h | h
  · subst h; simp
  · simp [h]

end QOU.CategoricalDqSquared
