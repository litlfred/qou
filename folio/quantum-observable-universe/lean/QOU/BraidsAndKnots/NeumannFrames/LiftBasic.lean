import QOU.Transcendental.HyperbolicVolume.Neumann.Lift

/-!
# Two lifts at the same point agree up to one sign
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

theorem IsLift.eq_or_neg {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β β' : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) (h' : IsLift u p β') :
    (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q :=
  eventually_eq_or_neg (fun i j => (h'.contDiffAt i j).continuousAt) (fun i j => (h.contDiffAt i j).continuousAt)
    (by filter_upwards [h.same, h'.same] with q h1 h2 using h2.symm.trans h1)

theorem IsLift.eventually {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) :
    ∀ᶠ q in 𝓝 p, IsLift u q β := by
  have h1 : ∀ᶠ q in 𝓝 p, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q :=
    eventually_all.2 fun i => eventually_all.2 fun j => (h.contDiffAt i j).eventually (by simp)
  filter_upwards [h1, h.same.eventually_nhds] with q h2 h3 using ⟨h2, h3⟩

theorem IsLift.neg {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) :
    IsLift u p fun q => -β q :=
  ⟨fun i j => (h.contDiffAt i j).neg, h.same.mono fun q hq => hq.trans (.inr (neg_neg _).symm)⟩

/-- Where `u` is constant up to sign, the constant is a lift. -/
theorem IsLift.const {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {e : SL2C} (h : ∀ᶠ q in 𝓝 p, SameFrame (u q) e) :
    IsLift u p fun _ => e :=
  ⟨fun _ _ => contDiffAt_const, h⟩

/-- A lift of a left translate. -/
theorem IsLift.mul_left {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) (k : SL2C) :
    IsLift (fun q => k * u q) p fun q => k * β q :=
  ⟨fun i j => ((contDiffAt_const.mul (h.contDiffAt 0 j)).add (contDiffAt_const.mul (h.contDiffAt 1 j))).congr_of_eventuallyEq
    (Eventually.of_forall fun q => mul_entry k (β q) i j), h.same.mono fun q hq => hq.mul_left k⟩

/-- A quantity that depends on the germ of a lift, and not on the sign, is a function of the point. -/
theorem exists_of_lift {u : (Fin 3 → ℝ) → SL2C} {S : Set (Fin 3 → ℝ)} (hu : ∀ p ∈ S, ∃ β, IsLift u p β) {Y : Type*} [Nonempty Y]
    (F : ((Fin 3 → ℝ) → SL2C) → (Fin 3 → ℝ) → Y) (hF : ∀ p β β', ((∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) → F β' p = F β p) :
    ∃ W : (Fin 3 → ℝ) → Y, ∀ p ∈ S, ∀ β, IsLift u p β → W p = F β p := by
  choose! b hb using hu
  exact ⟨fun p => F (b p) p, fun p hp β hβ => hF p β (b p) (hβ.eq_or_neg (hb p hp))⟩

end QOU.HyperbolicVolume.Neumann
