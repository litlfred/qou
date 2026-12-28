/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Reading a photon on the plane

The two crossings of three strands act on the plane `R × R`, over a commutative ring with an invertible
`q` (`q * qi = 1`), and the photon acts as `γ = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹`. An operator `P` on the
plane reads the photon as `tr (γ P)`.

* `s₁_inv`, `braid_rel`, `hecke₀`: the operators satisfy the relations of the crossings.
* `unread_iff`: the readings taken together detect every photon that is not the empty one.
* `representative_matters`: the electron reads two conjugate forms of one crossing differently.
-/

namespace MathlibExt.HeckePlaneReading

open Module

variable {R : Type*} [CommRing R]

/-- The operator `(x, y) ↦ (a x + b y, c x + d y)` of the plane. -/
def op (a b c d : R) : End R (R × R) where
  toFun v := (a * v.1 + b * v.2, c * v.1 + d * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

@[simp] theorem op_apply (a b c d : R) (v : R × R) :
    op a b c d v = (a * v.1 + b * v.2, c * v.1 + d * v.2) := rfl

/-- The first crossing. -/
def s₀ (q qi : R) : End R (R × R) := op q 1 0 (-qi)

/-- The second crossing. -/
def s₁ (q qi : R) : End R (R × R) := op (-qi) 0 1 q

/-- The inverse of the second crossing. -/
def s₁inv (q qi : R) : End R (R × R) := op (-q) 0 1 qi

/-- The photon on the plane. -/
def photon (q qi φ₀ φ₁ φ₀₁ : R) : End R (R × R) :=
  1 + φ₀ • s₀ q qi + φ₁ • s₁ q qi + φ₀₁ • (s₀ q qi * s₁inv q qi)

/-- Two operators of the plane agree when they agree on the two basis vectors. -/
theorem ext_plane {f g : End R (R × R)} (h1 : f (1, 0) = g (1, 0)) (h2 : f (0, 1) = g (0, 1)) :
    f = g :=
  LinearMap.prod_ext (LinearMap.ext_ring (by simpa using h1)) (LinearMap.ext_ring (by simpa using h2))

theorem s₁_inv {q qi : R} (h : q * qi = 1) :
    s₁ q qi * s₁inv q qi = 1 ∧ s₁inv q qi * s₁ q qi = 1 := by
  constructor <;> refine ext_plane ?_ ?_ <;> ext <;> simp [s₁, s₁inv] <;> linear_combination h

theorem braid_rel {q qi : R} (h : q * qi = 1) :
    s₀ q qi * s₁ q qi * s₀ q qi = s₁ q qi * s₀ q qi * s₁ q qi := by
  refine ext_plane ?_ ?_ <;> ext <;> simp [s₀, s₁]
  · linear_combination (-(q + qi)) * h
  · linear_combination h
  · linear_combination (-1 : R) * h
  · linear_combination (q + qi) * h

theorem hecke₀ {q qi : R} (h : q * qi = 1) :
    s₀ q qi * s₀ q qi = (q - qi) • s₀ q qi + 1 := by
  refine ext_plane ?_ ?_ <;> ext <;> simp [s₀]
  · linear_combination h
  · ring
  · linear_combination h

/-- The reading of an operator `γ` by `P`. -/
noncomputable def reading (P γ : End R (R × R)) : R := LinearMap.trace R (R × R) (γ * P)

/-- The photon is the identity of the plane only when its three weights vanish. -/
theorem photon_eq_one_iff {q qi : R} (h : q * qi = 1) (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ = 1 ↔ φ₀ = 0 ∧ φ₁ = 0 ∧ φ₀₁ = 0 := by
  constructor
  · intro hp
    have e0 := LinearMap.congr_fun hp (1, 0)
    have e1 := LinearMap.congr_fun hp (0, 1)
    simp [photon, s₀, s₁, s₁inv, Prod.ext_iff] at e0 e1
    obtain ⟨-, e10⟩ := e0
    obtain ⟨e01, e11⟩ := e1
    have h3 : φ₀₁ = 0 := by
      linear_combination e11 + qi * e01 - q * e10 - φ₀₁ * h
    subst h3
    refine ⟨by linear_combination e01, by linear_combination e10, rfl⟩
  · rintro ⟨rfl, rfl, rfl⟩; simp [photon]

/-- Reading by the rank-one operator `f(·) v` evaluates `f` on `γ v`. -/
theorem reading_rankOne (γ : End R (R × R)) (f : Dual R (R × R)) (v : R × R) :
    reading (f.smulRight v) γ = f (γ v) := by
  have : γ * f.smulRight v = f.smulRight (γ v) := LinearMap.ext fun w => by simp
  rw [reading, this, LinearMap.trace_smulRight]

/-- **Every operator reads the photon like nothing exactly when its three weights vanish**
(`prop:photon-seen-by-some-reading`). -/
theorem unread_iff {q qi : R} (h : q * qi = 1) (φ₀ φ₁ φ₀₁ : R) :
    (∀ P, reading P (photon q qi φ₀ φ₁ φ₀₁) = reading P 1) ↔ φ₀ = 0 ∧ φ₁ = 0 ∧ φ₀₁ = 0 := by
  rw [← photon_eq_one_iff h]
  refine ⟨fun H => ?_, fun H P => by rw [H]⟩
  have key : ∀ v, photon q qi φ₀ φ₁ φ₀₁ v = (1 : End R (R × R)) v := fun v =>
    Prod.ext (by simpa [reading_rankOne] using H ((LinearMap.fst R R R).smulRight v))
      (by simpa [reading_rankOne] using H ((LinearMap.snd R R R).smulRight v))
  exact LinearMap.ext key

/-- The trace on the plane is the sum of the two diagonal coordinates. -/
theorem trace_plane (f : End R (R × R)) :
    LinearMap.trace R (R × R) f = (f (1, 0)).1 + (f (0, 1)).2 := by
  have h : f = (LinearMap.fst R R R).smulRight (f (1, 0)) + (LinearMap.snd R R R).smulRight (f (0, 1)) :=
    ext_plane (by simp) (by simp)
  conv_lhs => rw [h, map_add, LinearMap.trace_smulRight, LinearMap.trace_smulRight]
  rfl

/-- **The representative matters for a joined photon** (`ex:joined-photon-representative`). The
electron `Δ = σ₀ σ₁ σ₀` reads `σ₀` as `-1` and its conjugate `σ₁ σ₀ σ₁⁻¹` as `q² + q⁻²`. -/
theorem representative_matters {q qi : R} (h : q * qi = 1) :
    reading (s₀ q qi * s₁ q qi * s₀ q qi) (s₀ q qi) = -1 ∧
    reading (s₀ q qi * s₁ q qi * s₀ q qi) (s₁ q qi * s₀ q qi * s₁inv q qi) = q ^ 2 + qi ^ 2 := by
  constructor <;> simp only [reading, trace_plane, s₀, s₁, s₁inv, Module.End.mul_apply, op_apply]
  · linear_combination (-q ^ 2 - qi ^ 2 - 1) * h
  · linear_combination (-q ^ 3 * qi + 2 * q ^ 2 - q * qi ^ 3 + 3 * q * qi + 2 * qi ^ 2 - 1) * h

end MathlibExt.HeckePlaneReading
