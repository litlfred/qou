import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.IsBigOCoordinate

/-!
# `ℓ(nP)` in the function field: `tendsto_pow_mul_iff`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 tendsto_pow_mul_iff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

/-- The product of a meromorphic function with `(w - z) ^ n` has a limit at `z` exactly when the order
is at least `-n`. -/
theorem tendsto_pow_mul_iff {g : ℂ → ℂ} {z : ℂ} (hm : MeromorphicAt g z) :
    (∃ c, Tendsto (fun w => (w - z) ^ n * g w) (𝓝[≠] z) (𝓝 c)) ↔
      ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt g z := by
  have h1 : AnalyticAt ℂ (fun w : ℂ => (w - z) ^ n) z := (analyticAt_id.sub analyticAt_const).pow n
  have h2 : meromorphicOrderAt (fun w : ℂ => (w - z) ^ n) z = ((n : ℤ) : WithTop ℤ) :=
    (meromorphicOrderAt_eq_int_iff h1.meromorphicAt).2 ⟨fun _ => 1, analyticAt_const, one_ne_zero,
      Eventually.of_forall fun w => by rw [zpow_natCast, smul_eq_mul, mul_one]⟩
  have h3 := meromorphicOrderAt_mul h1.meromorphicAt hm
  refine (tendsto_nhds_iff_meromorphicOrderAt_nonneg (h1.meromorphicAt.mul hm)).trans ?_
  rw [h3, h2]
  induction meromorphicOrderAt g z using WithTop.recTopCoe with
  | top => simp
  | coe o =>
    rw [← WithTop.coe_add, ← WithTop.coe_zero, WithTop.coe_le_coe, WithTop.coe_le_coe]
    omega

end CompactSurface
