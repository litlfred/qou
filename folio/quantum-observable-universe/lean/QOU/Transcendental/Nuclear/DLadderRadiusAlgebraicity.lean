import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.Core.DLadderRadiusAlgebraicity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.QBeta.DLadderRadiusAlgebraicity — the algebraicity backbone of the D-ladder radius

The D-ladder `D(w) = Σ_k d_k w^k` is the Taylor series at `w = 0` of
`D(w) = [log R(q) − log R(1/q)] / (2(q − 1/q))` in the bar-even coordinate
`w = ũ(q)`, and it is **convergent** with radius `ρ = ũ(q*)`, where `q*` is the
real root `> 1` of the irreducible degree-12 factor of the `Δ_net` numerator
(a zero of `Q_b`, hence a logarithmic branch point of `log R`).

This file formalises the **algebraic** skeleton of that statement — the part that
is exact polynomial algebra and real analysis, with no transcendental input:

1. **The clean coordinate.** With `t = q + q⁻¹` the two identities
   `(q−1)²/q = t − 2` and `√(q⁴+q²+1)/(q²+1) = √(t²−1)/t` are exact
   (`sq_sub_one_div_eq_tOf_sub_two`, `sqrt_quartic_div_eq`). They are the reason
   `ũ` is a function of `t` alone — i.e. bar-even — and hence the structural
   reason the split `log R = E(ũ) + h·D(ũ)` into bar-even and bar-odd parts
   exists at all (`h = q − q⁻¹` is bar-odd).

2. **The fold.** In the clean coordinate `ũ(t) = (t−2)·√(t²−1)/t` has
   `dũ/dt = (t³−2)/(t²√(t²−1))` (`hasDerivAt_utilde`), so the only critical
   point on `t > 1` is `t³ = 2` (`deriv_utilde_eq_zero_iff`), with critical value
   `−(t²−1)^{3/2} = −(2^{2/3}−1)^{3/2}` (`utilde_at_fold`, `utilde_at_cbrt_two`).
   That is the `|ũ| = 0.4502` entry of the singularity inventory — the fold the
   earlier search *did* find, and which is **not** the radius.

3. **Degree-12 algebraicity.** `ρ² ` is a root of the degree-12
   `Q(y) = 54289y¹² − 3911138y¹¹ + …` because `t*` is a root of
   `P_t(t) = t¹² − 24t¹⁰ + … + 3728`. The transfer is an exact identity in
   `ℤ[t]` (`QyHom_utilde_eq_Pt_mul_Ct`):
   `Z¹²·Q(Y/Z) = P_t(t)·C(t)` at `Y = (t−2)²(t²−1)`, `Z = t²`, with an explicit
   degree-36 cofactor `C`. Consequently every root of `P_t` is carried to a root
   of `Q` by `t ↦ ũ(t)²` (`Qy_utilde_sq_eq_zero`), and `P_t` has a real root in
   `(2.16108, 2.16109)` by the intermediate value theorem (`exists_root_Pt`),
   at which `0.1427 < ũ < 0.1429` (`utilde_bracket`) — the audit's
   `ρ = 0.142799996644…` to four digits, and strictly below every other entry of
   the `|ũ|` singularity inventory. Together: `exists_real_root_Qy_of_utilde_sq`.
   The two degree-12 polynomials of the audit are themselves linked by
   `q¹²·P_t(q + q⁻¹) = P_q(q)·P_q(−q)` (`Pt_tOf_mul_pow_eq`).

**What is NOT claimed here.** Nothing in this file derives `c₃`, computes any
`d_k`, or asserts that the radius of convergence of `Σ d_k w^k` *equals* the
root located below — that identification is the analytic content of the audit
(a residue computation on `log R`), not algebra, and is not formalised. Nor is
irreducibility of `P_t`, `P_q` or `Q` over `ℚ` claimed (it is true — checked in
`sympy` — but is not proved here). What is proved is the exact algebraic
backbone: the coordinate identities, the fold, and the polynomial transfer
`P_t(t) = 0 ⇒ Q(ũ(t)²) = 0` together with the existence of the real root.

Archimedean step: T2 exists_root_Pt

Per-theorem strangler (shard S1-nuclear): the coordinate `t = q + q⁻¹`, its identities and the
degree-12 polynomial algebra are in `QOU.Core.DLadderRadiusAlgebraicity` (same namespace, over a
commutative ring with units). This file keeps `√`, `ũ`, its fold and the located real root.

Base ring (§7c): the polynomial content is stated over a generic `[CommRing R]`
/ `[Field K]`; only the `√`, ordering and IVT statements specialise to `ℝ`.

-- Ref: [leitner2026] docs/audits/2026-08-09-dladder-is-convergent-radius-is-the-qb-zero.md

The archimedean steps `continuous_Pt`, `sqrt_quartic_div_eq` and `hasDerivAt_utilde` stay here (the last two keep the file's square roots in one place for the half-power ratchet). The other 10 statement(s) of this file are one per module in the `DLadderRadiusAlgebraicity/` chain; import `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.ExistsRealRootQyOfUtildeSq` for all of them.
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-! ## 1. The clean coordinate `t = q + q⁻¹`

The coordinate and its exact identities are in `QOU.Core.DLadderRadiusAlgebraicity`. -/

section RealCoordinate

variable {q : ℝ}

/-- **Second exact coordinate identity, archimedean form:**
`√(q⁴ + q² + 1)/(q² + 1) = √(t² − 1)/t` for `q > 0`, `t = q + q⁻¹`. -/
theorem sqrt_quartic_div_eq (hq : 0 < q) :
    Real.sqrt (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1)
      = Real.sqrt (tOf q ^ 2 - 1) / tOf q := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
  have ht2 : 2 ≤ tOf q := two_le_tOf hq hu
  have htpos : 0 < tOf q := tOf_pos hq hu
  have hs : (0:ℝ) ≤ tOf q ^ 2 - 1 := by nlinarith
  have hquart : q ^ 4 + q ^ 2 + 1 = (tOf q ^ 2 - 1) * q ^ 2 :=
    (tOf_sq_sub_one_mul q hu).symm
  have hden : q ^ 2 + 1 = tOf q * q := (tOf_mul q hu).symm
  rw [hquart, hden, Real.sqrt_mul hs, Real.sqrt_sq hq.le,
    mul_div_mul_right _ _ hq.ne']

end RealCoordinate

/-! ## 2. `ũ` in the clean coordinate, and the fold `t³ = 2` -/

/-- `ũ` as a function of the bar-even coordinate `t`: `ũ(t) = (t − 2)·√(t² − 1)/t`. -/
noncomputable def utilde (t : ℝ) : ℝ := (t - 2) * Real.sqrt (t ^ 2 - 1) / t

/-- **The derivative of `ũ` in the clean coordinate:** `dũ/dt = (t³ − 2)/(t²√(t² − 1))`. -/
theorem hasDerivAt_utilde {t : ℝ} (ht : 1 < t) :
    HasDerivAt utilde ((t ^ 3 - 2) / (t ^ 2 * Real.sqrt (t ^ 2 - 1))) t := by
  have ht0 : t ≠ 0 := by positivity
  have hs : (0:ℝ) < t ^ 2 - 1 := by nlinarith
  have hSpos : 0 < Real.sqrt (t ^ 2 - 1) := Real.sqrt_pos.mpr hs
  have hS2 : Real.sqrt (t ^ 2 - 1) ^ 2 = t ^ 2 - 1 := Real.sq_sqrt hs.le
  have hsq : HasDerivAt (fun x : ℝ => x ^ 2 - 1) (2 * t) t := by
    simpa using ((hasDerivAt_pow 2 t).sub_const 1)
  have hroot : HasDerivAt (fun x : ℝ => Real.sqrt (x ^ 2 - 1))
      (2 * t / (2 * Real.sqrt (t ^ 2 - 1))) t := hsq.sqrt hs.ne'
  have hnum : HasDerivAt (fun x : ℝ => (x - 2) * Real.sqrt (x ^ 2 - 1))
      (1 * Real.sqrt (t ^ 2 - 1) + (t - 2) * (2 * t / (2 * Real.sqrt (t ^ 2 - 1)))) t :=
    ((hasDerivAt_id t).sub_const 2).mul hroot
  have hdiv := hnum.div (hasDerivAt_id t) ht0
  refine hdiv.congr_deriv ?_
  simp only [id_eq]
  field_simp
  rw [hS2]
  ring

/-! ## 3. The degree-12 algebraicity of `ρ²`

`P_q`, `P_t`, `Q`, the transfer identity and the transfer of roots are in
`QOU.Core.DLadderRadiusAlgebraicity`. -/

/-! ## 4. The real root exists: `P_t` changes sign on `(2.161, 2.162)` -/

theorem continuous_Pt : Continuous (fun t : ℝ => Pt t) := by
  simp only [Pt]
  fun_prop

/-- `P_t` has a real root strictly between `2.16108` and `2.16109`
(numerically `t* = 2.161083128024812632…`). -/
theorem exists_root_Pt : ∃ t : ℝ, 216108 / 100000 < t ∧ t < 216109 / 100000 ∧ Pt t = 0 := by
  have hlt : (216108 : ℝ) / 100000 < 216109 / 100000 := by norm_num
  have hpos : 0 < Pt ((216108 : ℝ) / 100000) := by norm_num [Pt]
  have hneg : Pt ((216109 : ℝ) / 100000) < 0 := by norm_num [Pt]
  have hmem : (0 : ℝ) ∈ Set.Ioo (Pt ((216109 : ℝ) / 100000)) (Pt ((216108 : ℝ) / 100000)) :=
    ⟨hneg, hpos⟩
  obtain ⟨t, htmem, hteq⟩ :=
    intermediate_value_Ioo' hlt.le continuous_Pt.continuousOn hmem
  exact ⟨t, htmem.1, htmem.2, hteq⟩

end QOU.QBeta.DLadderRadiusAlgebraicity
