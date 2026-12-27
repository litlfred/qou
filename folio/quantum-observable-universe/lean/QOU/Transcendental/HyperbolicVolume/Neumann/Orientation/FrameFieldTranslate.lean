import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.ClosedCurveTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# The translate of a special singular frame field

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 FrameField.exists_translate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem contDiffAt_translate (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : ContDiffAt ℝ (⊤ : ℕ∞) (fun q : Fin 3 → ℝ => g • q) p :=
  (contDiffAt_poincareExt g p hp).1.congr_of_eventuallyEq (by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)

theorem smul_mem_upper {g : SL2C} {p : Fin 3 → ℝ} : g • p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace := mobiusSMul_mem_iff g p

/-- The translate of an open set of the upper half-space. -/
def translateSet (g : SL2C) (U : Set (Fin 3 → ℝ)) : Set (Fin 3 → ℝ) := upperHalfSpace ∩ (fun q => g⁻¹ • q) ⁻¹' U

theorem isOpen_translateSet (g : SL2C) {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) : IsOpen (translateSet g U) :=
  (show ContinuousOn (fun q : Fin 3 → ℝ => g⁻¹ • q) upperHalfSpace from fun _ hq =>
    (contDiffAt_translate g⁻¹ hq).continuousAt.continuousWithinAt).isOpen_inter_preimage isOpen_upperHalfSpace hU

theorem SmoothOn.translate {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : SmoothOn β U) (g : SL2C) :
    SmoothOn (fun q => g * β (g⁻¹ • q)) (translateSet g U) := fun i j => by
  have hc : ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun q => β (g⁻¹ • q) i j) (translateSet g U) := fun i j =>
    (h i j).comp (fun q hq => (contDiffAt_translate g⁻¹ hq.1).contDiffWithinAt) fun _ hq => hq.2
  simp only [mul_entry]
  exact (contDiffOn_const.mul (hc 0 j)).add (contDiffOn_const.mul (hc 1 j))

/-- **The translate of a special singular frame field** by `g`, for the group `g Γ g⁻¹`. -/
noncomputable def FrameField.translate (S : FrameField Γ) (g : SL2C) : FrameField (conjGroup g Γ) where
  r := S.r
  curve j := (S.curve j).translate g
  embedded := by
    rintro j k x y _ ⟨γ, hγ, rfl⟩ h
    have h' : γ • (S.curve j).point x = (S.curve k).point y := by
      have h : (g * γ * g⁻¹) • ((S.curve j).translate g).point x = ((S.curve k).translate g).point y := h
      rw [ClosedCurve.point_translate, ClosedCurve.point_translate, ← mul_smul, inv_mul_cancel_right, mul_smul] at h
      exact MulAction.injective g h
    obtain ⟨e, m, e1, e2⟩ := S.embedded j k x y γ hγ h'
    exact ⟨e, m, e1, (congrArg (MulAut.conj g) e2).trans (map_zpow (MulAut.conj g) _ m)⟩
  s p := g * S.s (g⁻¹ • p)
  link := (fun p => g⁻¹ • p) ⁻¹' S.link
  mem_link p := by
    rw [mem_preimage, S.mem_link]
    constructor
    · rintro ⟨j, x, γ, hγ, e⟩
      refine ⟨j, x, _, ⟨γ, hγ, rfl⟩, ?_⟩
      show p = (g * γ * g⁻¹) • _
      rw [ClosedCurve.point_translate, ← mul_smul, inv_mul_cancel_right, mul_smul, ← e, smul_inv_smul]
    · rintro ⟨j, x, _, ⟨γ, hγ, rfl⟩, e⟩
      refine ⟨j, x, γ, hγ, ?_⟩
      have e : p = (g * γ * g⁻¹) • ((S.curve j).translate g).point x := e
      rw [e, ClosedCurve.point_translate, ← mul_smul, ← mul_smul]; congr 1; group
  base p hp := by rw [mul_smul, S.base _ (smul_mem_upper.2 hp), smul_inv_smul]
  smooth p hp := by
    obtain ⟨U, β, hU, hpU, hβ, hs⟩ := S.smooth (g⁻¹ • p) ⟨smul_mem_upper.2 hp.1, hp.2⟩
    exact ⟨translateSet g U, _, isOpen_translateSet g hU, ⟨hp.1, hpU⟩, hβ.translate g, fun q hq => (hs _ hq.2).mul_left g⟩
  equivariant := by
    rintro _ ⟨γ, hγ, rfl⟩ p hp
    have h := (S.equivariant γ hγ (g⁻¹ • p) ⟨smul_mem_upper.2 hp.1, hp.2⟩).mul_left g
    show SameFrame (g * S.s (g⁻¹ • (g * γ * g⁻¹) • p)) (g * γ * g⁻¹ * (g * S.s (g⁻¹ • p)))
    rw [show g⁻¹ • (g * γ * g⁻¹) • p = γ • g⁻¹ • p by rw [← mul_smul, ← mul_smul]; congr 1; group,
      show g * γ * g⁻¹ * (g * S.s (g⁻¹ • p)) = g * (γ * S.s (g⁻¹ • p)) by group]
    exact h
  singular j x := by
    obtain ⟨U, β, w, hU, hx, hβ, hw, hb, hz, ht, hi, hs⟩ := S.singular j x
    have hp : ∀ y, g⁻¹ • ((S.curve j).translate g).point y = (S.curve j).point y := fun y => by
      rw [ClosedCurve.point_translate, inv_smul_smul]
    have hup : ∀ y, ((S.curve j).translate g).point y ∈ upperHalfSpace := fun y =>
      smul_mem_upper.2 (show origin ∈ upperHalfSpace by simp [origin, upperHalfSpace])
    refine ⟨translateSet g U, fun q => g * β (g⁻¹ • q), fun q => w (g⁻¹ • q), isOpen_translateSet g hU,
      ⟨hup x, by rw [mem_preimage, hp]; exact hx⟩, hβ.translate g,
      hw.comp (fun q hq => (contDiffAt_translate g⁻¹ hq.1).contDiffWithinAt) fun _ hq => hq.2,
      fun q hq => by rw [mul_smul, hb _ hq.2, smul_inv_smul], fun q hq => hz _ hq.2, fun y hy => ?_, ?_, ?_⟩
    · have hy := hy.2
      rw [mem_preimage, hp] at hy
      show SameFrame (g * β (g⁻¹ • ((S.curve j).translate g).point y)) (g * (S.curve j).frame y)
      rw [hp]; exact (ht y hy).mul_left g
    · have e : ∀ k : SL2C, g⁻¹ • ((g * β ((S.curve j).point x) * k) • origin) = (β ((S.curve j).point x) * k) • origin := fun k => by
        rw [← mul_smul]; congr 1; group
      simp only [hp, e]
      exact hi
    · rintro q ⟨hq, hl⟩
      obtain ⟨u, h1, h2⟩ := hs _ ⟨hq.2, hl⟩
      exact ⟨u, h1, by rw [mul_assoc]; exact h2.mul_left g⟩
  cusp k := by
    rintro ⟨b, hb, _, ⟨γ, hγ, rfl⟩, h⟩
    have h' : SameFrame γ (g⁻¹ * k * slMk 1 b 0 1 (by simp) * (g⁻¹ * k)⁻¹) := by
      have h : SameFrame (g * γ * g⁻¹) (k * slMk 1 b 0 1 (by simp) * k⁻¹) := h
      rcases h with h | h
      · exact .inl (by rw [show γ = g⁻¹ * (g * γ * g⁻¹) * g by group, h]; group)
      · refine .inr ?_
        rw [show γ = g⁻¹ * (g * γ * g⁻¹) * g by group, h, mul_neg, neg_mul]; congr 1; group
    obtain ⟨T, u, hT⟩ := S.cusp (g⁻¹ * k) ⟨b, hb, γ, hγ, h'⟩
    refine ⟨T, u, fun x y t ht hTt => ?_⟩
    obtain ⟨h1, h2⟩ := hT x y t ht hTt
    rw [mul_smul] at h1 h2
    refine ⟨h1, ?_⟩
    have := h2.mul_left g
    rwa [show g * (g⁻¹ * k * linearFrame x y t ht * rotation u) = k * linearFrame x y t ht * rotation u by group] at this

/-- **Every special singular frame field has a translate** by `g`, for the group `g Γ g⁻¹`. -/
theorem FrameField.exists_translate (S : FrameField Γ) (g : SL2C) : ∃ S' : FrameField (conjGroup g Γ),
    S'.link = (fun p => g⁻¹ • p) ⁻¹' S.link ∧ (∀ p, S'.s p = g * S.s (g⁻¹ • p)) ∧ ∑ j, (S'.curve j).torsion = ∑ j, (S.curve j).torsion :=
  ⟨S.translate g, rfl, fun _ => rfl, Finset.sum_congr rfl fun j _ => (S.curve j).torsion_translate g⟩

end QOU.HyperbolicVolume.Neumann
