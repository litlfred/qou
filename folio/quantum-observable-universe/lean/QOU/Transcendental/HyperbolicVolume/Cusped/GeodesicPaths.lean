import QOU.Transcendental.HyperbolicVolume.Cusped.HoroConvex
import QOU.Transcendental.HyperbolicVolume.Straightening
import MathlibExt.CuspChains.StraightPrism

/-!
# The geodesics between two points of `H³`

The geodesics from `x` to `y` depend continuously on `x` and `y`, respect every group that acts through
`SL₂(ℂ)`, and stay in each horoball that contains `x` and `y` (`geodPaths`).
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.CuspChains

/-- **The geodesics of `H³`**, which stay in the horoballs `horo (u c) < r`. -/
def geodPaths {Γ S : Type} [Group Γ] [MulAction Γ H3]
    (hlift : ∀ a : Γ, ∃ g : SL2, ∀ y : H3, smulH g y = a • y) {u : S → ℝ × ℂ × ℝ}
    (hu : ∀ c, Causal (u c)) (h0 : ∀ c, u c ≠ 0) (r : ℝ) :
    Paths Γ fun c => {y : H3 | horo (u c) y < r} where
  G := ⟨fun x => geodPt x.2.1 x.2.2 x.1, continuous_geodPt (continuous_fst.comp continuous_snd)
    (continuous_snd.comp continuous_snd) continuous_fst⟩
  zero := geodPt_zero
  one := geodPt_one
  smul a s x y := by
    obtain ⟨g, hg⟩ := hlift a
    show geodPt (a • x) (a • y) s = a • geodPt x y s
    rw [← hg, ← hg, ← hg, geodPt_smulH]
  mem c s x y hx hy := by
    let f : Bary (Fin 2) := ⟨fun i => if i = 0 then ⟨1 - s, sub_nonneg.2 s.2.2⟩ else ⟨s, s.2.1⟩, by
      show ∑ i : Fin 2, _ = _
      rw [Fin.sum_univ_two]
      exact NNReal.eq (sub_add_cancel _ _)⟩
    let v : Fin 2 → H3 := fun i => if i = 0 then x else y
    have h1 := horo_straight_lt (hu c) (h0 c) (v := v) (r := r)
      (fun i => by show horo _ (if i = 0 then x else y) < r; split_ifs; exacts [hx, hy]) f
    have h2 : straight v f = geodPt x y s := rayPt_congr (by
      rw [comb, Fin.sum_univ_two]; rfl) _ _ _ _
    rw [h2] at h1
    exact h1

end QOU.HyperbolicVolume
