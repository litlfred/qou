import MathlibExt.QAlien.Slopes
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable


/-!
# Weights of an operator with slopes, and intertwiners

A pair `(l, μ)` is a weight of an operator `G` that commutes with the slope projections if `l` is an
eigenvalue of `G` on the part of slope `μ`. The weights are the pairs which generate the weighted
spectrum of Ramis and Sauloy.

Archimedean step: T1 exists_weights
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E'] [FiniteDimensional ℂ E']

/-- `l` is an eigenvalue of `G` on the part of slope `μ`. -/
def IsWeight {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (σ : Slopes ℂ E) (G : E →L[ℂ] E)
    (l : ℂ) (μ : ℤ) : Prop := ∃ x : E, x ≠ 0 ∧ σ.P μ x = x ∧ G x = l • x

/-- A nonzero intertwiner `G' X = ρ X G` between two slope parts gives two weights with quotient
`ρ`. -/
theorem exists_weights (σ : Slopes ℂ E) (τ : Slopes ℂ E') {G : E →L[ℂ] E} {G' : E' →L[ℂ] E'}
    (hG : ∀ μ x, σ.P μ (G x) = G (σ.P μ x)) (hG' : ∀ μ x, τ.P μ (G' x) = G' (τ.P μ x)) {ρ : ℂ}
    (hρ : ρ ≠ 0) {μ ν : ℤ} {X : E →L[ℂ] E'} (hX : ∀ x, G' (X x) = ρ • X (G x)) {x : E}
    (hx : τ.P μ (X (σ.P ν x)) ≠ 0) :
    ∃ l l', IsWeight σ G l ν ∧ IsWeight τ G' l' μ ∧ l' = ρ * l := by
  let S : Submodule ℂ (E →L[ℂ] E') :=
    { carrier := {X | (∀ x, τ.P μ (X x) = X x) ∧ (∀ x, X (σ.P ν x) = X x) ∧
        ∀ x, G' (X x) = ρ • X (G x)}
      add_mem' := fun {X Y} h k => ⟨fun x => by simp [h.1, k.1], fun x => by simp [h.2.1, k.2.1],
        fun x => by simp [h.2.2, k.2.2]⟩
      zero_mem' := ⟨fun x => by simp, fun x => by simp, fun x => by simp⟩
      smul_mem' := fun a X h => ⟨fun x => by simp [h.1], fun x => by simp [h.2.1],
        fun x => by simp [h.2.2, smul_comm a ρ]⟩ }
  have hX0 : (τ.P μ).comp (X.comp (σ.P ν)) ∈ S := by
    refine ⟨fun x => ?_, fun x => ?_, fun x => ?_⟩
    · simp [Slopes.P_apply]
    · simp [Slopes.P_apply]
    · simp only [ContinuousLinearMap.comp_apply]
      rw [← hG', hX, map_smul, hG]
  let Λ : S →ₗ[ℂ] S :=
    { toFun := fun X => ⟨G'.comp X.1, fun x => by simp [hG', X.2.1], fun x => by simp [X.2.2.1],
        fun x => by simp [X.2.2.2]⟩
      map_add' := fun X Y => Subtype.ext (by ext; simp)
      map_smul' := fun a X => Subtype.ext (by ext; simp) }
  haveI : Nontrivial S := ⟨⟨_, hX0⟩, 0, fun h => hx (by
    have := DFunLike.congr_fun (congrArg Subtype.val h) x
    simpa using this)⟩
  obtain ⟨l', hl'⟩ := Module.End.exists_eigenvalue Λ
  obtain ⟨⟨Y, hY1, hY2, hY3⟩, hY⟩ := hl'.exists_hasEigenvector
  have hYn : Y ≠ 0 := fun h => hY.2 (Subtype.ext h)
  have hYe : ∀ x, G' (Y x) = l' • Y x := fun x =>
    DFunLike.congr_fun (congrArg Subtype.val hY.apply_eq_smul) x
  obtain ⟨y, hy⟩ : ∃ y, Y y ≠ 0 := by
    by_contra h
    push_neg at h
    exact hYn (ContinuousLinearMap.ext h)
  let F : Submodule ℂ E := LinearMap.range (σ.P ν : E →ₗ[ℂ] E)
  have hF : ∀ x ∈ F, σ.P ν x = x := by
    rintro _ ⟨x, rfl⟩
    exact (σ.P_apply ν ν x).trans (if_pos rfl)
  let N : F →ₗ[ℂ] F := (ρ • (G : E →ₗ[ℂ] E) - l' • LinearMap.id).restrict fun x hx =>
    ⟨ρ • G x - l' • x, by
      change σ.P ν (ρ • G x - l' • x) = ρ • G x - l' • x
      rw [map_sub, map_smul, map_smul, hG, hF x hx]⟩
  have hYN : ∀ x : F, Y (N x) = 0 := fun x => by
    change Y (ρ • G x - l' • (x : E)) = 0
    rw [map_sub, map_smul, map_smul, ← hY3, hYe, sub_self]
  have hN : ¬ Function.Injective N := fun hi => by
    obtain ⟨w, hw⟩ := LinearMap.injective_iff_surjective.1 hi ⟨σ.P ν y, y, rfl⟩
    refine hy ?_
    rw [← hY2, ← hYN w, hw]
  obtain ⟨x, hx1, hx2⟩ : ∃ x : F, N x = 0 ∧ x ≠ 0 := by
    by_contra h
    push_neg at h
    exact hN ((injective_iff_map_eq_zero N).2 h)
  have hx3 : ρ • G x = l' • (x : E) := sub_eq_zero.1 (congrArg Subtype.val hx1)
  refine ⟨ρ⁻¹ * l', l', ⟨x, fun h => hx2 (Subtype.ext h), hF x x.2, ?_⟩,
    ⟨Y y, hy, hY1 y, hYe y⟩, (mul_inv_cancel_left₀ hρ l').symm⟩
  rw [mul_smul, ← hx3, smul_smul, inv_mul_cancel₀ hρ, one_smul]

end MathlibExt.QAlien
