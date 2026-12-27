import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import BraidKnotOctonion.BorromeanMarkovTrace

/-!
# The neutron's own identity: the convention-D proton identity is isospin-blind

Coordinator brief 2026-11-21, item (2) "m_n by its own identity". Pre-registration:
`computations/probes/mn_own_identity/PREREGISTRATION.md`.

The production proton identity (convention D) is

  `m_p / m_e = 2 (Vol(4₁)/ℏ_q²) F_Bor(q) − 12`,  `F_Bor = tr_M(β_Bor) · [3]_q! / q³`,

with `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`, `h = q − q⁻¹` (`BorromeanMarkovTrace`).
`β_Bor = V³ = (σ₁σ₂⁻¹)³` is the two-photon product of the ruled photon
`γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` (`borromeanV3A_eq_switched_photon_product`).

## What is proved

1. `wholeTrace_eq_trM`: `tr_M(β_Bor)` is the whole-space convention-D quantum trace
   `Tr(K^{⊗3} V³)/[2]³` on `(C²)^{⊗3}`, i.e. the sum over the FOUR `T³` sectors
   `uuu` (`K = q³`), `uud = W_p` (`K = q`), `udd = W_n` (`K = q⁻¹`), `ddd` (`K = q⁻³`):
   `tr_M(β_Bor) = (q³·1 + q·tr_{W_p}(V³) + q⁻¹·tr_{W_n}(V³) + q⁻³·1)/[2]³`.
   The proton identity therefore reads a trace over the whole isospin multiplet, not the
   proton's own weight space.
2. `wholeTrace_reflect`: the weight reflection `K ↦ K⁻¹` (equivalently `u ↔ d`, which carries
   `W_p` to `W_n`) leaves this trace unchanged.
3. `neutron_identity_forces_equal_mass`: the literal neutron analogue `N0` — same element `V³`
   (forced for n and p on three strands, #8636 `isoChar_eq`), the whole-space trace with the
   neutron's flavour roles (`u ↔ d`) — has `F^(n) = F_Bor`, so the proton identity and the
   `N0` neutron identity together force `m_n = m_p`. No numerical value enters.
4. `sector_ratio`: the sector-resolved reading `N1` (leading term ∝ the nucleon's own `T³`
   component, `ε_N = K_N · tr_{W_N}(V³)/[2]³`) gives `F^(n)/F^(p) = q⁻²` exactly — the
   pivot `T_p = q² T_n` of #8734.

## Two-term trace

The covariant all-pairs two-term connected part vanishes on every quark-only word
(`QOU.QBeta.BetaRoutesTwoTerm.pairSum_eq_of_total_eq`: the pair charge is a scalar on each
weight space, so its connected part is zero). Hence on `V³` the two-term trace equals the
one-term trace for the proton and for the neutron alike, and items 1–4 hold verbatim for the
two-term trace. That step is cited, not re-proved here.

## What is NOT claimed

* That `N0` or `N1` is the neutron's mass identity. Both are stated as conjectures
  (`NeutronIdentityN0`, `NeutronIdentityN1`); this file proves what each one implies.
* Anything about `Vol(4₁)`, `ℏ_q` or the muon pin: `mμ` is a free symbol.
* Every statement is over a generic commutative ring `R` (§7c), with `Ring.inverse` for `⁻¹`
  and `IsUnit` for `≠ 0`; the field statements are kept as corollaries under one `[Field R]`
  binder. Nothing needs an order.
-/

noncomputable section

namespace QOU.MassTheory.NeutronOwnIdentity

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

section RingForms

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem ri_eq {a b : R} (h : a * b = 1) : ri a = b :=
  Ring.inverse_unit ⟨a, b, h, by rw [mul_comm]; exact h⟩

/-- `[2]_q = q + q⁻¹`. -/
def qd2 (q : R) : R := q + ri q

/-- `[3]_q! = [2]_q [3]_q = (q + q⁻¹)(q² + 1 + q⁻²)`. -/
def qfact3 (q : R) : R := (q + ri q) * (q ^ 2 + 1 + ri q ^ 2)

/-- `V = σ₁σ₂⁻¹` on a one-dimensional extremal sector (`uuu` or `ddd`): each crossing of two
equal labels acts by `q` (Jimbo `Ř`), so `V` acts by `q · q⁻¹`. -/
def extremalV (q : R) : R := q * ri q

theorem extremalV3_eq_oneR (q : R) (hq : IsUnit q) : extremalV q ^ 3 = 1 := by
  simp [extremalV, Ring.mul_inverse_cancel q hq]

/-- `[2]_q` is a unit when `q` and `q² + 1` are. -/
theorem qd2_isUnit (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) : IsUnit (qd2 q) := by
  have e := Ring.mul_inverse_cancel q hq
  have : qd2 q = (q ^ 2 + 1) * ri q := by unfold qd2; linear_combination (-q) * e
  rw [this]
  exact hq2.mul hq.ringInverse

/-- The `K`-weighted sector trace of `V³` on `(C²)^{⊗3}`, with sector weights
`(k₃, k₁, k₋₁, k₋₃)` on `uuu, uud, udd, ddd`, normalised by `[2]³`. -/
def sectorTrace (q k₃ k₁ km₁ km₃ : R) : R :=
  (k₃ * extremalV q ^ 3 + k₁ * trace (borromeanV3A q) + km₁ * trace (borromeanV3B q)
    + km₃ * extremalV q ^ 3) * ri (qd2 q ^ 3)

/-- The convention-D whole-space trace: `K^{⊗3}` acts by `q^{2T³}`. -/
def wholeTrace (q : R) : R := sectorTrace q (q ^ 3) q (ri q) (ri q ^ 3)

/-- **Item 1.** The whole-space convention-D trace of `V³` is the Borromean Markov trace
closed form `(4 + h² − 3h⁴ − h⁶)/(h² + 4)`, over any commutative ring in which `q` and
`q² + 1` are units. -/
theorem wholeTrace_eq_trMR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    wholeTrace q =
      QOU.BraidsAndKnots.trM_borromean_num (q - ri q) *
        ri (QOU.BraidsAndKnots.trM_borromean_den (q - ri q)) := by
  have e := Ring.mul_inverse_cancel q hq
  have eD := Ring.mul_inverse_cancel _ (qd2_isUnit q hq hq2)
  have hden : QOU.BraidsAndKnots.trM_borromean_den (q - ri q) = qd2 q ^ 2 := by
    unfold QOU.BraidsAndKnots.trM_borromean_den qd2
    linear_combination (-4 : R) * e
  unfold wholeTrace sectorTrace
  rw [hden, extremalV3_eq_oneR q hq, trace_borromeanV3A q hq, trace_borromeanV3B q hq,
    ← Ring.inverse_pow, ← Ring.inverse_pow]
  unfold QOU.BraidsAndKnots.trM_borromean_num
  unfold qd2 at eD ⊢
  linear_combination (-(q + ri q) * (q ^ 11 * ri q ^ 5 + q ^ 10 * ri q ^ 4 - 3 * q ^ 9 * ri q ^ 5
      + q ^ 9 * ri q ^ 3 - 3 * q ^ 8 * ri q ^ 4 + q ^ 8 * ri q ^ 2 + 3 * q ^ 7 * ri q ^ 5
      - 3 * q ^ 7 * ri q ^ 3 + q ^ 7 * ri q + 3 * q ^ 6 * ri q ^ 4 - 3 * q ^ 6 * ri q ^ 2 + q ^ 6
      - 5 * q ^ 5 * ri q ^ 5 + 3 * q ^ 5 * ri q ^ 3 - 3 * q ^ 5 * ri q - 5 * q ^ 4 * ri q ^ 4
      + 3 * q ^ 4 * ri q ^ 2 + 3 * q ^ 4 + 3 * q ^ 3 * ri q ^ 5 - 5 * q ^ 3 * ri q ^ 3
      - 12 * q ^ 3 * ri q + 3 * q ^ 2 * ri q ^ 4 + 15 * q ^ 2 * ri q ^ 2 - 3 * q * ri q ^ 5
      - 12 * q * ri q ^ 3 - 3 * q * ri q + 3 * ri q ^ 4 - 4)) * ri (q + ri q) ^ 3 * e
    + (4 + (q - ri q) ^ 2 - 3 * (q - ri q) ^ 4 - (q - ri q) ^ 6) * ri (q + ri q) ^ 2 * eD

/-- **Item 2.** Weight reflection `K ↦ K⁻¹` (`u ↔ d`) leaves the whole-space trace of `V³`
unchanged. -/
theorem wholeTrace_reflectR (q : R) (hq : IsUnit q) :
    sectorTrace q (ri q ^ 3) (ri q) q (q ^ 3) = wholeTrace q := by
  unfold wholeTrace sectorTrace
  rw [trace_borromeanV3A q hq, trace_borromeanV3B q hq]
  ring

/-- `F_Bor = tr_M(β_Bor)·[3]_q!/q³` (the production observable; the production code takes the
absolute value, which is immaterial to every statement below). -/
def FBor (q : R) : R := wholeTrace q * qfact3 q * ri (q ^ 3)

/-- The neutron's `F` under reading `N0`: the same element and the whole-space trace with the
neutron's flavour roles (`u ↔ d`, i.e. `K ↦ K⁻¹`). -/
def FNeutronN0 (q : R) : R := sectorTrace q (ri q ^ 3) (ri q) q (q ^ 3) * qfact3 q * ri (q ^ 3)

theorem FNeutronN0_eq_FBorR (q : R) (hq : IsUnit q) : FNeutronN0 q = FBor q := by
  unfold FNeutronN0 FBor
  rw [wholeTrace_reflectR q hq]

/-- The proton identity with the muon scale `mμ` as a free symbol. -/
def ProtonIdentity (q mμ me mp : R) : Prop := mp = 2 * mμ * FBor q - 12 * me

/-- **Conjecture N0** (the literal neutron analogue). -/
def NeutronIdentityN0 (q mμ me mn : R) : Prop := mn = 2 * mμ * FNeutronN0 q - 12 * me

/-- **Item 3.** The proton identity and the `N0` neutron identity together force `m_n = m_p`.
So `N0` cannot carry the n–p mass difference. -/
theorem neutron_identity_forces_equal_massR (q mμ me mp mn : R) (hq : IsUnit q)
    (hp : ProtonIdentity q mμ me mp) (hn : NeutronIdentityN0 q mμ me mn) : mn = mp := by
  unfold ProtonIdentity at hp
  unfold NeutronIdentityN0 at hn
  rw [hn, hp, FNeutronN0_eq_FBorR q hq]

/-- Sector component of nucleon `N` with `K`-eigenvalue `k` on its own weight space. -/
def sectorF (q k : R) (M : Matrix (Fin 3) (Fin 3) R) : R := k * trace M * ri (qd2 q ^ 3)

/-- **Item 4.** Sector-resolved reading `N1`: the neutron and proton components of `V³` are in
ratio `q⁻²` exactly. -/
theorem sector_ratioR (q : R) (hq : IsUnit q) :
    sectorF q (ri q) (borromeanV3B q) = ri q ^ 2 * sectorF q q (borromeanV3A q) := by
  have e := Ring.mul_inverse_cancel q hq
  unfold sectorF
  rw [trace_borromeanV3B q hq, ← trace_borromeanV3A q hq]
  linear_combination (-(ri q * trace (borromeanV3A q) * ri (qd2 q ^ 3))) * e

/-- **Conjecture N1** (sector-resolved): the leading term scales with the nucleon's own `T³`
component, so the neutron's `F` is `q⁻² F_Bor`. -/
def NeutronIdentityN1 (q mμ me mn : R) : Prop := mn = 2 * mμ * (ri q ^ 2 * FBor q) - 12 * me

/-- Under `N1` the n–p difference is `2 mμ F_Bor (q⁻² − 1)`: the neutron is LIGHTER for
`q² > 1` whenever `mμ F_Bor > 0` (an ordered-field remark; the identity itself is generic). -/
theorem n1_difference (q mμ me mp mn : R)
    (hp : ProtonIdentity q mμ me mp) (hn : NeutronIdentityN1 q mμ me mn) :
    mn - mp = 2 * mμ * FBor q * (ri q ^ 2 - 1) := by
  unfold ProtonIdentity at hp
  unfold NeutronIdentityN1 at hn
  rw [hn, hp]
  ring

end RingForms

/-! ### Field forms

Over a field `Ring.inverse` is `⁻¹` and `IsUnit` is `≠ 0`; these are the original statements. -/

section FieldForms

variable {R : Type*} [Field R]

theorem qd2_field (q : R) : qd2 q = q + q⁻¹ := by simp [qd2, Ring.inverse_eq_inv]

theorem FBor_field (q : R) : FBor q = wholeTrace q * qfact3 q / q ^ 3 := by
  simp only [FBor, Ring.inverse_eq_inv, div_eq_mul_inv]

theorem extremalV3_eq_one (q : R) (hq : q ≠ 0) : extremalV q ^ 3 = 1 :=
  extremalV3_eq_oneR q (isUnit_iff_ne_zero.mpr hq)

theorem wholeTrace_eq_trM (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    wholeTrace q =
      QOU.BraidsAndKnots.trM_borromean_num (q - q⁻¹) /
        QOU.BraidsAndKnots.trM_borromean_den (q - q⁻¹) := by
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using
    wholeTrace_eq_trMR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)

theorem wholeTrace_reflect (q : R) (hq : q ≠ 0) :
    sectorTrace q (q⁻¹ ^ 3) q⁻¹ q (q ^ 3) = wholeTrace q := by
  simpa only [Ring.inverse_eq_inv] using wholeTrace_reflectR q (isUnit_iff_ne_zero.mpr hq)

theorem FNeutronN0_eq_FBor (q : R) (hq : q ≠ 0) : FNeutronN0 q = FBor q :=
  FNeutronN0_eq_FBorR q (isUnit_iff_ne_zero.mpr hq)

theorem neutron_identity_forces_equal_mass (q mμ me mp mn : R) (hq : q ≠ 0)
    (hp : ProtonIdentity q mμ me mp) (hn : NeutronIdentityN0 q mμ me mn) : mn = mp :=
  neutron_identity_forces_equal_massR q mμ me mp mn (isUnit_iff_ne_zero.mpr hq) hp hn

theorem sector_ratio (q : R) (hq : q ≠ 0) (_hq2 : q ^ 2 + 1 ≠ 0) :
    sectorF q q⁻¹ (borromeanV3B q) = q⁻¹ ^ 2 * sectorF q q (borromeanV3A q) := by
  simpa only [Ring.inverse_eq_inv] using sector_ratioR q (isUnit_iff_ne_zero.mpr hq)

theorem NeutronIdentityN1_iff_field (q mμ me mn : R) :
    NeutronIdentityN1 q mμ me mn ↔ mn = 2 * mμ * (q⁻¹ ^ 2 * FBor q) - 12 * me := by
  simp only [NeutronIdentityN1, Ring.inverse_eq_inv]

end FieldForms

end QOU.MassTheory.NeutronOwnIdentity
