import QOU.Core.EquivariantExtension
import QOU.Transcendental.HyperbolicVolume.Neumann.BumpMotion
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame

/-!
# A small motion of `ℍ³/Γ` in a ball

The motion `x ↦ x + b x • v` of a ball that is disjoint from its translates extends to a diffeomorphism `Φ` of `ℍ³` that commutes with `Γ`,
and `Φ p = A p • p` with a smooth map `A` to `SL(2, ℂ)`.

Archimedean step: T3 exists_motion
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The matrix of the motion near `p`, where `u x` is the image of a smooth map `x ↦ g x`. -/
theorem contDiffAt_motion_entry (k : SL2C) {u g : (Fin 3 → ℝ) → Fin 3 → ℝ} {p : Fin 3 → ℝ} (hu : ContDiffAt ℝ 2 u p) (hg : ContDiffAt ℝ 2 g p)
    (hup : u p ∈ upperHalfSpace) (hgp : g p ∈ upperHalfSpace) (i j : Fin 2) :
    ContDiffAt ℝ 2 (fun x => (k⁻¹ * (pointFrame (u x) * (pointFrame (g x))⁻¹) * k) i j) p := by
  have c2 : ∀ i k, ContDiffAt ℝ 2 (fun x => pointFrame (g x) i k) p := fun i k =>
    ContDiffAt.comp (g := fun x => pointFrame x i k) p (contDiffAt_pointFrame hgp i k) hg
  have c3 : ∀ i k, ContDiffAt ℝ 2 (fun x => pointFrame (u x) i k) p := fun i k =>
    ContDiffAt.comp (g := fun x => pointFrame x i k) p (contDiffAt_pointFrame hup i k) hu
  have c4 : ∀ i k, ContDiffAt ℝ 2 (fun x => (pointFrame (u x) * (pointFrame (g x))⁻¹) i k) p := contDiffAt_mul_entry c3 (contDiffAt_inv_entry c2)
  have c0 : ∀ (l : SL2C) (i j : Fin 2), ContDiffAt ℝ 2 (fun _ : Fin 3 → ℝ => l i j) p := fun _ _ _ => contDiffAt_const
  have c5 : ∀ i j, ContDiffAt ℝ 2 (fun x => (k⁻¹ * (pointFrame (u x) * (pointFrame (g x))⁻¹)) i j) p :=
    contDiffAt_mul_entry (f := fun _ => k⁻¹) (c0 k⁻¹) c4
  exact contDiffAt_mul_entry (g := fun _ => k) c5 (c0 k) i j

/-- **A small motion of `ℍ³/Γ` in a ball.** -/
theorem exists_motion {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) {q : Fin 3 → ℝ} {r ρ : ℝ}
    (hB : ball q r ⊆ upperHalfSpace) (hdis : ∀ γ : Γ, ∀ p ∈ ball q r, γ • p ∈ ball q r → γ = 1) (hρ : ρ < r) {b : (Fin 3 → ℝ) → ℝ}
    (hb : ContDiff ℝ 2 b) (hsupp : ∀ x, b x ≠ 0 → x ∈ closedBall q ρ) :
    ∃ ε > 0, ∀ v : Fin 3 → ℝ, ‖v‖ < ε → ∃ (A : (Fin 3 → ℝ) → SL2C) (Φ : OpenPartialHomeomorph (Fin 3 → ℝ) (Fin 3 → ℝ)),
      Φ.source = upperHalfSpace ∧ Φ.target = upperHalfSpace ∧ (∀ p ∈ upperHalfSpace, ∀ i j, ContDiffAt ℝ 2 (fun q => A q i j) p) ∧
      (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, A (γ • p) = γ * A p * γ⁻¹) ∧ (∀ p ∈ upperHalfSpace, Φ p = A p • p) ∧
      (∀ p ∈ upperHalfSpace, ContDiffAt ℝ 2 Φ p) ∧ (∀ p ∈ upperHalfSpace, 0 < (fderiv ℝ Φ p).det) ∧
      (∀ p, (∀ γ : Γ, γ • p ∉ closedBall q ρ) → A p = 1 ∧ Φ p = p) ∧ (∀ γ : Γ, ∀ p ∈ upperHalfSpace, Φ (γ • p) = γ • Φ p) ∧
      ∀ p ∈ ball q r, Φ p = p + b p • v := by
  obtain ⟨ε, hε, H⟩ := exists_bump_motion (hb.of_le (by norm_num)) hρ hsupp
  refine ⟨ε, hε, fun v hv => ?_⟩
  obtain ⟨F, hF, hFd, hFB⟩ := H v hv
  have hKB : closedBall q ρ ⊆ ball q r := closedBall_subset_ball hρ
  have hcont : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ContinuousAt (fun q => γ • q) p := fun γ p hp => (contDiffAt_smul γ hp).continuousAt
  have hFfix : ∀ p, p ∉ closedBall q ρ → F p = p := fun p hp => by
    rw [hF, by_contra fun h0 => hp (hsupp p h0), zero_smul, add_zero]
  have hFsfix : ∀ p, p ∉ closedBall q ρ → F.symm p = p := fun p hp => by
    have h1 := F.symm_apply_apply p
    rwa [hFfix p hp] at h1
  have hFsB : ∀ p ∈ ball q r, F.symm p ∈ ball q r := fun p hp => by
    by_cases h0 : F.symm p ∈ closedBall q ρ
    · exact hKB h0
    · have h1 := hFfix _ h0
      rw [F.apply_symm_apply] at h1
      rwa [← h1]
  have hFs : ContDiff ℝ 2 F := by
    rw [show (F : (Fin 3 → ℝ) → Fin 3 → ℝ) = fun x => x + b x • v from funext hF]
    exact contDiff_id.add (hb.smul contDiff_const)
  obtain ⟨G, g1, g2, g3⟩ := QOU.Core.exists_equivariant_extension (τ := fun (γ : Γ) (x : Fin 3 → ℝ) => γ • x) (fun γ δ x => mul_smul γ δ x) (fun x => one_smul Γ x)
    hdis (d := fun p => p) (f := F) (fun γ p => rfl) fun p _ hp => hFfix p hp
  obtain ⟨G', g1', g2', g3'⟩ := QOU.Core.exists_equivariant_extension (τ := fun (γ : Γ) (x : Fin 3 → ℝ) => γ • x) (fun γ δ x => mul_smul γ δ x) (fun x => one_smul Γ x)
    hdis (d := fun p => p) (f := F.symm) (fun γ p => rfl) fun p _ hp => hFsfix p hp
  let A₀ : (Fin 3 → ℝ) → SL2C := fun x => pointFrame (F x) * (pointFrame x)⁻¹
  obtain ⟨A, a1, a2, a3⟩ := QOU.Core.exists_equivariant_extension (τ := fun (γ : Γ) (x : SL2C) => (γ : SL2C) * x * (γ : SL2C)⁻¹)
    (fun γ δ x => by
      show ((γ : SL2C) * δ) * x * ((γ : SL2C) * δ)⁻¹ = (γ : SL2C) * ((δ : SL2C) * x * (δ : SL2C)⁻¹) * (γ : SL2C)⁻¹
      group) (fun x => by
      show (1 : SL2C) * x * (1 : SL2C)⁻¹ = x
      group)
    hdis (d := fun _ => 1) (f := A₀) (fun γ p => by group) fun p _ hp => by
      show pointFrame (F p) * (pointFrame p)⁻¹ = 1
      rw [hFfix p hp, mul_inv_cancel]
  -- the two cases
  have hcase : ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ ball q r ∧ ∀ᶠ x in 𝓝 p, γ • x ∈ ball q r) ∨
      ((∀ γ : Γ, γ • p ∉ closedBall q ρ) ∧ ∀ᶠ x in 𝓝 p, ∀ γ : Γ, γ • x ∉ closedBall q ρ) := fun p hp => by
    by_cases h1 : ∃ γ : Γ, γ • p ∈ ball q r
    · obtain ⟨γ, hγ⟩ := h1
      exact .inl ⟨γ, hγ, (hcont γ p hp).preimage_mem_nhds (isOpen_ball.mem_nhds hγ)⟩
    · have h2 : ∀ γ : Γ, γ • p ∉ closedBall q ρ := fun γ hγ => h1 ⟨γ, hKB hγ⟩
      exact .inr ⟨h2, eventually_smul_notMem h (isCompact_closedBall q ρ) (hKB.trans hB) hp h2⟩
  have hG : ∀ γ : Γ, ∀ p, γ • p ∈ ball q r → G p = γ⁻¹ • F (γ • p) := fun γ p hp => by
    rw [← g2 _ hp, g1, inv_smul_smul]
  have hG' : ∀ γ : Γ, ∀ p, γ • p ∈ ball q r → G' p = γ⁻¹ • F.symm (γ • p) := fun γ p hp => by
    rw [← g2' _ hp, g1', inv_smul_smul]
  have hA : ∀ γ : Γ, ∀ p, γ • p ∈ ball q r → A p = (γ : SL2C)⁻¹ * A₀ (γ • p) * γ := fun γ p hp => by
    rw [← a2 _ hp, a1]; group
  have hGU : ∀ p ∈ upperHalfSpace, G p ∈ upperHalfSpace := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, -⟩ | ⟨h1, -⟩
    · rw [hG γ p hγ, smul_mem_upperHalfSpace]; exact hB (hFB _ hγ)
    · rwa [g3 p h1]
  have hGU' : ∀ p ∈ upperHalfSpace, G' p ∈ upperHalfSpace := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, -⟩ | ⟨h1, -⟩
    · rw [hG' γ p hγ, smul_mem_upperHalfSpace]; exact hB (hFsB _ hγ)
    · rwa [g3' p h1]
  have hl : ∀ p ∈ upperHalfSpace, G' (G p) = p := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, -⟩ | ⟨h1, -⟩
    · rw [hG γ p hγ, g1', g2' _ (hFB _ hγ), F.symm_apply_apply, inv_smul_smul]
    · rw [g3 p h1, g3' p h1]
  have hr : ∀ p ∈ upperHalfSpace, G (G' p) = p := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, -⟩ | ⟨h1, -⟩
    · rw [hG' γ p hγ, g1, g2 _ (hFsB _ hγ), F.apply_symm_apply, inv_smul_smul]
    · rw [g3' p h1, g3 p h1]
  have hGs : ∀ p ∈ upperHalfSpace, ContDiffAt ℝ 2 G p ∧ 0 < (fderiv ℝ G p).det := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, h1⟩ | ⟨-, h1⟩
    · have e : G =ᶠ[𝓝 p] fun x => γ⁻¹ • F (γ • x) := h1.mono fun x hx => hG γ x hx
      have c1 := contDiffAt_smul γ hp
      have c2 : ContDiffAt ℝ 2 F (γ • p) := hFs.contDiffAt
      have hU := hB (hFB _ hγ)
      have c3 := contDiffAt_smul γ⁻¹ hU
      have c4 : ContDiffAt ℝ 2 (fun x => F (γ • x)) p := c2.comp p c1
      refine ⟨(ContDiffAt.comp (g := fun x => γ⁻¹ • x) p c3 c4).congr_of_eventuallyEq e, ?_⟩
      have d1 : fderiv ℝ (fun x => F (γ • x)) p = (fderiv ℝ F (γ • p)).comp (fderiv ℝ (fun x => γ • x) p) :=
        fderiv_comp p (c2.differentiableAt (by norm_num)) (c1.differentiableAt (by norm_num))
      have d2 : fderiv ℝ (fun x => γ⁻¹ • F (γ • x)) p = (fderiv ℝ (fun x => γ⁻¹ • x) (F (γ • p))).comp (fderiv ℝ (fun x => F (γ • x)) p) :=
        fderiv_comp (g := fun x => γ⁻¹ • x) p (c3.differentiableAt (by norm_num)) (c4.differentiableAt (by norm_num))
      have hm : ∀ L M : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), (L.comp M).det = L.det * M.det := fun L M => LinearMap.det_comp _ _
      rw [e.fderiv_eq, d2, d1, hm, hm]
      exact mul_pos (det_fderiv_smul_pos (γ⁻¹ : Γ) hU) (mul_pos (hFd _) (det_fderiv_smul_pos γ hp))
    · have e : G =ᶠ[𝓝 p] fun x => x := h1.mono fun x hx => g3 x hx
      refine ⟨contDiffAt_id.congr_of_eventuallyEq e, ?_⟩
      rw [e.fderiv_eq, fderiv_id']
      show (0 : ℝ) < LinearMap.det LinearMap.id
      rw [LinearMap.det_id]; exact one_pos
  have hGc' : ∀ p ∈ upperHalfSpace, ContinuousAt G' p := fun p hp => by
    rcases hcase p hp with ⟨γ, hγ, h1⟩ | ⟨-, h1⟩
    · have e : G' =ᶠ[𝓝 p] fun x => γ⁻¹ • F.symm (γ • x) := h1.mono fun x hx => hG' γ x hx
      have c4 : ContinuousAt (fun x => F.symm (γ • x)) p := F.symm.continuous.continuousAt.comp (hcont γ p hp)
      exact ContinuousAt.congr (ContinuousAt.comp (g := fun x => γ⁻¹ • x) (hcont γ⁻¹ (F.symm (γ • p)) (hB (hFsB _ hγ))) c4) e.symm
    · have e : G' =ᶠ[𝓝 p] fun x => x := h1.mono fun x hx => g3' x hx
      exact continuousAt_id.congr e.symm
  have hA0 : ∀ x ∈ ball q r, A₀ x • x = F x := fun x hx => by
    have h1 := pointFrame_smul_origin (hB hx)
    calc (pointFrame (F x) * (pointFrame x)⁻¹) • x = pointFrame (F x) • ((pointFrame x)⁻¹ • x) := mul_smul _ _ _
      _ = pointFrame (F x) • origin := by rw [inv_smul_eq_iff.2 h1.symm]
      _ = F x := pointFrame_smul_origin (hB (hFB x hx))
  refine ⟨A, { toFun := G, invFun := G', source := upperHalfSpace, target := upperHalfSpace, map_source' := hGU, map_target' := hGU', left_inv' := hl
               right_inv' := hr, open_source := isOpen_upperHalfSpace, open_target := isOpen_upperHalfSpace
               continuousOn_toFun := fun p hp => (hGs p hp).1.continuousAt.continuousWithinAt
               continuousOn_invFun := fun p hp => (hGc' p hp).continuousWithinAt },
    rfl, rfl, fun p hp i j => ?_, fun γ hγ p _ => a1 ⟨γ, hγ⟩ p, fun p hp => ?_, fun p hp => (hGs p hp).1, fun p hp => (hGs p hp).2,
    fun p hp => ⟨a3 p hp, g3 p hp⟩, fun γ p _ => g1 γ p, fun p hp => (g2 p hp).trans (hF p)⟩
  · rcases hcase p hp with ⟨γ, hγ, h1⟩ | ⟨-, h1⟩
    · have e : (fun x => A x i j) =ᶠ[𝓝 p] fun x => ((γ : SL2C)⁻¹ * A₀ (γ • x) * γ) i j := h1.mono fun x hx =>
        congrArg (fun g : SL2C => g i j) (hA γ x hx)
      have c1 := contDiffAt_smul γ hp
      exact (contDiffAt_motion_entry (γ : SL2C) (hFs.contDiffAt.comp p c1) c1 (hB (hFB _ hγ)) (hB hγ) i j).congr_of_eventuallyEq e
    · exact contDiffAt_const.congr_of_eventuallyEq (h1.mono fun x hx => congrArg (fun g : SL2C => g i j) (a3 x hx))
  · show G p = A p • p
    rcases hcase p hp with ⟨γ, hγ, -⟩ | ⟨h1, -⟩
    · rw [hG γ p hγ, hA γ p hγ, mul_smul, mul_smul]
      exact congrArg (fun x => (γ : SL2C)⁻¹ • x) (hA0 _ hγ).symm
    · rw [g3 p h1, a3 p h1, one_smul]

end QOU.HyperbolicVolume.Neumann
