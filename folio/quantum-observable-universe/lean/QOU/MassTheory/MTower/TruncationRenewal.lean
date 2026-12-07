import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Ring

/-!
# The `k_λ` cut of the brane tower is a renewal depth

Bean `qou-9f4h`; preregistration `docs/audits/2026-12-07-klambda-renewal-prereg.md`.
Pure algebra over a field, plus uniqueness of limits; no measured value, no `q₀`, no `ε`.

The brane-tower factor truncated at depth `k` is
`Φ^{[≤k]}(z) = ∏_{j=1}^{k} (1 − qi^j z)⁻¹` with `qi = q⁻¹`. The fitted selector `λ ↦ k_λ`
chooses this `k` per Wedderburn block.

* `phiTrunc_renewal` (H1): `Φ^{[≤N+k]}(z) = Φ^{[≤N]}(z) · Φ^{[≤k]}(qiᴺ z)`. The depth beyond `N`
  is the same factor at the argument rescaled by `q^{−N}`: the multiplicative form of
  `LocalityRenewal.slot_renewal`.
* `phi_renewal` (H2): wherever the truncations converge, the infinite-depth value satisfies
  `Φ(z) = Φ^{[≤N]}(z) · Φ(qiᴺ z)` for every `N`. It is determined exactly; no selector enters.
* `phiTrunc_eq_div` (H3): every finite cut is `Φ(z) / Φ(qiᵏ z)`. Choosing `k` is choosing which
  shifted copy of the infinite value to divide out, so renewal fixes `k = ∞` and supplies no
  finite `k`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.TruncationRenewal

open Finset Filter Topology

variable {K : Type*} [Field K]

/-- The brane-tower factor truncated at depth `k`: `∏_{j=1}^{k} (1 − qi^j z)⁻¹`. -/
def phiTrunc (qi z : K) (k : ℕ) : K := ∏ j ∈ range k, (1 - qi ^ (j + 1) * z)⁻¹

@[simp] theorem phiTrunc_zero (qi z : K) : phiTrunc qi z 0 = 1 := by simp [phiTrunc]

/-- **H1, exact renewal of the truncated factor.** -/
theorem phiTrunc_renewal (qi z : K) (N k : ℕ) :
    phiTrunc qi z (N + k) = phiTrunc qi z N * phiTrunc qi (qi ^ N * z) k := by
  unfold phiTrunc
  rw [prod_range_add]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  congr 2
  rw [show N + j + 1 = N + (j + 1) by ring, pow_add]
  ring

/-- The one-step case: the `q`-difference equation of the truncated factor. -/
theorem phiTrunc_succ_left (qi z : K) (k : ℕ) :
    phiTrunc qi z (k + 1) = (1 - qi * z)⁻¹ * phiTrunc qi (qi * z) k := by
  rw [add_comm, phiTrunc_renewal]
  simp [phiTrunc]

section Limit

variable [TopologicalSpace K] [ContinuousMul K] [T2Space K]

/-- **H2, the infinite-depth value, exactly.** If the truncations converge at `z` to `Φ z` and
at `qiᴺ z` to `Φ (qiᴺ z)`, then `Φ z = Φ^{[≤N]}(z) · Φ(qiᴺ z)`. -/
theorem phi_renewal (qi : K) (Φ : K → K) (z : K) (N : ℕ)
    (hz : Tendsto (phiTrunc qi z) atTop (𝓝 (Φ z)))
    (hN : Tendsto (phiTrunc qi (qi ^ N * z)) atTop (𝓝 (Φ (qi ^ N * z)))) :
    Φ z = phiTrunc qi z N * Φ (qi ^ N * z) := by
  have h1 : Tendsto (fun k => phiTrunc qi z (N + k)) atTop (𝓝 (Φ z)) :=
    hz.comp (tendsto_atTop_atTop_of_monotone (fun _ _ h => Nat.add_le_add_left h N)
      fun b => ⟨b, Nat.le_add_left b N⟩)
  have h2 : Tendsto (fun k => phiTrunc qi z (N + k)) atTop
      (𝓝 (phiTrunc qi z N * Φ (qi ^ N * z))) := by
    simp_rw [phiTrunc_renewal]
    exact hN.const_mul _
  exact tendsto_nhds_unique h1 h2

/-- **H3, a finite cut is a quotient of infinite values.** Under the hypotheses of
`phi_renewal`, and where `Φ(qiᵏ z) ≠ 0`, the depth-`k` cut equals `Φ z / Φ(qiᵏ z)`. -/
theorem phiTrunc_eq_div (qi : K) (Φ : K → K) (z : K) (k : ℕ)
    (hz : Tendsto (phiTrunc qi z) atTop (𝓝 (Φ z)))
    (hk : Tendsto (phiTrunc qi (qi ^ k * z)) atTop (𝓝 (Φ (qi ^ k * z))))
    (hne : Φ (qi ^ k * z) ≠ 0) :
    phiTrunc qi z k = Φ z / Φ (qi ^ k * z) := by
  rw [phi_renewal qi Φ z k hz hk, mul_div_assoc, div_self hne, mul_one]

/-- **H3, negative form.** A finite cut reproduces the infinite-depth value only when the
infinite value at the shifted argument is `1`; renewal supplies no finite `k` of its own. -/
theorem phiTrunc_eq_phi_iff (qi : K) (Φ : K → K) (z : K) (k : ℕ)
    (hz : Tendsto (phiTrunc qi z) atTop (𝓝 (Φ z)))
    (hk : Tendsto (phiTrunc qi (qi ^ k * z)) atTop (𝓝 (Φ (qi ^ k * z))))
    (htr : phiTrunc qi z k ≠ 0) :
    phiTrunc qi z k = Φ z ↔ Φ (qi ^ k * z) = 1 := by
  rw [phi_renewal qi Φ z k hz hk]
  constructor
  · intro h
    exact mul_left_cancel₀ htr ((mul_one _).trans h).symm
  · intro h
    rw [h, mul_one]

omit [ContinuousMul K] [T2Space K] in
/-- The hypotheses of `phi_renewal` are inhabited: at `z = 0` every cut is `1`. -/
theorem phiTrunc_tendsto_at_zero (qi : K) : Tendsto (phiTrunc qi 0) atTop (𝓝 1) := by
  have : phiTrunc qi (0 : K) = fun _ => 1 := funext fun k => by simp [phiTrunc]
  rw [this]
  exact tendsto_const_nhds

end Limit

end QOU.MassTheory.MTower.TruncationRenewal
