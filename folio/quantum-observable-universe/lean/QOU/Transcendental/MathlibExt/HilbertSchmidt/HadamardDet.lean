/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho

/-!
# Hadamard's inequality

For an orthonormal basis `e` of a finite-dimensional inner product space over `ℝ` or `ℂ` and any
family `v` of vectors indexed like `e` (any finite index type),

`‖det_e v‖ ≤ ∏ᵢ ‖vᵢ‖` (`norm_det_le_prod_norm`).

After indexing by `Fin n`, Gram–Schmidt applied to `v` gives an orthonormal basis `g` in which
`v` is triangular, so
`det_g v = ∏ᵢ ⟪gᵢ, vᵢ⟫`, and each factor is at most `‖vᵢ‖` by Cauchy–Schwarz. Changing from `g`
to `e` multiplies the determinant by `det_e g`, which has norm one because both bases are
orthonormal. Mathlib has the real case for the volume form of an oriented space
(`Orientation.abs_volumeForm_apply_le`); this is the version over any `RCLike` field and any
orthonormal basis. It is the estimate that makes the Fredholm series converge.

Archimedean step: T3 norm_det_le_prod_norm

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [Fintype ι] [DecidableEq ι]

theorem norm_det_le_prod_norm (e : OrthonormalBasis ι 𝕜 E) (v : ι → E) :
    ‖e.toBasis.det v‖ ≤ ∏ i, ‖v i‖ := by
  -- reindex by `Fin n`, where Gram–Schmidt applies
  set σ := Fintype.equivFin ι
  set e' := e.reindex σ
  set w : Fin (Fintype.card ι) → E := v ∘ σ.symm
  have hre : e.toBasis.det v = e'.toBasis.det w := by
    rw [OrthonormalBasis.reindex_toBasis, Module.Basis.det_reindex]
    congr 1; funext i; simp [w]
  have hprod : ∏ i, ‖v i‖ = ∏ k, ‖w k‖ :=
    (Fintype.prod_equiv σ _ _ fun i => by simp [w]).trans rfl
  rw [hre, hprod]
  haveI : FiniteDimensional 𝕜 E := FiniteDimensional.of_fintype_basis e'.toBasis
  have h : Module.finrank 𝕜 E = Fintype.card (Fin (Fintype.card ι)) :=
    Module.finrank_eq_card_basis e'.toBasis
  set g := InnerProductSpace.gramSchmidtOrthonormalBasis h w
  have hsplit : e'.toBasis.det w = e'.toBasis.det g * g.toBasis.det w := by
    conv_lhs => rw [AlternatingMap.eq_smul_basis_det g.toBasis e'.toBasis.det]
    simp [OrthonormalBasis.coe_toBasis]
  rw [hsplit, norm_mul, OrthonormalBasis.det_to_matrix_orthonormalBasis, one_mul,
    InnerProductSpace.gramSchmidtOrthonormalBasis_det, norm_prod]
  refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun k _ => ?_
  calc ‖⟪g k, w k⟫_𝕜‖ ≤ ‖g k‖ * ‖w k‖ := norm_inner_le_norm _ _
    _ = ‖w k‖ := by rw [g.orthonormal.1 k, one_mul]

end MathlibExt
