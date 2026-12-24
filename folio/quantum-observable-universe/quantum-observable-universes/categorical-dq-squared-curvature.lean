import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The two components of `d_q²`

Block: `prop:categorical-dq-squared-curvature`.

`M` is the module of forms over a commutative ring `R`, with `d` the exterior derivative,
`ι` the contraction with the Reeb generator, `θ` the wedge with the contact form `Θ` and
`w` the wedge with `ω = dΘ`. For `γ = ι dα`,
`d_q² α = (1 - q⁻¹) (q⁻¹ ω ∧ γ - Θ ∧ dγ)`.
The first term is horizontal, the second vertical, so neither can cancel the other.
-/

namespace QOU.DqSquaredCurvature

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Contact calculus on a module of forms: `d² = 0`, `ι² = 0`, `Θ ∧ Θ = 0`, the Leibniz
rule of `ι` with `Θ(ξ) = 1`, the Leibniz rule of `d` on `Θ ∧ β`, and `ι_ξ dΘ = 0`. -/
structure ContactCalculus (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] where
  d : Module.End R M
  ι : Module.End R M
  θ : Module.End R M
  w : Module.End R M
  d_d : ∀ x, d (d x) = 0
  ι_ι : ∀ x, ι (ι x) = 0
  θ_θ : ∀ x, θ (θ x) = 0
  ι_θ : ∀ x, ι (θ x) = x - θ (ι x)
  d_θ : ∀ x, d (θ x) = w x - θ (d x)
  ι_w : ∀ x, ι (w x) = w (ι x)

namespace ContactCalculus

variable (c : ContactCalculus R M)

/-- `d_q = p d + (1 - p) Θ ∧ ι d`, with `p = q⁻¹`. -/
def dq (p : R) : Module.End R M := p • c.d + (1 - p) • (c.θ * c.ι * c.d)

theorem dq_apply (p : R) (x : M) : c.dq p x = p • c.d x + (1 - p) • c.θ (c.ι (c.d x)) := rfl

/-- `d_q² α = (1 - p) (p ω ∧ γ - Θ ∧ dγ)` with `γ = ι dα`. -/
theorem dq_dq (p : R) (α : M) :
    c.dq p (c.dq p α)
      = (1 - p) • (p • c.w (c.ι (c.d α)) - c.θ (c.d (c.ι (c.d α)))) := by
  set γ := c.ι (c.d α) with hγ
  have h1 : c.d (c.dq p α) = (1 - p) • (c.w γ - c.θ (c.d γ)) := by
    rw [dq_apply, map_add, map_smul, map_smul, c.d_d, c.d_θ, smul_zero, zero_add]
  have h2 : c.θ (c.ι (c.w γ - c.θ (c.d γ))) = - c.θ (c.d γ) := by
    rw [map_sub, c.ι_w, hγ, c.ι_ι, map_zero, c.ι_θ, zero_sub, neg_sub, map_sub, c.θ_θ,
      zero_sub]
  rw [dq_apply, h1, map_smul, map_smul, h2]
  module

/-- `ω ∧ γ` is horizontal. -/
theorem horizontal_part (α : M) : c.ι (c.w (c.ι (c.d α))) = 0 := by
  rw [c.ι_w, c.ι_ι, map_zero]

/-- `d_q² α = 0` exactly when both components vanish, if `1 - p` and `p` act injectively. -/
theorem dq_dq_eq_zero_iff (p : R) (h1 : ∀ x : M, (1 - p) • x = 0 → x = 0)
    (hp : ∀ x : M, p • x = 0 → x = 0) (α : M) :
    c.dq p (c.dq p α) = 0 ↔
      c.w (c.ι (c.d α)) = 0 ∧ c.θ (c.d (c.ι (c.d α))) = 0 := by
  rw [dq_dq]
  constructor
  · intro h
    have h' := h1 _ h
    set η := c.θ (c.d (c.ι (c.d α))) with hη
    have hv : c.θ (c.ι η) = η := by rw [hη, c.ι_θ, map_sub, c.θ_θ, sub_zero]
    have h0 : η = 0 := by
      have := congrArg (fun x => c.θ (c.ι x)) h'
      simpa [c.horizontal_part, hv] using this
    rw [h0, sub_zero] at h'
    exact ⟨hp _ h', h0⟩
  · rintro ⟨ha, hb⟩
    rw [ha, hb, smul_zero, sub_zero, smul_zero]

end ContactCalculus

/-- **The components of `d_q²`** (`prop:categorical-dq-squared-curvature`). For a contact
calculus, a unit `q`, a form `α` and `γ = ι dα`:

1. `d_q² α = (1 - q⁻¹)(q⁻¹ ω ∧ γ - Θ ∧ dγ)`;
2. if `α` is horizontal, `γ` is the Lie derivative `L α = ι dα + d ι α`;
3. if `1 - q⁻¹` acts injectively on forms, `d_q² α = 0` if and only if `ω ∧ γ = 0` and
   `Θ ∧ dγ = 0`; if moreover `ω ∧ γ = 0` forces `γ = 0`, if and only if `γ = 0`. -/
theorem dq_squared_components (c : ContactCalculus R M) (q : Rˣ) (α : M) :
    c.dq ↑q⁻¹ (c.dq ↑q⁻¹ α)
        = (1 - (↑q⁻¹ : R)) • ((↑q⁻¹ : R) • c.w (c.ι (c.d α)) - c.θ (c.d (c.ι (c.d α)))) ∧
    (c.ι α = 0 → c.ι (c.d α) = c.ι (c.d α) + c.d (c.ι α)) ∧
    ((∀ x : M, (1 - (↑q⁻¹ : R)) • x = 0 → x = 0) →
      (c.dq ↑q⁻¹ (c.dq ↑q⁻¹ α) = 0 ↔
        c.w (c.ι (c.d α)) = 0 ∧ c.θ (c.d (c.ι (c.d α))) = 0) ∧
      ((c.w (c.ι (c.d α)) = 0 → c.ι (c.d α) = 0) →
        (c.dq ↑q⁻¹ (c.dq ↑q⁻¹ α) = 0 ↔ c.ι (c.d α) = 0))) := by
  refine ⟨c.dq_dq _ α, fun h => by rw [h, map_zero, add_zero], fun h1 => ?_⟩
  have hp : ∀ x : M, (↑q⁻¹ : R) • x = 0 → x = 0 := fun x hx => by
    have := congrArg (fun y => (q : R) • y) hx
    simpa [smul_smul] using this
  have key := c.dq_dq_eq_zero_iff _ h1 hp α
  refine ⟨key, fun hinj => key.trans ⟨fun h => hinj h.1, fun h => ?_⟩⟩
  rw [h]; simp

/-! ## The single-term form fails

Polynomial forms on affine 3-space with coordinates `x, y, z` (variables `0, 1, 2`),
contact form `Θ = dz - y dx`, `ξ = ∂_z`, `dΘ = dx ∧ dy`. A 1-form `a dx + b dy + c dz` is
`(a, b, c)`, a 2-form `a dy∧dz + b dz∧dx + c dx∧dy` is `(a, b, c)`. -/

section Counterexample

open MvPolynomial

/-- Polynomial functions with integer coefficients. -/
abbrev P := MvPolynomial (Fin 3) ℤ

/-- `d` on functions. -/
noncomputable def d0 (f : P) : P × P × P := (pderiv 0 f, pderiv 1 f, pderiv 2 f)

/-- `d` on 1-forms. -/
noncomputable def d1 (α : P × P × P) : P × P × P :=
  (pderiv 1 α.2.2 - pderiv 2 α.2.1, pderiv 2 α.1 - pderiv 0 α.2.2, pderiv 0 α.2.1 - pderiv 1 α.1)

/-- `Θ = dz - y dx`. -/
noncomputable def Theta : P × P × P := (-X 1, 0, 1)

/-- The wedge of two 1-forms. -/
noncomputable def wedge (α β : P × P × P) : P × P × P :=
  (α.2.1 * β.2.2 - α.2.2 * β.2.1, α.2.2 * β.1 - α.1 * β.2.2, α.1 * β.2.1 - α.2.1 * β.1)

/-- Contraction of a 2-form with `∂_z`: `dy∧dz ↦ -dy`, `dz∧dx ↦ dx`, `dx∧dy ↦ 0`. -/
noncomputable def iota2 (η : P × P × P) : P × P × P := (η.2.1, -η.1, 0)

/-- `d_q` on functions: `p df + (1 - p) (∂_z f) Θ`. -/
noncomputable def dq0 (p : ℤ) (f : P) : P × P × P :=
  p • d0 f + (1 - p) • (pderiv 2 f • Theta)

/-- `d_q` on 1-forms: `p dα + (1 - p) Θ ∧ ι dα`. -/
noncomputable def dq1 (p : ℤ) (α : P × P × P) : P × P × P :=
  p • d1 α + (1 - p) • wedge Theta (iota2 (d1 α))

/-- `dΘ = dx ∧ dy`. -/
theorem d1_Theta : d1 Theta = (0, 0, 1) := by
  simp [d1, Theta, pderiv_X]

/-- For `f = x z` one has `ξ f = x`, and
`d_q² f = (1 - p) (p x dx∧dy - dz∧dx)`. -/
theorem dq_dq_xz (p : ℤ) :
    dq1 p (dq0 p (X 0 * X 2)) = (1 - p) • (p • (X 0 : P) • d1 Theta - (0, 1, 0)) := by
  rw [d1_Theta]
  have h10 : pderiv (R := ℤ) (1 : Fin 3) (X 0) = 0 := pderiv_X_of_ne (by decide)
  have h12 : pderiv (R := ℤ) (1 : Fin 3) (X 2) = 0 := pderiv_X_of_ne (by decide)
  have h02 : pderiv (R := ℤ) (0 : Fin 3) (X 2) = 0 := pderiv_X_of_ne (by decide)
  have h20 : pderiv (R := ℤ) (2 : Fin 3) (X 0) = 0 := pderiv_X_of_ne (by decide)
  have h21 : pderiv (R := ℤ) (2 : Fin 3) (X 1) = 0 := pderiv_X_of_ne (by decide)
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [dq1, dq0, d0, d1, wedge, iota2, Theta, Derivation.leibniz, h10, h12, h02, h20, h21]
  · simp [dq1, dq0, d0, d1, wedge, iota2, Theta, Derivation.leibniz, h10, h12, h02, h20, h21]
    try ring
  · simp [dq1, dq0, d0, d1, wedge, iota2, Theta, Derivation.leibniz, h10, h12, h02, h20, h21]
    try ring

/-- **The single-term form is false.** For `f = x z` and `p ≠ 1`, `d_q² f` is not
`p (1 - p) (ξ f) dΘ`. -/
theorem single_term_form_fails (p : ℤ) (hp : p ≠ 1) :
    dq1 p (dq0 p (X 0 * X 2)) ≠ (p * (1 - p)) • (pderiv 2 (X 0 * X 2 : P) • d1 Theta) := by
  rw [dq_dq_xz, d1_Theta]
  intro h
  have h2 := congrArg (fun t : P × P × P => t.2.1) h
  simp at h2
  apply hp
  have h3 : ((p - 1 : ℤ) : P) = 0 := by simpa using h2
  have h4 := congrArg (eval (fun _ => (0 : ℤ))) h3
  simp at h4
  linarith

end Counterexample

end QOU.DqSquaredCurvature
