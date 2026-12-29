import QOU.Transcendental.HyperbolicVolume.Cusped.NormEqVolume
import QOU.Transcendental.MassTheory.CatalanConstantPos
import QOU.Transcendental.MathlibExt.LinkVolume.BorromeanBlock
import QOU.Transcendental.MathlibExt.LinkVolume.BorromeanCusps
import QOU.Transcendental.MathlibExt.LinkVolume.BorromeanFree

/-!
# The simplicial volume of the Borromean block

The simplicial volume of the closure of `(σ₀ σ₁⁻¹)³`, the Borromean rings, is `8 G / v₃`, with `G`
Catalan's constant and `v₃ = Cl₂(π/3)` the volume of the regular ideal tetrahedron.

**Why.** The group of the block acts on `ℍ³` through `SL₂(ℤ[i])`. The action is free, because it is
conjugate to the holonomy of the two ideal octahedra (`borromean_free`), and there are disjoint
horoballs at the cusps outside of which `ℍ³` is compact modulo the group (`borromean_cusp_system`).
So the norm of a relative cycle is the absolute value of its volume, divided by `v₃`
(`CuspSystem.isGLB_l1`, the theorem of Gromov and Thurston). The cycle of the crossings has volume
`8 G` (`borromean_le_linkVol`).

Archimedean step: T3 borromean_linkVol
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.CrossingChains QOU.HyperbolicVolume QOU.FluidDynamics

/-- **The simplicial volume of the Borromean block is `8 G / v₃`**, with `G` Catalan's constant and
`v₃ = Cl₂(π/3)`. -/
theorem borromean_linkVol : linkVol borromean =
    8 * ClausenFunctionMathlibFiller.Catalan_constant /
      ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  obtain ⟨ρ, hx, hr⟩ := exists_borromean_rep
  have hinj : Function.Injective ρ := rho_injective
    QOU.Archimedean.KnotComplementPoincare.borromeanHolonomyOver_injective_free.2.1 hx
  have hfree : ∀ γ y, smulH (toSL (ρ γ)) y = y → γ = 1 := borromean_free hx
  obtain ⟨f, heq, hf, hv, -⟩ := borromean_le_linkVol (toSL.comp ρ) fun k => congrArg toSL (hx k)
  obtain ⟨κ, hκ, hequi, ⟨A, hA, hAc⟩, h⟩ := borromean_cusp_system ρ hx hr f hf
  obtain ⟨hdisj, hfin⟩ := h hinj
  letI : MulAction (LinkGroup 2 borWord) H3 :=
    { smul := fun γ y => smulH (toSL (ρ γ)) y
      one_smul := fun y => by show smulH (toSL (ρ 1)) y = y; rw [map_one, map_one, smulH_one]
      mul_smul := fun a b y => by
        show smulH (toSL (ρ (a * b))) y = smulH (toSL (ρ a)) (smulH (toSL (ρ b)) y)
        rw [map_mul, map_mul, smulH_mul] }
  have hlog : ∀ c y, 0 < 2 * Bf (κ c • liftB (f c)) (hypVec y) := fun c y =>
    mul_pos two_pos (Bf_pos ((causal_liftB _).smul (hκ c).le)
      (smul_ne_zero (hκ c).ne' (liftB_ne_zero _)) (causal_hyp y) (by rw [Q_hyp]; exact one_pos))
  letI : MulAction (LinkGroup 2 borWord) (mer borromean.N borromean.w).Pts :=
    inferInstanceAs (MulAction (LinkGroup borromean.N borromean.w) (mer borromean.N borromean.w).Pts)
  have hC : CuspSystem (toSL.comp ρ) f κ :=
    { act := fun _ _ => rfl
      pos := hκ
      equi := hequi
      disj := fun c c' y h1 h2 => hdisj c c' y ((Real.log_neg_iff (hlog c y)).1 h1)
        ((Real.log_neg_iff (hlog c' y)).1 h2)
      thick := ⟨A, hA, fun y hy => hAc y fun c => (Real.log_nonneg_iff (hlog c y)).1 (hy c)⟩ }
  have hz : OrbitChains.d ℝ (mer 2 borWord).Pts 3 (volChain ℝ 2 borWord) ∈
      OrbitChains.rel ℝ (LinkGroup 2 borWord) (mer 2 borWord).Pts 3 :=
    Z_cycle borWord_valid (col_closed 2 borWord) _ _
  have key := hC.isGLB_l1 hfree hfin hz
  have e : linkVol borromean = sInf (GromovNorm.l1 '' {c : OrbitChains.C ℝ (mer 2 borWord).Pts 4 |
      c - volChain ℝ 2 borWord ∈ OrbitChains.bd ℝ (LinkGroup 2 borWord) (mer 2 borWord).Pts 4}) := by
    rw [linkVol, iInf, Set.image_eq_range]; rfl
  refine e.trans ((key.csInf_eq ⟨_, volChain ℝ 2 borWord, by
    change _ - _ ∈ OrbitChains.bd ℝ _ _ 4
    exact (sub_self (volChain ℝ 2 borWord)).symm ▸ Submodule.zero_mem _, rfl⟩).trans ?_)
  have hv' : Finsupp.linearCombination ℝ (fun s : Fin 4 → (mer 2 borWord).Pts => iVol (f ∘ s))
      (volChain ℝ 2 borWord) = 8 * ClausenFunctionMathlibFiller.Catalan_constant := hv
  exact congrArg (· / _) ((congrArg abs hv').trans
    (abs_of_pos (by linarith [catalan_constant_pos])))

end MathlibExt.LinkVolume
