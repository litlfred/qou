import MathlibExt.DGBimodule.ReesAuslander
import MathlibExt.DGBimodule.ResolutionOne

/-!
# Rigid dualizing complexes and the Rees algebra

`specialize_isRigidDualizing`: if `X` is a rigid dualizing complex over the Rees algebra of a connected filtration, then
`(X at t = 1)[-1]` is a rigid dualizing complex over the filtered algebra (Yekutieli–Zhang, proof of Theorem 6.2).
-/

set_option autoImplicit false

open MulOpposite

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A}

/-- The Rees algebra of a connected filtration is connected. -/
theorem IsConnected.rees (h : Φ.IsConnected) : IsConn Φ.reesGr where
  graded := rees_graded
  nonneg _ hn := reesGr_neg hn
  zero b hb := by
    obtain ⟨a, rfl⟩ := mem_reesGr_iff (n := 0).1 hb
    obtain ⟨r, hr⟩ := h.zero a.1 a.2
    refine ⟨r, ext_cf fun m => ?_⟩
    rw [cf_mon, Algebra.algebraMap_eq_smul_one, cf_smul, cf, map_one, Polynomial.coeff_one, hr, Algebra.algebraMap_eq_smul_one]
    split_ifs <;> first | rfl | omega | exact (smul_zero r).symm
  injective a b hab := h.injective (by
    have := congrArg (Φ.evalAt 1) hab
    rwa [AlgHom.commutes, AlgHom.commutes] at this)

/-- The opposite of the Rees algebra. -/
theorem IsConnected.rees_op (h : Φ.IsConnected) : IsConn (opGr Φ.reesGr) where
  graded := (rees_pointOne h.exhaustive).op.graded
  nonneg := (rees_pointOne h.exhaustive).op.nonneg
  zero b hb := by
    obtain ⟨r, hr⟩ := h.rees.zero (unop b) hb
    exact ⟨r, unop_injective hr⟩
  injective a b hab := h.rees.injective (congrArg unop hab)

theorem IsConnected.rees_projective (h : Φ.IsConnected) (n : ℤ) : Module.Projective R (Φ.reesGr n) := by
  obtain ⟨n, rfl⟩ | hn := (le_or_gt 0 n).imp_left Int.eq_ofNat_of_zero_le
  · haveI := h.projective n
    refine Module.Projective.of_equiv (LinearEquiv.ofBijective
      ((Φ.monₗ n).codRestrict (Φ.reesGr n) fun a => mem_reesGr_iff.2 ⟨a, rfl⟩) ⟨fun a b hab => ?_, fun x => ?_⟩)
    · have h1 : Φ.mon n a = Φ.mon n b := congrArg Subtype.val hab
      have h2 := congrArg (fun x => Φ.cf x n) h1
      simp only [cf_mon, if_true] at h2
      exact Subtype.ext h2
    · obtain ⟨a, ha⟩ := mem_reesGr_iff.1 x.2
      exact ⟨a, Subtype.ext ha.symm⟩
  · rw [reesGr_neg hn]; infer_instance

/-- **The complex `(X at t = 1)[-1]` is a rigid dualizing complex** if `X` is a rigid dualizing complex over the Rees
algebra. -/
theorem specialize_isRigidDualizing [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (h : Φ.IsConnected)
    {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) :
    IsRigidDualizing triv_graded (specialize h.exhaustive X) :=
  ⟨specialize_isDualizing h.exhaustive hX, atOne_isRigid (rees_pointOne h.exhaustive) h.rees h.rees_op h.rees_projective hX⟩

end MathlibExt.RigidDual.RingFiltration
