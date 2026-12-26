/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmMinor
import MathlibExt.DetOneAddMinors

/-!
# A finite section of the Fredholm series is the determinant of a compression

For a Hilbert basis `b`, an operator `X` and a finite index set `F`, the compression
`fredholmCompression b X F` is the endomorphism of `EuclideanSpace 𝕜 F` with entries
`⟪bᵢ, X bⱼ⟫` (`i, j ∈ F`). Then

`∑_{S ⊆ F} fredholmMinor b X S = det (1 + fredholmCompression b X F)`
(`sum_powerset_fredholmMinor_eq_det`).

The right side is a sum of principal minors over the subsets of `F` seen as a type
(`Module.Basis.det_one_add_eq_sum_minor`); a subset of that type is a subset of `F`, and its minor
is the same determinant with relabelled indices (`Module.Basis.pi_basisFun_det_relabel`). With
`fredholmDet_sections_convergesTo`, the Fredholm determinant is the limit of the finite-dimensional
determinants `det (1 + Xₙ)`, which is how multiplicativity passes to the limit.

Archimedean step: T3 sum_powerset_fredholmMinor_eq_det

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

/-- The compression of `X` to the finite index set `F`: the endomorphism of `EuclideanSpace 𝕜 F`
with entries `⟪bᵢ, X bⱼ⟫`, `i, j ∈ F`. -/
noncomputable def fredholmCompression (b : HilbertBasis ι 𝕜 E) (X : E →L[𝕜] E) (F : Finset ι) :
    EuclideanSpace 𝕜 F →ₗ[𝕜] EuclideanSpace 𝕜 F :=
  (EuclideanSpace.basisFun F 𝕜).toBasis.constr 𝕜 fun j => WithLp.toLp 2 fun i => ⟪b i, X (b j)⟫_𝕜

theorem sum_powerset_fredholmMinor_eq_det (b : HilbertBasis ι 𝕜 E) (X : E →L[𝕜] E)
    (F : Finset ι) :
    ∑ S ∈ F.powerset, fredholmMinor b X S = LinearMap.det (1 + fredholmCompression b X F) := by
  set e := (EuclideanSpace.basisFun F 𝕜).toBasis
  have hr : ∀ (j i : F), e.repr (fredholmCompression b X F (e j)) i = ⟪b i, X (b j)⟫_𝕜 :=
    fun j i => by
      show e.repr ((e.constr 𝕜 _) (e j)) i = _
      rw [Module.Basis.constr_basis]
      simp [e]
  rw [Module.Basis.det_one_add_eq_sum_minor e]
  simp only [hr]
  have hmin : ∀ S : Finset ι, fredholmMinor b X S =
      (Pi.basisFun 𝕜 S).det fun j i => ⟪b i, X (b j)⟫_𝕜 := fun S => by
    simp only [fredholmMinor, EuclideanSpace.basisFun_toBasis, PiLp.basisFun_eq_pi_basisFun,
      Module.Basis.det_map]
    rfl
  simp only [hmin]
  symm
  refine Finset.sum_bij' (fun S' _ => S'.map (Function.Embedding.subtype _))
    (fun S _ => S.subtype (· ∈ F)) (fun S' _ => ?_) (fun S hS => Finset.mem_univ _)
    (fun S' _ => ?_) (fun S hS => ?_) (fun S' _ => ?_)
  · exact Finset.mem_powerset.mpr fun x hx => by
      obtain ⟨y, _, rfl⟩ := Finset.mem_map.mp hx; exact y.2
  · ext x; simp
  · ext x
    simp only [Finset.mem_map, Finset.mem_subtype, Function.Embedding.coe_subtype]
    constructor
    · rintro ⟨y, hy, rfl⟩; exact hy
    · intro hx; exact ⟨⟨x, Finset.mem_powerset.mp hS hx⟩, hx, rfl⟩
  · -- relabel the minor
    set S := S'.map (Function.Embedding.subtype (· ∈ F))
    have hmem : ∀ x : S', (x.1 : ι) ∈ S := fun x => Finset.mem_map_of_mem _ x.2
    let σ : S' ≃ S := Equiv.ofBijective (fun x => ⟨x.1, hmem x⟩) ⟨fun x y h => by
      apply Subtype.ext; apply Subtype.ext; simpa using congrArg Subtype.val h, fun y => by
      obtain ⟨z, hz, hzy⟩ := Finset.mem_map.mp y.2
      exact ⟨⟨z, hz⟩, Subtype.ext (by simpa using hzy)⟩⟩
    have hσ : ∀ y : S, ((σ.symm y : S') : ι) = y := fun y => by
      exact congrArg Subtype.val (σ.apply_symm_apply y)
    rw [← Module.Basis.pi_basisFun_det_relabel σ]
    congr 1
    funext j' i'
    rw [hσ, hσ]

end MathlibExt
