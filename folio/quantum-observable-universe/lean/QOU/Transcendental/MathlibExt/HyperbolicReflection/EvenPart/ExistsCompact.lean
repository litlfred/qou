import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContinuous
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsMemOr

/-!
# Eigenfunctions with a character, and the reflection group of a triangle

Archimedean step: T3 `IsEvenPart.exists_compact`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

variable {h} {Γ : Subgroup SL(2, ℝ)} {b : B} (hΓ : IsEvenPart h Γ b)
include hΓ

/-- A subgroup of finite index is cocompact if the chamber is compact. -/
theorem IsEvenPart.exists_compact [Finite B] {o : ℍ} (ho : ∀ i, 0 < wall (n i) o)
    (hT : IsCompact (chamber fun i => wall (n i))) {Λ : Subgroup SL(2, ℝ)}
    (hfin : (Λ.subgroupOf Γ).FiniteIndex) :
    ∃ K : Set ℍ, IsCompact K ∧ ∀ z, ∃ g ∈ Λ, g • z ∈ K := by
  letI := h.action
  have h1 := h.isReflectionAction
  have hcont : ∀ g : SL(2, ℝ), Continuous fun z : ℍ => g • z := fun g =>
    (isometry_smul ℍ g).continuous
  have hr : Continuous (h.r b) :=
    (Isometry.of_dist_eq (dist_smul _ (refl_abs (n b) (h.self b)))).continuous
  set T := chamber fun i => wall (n i) with hTdef
  let Q := Γ ⧸ Λ.subgroupOf Γ
  have : Finite Q := Subgroup.finite_quotient_of_finiteIndex
  let K₀ : Set ℍ := T ∪ h.r b '' T
  have hK₀ : IsCompact K₀ := hT.union (hT.image hr)
  refine ⟨⋃ q : Q, (fun z => ((q.out : Γ) : SL(2, ℝ))⁻¹ • z) '' K₀,
    isCompact_iUnion fun q => hK₀.image (hcont _), fun z => ?_⟩
  obtain ⟨w, hw⟩ := h1.exists_smul_mem ho z
  -- `z = γ k` with `γ ∈ Γ` and `k ∈ K₀`
  have h2 : ∃ g ∈ Γ, ∃ k ∈ K₀, z = g • k := by
    obtain ⟨g, hg, h3 | h3⟩ := hΓ.exists_mem_or w⁻¹
    · exact ⟨g, hg, w • z, Or.inl hw, by rw [← h3, inv_smul_smul]⟩
    · exact ⟨g, hg, h.r b (w • z), Or.inr ⟨_, hw, rfl⟩, by rw [← h3, inv_smul_smul]⟩
  obtain ⟨g, hg, k, hk, rfl⟩ := h2
  let g' : Γ := ⟨g, hg⟩⁻¹
  have h3 : ((QuotientGroup.mk g' : Q).out)⁻¹ * g' ∈ Λ.subgroupOf Γ := by
    rw [← QuotientGroup.eq]; exact Quotient.out_eq _
  rw [Subgroup.mem_subgroupOf] at h3
  refine ⟨_, h3, Set.mem_iUnion.2 ⟨QuotientGroup.mk g', k, hk, ?_⟩⟩
  simp only [Subgroup.coe_mul, Subgroup.coe_inv, g', MulAction.mul_smul, inv_smul_smul]

end MathlibExt.UpperHalfPlaneWall
