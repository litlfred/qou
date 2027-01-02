import QOU.Transcendental.MassTheory.RootHalfTurn.TranspHomotopic

/-!
# `transp_shift`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Monodromy`,
where the overview is.

Archimedean step: T1 transp_shift
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The segment in the parameters from the base configuration to `p`. -/
noncomputable def seg (p : Near) : Path base p where
  toFun t := ⟨(1 - (t : ℝ)) • base.1 + (t : ℝ) • p.1,
    convex_near base.2 p.2 (by linarith [t.2.2]) t.2.1 (by ring)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  source' := by ext1; simp
  target' := by ext1; simp

/-- **Transport of the exchanged path.** -/
lemma transp_shift (p : Near) :
    (transp ρ κ c (((seg p).map continuous_shift).map continuous_cfgC) : A) =
      ρ (Equiv.swap 0 1)⁻¹ * (transp ρ κ c ((seg p).map continuous_cfgC) : A) *
        ρ (Equiv.swap 0 1) := by
  let l : ℝ → ℂ × ℂ × ℂ := fun t => (1 - t) • base.1 + t • p.1
  have hl : ContDiff ℝ 1 fun t => cfg (l t) := by
    have h1 : ContDiff ℝ 1 l := by fun_prop
    have h2 : ContDiff ℝ 1 fun x : ℂ × ℂ × ℂ => cfg x := by
      refine contDiff_pi.mpr fun i => ?_
      fin_cases i <;> simp [cfg] <;> fun_prop
    exact h2.comp h1
  have hd : ∀ t, HasDerivAt (fun t => cfg (l t)) (deriv (fun t => cfg (l t)) t) t := fun t =>
    (hl.differentiable (by norm_num) t).hasDerivAt
  have hdc : Continuous (deriv fun t => cfg (l t)) := hl.continuous_deriv le_rfl
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, cfg (l t) ∈ confSet 3 := fun t ht =>
    cfg_mem (convex_near base.2 p.2 (by linarith [ht.2]) ht.1 (by ring))
  have hfl := kzForm_isFlatOn (n := 3) ρ κ c
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_transportCoeff
    (fun t ht => (hfl.hasFDerivAt _ (hmem t ht)).continuousAt)
    hl.continuous.continuousOn hdc.continuousOn)
  have hU' : IsTransport (kzForm ρ κ c) (fun t => cfg (l t)) (deriv fun t => cfg (l t)) U := hU
  have e1 := transport_flatCocycle_eq (isOpen_confSet 3) hfl
    (fun t _ => (hd t).hasDerivWithinAt) hdc.continuousOn hU' ((seg p).map continuous_cfgC)
    fun t => rfl
  have hs : ∀ t, HasDerivAt (fun t => cfg (l t) ∘ Equiv.swap (0 : Fin 3) 1)
      (deriv (fun t => cfg (l t)) t ∘ Equiv.swap (0 : Fin 3) 1) t := fun t =>
    hasDerivAt_pi.mpr fun i => hasDerivAt_pi.mp (hd t) _
  have e2 := transport_flatCocycle_eq (isOpen_confSet 3) hfl
    (fun t _ => (hs t).hasDerivWithinAt)
    (continuous_pi fun i => (continuous_apply _).comp hdc).continuousOn
    (hU'.comp_perm (Equiv.swap (0 : Fin 3) 1)) (((seg p).map continuous_shift).map continuous_cfgC)
    fun t => cfg_add_pi _ _ _
  unfold transp
  rw [e1, e2]

end QOU.Mass.RootHalfTurn
