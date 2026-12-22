import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# A rotational Beltrami field is a Reeb field

The dictionary step of `prop:reeb-turing-completeness-classical` (Etnyre and Ghrist), as algebra.
`C` is the ring of functions, `V` the module of vector fields, `g` the metric and `μ` the volume
form. The curl of `X` is defined by `d (g X ·) = μ (curl X, ·, ·)`; only this relation is used, so
the exterior derivative enters as the 2-form `dα` it produces. If `curl X = f X` with `f` and the
squared length `g X X` invertible, then `α = g X ·` has `X / g X X` as its Reeb field, and
`α ∧ dα` is an invertible multiple of the volume on frames that contain `X`.

The hypothesis `curl X = f X` with `f` invertible is needed: it is what makes `α` a contact form.
-/

namespace QOU.InformationTheory

variable {C V : Type*} [CommRing C] [AddCommGroup V] [Module C V]

/-- `X` is a rotational Beltrami field for `(g, μ)`: `dα` is the 2-form `d (g X ·)`, the curl of `X`
is `f X`, and both `f` and the squared length `h` are units. -/
structure IsRotationalBeltrami (g : V →ₗ[C] V →ₗ[C] C) (μ : V [⋀^Fin 3]→ₗ[C] C)
    (dα : V → V → C) (X : V) (f h : Cˣ) : Prop where
  /-- `d (g X ·) = μ (curl X, ·, ·)` with `curl X = f X`. -/
  curl_eq : ∀ v w, dα v w = μ ![(f : C) • X, v, w]
  /-- `h` is the squared length of `X`. -/
  length_eq : g X X = h

variable {g : V →ₗ[C] V →ₗ[C] C} {μ : V [⋀^Fin 3]→ₗ[C] C} {dα : V → V → C} {X : V} {f h : Cˣ}

/-- The Reeb conditions `α R = 1` and `dα (R, ·) = 0` hold for `R = X / g X X`. -/
theorem IsRotationalBeltrami.reeb (H : IsRotationalBeltrami g μ dα X f h) :
    g X (((h⁻¹ : Cˣ) : C) • X) = 1 ∧ ∀ v, dα (((h⁻¹ : Cˣ) : C) • X) v = 0 := by
  refine ⟨by rw [map_smul, H.length_eq, smul_eq_mul, Units.inv_mul], fun v => ?_⟩
  rw [H.curl_eq]
  have key : ∀ c₁ c₂ : C, μ ![c₁ • c₂ • X, X, v] = 0 := fun c₁ c₂ => by
    have h₁ := μ.map_vecCons_smul ![X, v] c₁ (c₂ • X)
    have h₂ := μ.map_vecCons_smul ![X, v] c₂ X
    have h₀ : μ ![X, X, v] = 0 := μ.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    rw [h₁, h₂, h₀, smul_zero, smul_zero]
  have h₁ := μ.map_vecCons_smul ![((h⁻¹ : Cˣ) : C) • X, v] (f : C) X
  have h₂ : ![X, ((h⁻¹ : Cˣ) : C) • X, v] = ![((h⁻¹ : Cˣ) : C) • X, X, v] ∘ Equiv.swap 0 1 := by
    funext i; fin_cases i <;> rfl
  have h₃ := key ((h⁻¹ : Cˣ) : C) 1
  rw [one_smul] at h₃
  rw [h₁, h₂, μ.map_swap _ (by decide), h₃, neg_zero, smul_zero]

/-- `α ∧ dα`, evaluated by the shuffle formula. -/
def wedge (α : V → C) (β : V → V → C) (u v w : V) : C :=
  α u * β v w - α v * β u w + α w * β u v

/-- **Contact condition.** On a frame that starts with `X`, `α ∧ dα` is the unit `h f` times the
volume, so `α` is a contact form where the volume form does not vanish. -/
theorem IsRotationalBeltrami.wedge_eq (H : IsRotationalBeltrami g μ dα X f h) (v w : V) :
    wedge (fun u => g X u) dα X v w = ((h * f : Cˣ) : C) * μ ![X, v, w] := by
  have h₀ : ∀ u, dα X u = 0 := fun u => by
    rw [H.curl_eq]
    have h₁ : μ ![(f : C) • X, X, u] = (f : C) • μ ![X, X, u] := μ.map_vecCons_smul _ _ _
    rw [h₁, μ.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide), smul_zero]
  have h₁ : μ ![(f : C) • X, v, w] = (f : C) • μ ![X, v, w] := μ.map_vecCons_smul _ _ _
  simp only [wedge, h₀, H.length_eq, H.curl_eq v w, h₁, smul_eq_mul, Units.val_mul]
  ring

end QOU.InformationTheory
