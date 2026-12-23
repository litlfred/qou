import QOU.Transcendental.HyperbolicVolume.Cusped.NormEqVolume
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspGroup
import QOU.Transcendental.HyperbolicVolume.Cusped.Levels
import QOU.Transcendental.MathlibExt.AmenableCollapse.RelativeNorm
import QOU.Transcendental.MathlibExt.AmenableCollapse.CommGroupMean
import QOU.Transcendental.MathlibExt.AmenableCollapse.ExistsCuspMeans

/-!
# The relative simplicial norm of a hyperbolic 3-manifold with cusps

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let `K ⊆ M` be the complement of the images of
the open horoballs (`cuspCore`). Let `u` be a real singular 3-chain of `M` with boundary off `K`, that is, a cycle of `M`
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
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {k : H3 → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y)
    (hkB : ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c)
    {l : C(Δ 3, M) → C(Δ 3, H3)} (hl : ∀ σ, p.comp (l σ) = σ) {u : SC (singular M) ℝ 3}
    (hu : sbd 2 u ∈ (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)).N 2) :
    IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u ∈ relBd (cuspCore p pt κ 0) 3})
      (|u.sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))| /
        ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  obtain ⟨H', hκ, -, hQ, hP⟩ := h.exists_levels hfree hc hs hp hk hkB
  obtain ⟨H, rfl, Q, ⟨P⟩⟩ : ∃ H : Cusps Γ S H3, H.κ = k ∧
      H.Quot (straightH3 fun γ => ⟨φ γ, h.act γ⟩) p (cuspCore p pt κ 0) H.B ∧
      Nonempty (Paths Γ H.B) := ⟨H' 0, hκ 0, by simpa using hQ 0, hP 0⟩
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
