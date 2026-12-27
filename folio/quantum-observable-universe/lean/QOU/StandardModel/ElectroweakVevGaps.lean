import Mathlib.Tactic
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition

/-!
# QOU.StandardModel.ElectroweakVevGaps — derivation attempts for the four open slots of the
# electroweak vev fixed point

`QOU.StandardModel.EwVevDecomposition.EwVevHypotheses` splits the electroweak vev fixed point

  `N_v = q·([2]_q/2)·[4]_q[6]_q[8]_q + 1/π − α·H·(1 − h²·α)`, `h = q − q⁻¹`,  `α = 1/N_v`,

into named hypotheses. This module attempts each open slot and records what follows.
Audit: `docs/audits/2026-11-20-ew-vev-gaps.md`; probe:
`computations/probes/ew_vev_gaps_probe.py`; beans `qou-rpt1`, `qou-myxi`.

## Results

1. **Tree prefactor, bar parity (proved, generic field).** The balanced quantum integer is
   bar-invariant (`qIntF_bar`), and the tree term satisfies `T(q⁻¹)·q² = T(q)`
   (`ewTreeF_bar`). So `T` is bar-invariant only if `q² = 1` or `T = 0`
   (`ewTreeF_bar_invariant_imp`). The factor `q` therefore cannot come from any expression
   in bar-invariant data (quantum integers, quantum dimensions): it needs a bar-breaking
   source. The EM tree `q[9][10]` carries the same factor (`emTreeF_bar`).

2. **Tree prefactor, dressing exponent (proved, ordered).** For `q > 1`, `[2]_q/2 > 1`
   (`dressing_gt_one`), so the family `T_k = q([2]/2)^k[4][6][8]` is strictly increasing in
   `k` (`treeK_strictMono`). The two candidate rules found force `k = 0` (the EM tree rule
   `q·∏[n_i]` applied uniformly) or `k = 3` (one ratio `[2]/2` per extra link component);
   the published value is `k = 1`. No rule forcing `k = 1` was found.

3. **Zero-mode counting rule (proved, reduction).** The rule
   `Z = n_carriers · g(Σ₄) / Area(Σ₄)` gives `2/(3π)` at the two EM carriers
   (`perCarrier_em`) and `1/π` at the three EW carriers (`perCarrier_ew`; both in the
   `Transcendental` companion). It is the unique
   rule of the form `Z = Σ_i (a·g_i + b) / Area` (affine in the carrier Seifert genus) that
   gives both values (`genusAffine_unique`). It was found by solving against the two corpus
   values, so it shows the two values are mutually consistent under one rule; it does not
   derive either.

4. **Loop sign (proved arithmetic, reduction).** With the one-loop coefficient
   `b₀ = −(11/3)C_A + (2/3)ΣT(Weyl) + (1/3)ΣT(complex scalar)`, the SM `SU(2)_L` content
   gives `b₀ = −19/6` (`b0_su2_sm`), and any abelian group with a charged fermion gives
   `b₀ > 0` (`b0_abelian_pos`). The rule `s = sgn b₀` (`signRule`, in this `b₀` convention) gives `s = −1` for `SU(2)_L` and
   `s = +1` for an abelian group (`signRule_su2`, `signRule_abelian`). Following the custodial
   `SU(2)_L × SU(2)_R` bidoublet closure (`QOU.StandardModel.ElectroweakVevCustodialClosure`,
   PR #18917) and owner ruling 2026-12-24 22:35Z ("promote the σ = -1 custodial"), the production
   vev loop sign is `ewLoopSign = -1` (`signRule_su2`); `signRule_ew_abelian` is retained for
   backward compatibility.

5. **Loop coupling (proved identity + incompatibility).** For a loop coupling `κ` not tied to
   `N_v`, `N(κ) − N(κ') = −H(κ − κ')(1 − c(κ + κ'))` (`loopShift_identity`), so the
   comparison constrains `κ` only through that difference. The `SU(2)_L` reading of item 4
   would put the gauge coupling `α₂ > 1/30` in the loop; the self-consistency
   `κ·N_v = 1` with `N_v > 100` forces `κ < 1/100`. The two cannot hold together
   (`su2_coupling_not_selfConsistent`).

6. **Reduced decomposition (conditional).** `EwVevReducedHypotheses` replaces the zero-mode
   and sign fields of `EwVevHypotheses` by the uniform per-carrier rule and the `b₀` sign
   rule plus a sector assignment, and makes the dressing exponent an explicit field.
   `ewVevReduced_imp_hypotheses` derives `EwVevHypotheses`. It has no instance.
-/

namespace QOU.StandardModel.EwVevGaps

open QOU.QInteger (qIntBal)
open QOU.Archimedean (gaussBonnetAreaP)

/-! ## Section 1: bar parity of the tree term

Ring forms first: inverses are `Ring.inverse`, and the bar involution needs `q` to be a unit. The
field forms (`qIntF`, `ewTreeF`, `emTreeF` and their bar lemmas) are in the `FieldForm` section
below, each proved from its ring form. -/

section BarParityRing

variable {K : Type*} [CommRing K]

/-- Balanced quantum integer over a commutative ring, `[n]_q = (qⁿ − q⁻ⁿ)·(q − q⁻¹)⁻¹` with
`Ring.inverse`. Over a field it is `qIntF` (`qIntF_eq_qIntR`). -/
noncomputable def qIntR (q : K) (n : ℕ) : K :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

private theorem inverse_inverse_of_isUnit {q : K} (hq : IsUnit q) :
    Ring.inverse (Ring.inverse q) = q := by
  calc Ring.inverse (Ring.inverse q) = Ring.inverse (Ring.inverse q) * (Ring.inverse q * q) := by
        rw [Ring.inverse_mul_cancel _ hq, mul_one]
    _ = q := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hq.ringInverse, one_mul]

private theorem inverse_neg' (x : K) : Ring.inverse (-x) = -Ring.inverse x := by
  by_cases hx : IsUnit x
  · have hnx : IsUnit (-x) := hx.neg
    have h1 : (-x) * Ring.inverse (-x) = 1 := Ring.mul_inverse_cancel _ hnx
    have h2 : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hx
    calc Ring.inverse (-x) = Ring.inverse (-x) * (x * Ring.inverse x) := by rw [h2, mul_one]
      _ = -(((-x) * Ring.inverse (-x)) * Ring.inverse x) := by ring
      _ = -Ring.inverse x := by rw [h1, one_mul]
  · have hnx : ¬ IsUnit (-x) := fun h => hx (by simpa using h.neg)
    rw [Ring.inverse_non_unit _ hx, Ring.inverse_non_unit _ hnx, neg_zero]

/-- `[n]_q` is invariant under the bar involution `q ↦ q⁻¹`, for `q` a unit. -/
theorem qIntR_bar (q : K) (hq : IsUnit q) (n : ℕ) : qIntR (Ring.inverse q) n = qIntR q n := by
  unfold qIntR
  rw [inverse_inverse_of_isUnit hq,
    show Ring.inverse q ^ n - q ^ n = -(q ^ n - Ring.inverse q ^ n) by ring,
    show Ring.inverse q - q = -(q - Ring.inverse q) by ring, inverse_neg']
  ring

/-- The electroweak tree term `q·([2]_q/2)·[4]_q[6]_q[8]_q` over a commutative ring. -/
noncomputable def ewTreeR (q : K) : K :=
  q * (qIntR q 2 * Ring.inverse 2) * qIntR q 4 * qIntR q 6 * qIntR q 8

/-- The EM tree term `q·[9]_q[10]_q` over a commutative ring. -/
noncomputable def emTreeR (q : K) : K := q * qIntR q 9 * qIntR q 10

/-- **Bar ratio of the EW tree, ring form.** `T(q⁻¹)·q² = T(q)` for `q` a unit. -/
theorem ewTreeR_bar (q : K) (hq : IsUnit q) : ewTreeR (Ring.inverse q) * q ^ 2 = ewTreeR q := by
  unfold ewTreeR
  rw [qIntR_bar q hq, qIntR_bar q hq, qIntR_bar q hq, qIntR_bar q hq]
  have e0 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (q * (qIntR q 2 * Ring.inverse 2) * qIntR q 4 * qIntR q 6 * qIntR q 8) * e0

/-- **Bar ratio of the EM tree, ring form.** `T_EM(q⁻¹)·q² = T_EM(q)` for `q` a unit. -/
theorem emTreeR_bar (q : K) (hq : IsUnit q) : emTreeR (Ring.inverse q) * q ^ 2 = emTreeR q := by
  unfold emTreeR
  rw [qIntR_bar q hq, qIntR_bar q hq]
  have e0 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (q * qIntR q 9 * qIntR q 10) * e0

/-- **The tree term is not bar-invariant, domain form.** If `T(q⁻¹) = T(q) ≠ 0` then `q² = 1`. -/
theorem ewTreeR_bar_invariant_imp [IsDomain K] (q : K) (hq : IsUnit q) (hT : ewTreeR q ≠ 0)
    (hbar : ewTreeR (Ring.inverse q) = ewTreeR q) : q ^ 2 = 1 := by
  have h := ewTreeR_bar q hq
  rw [hbar] at h
  have h' : ewTreeR q * (q ^ 2 - 1) = 0 := by linear_combination h
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd h0 hT
  · linear_combination h0

end BarParityRing

/-! ## Section 2: the dressing exponent

Ring-first (qou-3wo3): the inverse `q⁻¹` is a unit partner `qi` with `q * qi = 1`, and the
halving is `Ring.inverse 2`, exactly as in `ewDressedTreeComplexity`. -/

section Dressing

variable {K : Type*} [CommRing K]

/-- The tree family `T_k(q) = q·([2]_q/2)^k·[4]_q[6]_q[8]_q` over a commutative ring; `k = 1` is
the published tree (`treeK_one`). -/
noncomputable def treeK (q : K) (k : ℕ) : K :=
  ewBareCrossingComplexity q * (qIntBal q 2 * Ring.inverse 2) ^ k

theorem treeK_one (q : K) : treeK q 1 = ewDressedTreeComplexity q := by
  unfold treeK ewDressedTreeComplexity
  rw [pow_one]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- For `q > 1` with unit partner `qi` (`q·qi = 1`), `[2]_q = q + qi > 2`: the dressing ratio
`[2]_q/2` exceeds `1`. Ring-first form of the old `ℝ` statement `1 < (q + q⁻¹)/2`. -/
theorem dressing_gt_one (q qi : K) (hq : 1 < q) (hqi : q * qi = 1) : 2 < q + qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have key : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hqi
  have hpos : 0 < q * (q + qi - 2) := by rw [key]; exact pow_pos (sub_pos.mpr hq) 2
  have := (pos_iff_pos_of_mul_pos hpos).mp hq0
  linarith

/-- **The exponent is not inert.** With `D > 1` and a positive bare product `B`,
`k ↦ B·D^k` is strictly increasing; in particular `T_0 < T_1 < T_3`. -/
theorem treeK_strictMono_of (B D : K) (hB : 0 < B) (hD : 1 < D) :
    StrictMono (fun k : ℕ => B * D ^ k) := by
  intro m n hmn
  exact mul_lt_mul_of_pos_left (pow_lt_pow_right₀ hD hmn) hB

theorem treeK_strictMono (q : K) (hB : 0 < ewBareCrossingComplexity q)
    (hD : 1 < qIntBal q 2 * Ring.inverse 2) : treeK q 0 < treeK q 1 ∧ treeK q 1 < treeK q 3 := by
  have hm := treeK_strictMono_of _ _ hB hD
  exact ⟨hm (by norm_num), hm (by norm_num)⟩

end Dressing

/-! ## Section 3: a uniform zero-mode counting rule -/

/-- Symbolic per-carrier rule `Z(p) = n · g · (gaussBonnetAreaP p g)⁻¹` over a commutative ring
(`Ring.inverse`). Over a field it is `perCarrierZeroModeP` (`perCarrierZeroModeP_eq_R`). -/
noncomputable def perCarrierZeroModeR {K : Type*} [CommRing K] (p n g : K) : K :=
  n * g * Ring.inverse (gaussBonnetAreaP p g)

/-- **Uniqueness among genus-affine rules.** Suppose each carrier of Seifert genus `g_i`
contributes `a·g_i + b` (then divided by the common area). The EM carriers have genera
`4, 4` and must total `8`; the EW carriers have genera `1, 2, 3` and must total `12`. Then
`a = 0` and `b = 4`: the contribution is independent of the carrier genus and equals
`g(Σ₄) = 4`. -/
theorem genusAffine_unique {K : Type*} [CommRing K] [IsDomain K] [CharZero K] (a b : K)
    (hem : (a * 4 + b) + (a * 4 + b) = 8)
    (hew : (a * 1 + b) + (a * 2 + b) + (a * 3 + b) = 12) : a = 0 ∧ b = 4 := by
  have h12 : (12 : K) * a = 0 := by linear_combination 3 * hem - 2 * hew
  have ha : a = 0 := by
    rcases mul_eq_zero.mp h12 with h | h
    · exact absurd h (by norm_num)
    · exact h
  refine ⟨ha, ?_⟩
  rw [ha] at hem
  have h2 : (2 : K) * (b - 4) = 0 := by linear_combination hem
  rcases mul_eq_zero.mp h2 with h | h
  · exact absurd h (by norm_num)
  · linear_combination h

/-! ## Section 4: the loop sign from the one-loop coefficient -/

section LoopSignRing

variable {K : Type*} [CommRing K]

/-- One-loop gauge coefficient over a commutative ring, with `1/3` read as `Ring.inverse 3`:
`b₀ = −11·3⁻¹·C_A + 2·3⁻¹·ΣT(Weyl) + 3⁻¹·ΣT(complex scalar)`. Over a field it is `oneLoopB0`
(`oneLoopB0_eq_R`). -/
noncomputable def oneLoopB0R (CA weylT scalarT : K) : K :=
  -(11 * Ring.inverse 3) * CA + (2 * Ring.inverse 3) * weylT + Ring.inverse 3 * scalarT

/-- **SM `SU(2)_L`, ring form.** With `2` and `3` units, `b₀ = −19·(3·2)⁻¹`. -/
theorem b0R_su2_sm (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    oneLoopB0R (2 : K) (12 * Ring.inverse 2) (Ring.inverse 2) =
      -(19 * (Ring.inverse 3 * Ring.inverse 2)) := by
  unfold oneLoopB0R
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have _e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ h3
  linear_combination (22 * Ring.inverse (3 : K)) * e2

variable [LinearOrder K] [IsStrictOrderedRing K]

private theorem inverse_pos_of_pos {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x :=
  (pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos)).mp hx

/-- **Abelian groups screen, ring form.** With `C_A = 0`, `3` a unit, some charged Weyl fermion
(`weylT > 0`) and `scalarT ≥ 0`, `b₀ > 0`. -/
theorem b0R_abelian_pos (h3 : IsUnit (3 : K)) (weylT scalarT : K) (hw : 0 < weylT)
    (hs : 0 ≤ scalarT) : 0 < oneLoopB0R (0 : K) weylT scalarT := by
  unfold oneLoopB0R
  have hi := inverse_pos_of_pos (by norm_num : (0 : K) < 3) h3
  have h1 := mul_pos (mul_pos two_pos hi) hw
  have h2 := mul_nonneg hi.le hs
  linarith

/-- Sign rule: anti-screening (`b₀ < 0`) gives `s = −1`, otherwise `s = +1`. -/
def signRule (b : K) : K := if b < 0 then -1 else 1

theorem signRuleR_su2 (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    signRule (oneLoopB0R (2 : K) (12 * Ring.inverse 2) (Ring.inverse 2)) = -1 := by
  rw [b0R_su2_sm h2 h3]; unfold signRule
  have hi3 := inverse_pos_of_pos (by norm_num : (0 : K) < 3) h3
  have hi2 := inverse_pos_of_pos (by norm_num : (0 : K) < 2) h2
  have : 0 < 19 * (Ring.inverse (3 : K) * Ring.inverse 2) := by positivity
  rw [if_pos (by linarith)]

theorem signRuleR_abelian (h3 : IsUnit (3 : K)) (weylT scalarT : K) (hw : 0 < weylT)
    (hs : 0 ≤ scalarT) : signRule (oneLoopB0R (0 : K) weylT scalarT) = 1 := by
  unfold signRule; rw [if_neg (not_lt.mpr (b0R_abelian_pos h3 weylT scalarT hw hs).le)]

end LoopSignRing

/-! ## Field forms of Sections 1, 3 and 4

Each declaration here is the field reading of a ring form above. -/

section FieldForm

variable {K : Type*} [Field K]

/-- Balanced quantum integer over a field, `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
def qIntF (q : K) (n : ℕ) : K := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem qIntF_eq_qIntR (q : K) (n : ℕ) : qIntF q n = qIntR q n := by
  simp only [qIntF, qIntR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- `[n]_q` is invariant under the bar involution `q ↦ q⁻¹`. -/
theorem qIntF_bar (q : K) (n : ℕ) : qIntF q⁻¹ n = qIntF q n := by
  by_cases hq : q = 0
  · subst hq; rw [inv_zero]
  · have := qIntR_bar q (Ne.isUnit hq) n
    rwa [Ring.inverse_eq_inv', ← qIntF_eq_qIntR, ← qIntF_eq_qIntR] at this

/-- The electroweak tree term `q·([2]_q/2)·[4]_q[6]_q[8]_q` over a field. -/
def ewTreeF (q : K) : K := q * (qIntF q 2 / 2) * qIntF q 4 * qIntF q 6 * qIntF q 8

/-- The EM tree term `q·[9]_q[10]_q` over a field. -/
def emTreeF (q : K) : K := q * qIntF q 9 * qIntF q 10

theorem ewTreeF_eq_R (q : K) : ewTreeF q = ewTreeR q := by
  simp only [ewTreeF, ewTreeR, qIntF_eq_qIntR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem emTreeF_eq_R (q : K) : emTreeF q = emTreeR q := by
  simp only [emTreeF, emTreeR, qIntF_eq_qIntR]

/-- **Bar ratio of the EW tree.** `T(q⁻¹)·q² = T(q)` for `q ≠ 0`. -/
theorem ewTreeF_bar (q : K) (hq : q ≠ 0) : ewTreeF q⁻¹ * q ^ 2 = ewTreeF q := by
  have := ewTreeR_bar q hq.isUnit
  rwa [Ring.inverse_eq_inv', ← ewTreeF_eq_R, ← ewTreeF_eq_R] at this

/-- **Bar ratio of the EM tree.** `T_EM(q⁻¹)·q² = T_EM(q)` for `q ≠ 0`. -/
theorem emTreeF_bar (q : K) (hq : q ≠ 0) : emTreeF q⁻¹ * q ^ 2 = emTreeF q := by
  have := emTreeR_bar q hq.isUnit
  rwa [Ring.inverse_eq_inv', ← emTreeF_eq_R, ← emTreeF_eq_R] at this

/-- **The tree term is not bar-invariant.** If `T(q⁻¹) = T(q) ≠ 0` then `q² = 1`. So for
`q² ≠ 1` the factor `q` cannot be produced by any expression in bar-invariant data. -/
theorem ewTreeF_bar_invariant_imp (q : K) (hq : q ≠ 0) (hT : ewTreeF q ≠ 0)
    (hbar : ewTreeF q⁻¹ = ewTreeF q) : q ^ 2 = 1 := by
  rw [ewTreeF_eq_R] at hT
  rw [ewTreeF_eq_R, ewTreeF_eq_R, ← Ring.inverse_eq_inv'] at hbar
  exact ewTreeR_bar_invariant_imp q hq.isUnit hT hbar

/-- Symbolic per-carrier rule `Z(p) = n · g / gaussBonnetAreaP p g` over `[Field K] [CharZero K]`. -/
def perCarrierZeroModeP [CharZero K] (p n g : K) : K :=
  n * g / gaussBonnetAreaP p g

theorem perCarrierZeroModeP_eq_R [CharZero K] (p n g : K) :
    perCarrierZeroModeP p n g = perCarrierZeroModeR p n g := by
  simp only [perCarrierZeroModeP, perCarrierZeroModeR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- One-loop gauge coefficient `b₀ = −(11/3)C_A + (2/3)·ΣT(Weyl) + (1/3)·ΣT(complex scalar)`
(positive = screening). -/
def oneLoopB0 (CA weylT scalarT : K) : K :=
  -(11 / 3) * CA + (2 / 3) * weylT + (1 / 3) * scalarT

theorem oneLoopB0_eq_R (CA weylT scalarT : K) :
    oneLoopB0 CA weylT scalarT = oneLoopB0R CA weylT scalarT := by
  simp only [oneLoopB0, oneLoopB0R, Ring.inverse_eq_inv', div_eq_mul_inv, one_mul]

/-- **SM `SU(2)_L`.** `C_A = 2`; twelve left-handed Weyl doublets (three generations of one
lepton doublet and three coloured quark doublets) with `T = 1/2`; one complex Higgs doublet
with `T = 1/2`. Then `b₀ = −19/6`. -/
theorem b0_su2_sm [LinearOrder K] [IsStrictOrderedRing K] :
    oneLoopB0 (2 : K) (12 * (1 / 2)) (1 / 2) = -(19 / 6) := by
  have := b0R_su2_sm (K := K) (two_ne_zero (α := K)).isUnit (three_ne_zero (α := K)).isUnit
  rw [oneLoopB0_eq_R, one_div, ← Ring.inverse_eq_inv', this]
  simp only [Ring.inverse_eq_inv']
  ring

/-- **Abelian groups screen.** With `C_A = 0`, some charged Weyl fermion (`weylT > 0`) and
`scalarT ≥ 0`, `b₀ > 0`. -/
theorem b0_abelian_pos [LinearOrder K] [IsStrictOrderedRing K] (weylT scalarT : K)
    (hw : 0 < weylT) (hs : 0 ≤ scalarT) : 0 < oneLoopB0 (0 : K) weylT scalarT := by
  rw [oneLoopB0_eq_R]
  exact b0R_abelian_pos (three_ne_zero (α := K)).isUnit weylT scalarT hw hs

theorem signRule_su2 [LinearOrder K] [IsStrictOrderedRing K] :
    signRule (oneLoopB0 (2 : K) (12 * (1 / 2)) (1 / 2)) = -1 := by
  rw [oneLoopB0_eq_R, one_div, ← Ring.inverse_eq_inv']
  exact signRuleR_su2 (two_ne_zero (α := K)).isUnit (three_ne_zero (α := K)).isUnit

theorem signRule_abelian [LinearOrder K] [IsStrictOrderedRing K] (weylT scalarT : K)
    (hw : 0 < weylT) (hs : 0 ≤ scalarT) : signRule (oneLoopB0 (0 : K) weylT scalarT) = 1 := by
  rw [oneLoopB0_eq_R]
  exact signRuleR_abelian (three_ne_zero (α := K)).isUnit weylT scalarT hw hs

/-- **Abelian reading of the electroweak loop (interim 2026-12-19 ruling, `σ = +1`; superseded).**
With the SM vev-sector matter content (`ΣT(Weyl) = 6`, `ΣT(scalar) = 1/2`) and no non-abelian gauge
self-coupling (`C_A = 0`), `s = sgn b₀ = +1`. Retained for backward compatibility; following
`QOU.StandardModel.ElectroweakVevCustodialClosure` (PR #18917) and owner ruling 2026-12-24 22:35Z
("promote the σ = -1 custodial"), production `ewLoopSign` is `-1` (`signRule_su2`). -/
theorem signRule_ew_abelian [LinearOrder K] [IsStrictOrderedRing K] :
    signRule (oneLoopB0 (0 : K) (12 * (1 / 2)) (1 / 2)) = 1 :=
  signRule_abelian _ _ (by norm_num) (by norm_num)

end FieldForm

/-! ## Section 5: the loop coupling -/

/-- **Loop-shift identity (generic commutative ring).** For
`N(κ) = T − κ·H·(1 − c·κ)`, `N(κ) − N(κ') = −H·(κ − κ')·(1 − c·(κ + κ'))`. -/
theorem loopShift_identity {R : Type*} [CommRing R] (T H c κ κ' : R) :
    (T - κ * H * (1 - c * κ)) - (T - κ' * H * (1 - c * κ')) =
      -H * (κ - κ') * (1 - c * (κ + κ')) := by
  ring

/-- **The `SU(2)_L` reading and the self-consistency are incompatible.** If the loop coupling
is a gauge coupling `α₂ > 1/30` and also satisfies `α₂·N_v = 1` with `N_v > 100`, there is a
contradiction. (`1 < 30·α₂`, i.e. `α₂ > 1/30`, and `100 < N_v` are physical inputs: `α₂ ≈ 0.0339` from `G_F` and
`m_W`; `N_v = v/m_p ≈ 262.4`.) -/
theorem su2_coupling_not_selfConsistent {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (α₂ Nv : K) (h2 : 1 < 30 * α₂) (hN : 100 < Nv)
    (hsc : α₂ * Nv = 1) : False := by
  nlinarith

/-! ## Sections 3 and 6, the `π` part

`perCarrier_em`, `perCarrier_ew` (the values `2/(3π)` and `1/π`) and the reduced
decomposition `EwVevReducedHypotheses`, which rewrites through `perCarrier_ew`, live in
`QOU.Transcendental.StandardModel.ElectroweakVevGapsReal` under the same names
(transcendental-boundary strangler, bean `qou-dk7p`). -/

end QOU.StandardModel.EwVevGaps
