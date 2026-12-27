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
`δ = Δm/M_N` conjectured in `ident:flavor-split-aether-mass`.

Per the transcendental boundary ruling (`qou-dk7p`), this algebraic module works
over an arbitrary ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
(and any `[Field K]` for the rational interface definitions), with the logarithm
entering solely as a symbol `L : K → K` equipped with its algebraic tangent/order
cut `IsLogCut L` (zero `Real.log` or analytic imports).

## What is proved here, sorry-free

* `interfaceFactor_half` — the **exact** algebraic identity
  `z_D(q) − h(q)/2 = (q⁴+1)/(2q(q²+1))` over every ordered field `K`.
* `bondL_strictMono` — `t ↦ L(q,t)` is **strictly increasing** on the
  admissible weight range for every `IsLogCut L` satisfying the gap hypothesis `hgap` over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`.
* The overshoot `E₀·L(q₀,t) > 1.25 · B_AME(²H)` and its converse (`t ≤ 0.4`) are evaluations
  at `q₀` and at measured `mₑ`, `B_AME(²H)`; they are retired from Lean (owner card 2026-12-11)
  and stated in prose and in the overshoot probe (§5).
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
- [leitner2026] ident:flavor-split-aether-mass (leading `δ(q)`)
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
(`ident:flavor-split-aether-mass`, `_li_2_q_util.flavor_split_leading`). -/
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
`L_bond(q,t) = −L(f(q,t)) + (t − ½)·L(1 − h(q))` with `½ = Ring.inverse 2`.  Over an ordered
field it is `bondL` (`bondLR_eq_bondL`). -/
noncomputable def bondLR (L : K → K) (q t : K) : K :=
  -L (interfaceFactorR q t) + (t - Ring.inverse 2) * L (1 - hqR q)

/-- **The bond energy is strictly increasing in the colour weight `t`**, over any ordered
commutative ring.  No unit hypothesis: the weight enters linearly. -/
theorem bondLR_strictMono {L : K → K} (hL : IsLogCut L) {q : K}
    (hh0 : 0 < hqR q) (hh1 : hqR q < 1)
    {t₁ t₂ : K} (hlt : t₁ < t₂) (hpos : 0 < interfaceFactorR q t₂)
    (hgap : (t₂ - t₁) * (-L (1 - hqR q)) < L (interfaceFactorR q t₁) - L (interfaceFactorR q t₂)) :
    bondLR L q t₁ < bondLR L q t₂ := by
  have _ := hpos
  unfold bondLR
  nlinarith [hgap]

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
  have et : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have ea : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ hq2
  unfold interfaceFactor zD hq QStep.stepTwo
  simp only [div_eq_mul_inv, mul_inv, one_mul]
  generalize (2 : K)⁻¹ = t at et ⊢
  generalize q⁻¹ = v at ev ⊢
  generalize (q ^ 2 + 1)⁻¹ = a at ea ⊢
  linear_combination (-a*q^3) * et + (-2*a*q^3*t + q*t) * ev + (q^2*t*v - t*v) * ea

theorem IsLogCut.map_inv {L : K → K} (hL : IsLogCut L) {x : K} (hx : 0 < x) :
    L x⁻¹ = -L x := by
  have h := hL.map_mul_pos hx (inv_pos.mpr hx)
  rw [mul_inv_cancel₀ hx.ne', hL.map_one] at h
  linarith

/-- Writhe-normalised per-bond log-suppression
`L_bond(q,t) = −L(f(q,t)) + (t − ½)·L(1 − h(q))`.
The writhe sign agrees with the production bond form `−ln(z + d) − (e/2)·ln(1 − h)` (pp `e = +1`, nn
`e = −1`, `t = 0, 1`) and with `InterfaceScalar` (bean `qou-fi1p`, owner card 2026-12-19). -/
def bondL (L : K → K) (q t : K) : K :=
  -L (interfaceFactor q t) + (t - 1 / 2) * L (1 - hq q)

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
    {t₁ t₂ : K} (hlt : t₁ < t₂) (hpos : 0 < interfaceFactor q t₂)
    (hgap : (t₂ - t₁) * (-L (1 - hq q)) < L (interfaceFactor q t₁) - L (interfaceFactor q t₂)) :
    bondL L q t₁ < bondL L q t₂ := by
  have _ := hpos
  unfold bondL
  nlinarith [hgap]

/-- **The gap hypothesis is derivable.** For any `IsLogCut L` and any `q` with `0 < h < 1`,
`0 < z_D` and `z_D + h < 1`, and weights `0 ≤ t₁ < t₂` with `f(q,t₂) > 0`,
`(t₂ − t₁)·(−L(1 − h)) < L f(q,t₁) − L f(q,t₂)`.  Only the tangent bound `L x ≤ x − 1` is used,
applied to `f₂/f₁` and to `1/(1 − h)`: `L f₁ − L f₂ ≥ (f₁ − f₂)/f₁ ≥ h(t₂−t₁)/z_D` and
`−L(1 − h) ≤ h/(1 − h) < h/z_D`.  At the substrate `z_D + h ≈ 0.822 < 1`. -/
theorem bondL_gap {L : K → K} (hL : IsLogCut L) {q : K}
    (hh0 : 0 < hq q) (hh1 : hq q < 1) (hz0 : 0 < zD q) (hz : zD q + hq q < 1)
    {t₁ t₂ : K} (ht1 : 0 ≤ t₁) (hlt : t₁ < t₂) (hpos : 0 < interfaceFactor q t₂) :
    (t₂ - t₁) * (-L (1 - hq q)) < L (interfaceFactor q t₁) - L (interfaceFactor q t₂) := by
  have hd : interfaceFactor q t₁ - interfaceFactor q t₂ = hq q * (t₂ - t₁) := by
    unfold interfaceFactor; ring
  have hf2lt : interfaceFactor q t₂ < interfaceFactor q t₁ := by
    have : 0 < hq q * (t₂ - t₁) := mul_pos hh0 (by linarith)
    linarith
  have hf1pos : 0 < interfaceFactor q t₁ := lt_trans hpos hf2lt
  have hf1le : interfaceFactor q t₁ ≤ zD q := by
    unfold interfaceFactor; nlinarith [mul_nonneg hh0.le ht1]
  -- step 1: L f₁ − L f₂ ≥ (f₁ − f₂)/f₁
  have hq2 : 0 < interfaceFactor q t₂ / interfaceFactor q t₁ := div_pos hpos hf1pos
  have e1 : L (interfaceFactor q t₂) =
      L (interfaceFactor q t₁) + L (interfaceFactor q t₂ / interfaceFactor q t₁) := by
    rw [← hL.map_mul_pos hf1pos hq2]
    congr 1
    rw [div_eq_mul_inv, mul_left_comm, mul_inv_cancel₀ hf1pos.ne', mul_one]
  have b1 : L (interfaceFactor q t₂ / interfaceFactor q t₁)
      ≤ interfaceFactor q t₂ / interfaceFactor q t₁ - 1 := hL.le_sub_one hq2
  have hA : (interfaceFactor q t₁ - interfaceFactor q t₂) / interfaceFactor q t₁
      ≤ L (interfaceFactor q t₁) - L (interfaceFactor q t₂) := by
    have : (interfaceFactor q t₁ - interfaceFactor q t₂) / interfaceFactor q t₁
        = 1 - interfaceFactor q t₂ / interfaceFactor q t₁ := by
      rw [sub_div, div_self hf1pos.ne']
    rw [this]; linarith
  have hB : (interfaceFactor q t₁ - interfaceFactor q t₂) / zD q
      ≤ (interfaceFactor q t₁ - interfaceFactor q t₂) / interfaceFactor q t₁ :=
    div_le_div_of_nonneg_left (by linarith) hf1pos hf1le
  -- step 2: −L(1 − h) ≤ h/(1 − h)
  have h1h : 0 < 1 - hq q := by linarith
  have hinv : 0 < 1 / (1 - hq q) := by positivity
  have e2 : L 1 = L (1 - hq q) + L (1 / (1 - hq q)) := by
    rw [← hL.map_mul_pos h1h hinv, mul_one_div_cancel h1h.ne']
  have b2 : L (1 / (1 - hq q)) ≤ 1 / (1 - hq q) - 1 := hL.le_sub_one hinv
  have hC : -L (1 - hq q) ≤ hq q / (1 - hq q) := by
    have : 1 / (1 - hq q) - 1 = hq q / (1 - hq q) := by
      rw [div_sub_one h1h.ne', sub_sub_cancel]
    rw [hL.map_one] at e2
    linarith
  have hD : hq q / (1 - hq q) < hq q / zD q :=
    div_lt_div_of_pos_left hh0 hz0 (by linarith)
  have htpos : 0 < t₂ - t₁ := by linarith
  have hE : (t₂ - t₁) * (-L (1 - hq q)) < (interfaceFactor q t₁ - interfaceFactor q t₂) / zD q := by
    rw [hd]
    have : hq q * (t₂ - t₁) / zD q = (t₂ - t₁) * (hq q / zD q) := by
      simp only [div_eq_mul_inv]; ring
    rw [this]
    calc (t₂ - t₁) * (-L (1 - hq q)) ≤ (t₂ - t₁) * (hq q / (1 - hq q)) :=
          mul_le_mul_of_nonneg_left hC htpos.le
      _ < (t₂ - t₁) * (hq q / zD q) := mul_lt_mul_of_pos_left hD htpos
  linarith

/-! ## §5. The overshoot (evaluation, not Lean)

The numerical overshoot `E₀·L(q₀,t) > 1.25 · B_AME(²H)` for `t ∈ [0.499, ½]`, and its converse
(any `t` reproducing `≤ 2.4 MeV` has `t ≤ 0.4`), used windows on `z_D(q₀)`, `h(q₀)`, the CODATA
`mₑ` and the measured `B_AME(²H)`. They are evaluations at the input `q₀` and at measured values,
so they are retired from Lean (owner card 2026-12-11, "Extend the Dec 7 rule to all"; archived in
fsh-guts, `retired-lean/deuteron-kernel-original-2026-12-11/`). The numbers live in
`computations/deuteron_two_body_kernel_overshoot_probe.py` and in
`docs/audits/2026-08-26-deuteron-two-body-kernel-parameter-free-failure.md`. -/

/-! ## §7. Purely rational derived colour weight bounds over any ordered field `K` -/

end OrderedFieldKernel

end QOU.MassTheory.DeuteronKernel
