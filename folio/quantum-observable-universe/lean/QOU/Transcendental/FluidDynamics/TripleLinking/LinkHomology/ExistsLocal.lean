import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Ring3AddOne

/-!
# Additive functions of loops in the complement of a two-component link: `exists_local`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `exists_local`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **The loops near a knot.** -/
theorem exists_local {X Y : ℝ → S3} (h : KnotPair X Y) {U : Set S3} (hU : U = Off X Y) (s₀ : ℝ) :
    ∃ O ∈ 𝓝 (X s₀), ∀ V ∈ 𝓝 (X s₀), ∃ (a : U) (m : Path a a), (∀ t, (m t : S3) ∈ V) ∧
      (∃ c : ℝ → S3, Knot c ∧ (∀ t : unitInterval, c t = m t) ∧ IsLink c X 1 ∧ IsLink c Y 0) ∧
      ∀ (a' : U) (γ : Path a' a'), (∀ t, (γ t : S3) ∈ O) → ∃ n : ℤ, ∀ {A : Type} [AddCommGroup A] (F : PathHom U A), F.val γ = n • F.val m := by
  subst hU
  have cX := closedCurve_of_smooth h.hX.smooth h.hX.periodic
  have cY := closedCurve_of_smooth h.hY.smooth h.hY.periodic
  obtain ⟨p, p1, p2⟩ := S3.exists_off_curves cX cY
  replace p1 : ∀ s, X s ≠ p := fun s => by rw [eq_fract h.hX.periodic]; exact p1 _ (fract_mem s)
  replace p2 : ∀ s, Y s ≠ p := fun s => by rw [eq_fract h.hY.periodic]; exact p2 _ (fract_mem s)
  let ξ : ℝ → E3 := fun s => stereo p (X s)
  let η : ℝ → E3 := fun s => stereo p (Y s)
  have sξ : ContDiff ℝ 1 ξ := contDiff_iff_contDiffAt.2 fun s => contDiffAt_stereo h.hX.smooth (p1 s)
  have sη : ContDiff ℝ 1 η := contDiff_iff_contDiffAt.2 fun s => contDiffAt_stereo h.hY.smooth (p2 s)
  have pξ : ∀ s, ξ (s + 1) = ξ s := fun s => by simp only [ξ, h.hX.periodic]
  have pη : ∀ s, η (s + 1) = η s := fun s => by simp only [η, h.hY.periodic]
  obtain ⟨t, ρ₁, hρ₁, hr, hg⟩ := exists_tube' sξ pξ (closedCurveE3 sη (by simpa using pη 0)) pη
    (fun s t e => h.disj s t (stereo_inj (p1 s) (p2 t) e)) (fun s hs t ht e => h.hX.simple s hs t ht (stereo_inj (p1 s) (p1 t) e))
    (fun s => deriv_stereo_ne h.hX.smooth (p1 s) (h.hX.regular s)) s₀
  let K := range ξ ∪ range η
  have jm : ∀ y : (Kᶜ : Set E3), unst p y ∈ Off X Y := fun y => ⟨fun s e => y.2 (Or.inl ⟨s, by simp only [ξ, e, stereo_unst]⟩),
    fun s e => y.2 (Or.inr ⟨s, by simp only [η, e, stereo_unst]⟩)⟩
  let j : (Kᶜ : Set E3) → Off X Y := fun y => ⟨unst p y, jm y⟩
  have cj : Continuous j := ((continuous_unst p).comp continuous_subtype_val).subtype_mk _
  have jm' : ∀ z ∈ Off X Y, z ≠ p → stereo p z ∈ Kᶜ := by
    rintro z hz hp (⟨s, e⟩ | ⟨s, e⟩)
    · exact hz.1 s (stereo_inj (p1 s) hp e)
    · exact hz.2 s (stereo_inj (p2 s) hp e)
  obtain ⟨ε, hε, he⟩ := t.exists_multiple
  refine ⟨{z | z ≠ p ∧ stereo p z ∈ Metric.ball (ξ s₀) ε}, ?_, fun V hV => ?_⟩
  · filter_upwards [isOpen_ne.mem_nhds (p1 s₀), (continuousAt_stereo (p1 s₀)).eventually (Metric.ball_mem_nhds _ hε)] with z h1 h2 using ⟨h1, h2⟩
  have hV' : unst p ⁻¹' V ∈ 𝓝 (ξ s₀) := (continuous_unst p).continuousAt.preimage_mem_nhds (by rwa [unst_stereo (p1 s₀)])
  obtain ⟨ε', hε', hb⟩ := Metric.mem_nhds_iff.1 hV'
  let L := ‖t.N‖ + ‖t.M‖ + 1
  have hL : 0 < L := by have := norm_nonneg t.N; have := norm_nonneg t.M; positivity
  obtain ⟨ρ, ρ0, ρ1⟩ := exists_between (lt_min hρ₁ (div_pos hε' hL))
  have r1 : ρ < ρ₁ := ρ1.trans_le (min_le_left _ _)
  have r2 : ρ * (‖t.N‖ + ‖t.M‖) < ε' := by
    have := (lt_div_iff₀ hL).1 (ρ1.trans_le (min_le_right _ _))
    have e : ρ * (‖t.N‖ + ‖t.M‖) = ρ * L - ρ := by simp only [L]; ring
    linarith
  let ρ' : Ioo 0 t.r₀ := ⟨ρ, ρ0, r1.trans_le hr⟩
  have mv : ∀ s, (((t.ringPath ρ').map cj) s : S3) = unst p (ring3 (ξ s₀) t.N t.M ρ s) := fun s => congrArg (unst p) (t.ringPath_apply ρ' s)
  refine ⟨_, (t.ringPath ρ').map cj, fun s => ?_, ⟨fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s), ?_, fun s => (mv s).symm, ?_⟩, fun a' γ hγ => ?_⟩
  · rw [mv]
    exact hb (by rw [Metric.mem_ball, dist_eq_norm]; exact (norm_ring3_sub _ _ _ ρ0.le _).trans_lt r2)
  · exact knot_ring p _ t.det ρ0
  · have cc : S3.ClosedCurve 1 fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s) :=
      closedCurve_of_smooth ((contDiff_unstV p.v).comp ((contDiff_ring3 _ _ _).comp (contDiff_prodMk_right ρ))) fun s => by rw [ring3_add_one]
    have off := fun s => jm ⟨_, t.ring_off ρ0 (r1.trans_le hr) s⟩
    have key : ∀ {Z : ℝ → S3} {n : ℤ}, S3.ClosedCurve 1 Z → (∀ s, Z s ≠ p) → (∀ s u, Z s ≠ unst p (ring3 (ξ s₀) t.N t.M ρ u)) →
        gaussInt 1 1 (fun s => stereo p (Z s)) (ring3 (ξ s₀) t.N t.M ρ) = n → IsLink (fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s)) Z n :=
      fun {Z n} cZ hZ hd hn => isLink_symm fun q q1 q2 => by
        rw [(DeTurckGluck.link_eq_link cZ cc fun s _ u _ => hd s u).2 q p q1 q2 (fun s _ => hZ s) fun s _ => unst_ne _ _, link]
        simp only [stereo_unst]; exact hn
    exact ⟨key cX p1 (fun s u => (off u).1 s) (by rw [(hg ρ ρ0 r1).1]; simp), key cY p2 (fun s u => (off u).2 s) (by rw [(hg ρ ρ0 r1).2]; simp)⟩
  · have hc : Continuous fun s => stereo p (γ s : S3) := continuous_iff_continuousAt.2 fun s =>
      ContinuousAt.comp (g := stereo p) (f := fun s => (γ s : S3)) (continuousAt_stereo (hγ s).1) (continuous_subtype_val.comp γ.continuous).continuousAt
    have a0 : (a' : S3) ≠ p := by simpa using (hγ 0).1
    let γ' : Path (⟨stereo p a', jm' _ a'.2 a0⟩ : (Kᶜ : Set E3)) ⟨stereo p a', jm' _ a'.2 a0⟩ :=
      ⟨⟨fun s => ⟨stereo p (γ s), jm' _ (γ s).2 (hγ s).1⟩, hc.subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
    obtain ⟨n, hn⟩ := he _ γ' fun s => (hγ s).2
    refine ⟨n, fun {A} _ F => ?_⟩
    have e1 : F.val γ = (F.pullHom cj).val γ' := F.congr fun s => Subtype.ext (unst_stereo (hγ s).1).symm
    rw [e1, hn (F.pullHom cj) ρ']; rfl

end QOU.TripleLinking
