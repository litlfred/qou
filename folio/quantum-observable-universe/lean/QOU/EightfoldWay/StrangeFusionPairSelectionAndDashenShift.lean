/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.MesonFusionReadingNotSelected

/-!
# Strange `(3, 4)` Fusion-Pair Characterization and Cleared Dashen Electromagnetic Shift

Stage-`T2` algebraic audit and characterization of the strange-to-light meson ratio formula
(`m_K² / m_π²`, Wave-8 Target `E3`), building on `QOU.BraidsAndKnots.MesonFusionIndexSelection`
and `QOU.EightfoldWay.MesonFusionReadingNotSelected`:

1. **Balanced Chebyshev Clebsch-Gordan decompositions over `[CommRing R]`:**
   In the balanced variable $t = q + q^{-1}$ (`qn t n = [n]_q`, zero division), `[3]_q [4]_q`
   decomposes into the three even channels `[2]_q + [4]_q + [6]_q`, contrasted explicitly with
   neighboring two-row Temperley-Lieb ladder products `(2, 3)`, `(2, 6)`, and `(4, 5)`.
2. **Exact structural characterization of `(3, 4)` in the two-row fusion ladder:**
   * `(a, b) = (3, 4)` is the **unique** ordered pair $1 \le a < b$ in $\mathbb{N}^2$ whose
     $U_q(\mathfrak{sl}_2)$ Clebsch-Gordan range $[b - a + 1]_q \oplus \dots \oplus [a + b - 1]_q$
     starts at the fundamental two-dimensional strand representation (`b - a + 1 = 2`) and
     terminates at the pion six-crossing ceiling (`a + b - 1 = 6`).
   * Equivalently, `(3, 4)` matches the arithmetic half-sums $(h_\pi, h_K) = ((3+3)/2, (3+5)/2)$
     and is the **unique** half-sum level $h \ge 2$ at which the pion-anchored fusion pair
     $(3, h)$ coincides with the adjacent predecessor-ladder pair $(h - 1, h)$
     (`pion_anchored_eq_predecessor_ladder_iff`), explaining why a single $(K, \pi)$ datum
     cannot separate those two ladder extensions without an independent $h = 5$ observable.
3. **Cleared Dashen chiral electromagnetic shift decomposition and sign reversal:**
   For bare squared masses $(m_{K,0}^2, m_{\pi,0}^2)$ and electromagnetic shifts
   $(\Delta_K, \Delta_\pi)$, the cleared squared-ratio shift satisfies
   $$(m_{K,0}^2 + \Delta_K) m_{\pi,0}^2 - m_{K,0}^2 (m_{\pi,0}^2 + \Delta_\pi)
     = m_{\pi,0}^2 (\Delta_K - \Delta_\pi) - (m_{K,0}^2 - m_{\pi,0}^2) \Delta_\pi.$$
   Under Dashen's chiral-limit equality $\Delta_K = \Delta_\pi = \Delta > 0$ with
   $m_{\pi,0}^2 < m_{K,0}^2$, the net shift is **strictly negative**
   (`dashen_equal_shift_strictly_negative`). A strictly positive shift on $m_K^2 / m_\pi^2$
   requires $m_{K,0}^2 \Delta_\pi < m_{\pi,0}^2 \Delta_K$ (e.g. an unsubtracted short-distance
   strange-sector radiative counterterm), and cleared order-2 jet comparison
   (`cleared_order2_em_resummation_jets`) proves division-freely that $1 + \ln(1 + h)$,
   $\sqrt{1 + 2h}$, and the $[1/1]$ Padé $1 + h/(1 + h/2)$ share the same $\mathcal{O}(h^2)$ jet.

All statements hold over `[CommRing R]` or `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`AGENTS.md` §7c) with zero `sorry`, zero custom axioms, and zero division `/`.

-- Ref: [dashen1969] https://doi.org/10.1103/PhysRev.183.1245
-- Ref: [leitner2026] docs/audits/2026-11-20-mk-mpi-derivation-status.md
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift

open QOU.EightfoldWay.MesonFusionReadingNotSelected

section BalancedClebschGordan

variable {R : Type*} [CommRing R]

/-- Balanced Chebyshev $q$-Clebsch-Gordan decomposition for `(3, 4)`:
$[3]_q [4]_q = [2]_q + [4]_q + [6]_q$ over any `[CommRing R]`. -/
theorem qn_three_mul_four (t : R) :
    qn t 3 * qn t 4 = qn t 2 + qn t 4 + qn t 6 := by
  simp only [qn]
  ring

/-- Balanced Chebyshev decomposition for the lower adjacent pair `(2, 3)`:
$[2]_q [3]_q = [2]_q + [4]_q$. -/
theorem qn_two_mul_three (t : R) :
    qn t 2 * qn t 3 = qn t 2 + qn t 4 := by
  simp only [qn]
  ring

/-- Balanced Chebyshev decomposition for the look-elsewhere runner-up `(2, 6)`:
$[2]_q [6]_q = [5]_q + [7]_q$ (lowest channel $[5]_q \ne [2]_q$, top channel $[7]_q \ne [6]_q$). -/
theorem qn_two_mul_six (t : R) :
    qn t 2 * qn t 6 = qn t 5 + qn t 7 := by
  simp only [qn]
  ring

/-- Balanced Chebyshev decomposition for the upper adjacent pair `(4, 5)`:
$[4]_q [5]_q = [2]_q + [4]_q + [6]_q + [8]_q$. -/
theorem qn_four_mul_five (t : R) :
    qn t 4 * qn t 5 = qn t 2 + qn t 4 + qn t 6 + qn t 8 := by
  simp only [qn]
  ring

/-- Stepping up from `(2, 3)` to `(3, 4)` adds precisely the pion six-crossing channel `[6]_q`. -/
theorem qn_three_four_minus_two_three (t : R) :
    qn t 3 * qn t 4 - qn t 2 * qn t 3 = qn t 6 := by
  rw [qn_three_mul_four, qn_two_mul_three]
  ring

end BalancedClebschGordan

section TwoRowFusionCharacterization

/-- Candidate ordered pair $1 \le a < b \le 6$ in the six-strand two-row Temperley-Lieb ladder. -/
def ValidTwoRowPair (p : ℕ × ℕ) : Prop :=
  1 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 6

/-- **Axiom S1 (fundamental bottom channel).** The lowest Clebsch-Gordan summand
$[b - a + 1]_q$ of $[a]_q [b]_q$ ($a < b$) is the fundamental doublet $[2]_q$. -/
def FundamentalBottomChannel (p : ℕ × ℕ) : Prop :=
  p.2 - p.1 + 1 = 2

/-- **Axiom S2 (pion six-crossing ceiling).** The highest Clebsch-Gordan summand
$[a + b - 1]_q$ of $[a]_q [b]_q$ equals the pion total crossing index $C_\pi = 3 + 3 = 6$. -/
def PionSixCrossingTopChannel (p : ℕ × ℕ) : Prop :=
  p.1 + p.2 - 1 = 6

/-- **Axiom S3 (generation half-sum pair).** Cleared arithmetic mean of the $(3, 3)$ pion and
$(3, 5)$ strange kaon generation pairs: $2a = 3 + 3$ and $2b = 3 + 5$. -/
def PionKaonHalfSumPair (p : ℕ × ℕ) : Prop :=
  2 * p.1 = 3 + 3 ∧ 2 * p.2 = 3 + 5

/-- **Unique algebraic characterization of `(3, 4)` over all ordered pairs $1 \le a < b$.**
Among all pairs $1 \le a < b$ in $\mathbb{N}^2$, `(3, 4)` is the unique pair whose Clebsch-Gordan
spectrum starts at the fundamental doublet `[2]_q` and closes at the pion six-crossing channel `[6]_q`. -/
theorem strange_kaon_pair_unique_characterization (a b : ℕ) :
    (1 ≤ a ∧ a < b ∧ FundamentalBottomChannel (a, b) ∧ PionSixCrossingTopChannel (a, b)) ↔
      (a, b) = (3, 4) := by
  unfold FundamentalBottomChannel PionSixCrossingTopChannel
  simp only [Prod.mk.injEq]
  omega

/-- Equivalent characterization inside the 15-pair two-row ladder $1 \le a < b \le 6$ by
fundamental bottom channel (`S1`) and three-channel multiplicity (`a = 3`). -/
theorem strange_kaon_pair_unique_in_ladder_six (a b : ℕ) :
    (ValidTwoRowPair (a, b) ∧ FundamentalBottomChannel (a, b) ∧ a = 3) ↔
      (a, b) = (3, 4) := by
  unfold ValidTwoRowPair FundamentalBottomChannel
  simp only [Prod.mk.injEq]
  omega

/-- Equivalence of the generation half-sum condition `PionKaonHalfSumPair` with `(3, 4)`. -/
theorem pionKaonHalfSumPair_iff (a b : ℕ) :
    PionKaonHalfSumPair (a, b) ↔ (a, b) = (3, 4) := by
  unfold PionKaonHalfSumPair
  simp only [Prod.mk.injEq]
  omega

/-- **Coincidence locus of the two `sl₂` fusion rules.**
For $h \ge 2$, the pion-anchored pair $(3, h)$ coincides with the adjacent predecessor pair
$(h - 1, h)$ if and only if $h = 4$ (the strange kaon half-sum). -/
theorem pion_anchored_eq_predecessor_ladder_iff (h : ℕ) (hh : 2 ≤ h) :
    (3, h) = (h - 1, h) ↔ h = 4 := by
  simp only [Prod.mk.injEq, and_true]
  omega

end TwoRowFusionCharacterization

section ClearedDashenShift

/-- Cleared electromagnetic shift of the squared kaon-to-pion mass ratio:
$(m_{K,0}^2 + \Delta_K) m_{\pi,0}^2 - m_{K,0}^2 (m_{\pi,0}^2 + \Delta_\pi)$, obtained by clearing
$m_{\pi,0}^2 (m_{\pi,0}^2 + \Delta_\pi)$ from
$\frac{m_{K,0}^2 + \Delta_K}{m_{\pi,0}^2 + \Delta_\pi} - \frac{m_{K,0}^2}{m_{\pi,0}^2}$. -/
def clearedSquaredRatioShift {R : Type*} [CommRing R] (mK0Sq mPi0Sq dK dPi : R) : R :=
  (mK0Sq + dK) * mPi0Sq - mK0Sq * (mPi0Sq + dPi)

/-- **Exact Dashen decomposition over `[CommRing R]`.**
Separates the cleared ratio shift into the Dashen-breaking difference
$m_{\pi,0}^2 (\Delta_K - \Delta_\pi)$ minus the recoil dilution $(m_{K,0}^2 - m_{\pi,0}^2)\Delta_\pi$. -/
theorem clearedSquaredRatioShift_dashen_decomposition {R : Type*} [CommRing R]
    (mK0Sq mPi0Sq dK dPi : R) :
    clearedSquaredRatioShift mK0Sq mPi0Sq dK dPi =
      mPi0Sq * (dK - dPi) - (mK0Sq - mPi0Sq) * dPi := by
  unfold clearedSquaredRatioShift
  ring

/-- In Dashen's chiral $SU(3)_L \times SU(3)_R$ limit ($\Delta_K = \Delta_\pi = \Delta$),
the cleared shift simplifies identically to $-(m_{K,0}^2 - m_{\pi,0}^2) \Delta$. -/
theorem clearedSquaredRatioShift_dashen_limit {R : Type*} [CommRing R] (mK0Sq mPi0Sq d : R) :
    clearedSquaredRatioShift mK0Sq mPi0Sq d d = -(mK0Sq - mPi0Sq) * d := by
  unfold clearedSquaredRatioShift
  ring

/-- **Dashen sign-reversal theorem.**
Whenever $m_{\pi,0}^2 < m_{K,0}^2$ and the chiral-limit charged self-energy satisfies $\Delta > 0$,
an equal Dashen shift $\Delta_K = \Delta_\pi = \Delta$ lowers $m_K^2 / m_\pi^2$ strictly. -/
theorem dashen_equal_shift_strictly_negative {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {mK0Sq mPi0Sq d : R} (hm : mPi0Sq < mK0Sq) (hd : 0 < d) :
    clearedSquaredRatioShift mK0Sq mPi0Sq d d < 0 := by
  rw [clearedSquaredRatioShift_dashen_limit]
  have hdiff : 0 < mK0Sq - mPi0Sq := sub_pos.mpr hm
  have hprod : 0 < (mK0Sq - mPi0Sq) * d := mul_pos hdiff hd
  linarith

/-- Criterion for a strictly positive electromagnetic shift on $m_K^2 / m_\pi^2$:
the cleared shift is positive if and only if $m_{K,0}^2 \Delta_\pi < m_{\pi,0}^2 \Delta_K$. -/
theorem clearedSquaredRatioShift_pos_iff {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (mK0Sq mPi0Sq dK dPi : R) :
    0 < clearedSquaredRatioShift mK0Sq mPi0Sq dK dPi ↔ mK0Sq * dPi < mPi0Sq * dK := by
  unfold clearedSquaredRatioShift
  constructor <;> intro h <;> linarith

/-- An unsubtracted kaon-sector short-distance radiative counterterm ($\Delta_\pi = 0, \Delta_K > 0$,
$m_{\pi,0}^2 > 0$) produces a strictly positive shift on $m_K^2 / m_\pi^2$. -/
theorem unsubtracted_kaon_radiative_shift_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {mK0Sq mPi0Sq dK : R} (hpi : 0 < mPi0Sq) (hdK : 0 < dK) :
    0 < clearedSquaredRatioShift mK0Sq mPi0Sq dK 0 := by
  rw [clearedSquaredRatioShift_pos_iff, mul_zero]
  exact mul_pos hpi hdK

/-- **Division-free order-2 substrate jet equivalence over arbitrary `[CommRing R]`.**
Cleared comparison of the order-2 logarithmic jet $1 + h - h^2/2$ against $\sqrt{1 + 2h}$
(scaled by $2$, squared by $4$) and against the $[1/1]$ Padé $1 + h/(1 + h/2)$ (scaled by $4(2+h)$):
all three agree identically through $\mathcal{O}(h^2)$ and separate only at $\mathcal{O}(h^3)$
(yielding $\mathcal{O}(h^4)$ cleared residuals once the matching $\mathcal{O}(h^3)$ term is retained). -/
theorem cleared_order2_em_resummation_jets {R : Type*} [CommRing R] (h : R) :
    4 * (2 + 2 * h - h ^ 2 + h ^ 3) ^ 2 - 16 * (1 + 2 * h) =
        h ^ 4 * (20 - 8 * h + 4 * h ^ 2) ∧
      (2 + h) * (4 + 4 * h - 2 * h ^ 2 + h ^ 3) - 4 * (2 + 3 * h) = h ^ 4 := by
  constructor <;> ring

end ClearedDashenShift

/-- **Bundled Stage-`T2` strange `(3, 4)` fusion characterization and cleared Dashen shift theorem.** -/
theorem strange_fusion_pair_selection_and_dashen_shift_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t mK0Sq mPi0Sq dK dPi d h_sub : R) (hm : mPi0Sq < mK0Sq) (hd : 0 < d) :
    (qn t 3 * qn t 4 = qn t 2 + qn t 4 + qn t 6 ∧
      qn t 3 * qn t 4 - qn t 2 * qn t 3 = qn t 6) ∧
    (∀ a b : ℕ,
      ((1 ≤ a ∧ a < b ∧ FundamentalBottomChannel (a, b) ∧ PionSixCrossingTopChannel (a, b)) ↔
        (a, b) = (3, 4)) ∧
      (PionKaonHalfSumPair (a, b) ↔ (a, b) = (3, 4))) ∧
    (∀ h : ℕ, 2 ≤ h → ((3, h) = (h - 1, h) ↔ h = 4)) ∧
    (clearedSquaredRatioShift mK0Sq mPi0Sq dK dPi =
        mPi0Sq * (dK - dPi) - (mK0Sq - mPi0Sq) * dPi ∧
      clearedSquaredRatioShift mK0Sq mPi0Sq d d < 0 ∧
      (0 < clearedSquaredRatioShift mK0Sq mPi0Sq dK dPi ↔ mK0Sq * dPi < mPi0Sq * dK)) ∧
    (4 * (2 + 2 * h_sub - h_sub ^ 2 + h_sub ^ 3) ^ 2 - 16 * (1 + 2 * h_sub) =
        h_sub ^ 4 * (20 - 8 * h_sub + 4 * h_sub ^ 2) ∧
      (2 + h_sub) * (4 + 4 * h_sub - 2 * h_sub ^ 2 + h_sub ^ 3) - 4 * (2 + 3 * h_sub) =
        h_sub ^ 4) := by
  refine ⟨⟨qn_three_mul_four t, qn_three_four_minus_two_three t⟩,
    fun a b => ⟨strange_kaon_pair_unique_characterization a b, pionKaonHalfSumPair_iff a b⟩,
    fun h hh => pion_anchored_eq_predecessor_ladder_iff h hh,
    ⟨clearedSquaredRatioShift_dashen_decomposition mK0Sq mPi0Sq dK dPi,
      dashen_equal_shift_strictly_negative hm hd,
      clearedSquaredRatioShift_pos_iff mK0Sq mPi0Sq dK dPi⟩,
    cleared_order2_em_resummation_jets h_sub⟩

end QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift
