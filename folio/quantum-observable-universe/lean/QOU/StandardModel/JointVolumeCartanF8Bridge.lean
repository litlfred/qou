/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.StandardModel.JointVolumeFormBox
import QOU.StandardModel.LagrangianBraidingUniqueness
import QOU.StandardModel.Sector5QEDRunning

/-!
# Joint 5D Volume Form, `F8` Cartan Trace Normalization (`a = 3/4`), and Quark-Crossing Degeneracy (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`, zero `Module`/`LinearMap`, zero `Classical`,
zero `sorry`, zero empirical literals) unification of three structural ingredients across
`N34`, `N30`, `F8`, and `LagrangianBraidingUniqueness`:

1. **Cartan Charge-Squared Trace Domains from `Λ⁵(V ⊕ W*) ≅ 1` (`Section 1`):**
   Composing directly with `Joint5DCharges` (`JointVolumeFormBox`) and `Sector5QEDRunning`,
   computes in `324×`-cleared (`18²`-cleared) integer units over any `[CommRing R]`:
   - `tr_V(Q²) = 1` (`trVChargeSq18 = 324`),
   - `tr_5(Q²) = 4/3` (`3 * trFiveChargeSq18 = 4 * 324`, hence `4 * a_5 = 3`),
   - `tr_{Λ²5}(Q²) = 4` (`trLambda2FiveChargeSq18 = 4 * 324`),
   - `tr_{Λ^{even}5}(Q²) = 16/3` (`3 * trEvenGenChargeSq18 = 16 * 324`, hence `16 * a_gen = 3`),
   - `tr_5(T₃²) = 1/2` (`trFiveT3Sq18 = 162`), proving simultaneously `8 * sin²θ_W = 3` and
     `a_5 = 2 * sin²θ_W` (`3/4 = 2 * (3/8)`).
2. **`F8` Cartan Equation & `W ⊠ V` Quark-Crossing Eigenvalue Degeneracy (`Section 2`):**
   - Over any `[CommRing R]` with `3` regular, `4 * a = 3` solves `a * (3 * s + 1) = 3 * s`
     iff `s = 1`; `a = 1` has no solution in any nontrivial ring; and opposite chirality `s = -1`
     forces `2 * a = 3` (`a = 3/2 ≠ 3/4`).
   - On the quark product strand `W ⊠ V`, the mixed antisymmetric eigenvalues of `R_W ⊗ R_V`,
     `λ_{+-} = -q_W q_V⁻¹` and `λ_{-+} = -q_W⁻¹ q_V`, satisfy
     `λ_{+-} - λ_{-+} = -(q_W⁻¹ q_V⁻¹) (q_W - q_V) (q_W + q_V)`.
3. **Ordered-Ring `F8` + `N30` + Split-Levi Branch-2 Unification (`Section 3`):**
   Over any strictly ordered commutative ring with `1 < q`:
   - Mixed antisymmetric quark-crossing degeneracy (`λ_{+-} = λ_{-+}`) holds **iff** `q_W = q`
     (`s = +1`), where both mixed eigenvalues equal `-1` (Fermi exclusion sign); opposite
     chirality (`q_W = q⁻¹`) strictly breaks mixed degeneracy (`-q² < -q⁻²`) and instead
     collapses the symmetric eigenvalues to `+1`.
   - Composing with `LagrangianBraidingUniqueness`, the single joint 5D volume form
     `Λ⁵(V ⊕ W*) ≅ 1` + single-scale Levi normalization + `s = +1` simultaneously and uniquely
     locks `a_5 = 3/4`, `sin²θ_W = 3/8`, `s = 1`, degenerate Fermi quark crossing `-1`,
     `α⁵ q = 1`, `μ = α²`, and non-degenerate Split-Levi Branch-2 braiding `c_L⁵ = q⁶` with
     `1 < c_L` and `1 < B(L, L)`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.JointVolumeCartanF8Bridge

open QOU.StandardModel.JointVolumeFormBox (Joint5DCharges)
open QOU.StandardModel.LagrangianBraidingUniqueness
open QOU.StandardModel.Sector5QEDRunning

section CartanTraceDomains

variable {R : Type*} [CommRing R]

/-- `324×`-cleared (`18²`-cleared) Cartan charge-squared trace on the weak doublet `V`:
`(18 Q_ν)² + (18 Q_e)²`. -/
def trVChargeSq18 (ch : Joint5DCharges R) : R :=
  ch.qnu18 ^ 2 + ch.qe18 ^ 2

/-- `324×`-cleared Cartan charge-squared trace on the 5-dimensional fundamental `5̄ = W* ⊕ V`:
`3 * (18 Q_{d^c})² + (18 Q_ν)² + (18 Q_e)²` where `Q_{d^c} = -Q_d`. -/
def trFiveChargeSq18 (ch : Joint5DCharges R) : R :=
  3 * (-ch.qd18) ^ 2 + ch.qnu18 ^ 2 + ch.qe18 ^ 2

/-- `324×`-cleared Cartan charge-squared trace on the 10-dimensional exterior square `Λ² 5`:
`3 (18 Q_u)² + 3 (18 Q_{u^c})² + 3 (18 Q_d)² + (18 Q_{e^c})²`. -/
def trLambda2FiveChargeSq18 (ch : Joint5DCharges R) : R :=
  3 * ch.qu18 ^ 2 + 3 * (-ch.qu18) ^ 2 + 3 * ch.qd18 ^ 2 + (-ch.qe18) ^ 2

/-- `324×`-cleared Cartan charge-squared trace on one full 16-state generation
`Λ^{even} 5 = 1 ⊕ Λ² 5 ⊕ 5̄`. -/
def trEvenGenChargeSq18 (ch : Joint5DCharges R) : R :=
  trLambda2FiveChargeSq18 ch + trFiveChargeSq18 ch

/-- `324×`-cleared weak-isospin squared trace `tr_5((18 T₃)²)` on `5 = V ⊕ W*`
(`18 T₃ = ±9` on `V`, `0` on `W*`): `9² + (-9)² = 162 = (1/2) * 324`. -/
def trFiveT3Sq18 : R :=
  (9 : R) ^ 2 + (-9 : R) ^ 2

/-- On the weak doublet `V`, `tr_V(Q²) = 1` (`324×`-cleared: `= 324`). -/
theorem trVChargeSq18_eq (ch : Joint5DCharges R) :
    trVChargeSq18 ch = 324 := by
  unfold trVChargeSq18
  rw [ch.qnu_def, ch.qe_def]
  ring

/-- Unconditional `4×`-cleared Cartan trace on `5 = V ⊕ W*`:
`4 * tr_5((18 Q)²) = 4 * 432` (i.e. `tr_5(Q²) = 4/3`). -/
theorem four_mul_trFiveChargeSq18 (ch : Joint5DCharges R) :
    4 * trFiveChargeSq18 ch = 4 * 432 := by
  unfold trFiveChargeSq18
  have hy := ch.two_mul_yV18
  linear_combination
    12 * (ch.qd18 + ch.yV18 - 9) * ch.qd_def +
    4 * ch.qnu18 * ch.qnu_def +
    4 * (ch.qe18 - 18) * ch.qe_def +
    (6 * ch.yV18 - 90) * hy

/-- **Cartan trace on `5 = V ⊕ W*` (`trFiveChargeSq18_eq`):**
Whenever `2` is regular in `R`, `tr_5((18 Q)²) = 432` and `3 * tr_5((18 Q)²) = 4 * 324`
(i.e. `tr_5(Q²) = 4/3`, fixing `a_5 = 3/4`). -/
theorem trFiveChargeSq18_eq (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    trFiveChargeSq18 ch = 432 ∧ 3 * trFiveChargeSq18 ch = 4 * 324 := by
  have h := four_mul_trFiveChargeSq18 ch
  have hdiff : 2 * (2 * (trFiveChargeSq18 ch - 432)) = 0 := by linear_combination h
  have heq : trFiveChargeSq18 ch = 432 := sub_eq_zero.mp (h2 _ (h2 _ hdiff))
  exact ⟨heq, by rw [heq]; ring⟩

/-- Unconditional `4×`-cleared Cartan trace on `Λ² 5` (`10`):
`4 * tr_{Λ²5}((18 Q)²) = 4 * 1296` (`= 4 * 4 * 324`). -/
theorem four_mul_trLambda2FiveChargeSq18 (ch : Joint5DCharges R) :
    4 * trLambda2FiveChargeSq18 ch = 4 * 1296 := by
  unfold trLambda2FiveChargeSq18
  have hy := ch.two_mul_yV18
  linear_combination
    24 * (ch.qu18 + ch.yV18 + 9) * ch.qu_def +
    12 * (ch.qd18 + ch.yV18 - 9) * ch.qd_def +
    4 * (ch.qe18 - 18) * ch.qe_def +
    (18 * ch.yV18 + 162) * hy

/-- **Cartan trace on `Λ² 5` (`trLambda2FiveChargeSq18_eq`):**
Whenever `2` is regular in `R`, `tr_{Λ²5}((18 Q)²) = 1296 = 4 * 324`. -/
theorem trLambda2FiveChargeSq18_eq (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    trLambda2FiveChargeSq18 ch = 1296 ∧ trLambda2FiveChargeSq18 ch = 4 * 324 := by
  have h := four_mul_trLambda2FiveChargeSq18 ch
  have hdiff : 2 * (2 * (trLambda2FiveChargeSq18 ch - 1296)) = 0 := by linear_combination h
  have heq : trLambda2FiveChargeSq18 ch = 1296 := sub_eq_zero.mp (h2 _ (h2 _ hdiff))
  exact ⟨heq, by rw [heq]; ring⟩

/-- Exact doubling link between the 16-state generation Cartan trace `trEvenGenChargeSq18` and
`Sector5QEDRunning`'s one-generation Dirac charge-squared sum (`8/3` vs `16/3`). -/
theorem trEvenGenChargeSq18_eq_two_mul_sector5 (ch : Joint5DCharges R) :
    trEvenGenChargeSq18 ch =
      2 * (3 * ch.qu18 ^ 2 + 3 * ch.qd18 ^ 2 + ch.qe18 ^ 2 + ch.qnu18 ^ 2) - ch.qnu18 ^ 2 := by
  unfold trEvenGenChargeSq18 trLambda2FiveChargeSq18 trFiveChargeSq18
  ring

/-- **Full-generation Cartan trace on `Λ^{even} 5` (`trEvenGenChargeSq18_eq`):**
Whenever `2` is regular in `R`, `tr_{Λ^{even}5}((18 Q)²) = 1728` and
`3 * tr_{Λ^{even}5}((18 Q)²) = 16 * 324` (`tr_gen(Q²) = 16/3`, fixing `a_gen = 3/16`). -/
theorem trEvenGenChargeSq18_eq (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    trEvenGenChargeSq18 ch = 1728 ∧ 3 * trEvenGenChargeSq18 ch = 16 * 324 := by
  have hsec := one_gen_charge_sq_sum_cleared ch h2
  have hlink := trEvenGenChargeSq18_eq_two_mul_sector5 ch
  rw [hsec, ch.qnu_def] at hlink
  have heq : trEvenGenChargeSq18 ch = 1728 := by linear_combination hlink
  exact ⟨heq, by rw [heq]; ring⟩

/-- **Tree-level Weinberg angle & `F8` Cartan identity on `5 = V ⊕ W*`
(`weinberg_and_cartan_norm_on_five`):**
Whenever `2` and `3` are regular in `R` (so `108` is regular), the cleared Cartan normalization
`a_5 * tr_5((18 Q)²) = 324` and cleared Weinberg ratio `sw2 * tr_5((18 Q)²) = tr_5((18 T₃)²)`
force simultaneously:
1. `4 * a_5 = 3` (`a_5 = 3/4`),
2. `8 * sw2 = 3` (`sin²θ_W = 3/8`),
3. `a_5 = 2 * sw2` (`a_5 = 2 sin²θ_W`). -/
theorem weinberg_and_cartan_norm_on_five (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (h3 : ∀ x : R, 3 * x = 0 → x = 0)
    {a5 sw2 : R}
    (ha : a5 * trFiveChargeSq18 ch = 324)
    (hsw : sw2 * trFiveChargeSq18 ch = trFiveT3Sq18) :
    4 * a5 = 3 ∧ 8 * sw2 = 3 ∧ a5 = 2 * sw2 := by
  have htr : trFiveChargeSq18 ch = 432 := (trFiveChargeSq18_eq ch h2).1
  rw [htr] at ha hsw
  unfold trFiveT3Sq18 at hsw
  have ha4 : 4 * a5 = 3 := by
    have h108 : 2 * (2 * (3 * (3 * (3 * (4 * a5 - 3))))) = 0 := by linear_combination ha
    exact sub_eq_zero.mp (h3 _ (h3 _ (h3 _ (h2 _ (h2 _ h108)))))
  have hsw8 : 8 * sw2 = 3 := by
    have h54 : 2 * (3 * (3 * (3 * (8 * sw2 - 3)))) = 0 := by linear_combination hsw
    exact sub_eq_zero.mp (h3 _ (h3 _ (h3 _ (h2 _ h54))))
  have hrel : a5 = 2 * sw2 := by
    have h4 : 2 * (2 * (a5 - 2 * sw2)) = 0 := by linear_combination ha4 - hsw8
    exact sub_eq_zero.mp (h2 _ (h2 _ h4))
  exact ⟨ha4, hsw8, hrel⟩

end CartanTraceDomains

section F8AndQuarkCrossing

variable {R : Type*} [CommRing R]

/-- **`F8` Cartan equation `a (3 s + 1) = 3 s` at `a = 3/4` (`f8_cartan_eq_three_fourths_iff`):**
Over any `[CommRing R]` with `3` regular, whenever `4 * a = 3`, we have
`a * (3 * s + 1) = 3 * s ↔ s = 1`. -/
theorem f8_cartan_eq_three_fourths_iff
    (h3 : ∀ x : R, 3 * x = 0 → x = 0)
    {a s : R} (ha : 4 * a = 3) :
    a * (3 * s + 1) = 3 * s ↔ s = 1 := by
  constructor
  · intro hcart
    have hdiff : 3 * (s - 1) = 0 := by
      linear_combination (3 * s + 1) * ha - 4 * hcart
    exact sub_eq_zero.mp (h3 _ hdiff)
  · intro hs
    subst hs
    linear_combination ha

/-- **`a = 1` exclusion on `5 = V ⊕ W*` (`f8_cartan_no_unit_solution`):**
No colour exponent `s : R` satisfies `1 * (3 * s + 1) = 3 * s` in any nontrivial ring (`1 ≠ 0`). -/
theorem f8_cartan_no_unit_solution (s : R) (h : (1 : R) * (3 * s + 1) = 3 * s) :
    (1 : R) = 0 := by
  linear_combination h

/-- **Opposite-chirality branch (`s = -1`) forces `2 * a = 3` (`f8_cartan_opposite_chirality`):**
At `s = -1`, `a * (3 * (-1) + 1) = 3 * (-1) ↔ 2 * a = 3`, which contradicts `4 * a = 3`
whenever `(3 : R) ≠ 0`. -/
theorem f8_cartan_opposite_chirality (a : R) :
    (a * (3 * (-1) + 1) = 3 * (-1) ↔ 2 * a = 3) ∧
    (4 * a = 3 → 2 * a = 3 → (3 : R) = 0) := by
  refine ⟨⟨fun h => by linear_combination -h, fun h => by linear_combination -h⟩, ?_⟩
  intro h4 h2
  linear_combination h4 - 2 * h2

/-- Four eigenvalues of the product quark braiding `R_W ⊗ R_V` on `W ⊠ V`. -/
def eigPP (qW qV : R) : R := qW * qV
def eigPM (qW qVi : R) : R := -(qW * qVi)
def eigMP (qWi qV : R) : R := -(qWi * qV)
def eigMM (qWi qVi : R) : R := qWi * qVi

/-- **Exact factorization of the mixed and symmetric quark-crossing eigenvalue differences
(`quark_crossing_eigenvalue_diff`):**
Over every `[CommRing R]` with `qV * qVi = 1` and `qW * qWi = 1`:
1. `λ_{+-} - λ_{-+} = -(q_W⁻¹ q_V⁻¹) (q_W - q_V) (q_W + q_V)` (vanishes at `q_W = q_V` with
   both mixed eigenvalues equal to `-1`),
2. `λ_{++} - λ_{--} = (q_W⁻¹ q_V⁻¹) (q_W q_V - 1) (q_W q_V + 1)` (vanishes at `q_W = q_V⁻¹`
   with both symmetric eigenvalues equal to `+1`). -/
theorem quark_crossing_eigenvalue_diff {qV qVi qW qWi : R}
    (hV : qV * qVi = 1) (hW : qW * qWi = 1) :
    eigPM qW qVi - eigMP qWi qV = -(qWi * qVi) * (qW - qV) * (qW + qV) ∧
    eigPP qW qV - eigMM qWi qVi = (qWi * qVi) * (qW * qV - 1) * (qW * qV + 1) ∧
    (qW = qV → eigPM qW qVi = -1 ∧ eigMP qWi qV = -1) ∧
    (qW = qVi → eigPP qW qV = 1 ∧ eigMM qWi qVi = 1 ∧
      eigPM qW qVi - eigMP qWi qV = qV ^ 2 - qVi ^ 2) := by
  have hVW : (qW * qWi) * (qV * qVi) = 1 := by rw [hW, hV, mul_one]
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold eigPM eigMP
    linear_combination qW * qVi * hW - qWi * qV * hV
  · unfold eigPP eigMM
    linear_combination -qW * qV * hVW
  · intro heq
    subst heq
    have hWi : qWi = qVi := by
      calc qWi = qWi * (qW * qVi) := by rw [hV, mul_one]
        _ = (qW * qWi) * qVi := by ring
        _ = qVi := by rw [hW, one_mul]
    unfold eigPM eigMP
    rw [hWi, hV]
    exact ⟨rfl, by rw [mul_comm]; exact congrArg Neg.neg hV⟩
  · intro heq
    rw [heq] at hW ⊢
    have hWi : qWi = qV := by
      calc qWi = (qV * qVi) * qWi := by rw [hV, one_mul]
        _ = qV * (qVi * qWi) := by ring
        _ = qV := by rw [hW, mul_one]
    unfold eigPP eigMM eigPM eigMP
    rw [hWi, mul_comm qVi qV, hV]
    exact ⟨rfl, rfl, by ring⟩

end F8AndQuarkCrossing

section OrderedUnification

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma reg_two (x : R) (hx : 2 * x = 0) : x = 0 := by linarith
private lemma reg_three (x : R) (hx : 3 * x = 0) : x = 0 := by linarith

private lemma pos_of_pos_mul_eq_one {a b : R} (ha : 0 < a) (hab : a * b = 1) : 0 < b := by
  rcases lt_trichotomy b 0 with h | h | h
  · have : a * b < 0 := mul_neg_of_pos_of_neg ha h
    linarith
  · rw [h, mul_zero] at hab
    linarith
  · exact h

/-- **Ordered-ring quark-crossing mixed degeneracy (`quark_mixed_degeneracy_iff_eq`):**
For positive parameters `0 < qV, 0 < qW` (`qV * qVi = 1`, `qW * qWi = 1`) in any strictly
ordered commutative ring:
1. The mixed antisymmetric quark eigenvalues degenerate (`λ_{+-} = λ_{-+}`) **iff** `q_W = q_V`,
   in which case both equal `-1` (Fermi exclusion sign);
2. Whenever `1 < qV`, opposite chirality (`q_W = q_V⁻¹`) strictly breaks mixed degeneracy:
   `λ_{-+} < λ_{+-}` (`-q_V² < -q_V⁻²`). -/
theorem quark_mixed_degeneracy_iff_eq {qV qVi qW qWi : R}
    (hqV : 0 < qV) (hqW : 0 < qW)
    (hV : qV * qVi = 1) (hW : qW * qWi = 1) :
    (eigPM qW qVi = eigMP qWi qV ↔ qW = qV) ∧
    (1 < qV → eigMP qV qV < eigPM qVi qVi) := by
  have hqVi : 0 < qVi := pos_of_pos_mul_eq_one hqV hV
  have hqWi : 0 < qWi := pos_of_pos_mul_eq_one hqW hW
  have hdiff := (quark_crossing_eigenvalue_diff hV hW).1
  constructor
  · constructor
    · intro heq
      have h0 : (qWi * qVi) * (qW - qV) * (qW + qV) = 0 := by linear_combination hdiff - heq
      have hpos : 0 < (qWi * qVi) * (qW + qV) := mul_pos (mul_pos hqWi hqVi) (add_pos hqW hqV)
      rcases lt_trichotomy qW qV with hlt | heq' | hgt
      · have : ((qWi * qVi) * (qW + qV)) * (qW - qV) < 0 :=
          mul_neg_of_pos_of_neg hpos (sub_neg.mpr hlt)
        linarith
      · exact heq'
      · have : 0 < ((qWi * qVi) * (qW + qV)) * (qW - qV) :=
          mul_pos hpos (sub_pos.mpr hgt)
        linarith
    · intro heq
      have ⟨h1, h2⟩ := (quark_crossing_eigenvalue_diff hV hW).2.2.1 heq
      rw [h1, h2]
  · intro hq1
    unfold eigMP eigPM
    have hqi_lt1 : qVi < 1 := by
      by_contra h
      push_neg at h
      have : 1 < qV * qVi := by nlinarith
      linarith
    have hsq : qVi ^ 2 < qV ^ 2 := by nlinarith
    nlinarith

/-- **Master `N34` / `F8` / Split-Levi Branch-2 Unification (`joint_volume_f8_branch2_unification`):**
Over every strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
with `1 < q` (`q * qi = 1`), combining:
- the single joint 5D volume form `Λ⁵(V ⊕ W*) ≅ 1` (`ch : Joint5DCharges R`),
- the Cartan normalization on `5 = V ⊕ W*` (`a5 * tr_5((18 Q)²) = 324`, `a5 * (3 s + 1) = 3 s`),
- the tree-level Weinberg ratio (`sw2 * tr_5((18 Q)²) = tr_5((18 T₃)²)`), and
- single-scale Split-Levi consistency (`μ³ α⁴ q² = 1`, `μ² α⁶ q² = 1`, `α⁴ q² = α⁹ q³`),
simultaneously and uniquely forces:
1. `4 * a5 = 3` (`a_5 = 3/4`), `8 * sw2 = 3` (`sin²θ_W = 3/8`), and `a5 = 2 * sw2`;
2. `s = 1` (equal colour and weak braid exponents) and degenerate Fermi quark crossing
   `λ_{+-} = λ_{-+} = -1` on `W ⊠ V`;
3. `α⁵ · q = 1`, `μ = α²`, and `c_L⁵ = q⁶` (`θ_L = q^{6/5}`);
4. Strict Branch-2 non-degeneracy `1 < c_L` and `1 < B(L, L)` (excluding Branch 1 `c_L = 1`). -/
theorem joint_volume_f8_branch2_unification
    (ch : Joint5DCharges R)
    {q qi a5 sw2 s α αi μ : R}
    (hq1 : 1 < q) (hq : q * qi = 1) (hα : α * αi = 1)
    (ha : a5 * trFiveChargeSq18 ch = 324)
    (hsw : sw2 * trFiveChargeSq18 ch = trFiveT3Sq18)
    (hf8 : a5 * (3 * s + 1) = 3 * s)
    (hV : μ ^ 3 * α ^ 4 * q ^ 2 = 1)
    (hW : μ ^ 2 * α ^ 6 * q ^ 2 = 1)
    (hMatch : α ^ 4 * q ^ 2 = α ^ 9 * q ^ 3) :
    4 * a5 = 3 ∧
    8 * sw2 = 3 ∧
    a5 = 2 * sw2 ∧
    s = 1 ∧
    (eigPM q qi = -1 ∧ eigMP qi q = -1) ∧
    (α ^ 5 * q = 1 ∧ μ = α ^ 2 ∧ detLineBraiding α q ^ 5 = q ^ 6) ∧
    (1 < detLineBraiding α q ∧ 1 < pointedPolar (detLineBraiding α q) 1 1) := by
  have ⟨ha4, hsw8, hrel⟩ := weinberg_and_cartan_norm_on_five ch reg_two reg_three ha hsw
  have hs1 : s = 1 := (f8_cartan_eq_three_fourths_iff reg_three ha4).mp hf8
  have hquark := (quark_crossing_eigenvalue_diff hq hq).2.2.1 rfl
  have hlevi := single_scale_forces_thetaL_pow_five hα hq hV hW hMatch
  have huniq := ordered_uniqueness_thetaL hq hq1 hlevi.1 hlevi.1 hlevi.2.2 hlevi.2.2
  exact ⟨ha4, hsw8, hrel, hs1, hquark, hlevi, huniq.2.2.1, huniq.2.2.2⟩

end OrderedUnification

end QOU.StandardModel.JointVolumeCartanF8Bridge
