import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.StandardModel.BringCurvePMNSClosure

/-!
# The charged-lepton framing in the neutrino mixing matrix is free

The mixing matrix `F10` is the charged-lepton Cayley factor `N_e(z₁₂, z₂₃)†` applied to
tribimaximal mixing. Its first step is `z₁₂ = vᵏ · a · z`, where `z` is a phase, `a` is the
unframed size `h/[2]` and `k` is the framing of the charged lepton. Its second step is real,
`z₂₃ = ε · n · c`, where `c` is the half size `h/(2[2][3])`, the multiple `n` is `1` or `2` and
`ε` is a sign. So a version is a triple `(k, n, ε)`.

* `version_is_mixing_matrix`: every version is a mixing matrix of the same shape.
* `reactor_lt_of_framing`, `reactor_lt_of_step`: the reactor angle is strictly increasing in the
  size of each step, so framing, multiple and sign are each visible in the matrix.
* `mirror_rule_iff_unframed`: the rule "a step changes sign under `q ↦ q⁻¹`" holds exactly for
  `k = 0`, whatever `n` and `ε` are.
* `mirror_rule_excludes_common_framing`: that rule cannot hold together with the framing `k = 1`
  which the quark mixing matrix `F9` uses.

No measured value occurs.
-/

namespace QOU.StandardModel.NeutrinoFramingFree

open QOU.StandardModel.ComplexSkewCayleyJarlskog QOU.StandardModel.BringCurvePMNSClosure

section Ring

variable {R : Type*} [CommRing R]

/-- First step of a version: a phase `z`, the unframed size `a`, and `k` framing factors `v`. -/
def firstStep (v a : R) (z : CkmGauss R) (k : ℕ) : CkmGauss R :=
  CkmGauss.scaleReal (v ^ k * a) z

/-- Second step of a version: real, with sign `ε` and multiple `n` of the half size `c`. -/
def secondStep (c n ε : R) : CkmGauss R := ⟨ε * n * c, 0⟩

/-- The size of the first step squared, when `z` is a phase. -/
theorem firstStep_normSq (v a : R) (z : CkmGauss R) (k : ℕ) (hz : CkmGauss.normSq z = 1) :
    CkmGauss.normSq (firstStep v a z k) = (v ^ k * a) ^ 2 := by
  simp only [firstStep, CkmGauss.normSq, CkmGauss.scaleReal] at hz ⊢
  linear_combination (v ^ k * a) ^ 2 * hz

/-- Every version is a mixing matrix: for each `(k, n, ε)` the three cleared columns have the
squared lengths `6D²`, `3D²`, `2D²` of a unitary matrix and are orthogonal. -/
theorem version_is_mixing_matrix (v a c n ε : R) (z : CkmGauss R) (k : ℕ) :
    let z12 := firstStep v a z k
    let z23 := secondStep c n ε
    (pmns3Col1 z12 z23).normSq = 6 * pmns3Den z12 z23 ^ 2 ∧
    (pmns3Col2 z12 z23).normSq = 3 * pmns3Den z12 z23 ^ 2 ∧
    (pmns3Col3 z12 z23).normSq = 2 * pmns3Den z12 z23 ^ 2 ∧
    (pmns3Col1 z12 z23).inner (pmns3Col2 z12 z23) = CkmGauss.zero ∧
    (pmns3Col1 z12 z23).inner (pmns3Col3 z12 z23) = CkmGauss.zero ∧
    (pmns3Col2 z12 z23).inner (pmns3Col3 z12 z23) = CkmGauss.zero :=
  ⟨pmns3_col1_unitarity _ _, pmns3_col2_unitarity _ _, pmns3_col3_unitarity _ _,
    (pmns3_col_orthogonality _ _).1, (pmns3_col_orthogonality _ _).2.1,
    (pmns3_col_orthogonality _ _).2.2⟩

/-- Cross-multiplied comparison of two reactor weights `|u_{e3}|² / D²` in the first step. -/
theorem reactor_cross_first (x y c : R) :
    y * (1 + x + c ^ 2) ^ 2 - x * (1 + y + c ^ 2) ^ 2
      = (y - x) * ((1 + c ^ 2) ^ 2 - x * y) := by ring

/-- Cross-multiplied comparison of `(1 + c) / D` in the second step. -/
theorem reactor_cross_second (x c d : R) :
    (1 + d) * (1 + x + c ^ 2) - (1 + c) * (1 + x + d ^ 2)
      = (d - c) * (1 + x - (c + d) - c * d) := by ring

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A larger first step gives a strictly larger reactor weight `|u_{e3}|² / D²` (stated without
division). In particular the framing is visible: it multiplies the size by `v > 1`. -/
theorem reactor_lt_of_framing (z w : CkmGauss R) (c : R)
    (hlt : CkmGauss.normSq z < CkmGauss.normSq w) (hc : 0 < 1 + c)
    (hsmall : CkmGauss.normSq z * CkmGauss.normSq w < (1 + c ^ 2) ^ 2) :
    CkmGauss.normSq (pmns3Col3 z ⟨c, 0⟩).e * pmns3Den w ⟨c, 0⟩ ^ 2 <
      CkmGauss.normSq (pmns3Col3 w ⟨c, 0⟩).e * pmns3Den z ⟨c, 0⟩ ^ 2 := by
  rw [(pmns3_reactor_transfer_exact z ⟨c, 0⟩).2, (pmns3_reactor_transfer_exact w ⟨c, 0⟩).2]
  have hn : CkmGauss.normSq (⟨c, 0⟩ : CkmGauss R) = c ^ 2 := by
    simp only [CkmGauss.normSq]; ring
  simp only [pmns3Den, hn]
  have hp : 0 < 4 * (1 + c) ^ 2 * ((CkmGauss.normSq w - CkmGauss.normSq z) *
      ((1 + c ^ 2) ^ 2 - CkmGauss.normSq z * CkmGauss.normSq w)) :=
    mul_pos (by positivity) (mul_pos (sub_pos.2 hlt) (sub_pos.2 hsmall))
  rw [← reactor_cross_first] at hp
  linarith

/-- A larger real second step gives a strictly larger reactor weight, so the multiple `n` and the
sign `ε` are visible too. -/
theorem reactor_lt_of_step (z : CkmGauss R) (c d : R) (hz : 0 < CkmGauss.normSq z)
    (hcd : c < d) (hc : 0 < 1 + c)
    (hsmall : c + d + c * d < 1 + CkmGauss.normSq z) :
    CkmGauss.normSq (pmns3Col3 z ⟨c, 0⟩).e * pmns3Den z ⟨d, 0⟩ ^ 2 <
      CkmGauss.normSq (pmns3Col3 z ⟨d, 0⟩).e * pmns3Den z ⟨c, 0⟩ ^ 2 := by
  rw [(pmns3_reactor_transfer_exact z ⟨c, 0⟩).2, (pmns3_reactor_transfer_exact z ⟨d, 0⟩).2]
  have hn (e : R) : CkmGauss.normSq (⟨e, 0⟩ : CkmGauss R) = e ^ 2 := by
    simp only [CkmGauss.normSq]; ring
  simp only [pmns3Den, hn]
  have hp : 0 < (d - c) * (1 + CkmGauss.normSq z - (c + d) - c * d) :=
    mul_pos (sub_pos.2 hcd) (by linarith)
  rw [← reactor_cross_second] at hp
  have h0 : 0 ≤ (1 + c) * (1 + CkmGauss.normSq z + d ^ 2) := by positivity
  have hsq := mul_self_lt_mul_self h0 (sub_pos.1 hp)
  have := mul_lt_mul_of_pos_left hsq (show 0 < 4 * CkmGauss.normSq z by positivity)
  linarith

/-- The mirror rule for a version: both steps change sign when `q` is replaced by `q⁻¹`, that is
when `v ↦ w = v⁻¹`, `a ↦ -a` and `c ↦ -c`. -/
def MirrorRule (v w a c n ε : R) (k : ℕ) : Prop :=
  w ^ k * -a = -(v ^ k * a) ∧ ε * n * -c = -(ε * n * c)

/-- The mirror rule holds exactly for the unframed versions, for every multiple and sign. -/
theorem mirror_rule_iff_unframed (v w a c n ε : R) (k : ℕ)
    (hv : 1 < v) (hw : v * w = 1) (ha : 0 < a) :
    MirrorRule v w a c n ε k ↔ k = 0 := by
  constructor
  · rintro ⟨h, -⟩
    by_contra hk
    have hv0 : 0 < v := zero_lt_one.trans hv
    have hw0 : 0 < w := pos_of_mul_pos_right (hw ▸ zero_lt_one) hv0.le
    have hw1 : w < 1 := by
      have := mul_lt_mul_of_pos_right hv hw0
      linarith
    have h1 : w ^ k < 1 := pow_lt_one₀ hw0.le hw1 hk
    have h2 : 1 < v ^ k := one_lt_pow₀ hv hk
    have := mul_lt_mul_of_pos_right (h1.trans h2) ha
    linarith
  · rintro rfl
    exact ⟨by ring, by ring⟩

/-- The mirror rule and the framing `k = 1` of the quark mixing matrix exclude each other, so the
two rules "steps are mirror-odd" and "leptons are framed like quarks" give different versions. -/
theorem mirror_rule_excludes_common_framing (v w a c n ε : R)
    (hv : 1 < v) (hw : v * w = 1) (ha : 0 < a) : ¬ MirrorRule v w a c n ε 1 :=
  fun h => one_ne_zero ((mirror_rule_iff_unframed v w a c n ε 1 hv hw ha).1 h)

/-- The hypotheses of the two comparisons are met by integers. -/
example :
    (CkmGauss.normSq (⟨1, 0⟩ : CkmGauss ℤ) < CkmGauss.normSq (⟨1, 1⟩ : CkmGauss ℤ) ∧
      CkmGauss.normSq (⟨1, 0⟩ : CkmGauss ℤ) * CkmGauss.normSq (⟨1, 1⟩ : CkmGauss ℤ)
        < (1 + (1 : ℤ) ^ 2) ^ 2) ∧
    (0 : ℤ) + 1 + 0 * 1 < 1 + CkmGauss.normSq (⟨1, 0⟩ : CkmGauss ℤ) := by decide

end Ordered

end QOU.StandardModel.NeutrinoFramingFree
