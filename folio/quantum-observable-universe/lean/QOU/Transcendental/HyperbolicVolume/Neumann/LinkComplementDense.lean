import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The link of a special singular frame field has no interior points

Near the link there is a transverse coordinate `w` that is `0` exactly on the link, and its derivative transverse to the link is not `0`.

Archimedean step: T3 FrameField.exists_notMem_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **Every neighbourhood of a point contains a point outside the link.** -/
theorem FrameField.exists_notMem_link (S : FrameField Γ) {p : Fin 3 → ℝ} {V : Set (Fin 3 → ℝ)} (hV : V ∈ 𝓝 p) :
    ∃ q ∈ V, q ∉ S.link := by
  by_cases hp : p ∈ S.link
  swap
  · exact ⟨p, mem_of_mem_nhds hV, hp⟩
  by_contra hc
  push_neg at hc
  obtain ⟨j, x, γ, hγ, rfl⟩ := (S.mem_link p).1 hp
  obtain ⟨U, β, w, hU, hxU, -, -, hb, hw, -, hpos, -⟩ := S.singular j x
  set P := (S.curve j).point x
  have horig : origin ∈ upperHalfSpace := by simp [origin, upperHalfSpace]
  have hP : P ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).2 horig
  have hb1 : ∀ i k, Continuous fun t : ℝ => boost₂ t i k := fun i k => by
    fin_cases i <;> fin_cases k <;> simp [boost₂, slMk] <;> fun_prop
  have hc1 : Continuous fun t : ℝ => (β P * boost₂ t) • origin := continuous_smul_point (fun i k => by
    simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
    exact (continuous_const.mul (hb1 0 k)).add (continuous_const.mul (hb1 1 k))) horig
  have h0 : (β P * boost₂ 0) • origin = P := by
    have : boost₂ 0 = 1 := by ext i k; fin_cases i <;> fin_cases k <;> simp [boost₂, slMk]
    rw [this, mul_one, hb P hxU]
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hγc : ContinuousAt (fun q => γ • q) P :=
    ((QOU.Archimedean.IdealPoincareGlobalStep.continuousOn_poincareExt γ).continuousAt (hopen.mem_nhds hP)).congr (by
      filter_upwards [hopen.mem_nhds hP] with q hq using (mobiusSMul_of_mem hq).symm)
  have hz : ∀ᶠ t in 𝓝 (0 : ℝ), w ((β P * boost₂ t) • origin) = 0 := by
    have h1 : Tendsto (fun t : ℝ => (β P * boost₂ t) • origin) (𝓝 0) (𝓝 P) := by
      have := hc1.tendsto 0
      rwa [h0] at this
    filter_upwards [h1 (hU.mem_nhds hxU), h1 (hγc hV)] with t h2 h3
    refine (hw _ h2).2 ?_
    obtain ⟨k, y, δ, hδ, e⟩ := (S.mem_link _).1 (hc _ h3)
    refine (S.mem_link _).2 ⟨k, y, γ⁻¹ * δ, Γ.mul_mem (Γ.inv_mem hγ) hδ, ?_⟩
    rw [mul_smul, ← e]
    exact (inv_smul_smul γ _).symm
  have hd : deriv (fun t => w ((β P * boost₂ t) • origin)) 0 = 0 := by
    rw [EventuallyEq.deriv_eq (f := fun _ => (0 : ℂ)) hz, deriv_const]
  rw [hd, star_zero, zero_mul] at hpos
  exact lt_irrefl _ hpos

end QOU.HyperbolicVolume.Neumann
