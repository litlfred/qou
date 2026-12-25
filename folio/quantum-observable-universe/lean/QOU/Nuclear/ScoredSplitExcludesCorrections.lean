import QOU.Nuclear.EMInsertionNeutronMass
import QOU.Nuclear.NucleonSplitScale
import QOU.Nuclear.OneSidedVertexNormalisation
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mass-split rule leaves no room for a charge insertion or a one-sided weight on `Q_β`

Beans `qou-6g8w` (`EMInsertionAddsToQ`) and `qou-k41e` (`OneSidedVertexNormalised`). Both
conjectures relate a "total" `Q_β` to the "scored" one, and both rest on C3, whose reading R2
(`NucleonSplitScale`) says `m_n − m_p = |ε|·Λ`. With `Q_β = (m_n − m_p) − m_e` the scored value
`|ε|·Λ − m_e` is then already the total. So:

* `em_insertion_excluded`: under C3 the charge insertion cannot be added, for
  `1 < q`, `q² ≤ 2` and `m_e ≠ 0`.
* `one_sided_exponent_zero`: under C3 the one-sided weight has vertex count `k = 0`, for `1 < q`
  and `Q ≠ 0`; `two_vertex_excluded` is `k = 2`.

Without C3 nothing constrains the total, and each conjecture is independent of the scored data:
`em_insertion_undetermined`, `one_sided_undetermined` give, for the same `q`, `m_e` and scored
value, a total that satisfies the class and one that does not.

Two facts about the insertion do not use C3:

* `insertion_expectation`: the summed pair charge is a scalar on each nucleon
  (`EMInsertionNeutronMass.pairSum_proton`, `pairSum_neutron`), so its value in any homogeneous
  functional `φ` is that scalar times `φ(M)`. No braid and no power of `q` survives in the
  normalised expectation. What a derivation still needs is one coupling constant.
* `raw_shift_bar`, `raw_shift_not_bar_odd`: under `q ↦ q⁻¹` the raw insertion is multiplied by
  `q²`. It is therefore not odd, unlike the amplitude it is added to.
* `raw_shift_at_one`: at `q = 1` the raw insertion is `−m_e/8` (stated times `72`), not zero. It
  carries no coupling that could be switched off.

No measured value enters.

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.Nuclear.ScoredSplitExcludesCorrections

open QOU.Nuclear.SplitScale QOU.Nuclear.EMInsertionNeutronMass
open QOU.Nuclear.OneSidedVertexNormalisation QOU.QBeta.FlavourWeightSplit

section Split

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- Under C3 (R2) the scored value `|ε|·Λ − m_e` is the total `(m_n − m_p) − m_e`. -/
theorem total_eq_scored (Λ Δnp ε me qTotal qScored : R) [NucleonSplitScale Λ Δnp ε]
    (hT : qTotal = Δnp - me) (hS : qScored = |ε| * Λ - me) : qTotal = qScored := by
  rw [hS]; exact qbeta_eq_of_split Λ Δnp ε me qTotal hT

variable [IsStrictOrderedRing R]

/-- The flavour polynomial is negative for `1 < q`, `q² ≤ 2`:
`−P = 3x³ − (x−1)⁴(x²+x+1)` with `x = q²`. -/
theorem polyP_neg_of_sq_le_two (q : R) (hq : 1 < q) (h2 : q ^ 2 ≤ 2) : polyP q < 0 := by
  have hx1 : 1 < q ^ 2 := one_lt_pow₀ hq two_ne_zero
  have key : ∀ x : R, 1 < x → x ≤ 2 → (x - 1) ^ 4 * (x ^ 2 + x + 1) < 3 * x ^ 3 := by
    intro x h1 hx
    have h0 : 0 ≤ x - 1 := by linarith
    have hle : (x - 1) ^ 4 ≤ 1 := pow_le_one₀ h0 (by linarith)
    have hpos : 0 < x ^ 2 + x + 1 := by nlinarith
    have hxx : x < x ^ 2 := by nlinarith
    have hx3 : x ^ 2 < x ^ 3 := by nlinarith [sq_nonneg x]
    nlinarith [mul_le_mul_of_nonneg_right hle hpos.le]
  have := key (q ^ 2) hx1 h2
  have e : polyP q = (q ^ 2 - 1) ^ 4 * ((q ^ 2) ^ 2 + q ^ 2 + 1) - 3 * (q ^ 2) ^ 3 := by
    unfold polyP; ring
  rw [e]; linarith

/-- **The charge insertion contradicts C3.** If the total `Q_β` is `(m_n − m_p) − m_e`, the scored
one is `|ε|·Λ − m_e`, and C3 (R2) holds, then the raw insertion cannot be the difference of the
two. -/
theorem em_insertion_excluded (q Λ Δnp ε me qTotal qScored : R) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) (h1 : 1 < q) (h2 : q ^ 2 ≤ 2) (hme : me ≠ 0)
    [NucleonSplitScale Λ Δnp ε] (hT : qTotal = Δnp - me) (hS : qScored = |ε| * Λ - me) :
    ¬ EMInsertionAddsToQ q me qTotal qScored := by
  intro h
  have e := shift_eq q me qTotal qScored hq hq2
  rw [total_eq_scored Λ Δnp ε me qTotal qScored hT hS, sub_self, mul_zero] at e
  have hu : IsUnit (q ^ 4 * (q ^ 2 + 1) ^ 3) := (hq.pow 4).mul (hq2.pow 3)
  have hinv : Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3) ≠ 0 := by
    intro h0
    have := Ring.mul_inverse_cancel _ hu
    rw [h0, mul_zero] at this
    exact zero_ne_one this
  have hP := (polyP_neg_of_sq_le_two q h1 h2).ne
  exact mul_ne_zero hme (mul_ne_zero (mul_ne_zero three_ne_zero hP) hinv) e.symm

/-- **C3 forces the vertex count to zero.** The one-sided weight at `k` vertices is compatible
with C3 (R2) only for `k = 0`. -/
theorem one_sided_exponent_zero (k : ℕ) (q qi Λ Δnp ε me qTotal qScored : R) (h1 : 1 < q)
    (hqi : q * qi = 1) [NucleonSplitScale Λ Δnp ε] (hT : qTotal = Δnp - me)
    (hS : qScored = |ε| * Λ - me) (hne : qScored ≠ 0)
    [h : OneSidedVertexNormalised k q qi qTotal qScored] : k = 0 := by
  have e := h.scale
  rw [total_eq_scored Λ Δnp ε me qTotal qScored hT hS] at e
  have e' : (2 * q) ^ k = (q + qi) ^ k := mul_left_cancel₀ hne e
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra hc
    have := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.mp hc)
    rw [hqi] at this
    linarith
  have hlt : q + qi < 2 * q := by nlinarith
  by_contra hk
  exact (pow_lt_pow_left₀ hlt (by linarith) hk).ne' e'

/-- The two-vertex conjecture contradicts C3 (R2). -/
theorem two_vertex_excluded (q qi Λ Δnp ε me qTotal qScored : R) (h1 : 1 < q)
    (hqi : q * qi = 1) [NucleonSplitScale Λ Δnp ε] (hT : qTotal = Δnp - me)
    (hS : qScored = |ε| * Λ - me) (hne : qScored ≠ 0) :
    ¬ TwoVertexOneSided q qi qTotal qScored := by
  intro h
  haveI : OneSidedVertexNormalised 2 q qi qTotal qScored := h
  exact two_ne_zero (one_sided_exponent_zero 2 q qi Λ Δnp ε me qTotal qScored h1 hqi hT hS hne)

end Split

section Undetermined

variable {R : Type*} [CommRing R] [Nontrivial R]

/-- **Without C3 the insertion is independent of the scored data.** For the same `q`, `m_e` and
scored value there is a total for which the class holds and one for which it fails. -/
theorem em_insertion_undetermined (q me qScored : R) (h9 : IsUnit (9 : R)) :
    (∃ t, EMInsertionAddsToQ q me t qScored) ∧ ∃ t, ¬ EMInsertionAddsToQ q me t qScored := by
  obtain ⟨n, hn⟩ := isUnit_iff_exists_inv.1 h9
  obtain ⟨s, hs⟩ : ∃ s, EMInsertionAddsToQ q me s qScored :=
    ⟨n * (9 * qScored + me * _), ⟨by rw [← mul_assoc, hn, one_mul]⟩⟩
  refine ⟨⟨s, hs⟩, s + 1, fun h => h9.ne_zero ?_⟩
  linear_combination h.add - hs.add

/-- **Without C3 the one-sided weight is independent of the scored data**, at every vertex
count. -/
theorem one_sided_undetermined (k : ℕ) (q qi qScored : R) (h2q : IsUnit (2 * q)) :
    (∃ t, OneSidedVertexNormalised k q qi t qScored) ∧
      ∃ t, ¬ OneSidedVertexNormalised k q qi t qScored := by
  obtain ⟨n, hn⟩ := isUnit_iff_exists_inv.1 (h2q.pow k)
  obtain ⟨s, hs⟩ : ∃ s, OneSidedVertexNormalised k q qi s qScored :=
    ⟨qScored * (q + qi) ^ k * n, ⟨by rw [mul_assoc, mul_comm n, hn, mul_one]⟩⟩
  refine ⟨⟨s, hs⟩, s + 1, fun h => (h2q.pow k).ne_zero ?_⟩
  linear_combination h.scale - hs.scale

end Undetermined

section Insertion

variable {R : Type*} [CommRing R]

/-- **The insertion has no dependence on the braid.** The summed pair charge is the scalar `c` on
each nucleon (`pairSum_proton`: `c = 0`; `pairSum_neutron`: `c = −3`, in ninth-units). On any
algebra, a homogeneous functional `φ` reads such an insertion on `M` as `c·φ(M)`. -/
theorem insertion_expectation {A : Type*} [Ring A] [Algebra R A] (φ : A → R)
    (hφ : ∀ (r : R) (a : A), φ (r • a) = r * φ a) (c : R) (X M : A) (hX : X = c • (1 : A)) :
    φ (X * M) = c * φ M := by
  rw [hX, smul_mul_assoc, one_mul, hφ]

/-- The raw insertion in units of `m_e`, times `9`, with `w` the inverse of `q⁴(q²+1)³`
(`shift_eq`). -/
def rawShift (q w : R) : R := 3 * polyP q * w

/-- **Bar weight.** Under `q ↦ q⁻¹` the raw insertion is multiplied by `q²`. -/
theorem raw_shift_bar (q qi w wb : R) (hqi : q * qi = 1)
    (hw : q ^ 4 * (q ^ 2 + 1) ^ 3 * w = 1) (hwb : qi ^ 4 * (qi ^ 2 + 1) ^ 3 * wb = 1) :
    rawShift qi wb = q ^ 2 * rawShift q w := by
  have hu : IsUnit q := isUnit_iff_exists_inv.2 ⟨qi, hqi⟩
  have p : ∀ n : ℕ, q ^ n * qi ^ n = 1 := fun n => by rw [← mul_pow, hqi, one_pow]
  have hP : q ^ 12 * polyP qi = polyP q := by
    unfold polyP
    linear_combination p 12 - 3 * q ^ 2 * p 10 + 3 * q ^ 4 * p 8 - 5 * q ^ 6 * p 6
      + 3 * q ^ 8 * p 4 - 3 * q ^ 10 * p 2
  have hD : q ^ 10 * (qi ^ 4 * (qi ^ 2 + 1) ^ 3) = (q ^ 2 + 1) ^ 3 := by
    linear_combination p 10 + 3 * q ^ 2 * p 8 + 3 * q ^ 4 * p 6 + q ^ 6 * p 4
  have hW : wb = q ^ 14 * w := by
    have e1 : (q ^ 2 + 1) ^ 3 * wb = q ^ 10 := by
      linear_combination (-wb) * hD + q ^ 10 * hwb
    linear_combination (-wb) * hw + q ^ 4 * w * e1
  apply (hu.pow 12).mul_left_cancel
  unfold rawShift
  linear_combination 3 * wb * hP + 3 * polyP q * hW

/-- **The raw insertion is not odd under bar.** If it were, it would vanish. -/
theorem raw_shift_not_bar_odd (q qi w wb : R) (hqi : q * qi = 1)
    (hw : q ^ 4 * (q ^ 2 + 1) ^ 3 * w = 1) (hwb : qi ^ 4 * (qi ^ 2 + 1) ^ 3 * wb = 1)
    (hs : IsUnit (q ^ 2 + 1)) (hodd : rawShift qi wb = -rawShift q w) : rawShift q w = 0 := by
  apply hs.mul_left_cancel
  linear_combination hodd - raw_shift_bar q qi w wb hqi hw hwb

/-- **Classical point.** At `q = 1`, `8·(raw insertion × 9) = −9`: the insertion is `−m_e/8`. -/
theorem raw_shift_at_one (w : R) (hw : (1 : R) ^ 4 * (1 ^ 2 + 1) ^ 3 * w = 1) :
    8 * rawShift 1 w = -9 := by
  unfold rawShift polyP
  linear_combination (-9) * hw

end Insertion

end QOU.Nuclear.ScoredSplitExcludesCorrections
