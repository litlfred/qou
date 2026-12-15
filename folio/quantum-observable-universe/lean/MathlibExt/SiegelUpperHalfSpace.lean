import Mathlib.RingTheory.Artinian.Module
import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# The Siegel upper half-space and the action of `Sp(2g)`, basis-free

Bean `qou-2eum`, step 1 (the Siegel upper half-space `𝔥_g` and the `Sp(2g)` action). Mathlib has
the symplectic group and the upper half-plane, but not `𝔥_g` for `g > 1`. This file builds it
ring-first and without coordinates (owner card 2026-12-15: restate over `Module.End`, not
`Matrix`). An element of `Sp(2g)` is a `2 × 2` block `[[A, B], [C, D]]` of endomorphisms of a
module `V`, and transpose and conjugate transpose are replaced by a bilinear form `s` and a
sesquilinear form `h` on `V`.

**Results.**
* `act`, `act_one`, `act_mul`: in any ring, `ω ↦ (Aω + B)(Cω + D)⁻¹` (with `Ring.inverse`) is
  trivial for the identity and satisfies `(M₁M₂)·ω = M₁·(M₂·ω)` where `C₂ω + D₂` is a unit.
* `IsSymplecticFor f M`: the block relations `AᵀC = CᵀA`, `BᵀD = DᵀB`, `AᵀD − CᵀB = 1`,
  `DᵀA − BᵀC = 1`, written with a form `f` in place of the transpose.
* `siegel_identity`: with `P = AΩ + B`, `N = CΩ + D`,
  `f(Px, Ny) − f(Nx, Py) = f(Ωx, y) − f(x, Ωy)`, for every `Ω`.
* `siegelSet s h ι`: `Ω` symmetric for `s` with `ι(h(Ωv, v) − h(v, Ωv)) > 0` for `v ≠ 0`; on
  `ℂᵍ` with the standard forms and `ι = i` this is `Ωᵀ = Ω`, `Im Ω > 0`.
* `denom_injective`, `act_mem`: blocks symplectic for both `s` and `h` (a real symplectic matrix)
  have `CΩ + D` invertible on `siegelSet s h ι` and map it to itself, for `V` Artinian (for
  instance finite-dimensional over a field).

Everything is algebraic: no limit, norm, real power or matrix. No `sorry`, no axiom.

-- Ref: C. L. Siegel, *Symplectic geometry*, Amer. J. Math. 65 (1943), §2.
-/

set_option autoImplicit false

namespace SiegelUpperHalfSpace

/-! ## Blocks and the fractional-linear action, in any ring -/

section Ring

variable {R : Type*} [Ring R]

/-- A `2 × 2` block operator `[[A, B], [C, D]]` with entries in a ring `R`. -/
@[ext]
structure Blocks (R : Type*) where
  A : R
  B : R
  C : R
  D : R

instance : One (Blocks R) := ⟨⟨1, 0, 0, 1⟩⟩

instance : Mul (Blocks R) :=
  ⟨fun M N => ⟨M.A * N.A + M.B * N.C, M.A * N.B + M.B * N.D,
    M.C * N.A + M.D * N.C, M.C * N.B + M.D * N.D⟩⟩

@[simp] theorem one_A : (1 : Blocks R).A = 1 := rfl
@[simp] theorem one_B : (1 : Blocks R).B = 0 := rfl
@[simp] theorem one_C : (1 : Blocks R).C = 0 := rfl
@[simp] theorem one_D : (1 : Blocks R).D = 1 := rfl
@[simp] theorem mul_A (M N : Blocks R) : (M * N).A = M.A * N.A + M.B * N.C := rfl
@[simp] theorem mul_B (M N : Blocks R) : (M * N).B = M.A * N.B + M.B * N.D := rfl
@[simp] theorem mul_C (M N : Blocks R) : (M * N).C = M.C * N.A + M.D * N.C := rfl
@[simp] theorem mul_D (M N : Blocks R) : (M * N).D = M.C * N.B + M.D * N.D := rfl

/-- The fractional-linear action `ω ↦ (Aω + B)(Cω + D)⁻¹`, with `Ring.inverse`. -/
noncomputable def act (M : Blocks R) (ω : R) : R :=
  (M.A * ω + M.B) * Ring.inverse (M.C * ω + M.D)

theorem act_one (ω : R) : act 1 ω = ω := by
  simp [act]

/-- `(X u⁻¹)⁻¹ = u X⁻¹` for a unit `u`, with `Ring.inverse` (both sides `0` off the units). -/
theorem inverse_mul_inv_unit (X : R) (u : Rˣ) :
    Ring.inverse (X * ↑u⁻¹) = ↑u * Ring.inverse X := by
  by_cases hX : IsUnit X
  · obtain ⟨v, rfl⟩ := hX
    rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, inv_inv,
      Units.val_mul]
  · have h : ¬ IsUnit (X * ↑u⁻¹) := fun h => hX (by simpa using h.mul u.isUnit)
    rw [Ring.inverse_non_unit _ h, Ring.inverse_non_unit _ hX, mul_zero]

/-- **The action is compatible with products**: `(M₁M₂)·ω = M₁·(M₂·ω)` wherever the denominator
`C₂ω + D₂` is a unit. -/
theorem act_mul (M₁ M₂ : Blocks R) (ω : R) (hN : IsUnit (M₂.C * ω + M₂.D)) :
    act (M₁ * M₂) ω = act M₁ (act M₂ ω) := by
  obtain ⟨u, hu⟩ := hN
  have h1 : (M₁ * M₂).A * ω + (M₁ * M₂).B = M₁.A * (M₂.A * ω + M₂.B) + M₁.B * ↑u := by
    rw [hu, mul_A, mul_B]; noncomm_ring
  have h2 : (M₁ * M₂).C * ω + (M₁ * M₂).D = M₁.C * (M₂.A * ω + M₂.B) + M₁.D * ↑u := by
    rw [hu, mul_C, mul_D]; noncomm_ring
  have e : ∀ X Z : R, X * ((M₂.A * ω + M₂.B) * Ring.inverse (M₂.C * ω + M₂.D)) + Z =
      (X * (M₂.A * ω + M₂.B) + Z * ↑u) * ↑u⁻¹ := fun X Z => by
    rw [← hu, Ring.inverse_unit, add_mul (X * (M₂.A * ω + M₂.B)), mul_assoc Z, Units.mul_inv,
      mul_one, mul_assoc]
  unfold act
  rw [e, e, inverse_mul_inv_unit, mul_assoc, ← mul_assoc (↑u⁻¹ : R), Units.inv_mul, one_mul,
    h1, h2]

end Ring

/-! ## The Siegel identity and the Siegel upper half-space, basis-free -/

section Module

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

/-- The symplectic block relations of `M = [[A, B], [C, D]]` relative to a form `f`
(`MᵀJM = J` written with `f` in place of the standard pairing): `f(Ax, Cy) = f(Cx, Ay)`,
`f(Bx, Dy) = f(Dx, By)`, `f(Ax, Dy) − f(Cx, By) = f(x, y)`, `f(Dx, Ay) − f(Bx, Cy) = f(x, y)`.
For `f` bilinear this is `AᵀC = CᵀA`, `BᵀD = DᵀB`, `AᵀD − CᵀB = 1`, `DᵀA − BᵀC = 1`. -/
structure IsSymplecticFor {σ : K →+* K} (f : V →ₛₗ[σ] V →ₗ[K] K)
    (M : Blocks (Module.End K V)) : Prop where
  ac : ∀ x y, f (M.A x) (M.C y) = f (M.C x) (M.A y)
  bd : ∀ x y, f (M.B x) (M.D y) = f (M.D x) (M.B y)
  ad : ∀ x y, f (M.A x) (M.D y) - f (M.C x) (M.B y) = f x y
  da : ∀ x y, f (M.D x) (M.A y) - f (M.B x) (M.C y) = f x y

/-- **The Siegel identity.** With `P = AΩ + B` and `N = CΩ + D`,
`f(Px, Ny) − f(Nx, Py) = f(Ωx, y) − f(x, Ωy)` for every `Ω` and all `x, y`. -/
theorem siegel_identity {σ : K →+* K} {f : V →ₛₗ[σ] V →ₗ[K] K} {M : Blocks (Module.End K V)}
    (hM : IsSymplecticFor f M) (Ω : Module.End K V) (x y : V) :
    f ((M.A * Ω + M.B) x) ((M.C * Ω + M.D) y) - f ((M.C * Ω + M.D) x) ((M.A * Ω + M.B) y) =
      f (Ω x) y - f x (Ω y) := by
  simp only [LinearMap.add_apply, Module.End.mul_apply, map_add, LinearMap.add_apply]
  linear_combination hM.ac (Ω x) (Ω y) + hM.bd x y + hM.ad (Ω x) y - hM.da x (Ω y)

variable [StarRing K] [PartialOrder K]

/-- **The Siegel upper half-space** on `V`, relative to a bilinear form `s` (giving symmetry),
a sesquilinear form `h` and a square root `ι` of `−1`: the `Ω` symmetric for `s` with
`ι(h(Ωv, v) − h(v, Ωv)) > 0` for `v ≠ 0`. On `V = ℂᵍ` with `s(x, y) = xᵀy`, `h(x, y) = x̄ᵀy`
and `ι = i`, `ι(h(Ωv, v) − h(v, Ωv)) = 2 v̄ᵀ(Im Ω)v`: this is the usual `𝔥_g`. -/
def siegelSet (s : V →ₗ[K] V →ₗ[K] K) (h : V →ₗ⋆[K] V →ₗ[K] K) (ι : K) :
    Set (Module.End K V) :=
  {Ω | (∀ x y, s (Ω x) y = s x (Ω y)) ∧ ∀ v, v ≠ 0 → 0 < ι * (h (Ω v) v - h v (Ω v))}

variable {s : V →ₗ[K] V →ₗ[K] K} {h : V →ₗ⋆[K] V →ₗ[K] K} {ι : K}

/-- **The denominator `CΩ + D` is injective** on the Siegel upper half-space: if
`(CΩ + D)v = 0`, the Siegel identity at `(v, v)` makes `h(Ωv, v) − h(v, Ωv)` vanish. -/
theorem denom_injective {M : Blocks (Module.End K V)} (hh : IsSymplecticFor h M)
    {Ω : Module.End K V} (hΩ : Ω ∈ siegelSet s h ι) : Function.Injective (M.C * Ω + M.D) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro v hv
  by_contra hne
  have hpos := hΩ.2 v hne
  rw [← siegel_identity hh Ω v v, hv] at hpos
  simp at hpos

/-- **`Sp(2g)` acts on the Siegel upper half-space.** Blocks symplectic for both `s` and `h` (a
real symplectic matrix) map `siegelSet s h ι` to itself, with the denominator `CΩ + D` a unit,
whenever `V` is Artinian (for instance finite-dimensional over a field). -/
theorem act_mem [IsArtinian K V] {M : Blocks (Module.End K V)} (hs : IsSymplecticFor s M)
    (hh : IsSymplecticFor h M) {Ω : Module.End K V} (hΩ : Ω ∈ siegelSet s h ι) :
    IsUnit (M.C * Ω + M.D) ∧ act M Ω ∈ siegelSet s h ι := by
  set N := M.C * Ω + M.D with hN
  set P := M.A * Ω + M.B with hP
  have hinj : Function.Injective N := denom_injective hh hΩ
  have hbij := IsArtinian.bijective_of_injective_endomorphism N hinj
  have hU : IsUnit N := (Module.End.isUnit_iff N).2 hbij
  have key : ∀ u, act M Ω (N u) = P u := fun u => by
    rw [act, ← hN, ← hP, Module.End.mul_apply, ← Module.End.mul_apply (Ring.inverse N),
      Ring.inverse_mul_cancel N hU, Module.End.one_apply]
  refine ⟨hU, ?_, ?_⟩
  · intro x y
    obtain ⟨u, rfl⟩ := hbij.2 x
    obtain ⟨w, rfl⟩ := hbij.2 y
    rw [key, key]
    have := siegel_identity hs Ω u w
    rw [hΩ.1 u w, sub_self, sub_eq_zero] at this
    exact this
  · intro v hv
    obtain ⟨u, rfl⟩ := hbij.2 v
    have hu : u ≠ 0 := fun h0 => hv (by rw [h0, map_zero])
    rw [key, siegel_identity hh Ω u u]
    exact hΩ.2 u hu

end Module

end SiegelUpperHalfSpace
