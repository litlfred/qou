import QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.ODETransport.TransportFlatCocycleEq
import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportEqOfHomotopic
import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportTrans

/-!
# The KZ monodromy of a half turn of two points is a conjugate of the braid generator

Let `ρ : S₃ → A` be a representation and `ω = kzForm ρ κ c` the Knizhnik-Zamolodchikov form on
configurations of three points. `monodromy ρ κ c π γ = ρ(π) · T(γ)` is the action of a path `γ` of
configurations from `x` to `x ∘ π`, with `T(γ)` the parallel transport; on unordered configurations
such a path is a loop.

`monodromy_conj`: if the path is `cfg ∘ r` with `r` a path in the parameters from `p` to `p + πi`,
its monodromy is `g · θ(σ₀) · g⁻¹`, where `θ = kzBraidRep ρ κ c` is the KZ representation of `B₃`.
The unit `g` is the transport from the base configuration to the start of the path.

Archimedean step: T1 monodromy_conj
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The transport of the KZ form along a continuous path of configurations. -/
noncomputable def transp {x y : confSet 3} (γ : Path x y) : Aˣ :=
  ((flatCocycle (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)).transport γ).unop

/-- The monodromy of a path from `x` to `x ∘ π`. -/
noncomputable def monodromy (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) : A :=
  ρ π * (transp ρ κ c γ : A)

lemma transp_trans {x y z : confSet 3} (γ : Path x y) (δ : Path y z) :
    transp ρ κ c (γ.trans δ) = transp ρ κ c δ * transp ρ κ c γ := by
  unfold transp; rw [LocalCocycle.transport_trans, MulOpposite.unop_mul]

lemma transp_homotopic {x y : confSet 3} {γ δ : Path x y} (h : γ.Homotopic δ) :
    transp ρ κ c γ = transp ρ κ c δ := by
  unfold transp; rw [LocalCocycle.transport_eq_of_homotopic _ h]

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

/-- **The monodromy of a half turn of two points is a conjugate of `θ(σ₀)`.** -/
theorem monodromy_conj {p : Near} (r : Path p (shift p)) :
    ∃ g : Aˣ, monodromy ρ κ c (Equiv.swap 0 1) (r.map continuous_cfgC) =
      g * (kzBraidRep ρ κ c (σ (0 : Fin 2)) : A) * (g⁻¹ : Aˣ) := by
  set a := transp ρ κ c ((seg p).map continuous_cfgC)
  have hT : (transp ρ κ c ((turn base).map continuous_cfgC) : A) = genFund ρ κ c (0 : Fin 2) 1 :=
    transport_flatCocycle_eq (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)
      (fun t _ => (hasDerivAt_genPath (0 : Fin 2) t).hasDerivWithinAt)
      (continuous_genPath' (0 : Fin 2)).continuousOn (genFund_spec ρ κ c (0 : Fin 2))
      ((turn base).map continuous_cfgC) turn_base
  have h := congrArg Units.val (transp_homotopic ρ κ c (turn_homotopic r (seg p)))
  rw [transp_trans, transp_trans, Units.val_mul, Units.val_mul, transp_shift, hT] at h
  have hρ : ρ (Equiv.swap 0 1) * ρ (Equiv.swap 0 1)⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel, map_one]
  refine ⟨a, ?_⟩
  rw [Units.eq_mul_inv_iff_mul_eq, monodromy, mul_assoc, h, kzBraidRep_σ, ← mul_assoc, ← mul_assoc,
    ← mul_assoc, hρ, one_mul, mul_assoc]
  rfl

end QOU.Mass.RootHalfTurn
