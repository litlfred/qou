/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import QOU.StandardModel.CarrierFibreSurfaceMassRatio

set_option autoImplicit false

/-!
# The W/Z fibre-surface choice is independent of S0–S2 (`def:wz-carrier-fibre-surface-mass`)

Pre-fibre `[CommRing R]` (`0` `sorry`, `0` axioms, no `ℝ`, no division, no measured value).

`def:wz-carrier-fibre-surface-mass` has three rules: the fibre-surface weight `D^(2k-2)`
(`CarrierMassOnFibreSurface`), the trace factor `2P_k(h)` (`StepFromHeckeTrace`, the W/Z-only
orientation bit: one extra full twist), and one mass scale (`MassLinear`). Earlier rounds proved
that the ribbon balancing axiom holds for every framing shift `f` (`twist_channels_pow`).

This file puts every framing shift into one family and proves that the axioms do not choose a
member.

* `framedTrace h f k = 2P_(k+f-1)(h)`: the carrier `T(2,2k)` read with `f` extra full twists.
  `f = 1` is the shown reading (`framedTrace_one`); `f = 0` is the reading with the leptons' bit
  (`framedTrace_zero`), the carrier's own word under the symmetrising trace `τ₀`.
* Every member meets rules 1 and 3 with the same weight and the same scale
  (`framed_fibre_surface`, `framed_mass_linear`); `f = 1` meets all three
  (`framed_one_is_choice`); `f = 0` fails rule 2 as soon as `h² ≠ 0` (`framed_zero_not_step`).
* `plancherelTwoP_cassini`: `2P_(n+2) · 2P_n - (2P_(n+1))² = h²` for every `n` (Cassini's
  identity for the Chebyshev recursion with trace `2 + h²` and determinant `1`).
* `framed_cross`: for neighbouring shifts, the cross difference of the `Z` and `W` masses is
  exactly `c² · D⁶ · h²`. So the two readings give the same `M_Z/M_W` only where `c · D · h = 0`.
* `readings_differ_of_S0_data`: in a domain, with the data that S0 supplies for the weak strand
  (`q` a unit with `[2]_q = q + q⁻¹` a unit) and `q² ≠ 1`, neighbouring shifts give different
  mass ratios.
* `wz_choice_independent`: for every proposition `P` and proof of it, there are two readouts with
  the same weight, the same scale and the same `q`, one meeting the whole choice and one meeting
  rules 1 and 3 but not rule 2, whose mass ratios differ.

**How this reaches S0–S2.** Take `P := QOU.StandardModel.Axioms a b L L' V V' W W' x y 3 M`
(`QOU/StandardModel/StandardModelComplete.lean`), proved non-empty by `axioms_hold`
(`QOU/StandardModel/StandardModelOfDatum.lean`, `q = s⁶` with `s` not a root of unity, so
`q² ≠ 1`). The signature of `Axioms` takes a ring, a category, strands, charges and generations;
no mass, trace factor or weight. `wz_choice_independent` keeps `P` and its proof fixed while the
readout varies, so the two models differ only in the fibre-surface reading. The instantiation is
not written here: `StandardModelComplete` imports `MathlibContrib` (the v4.35 fork), which the
environment that compiled this file did not have.

-- Ref: [witten1989] Quantum field theory and the Jones polynomial, CMP 121 (framing must be
--   chosen; a shift of framing multiplies the invariant by a twist factor)
-- Ref: [turaev1994] Quantum invariants of knots and 3-manifolds, ch. I (balancing axiom)
-- Ref: [mason-handscomb2003] Chebyshev Polynomials, ch. 1 (the recursion and its Cassini identity)
-/

namespace QOU.StandardModel.WZFibreSurfaceChoiceIndependence

open QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12
open QOU.StandardModel.CarrierFibreSurfaceMassRatio

variable {R : Type*} [CommRing R]

/-! ## Cassini's identity for the two-strand Plancherel traces -/

/-- `2P_(n+2) · 2P_n - (2P_(n+1))² = h²` for every `n`. -/
theorem plancherelTwoP_cassini (h : R) : ∀ n : ℕ,
    plancherelTwoP (n + 2) h * plancherelTwoP n h - plancherelTwoP (n + 1) h ^ 2 = h ^ 2
  | 0 => by
    show ((2 + h ^ 2) * (1 + h ^ 2) - 1) * 1 - (1 + h ^ 2) ^ 2 = h ^ 2
    ring
  | n + 1 => by
    have ih := plancherelTwoP_cassini h n
    have e3 : plancherelTwoP (n + 3) h
        = (2 + h ^ 2) * plancherelTwoP (n + 2) h - plancherelTwoP (n + 1) h := rfl
    have e2 : plancherelTwoP (n + 2) h
        = (2 + h ^ 2) * plancherelTwoP (n + 1) h - plancherelTwoP n h := rfl
    show plancherelTwoP (n + 3) h * plancherelTwoP (n + 1) h - plancherelTwoP (n + 2) h ^ 2 = h ^ 2
    rw [e3]
    have hn : plancherelTwoP n h
        = (2 + h ^ 2) * plancherelTwoP (n + 1) h - plancherelTwoP (n + 2) h := by
      rw [e2]; ring
    rw [hn] at ih
    linear_combination ih

/-! ## The family of framing shifts -/

/-- Trace factor of the carrier `T(2,2k)` read with `f` extra full twists: `2P_(k+f-1)(h)`. -/
def framedTrace (h : R) (f k : ℕ) : R := plancherelTwoP (k + f - 1) h

/-- The raw Euler weight of the fibre surface of `T(2,2k)`: `D^(2k-2)`. -/
def fibreWeight (D : R) (k : ℕ) : R := D ^ (2 * k - 2)

/-- The mass read with shift `f`: `c · 2P_(k+f-1)(h) · D^(2k-2)`. -/
def framedMass (D h c : R) (f k : ℕ) : R := c * framedTrace h f k * fibreWeight D k

/-- Shift `1` is the trace factor of rule 2, `2P_k`. -/
theorem framedTrace_one (h : R) : framedTrace h 1 = fun k => plancherelTwoP k h := by
  funext k; simp [framedTrace]

/-- Shift `0` is the leptons' bit, `2P_(k-1)` (`wz_mass_ratio_shared_bit`). -/
theorem framedTrace_zero (h : R) (k : ℕ) : framedTrace h 0 k = plancherelTwoP (k - 1) h := by
  simp [framedTrace]

/-- Rule 1 holds for the common weight. -/
theorem framed_fibre_surface (D : R) : CarrierMassOnFibreSurface D (fibreWeight D) :=
  ⟨fun _ _ => rfl⟩

/-- Rule 3 holds for every shift, with the same scale `c`. -/
theorem framed_mass_linear (D h c : R) (f : ℕ) :
    MassLinear (framedMass D h c f) (framedTrace h f) (fibreWeight D) :=
  ⟨⟨c, fun _ => rfl⟩⟩

/-- Shift `1` meets the whole choice. -/
theorem framed_one_is_choice (D h c : R) :
    WZCarrierFibreSurfaceMass D h (framedMass D h c 1) (framedTrace h 1) (fibreWeight D) :=
  { fibre_weight := fun _ _ => rfl
    hecke_trace := fun k => by rw [framedTrace_one]
    linear := ⟨c, fun _ => rfl⟩ }

/-- Shift `0` fails rule 2 whenever `h² ≠ 0`: at `k = 1` it gives `1`, rule 2 asks `1 + h²`. -/
theorem framed_zero_not_step (h : R) (hh : h ^ 2 ≠ 0) :
    ¬ StepFromHeckeTrace h (framedTrace h 0) := by
  intro hs
  have e := hs.hecke_trace 1
  have e1 : framedTrace h 0 1 = 1 := rfl
  have e2 : plancherelTwoP 1 h = 1 + h ^ 2 := rfl
  rw [e1, e2] at e
  exact hh (by linear_combination -e)

/-- Each shift gives its own ratio: `m_Z · 2P_(f+1) = m_W · 2P_(f+2) · D²`. -/
theorem framed_ratio (D h c : R) (f : ℕ) :
    framedMass D h c f 3 * plancherelTwoP (f + 1) h
      = framedMass D h c f 2 * plancherelTwoP (f + 2) h * D ^ 2 := by
  have a3 : 3 + f - 1 = f + 2 := by omega
  have a2 : 2 + f - 1 = f + 1 := by omega
  simp only [framedMass, framedTrace, fibreWeight, a3, a2]
  norm_num
  ring

/-- **Neighbouring shifts.** The cross difference of the `Z` and `W` masses read with shifts
`f + 1` and `f` is exactly `c² · D⁶ · h²`. -/
theorem framed_cross (D h c : R) (f : ℕ) :
    framedMass D h c (f + 1) 3 * framedMass D h c f 2
      - framedMass D h c f 3 * framedMass D h c (f + 1) 2 = c ^ 2 * D ^ 6 * h ^ 2 := by
  have a1 : 3 + (f + 1) - 1 = f + 3 := by omega
  have a2 : 2 + f - 1 = f + 1 := by omega
  have a3 : 3 + f - 1 = f + 2 := by omega
  have a4 : 2 + (f + 1) - 1 = f + 2 := by omega
  have cas := plancherelTwoP_cassini h (f + 1)
  simp only [framedMass, framedTrace, fibreWeight, a1, a2, a3, a4]
  norm_num
  linear_combination c ^ 2 * D ^ 6 * cas

/-- **Different ratios from the data of S0.** In a domain, let `q` be a unit (`q · qi = 1`) with
`[2]_q = q + qi` a unit, as S0 asks of the weak strand, and `q² ≠ 1`; let `2D = q + qi` and
`h = q - qi`. Then for any nonzero scale the readings with shifts `f + 1` and `f` give different
`M_Z/M_W`. -/
theorem readings_differ_of_S0_data [IsDomain R] (q qi D c : R) (hq : q * qi = 1)
    (hq2 : q ^ 2 ≠ 1) (h2 : IsUnit (q + qi)) (hD : 2 * D = q + qi) (hc : c ≠ 0) (f : ℕ) :
    framedMass D (q - qi) c (f + 1) 3 * framedMass D (q - qi) c f 2
      ≠ framedMass D (q - qi) c f 3 * framedMass D (q - qi) c (f + 1) 2 := by
  intro heq
  have e := framed_cross D (q - qi) c f
  rw [heq, sub_self] at e
  have hD0 : D ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hD
    rw [← hD] at h2
    exact not_isUnit_zero h2
  have hh0 : q - qi ≠ 0 := by
    intro h0
    have : q = qi := sub_eq_zero.mp h0
    apply hq2
    rw [pow_two]
    nth_rewrite 2 [this]
    exact hq
  have : c ^ 2 * D ^ 6 * (q - qi) ^ 2 ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero _ hc) (pow_ne_zero _ hD0)) (pow_ne_zero _ hh0)
  exact this e.symm

/-- **Independence.** For every proposition `P` with a proof (below: the axioms S0–S2 of
`def:standard-model` in a model), and the data of `readings_differ_of_S0_data`, there are two
readouts with the same weight `w`, the same scale and the same `q`: the first meets the whole
choice `WZCarrierFibreSurfaceMass`, the second meets rules 1 and 3 but not rule 2, and their
`M_Z/M_W` differ. `P` does not change between the two. -/
theorem wz_choice_independent [IsDomain R] (P : Prop) (hP : P) (q qi D c : R) (hq : q * qi = 1)
    (hq2 : q ^ 2 ≠ 1) (h2 : IsUnit (q + qi)) (hD : 2 * D = q + qi) (hc : c ≠ 0) :
    ∃ (m₁ t₁ m₀ t₀ w : ℕ → R),
      (P ∧ WZCarrierFibreSurfaceMass D (q - qi) m₁ t₁ w) ∧
      (P ∧ CarrierMassOnFibreSurface D w ∧ MassLinear m₀ t₀ w ∧
        ¬ StepFromHeckeTrace (q - qi) t₀) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 := by
  have hh0 : q - qi ≠ 0 := by
    intro h0
    have : q = qi := sub_eq_zero.mp h0
    apply hq2
    rw [pow_two]
    nth_rewrite 2 [this]
    exact hq
  refine ⟨framedMass D (q - qi) c 1, framedTrace (q - qi) 1, framedMass D (q - qi) c 0,
    framedTrace (q - qi) 0, fibreWeight D, ⟨hP, framed_one_is_choice D (q - qi) c⟩,
    ⟨hP, framed_fibre_surface D, framed_mass_linear D (q - qi) c 0,
      framed_zero_not_step (q - qi) (pow_ne_zero 2 hh0)⟩, ?_⟩
  exact readings_differ_of_S0_data q qi D c hq hq2 h2 hD hc 0

end QOU.StandardModel.WZFibreSurfaceChoiceIndependence
