import QOU.Transcendental.MathlibExt.LinkVolume.IdealLowerBound
import QOU.Core.HyperbolicVolume.BorromeanRep
import QOU.Transcendental.HyperbolicVolume.Gaussian.IVolOfGood
import QOU.Transcendental.HyperbolicVolume.Gaussian.PtSmul

/-!
# The simplicial volume of the Borromean block is at least `8 G / v₃`

Archimedean step: T3 borromean_le_linkVol

The nucleon block is the braid `(σ₀ σ₁⁻¹)³`, whose closure is the Borromean rings. The vectors of
`ParabolicColours` give a parabolic representation of its group over the Gaussian integers. The 24
ideal tetrahedra at the crossings have total signed volume `8 G`, with `G` Catalan's constant: this
is the hyperbolic volume of the complement of the Borromean rings. So `8 G ≤ v₃ · linkVol`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks MathlibExt.CrossingChains
  QOU.HyperbolicVolume MathlibExt.GateChains
open BlochWignerLobachevsky IdealTetrahedronConcavity QOU.Archimedean.FiveTermProof
open ClausenFunctionMathlibFiller (Catalan_constant)

/-- The Borromean block: the braid `(σ₀ σ₁⁻¹)³` on three strands. -/
def borromean : Block := ⟨2, borWord, borWord_valid⟩

/-- **The Borromean block.** For the parabolic representation over `ℤ[i]`, the sum of the signed volumes
of the ideal tetrahedra at the crossings is `8 G`, and so `8 G ≤ v₃ · linkVol`. The map `f` places the
meridians at infinity. -/
theorem borromean_le_linkVol (ρ : LinkGroup borromean.N borromean.w →* SL2)
    (hx : ∀ k, ρ (x borromean.N borromean.w k) = toSL (par (borVec k))) :
    ∃ f : (mer borromean.N borromean.w).Pts → Option ℂ, (∀ g y, f (g • y) = smulB (ρ g) (f y)) ∧
      (∀ y, smulB (ρ y.1) (f y) = f y) ∧ repVol borromean f = 8 * Catalan_constant ∧
        8 * Catalan_constant ≤ blochD ωReg * linkVol borromean := by
  letI : MulAction SL2 (Option ℂ) :=
    { smul := smulB, one_smul := smulB_one, mul_smul := smulB_mul }
  have hpar : ∀ k, (Mat2.e00 (ent (ρ (x borromean.N borromean.w k)))
        + Mat2.e11 (ent (ρ (x borromean.N borromean.w k)))) ^ 2 = 4 ∧
      ¬ (Mat2.e01 (ent (ρ (x borromean.N borromean.w k))) = 0 ∧
        Mat2.e10 (ent (ρ (x borromean.N borromean.w k))) = 0) := by
    intro k
    rw [hx]
    simp only [toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE, e00_ofE, e01_ofE,
      e11_ofE, par, GaussianInt.toComplex_eq_zero]
    refine ⟨?_, fun h => borVec_ne k (Vec.ext (mul_self_eq_zero.1 h.1)
      (mul_self_eq_zero.1 (neg_eq_zero.1 h.2)))⟩
    rw [← map_add, show (1 - (borVec k).a * (borVec k).b + (1 + (borVec k).a * (borVec k).b))
      = (2 : GaussianInt) by ring, map_ofNat]
    norm_num
  obtain ⟨f, ⟨hf, heq, hle⟩, -⟩ := repVol_le_linkVol borromean ρ hpar
  -- the two colourings have the same picture
  have hsame : ∀ k, Same ρ toSL f pt (fun v => v ≠ ⟨0, 0⟩) (col borromean.N borromean.w k)
      (borVec k) := by
    intro k
    refine ⟨?_, hx k, borVec_ne k⟩
    have h1 : smulB (toSL (par (borVec k))) (pt (borVec k)) = pt (borVec k) := by
      rw [← pt_smul _ (borVec_ne k)]
      exact congrArg pt (Colours.μ_fix (G := SLtwo GaussianInt) (borVec k))
    have h2 := hf (col borromean.N borromean.w k)
    rw [show (col borromean.N borromean.w k).1 = x borromean.N borromean.w k from rfl, hx] at h2
    rw [← hx] at h1 h2
    exact (existsUnique_smulB_eq_self _ (hpar k).1 (hpar k).2).unique h2 h1
  have hpush := push_vol_eq (R := ℝ) (H := SL2) (V := fun v => v ≠ (⟨0, 0⟩ : Vec GaussianInt))
    (ρ := ρ) (ρ' := toSL) (f := f) (f' := pt) heq
    (fun g v hv => ⟨smul_ne_zero g hv, pt_smul g hv⟩) (hsame 0).1 (hsame 0).1 (borVec_ne 0)
    borWord hsame
  have hF : ∀ {Y : Type} (h : Y → Option ℂ) (c : OrbitChains.C ℝ Y 4),
      Finsupp.linearCombination ℝ (fun s : Fin 4 → Y => iVol (h ∘ s)) c
        = Finsupp.linearCombination ℝ iVol (OrbitChains.push ℝ h 4 c) := by
    intro Y h c
    rw [OrbitChains.push, Finsupp.lmapDomain_apply, Finsupp.linearCombination_mapDomain]; rfl
  have hval : repVol borromean f = 8 * Catalan_constant := by
    rw [repVol, hF, volChain]
    refine (congrArg _ hpush).trans ?_
    rw [← hF, pairing_vol]
    have hne : ∀ t ∈ cells (SLtwo GaussianInt) (borVec 0) (borVec 0) borVec borWord,
        t.2.2.1 ≠ ⟨0, 0⟩ ∧ t.2.2.2.1 ≠ ⟨0, 0⟩ ∧ t.2.2.2.2 ≠ ⟨0, 0⟩ := by decide +kernel
    rw [List.map_congr_left (g := fun t => ((t.1 * chi t.2.2.1 t.2.2.2.1 t.2.2.2.2 : ℤ) : ℝ)
      * Catalan_constant) fun t ht => ?_]
    · rw [List.sum_map_mul_right]
      congr 1
      have := congrArg (Int.cast : ℤ → ℝ) borromean_cells.2
      rw [Int.cast_list_sum, List.map_map] at this
      exact this.trans (by norm_num)
    · obtain ⟨h1, h2, h3⟩ := hne t ht
      have := iVol_of_good (borromean_cells.1 t ht) h1 h2 h3
      have e : pt ∘ ![t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2]
          = ![pt t.2.1, pt t.2.2.1, pt t.2.2.2.1, pt t.2.2.2.2] := by
        funext j; fin_cases j <;> rfl
      rw [e, this]; push_cast; ring
  exact ⟨f, heq, hf, hval, (hval.symm.le.trans (le_abs_self _)).trans hle⟩

end MathlibExt.LinkVolume
