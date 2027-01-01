import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.GaugeDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.WedgeField
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Cutoff

/-!
# The 2-form that removes the singular curves

Archimedean step: T3 TurnSection.TubeFrame.exists_form
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The vector field `W` transforms like a 2-form under `Γ` on the set `O`. -/
def InvariantField (Γ : Subgroup SL2C) (O : Set (Fin 3 → ℝ)) (W : (Fin 3 → ℝ) → Fin 3 → ℂ) : Prop :=
  ∀ γ : Γ, ∀ p ∈ O, ∀ i, ((γ • p) 2 : ℂ) ^ 3 * W (γ • p) i = (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => γ • q) p (Pi.single j 1) i : ℂ) * W p j

/-- The 2-form `W` is concentrated in the tube and equals the 2-form `h' ∧ h` of the section and the frame of the tube near the curves. The
2-form `V` is the smooth rest of `h' ∧ h`. On the open set `Z` the form `W` vanishes. -/
structure TurnSection.TubeFrame.Form {S : TurnSection Γ} (F : S.TubeFrame) where
  /-- The part near the curves. -/
  W : (Fin 3 → ℝ) → Fin 3 → ℂ
  /-- The smooth part. -/
  V : (Fin 3 → ℝ) → Fin 3 → ℂ
  /-- The set where `W` vanishes. -/
  Z : Set (Fin 3 → ℝ)
  /-- A compact set whose translates contain the support of `W`. -/
  K : Set (Fin 3 → ℝ)
  isOpen : IsOpen Z
  subset : Z ⊆ upperHalfSpace
  cover : ∀ p ∈ upperHalfSpace, p ∈ F.T ∨ p ∈ Z
  notMem : ∀ p ∈ Z, p ∉ S.link
  smul_mem : ∀ γ : Γ, ∀ p ∈ Z, γ • p ∈ Z
  W_smooth : ∀ p ∈ upperHalfSpace \ S.link, ∀ i, ContDiffAt ℝ 1 (fun q => W q i) p
  W_inv : InvariantField Γ (upperHalfSpace \ S.link) W
  W_zero : ∀ p ∈ Z, W p = 0
  K_compact : IsCompact K
  K_subset : K ⊆ upperHalfSpace
  arcs_subset : S.arcs ⊆ K
  W_supp : ∀ p ∈ upperHalfSpace \ S.link, W p ≠ 0 → ∃ γ : Γ, γ • p ∈ K
  W_near : ∀ p ∈ S.link, ∀ᶠ q in 𝓝 p, q ∉ S.link → ∀ β β', IsLift F.b q β → IsLift S.s q β' → W q = wedge (diagForm β' q) (diagForm β q)
  V_smooth : ∀ p ∈ F.T, ∀ i, ContDiffAt ℝ 1 (fun q => V q i) p
  V_inv : InvariantField Γ F.T V
  V_eq : ∀ p ∈ F.T, p ∈ Z → ∀ β β', IsLift F.b p β → IsLift S.s p β' → V p = wedge (diagForm β' p) (diagForm β p)
  density_eq : ∀ p ∈ F.T, p ∉ S.link → ∀ β β', IsLift F.b p β → IsLift S.s p β' → density β' p - div W p = density β p + div V p

/-- **The 2-form exists.** -/
theorem TurnSection.TubeFrame.exists_form [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {S : TurnSection Γ} (F : S.TubeFrame) : Nonempty F.Form := by
  have hlink : ∀ (γ : Γ) (p : Fin 3 → ℝ), γ • p ∈ S.link ↔ p ∈ S.link := fun γ p => by
    rw [S.mem_link_iff, S.mem_link_iff]
    constructor
    · rintro ⟨δ, hδ⟩; exact ⟨δ * γ, by rwa [mul_smul]⟩
    · rintro ⟨δ, hδ⟩; exact ⟨δ * γ⁻¹, by rwa [mul_smul, inv_smul_smul]⟩
  have hlo := S.isOpen_compl_link h
  have hsu : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  let O : Set (Fin 3 → ℝ) := F.T ∩ (upperHalfSpace \ S.link)
  have hO : IsOpen O := F.isOpen.inter hlo
  obtain ⟨W₀, w1, w2, w3⟩ := exists_wedgeField (Γ := Γ) hO (fun p hp => hp.2.1) (fun γ p hp => ⟨F.smul_mem γ p hp.1, hsu γ p hp.2.1, fun h1 => hp.2.2 ((hlink γ p).1 h1)⟩)
    (u := F.b) (u' := S.s) (fun p hp => F.lift p hp.1) (fun p hp => S.lift p hp.2) (fun γ p hp => F.equivariant γ p hp.1) fun γ p hp => S.equivariant γ γ.2 p hp.2
  have harcs : S.arcs ⊆ F.T := fun p hp => F.link_subset ((S.mem_link_iff p).2 ⟨1, by rwa [one_smul]⟩)
  obtain ⟨η, η1, η2, η3, η4, K, k1, k2, k3, k4⟩ := exists_invariant_cutoff h hfree S.isCompact_arcs harcs F.isOpen F.subset F.smul_mem
  have hsm : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ContinuousAt (fun q : Fin 3 → ℝ => γ • q) p := fun γ p hp => (contDiffAt_smul γ hp).continuousAt
  have hηl : ∀ p ∈ S.link, ∀ᶠ q in 𝓝 p, η q = 1 := fun p hp => by
    obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 hp
    filter_upwards [(hsm γ p (F.subset (F.link_subset hp))).eventually (η3 _ hγ)] with q hq
    rwa [η2] at hq
  have hηc : ∀ p ∈ upperHalfSpace, ContDiffAt ℝ 1 (fun q => (η q : ℂ)) p := fun p hp =>
    Complex.ofRealCLM.contDiff.contDiffAt.comp p ((η1.contDiffAt (isOpen_upperHalfSpace.mem_nhds hp)).of_le (by norm_num))
  have hOT : ∀ p ∈ F.T, p ∉ S.link → p ∈ O := fun p hp hl => ⟨hp, F.subset hp, hl⟩
  refine ⟨{ W := fun p i => (η p : ℂ) * W₀ p i, V := fun p i => (1 - (η p : ℂ)) * W₀ p i, Z := {p | p ∈ upperHalfSpace ∧ ∀ᶠ q in 𝓝 p, η q = 0}, K := K
            isOpen := isOpen_iff_mem_nhds.2 ?_, subset := fun p hp => hp.1, cover := ?_, notMem := ?_, smul_mem := ?_, W_smooth := ?_, W_inv := ?_
            W_zero := ?_, K_compact := k1, K_subset := k3.trans F.subset, arcs_subset := k2, W_supp := ?_, W_near := ?_, V_smooth := ?_, V_inv := ?_
            V_eq := ?_, density_eq := ?_ }⟩
  · rintro p ⟨hp, h1⟩
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp, h1.eventually_nhds] with q a b using ⟨a, b⟩
  · intro p hp
    by_cases h1 : p ∈ F.T
    exacts [Or.inl h1, Or.inr ⟨hp, η4 p hp h1⟩]
  · rintro p ⟨-, h1⟩ hl
    exact zero_ne_one (h1.self_of_nhds.symm.trans (hηl p hl).self_of_nhds)
  · rintro γ p ⟨hp, h1⟩
    refine ⟨hsu γ p hp, ?_⟩
    have h2 := (hsm γ⁻¹ _ (hsu γ p hp)).eventually (show ∀ᶠ q in 𝓝 (γ⁻¹ • γ • p), η q = 0 by rwa [inv_smul_smul])
    filter_upwards [h2] with q hq
    rwa [η2] at hq
  · intro p hp i
    by_cases h1 : p ∈ F.T
    · exact (hηc p hp.1).mul (w2 p ⟨h1, hp⟩ i)
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [η4 p hp.1 h1] with q hq
      rw [hq]; simp
  · intro γ p hp i
    simp only [η2]
    by_cases h1 : p ∈ F.T
    · have h2 := w3 γ p ⟨h1, hp⟩ i
      rw [mul_left_comm, h2, mul_left_comm, Finset.mul_sum]
      congr 1
      exact Finset.sum_congr rfl fun j _ => by ring
    · rw [(η4 p hp.1 h1).self_of_nhds]; simp
  · rintro p ⟨-, h1⟩
    funext i
    simp [h1.self_of_nhds]
  · intro p _ h1
    refine k4 p fun h2 => h1 ?_
    funext i; simp [h2]
  · intro p hp
    filter_upwards [hηl p hp, F.isOpen.mem_nhds (F.link_subset hp)] with q h1 h2 h3 β β' h4 h5
    funext i
    rw [h1, (w1 q (hOT q h2 h3) β β' h4 h5).self_of_nhds]; simp
  · intro p hp i
    by_cases h1 : p ∈ S.link
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [hηl p h1] with q hq
      rw [hq]; simp
    · exact (contDiffAt_const.sub (hηc p (F.subset hp))).mul (w2 p (hOT p hp h1) i)
  · intro γ p hp i
    simp only [η2]
    by_cases h1 : p ∈ S.link
    · rw [(hηl p h1).self_of_nhds]; simp
    · have h2 := w3 γ p (hOT p hp h1) i
      rw [mul_left_comm, h2, mul_left_comm, Finset.mul_sum]
      congr 1
      exact Finset.sum_congr rfl fun j _ => by ring
  · rintro p hp ⟨h0, h1⟩ β β' h4 h5
    have hl : p ∉ S.link := fun hl => zero_ne_one (h1.self_of_nhds.symm.trans (hηl p hl).self_of_nhds)
    funext i
    rw [h1.self_of_nhds, (w1 p (hOT p hp hl) β β' h4 h5).self_of_nhds]; simp
  · intro p hp hl β β' h4 h5
    have hpO := hOT p hp hl
    have h6 : ∀ᶠ q in 𝓝 p, ∃ u : Circle, SameFrame (β' q) (β q * rotation u) := by
      filter_upwards [hO.mem_nhds hpO, h4.same, h5.same] with q a b c
      obtain ⟨ζ, hζ⟩ := F.turn q a.1 a.2.2
      refine ⟨ζ⁻¹, c.symm.trans ?_⟩
      have h7 : rotation ζ * rotation ζ⁻¹ = 1 := by
        obtain ⟨a, b, c, d⟩ := rotation_entries ζ
        obtain ⟨a', b', c', d'⟩ := rotation_entries ζ⁻¹
        refine QOU.Core.SlTwoEntries.sl_ext fun i j => ?_
        rw [QOU.Core.SlTwoEntries.mul_entry]
        fin_cases i <;> fin_cases j <;> simp [a, b, c, d, a', b', c', d', -Complex.star_def]
      have h8 := b.mul_right (rotation ζ⁻¹)
      rwa [hζ, mul_assoc, h7, mul_one] at h8
    have h7 := (density_turn h4.contDiffAt h5.contDiffAt h6).2.2
    have h8 : div (fun q => wedge (diagForm β' q) (diagForm β q)) p = div W₀ p :=
      Finset.sum_congr rfl fun i _ => by rw [Filter.EventuallyEq.fderiv_eq ((w1 p hpO β β' h4 h5).mono fun q hq => (congrFun hq i).symm)]
    have h9 : div (fun p i => (η p : ℂ) * W₀ p i) p + div (fun p i => (1 - (η p : ℂ)) * W₀ p i) p = div W₀ p := by
      simp only [div]
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      have a := (hηc p hpO.2.1).mul (w2 p hpO i)
      have b := (contDiffAt_const (c := (1 : ℂ)) |>.sub (hηc p hpO.2.1)).mul (w2 p hpO i)
      have c := fderiv_fun_add (a.differentiableAt one_ne_zero) (b.differentiableAt one_ne_zero)
      rw [← ContinuousLinearMap.add_apply, ← c]
      congr 2
      funext q; ring
    rw [h7, h8]
    linear_combination -h9

end QOU.HyperbolicVolume.Neumann
