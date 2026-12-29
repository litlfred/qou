import QOU.Transcendental.HyperbolicVolume.Neumann.DensityOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CapIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairPole
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleStokes

/-!
# Two sections with disjoint curves

Archimedean step: T3 TurnSection.exists_sub_eq_of_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **Two sections with disjoint curves give the same value modulo `π² i`.** The sections agree up to constants outside the translates of a
compact set. If one density is integrable, then so is the other. -/
theorem TurnSection.exists_sub_eq_of_disjoint [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S S' : TurnSection Γ)
    (hd : Disjoint S.link S'.link) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) {E : Set SL2C} (hE : E.Finite)
    (hout : ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame ((S'.s q)⁻¹ * S.s q) e)
    {κ κ' : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p)
    (hκ' : ∀ p ∈ upperHalfSpace \ S'.link, ∀ β, IsLift S'.s p β → κ' p = density β p) (hi : IntegrableOn κ D) :
    IntegrableOn κ' D ∧ ∃ n : ℤ, (Complex.I * (∫ p in D, κ p) - Real.pi / 2 * S.torsion) - (Complex.I * (∫ p in D, κ' p) - Real.pi / 2 * S'.torsion) =
      n * (Real.pi ^ 2 * Complex.I) := by
  let Λ := S.link ∪ S'.link
  let Ω := upperHalfSpace \ Λ
  have hΩ1 : ∀ p ∈ Ω, p ∈ upperHalfSpace \ S.link ∧ p ∈ upperHalfSpace \ S'.link := fun p hp =>
    ⟨⟨hp.1, fun h => hp.2 (Or.inl h)⟩, hp.1, fun h => hp.2 (Or.inr h)⟩
  have hΩ : IsOpen Ω := by
    have hΩe : Ω = (upperHalfSpace \ S.link) ∩ (upperHalfSpace \ S'.link) := by
      ext p; simp only [Ω, Λ, mem_diff, mem_union, mem_inter_iff]; tauto
    rw [hΩe]; exact (S.isOpen_compl_link h).inter (S'.isOpen_compl_link h)
  have hΩΓ : ∀ γ : Γ, ∀ p, γ • p ∈ Ω ↔ p ∈ Ω := fun γ p => by
    show (_ ∧ ¬ (_ ∨ _)) ↔ (_ ∧ ¬ (_ ∨ _))
    rw [smul_mem_upperHalfSpace, S.smul_mem_link, S'.smul_mem_link]
  -- the paths along the curves
  choose G g1 g2 g3 g4 using S.exists_path S' hd
  choose G' g1' g2' g3' g4' using S'.exists_path S hd.symm
  have hG : ∀ j, S.IsPath S' j (G j) := fun j => ⟨g1 j, g2 j, g3 j, g4 j⟩
  have hG' : ∀ j, S'.IsPath S j (G' j) := fun j => ⟨g1' j, g2' j, g3' j, g4' j⟩
  obtain ⟨k, t₀, K', hk, ht0, ht1, hK', hK'Ω, r1, r2, r3, r4⟩ := TurnSection.exists_cap h hd hK hKU hE hout hG hG'
  let u : (Fin 3 → ℝ) → SL2C := fun q => (S'.s q)⁻¹ * S.s q
  have hu : ∀ p ∈ Ω, IsUnitary (u p) := fun p hp => TurnSection.unitary_diff hp.1
  have hulift : ∀ p ∈ Ω, ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → IsLift (fun q => k * u q) p fun q => k * ((σ q)⁻¹ * β q) :=
    fun p hp β σ hβ hσ => (hβ.inv_mul hσ).mul_left k
  choose! b hb using fun p (hp : p ∈ Ω) => S.lift p (hΩ1 p hp).1
  choose! b' hb' using fun p (hp : p ∈ Ω) => S'.lift p (hΩ1 p hp).2
  obtain ⟨κu, hκu⟩ := exists_of_lift (S := Ω) (fun p hp => ⟨_, hulift p hp _ _ (hb p hp) (hb' p hp)⟩) density density_of_lift
  -- the primitive
  obtain ⟨ψ, hψ, hodd, hP, hcap⟩ := exists_integral_cap hD h hfree hΩ (fun p hp => hp.1) hΩΓ (u := fun q => k * u q)
    (fun p hp => ⟨_, hulift p hp _ _ (hb p hp) (hb' p hp)⟩) (fun p hp => hk.mul (hu p hp))
    (fun γ hγ p hp => (TurnSection.diff_smul (⟨γ, hγ⟩ : Γ) hp.1 (hΩ1 p hp).1.2 (hΩ1 p hp).2.2).mul_left k) hK' hK'Ω ht0 ht1 r2 r1 hκu
  let f : (Fin 3 → ℝ) → ℂ := Ω.indicator fun p => ((1 - radialFactor ψ (quat (k * u p) 0) : ℝ) : ℂ) * κu p
  obtain ⟨hfi, n, hn⟩ := hcap f (fun p hp => indicator_of_mem hp _) fun p _ hp => indicator_of_notMem hp _
  -- the comparison form
  obtain ⟨W, w1, w2, w3, w4⟩ := TurnSection.exists_pairField h S S' hψ hodd k
  have hcu : ∀ p ∈ Ω, ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → ∀ᶠ q in 𝓝 p, IsUnitary ((σ q)⁻¹ * β q) := fun p hp β σ hβ hσ => by
    filter_upwards [hΩ.mem_nhds hp, hβ.same, hσ.same] with q h1 h2 h3 using (hu q h1).of_sameFrame (h3.inv_mul h2).symm
  have hdiv : ∀ p ∈ Ω, div W p = 2 * κ' p - 2 * κ p + 2 * f p := fun p hp => by
    have hβ := hb p hp
    have hσ := hb' p hp
    have h1 : div W p = div (poleField ψ k (b p) (b' p)) p := Finset.sum_congr rfl fun i _ => by
      rw [Filter.EventuallyEq.fderiv_eq (f₁ := fun q => W q i) ((w1 p hp _ _ hβ hσ).mono fun q hq => congrFun hq i)]
    rw [h1, div_poleField hψ hk hβ hσ (hcu p hp _ _ hβ hσ), hκ p (hΩ1 p hp).1 _ hβ, hκ' p (hΩ1 p hp).2 _ hσ,
      show f p = _ from indicator_of_mem hp _, hκu p hp _ (hulift p hp _ _ hβ hσ), density_mul_left k (hβ.inv_mul hσ),
      radialFactor_quat hodd (hulift p hp _ _ hβ hσ).same.self_of_nhds]
    ring
  have hκuinv : ∀ γ : Γ, ∀ p ∈ Ω, ((γ • p) 2 : ℂ) ^ 3 * f (γ • p) = (p 2 : ℂ) ^ 3 * f p := fun γ p hp => by
    have hp' := (hΩΓ γ p).2 hp
    have hs := fun q (hq : q ∈ Ω) => (TurnSection.diff_smul (S := S) (S' := S') γ hq.1 (hΩ1 q hq).1.2 (hΩ1 q hq).2.2).mul_left k
    have h1 := density_smul_of_lift hp.1 (hulift p hp _ _ (hb p hp) (hb' p hp)) (hulift _ hp' _ _ (hb _ hp') (hb' _ hp')) (by
      filter_upwards [hΩ.mem_nhds hp] with q hq using hs q hq)
    rw [show f p = _ from indicator_of_mem hp _, show f (γ • p) = _ from indicator_of_mem hp' _, hκu p hp _ (hulift p hp _ _ (hb p hp) (hb' p hp)),
      hκu _ hp' _ (hulift _ hp' _ _ (hb _ hp') (hb' _ hp')), radialFactor_quat hodd (hs p hp)]
    linear_combination ((1 - radialFactor ψ (quat (k * u p) 0) : ℝ) : ℂ) * h1
  have hdivinv : ∀ γ : Γ, ∀ p ∈ Ω, ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p := fun γ p hp => by
    have hp' := (hΩΓ γ p).2 hp
    have e1 := S.density_smul h γ (hΩ1 p hp).1 (hb p hp) (hb _ hp')
    have e2 := S'.density_smul h γ (hΩ1 p hp).2 (hb' p hp) (hb' _ hp')
    rw [← hκ _ (hΩ1 p hp).1 _ (hb p hp), ← hκ _ (hΩ1 _ hp').1 _ (hb _ hp')] at e1
    rw [← hκ' _ (hΩ1 p hp).2 _ (hb' p hp), ← hκ' _ (hΩ1 _ hp').2 _ (hb' _ hp')] at e2
    rw [hdiv p hp, hdiv _ hp']
    linear_combination 2 * e2 - 2 * e1 + 2 * hκuinv γ p hp
  -- the poles
  let c : Fin S.r ⊕ Fin S'.r → ℝ → Fin 3 → ℝ := Sum.elim (fun j x => S.E j x • origin) fun j x => S'.E j x • origin
  let ρ : Fin S.r ⊕ Fin S'.r → ℝ → ℂ := Sum.elim (fun j => pathResidue ψ (S.E j) fun x => k * G j x)
    fun j x => -pathResidue ψ (S'.E j) (fun x => k⁻¹ * G' j x) x
  have hP1 : ∀ j x, Nonempty (PoleChart W Λ (c j) (ρ j) x) := by
    rintro (j | j) x
    · exact S.exists_poleChart h S' hd hψ hodd hk (fun p => Iff.rfl) w1 j (hG j) x
    · obtain ⟨P⟩ := S'.exists_poleChart h S hd.symm hψ hodd hk.inv (Λ := Λ) (fun p => or_comm) (W := fun q i => -W q i)
        (fun p hp β σ hβ hσ => by
          filter_upwards [w1 p hp σ β hσ hβ, hβ.eventually, hσ.eventually, (hcu p hp _ _ hσ hβ).eventually_nhds] with q h1 h2 h3 h4
          funext i
          rw [h1, poleField_swap hk h3 h2 h4]) j (hG' j) x
      have hWW : (fun q i => -(fun q i => -W q i) q i) = W := by funext q i; exact neg_neg _
      have h5 := P.neg
      rwa [hWW] at h5
  have hkG : ∀ j a b, ContDiff ℝ 2 fun x => (k * G j x) a b := fun j => contDiff_mul_left k (g1 j)
  have hkG' : ∀ j a b, ContDiff ℝ 2 fun x => (k⁻¹ * G' j x) a b := fun j => contDiff_mul_left k⁻¹ (g1' j)
  obtain ⟨hWi, hst⟩ := setIntegral_div_of_poles hD h hfree (c := c) (by rintro (j | j); exacts [S.continuous_point j, S'.continuous_point j])
    (by rintro (j | j) x <;> exact TurnSection.point_mem _)
    (by rintro (j | j); exacts [⟨_, S.point_add_one j⟩, ⟨_, S'.point_add_one j⟩])
    (by
      have hx : ∀ j k x y, ∀ γ : Γ, γ • (S.E j x • origin) ≠ S'.E k y • origin := fun j k x y γ e =>
        Set.disjoint_left.1 hd ((S.smul_mem_link γ _).2 (S.curve_mem_link j x)) (by rw [e]; exact S'.curve_mem_link k y)
      rintro (j | j) (l | l) x y γ e
      · obtain ⟨rfl, m, hm⟩ := S.embedded j l x y γ γ.2 e
        exact ⟨rfl, m, hm⟩
      · exact (hx j l x y γ e).elim
      · exact (hx l j y x γ⁻¹ (by rw [inv_smul_eq_iff]; exact e.symm)).elim
      · obtain ⟨rfl, m, hm⟩ := S'.embedded j l x y γ γ.2 e
        exact ⟨rfl, m, hm⟩)
    (Λ := Λ) (fun p => by
      rw [mem_union, S.mem_link, S'.mem_link]
      constructor
      · rintro (⟨j, x, γ, hγ, e⟩ | ⟨j, x, γ, hγ, e⟩)
        exacts [⟨Sum.inl j, x, ⟨γ, hγ⟩, e⟩, ⟨Sum.inr j, x, ⟨γ, hγ⟩, e⟩]
      · rintro ⟨j | j, x, γ, e⟩
        exacts [Or.inl ⟨j, x, γ, γ.2, e⟩, Or.inr ⟨j, x, γ, γ.2, e⟩])
    hΩ (measure_union_null S.volume_link S'.volume_link) w2 w3 hdivinv ((hK.union S.isCompact_arcs).union S'.isCompact_arcs)
    (union_subset (union_subset hKU S.arcs_subset) S'.arcs_subset) (fun p hp h0 => by
      by_contra hc
      push_neg at hc
      obtain ⟨e, -, he⟩ := hout p hp fun γ hγ => hc γ (Or.inl (Or.inl hγ))
      exact h0 (w4 p hp e he))
    (by
      rintro (j | j) x
      · obtain ⟨γ, y, hy, e⟩ := S.exists_smul_point j x
        exact ⟨γ, Or.inl (Or.inr (mem_iUnion.2 ⟨j, y, hy, e.symm⟩))⟩
      · obtain ⟨γ, y, hy, e⟩ := S'.exists_smul_point j x
        exact ⟨γ, Or.inr (mem_iUnion.2 ⟨j, y, hy, e.symm⟩)⟩)
    (ρ := ρ) (by
      rintro (j | j)
      exacts [continuous_pathResidue hψ.continuous (S.smooth j) (hkG j), (continuous_pathResidue hψ.continuous (S'.smooth j) (hkG' j)).neg])
    (by
      rintro (j | j)
      · exact periodic_pathResidue hodd (S.smooth j) (hkG j) (S.closed j) fun x => (g4 j x).mul_left k
      · exact fun x => congrArg Neg.neg (periodic_pathResidue hodd (S'.smooth j) (hkG' j) (S'.closed j) (fun x => (g4' j x).mul_left k⁻¹) x)) hP1
  -- the sum of the residues
  have hz : ∀ {G : ℝ → SL2C}, (∀ x, SameFrame (G (x + 1)) (G x)) → SameFrame (G 1) (G 0) := fun h => by simpa using h 0
  choose m hm using fun j => exists_integral_pathResidue hψ hodd hP (S.smooth j) (hkG j) (fun x => hk.mul (g3 j x)) (fun x => (r3 j x).1)
    (fun x => (r3 j x).2) (hz (G := fun x => k * G j x) fun x => (g4 j x).mul_left k)
  choose m' hm' using fun j => exists_integral_pathResidue hψ hodd hP (S'.smooth j) (hkG' j) (fun x => hk.inv.mul (g3' j x)) (fun x => (r4 j x).1)
    (fun x => (r4 j x).2) (hz (G := fun x => k⁻¹ * G' j x) fun x => (g4' j x).mul_left k⁻¹)
  have hsum : ∑ j, ∫ x in (0 : ℝ)..1, ρ j x = ((∑ j, m j - ∑ j, m' j : ℤ) : ℂ) * (2 * Real.pi ^ 2 : ℝ) - Real.pi * Complex.I * (S.torsion - S'.torsion) := by
    rw [Fintype.sum_sum_type]
    have e1 : ∀ j, ∫ x in (0 : ℝ)..1, ρ (Sum.inl j) x = _ := hm
    have e2 : ∀ j, ∫ x in (0 : ℝ)..1, ρ (Sum.inr j) x = -_ := fun j => (intervalIntegral.integral_neg).trans (congrArg Neg.neg (hm' j))
    simp only [e1, e2, Finset.sum_neg_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, TurnSection.torsion]
    push_cast; ring
  have hae : (fun p => 2 * κ' p - 2 * κ p + 2 * f p) =ᵐ[volume.restrict D] div W := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace),
      ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.1 (measure_union_null S.volume_link S'.volume_link))] with p h1 h2 using (hdiv p ⟨h1, h2⟩).symm
  have hi' : IntegrableOn κ' D := by
    refine ((((integrable_congr hae).2 hWi).sub (hfi.const_mul 2)).add (hi.const_mul 2)).const_mul (1 / 2 : ℂ) |>.congr (Eventually.of_forall fun p => ?_)
    show (1 / 2 : ℂ) * (2 * κ' p - 2 * κ p + 2 * f p - 2 * f p + 2 * κ p) = κ' p
    ring
  have hfin := integral_congr_ae hae
  rw [integral_add (f := fun p => 2 * κ' p - 2 * κ p) ((hi'.const_mul 2).sub (hi.const_mul 2)) (hfi.const_mul 2),
    integral_sub (hi'.const_mul 2) (hi.const_mul 2), integral_const_mul, integral_const_mul, integral_const_mul, hn, hst, hsum] at hfin
  refine ⟨hi', 2 * n + (∑ j, m j - ∑ j, m' j), ?_⟩
  push_cast at hfin ⊢
  linear_combination -(Complex.I / 2) * hfin - Real.pi / 2 * (S.torsion - S'.torsion) * Complex.I_sq

end QOU.HyperbolicVolume.Neumann
