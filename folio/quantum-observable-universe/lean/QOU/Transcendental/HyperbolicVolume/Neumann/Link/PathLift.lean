import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Instances.Matrix

/-!
# A path of frames has a smooth lift

Archimedean step: T2 exists_path_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

theorem mem_sign {c : SL2C} : c ∈ Subgroup.zpowers (-1 : SL2C) ↔ c = 1 ∨ c = -1 := by
  constructor
  · rintro ⟨n, rfl⟩
    show (-1 : SL2C) ^ n = 1 ∨ (-1 : SL2C) ^ n = -1
    have h : (-1 : SL2C) ^ (2 : ℤ) = 1 := by rw [zpow_ofNat, neg_one_sq]
    rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
    · left; rw [zpow_mul, h, one_zpow]
    · right; rw [zpow_add, zpow_mul, h, one_zpow, one_mul, zpow_one]
  · rintro (rfl | rfl)
    exacts [one_mem _, Subgroup.mem_zpowers _]

theorem ne_neg_sl (g : SL2C) : g ≠ -g := fun h => by
  have h0 : ∀ i j, g i j = 0 := fun i j => by
    have h1 : g i j = -(g i j) := (congrArg (fun g : SL2C => g i j) h).trans (by simp)
    linear_combination h1 / 2
  have h1 := sl_det g
  rw [h0, h0 0 1, zero_mul, zero_mul, sub_zero] at h1
  exact zero_ne_one h1

/-- **A path that has smooth lifts locally has a smooth lift.** -/
theorem exists_path_lift {f : ℝ → SL2C}
    (hf : ∀ x, ∃ β : ℝ → SL2C, (∀ i j, ContDiffAt ℝ 2 (fun x => β x i j) x) ∧ ∀ᶠ y in 𝓝 x, SameFrame (f y) (β y)) :
    ∃ F : ℝ → SL2C, (∀ i j, ContDiff ℝ 2 fun x => F x i j) ∧ ∀ x, SameFrame (f x) (F x) := by
  let G := Subgroup.zpowers (-1 : SL2C)
  haveI : Finite G := by
    have h : (G : Set SL2C) ⊆ {1, -1} := fun c hc => mem_sign.1 hc
    exact ((Set.toFinite _).subset h).to_subtype
  haveI : T2Space SL2C := Topology.IsEmbedding.subtypeVal.t2Space
  let π : SL2C → Quotient (MulAction.orbitRel G SL2C) := Quotient.mk _
  have hcov : IsCoveringMap π := MathlibExt.FreeQuotientCovering.isCoveringMap_quotient_of_free fun g x h => Subtype.ext (mul_eq_right.1 (show (g : SL2C) * x = x from h))
  have hπ : ∀ a b, π a = π b ↔ SameFrame a b := fun a b => by
    rw [Quotient.eq, MulAction.orbitRel_apply]
    constructor
    · rintro ⟨g, hg⟩
      rcases mem_sign.1 g.2 with h | h
      · exact Or.inl (by rw [← hg]; show (g : SL2C) * b = b; rw [h, one_mul])
      · exact Or.inr (by rw [← hg]; show (g : SL2C) * b = -b; rw [h, neg_mul, one_mul])
    · rintro (h | h)
      · exact ⟨1, by rw [h]; exact one_smul _ _⟩
      · exact ⟨⟨-1, Subgroup.mem_zpowers _⟩, by rw [h]; show (-1 : SL2C) * b = -b; rw [neg_mul, one_mul]⟩
  have hc : ∀ {β : ℝ → SL2C} {x}, (∀ i j, ContinuousAt (fun x => β x i j) x) → ContinuousAt β x := fun h =>
    Topology.IsInducing.subtypeVal.continuousAt_iff.2 (continuousAt_pi.2 fun i => continuousAt_pi.2 fun j => h i j)
  have hfc : Continuous fun x => π (f x) := continuous_iff_continuousAt.2 fun x => by
    obtain ⟨β, h1, h2⟩ := hf x
    exact (hcov.continuous.continuousAt.comp (hc fun i j => (h1 i j).continuousAt)).congr (h2.mono fun y hy => ((hπ _ _).2 hy).symm)
  obtain ⟨F, ⟨-, hF⟩, -⟩ := hcov.existsUnique_continuousMap_lifts ⟨_, hfc⟩ (0 : ℝ) (f 0) rfl
  have hs : ∀ x, SameFrame (f x) (F x) := fun x => (hπ _ _).1 (congrFun hF x).symm
  have hFc : ∀ i j, Continuous fun x => F x i j := fun i j =>
    continuous_pi_iff.1 (continuous_pi_iff.1 (continuous_subtype_val.comp F.continuous) i) j
  refine ⟨F, fun i j => contDiff_iff_contDiffAt.2 fun x => ?_, hs⟩
  obtain ⟨β, h1, h2⟩ := hf x
  have hn : ∀ g : SL2C, (-g) i j = -(g i j) := fun g => by simp
  rcases eventually_eq_or_neg (fun i j => (hFc i j).continuousAt) (fun i j => (h1 i j).continuousAt)
    (h2.mono fun y hy => SameFrame.trans (SameFrame.symm (hs y)) hy) with h | h
  · exact (h1 i j).congr_of_eventuallyEq (h.mono fun y hy => congrArg (fun g : SL2C => g i j) hy)
  · exact (h1 i j).neg.congr_of_eventuallyEq (h.mono fun y hy => (congrArg (fun g : SL2C => g i j) hy).trans (hn _))

/-- A path that is periodic up to sign has one sign. -/
theorem eq_or_neg_of_path {F G : ℝ → SL2C} (hF : ∀ i j, Continuous fun x => F x i j) (hG : ∀ i j, Continuous fun x => G x i j)
    (h : ∀ x, SameFrame (F x) (G x)) : (∀ x, F x = G x) ∨ ∀ x, F x = -G x := by
  have hop : ∀ {F G : ℝ → SL2C}, (∀ i j, Continuous fun x => F x i j) → (∀ i j, Continuous fun x => G x i j) →
      (∀ x, SameFrame (F x) (G x)) → IsOpen {x | F x = G x} := fun {F G} hF hG h => isOpen_iff_mem_nhds.2 fun x hx => by
    rcases eventually_eq_or_neg (fun i j => (hF i j).continuousAt) (fun i j => (hG i j).continuousAt) (Eventually.of_forall h) with h1 | h1
    · exact h1
    · exact absurd ((show F x = G x from hx).symm.trans h1.self_of_nhds) (ne_neg_sl _)
  have h1 := hop hF hG h
  have h2 : IsOpen {x | F x = G x}ᶜ := isOpen_iff_mem_nhds.2 fun x hx => by
    rcases eventually_eq_or_neg (fun i j => (hF i j).continuousAt) (fun i j => (hG i j).continuousAt) (Eventually.of_forall h) with h1 | h1
    · exact (hx h1.self_of_nhds).elim
    · filter_upwards [h1] with y hy hy' using ne_neg_sl _ ((show F y = G y from hy').symm.trans hy)
  rcases isClopen_iff.1 ⟨⟨h2⟩, h1⟩ with h3 | h3
  · exact Or.inr fun x => (h x).resolve_left fun h4 => (h3 ▸ (show x ∈ {x | F x = G x} from h4) : x ∈ (∅ : Set ℝ))
  · exact Or.inl fun x => (h3 ▸ Set.mem_univ x : x ∈ {x | F x = G x})

end QOU.HyperbolicVolume.Neumann
