import QOU.Transcendental.HyperbolicVolume.Cusped.NormEqVolume
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspGroup
import QOU.Transcendental.HyperbolicVolume.Cusped.GeodesicPaths
import QOU.Transcendental.MathlibExt.AmenableCollapse.RelativeNorm
import QOU.Transcendental.MathlibExt.AmenableCollapse.CommGroupMean
import QOU.Transcendental.MathlibExt.AmenableCollapse.ExistsCuspMeans

/-!
# The relative simplicial norm of a hyperbolic 3-manifold with cusps

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let `K ⊆ M` be the complement of the images of
the open horoballs. Let `u` be a real singular 3-chain of `M` with boundary off `K`, that is, a cycle of `M`
relative to its cusp neighbourhoods. The infimum of the `ℓ¹` norms of all chains that differ from `u` by a
boundary and a chain off `K` is the relative simplicial norm of the class of `u`. It equals `|vol u| / v₃`,
where `v₃ = Cl₂(π/3)`, and `vol u` is the sum of the volumes of the ideal tetrahedra on the cusps of the
vertices of any lifts of the simplices of `u`.

**Why.** The group of a cusp is commutative (`CuspSystem.commute_of_fix`), so it is amenable. So the
relative simplicial norm is the norm of the cycle of ideal tetrahedra (`isGLB_relative_iff_lifts`), and that
is `|vol u| / v₃` (`CuspSystem.isGLB_l1`).

Archimedean step: T3 CuspSystem.isGLB_relative
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MulAction QOU.FluidDynamics MathlibExt.OrbitChains GromovNorm MathlibExt.CuspChains
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine
  MathlibExt.StraightDegree MathlibExt.LocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.AmenableCollapse MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality

/-- **The relative simplicial norm of a hyperbolic 3-manifold with cusps** is the ideal volume divided by
`v₃`. -/
theorem CuspSystem.isGLB_relative {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite) {p : C(H3, M)}
    (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') (H : Cusps Γ S H3)
    (hB : H.B = fun c => {y | horo (cuspVec pt κ c) y < 0}) {K : Set M}
    (hK : ∀ y, p y ∉ K ↔ ∃ c, horo (cuspVec pt κ c) y < 0)
    {l : C(Δ 3, M) → C(Δ 3, H3)} (hl : ∀ σ, p.comp (l σ) = σ) {u : SC (singular M) ℝ 3}
    (hu : sbd 2 u ∈ (onSetCpx ℝ (inS Kᶜ)).N 2) :
    IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u ∈ relBd K 3})
      (|u.sum fun σ a => a * iVol (pt ∘ H.κ ∘ vts (l σ))| /
        ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  have hcau : ∀ c, Causal (cuspVec pt κ c) := fun c => (causal_liftB _).smul (h.pos c).le
  have hne : ∀ c, cuspVec pt κ c ≠ 0 := fun c => smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have Q : H.Quot (straightH3 fun γ => ⟨φ γ, h.act γ⟩) p K H.B :=
    { cov := hc, surj := hs, inv := hinv
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨γ, (IsometryEquiv.constSMul γ).toHomeomorph, fun _ => rfl, hγ⟩
      isOpen := fun c => by
        rw [hB]
        have : LipschitzWith 1 (horo (cuspVec pt κ c)) :=
          LipschitzWith.of_le_add fun y y' => h.toHoro.1.lip c y y'
        exact isOpen_lt this.continuous continuous_const
      κ_U := H.κ_B
      cover := fun y hy => by rw [hB]; exact (hK y).1 hy
      off := fun c y hy => (hK y).2 ⟨c, by rwa [hB] at hy⟩
      conv := fun c n v hv t => by
        rw [hB] at hv ⊢
        exact horo_straight_lt (hcau c) (hne c) hv t }
  have P : Paths Γ H.B := hB ▸ geodPaths (fun γ => ⟨φ γ, h.act γ⟩) hcau hne
  obtain ⟨m⟩ : Nonempty (CuspMeans H) := nonempty_cuspMeans H fun c => by
    letI : CommGroup (stabilizer Γ c) := { (inferInstance : Group (stabilizer Γ c)) with
      mul_comm := fun a b => Subtype.ext (h.commute_of_fix hfree a.2 b.2) }
    exact groupAmenable_of_comm
  obtain ⟨h1, h2⟩ := isGLB_relative_iff_lifts Q P m hl hu
  have h3 := (h2 _).2 (h.isGLB_l1 hfree hd (h1 (by norm_num)))
  convert h3 using 3
  suffices e : ∀ u : SC (singular M) ℝ 3, (u.sum fun σ a => a * iVol (pt ∘ H.κ ∘ vts (l σ))) =
      Finsupp.linearCombination ℝ (fun s : Fin 4 → S => iVol (pt ∘ s))
        (push ℝ H.κ 4 (lvts ℝ l u)) from e u
  intro u
  conv_rhs => rw [← Finsupp.sum_single u, Finsupp.sum, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [lvts, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, push_single,
    Finsupp.linearCombination_single, smul_eq_mul]

end QOU.HyperbolicVolume
