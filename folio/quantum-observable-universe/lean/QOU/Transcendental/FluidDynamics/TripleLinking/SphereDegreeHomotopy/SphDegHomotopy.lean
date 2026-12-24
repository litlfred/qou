import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.ExistsStep
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SphDegNear

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `sphDeg_homotopy`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `sphDeg_homotopy`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degree of maps of the 3-torus into the 3-sphere is invariant under continuous homotopies.** -/
theorem sphDeg_homotopy {f g : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g) {H : ℝ × E3 → ℍ[ℝ]} (hH : Continuous H)
    (p : ∀ t, IsPer fun x => H (t, x)) (h1 : ∀ q, ‖H q‖ = 1) (h0f : ∀ x, H (0, x) = f x) (h1g : ∀ x, H (1, x) = g x) :
    sphDeg f = sphDeg g := by
  obtain ⟨N, hN, h⟩ := exists_step hH p (ε := 1 / 4) (by norm_num)
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have pf : IsPer f := fun x i => by simpa [h0f] using p 0 x i
  have pg : IsPer g := fun x i => by simpa [h1g] using p 1 x i
  have hf1 : ∀ x, ‖f x‖ = 1 := fun x => by rw [← h0f, h1]
  have hg1 : ∀ x, ‖g x‖ = 1 := fun x => by rw [← h1g, h1]
  have key : ∀ k : ℕ, k ≤ N → ∃ u : E3 → ℍ[ℝ], ContDiff ℝ 1 u ∧ IsPer u ∧ (∀ x, ‖u x‖ = 1) ∧ (∀ x, ‖u x - H (k / N, x)‖ ≤ 1 / 4) ∧ sphDeg f = sphDeg u := by
    intro k
    induction k with
    | zero => exact fun _ => ⟨f, hf, pf, hf1, fun x => by simp [h0f], rfl⟩
    | succ k ih =>
      intro hk
      obtain ⟨u, hu, pu, u1, uH, ud⟩ := ih (Nat.le_of_succ_le hk)
      obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx (f := fun x => H (((k + 1 : ℕ) : ℝ) / N, x)) (by fun_prop) (p _) (fun x => h1 _)
      obtain ⟨n, hn⟩ := (Gu (1 / 4) (by norm_num)).exists
      refine ⟨G n, (G2 n).of_le (by norm_num), Gp n, G1 n, hn, ud.trans (sphDeg_near hu ((G2 n).of_le (by norm_num)) pu (Gp n) u1 (G1 n) fun x => ?_)⟩
      have hk' : ((k + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast hk
      push_cast at hk'
      have a := h (k / N) ⟨by positivity, (div_le_one hN').2 (by linarith)⟩ (((k + 1 : ℕ) : ℝ) / N)
        ⟨by positivity, (div_le_one hN').2 (by push_cast; linarith)⟩ (by
          rw [← sub_div, abs_div, abs_of_pos hN']; push_cast; simp) x
      calc ‖u x - G n x‖ = ‖(u x - H (k / N, x)) + (H (k / N, x) - H (((k + 1 : ℕ) : ℝ) / N, x)) - (G n x - H (((k + 1 : ℕ) : ℝ) / N, x))‖ := by
            congr 1; abel
        _ ≤ 1 / 4 + 1 / 4 + 1 / 4 := (norm_sub_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add (uH x) a)) (hn x))
        _ ≤ 1 := by norm_num
  obtain ⟨u, hu, pu, u1, uH, ud⟩ := key N le_rfl
  rw [ud]
  refine sphDeg_near hu hg pu pg u1 hg1 fun x => ?_
  have := uH x
  rw [div_self hN'.ne', h1g] at this
  linarith

end QOU.TripleLinking
