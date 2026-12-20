import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.IsPLPrismIsoTrack
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 15 of 15: `pushData_of_polyBody`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pushData_of_polyBody
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}
section Prism
variable [FiniteDimensional ℝ E]
variable (hr : ∀ i, 0 < r i) {v : E} (hv : gauge (polySet φ r) v < 1)
include hr hv

end Prism

/-- The track property used for PL isotopies. -/
def HasPLTrack (H : unitInterval → E ≃ₜ E) : Prop := IsPL ℝ fun p : ℝ × E => H (clamp01 p.1) p.2

/-- **A polyhedral body around the Δ-triangle gives a push provider with a PL track.** -/
theorem pushData_of_polyBody [FiniteDimensional ℝ E] {a b c wa wb : E} {R' : Set E}
    (φ : ι → E →ₗ[ℝ] ℝ) (r : ι → ℝ)
    (hr : ∀ i, 0 < r i) (ha : a - midpoint ℝ a b ∈ polySet φ r)
    (hb : b - midpoint ℝ a b ∈ polySet φ r) (hc : ∀ i, φ i (c - midpoint ℝ a b) < r i)
    (hA : ∀ t : ℝ, 0 < t → a + t • wa ∉ {x | x - midpoint ℝ a b ∈ polySet φ r})
    (hB : ∀ t : ℝ, 0 < t → b + t • wb ∉ {x | x - midpoint ℝ a b ∈ polySet φ r})
    (hR : Disjoint R' {x | x - midpoint ℝ a b ∈ polySet φ r}) :
    ∃ (K : Set E) (H : unitInterval → E ≃ₜ E),
      (∀ t : ℝ, 0 < t → a + t • wa ∉ K) ∧ (∀ t : ℝ, 0 < t → b + t • wb ∉ K) ∧ Disjoint R' K ∧
      (Continuous fun p : unitInterval × E => H p.1 p.2) ∧
      (Continuous fun p : unitInterval × E => (H p.1).symm p.2) ∧ (∀ x, H 0 x = x) ∧
      (∀ x, x ∉ interior K → H 1 x = x) ∧
      (∀ u : ℝ, 0 ≤ u → u ≤ 1 / 2 → H 1 ((1 - u) • a + u • b) = (1 - 2 * u) • a + (2 * u) • c) ∧
      (∀ u : ℝ, 1 / 2 ≤ u → u ≤ 1 →
        H 1 ((1 - u) • a + u • b) = (2 - 2 * u) • c + (2 * u - 1) • b) ∧ HasPLTrack H := by
  set m := midpoint ℝ a b
  set S := polySet φ r
  set K : Set E := {x | x - m ∈ S}
  have hcS : Convex ℝ S := convex_polySet
  have h0S : S ∈ nhds (0 : E) := polySet_mem_nhds hr
  have hv : gauge S (c - m) < 1 := by
    rw [gauge_polySet hr]
    refine (Finset.fold_max_lt _).mpr ⟨one_pos, fun i _ => ?_⟩
    rw [div_lt_one (hr i)]
    exact hc i
  have hint : ∀ x, gauge S (x - m) < 1 → x ∈ interior K := by
    intro x hx
    rw [gauge_lt_one_iff_mem_interior hcS h0S] at hx
    exact preimage_interior_subset_interior_preimage (continuous_id.sub continuous_const) hx
  have hgK : ∀ x, x ∉ interior K → 1 ≤ gauge S (x - m) := fun x hx =>
    not_lt.mp fun h => hx (hint x h)
  have hga : gauge S (a - m) = 1 :=
    le_antisymm (gauge_le_one_of_mem ha) (hgK a (not_mem_interior_of_ray hA))
  have hgb : gauge S (b - m) = 1 :=
    le_antisymm (gauge_le_one_of_mem hb) (hgK b (not_mem_interior_of_ray hB))
  refine ⟨K, prismIso hr hv m, hA, hB, hR, continuous_prismIso hr hv m,
    continuous_prismIso_symm hr hv m, prismIso_zero hr hv m, fun x hx => ?_, fun u hu0 hu1 => ?_,
    fun u hu0 hu1 => ?_, isPL_prismIso_track hr hv m⟩
  · rw [prismIso_one, push_of_one_le_gauge _ (hgK x hx)]
    abel
  · have hx : (1 - u) • a + u • b - m = (1 - 2 * u) • (a - m) := by
      simp only [m, midpoint_eq_smul_add, invOf_eq_inv]; module
    rw [prismIso_one, hx, push_smul_of_gauge_eq_one _ hga (by linarith) (by linarith)]
    simp only [m, midpoint_eq_smul_add, invOf_eq_inv]; module
  · have hx : (1 - u) • a + u • b - m = (2 * u - 1) • (b - m) := by
      simp only [m, midpoint_eq_smul_add, invOf_eq_inv]; module
    rw [prismIso_one, hx, push_smul_of_gauge_eq_one _ hgb (by linarith) (by linarith)]
    simp only [m, midpoint_eq_smul_add, invOf_eq_inv]; module

end QOU.MathlibExt.PL
