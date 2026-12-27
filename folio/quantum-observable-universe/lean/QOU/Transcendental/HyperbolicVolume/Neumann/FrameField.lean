import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-!
# The Chern–Simons invariant of a hyperbolic manifold with cusps

This is the definition of Meyerhoff and Yoshida, for `M = ℍ³/Γ` with `Γ ≤ SL(2, ℂ)`.

An oriented orthonormal frame `(e₁, e₂, e₃)` at a point of `ℍ³` is the image of the frame
`(∂t, ∂x, ∂y)` at `(0, 0, 1)` under an element of `SL(2, ℂ)`, unique up to sign. So a frame field is a
map `s` to `SL(2, ℂ)`, smooth up to sign. Let `s⁻¹ ds` have the entries `h, e; f, -h`. With the dual
coframe `θᵢ` and the connection forms `θᵢⱼ`, `2h = θ₁ − i θ₂₃`, and

`i h ∧ e ∧ f = θ₁ ∧ θ₂ ∧ θ₃ + ¼ d(…) + i π² Q`,

where `Q` is the Chern–Simons form `(θ₁₂∧θ₁₃∧θ₂₃ − θ₁₂∧θ₁∧θ₂ − θ₁₃∧θ₁∧θ₃ − θ₂₃∧θ₂∧θ₃) / 4π²`.

* `ClosedCurve Γ`: a closed curve in `M` with a frame along it, `e₁` tangent. `ClosedCurve.torsion`
  is `∫ 2h = length + i · torsion`; its imaginary part is defined modulo `2π`.
* `FrameField Γ`: a **special singular frame field**: a frame field outside a link of closed curves,
  with `e₁` tangent to the link in the limit, and `e₂`, `e₃` with a singularity of index `1` transverse
  to it; in every cusp it is linear, that is, `e₁` points to the cusp and `e₂`, `e₃` are constant.
* `IsComplexVolume Γ V`: `V = ∫_M i h∧e∧f − (π/2) Σ (length + i · torsion)` for some special singular
  frame field, with the sum over the link.
* `IsChernSimons Γ x`: `x = Im V`, which is `π² (∫_M Q − (1/2π) Σ torsion)`. This is the invariant
  `CS(M)` in Neumann's normalisation. That it does not depend on the frame field modulo `π²` is a
  theorem of Meyerhoff; here it is a relation between `Γ` and `x`.

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*,
--   §§3, 4.
-- Ref: [yoshida1985] Yoshida, *The η-invariant of hyperbolic 3-manifolds*, Definitions 1.1, 1.3.
-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §1.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume
open QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

noncomputable section

/-- The base point `(0, 0, 1)`. -/
def origin : Fin 3 → ℝ := ![0, 0, 1]

/-- The rotation of `e₂`, `e₃` by twice the argument of `u`. -/
def rotation (u : Circle) : SL2C := slMk (u : ℂ) 0 0 (star (u : ℂ)) (by
  have := Complex.mul_conj (u : ℂ)
  simp [this, Complex.normSq_eq_norm_sq])

/-- The geodesic flow in the direction of `e₂`. -/
def boost₂ (r : ℝ) : SL2C :=
  slMk (Complex.cosh (r / 2)) (Complex.sinh (r / 2)) (Complex.sinh (r / 2)) (Complex.cosh (r / 2)) (by
    linear_combination Complex.cosh_sq_sub_sinh_sq (r / 2 : ℂ))

/-- The geodesic flow in the direction of `e₃`. -/
def boost₃ (r : ℝ) : SL2C :=
  slMk (Complex.cosh (r / 2)) (Complex.I * Complex.sinh (r / 2))
    (-(Complex.I * Complex.sinh (r / 2))) (Complex.cosh (r / 2)) (by
    linear_combination Complex.cosh_sq_sub_sinh_sq (r / 2 : ℂ) +
      Complex.sinh (r / 2) ^ 2 * Complex.I_sq)

/-- The linear frame `(t ∂t, t ∂x, t ∂y)` at the point `(x, y, t)`, `t > 0`. -/
def linearFrame (x y t : ℝ) (ht : 0 < t) : SL2C :=
  slMk (Real.sqrt t : ℂ) ((x + y * Complex.I) / Real.sqrt t) 0 (1 / Real.sqrt t) (by
    have : (Real.sqrt t : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 ht).ne'
    field_simp
    simp)

/-- Two elements of `SL(2, ℂ)` give the same frame. -/
def SameFrame (g g' : SL2C) : Prop := g = g' ∨ g = -g'

/-- A map to `SL(2, ℂ)` is smooth on `U`. -/
def SmoothOn (β : (Fin 3 → ℝ) → SL2C) (U : Set (Fin 3 → ℝ)) : Prop :=
  ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun q => β q i j) U

/-- The entry `h` of `g⁻¹ dg = (h, e; f, -h)`, where `g` has the derivative `g'`. -/
def formH (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : ℂ := g 1 1 * g' 0 0 - g 0 1 * g' 1 0

/-- The entry `e` of `g⁻¹ dg`. -/
def formE (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : ℂ := g 1 1 * g' 0 1 - g 0 1 * g' 1 1

/-- The entry `f` of `g⁻¹ dg`. -/
def formF (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : ℂ := g 0 0 * g' 1 0 - g 1 0 * g' 0 0

/-- The derivative of `β` in the direction of the `k`-th coordinate. -/
def partialDeriv (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) (i j : Fin 2) : ℂ :=
  fderiv ℝ (fun q => β q i j) p (Pi.single k 1)

/-- The density of `h ∧ e ∧ f` for `dx ∧ dy ∧ dt`. -/
def density (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : ℂ :=
  let H := fun k => formH (β p) (partialDeriv β p k)
  let E := fun k => formE (β p) (partialDeriv β p k)
  let F := fun k => formF (β p) (partialDeriv β p k)
  H 0 * (E 1 * F 2 - E 2 * F 1) - H 1 * (E 0 * F 2 - E 2 * F 0) + H 2 * (E 0 * F 1 - E 1 * F 0)

/-- The derivative of a path in `SL(2, ℂ)`. -/
def pathDeriv (c : ℝ → SL2C) (x : ℝ) (i j : Fin 2) : ℂ := deriv (fun x => c x i j) x

/-- **A closed curve in `ℍ³/Γ`** with a frame along it whose first vector is tangent. -/
structure ClosedCurve (Γ : Subgroup SL2C) where
  /-- The frame along the lift of the curve. -/
  frame : ℝ → SL2C
  /-- The element of `Γ` that closes the curve. -/
  deck : SL2C
  deck_mem : deck ∈ Γ
  smooth : ∀ i j, ContDiff ℝ (⊤ : ℕ∞) fun x => frame x i j
  closed : ∀ x, SameFrame (frame (x + 1)) (deck * frame x)
  tangent : ∀ x, 0 < (formH (frame x) (pathDeriv frame x)).re ∧
    formE (frame x) (pathDeriv frame x) + star (formF (frame x) (pathDeriv frame x)) = 0

namespace ClosedCurve

variable {Γ : Subgroup SL2C} (K : ClosedCurve Γ)

/-- A point of the lift of the curve. -/
def point (x : ℝ) : Fin 3 → ℝ := K.frame x • origin

/-- **The length plus `i` times the torsion.** -/
def torsion : ℂ := 2 * ∫ x in (0 : ℝ)..1, formH (K.frame x) (pathDeriv K.frame x)

end ClosedCurve

/-- **A special singular frame field** on `ℍ³/Γ`, linear in the cusps. -/
structure FrameField (Γ : Subgroup SL2C) where
  /-- The number of curves of the link. -/
  r : ℕ
  /-- The curves. -/
  curve : Fin r → ClosedCurve Γ
  embedded : ∀ (j k : Fin r) (x y : ℝ), ∀ γ ∈ Γ, γ • (curve j).point x = (curve k).point y →
    j = k ∧ ∃ m : ℤ, y = x + m ∧ γ = (curve j).deck ^ m
  /-- The frame field. -/
  s : (Fin 3 → ℝ) → SL2C
  /-- The lift of the link. -/
  link : Set (Fin 3 → ℝ)
  mem_link : ∀ p, p ∈ link ↔ ∃ j x, ∃ γ ∈ Γ, p = γ • (curve j).point x
  base : ∀ p ∈ upperHalfSpace, s p • origin = p
  smooth : ∀ p ∈ upperHalfSpace \ link, ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C),
    IsOpen U ∧ p ∈ U ∧ SmoothOn β U ∧ ∀ q ∈ U, SameFrame (s q) (β q)
  equivariant : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace \ link, SameFrame (s (γ • p)) (γ * s p)
  /-- Near the link the frame turns once around it: in a smooth frame `β` that is tangent to the
  link, and a transverse coordinate `w`, it is `β` turned by the argument of `w`. -/
  singular : ∀ j x, ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C) (w : (Fin 3 → ℝ) → ℂ),
    IsOpen U ∧ (curve j).point x ∈ U ∧ SmoothOn β U ∧ ContDiffOn ℝ (⊤ : ℕ∞) w U ∧
    (∀ q ∈ U, β q • origin = q) ∧ (∀ q ∈ U, w q = 0 ↔ q ∈ link) ∧
    (∀ y, (curve j).point y ∈ U → SameFrame (β ((curve j).point y)) ((curve j).frame y)) ∧
    0 < (star (deriv (fun t => w ((β ((curve j).point x) * boost₂ t) • origin)) 0) *
      deriv (fun t => w ((β ((curve j).point x) * boost₃ t) • origin)) 0).im ∧
    ∀ q ∈ U \ link, ∃ u : Circle, (u : ℂ) ^ 2 * ‖w q‖ = w q ∧ SameFrame (s q) (β q * rotation u)
  /-- If `g • ∞` is the fixed point of a parabolic element of `Γ`, the frame is linear in a
  horoball there. -/
  cusp : ∀ g : SL2C, (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ,
      SameFrame γ (g * slMk 1 b 0 1 (by simp) * g⁻¹)) →
    ∃ (T : ℝ) (u : Circle), ∀ (x y t : ℝ) (ht : 0 < t), T < t →
      g • ![x, y, t] ∉ link ∧ SameFrame (s (g • ![x, y, t])) (g * linearFrame x y t ht * rotation u)

/-- `κ` is the density of `s*(h ∧ e ∧ f)`. -/
def FrameField.IsDensity {Γ : Subgroup SL2C} (S : FrameField Γ) (κ : (Fin 3 → ℝ) → ℂ) : Prop :=
  ∀ p ∈ upperHalfSpace \ S.link, ∀ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C),
    IsOpen U → p ∈ U → SmoothOn β U → (∀ q ∈ U, SameFrame (S.s q) (β q)) → κ p = density β p

/-- **The complex volume** given by a special singular frame field. -/
def IsComplexVolume (Γ : Subgroup SL2C) (V : ℂ) : Prop :=
  ∃ (S : FrameField Γ) (κ : (Fin 3 → ℝ) → ℂ) (D : Set (Fin 3 → ℝ)), S.IsDensity κ ∧
    D ⊆ upperHalfSpace ∧ IsFundamentalDomain Γ D hypVolume ∧ IntegrableOn κ D ∧
    V = Complex.I * (∫ p in D, κ p) - Real.pi / 2 * ∑ j, (S.curve j).torsion

/-- **`x` is a value of the Chern–Simons invariant** `CS(ℍ³/Γ)`, in the normalisation in which it is
defined modulo `π²`. -/
def IsChernSimons (Γ : Subgroup SL2C) (x : ℝ) : Prop := ∃ V, IsComplexVolume Γ V ∧ x = V.im

end

end QOU.HyperbolicVolume.Neumann
