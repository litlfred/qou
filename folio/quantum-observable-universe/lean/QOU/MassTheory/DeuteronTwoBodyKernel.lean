import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Push
import QOU.Core.QStep

/-!
# QOU.MassTheory.DeuteronTwoBodyKernel

**The two-body Markov-trace kernel over-binds the deuteron, and no admissible
colour weight in the derived neighbourhood rescues it.**

## What this file is about

The production binding form `B_sym` (`computations/mass_binding_dashboard.py`,
`_bond_type_L`) computes the deuteron — the `A = 2`, `Z = N = 1` nucleus, a
*single* p–n bond with no coordination topology, no cluster structure and no
Coulomb term — as

  `B_sym(²H) = E₀ · L_pn`,
  `E₀ = mₑ / (q₀(q₀−1))`,
  `L_pn = −log(z_D(q₀) − h(q₀)·t) − (t − ½)·log(1 − h(q₀))`,

where `z_D(q) = q³/(q²+1)` is the **convention-D** Markov parameter (owner
ruling R1, 2026-08-15), `h(q) = q − q⁻¹` is the Hecke skein parameter
(`QStep.stepTwo q q⁻¹`), the second term is the Lean-proved writhe
normalisation (`QOU.QBeta.WritheNormalisation`, `(1−h)^(Δe/2)`), and `t` is the
weight of the `σ⁻¹` branch in the p–n colour superposition `(1−t)·σ + t·σ⁻¹`.
The `bring_color_weighted` convention (owner ruling R3) fixes

  `t = ½ − δ(q)/4`,  `δ(q) = (q−1)²(1−q⁻⁴)/3`

— the *bar-symmetric* weight `½`, split by the leading flavour asymmetry
`δ = Δm/M_N` conjectured in `conj:flavor-split-aether-mass`.

Per the transcendental boundary ruling (`qou-dk7p`), this algebraic module works
over an arbitrary ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
(and any `[Field K]` for the rational interface definitions), with the logarithm
entering solely as a symbol `L : K → K` equipped with its algebraic tangent/order
cut `IsLogCut L` (zero `Real.log` or analytic imports).

## What is proved here, sorry-free

* `interfaceFactor_half` — the **exact** algebraic identity
  `z_D(q) − h(q)/2 = (q⁴+1)/(2q(q²+1))` over every ordered field `K`.
* `bondL_strictMono` — `t ↦ L(q,t)` is **strictly increasing** on the
  admissible weight range for every `IsLogCut L` over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`.
* `overshoot_core` / `deuteron_overbinds` — for `q` in the proton-pin interval,
  `mₑ` in the CODATA interval, `0.6931471803 < L 2`, and **any** near-balanced
  weight `t ∈ [0.499, ½]`, `E₀·L(q,t) > 1.25 · B_AME(²H)`.
* `required_weight_far_from_balanced` — conversely, **any** `t` reproducing a
  deuteron binding `≤ 2.4` satisfies `t ≤ 0.4`.
* The bounds on the derived weight `t = ½ − δ/4` on the proton-pin interval are an evaluation
  at the input `q₀`, retired from Lean (owner card 2026-12-11, "Extend the Dec 7 rule to all").

## Scope of the negative — scope (a), NOT scope (b)

Per AGENTS.md §"Before declaring refuted / ruled out / dead end", the result
proved here is a **scope-(a) scope-limited negative**:

> *The two-body Markov-trace kernel `B_sym`, with the convention-D Markov
> parameter and the derived `bring_color_weighted` interface, does not
> reproduce `B_AME(²H)`; it over-binds by `+27 %`, and no interface weight
> within `250 ×` the derived flavour split closes the gap.*

## References

- [jones1987] https://doi.org/10.2307/1971403
- [leitner2026] conj:flavor-split-aether-mass (leading `δ(q)`)
- [leitner2026] `QOU.QBeta.WritheNormalisation` (writhe factor, sorry-free)
- docs/audits/2026-08-25-low-isotope-binding-error-staleness-vs-gap.md §6 GAP-1
- computations/mass_binding_dashboard.py `_bond_type_L` (production form)
- computations/deuteron_two_body_kernel_overshoot_probe.py (the mpf numbers)
-/

set_option autoImplicit false

namespace QOU.MassTheory.DeuteronKernel

/-! ## §1. Rational kernel & algebraic logarithm-cut specification -/

section RationalKernel

variable {K : Type*} [Field K]

/-- **Convention-D** Markov parameter `z_D(q) = q³/(q²+1)` (owner ruling R1,
2026-08-15).  NOT the excised convention-C `√q/(q+1)`. -/
def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- Hecke skein parameter `h(q) = q − q⁻¹`. -/
def hq (q : K) : K := QStep.stepTwo q q⁻¹

/-- Leading flavour split `δ(q) = (q−1)²·(1 − q⁻⁴)/3`
(`conj:flavor-split-aether-mass`, `_li_2_q_util.flavor_split_leading`). -/
def flavorDelta (q : K) : K := (q - 1) ^ 2 * (1 - (q ^ 4)⁻¹) / 3

/-- Interface factor of the p–n bond at colour weight `t`:
`f(q,t) = z_D(q) − h(q)·t`. -/
def interfaceFactor (q t : K) : K := zD q - hq q * t

/-- The derived colour weight `t = ½ − δ(q)/4` (`bring_color_weighted`,
owner ruling R3, 2026-08-15). -/
def tDerived (q : K) : K := 1 / 2 - flavorDelta q / 4

/-- The CAL-1 × CAL-2 energy unit `E₀ = mₑ/(q(q−1))`. -/
def E0 (me q : K) : K := me / (q * (q - 1))

end RationalKernel

section RingKernel

variable {K : Type*} [CommRing K]

/-- Convention-D Markov parameter over a commutative ring: `z_D(q) = q³ · (q² + 1)⁻¹`, the
inverse taken as `Ring.inverse`.  Over a field it is `zD` (`zDR_eq_zD`). -/
noncomputable def zDR (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Hecke skein parameter `h(q) = q − q⁻¹` over a commutative ring (`Ring.inverse q`). -/
noncomputable def hqR (q : K) : K := QStep.stepTwo q (Ring.inverse q)

/-- Interface factor `f(q,t) = z_D(q) − h(q)·t` over a commutative ring. -/
noncomputable def interfaceFactorR (q t : K) : K := zDR q - hqR q * t

end RingKernel

section OrderedRingKernel

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Algebraic logarithm-cut specification on the positive cone of an ordered commutative ring `K`
(`qou-dk7p`: multiplicative on `(0, ∞)`, strictly increasing on `(0, ∞)`, and bounded above by
its tangent line `L x ≤ x - 1`). -/
structure IsLogCut (L : K → K) : Prop where
  map_mul_pos : ∀ {x y : K}, 0 < x → 0 < y → L (x * y) = L x + L y
  strictMono_pos : ∀ {x y : K}, 0 < x → x < y → L x < L y
  le_sub_one : ∀ {x : K}, 0 < x → L x ≤ x - 1

theorem IsLogCut.map_one {L : K → K} (hL : IsLogCut L) : L 1 = 0 := by
  have h := hL.map_mul_pos (zero_lt_one (α := K)) zero_lt_one
  rw [mul_one] at h
  linarith

theorem IsLogCut.neg_of_lt_one {L : K → K} (hL : IsLogCut L) {x : K}
    (hx0 : 0 < x) (hx1 : x < 1) : L x < 0 := by
  calc L x < L 1 := hL.strictMono_pos hx0 hx1
    _ = 0 := hL.map_one

theorem IsLogCut.nonpos_of_le_one {L : K → K} (hL : IsLogCut L) {x : K}
    (hx0 : 0 < x) (hx1 : x ≤ 1) : L x ≤ 0 :=
  (hL.le_sub_one hx0).trans (by linarith)

/-- Writhe-normalised per-bond log-suppression over an ordered commutative ring,
`L_bond(q,t) = −L(f(q,t)) − (t − ½)·L(1 − h(q))` with `½ = Ring.inverse 2`.  Over an ordered
field it is `bondL` (`bondLR_eq_bondL`). -/
noncomputable def bondLR (L : K → K) (q t : K) : K :=
  -L (interfaceFactorR q t) - (t - Ring.inverse 2) * L (1 - hqR q)

/-- **The bond energy is strictly increasing in the colour weight `t`**, over any ordered
commutative ring.  No unit hypothesis: the weight enters linearly. -/
theorem bondLR_strictMono {L : K → K} (hL : IsLogCut L) {q : K}
    (hh0 : 0 < hqR q) (hh1 : hqR q < 1)
    {t₁ t₂ : K} (hlt : t₁ < t₂) (hpos : 0 < interfaceFactorR q t₂) :
    bondLR L q t₁ < bondLR L q t₂ := by
  have hlt' : interfaceFactorR q t₂ < interfaceFactorR q t₁ := by
    unfold interfaceFactorR
    nlinarith [mul_lt_mul_of_pos_left hlt hh0]
  have hlog : L (interfaceFactorR q t₂) < L (interfaceFactorR q t₁) :=
    hL.strictMono_pos hpos hlt'
  have hlw : L (1 - hqR q) < 0 := hL.neg_of_lt_one (by linarith) (by linarith)
  have hw : (t₂ - Ring.inverse 2) * L (1 - hqR q) < (t₁ - Ring.inverse 2) * L (1 - hqR q) :=
    mul_lt_mul_of_neg_right (by linarith) hlw
  unfold bondLR
  linarith

end OrderedRingKernel

section OrderedFieldKernel

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Over a field the ring Markov parameter is `zD`. -/
theorem zDR_eq_zD (q : K) : zDR q = zD q := by
  rw [zDR, zD, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem hqR_eq_hq (q : K) : hqR q = hq q := by
  rw [hqR, hq, Ring.inverse_eq_inv']

theorem interfaceFactorR_eq (q t : K) : interfaceFactorR q t = interfaceFactor q t := by
  rw [interfaceFactorR, interfaceFactor, zDR_eq_zD, hqR_eq_hq]

/-- **The bar-symmetric p–n interface factor has a closed rational form.**
`f = z_D(q) − h(q)/2 = (q⁴+1) / (2q(q²+1))` over every ordered field `K`. -/
theorem interfaceFactor_half {q : K} (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    interfaceFactor q (1 / 2) = (q ^ 4 + 1) / (2 * q * (q ^ 2 + 1)) := by
  unfold interfaceFactor zD hq QStep.stepTwo
  field_simp
  ring

theorem IsLogCut.map_inv {L : K → K} (hL : IsLogCut L) {x : K} (hx : 0 < x) :
    L x⁻¹ = -L x := by
  have h := hL.map_mul_pos hx (inv_pos.mpr hx)
  rw [mul_inv_cancel₀ hx.ne', hL.map_one] at h
  linarith

/-- Writhe-normalised per-bond log-suppression
`L_bond(q,t) = −L(f(q,t)) − (t − ½)·L(1 − h(q))`. -/
def bondL (L : K → K) (q t : K) : K :=
  -L (interfaceFactor q t) - (t - 1 / 2) * L (1 - hq q)

/-- The two-body deuteron binding `B_sym(²H) = E₀ · bondL L q t`. -/
def BSymDeuteron (L : K → K) (me q t : K) : K := E0 me q * bondL L q t

/-- **Over an ordered field the ring bond energy is `bondL`.** -/
theorem bondLR_eq_bondL (L : K → K) (q t : K) : bondLR L q t = bondL L q t := by
  rw [bondLR, bondL, interfaceFactorR_eq, hqR_eq_hq, Ring.inverse_eq_inv', one_div]

/-! ## §2. Two elementary logarithm-cut bounds -/

/-- `−L x ≥ L 2 + 1 − 2x` for `x > 0`.  Tight near `x = ½`, where the deuteron
interface factor sits. -/
theorem neg_log_lower {L : K → K} (hL : IsLogCut L) {x : K} (hx : 0 < x) :
    L 2 + 1 - 2 * x ≤ -L x := by
  have h2x : (0 : K) < 2 * x := by positivity
  have h2 : L (2 * x) ≤ 2 * x - 1 := hL.le_sub_one h2x
  rw [hL.map_mul_pos zero_lt_two hx] at h2
  linarith

/-- `L x ≥ 1 − x⁻¹` for `x > 0`. -/
theorem log_ge_one_sub_inv {L : K → K} (hL : IsLogCut L) {x : K} (hx : 0 < x) :
    1 - x⁻¹ ≤ L x := by
  have h := hL.le_sub_one (inv_pos.mpr hx)
  rw [hL.map_inv hx] at h
  linarith

/-! ## §3. Writhe triviality at `t = ½` -/

/-- The writhe factor is exactly trivial at the bar-symmetric weight `t = ½`. -/
theorem bondL_half (L : K → K) (q : K) :
    bondL L q (1 / 2) = -L (interfaceFactor q (1 / 2)) := by
  unfold bondL
  norm_num

/-! ## §4. Monotonicity of the bond energy in the colour weight -/

/-- **The bond energy is strictly increasing in the colour weight `t`.** -/
theorem bondL_strictMono {L : K → K} (hL : IsLogCut L) {q : K}
    (hh0 : 0 < hq q) (hh1 : hq q < 1)
    {t₁ t₂ : K} (hlt : t₁ < t₂) (hpos : 0 < interfaceFactor q t₂) :
    bondL L q t₁ < bondL L q t₂ := by
  have hlt' : interfaceFactor q t₂ < interfaceFactor q t₁ := by
    unfold interfaceFactor
    nlinarith [mul_lt_mul_of_pos_left hlt hh0]
  have hlog : L (interfaceFactor q t₂) < L (interfaceFactor q t₁) :=
    hL.strictMono_pos hpos hlt'
  have hlw : L (1 - hq q) < 0 := hL.neg_of_lt_one (by linarith) (by linarith)
  have hw : (t₂ - 1 / 2) * L (1 - hq q) < (t₁ - 1 / 2) * L (1 - hq q) :=
    mul_lt_mul_of_neg_right (by linarith) hlw
  unfold bondL
  linarith

/-! ## §5. The overshoot over any ordered field `K` -/

/-- **Numerical core of the deuteron overshoot** over any ordered field `K`. -/
theorem overshoot_core {L : K → K} (hL : IsLogCut L)
    (hlog2 : (0.6931471803 : K) < L 2) {z hh E t B : K}
    (hzlo : (0.6126879 : K) ≤ z) (hzhi : z ≤ 0.6126881)
    (hhlo : (0.2090601 : K) ≤ hh) (hhhi : hh ≤ 0.2090604)
    (hE : (4.185980 : K) ≤ E)
    (htlo : (0.499 : K) ≤ t) (hthi : t ≤ 1 / 2)
    (hB : B ≤ 2.2245666) :
    1.25 * B < E * (-L (z - hh * t) - (t - 1 / 2) * L (1 - hh)) := by
  have hht : (0.2090601 : K) * 0.499 ≤ hh * t :=
    mul_le_mul hhlo htlo (by norm_num) (le_trans (by norm_num : (0 : K) ≤ 0.2090601) hhlo)
  have hht' : hh * t ≤ 0.2090604 * (1 / 2) :=
    mul_le_mul hhhi hthi (le_trans (by norm_num : (0 : K) ≤ 0.499) htlo)
      (le_trans (by norm_num : (0 : K) ≤ 0.2090601) hhlo |>.trans hhhi |>.trans le_rfl)
  have hfhi : z - hh * t ≤ 0.5083672 := by
    have hc : (0.6126881 : K) - 0.2090601 * 0.499 ≤ 0.5083672 := by norm_num
    linarith only [hzhi, hht, hc]
  have hflo : (0.5081577 : K) ≤ z - hh * t := by
    have hc : (0.5081577 : K) ≤ 0.6126879 - 0.2090604 * (1 / 2) := by norm_num
    linarith only [hzlo, hht', hc]
  have hfpos : 0 < z - hh * t := lt_of_lt_of_le (by norm_num) hflo
  have h1 : L 2 + 1 - 2 * (z - hh * t) ≤ -L (z - hh * t) :=
    neg_log_lower hL hfpos
  have hneg : (0.6764127 : K) ≤ -L (z - hh * t) := by
    have h2f : 2 * (z - hh * t) ≤ 2 * 0.5083672 :=
      mul_le_mul_of_nonneg_left hfhi (by norm_num)
    calc (0.6764127 : K)
        ≤ 0.6931471803 + 1 - 2 * 0.5083672 := by norm_num
      _ ≤ L 2 + 1 - 2 * (z - hh * t) := sub_le_sub (add_le_add_right hlog2.le 1) h2f
      _ ≤ -L (z - hh * t) := h1
  have hone : (0 : K) < 1 - hh := by
    have hc : (0 : K) < 1 - 0.2090604 := by norm_num
    linarith only [hhhi, hc]
  have hinv : (1 - hh)⁻¹ ≤ 1.2643192 := by
    rw [inv_le_comm₀ hone (by norm_num)]
    have hc : (1.2643192 : K)⁻¹ ≤ 1 - 0.2090604 := by norm_num
    linarith only [hhhi, hc]
  have hlw : (-0.2643192 : K) ≤ L (1 - hh) := by
    have hlog := log_ge_one_sub_inv hL hone
    have hc : (-0.2643192 : K) ≤ 1 - 1.2643192 := by norm_num
    linarith only [hlog, hinv, hc]
  have hlwn : L (1 - hh) ≤ 0 :=
    hL.nonpos_of_le_one hone (by
      have hc : (1 : K) - 0.2090601 ≤ 1 := by norm_num
      linarith only [hhlo, hc])
  have hwrithe : (-0.0002644 : K) ≤ -(t - 1 / 2) * L (1 - hh) := by
    have hsub_hi : 1 / 2 - t ≤ 0.001 := by
      have hc : (1 : K) / 2 - 0.499 = 0.001 := by norm_num
      linarith only [htlo, hc]
    have hmul : (1 / 2 - t) * (-L (1 - hh)) ≤ 0.001 * 0.2643192 :=
      mul_le_mul hsub_hi (by linarith only [hlw]) (by linarith only [hlwn]) (by norm_num)
    have hc2 : (0.001 : K) * 0.2643192 ≤ 0.0002644 := by norm_num
    have hrew : (1 / 2 - t) * (-L (1 - hh)) = (t - 1 / 2) * L (1 - hh) := by ring
    linarith only [hmul, hc2, hrew]
  have hbond : (0.6761480 : K) ≤
      -L (z - hh * t) - (t - 1 / 2) * L (1 - hh) := by
    have hc : (0.6761480 : K) ≤ 0.6764127 - 0.0002644 := by norm_num
    linarith only [hneg, hwrithe, hc]
  have hprod : (4.185980 : K) * 0.6761480 ≤
      E * (-L (z - hh * t) - (t - 1 / 2) * L (1 - hh)) :=
    mul_le_mul hE hbond (by norm_num) (le_trans (by norm_num : (0 : K) ≤ 4.185980) hE)
  have hB_hi : 1.25 * B < (4.185980 : K) * 0.6761480 := by
    have hc : (1.25 : K) * 2.2245666 < 4.185980 * 0.6761480 := by norm_num
    have hBm : (1.25 : K) * B ≤ 1.25 * 2.2245666 :=
      mul_le_mul_of_nonneg_left hB (by norm_num)
    exact lt_of_le_of_lt hBm hc
  exact lt_of_lt_of_le hB_hi hprod

/-- **The two-body Markov-trace kernel over-binds the deuteron by more than 25 %.** -/
theorem deuteron_overbinds {L : K → K} (hL : IsLogCut L)
    (hlog2 : (0.6931471803 : K) < L 2) {me q t B : K}
    (hzlo : (0.6126879 : K) ≤ zD q) (hzhi : zD q ≤ 0.6126881)
    (hhlo : (0.2090601 : K) ≤ hq q) (hhhi : hq q ≤ 0.2090604)
    (hE : (4.185980 : K) ≤ E0 me q)
    (htlo : (0.499 : K) ≤ t) (hthi : t ≤ 1 / 2)
    (hB : B ≤ 2.2245666) :
    1.25 * B < BSymDeuteron L me q t := by
  unfold BSymDeuteron bondL interfaceFactor
  exact overshoot_core hL hlog2 hzlo hzhi hhlo hhhi hE htlo hthi hB

/-! ## §6. The weight the deuteron would demand -/

/-- **Any colour weight reproducing a deuteron binding of at most `2.4 MeV`
lies at or below `0.4`.** -/
theorem required_weight_far_from_balanced {L : K → K} (hL : IsLogCut L)
    (hlog2 : (0.6931471803 : K) < L 2) {me q t : K}
    (hzlo : (0.6126879 : K) ≤ zD q) (hzhi : zD q ≤ 0.6126881)
    (hhlo : (0.2090601 : K) ≤ hq q) (hhhi : hq q ≤ 0.2090604)
    (hE : (4.185980 : K) ≤ E0 me q)
    (hthi : t ≤ 1 / 2)
    (hbind : BSymDeuteron L me q t ≤ 2.4) :
    t ≤ 0.4 := by
  by_contra hcon
  push_neg at hcon
  set hh := hq q with hhdef
  set z := zD q with hzdef
  set E := E0 me q with hEdef
  have hht : (0.2090601 : K) * 0.4 ≤ hh * t :=
    mul_le_mul hhlo (le_of_lt hcon) (by norm_num) (le_trans (by norm_num : (0 : K) ≤ 0.2090601) hhlo)
  have hht' : hh * t ≤ 0.2090604 * (1 / 2) :=
    mul_le_mul hhhi hthi (le_trans (by norm_num : (0 : K) ≤ 0.4) (le_of_lt hcon))
      (le_trans (by norm_num : (0 : K) ≤ 0.2090601) hhlo |>.trans hhhi |>.trans le_rfl)
  have hfhi : z - hh * t ≤ 0.5290641 := by
    have hc : (0.6126881 : K) - 0.2090601 * 0.4 ≤ 0.5290641 := by norm_num
    linarith only [hzhi, hht, hc]
  have hflo : (0.5081577 : K) ≤ z - hh * t := by
    have hc : (0.5081577 : K) ≤ 0.6126879 - 0.2090604 * (1 / 2) := by norm_num
    linarith only [hzlo, hht', hc]
  have hfpos : (0 : K) < z - hh * t := lt_of_lt_of_le (by norm_num) hflo
  have h1 : L 2 + 1 - 2 * (z - hh * t) ≤ -L (z - hh * t) :=
    neg_log_lower hL hfpos
  have hneg : (0.6350189 : K) ≤ -L (z - hh * t) := by
    have h2f : 2 * (z - hh * t) ≤ 2 * 0.5290641 :=
      mul_le_mul_of_nonneg_left hfhi (by norm_num)
    calc (0.6350189 : K)
        ≤ 0.6931471803 + 1 - 2 * 0.5290641 := by norm_num
      _ ≤ L 2 + 1 - 2 * (z - hh * t) := sub_le_sub (add_le_add_right hlog2.le 1) h2f
      _ ≤ -L (z - hh * t) := h1
  have hone : (0 : K) < 1 - hh := by
    have hc : (0 : K) < 1 - 0.2090604 := by norm_num
    linarith only [hhhi, hc]
  have hinv : (1 - hh)⁻¹ ≤ 1.2643192 := by
    rw [inv_le_comm₀ hone (by norm_num)]
    have hc : (1.2643192 : K)⁻¹ ≤ 1 - 0.2090604 := by norm_num
    linarith only [hhhi, hc]
  have hlw : (-0.2643192 : K) ≤ L (1 - hh) := by
    have hlog := log_ge_one_sub_inv hL hone
    have hc : (-0.2643192 : K) ≤ 1 - 1.2643192 := by norm_num
    linarith only [hlog, hinv, hc]
  have hlwn : L (1 - hh) ≤ 0 :=
    hL.nonpos_of_le_one hone (by
      have hc : (1 : K) - 0.2090601 ≤ 1 := by norm_num
      linarith only [hhlo, hc])
  have hwrithe : (-0.0264320 : K) ≤ -(t - 1 / 2) * L (1 - hh) := by
    have hsub_hi : 1 / 2 - t ≤ 0.1 := by
      have hc : (1 : K) / 2 - 0.4 = 0.1 := by norm_num
      linarith only [hcon, hc]
    have hmul : (1 / 2 - t) * (-L (1 - hh)) ≤ 0.1 * 0.2643192 :=
      mul_le_mul hsub_hi (by linarith only [hlw]) (by linarith only [hlwn]) (by norm_num)
    have hc2 : (0.1 : K) * 0.2643192 ≤ 0.0264320 := by norm_num
    have hrew : (1 / 2 - t) * (-L (1 - hh)) = (t - 1 / 2) * L (1 - hh) := by ring
    linarith only [hmul, hc2, hrew]
  have hbond : (0.6085860 : K) ≤
      -L (z - hh * t) - (t - 1 / 2) * L (1 - hh) := by
    have hc : (0.6085860 : K) ≤ 0.6350189 - 0.0264320 := by norm_num
    linarith only [hneg, hwrithe, hc]
  have hprod : (4.185980 : K) * 0.6085860 ≤
      E * (-L (z - hh * t) - (t - 1 / 2) * L (1 - hh)) :=
    mul_le_mul hE hbond (by norm_num) (le_trans (by norm_num : (0 : K) ≤ 4.185980) hE)
  unfold BSymDeuteron bondL interfaceFactor at hbind
  rw [← hhdef, ← hzdef, ← hEdef] at hbind
  have hc_end : (2.4 : K) < 4.185980 * 0.6085860 := by norm_num
  linarith only [hbind, hprod, hc_end]

/-! ## §7. Purely rational derived colour weight bounds over any ordered field `K` -/

end OrderedFieldKernel

end QOU.MassTheory.DeuteronKernel
