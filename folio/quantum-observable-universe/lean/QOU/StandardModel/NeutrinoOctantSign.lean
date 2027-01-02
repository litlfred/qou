/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BringCurvePMNSClosure

/-!
# The octant sign `ε₂₃` of the neutrino mixing version (F10)

Audit `docs/audits/2027-01-02-neutrino-octant-sign.md`.

F10 reads the lepton mixing matrix as `U = N_e(z₁₂, z₂₃)† U_TBM / D_e`, with the
nearest-neighbour skew-Cayley numerator `N_e` of `ComplexSkewCayleyJarlskog` and the integer
tribimaximal columns `(2, -1, -1)`, `(1, 1, 1)`, `(0, 1, -1)` of `BringCurvePMNSClosure`.
Main assigns `|z₁₂| = h/[2]_q`, the `C₅` phase of `z₁₂`, `z₂₃` real of modulus `c_e`, and a sign
`ε₂₃ = ±1` with `z₂₃ = ε₂₃ c_e`. This file is about that sign.

* **The sign is the octant.** With `c > 0` and `c² < 1`, `z₂₃ = -c` is always in the lower octant
  and `z₂₃ = +c` is in the upper octant exactly when `|z₁₂|² < 2c` (`octant_of_minus`,
  `octant_of_plus`); with main's moduli that is `h [3]_q < 2 [2]_q` (`upper_of_moduli`).
* **It is not a convention.** Flipping the sign is the rephasing `diag(1, 1, -1)` of the generator
  alone (`flip_eq_tauRephase`); the mixing matrix of the flipped generator is the old generator
  applied to the tribimaximal columns with the `τ` entry negated (`col_flip`). The quantity
  `t₂₃ = z₂₃ u_τ conj(u_μ)`, with `u` a neutrino column, is unchanged by every rephasing of the
  lepton doublets and of the neutrino column (`stepInv23_rephase`, `stepInv23_colPhase`); on the
  trimaximal column `(1, 1, 1)` it is `z₂₃`, so its sign is `ε₂₃` in every basis
  (`stepInv23_trimaximal`). The root naming `N32` (`h ↦ -h`) and the conjugation `N37` keep `ε₂₃`
  (`eps_n32`, `eps_n37`).
* **It is free.** Two readouts with the same model, the same support, the same moduli and the same
  `C₅` phase, differing only in `ε₂₃`, give opposite octants (`octant_free`).
* **A smaller premise fixes it.** Main's `C₅` phase of `z₁₂` is a fifth root of unity
  (`c5_phase_fifth_root`). If the same premise is read for the 2–3 step, so that the unit phase
  `(ε₂₃, 0)` of the real `z₂₃` is a fifth root of unity too, then `ε₂₃ = 1`
  (`real_fifth_root_eq_one`, `c5_reading_fixes_eps`), because `-1` is not a fifth root of unity
  (`neg_one_not_fifth_root`).

Every identity is over `[CommRing R]`; orders use `[LinearOrder R] [IsStrictOrderedRing R]`.
No placeholder proof, no new axiom, no matrix type, no bundled linear map, no fraction, no measured
value, no `classical` (`Classical.choice` enters only through Mathlib's order lemmas used by
`linarith`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutrinoOctantSign

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.BringCurvePMNSClosure
open QOU.StandardModel.BringCurveCKMHierarchy

/-! ## The flip is a rephasing of the generator alone -/

section Flip

variable {R : Type*} [CommRing R]

/-- Conjugation by `diag(1, 1, -1)`: the entries that link the third generation change sign. -/
def tauRephase (M : CkmMat3 R) : CkmMat3 R :=
  { M with
    a13 := CkmGauss.neg M.a13, a23 := CkmGauss.neg M.a23,
    a31 := CkmGauss.neg M.a31, a32 := CkmGauss.neg M.a32 }

/-- **Flipping `z₂₃` is the `τ` rephasing of the generator.** -/
theorem flip_eq_tauRephase (z12 z23 : CkmGauss R) :
    cayleySectorNumer z12 (CkmGauss.neg z23) = tauRephase (cayleySectorNumer z12 z23) := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  ext <;>
    simp only [cayleySectorNumer, tauRephase, CkmGauss.neg, CkmGauss.normSq, CkmGauss.ofReal,
      CkmGauss.scaleReal, CkmGauss.mul, CkmGauss.conj] <;>
    ring

/-- Negate the `τ` entry of a cleared column. -/
def negTau (u : PmnsVec3 R) : PmnsVec3 R := { u with tau := CkmGauss.neg u.tau }

/-- **The flipped generator on a column is the old generator on the column with `τ` negated**,
up to the sign of the `τ` row (a charged-lepton rephasing, which moves no `|U_{αi}|²`). -/
theorem col_flip (z12 z23 : CkmGauss R) (ve vmu vtau : R) :
    applyCayleyDagRealVec z12 (CkmGauss.neg z23) ve vmu vtau =
      negTau (applyCayleyDagRealVec z12 z23 ve vmu (-vtau)) := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  ext <;>
    simp only [applyCayleyDagRealVec, negTau, cayleySectorNumer, CkmMat3.conjTranspose,
      CkmMat3.sum3, CkmGauss.neg, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.mul, CkmGauss.add, CkmGauss.conj] <;>
    ring

end Flip

/-! ## The sign is a basis-independent quantity -/

section Invariant

variable {R : Type*} [CommRing R]

/-- The 2–3 step read against a neutrino column `u`: `t₂₃ = z₂₃ u_τ conj(u_μ)`. -/
def stepInv23 (z23 uμ uτ : CkmGauss R) : CkmGauss R :=
  CkmGauss.mul z23 (CkmGauss.mul uτ (CkmGauss.conj uμ))

/-- **Rephasing the lepton doublets leaves `t₂₃` unchanged.** The doublet phases `d₂, d₃` act on
the generator as `z₂₃ ↦ d₂ conj(d₃) z₂₃` and on the neutrino column as `u_μ ↦ d₂ u_μ`,
`u_τ ↦ d₃ u_τ`. -/
theorem stepInv23_rephase (d2 d3 z23 uμ uτ : CkmGauss R) (h2 : CkmGauss.normSq d2 = 1)
    (h3 : CkmGauss.normSq d3 = 1) :
    stepInv23 (CkmGauss.mul (CkmGauss.mul d2 (CkmGauss.conj d3)) z23) (CkmGauss.mul d2 uμ)
      (CkmGauss.mul d3 uτ) = stepInv23 z23 uμ uτ := by
  obtain ⟨x2, y2⟩ := d2
  obtain ⟨x3, y3⟩ := d3
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨m1, m2⟩ := uμ
  obtain ⟨t1, t2⟩ := uτ
  simp only [CkmGauss.normSq] at h2 h3
  ext <;> simp only [stepInv23, CkmGauss.mul, CkmGauss.conj]
  · linear_combination
      ((x3 ^ 2 + y3 ^ 2) * (c1 * (t1 * m1 + t2 * m2) - c2 * (t2 * m1 - t1 * m2))) * h2 +
      (c1 * (t1 * m1 + t2 * m2) - c2 * (t2 * m1 - t1 * m2)) * h3
  · linear_combination
      ((x3 ^ 2 + y3 ^ 2) * (c1 * (t2 * m1 - t1 * m2) + c2 * (t1 * m1 + t2 * m2))) * h2 +
      (c1 * (t2 * m1 - t1 * m2) + c2 * (t1 * m1 + t2 * m2)) * h3

/-- **The phase of the neutrino column leaves `t₂₃` unchanged.** -/
theorem stepInv23_colPhase (w z23 uμ uτ : CkmGauss R) (hw : CkmGauss.normSq w = 1) :
    stepInv23 z23 (CkmGauss.mul w uμ) (CkmGauss.mul w uτ) = stepInv23 z23 uμ uτ := by
  obtain ⟨x, y⟩ := w
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨m1, m2⟩ := uμ
  obtain ⟨t1, t2⟩ := uτ
  simp only [CkmGauss.normSq] at hw
  ext <;> simp only [stepInv23, CkmGauss.mul, CkmGauss.conj]
  · linear_combination (c1 * (t1 * m1 + t2 * m2) - c2 * (t2 * m1 - t1 * m2)) * hw
  · linear_combination (c1 * (t2 * m1 - t1 * m2) + c2 * (t1 * m1 + t2 * m2)) * hw

/-- **On the trimaximal column `(1, 1, 1)`, `t₂₃ = z₂₃`; on the column `(1, 1, -1)` of the
`τ`-flipped frame, `t₂₃ = -z₂₃`.** So the flip changes the sign of a basis-independent quantity. -/
theorem stepInv23_trimaximal (z23 : CkmGauss R) :
    stepInv23 z23 CkmGauss.one CkmGauss.one = z23 ∧
      stepInv23 z23 CkmGauss.one (CkmGauss.neg CkmGauss.one) = CkmGauss.neg z23 := by
  obtain ⟨c1, c2⟩ := z23
  refine ⟨?_, ?_⟩ <;> ext <;>
    simp only [stepInv23, CkmGauss.mul, CkmGauss.conj, CkmGauss.one, CkmGauss.neg] <;> ring

/-- **`N32` keeps the sign.** The root naming `q ↔ q⁻¹` sends `h ↦ -h` and fixes `[2]_q`, `[3]_q`;
the modulus `c_e` is odd in `h`, so a reading `c ([2][3]) = ε h` stays one after the swap. -/
theorem eps_n32 (h b23 c ε : R) (hc : c * b23 = ε * h) : (-c) * b23 = ε * (-h) := by
  linear_combination -hc

/-- **`N37` keeps the sign.** Conjugation sends `z₂₃ ↦ conj z₂₃`, which fixes a real `z₂₃`. -/
theorem eps_n37 (c : R) : CkmGauss.conj (⟨c, 0⟩ : CkmGauss R) = ⟨c, 0⟩ := by
  ext <;> simp [CkmGauss.conj]

end Invariant

/-! ## The sign is the octant -/

section Octant

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The squared modulus of a real point. -/
theorem normSq_real (c : R) : CkmGauss.normSq (⟨c, 0⟩ : CkmGauss R) = c ^ 2 := by
  simp [CkmGauss.normSq]

/-- **`ε₂₃ = -1` is the lower octant**, whatever `z₁₂`. -/
theorem octant_of_minus (z12 : CkmGauss R) (c : R) (hc : 0 < c) (hc1 : c ^ 2 < 1) :
    CkmGauss.normSq (pmns3Col3 z12 ⟨-c, 0⟩).mu < CkmGauss.normSq (pmns3Col3 z12 ⟨-c, 0⟩).tau := by
  have hs : CkmGauss.normSq (⟨-c, 0⟩ : CkmGauss R) < 1 := by
    rw [normSq_real]; nlinarith
  refine ((pmns3_atmospheric_octant_dichotomy z12 ⟨-c, 0⟩ hs).2.2).2 ?_
  have h0 : 0 ≤ CkmGauss.normSq z12 := by
    unfold CkmGauss.normSq; positivity
  show 2 * (-c) < CkmGauss.normSq z12
  linarith

/-- **`ε₂₃ = +1` is the upper octant when `|z₁₂|² < 2c`.** -/
theorem octant_of_plus (z12 : CkmGauss R) (c : R) (hc1 : c ^ 2 < 1)
    (hup : CkmGauss.normSq z12 < 2 * c) :
    CkmGauss.normSq (pmns3Col3 z12 ⟨c, 0⟩).tau < CkmGauss.normSq (pmns3Col3 z12 ⟨c, 0⟩).mu := by
  have hs : CkmGauss.normSq (⟨c, 0⟩ : CkmGauss R) < 1 := by rw [normSq_real]; exact hc1
  exact ((pmns3_atmospheric_octant_dichotomy z12 ⟨c, 0⟩ hs).1).2 hup

/-- **Main's moduli give `|z₁₂|² < 2c` when `h [3] < 2 [2]`.** Cleared: `|z₁₂|² [2]² = h²` and
`c [2][3] = h`. -/
theorem upper_of_moduli (n12 c h b2 b3 : R) (hh : 0 < h) (hb2 : 0 < b2) (hb3 : 0 < b3)
    (hn : n12 * b2 ^ 2 = h ^ 2) (hcm : c * (b2 * b3) = h) (hb : h * b3 < 2 * b2) :
    n12 < 2 * c := by
  have hk : 0 < b2 ^ 2 * b3 := by positivity
  have e1 : n12 * (b2 ^ 2 * b3) = h ^ 2 * b3 := by rw [← hn]; ring
  have e2 : 2 * c * (b2 ^ 2 * b3) = 2 * h * b2 := by
    calc 2 * c * (b2 ^ 2 * b3) = 2 * b2 * (c * (b2 * b3)) := by ring
      _ = 2 * h * b2 := by rw [hcm]; ring
  have hlt : n12 * (b2 ^ 2 * b3) < 2 * c * (b2 ^ 2 * b3) := by
    rw [e1, e2]; nlinarith
  exact lt_of_mul_lt_mul_right hlt hk.le

/-- With `0 ≤ h ≤ 1/2` (`2h ≤ 1`) the condition `h [3] < 2 [2]` holds: the second half of
`pmns3_h5_jm_upper_octant_pos`. -/
theorem jm_condition (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q) (hh0 : 0 ≤ qHeckeH q qi)
    (hh2 : 2 * qHeckeH q qi ≤ 1) : qHeckeH q qi * qInt3 q qi < 2 * qInt2 q qi := by
  have := (pmns3_h5_jm_upper_octant_pos q qi hq hqpos hh0 hh2).2
  linarith

end Octant

/-! ## The sign is free -/

section Free

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Main's F10 data without the sign.** Nearest-neighbour support (only `z₁₂`, `z₂₃`), the
cleared modulus and `C₅` phase of `z₁₂` (`[2] Re z₁₂ = h c₅`, `[2] Im z₁₂ = -h s₅`), `z₂₃` real,
and the modulus of `z₂₃` (`c [2][3] = h`, `|Re z₂₃| = c`). -/
def F10Shape (h b2 b3 c5 s5 c : R) (z12 z23 : CkmGauss R) : Prop :=
  b2 * z12.re = h * c5 ∧ b2 * z12.im = -(h * s5) ∧ z23.im = 0 ∧ c * (b2 * b3) = h ∧
    z23.re ^ 2 = c ^ 2

/-- **The octant sign is free.** Over any proposition `P` that holds (in practice `SMModel s k`
of `EWChoicesOverSMModel`, whose axioms S0–S2 carry no mixing datum), the two readouts
`z₂₃ = +c` and `z₂₃ = -c` satisfy the same F10 data and give opposite octants. -/
theorem octant_free (P : Prop) (hP : P) (h b2 b3 c5 s5 c : R) (z12 : CkmGauss R)
    (h5 : b2 * z12.re = h * c5) (h5' : b2 * z12.im = -(h * s5)) (hcm : c * (b2 * b3) = h)
    (hc : 0 < c) (hc1 : c ^ 2 < 1) (hup : CkmGauss.normSq z12 < 2 * c) :
    (P ∧ F10Shape h b2 b3 c5 s5 c z12 ⟨c, 0⟩ ∧
        CkmGauss.normSq (pmns3Col3 z12 ⟨c, 0⟩).tau <
          CkmGauss.normSq (pmns3Col3 z12 ⟨c, 0⟩).mu) ∧
      (P ∧ F10Shape h b2 b3 c5 s5 c z12 ⟨-c, 0⟩ ∧
        CkmGauss.normSq (pmns3Col3 z12 ⟨-c, 0⟩).mu <
          CkmGauss.normSq (pmns3Col3 z12 ⟨-c, 0⟩).tau) := by
  refine ⟨⟨hP, ⟨h5, h5', rfl, hcm, rfl⟩, octant_of_plus z12 c hc1 hup⟩,
    ⟨hP, ⟨h5, h5', rfl, hcm, by ring⟩, octant_of_minus z12 c hc hc1⟩⟩

end Free

/-! ## A smaller premise: the `C₅` phase read for both steps -/

section C5

variable {R : Type*} [CommRing R]

/-- Fifth power in `CkmGauss R`. -/
def pow5 (z : CkmGauss R) : CkmGauss R :=
  CkmGauss.mul z (CkmGauss.mul z (CkmGauss.mul z (CkmGauss.mul z z)))

/-- **Main's `C₅` phase of `z₁₂` is a fifth root of unity.** With `4c₅² + 2c₅ = 1` and
`c₅² + s₅² = 1`, `(c₅ - i s₅)⁵ = 1`: the real part is `16c⁵ - 20c³ + 5c`, the Chebyshev value
`T₅(c)`, and `T₅(c) - 1 = (c - 1)(4c² + 2c - 1)²`. -/
theorem c5_phase_fifth_root (c s : R) (hc : 4 * c ^ 2 + 2 * c - 1 = 0)
    (hs : c ^ 2 + s ^ 2 = 1) : pow5 (⟨c, -s⟩ : CkmGauss R) = CkmGauss.one := by
  have hs' : c ^ 2 + s ^ 2 - 1 = 0 := by rw [hs]; ring
  ext <;> simp only [pow5, CkmGauss.mul, CkmGauss.one]
  · linear_combination (5 * c * (-3 * c ^ 2 + s ^ 2 + 1)) * hs' +
      ((c - 1) * (4 * c ^ 2 + 2 * c - 1)) * hc
  · linear_combination (-s * (-11 * c ^ 2 + s ^ 2 + 1)) * hs' +
      (-s * (4 * c ^ 2 - 2 * c - 1)) * hc

/-- **A real unit that is a fifth root of unity is `1`.** -/
theorem real_fifth_root_eq_one (x : R) (hx : x ^ 2 = 1)
    (h5 : pow5 (⟨x, 0⟩ : CkmGauss R) = CkmGauss.one) : x = 1 := by
  have hre := congrArg CkmGauss.re h5
  simp only [pow5, CkmGauss.mul, CkmGauss.one] at hre
  linear_combination hre - (x + x ^ 3) * hx

/-- **`-1` is not a fifth root of unity** (in characteristic other than 2). -/
theorem neg_one_not_fifth_root (h2 : (2 : R) ≠ 0) :
    pow5 (⟨-1, 0⟩ : CkmGauss R) ≠ CkmGauss.one := by
  intro h
  apply h2
  have := real_fifth_root_eq_one (-1 : R) (by ring) h
  linear_combination -this

/-- **The `C₅` reading fixes the sign.** If the unit phase `(ε, 0)` of the real 2–3 step is a fifth
root of unity, as the phase of the 1–2 step is, then `ε = 1`. -/
theorem c5_reading_fixes_eps (ε : R) (hε : ε ^ 2 = 1)
    (h5 : pow5 (⟨ε, 0⟩ : CkmGauss R) = CkmGauss.one) : ε = 1 :=
  real_fifth_root_eq_one ε hε h5

/-- **With `ε = 1` the relative phase of the two steps is one `ℤ/5` step**: `(ε, 0) conj(c₅ - i s₅)`
is `c₅ + i s₅`, again a fifth root of unity; with `ε = -1` it is `-(c₅ + i s₅)`. -/
theorem relative_phase (c s : R) :
    CkmGauss.mul (⟨1, 0⟩ : CkmGauss R) (CkmGauss.conj ⟨c, -s⟩) = ⟨c, s⟩ ∧
      CkmGauss.mul (⟨-1, 0⟩ : CkmGauss R) (CkmGauss.conj ⟨c, -s⟩) = ⟨-c, -s⟩ := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp only [CkmGauss.mul, CkmGauss.conj] <;> ring

end C5

/-! ## Not vacuous -/

/-- **Not vacuous.** Over `ℤ` at `z₁₂ = (1, 1)`, `z₂₃ = ±(2, 0)`: the cleared octant difference
`|u_τ3|² - |u_μ3|² = 4 (1 - |z₂₃|²)(|z₁₂|² - 2 Re z₂₃)` is `-12 (2 - 4) = 24` and
`-12 (2 + 4) = -72`, of opposite signs. -/
theorem octant_nonvacuous :
    CkmGauss.normSq (pmns3Col3 (⟨1, 1⟩ : CkmGauss ℤ) ⟨2, 0⟩).tau -
        CkmGauss.normSq (pmns3Col3 (⟨1, 1⟩ : CkmGauss ℤ) ⟨2, 0⟩).mu = 24 ∧
      CkmGauss.normSq (pmns3Col3 (⟨1, 1⟩ : CkmGauss ℤ) ⟨-2, 0⟩).tau -
        CkmGauss.normSq (pmns3Col3 (⟨1, 1⟩ : CkmGauss ℤ) ⟨-2, 0⟩).mu = -72 := by
  refine ⟨?_, ?_⟩
  · rw [pmns3_atmospheric_octant_factorization]; simp [CkmGauss.normSq]
  · rw [pmns3_atmospheric_octant_factorization]; simp [CkmGauss.normSq]

end QOU.StandardModel.NeutrinoOctantSign
