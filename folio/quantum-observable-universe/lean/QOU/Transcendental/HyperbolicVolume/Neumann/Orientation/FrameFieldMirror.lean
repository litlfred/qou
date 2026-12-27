import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.ClosedCurveMirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.MeasurePreservingMirror

/-!
# The mirror image of a special singular frame field

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 FrameField.exists_mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem bar_linearFrame (x y t : ℝ) (ht : 0 < t) : bar (linearFrame x y t ht) = linearFrame x (-y) t ht :=
  bar_upper _ x y fun _ => by
    rw [mul_zero, sub_zero]
    exact mul_one_div_cancel (by exact_mod_cast (Real.sqrt_pos.2 ht).ne')

theorem continuous_mirror : Continuous mirror := by
  refine continuous_pi fun i => ?_
  fin_cases i
  exacts [continuous_apply 0, (continuous_apply 1).neg, continuous_apply 2]

theorem contDiff_mirror : ContDiff ℝ (⊤ : ℕ∞) mirror := by
  refine contDiff_pi.2 fun i => ?_
  fin_cases i
  exacts [contDiff_apply ℝ ℝ 0, (contDiff_apply ℝ ℝ 1).neg, contDiff_apply ℝ ℝ 2]

theorem mirror_injective : Function.Injective mirror := fun p q h => by rw [← mirror_mirror p, h, mirror_mirror]

theorem SmoothOn.mirror {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : SmoothOn β U) :
    SmoothOn (fun q => bar (β (Neumann.mirror q))) (Neumann.mirror ⁻¹' U) := fun i j => by
  simp only [bar_entry]
  exact Complex.conjCLE.contDiff.comp_contDiffOn ((h i j).comp contDiff_mirror.contDiffOn fun _ h => h)

/-- **The mirror image of a special singular frame field**, for the complex conjugate group. -/
noncomputable def FrameField.mirror (S : FrameField Γ) : FrameField (Γ.map bar.toMonoidHom) where
  r := S.r
  curve j := (S.curve j).mirror
  embedded := by
    rintro j k x y _ ⟨γ, hγ, rfl⟩ h
    have h' : γ • (S.curve j).point x = (S.curve k).point y := mirror_injective (by
      rw [mirror_smul, ← ClosedCurve.point_mirror, ← ClosedCurve.point_mirror]; exact h)
    obtain ⟨e, m, e1, e2⟩ := S.embedded j k x y γ hγ h'
    exact ⟨e, m, e1, (congrArg bar e2).trans (map_zpow bar _ m)⟩
  s p := bar (S.s (Neumann.mirror p))
  link := Neumann.mirror ⁻¹' S.link
  mem_link p := by
    rw [mem_preimage, S.mem_link]
    constructor
    · rintro ⟨j, x, γ, hγ, e⟩
      exact ⟨j, x, bar γ, ⟨γ, hγ, rfl⟩, by rw [ClosedCurve.point_mirror, ← mirror_smul, ← e, mirror_mirror]⟩
    · rintro ⟨j, x, _, ⟨γ, hγ, rfl⟩, e⟩
      refine ⟨j, x, γ, hγ, mirror_injective ?_⟩
      rw [mirror_mirror, mirror_smul, ← ClosedCurve.point_mirror]; exact e
  base p hp := by rw [bar_smul_origin, S.base (Neumann.mirror p) hp, mirror_mirror]
  smooth p hp := by
    obtain ⟨U, β, hU, hpU, hβ, hs⟩ := S.smooth (Neumann.mirror p) hp
    exact ⟨Neumann.mirror ⁻¹' U, _, hU.preimage continuous_mirror, hpU, hβ.mirror, fun q hq => (hs _ hq).bar⟩
  equivariant := by
    rintro _ ⟨γ, hγ, rfl⟩ p hp
    have h := (S.equivariant γ hγ (Neumann.mirror p) hp).bar
    rw [map_mul] at h
    have e : Neumann.mirror (bar γ • p) = γ • Neumann.mirror p := by rw [mirror_smul, bar_bar]
    show SameFrame (bar (S.s (Neumann.mirror (bar γ • p)))) _
    rw [e]; exact h
  singular j x := by
    obtain ⟨U, β, w, hU, hx, hβ, hw, hb, hz, ht, hi, hs⟩ := S.singular j x
    have hp : ∀ y, Neumann.mirror ((S.curve j).mirror.point y) = (S.curve j).point y := fun y => by
      rw [ClosedCurve.point_mirror, mirror_mirror]
    refine ⟨Neumann.mirror ⁻¹' U, fun q => bar (β (Neumann.mirror q)), fun q => star (w (Neumann.mirror q)), hU.preimage continuous_mirror,
      by rw [mem_preimage, hp]; exact hx, hβ.mirror, Complex.conjCLE.contDiff.comp_contDiffOn (hw.comp contDiff_mirror.contDiffOn fun _ h => h),
      fun q hq => by rw [bar_smul_origin, hb _ hq, mirror_mirror], fun q hq => star_eq_zero.trans (hz _ hq), fun y hy => ?_, ?_, ?_⟩
    · rw [mem_preimage, hp] at hy
      show SameFrame (bar (β (Neumann.mirror ((S.curve j).mirror.point y)))) _
      rw [hp]; exact (ht y hy).bar
    · have e : ∀ k : SL2C, Neumann.mirror ((bar (β ((S.curve j).point x)) * k) • origin) = (β ((S.curve j).point x) * bar k) • origin := fun k => by
        rw [← bar_smul_origin, map_mul, bar_bar]
      simp only [hp, e, bar_boost₂, bar_boost₃]
      rw [deriv_star_comp, deriv_star_comp (fun t => w ((β ((S.curve j).point x) * boost₃ (-t)) • origin)),
        deriv_comp_neg (fun t => w ((β ((S.curve j).point x) * boost₃ t) • origin)), neg_zero]
      refine hi.trans_eq ?_
      simp only [star_neg, Complex.star_def, Complex.mul_im, Complex.neg_im, Complex.neg_re, Complex.conj_re, Complex.conj_im]
      ring
    · rintro q ⟨hq, hl⟩
      obtain ⟨u, h1, h2⟩ := hs _ ⟨hq, hl⟩
      refine ⟨u⁻¹, ?_, ?_⟩
      · have := congrArg star h1
        rw [star_mul', star_pow, show star ((‖w (Neumann.mirror q)‖ : ℝ) : ℂ) = _ from Complex.conj_ofReal _] at this
        rw [norm_star, show ((u⁻¹ : Circle) : ℂ) = star (u : ℂ) from Circle.coe_inv_eq_conj u]
        exact this
      · have := h2.bar
        rwa [map_mul, bar_rotation] at this
  cusp g := by
    rintro ⟨b, hb, _, ⟨γ, hγ, rfl⟩, h⟩
    have h' := h.bar
    rw [map_mul, map_mul, map_inv, bar_slMk 1 b 0 1 _ (by simp)] at h'
    have h'' : SameFrame γ (bar g * slMk 1 (star b) 0 1 (by simp) * (bar g)⁻¹) := by
      have e : slMk (star (1 : ℂ)) (star b) (star (0 : ℂ)) (star (1 : ℂ)) (by simp) = slMk 1 (star b) 0 1 (by simp) := by
        congr 1 <;> simp
      rw [← e]
      exact (bar_bar γ) ▸ h'
    obtain ⟨T, u, hT⟩ := S.cusp (bar g) ⟨star b, star_ne_zero.2 hb, γ, hγ, h''⟩
    refine ⟨T, u⁻¹, fun x y t ht hTt => ?_⟩
    have e : Neumann.mirror (g • ![x, y, t]) = bar g • ![x, -y, t] := mirror_smul _ _
    obtain ⟨h1, h2⟩ := hT x (-y) t ht hTt
    refine ⟨by rw [mem_preimage, e]; exact h1, ?_⟩
    have := h2.bar
    rw [map_mul, map_mul, bar_bar, bar_linearFrame, neg_neg, bar_rotation] at this
    show SameFrame (bar (S.s (Neumann.mirror (g • ![x, y, t])))) _
    rw [e]; exact this

/-- **Every special singular frame field has a mirror image**, for the complex conjugate group. -/
theorem FrameField.exists_mirror (S : FrameField Γ) : ∃ S' : FrameField (Γ.map bar.toMonoidHom), S'.link = Neumann.mirror ⁻¹' S.link ∧
    (∀ p, S'.s p = bar (S.s (Neumann.mirror p))) ∧ ∑ j, (S'.curve j).torsion = star (∑ j, (S.curve j).torsion) :=
  ⟨S.mirror, rfl, fun _ => rfl, by rw [star_sum]; exact Finset.sum_congr rfl fun j _ => (S.curve j).torsion_mirror⟩

end QOU.HyperbolicVolume.Neumann
