import QOU.MassTheory.BorromeanLPStability
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Algebra.Ring.Real

/-!
# LP stability of the Borromean element at `z_D`, over `ℝ`

The ring-first file `QOU/MassTheory/BorromeanLPStability.lean` proves, over every ordered
commutative ring, that the Borromean element is LP-stable at `z = q³/(q² + 1)`,
`h = q − q⁻¹` exactly when `sigmaPoly q ≤ 0`, that these `q > 1` form an initial segment, and
that `sigmaPoly` has at most one root `q > 1`. This file adds the one archimedean step: over
`ℝ`, `sigmaPoly` has a root `q*` in `(31/20, 311/200)` (intermediate value theorem), and the
element is LP-stable for `q > 1` exactly when `q ≤ q*`.
-/

namespace QOU.BorromeanNF

/-- **The threshold exists.** Over `ℝ` there is `q* ∈ (31/20, 311/200)` with
    `sigmaPoly q* = 0`, and for every `q > 1` the Borromean element is LP-stable at
    `z = q³/(q² + 1)`, `h = q − q⁻¹` exactly when `q ≤ q*`. -/
theorem borromean_lpStable_zD_real :
    ∃ qs : ℝ, 31 / 20 < qs ∧ qs < 311 / 200 ∧ sigmaPoly qs = 0 ∧
      ∀ q : ℝ, 1 < q → (BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) ↔ q ≤ qs) := by
  have hcont : ContinuousOn (fun x : ℝ => sigmaPoly x) (Set.Icc (31 / 20) (311 / 200)) := by
    unfold sigmaPoly; fun_prop
  have lo : sigmaPoly (31 / 20 : ℝ) < 0 := by norm_num [sigmaPoly]
  have hi : 0 < sigmaPoly (311 / 200 : ℝ) := by norm_num [sigmaPoly]
  obtain ⟨qs, ⟨h1, h2⟩, h0⟩ :=
    intermediate_value_Ioo (by norm_num : (31 / 20 : ℝ) ≤ 311 / 200) hcont ⟨lo, hi⟩
  refine ⟨qs, h1, h2, h0, fun q hq => ?_⟩
  rw [borromean_lpStable_zD_iff q q⁻¹ _ hq (mul_inv_cancel₀ (by positivity))
    (div_mul_cancel₀ _ (by positivity))]
  have hqs : (1 : ℝ) < qs := by linarith
  constructor
  · intro hP
    by_contra hlt
    push_neg at hlt
    have := sigmaPoly_neg_of_lt hqs hlt hP
    linarith
  · intro hle
    exact sigmaPoly_nonpos_of_le hq hle h0.le

end QOU.BorromeanNF
