/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakBringSchwingerBridge

/-!
# Electroweak Boson Thresholds and the Plancherel Weinberg Angle: the ring-level identities

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.ElectroweakBosonThresholdsAndWeinberg`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace (`QOU.StandardModel`).

The field statements are restated over a commutative ring in integer units (owner ruling
2026-12-07: rationals become integer units, no fractions): a quotient `a / b` is
`a * Ring.inverse b`, a rational constant `6/5`, `1/2` is an integer times the ring inverse of an
integer unit, and every nonvanishing hypothesis `x ≠ 0` is `IsUnit x` (equivalent over a field,
where `Ring.inverse = (·)⁻¹`). The order statements are over an ordered commutative ring, with the
denominators that a field inverts for free assumed to be units.

* `plancherel_zw_gap_poly_eq`, `plancherel_zw_gap_laurent_eq`, `twoMulP_zero_specializations`:
  the dressed `Z/W` gap `h²(13 + 22h² + 9h⁴ + h⁶)` (already division-free; unchanged).
* `plancherelZWRatio`, `plancherelCosSq`, `plancherelSinSq`, `plancherelCotSq` and their identities
  `cos² + sin² = 1`, `cos² · r² = 1`, the unbroken limit, the cotangent bridge.
* The Sirlin relations (`derivedMWSq`, `derivedMZSq`), `M_W²/M_Z² = cos² θ_W · ρ`, the custodial
  equivalence, the zero-spread Higgs anchors and the `v`-independence of the Higgs quartic.
* `twoMulP_pos_of_ordered`, `plancherel_sinSq_mem_unit_interval`: `0 < sin² θ_W < 1` over an
  ordered commutative ring.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.StandardModel

/-! ## Section 1: the dressed `Z/W` gap -/

section GenericCommRing

variable {R : Type*} [CommRing R]

/-- Exact division-free polynomial gap between the quantum-dimension-dressed `Z = T(2,6)` numerator
`2 P₃(h) · (h² + 4)` and the `W = T(2,4)` denominator `2 P₂(h) · 4`:
`twoMulP 3 h * (h ^ 2 + 4) - twoMulP 2 h * 4 = h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6)`. -/
theorem plancherel_zw_gap_poly_eq (h : R) :
    twoMulP 3 h * (h ^ 2 + 4) - twoMulP 2 h * 4 =
      h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) := by
  unfold twoMulP
  ring

/-- Evaluated at `(h, q2) = (q - qi, q + qi)` with `q * qi = 1`, the dressed `Z/W` numerator gap
factors into `h²` times strictly positive even-power coefficients `(13, 22, 9, 1)`. -/
theorem plancherel_zw_gap_laurent_eq (q qi : R) (hinv : q * qi = 1) :
    twoMulP 3 (q - qi) * (q + qi) ^ 2 - twoMulP 2 (q - qi) * 4 =
      (q - qi) ^ 2 *
        (13 + 22 * (q - qi) ^ 2 + 9 * (q - qi) ^ 4 + (q - qi) ^ 6) := by
  rw [qInt2_sq_eq_h_sq_add_four q qi hinv]
  exact plancherel_zw_gap_poly_eq (q - qi)

/-- Unbroken classical specialization (`h = 0`) of the doubled Plancherel polynomials `m = 2, 3, 4`:
`2 P₂(0) = 1`, `2 P₃(0) = 1`, `2 P₄(0) = 1`. -/
theorem twoMulP_zero_specializations :
    twoMulP 2 (0 : R) = 1 ∧ twoMulP 3 (0 : R) = 1 ∧ twoMulP 4 (0 : R) = 1 := by
  unfold twoMulP
  refine ⟨by ring, by ring, by ring⟩

/-! ## Section 2: the Plancherel Weinberg angle and the Higgs anchors, in integer units -/

/-- Bare 2-strand torus-link Plancherel `Z/W` ratio `P₃(h) / P₂(h)` (`W = T(2,4)`, `Z = T(2,6)`). -/
noncomputable def plancherelBareZWRatio (h : R) : R :=
  twoMulP 3 h * Ring.inverse (twoMulP 2 h)

/-- Quantum-dimension-dressed 2-strand torus-link Plancherel `Z/W` mass ratio
`r_ZW(h, q2) = (2 P₃(h) · q2²) / (2 P₂(h) · 4)`. -/
noncomputable def plancherelZWRatio (h q2 : R) : R :=
  twoMulP 3 h * q2 ^ 2 * Ring.inverse (twoMulP 2 h * 4)

/-- On-shell squared Weinberg cosine from the dressed torus-link Plancherel ratio:
`cos² θ_W^Planch(h, q2) = (2 P₂(h) · 4)² / (2 P₃(h) · q2²)²`. -/
noncomputable def plancherelCosSq (h q2 : R) : R :=
  (twoMulP 2 h * 4) ^ 2 * Ring.inverse ((twoMulP 3 h * q2 ^ 2) ^ 2)

/-- On-shell squared Weinberg sine: `sin² θ_W^Planch(h, q2) = 1 - cos² θ_W^Planch(h, q2)`. -/
noncomputable def plancherelSinSq (h q2 : R) : R :=
  1 - plancherelCosSq h q2

/-- Squared Weinberg cotangent:
`cot² θ_W^Planch(h, q2) = (2 P₂(h) · 4)² / ((2 P₃(h) · q2²)² - (2 P₂(h) · 4)²)`. -/
noncomputable def plancherelCotSq (h q2 : R) : R :=
  (twoMulP 2 h * 4) ^ 2 * Ring.inverse ((twoMulP 3 h * q2 ^ 2) ^ 2 - (twoMulP 2 h * 4) ^ 2)

/-- Partition of unity `cos² θ_W + sin² θ_W = 1` over any commutative ring. -/
theorem plancherel_cosSq_add_sinSq (h q2 : R) :
    plancherelCosSq h q2 + plancherelSinSq h q2 = 1 := by
  unfold plancherelSinSq
  ring

/-- Inverse-square relation `plancherelCosSq h q2 * (plancherelZWRatio h q2)² = 1` whenever the
`W` and `Z` Plancherel denominators are units. -/
theorem plancherel_cosSq_mul_zwRatio_sq (h q2 : R)
    (hP2 : IsUnit (twoMulP 2 h)) (hP3 : IsUnit (twoMulP 3 h)) (hq2 : IsUnit q2)
    (h4 : IsUnit (4 : R)) :
    plancherelCosSq h q2 * (plancherelZWRatio h q2) ^ 2 = 1 := by
  unfold plancherelCosSq plancherelZWRatio
  have hW := Ring.mul_inverse_cancel _ (hP2.mul h4)
  have hZ := Ring.mul_inverse_cancel _ (hP3.mul (hq2.pow 2))
  rw [← Ring.inverse_pow]
  linear_combination
    ((twoMulP 2 h * 4) * Ring.inverse (twoMulP 2 h * 4) + 1) *
      (Ring.inverse (twoMulP 3 h * q2 ^ 2) * (twoMulP 3 h * q2 ^ 2)) ^ 2 * hW +
    ((twoMulP 3 h * q2 ^ 2) * Ring.inverse (twoMulP 3 h * q2 ^ 2) + 1) * hZ

/-- Unbroken classical limit (`h = 0`, `q2 = 2`): `plancherelZWRatio 0 2 = 1` and
`plancherelSinSq 0 2 = 0` over any commutative ring in which `4` is a unit. -/
theorem plancherel_classical_unbroken_limit (h4 : IsUnit (4 : R)) :
    plancherelZWRatio (0 : R) 2 = 1 ∧ plancherelSinSq (0 : R) 2 = 0 := by
  unfold plancherelZWRatio plancherelSinSq plancherelCosSq
  rw [twoMulP_zero_specializations.1, twoMulP_zero_specializations.2.1]
  have h22 : (1 : R) * 2 ^ 2 = 4 := by ring
  have h14 : (1 : R) * 4 = 4 := by ring
  rw [h22, h14, Ring.mul_inverse_cancel _ h4, Ring.mul_inverse_cancel _ (h4.pow 2), sub_self]
  exact ⟨rfl, rfl⟩

/-- Algebraic bridge to `WeinbergAngleCategorical`'s cotangent parameterization:
`plancherelSinSq h q2 * (1 + plancherelCotSq h q2) = 1` and
`plancherelCosSq h q2 = plancherelCotSq h q2 * plancherelSinSq h q2`. -/
theorem plancherel_sinSq_cotSq_bridge (h q2 : R)
    (hZ : IsUnit (twoMulP 3 h * q2 ^ 2))
    (hdiff : IsUnit ((twoMulP 3 h * q2 ^ 2) ^ 2 - (twoMulP 2 h * 4) ^ 2)) :
    plancherelSinSq h q2 * (1 + plancherelCotSq h q2) = 1 ∧
    plancherelCosSq h q2 = plancherelCotSq h q2 * plancherelSinSq h q2 := by
  unfold plancherelSinSq plancherelCosSq plancherelCotSq
  set W : R := (twoMulP 2 h * 4) ^ 2
  set Z : R := (twoMulP 3 h * q2 ^ 2) ^ 2
  have hZ2 : Z * Ring.inverse Z = 1 := Ring.mul_inverse_cancel _ (hZ.pow 2)
  have hD : (Z - W) * Ring.inverse (Z - W) = 1 := Ring.mul_inverse_cancel _ hdiff
  set iZ := Ring.inverse Z
  set iD := Ring.inverse (Z - W)
  refine ⟨?_, ?_⟩
  · linear_combination W * iZ * hD - W * iD * hZ2
  · linear_combination W * iD * hZ2 - W * iZ * hD

/-- Radiatively-dressed Sirlin `W`-boson mass squared, with `piAlpha` standing for `π · α_EM(0)`
and `oneSubDeltaR` for `1 - Δr`: `M_W² = (π α_EM · v²) / (sin² θ_W · (1 - Δr))`. -/
noncomputable def derivedMWSq (piAlpha v sinSq oneSubDeltaR : R) : R :=
  piAlpha * v ^ 2 * Ring.inverse (sinSq * oneSubDeltaR)

/-- Radiatively-dressed `Z`-boson mass squared with custodial parameter `ρ`:
`M_Z² = M_W² / (cos² θ_W · ρ)`. -/
noncomputable def derivedMZSq (piAlpha v sinSq cosSq rho oneSubDeltaR : R) : R :=
  derivedMWSq piAlpha v sinSq oneSubDeltaR * Ring.inverse (cosSq * rho)

/-- Cleared Sirlin mass-coupling relation: `M_W² · sin² θ_W · (1 - Δr) = π α_EM · v²`. -/
theorem derived_mwSq_sirlin_relation (piAlpha v sinSq oneSubDeltaR : R)
    (hs : IsUnit sinSq) (hdr : IsUnit oneSubDeltaR) :
    derivedMWSq piAlpha v sinSq oneSubDeltaR * sinSq * oneSubDeltaR = piAlpha * v ^ 2 := by
  unfold derivedMWSq
  have hden := Ring.inverse_mul_cancel _ (hs.mul hdr)
  linear_combination piAlpha * v ^ 2 * hden

/-- `M_W²` is a unit when its factors are. -/
theorem isUnit_derivedMWSq (piAlpha v sinSq oneSubDeltaR : R)
    (hpa : IsUnit piAlpha) (hv : IsUnit v) (hs : IsUnit sinSq) (hdr : IsUnit oneSubDeltaR) :
    IsUnit (derivedMWSq piAlpha v sinSq oneSubDeltaR) :=
  (hpa.mul (hv.pow 2)).mul (hs.mul hdr).ringInverse

/-- **Exact cancellation of `(1 - Δr)`, `π α_EM` and `v²` in `M_W² / M_Z²`:** the ratio
`derivedMWSq / derivedMZSq` is `cos² θ_W · ρ`. -/
theorem derived_mwSq_div_mzSq_eq_cosSq_mul_rho
    (piAlpha v sinSq cosSq rho oneSubDeltaR : R)
    (hpa : IsUnit piAlpha) (hv : IsUnit v) (hs : IsUnit sinSq)
    (hc : IsUnit cosSq) (hrho : IsUnit rho) (hdr : IsUnit oneSubDeltaR) :
    derivedMWSq piAlpha v sinSq oneSubDeltaR *
      Ring.inverse (derivedMZSq piAlpha v sinSq cosSq rho oneSubDeltaR) = cosSq * rho := by
  have hW := isUnit_derivedMWSq piAlpha v sinSq oneSubDeltaR hpa hv hs hdr
  have hcr := hc.mul hrho
  have hZ : IsUnit (derivedMZSq piAlpha v sinSq cosSq rho oneSubDeltaR) :=
    hW.mul hcr.ringInverse
  rw [mul_comm, Ring.inverse_mul_eq_iff_eq_mul _ _ _ hZ]
  unfold derivedMZSq
  have h1 := Ring.mul_inverse_cancel _ hcr
  linear_combination -(derivedMWSq piAlpha v sinSq oneSubDeltaR) * h1

/-- **Custodial `ρ = 1` equivalence:** when `cosSq + sinSq = 1` and the factors are units, the
Sirlin on-shell observable `1 - M_W² / M_Z²` equals `sinSq` iff `rho = 1`. -/
theorem custodial_rho_one_iff_onshell_sinSq
    (piAlpha v sinSq cosSq rho oneSubDeltaR : R)
    (hsum : cosSq + sinSq = 1)
    (hpa : IsUnit piAlpha) (hv : IsUnit v) (hs : IsUnit sinSq)
    (hc : IsUnit cosSq) (hrho : IsUnit rho) (hdr : IsUnit oneSubDeltaR) :
    1 - derivedMWSq piAlpha v sinSq oneSubDeltaR *
        Ring.inverse (derivedMZSq piAlpha v sinSq cosSq rho oneSubDeltaR) = sinSq ↔ rho = 1 := by
  rw [derived_mwSq_div_mzSq_eq_cosSq_mul_rho piAlpha v sinSq cosSq rho oneSubDeltaR
    hpa hv hs hc hrho hdr]
  constructor
  · intro h
    have hcr : cosSq * (rho - 1) = 0 := by linear_combination -h - hsum
    exact sub_eq_zero.mp (hc.mul_right_eq_zero.mp hcr)
  · intro hr1
    rw [hr1, mul_one]
    linear_combination -hsum

/-- `W`-anchored Higgs mass formula from any `W` mass `mW`, in integer units:
`m_H^(W) = mW · (P₄(h) / P₂(h)) · (6 / 5) · (q2 / 2) · cLoop`. -/
noncomputable def derivedHiggsFromW (mW h q2 cLoop : R) : R :=
  mW * (twoMulP 4 h * Ring.inverse (twoMulP 2 h)) * (6 * Ring.inverse 5) *
    (q2 * Ring.inverse 2) * cLoop

/-- `Z`-anchored Higgs mass formula from any `Z` mass `mZ`, in integer units:
`m_H^(Z) = mZ · (P₄(h) / P₃(h)) · (6 / 5) · (2 / q2) · cLoop`. -/
noncomputable def derivedHiggsFromZ (mZ h q2 cLoop : R) : R :=
  mZ * (twoMulP 4 h * Ring.inverse (twoMulP 3 h)) * (6 * Ring.inverse 5) *
    (2 * Ring.inverse q2) * cLoop

/-- **Exact zero-spread Higgs anchor unification:** whenever `mZ = mW * plancherelZWRatio h q2`,
`derivedHiggsFromW` and `derivedHiggsFromZ` agree and their spread vanishes. Over a commutative
ring in which `2`, `P₃(h)` and `q2` are units (the field statement also asked `P₂(h) ≠ 0` and
`5 ≠ 0`, which the identity does not use). -/
theorem derived_higgs_w_eq_z_zero_spread (mW mZ h q2 cLoop : R)
    (hZW : mZ = mW * plancherelZWRatio h q2)
    (hP3 : IsUnit (twoMulP 3 h)) (hq2 : IsUnit q2) (h2 : IsUnit (2 : R)) :
    derivedHiggsFromW mW h q2 cLoop = derivedHiggsFromZ mZ h q2 cLoop ∧
    derivedHiggsFromW mW h q2 cLoop - derivedHiggsFromZ mZ h q2 cLoop = 0 := by
  have heq : derivedHiggsFromW mW h q2 cLoop = derivedHiggsFromZ mZ h q2 cLoop := by
    rw [hZW]
    unfold derivedHiggsFromW derivedHiggsFromZ plancherelZWRatio
    have h4 : (4 : R) = 2 * 2 := by norm_num
    rw [h4, Ring.mul_inverse_rev (twoMulP 2 h) (2 * 2), Ring.mul_inverse_rev 2 2]
    have hx := Ring.mul_inverse_cancel _ hP3
    have hy := Ring.mul_inverse_cancel _ hq2
    have hz := Ring.mul_inverse_cancel _ h2
    set A := mW * twoMulP 4 h * Ring.inverse (twoMulP 2 h) * (6 * Ring.inverse 5) * cLoop
    set x := twoMulP 3 h * Ring.inverse (twoMulP 3 h)
    set y := q2 * Ring.inverse q2
    set z := (2 : R) * Ring.inverse 2
    linear_combination (-(A * Ring.inverse 2 * q2)) * (y * z * hx + z * hy + hz)
  exact ⟨heq, sub_eq_zero.mpr heq⟩

/-- Squared QOU-derived Higgs mass from `(π α_EM, v, sin² θ_W, 1 - Δr, h, q2, cLoop)` in integer
units: `m_H² = M_W² · ((P₄(h) / P₂(h)) · (6 / 5) · (q2 / 2) · cLoop)²`. -/
noncomputable def derivedHiggsSq (piAlpha v sinSq oneSubDeltaR h q2 cLoop : R) : R :=
  derivedMWSq piAlpha v sinSq oneSubDeltaR *
    ((twoMulP 4 h * Ring.inverse (twoMulP 2 h)) * (6 * Ring.inverse 5) *
      (q2 * Ring.inverse 2) * cLoop) ^ 2

/-- **Scale-free derived Higgs quartic self-coupling**, in integer units:
`λ_H = (π α_EM / (2 · sin² θ_W · (1 - Δr))) · ((P₄(h) / P₂(h)) · (6 / 5) · (q2 / 2) · cLoop)²`,
with no dependence on `v`. -/
noncomputable def derivedHiggsQuartic (piAlpha sinSq oneSubDeltaR h q2 cLoop : R) : R :=
  (piAlpha * Ring.inverse (2 * sinSq * oneSubDeltaR)) *
    ((twoMulP 4 h * Ring.inverse (twoMulP 2 h)) * (6 * Ring.inverse 5) *
      (q2 * Ring.inverse 2) * cLoop) ^ 2

/-- **`v`-independence of the Higgs quartic self-coupling:** for every unit weak VEV `v`,
`m_H² / (2 v²)` cancels `v²` and equals `derivedHiggsQuartic`. (The field statement also asked
`sin² θ_W ≠ 0`, `1 - Δr ≠ 0` and `2 ≠ 0`; over a commutative ring the identity needs only `v`.) -/
theorem derived_higgs_quartic_vev_independent
    (piAlpha v sinSq oneSubDeltaR h q2 cLoop : R)
    (hv : IsUnit v) :
    derivedHiggsSq piAlpha v sinSq oneSubDeltaR h q2 cLoop * Ring.inverse (2 * v ^ 2) =
      derivedHiggsQuartic piAlpha sinSq oneSubDeltaR h q2 cLoop := by
  unfold derivedHiggsSq derivedHiggsQuartic derivedMWSq
  rw [Ring.mul_inverse_rev 2 (v ^ 2), mul_assoc 2 sinSq oneSubDeltaR,
    Ring.mul_inverse_rev 2 (sinSq * oneSubDeltaR)]
  have hv2 := Ring.mul_inverse_cancel _ (hv.pow 2)
  linear_combination piAlpha * Ring.inverse (sinSq * oneSubDeltaR) * Ring.inverse 2 *
    ((twoMulP 4 h * Ring.inverse (twoMulP 2 h)) * (6 * Ring.inverse 5) *
      (q2 * Ring.inverse 2) * cLoop) ^ 2 * hv2

end GenericCommRing

/-! ## Section 3: `0 < sin² θ_W < 1` over an ordered commutative ring -/

section OrderedCommRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strictly positive lower bounds `0 < twoMulP m h` (`m = 2, 3, 4`) for every `h` in an ordered
commutative ring. -/
theorem twoMulP_pos_of_ordered (h : R) :
    0 < twoMulP 2 h ∧ 0 < twoMulP 3 h ∧ 0 < twoMulP 4 h := by
  unfold twoMulP
  have h2 : 0 ≤ h ^ 2 := sq_nonneg h
  have h4 : 0 ≤ h ^ 4 := by
    have : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [this]; exact sq_nonneg _
  have h6 : 0 ≤ h ^ 6 := by
    have : h ^ 6 = (h ^ 3) ^ 2 := by ring
    rw [this]; exact sq_nonneg _
  have h8 : 0 ≤ h ^ 8 := by
    have : h ^ 8 = (h ^ 4) ^ 2 := by ring
    rw [this]; exact sq_nonneg _
  refine ⟨by linarith, by linarith, by linarith⟩

/-- In an ordered commutative ring the inverse of a positive unit is positive. -/
theorem ringInverse_pos_of_pos {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel x hu]; exact one_pos) hx.le

/-- **Unit-interval bound `0 < sin² θ_W^Planch < 1` for every unit `q` with `q ≠ q⁻¹`**, over an
ordered commutative ring in which the `W` and `Z` Plancherel denominators are units (automatic in
an ordered field, where they are positive): `1 < plancherelZWRatio (q - q⁻¹) (q + q⁻¹)` and
`0 < plancherelSinSq (q - q⁻¹) (q + q⁻¹) < 1`. -/
theorem plancherel_sinSq_mem_unit_interval (q : R) (hq : IsUnit q)
    (hh : q - Ring.inverse q ≠ 0)
    (hW : IsUnit (twoMulP 2 (q - Ring.inverse q) * 4))
    (hZ : IsUnit (twoMulP 3 (q - Ring.inverse q) * (q + Ring.inverse q) ^ 2)) :
    1 < plancherelZWRatio (q - Ring.inverse q) (q + Ring.inverse q) ∧
    0 < plancherelSinSq (q - Ring.inverse q) (q + Ring.inverse q) ∧
    plancherelSinSq (q - Ring.inverse q) (q + Ring.inverse q) < 1 := by
  set h : R := q - Ring.inverse q
  set q2 : R := q + Ring.inverse q
  have hinv : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  obtain ⟨hP2_pos, hP3_pos, _⟩ := twoMulP_pos_of_ordered h
  have hq2_sq : q2 ^ 2 = h ^ 2 + 4 := qInt2_sq_eq_h_sq_add_four q _ hinv
  have hq2_sq_pos : 0 < q2 ^ 2 := by
    rw [hq2_sq]
    have : 0 ≤ h ^ 2 := sq_nonneg h
    linarith
  have hW_pos : 0 < twoMulP 2 h * 4 := by linarith
  have hZ_pos : 0 < twoMulP 3 h * q2 ^ 2 := mul_pos hP3_pos hq2_sq_pos
  have hh2_pos : 0 < h ^ 2 := by positivity
  have hgap_pos : 0 < twoMulP 3 h * q2 ^ 2 - twoMulP 2 h * 4 := by
    have hgap := plancherel_zw_gap_laurent_eq q _ hinv
    change twoMulP 3 h * q2 ^ 2 - twoMulP 2 h * 4 =
      h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) at hgap
    rw [hgap]
    have h4 : 0 ≤ h ^ 4 := by
      have : h ^ 4 = (h ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    have h6 : 0 ≤ h ^ 6 := by
      have : h ^ 6 = (h ^ 3) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    exact mul_pos hh2_pos (by linarith)
  set W := twoMulP 2 h * 4
  set Z := twoMulP 3 h * q2 ^ 2
  have hiW := ringInverse_pos_of_pos hW_pos hW
  have hiZ := ringInverse_pos_of_pos hZ_pos hZ
  have hWW : W * Ring.inverse W = 1 := Ring.mul_inverse_cancel W hW
  have hZZ : Z * Ring.inverse Z = 1 := Ring.mul_inverse_cancel Z hZ
  have hr_gt1 : 1 < plancherelZWRatio h q2 := by
    show 1 < Z * Ring.inverse W
    have : Z * Ring.inverse W - 1 = (Z - W) * Ring.inverse W := by
      linear_combination hWW
    nlinarith [mul_pos hgap_pos hiW]
  have hcos : plancherelCosSq h q2 = (W * Ring.inverse Z) ^ 2 := by
    show W ^ 2 * Ring.inverse (Z ^ 2) = _
    rw [← Ring.inverse_pow]; ring
  have hcos_pos : 0 < plancherelCosSq h q2 := by
    rw [hcos]; exact pow_pos (mul_pos hW_pos hiZ) 2
  have hWZ_lt1 : W * Ring.inverse Z < 1 := by
    have : 1 - W * Ring.inverse Z = (Z - W) * Ring.inverse Z := by
      linear_combination -hZZ
    nlinarith [mul_pos hgap_pos hiZ]
  have hcos_lt1 : plancherelCosSq h q2 < 1 := by
    rw [hcos]
    have h0 : 0 < W * Ring.inverse Z := mul_pos hW_pos hiZ
    nlinarith
  unfold plancherelSinSq
  exact ⟨hr_gt1, by linarith, by linarith⟩

end OrderedCommRingBounds

end QOU.StandardModel
