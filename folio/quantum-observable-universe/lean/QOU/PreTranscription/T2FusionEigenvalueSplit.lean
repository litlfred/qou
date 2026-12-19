import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

/-!
# Stage `T2`: the monodromy eigenvalue split labels the summands of `V_1 ⊗ V_a`

Setting.  In a ribbon category let the simple `V_c` carry the twist scalar `θ_c = u^{K c}` with
`K c = c(c+2)` (the `sl₂` Casimir exponent, forced by `θ_1 = u³`, see `T2TwistForcedByGenerator`).
On a simple summand `V_c ⊆ V_1 ⊗ V_a` the monodromy `β_{a,1} β_{1,a}` is the scalar
`θ_c / (θ_1 θ_a) = u^{m a c}` with `m a c = K c − K a − K 1`.

Proved (pure integer arithmetic, no ring, no category):
* `m_succ`, `m_pred`: the exponents of the two expected summands are `2a` and `−2a−4`;
* `m_distinct`: they differ for every natural `a`, so the two monodromy eigenvalues separate the
  summands (when `u` has no relation `u^{2a} = u^{−2a−4}`, a hypothesis on `u`);
* `label_forced_succ`, `label_forced_pred`: if a natural label `c` has monodromy exponent `2a`
  (resp. `−2a−4`) then `c = a+1` (resp. `c + 1 = a`).

NOT proved here, and necessary for the fusion rule `V_1 ⊗ V_a ≅ V_{a+1} ⊕ V_{a−1}`: that
`V_1 ⊗ V_a` is semisimple, has exactly two simple summands, and that each exponent occurs.  Those
are the Karoubi/Hecke content wired by the twist-Casimir thread
(`HeckeTemperleyLieb/KaroubiTLFusion`); this file supplies the labelling step that content needs.
No `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2FusionEigenvalueSplit

/-- Casimir exponent `K c = c(c+2)`. -/
def K (c : ℤ) : ℤ := c * (c + 2)

/-- Monodromy exponent of a summand `V_c` of `V_1 ⊗ V_a`. -/
def m (a c : ℤ) : ℤ := K c - K a - K 1

theorem m_succ (a : ℤ) : m a (a + 1) = 2 * a := by unfold m K; ring

theorem m_pred (a : ℤ) : m a (a - 1) = -2 * a - 4 := by unfold m K; ring

theorem m_distinct {a : ℤ} (ha : 0 ≤ a) : m a (a + 1) ≠ m a (a - 1) := by
  rw [m_succ, m_pred]; omega

theorem label_forced_succ {a c : ℤ} (ha : 0 ≤ a) (hc : 0 ≤ c) (h : m a c = 2 * a) : c = a + 1 := by
  unfold m K at h
  have : (c + 1) ^ 2 = (a + 2) ^ 2 := by nlinarith
  have h2 : c + 1 = a + 2 := by
    have := (sq_eq_sq₀ (by omega) (by omega)).mp this
    exact this
  omega

theorem label_forced_pred {a c : ℤ} (ha : 1 ≤ a) (hc : 0 ≤ c) (h : m a c = -2 * a - 4) : c = a - 1 := by
  unfold m K at h
  have : (c + 1) ^ 2 = a ^ 2 := by nlinarith
  have h2 : c + 1 = a := (sq_eq_sq₀ (by omega) (by omega)).mp this
  omega

end QOU.PreTranscription.T2FusionEigenvalueSplit
