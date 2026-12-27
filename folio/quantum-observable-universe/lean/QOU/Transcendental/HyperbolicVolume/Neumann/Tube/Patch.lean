import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LocalTube
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul

/-!
# An invariant patch of the smooth frame

Archimedean step: T3 TurnSection.exists_patch
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory Metric
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- An invariant open set with an equivariant smooth frame, adapted to the section, and an invariant cut-off function. -/
structure TurnSection.Patch (S : TurnSection Γ) where
  /-- The open set. -/
  V : Set (Fin 3 → ℝ)
  /-- The cut-off function. -/
  F : (Fin 3 → ℝ) → ℝ
  /-- The frame. -/
  b : (Fin 3 → ℝ) → SL2C
  isOpen : IsOpen V
  subset : V ⊆ upperHalfSpace
  smul_mem : ∀ γ : Γ, ∀ p ∈ V, γ • p ∈ V
  F_smooth : ContDiffOn ℝ 2 F upperHalfSpace
  F_smul : ∀ γ : Γ, ∀ p, F (γ • p) = F p
  F_nonneg : ∀ p, 0 ≤ F p
  F_zero : ∀ p ∈ upperHalfSpace, p ∉ V → ∀ᶠ q in 𝓝 p, F q = 0
  b_smooth : ∀ a c, ∀ p ∈ V, ContDiffAt ℝ 2 (fun q => b q a c) p
  b_smul : ∀ γ : Γ, ∀ p ∈ V, b (γ • p) = γ * b p
  curve : ∀ p ∈ V, p ∈ S.link → S.IsCurveFrame p (b p)
  turn : ∀ p ∈ V, p ∉ S.link → ∃ u : Circle, SameFrame (S.s p) (b p * rotation u)

/-- **Every point of a singular curve has an invariant patch.** -/
theorem TurnSection.exists_patch [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : TurnSection Γ) (j : Fin S.r) (x : ℝ) :
    ∃ P : S.Patch, 0 < P.F (S.E j x • origin) := by
  obtain ⟨U, b, hU, hqU, hUu, hb, hcur, hturn⟩ := S.exists_localTube j x
  set q₀ := S.E j x • origin with hq₀
  obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 hU q₀ hqU
  obtain ⟨r, ⟨hr1, hr2⟩, hr, hrρ⟩ := ((eventually_ball_separated h hfree (hUu hqU)).and (Ioo_mem_nhdsGT hρ)).exists
  have hr3 : ball q₀ r ⊆ U := (ball_subset_ball hrρ.le).trans hρU
  let φ : ContDiffBump q₀ := ⟨r / 4, r / 2, by positivity, by linarith⟩
  have hA : closedBall q₀ (r / 2) ⊆ ball q₀ r := closedBall_subset_ball (by linarith)
  obtain ⟨F, F1, F2, F3, F4, F5⟩ := exists_invariant_extension (m := 2) h (isCompact_closedBall q₀ (r / 2)) hA isOpen_ball hr1 (fun γ p hp hp' => hr2 γ p hp hp')
    (f := φ) φ.contDiff (fun p hp => ball_subset_closedBall (by rwa [← φ.support_eq])) fun p => φ.nonneg
  have huniq : ∀ (γ δ : Γ) (p : Fin 3 → ℝ), γ • p ∈ ball q₀ r → δ • p ∈ ball q₀ r → γ = δ := fun γ δ p h1 h2 => by
    have h3 := hr2 (δ * γ⁻¹) (γ • p) h1 (by rwa [mul_smul, inv_smul_smul])
    exact (mul_inv_eq_one.1 h3).symm
  have hex : ∀ p : Fin 3 → ℝ, ∃ y : SL2C, ∀ γ : Γ, γ • p ∈ ball q₀ r → y = (γ : SL2C)⁻¹ * b (γ • p) := fun p => by
    by_cases hp : ∃ γ : Γ, γ • p ∈ ball q₀ r
    · obtain ⟨γ, hγ⟩ := hp
      exact ⟨(γ : SL2C)⁻¹ * b (γ • p), fun δ hδ => by rw [huniq γ δ p hγ hδ]⟩
    · exact ⟨1, fun γ hγ => (hp ⟨γ, hγ⟩).elim⟩
  choose B hB using hex
  have hmem : ∀ (γ : Γ) (p : Fin 3 → ℝ), γ • p ∈ upperHalfSpace → p ∈ upperHalfSpace := fun γ p => (mobiusSMul_mem_iff (γ : SL2C) p).1
  have hnear : ∀ (γ : Γ) (p : Fin 3 → ℝ), γ • p ∈ ball q₀ r → ∀ᶠ q in 𝓝 p, γ • q ∈ ball q₀ r := fun γ p hp =>
    (contDiffAt_smul γ (hmem γ p (hr1 hp))).continuousAt.preimage_mem_nhds (isOpen_ball.mem_nhds hp)
  have hinv : ∀ (γ : Γ) (p : Fin 3 → ℝ), p = (γ : SL2C)⁻¹ • (γ • p) := fun γ p => (inv_smul_smul (γ : SL2C) p).symm
  have hlink : ∀ (γ : Γ) (p : Fin 3 → ℝ), γ • p ∈ S.link ↔ p ∈ S.link := fun γ p => by
    rw [S.mem_link, S.mem_link]
    constructor
    · rintro ⟨j, x, δ, hδ, e⟩
      exact ⟨j, x, _, mul_mem (inv_mem γ.2) hδ, by rw [mul_smul, ← e]; exact hinv γ p⟩
    · rintro ⟨j, x, δ, hδ, e⟩
      exact ⟨j, x, _, mul_mem γ.2 hδ, by rw [mul_smul, ← e]; rfl⟩
  refine ⟨{ V := {p | ∃ γ : Γ, γ • p ∈ ball q₀ r}, F := F, b := B, isOpen := isOpen_iff_mem_nhds.2 ?_, subset := ?_, smul_mem := ?_
            F_smooth := F1, F_smul := F2, F_nonneg := F3, F_zero := ?_, b_smooth := ?_, b_smul := ?_, curve := ?_, turn := ?_ }, ?_⟩
  · rintro p ⟨γ, hγ⟩
    filter_upwards [hnear γ p hγ] with q hq using ⟨γ, hq⟩
  · rintro p ⟨γ, hγ⟩
    exact hmem γ p (hr1 hγ)
  · rintro γ p ⟨δ, hδ⟩
    exact ⟨δ * γ⁻¹, by rwa [mul_smul, inv_smul_smul]⟩
  · intro p hp hpV
    filter_upwards [eventually_smul_notMem h (isCompact_closedBall q₀ (r / 2)) (hA.trans hr1) hp fun γ hγ => hpV ⟨γ, hA hγ⟩] with q hq
    by_contra h2
    obtain ⟨γ, hγ⟩ := F5 q h2
    exact hq γ hγ
  · rintro a c p ⟨γ, hγ⟩
    have h2 : ∀ i k, ContDiffAt ℝ 2 (fun q => b (γ • q) i k) p := fun i k =>
      ContDiffAt.comp (g := fun q => b q i k) p (hb i k _ (hr3 hγ)) (contDiffAt_smul γ (hmem γ p (hr1 hγ)))
    refine (((IsLift.of_contDiffAt h2).mul_left (γ : SL2C)⁻¹).contDiffAt a c).congr_of_eventuallyEq ?_
    filter_upwards [hnear γ p hγ] with q hq
    rw [hB q γ hq]
  · rintro γ p ⟨δ, hδ⟩
    have h1 : (δ * γ⁻¹) • γ • p = δ • p := by rw [mul_smul, inv_smul_smul]
    rw [hB p δ hδ, hB (γ • p) (δ * γ⁻¹) (by rwa [h1]), h1]
    simp [mul_assoc]
  · rintro p ⟨γ, hγ⟩ hp
    obtain ⟨k, y, δ, hδ, e1, e2⟩ := hcur _ (hr3 hγ) ((hlink γ p).2 hp)
    refine ⟨k, y, _, mul_mem (inv_mem γ.2) hδ, by rw [mul_smul, ← e1]; exact hinv γ p, ?_⟩
    rw [hB p γ hγ, mul_assoc]
    exact e2.mul_left _
  · rintro p ⟨γ, hγ⟩ hp
    obtain ⟨u, hu⟩ := hturn _ (hr3 hγ) fun h1 => hp ((hlink γ p).1 h1)
    refine ⟨u, ?_⟩
    have h1 := (S.equivariant γ γ.2 p ⟨hmem γ p (hr1 hγ), hp⟩).symm.trans hu
    have h2 := h1.mul_left (γ : SL2C)⁻¹
    rw [inv_mul_cancel_left, ← mul_assoc] at h2
    rwa [hB p γ hγ]
  · have h1 := F4 1 q₀ (by rw [one_smul]; exact mem_ball_self hr)
    rw [one_smul] at h1
    show 0 < F q₀
    rw [h1]
    exact φ.pos_of_mem_ball (mem_ball_self (by show 0 < r / 2; positivity))

end QOU.HyperbolicVolume.Neumann
