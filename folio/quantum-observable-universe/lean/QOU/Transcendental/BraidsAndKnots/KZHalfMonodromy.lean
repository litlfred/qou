import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.CseriesZero
import QOU.Transcendental.BraidsAndKnots.KZComplex.EqOnMulOfIsUnit
import QOU.Core.KZHalfMonodromy
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Half-monodromy of the KZ equation

Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md` (hexagon groundwork).

* `eventuallyEq_of_gauge` — **uniqueness at a puncture.** Two holomorphic germs `K`, `H` at `0`
  with `K 0 = H 0` that both solve `z F' + F A = M(z) F` (with `M` continuous, `M 0 = A`)
  agree near `0`, provided `X ↦ kX − (AX − XA)` is injective for every `k ≥ 1`.  Proof: the
  difference is `z^n g(z)` with `g 0 ≠ 0`; dividing by `z^n` and letting `z → 0` gives
  `n g(0) − [A, g(0)] = 0`.
* `rho` (in `QOU.Core.KZHalfMonodromy`, over any commutative ring), `hasDerivAt_comp_rho` — the Möbius map `ρ(v) = 1 − 1/v` (order three, cycling
  `0 → ∞ → 1 → 0`) pulls a solution of `KZ(X, Y)` back to a solution of `KZ(−X − Y, X)`.
* `log_neg_div` — `log(−z/(1−z)) = log z − iπ − log(1−z)` for `Im z > 0`.
* `half_monodromy` — with `C = −A − B`, the solution of `KZ(C, A)` normalised at `1`, read
  at `1/(1 − z) = ρ(ρ(z))`, equals `G₀^{AB}(z) e^{−iπA}` on
  `T = {Im z > 0, |z| < 1, Re z < 1/2}`.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1

The file is one link of a chain of 11 modules under `KZHalfMonodromy/` (one archimedean step per module, per the precedent of #15725); this one is step 6. Import `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy` for all of them.
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


omit [CompleteSpace R] in
theorem kzΩ_rho (X Y : R) {v : ℂ} (hv0 : v ≠ 0) (hv1 : v ≠ 1) :
    (v ^ 2)⁻¹ • kzΩ X Y (rho v) = kzΩ (-X - Y) X v := by
  have h1 : v - 1 ≠ 0 := sub_ne_zero.mpr hv1
  have e1 : (v ^ 2)⁻¹ * (rho v)⁻¹ = -v⁻¹ + (v - 1)⁻¹ := by
    simp only [rho, Ring.inverse_eq_inv']; field_simp; ring
  have e2 : (v ^ 2)⁻¹ * (rho v - 1)⁻¹ = -v⁻¹ := by
    simp only [rho, Ring.inverse_eq_inv']; field_simp; ring
  simp only [kzΩ, smul_add, smul_smul, e1, e2, smul_sub, add_smul, neg_smul, smul_neg]
  abel






/-- The region `T = {Im z > 0, |z| < 1, Re z < 1/2}` where the half-monodromy is computed. -/
def T : Set ℂ := {z | 0 < z.im} ∩ Metric.ball 0 1 ∩ {z | z.re < 1 / 2}

theorem convex_T : Convex ℝ T :=
  ((convex_halfSpace_gt Complex.imLm.isLinear 0).inter (convex_ball 0 1)).inter
    (convex_halfSpace_lt Complex.reLm.isLinear (1 / 2))

theorem ne_zero_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ≠ 0 := fun h => by simp [h] at hz

theorem ne_one_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ≠ 1 := fun h => by simp [h] at hz

theorem im_neg_div {z : ℂ} : (-z / (1 - z)).im = -z.im / Complex.normSq (1 - z) := by
  rw [Complex.div_im]; simp; ring

end QOU.KZ.KZHalfMonodromy
    all_goals try simp
