import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.EightfoldWay.MarkovTraceKeepsBothChannels — convention D does not pick a two-strand channel

`HeckeSignChannelIsFermi` shows that Fermi exchange is the `-q⁻¹` channel of the two-strand
braiding, and leaves open which channel matter takes. This module tests whether the Markov
trace picks one.

On `H₂(q) = span{1, σ}` with `σ² = (q - q⁻¹)σ + 1`, the channel idempotents are
`p₊ = (σ + q⁻¹)/(q + q⁻¹)` (eigenvalue `q`) and `p₋ = (q - σ)/(q + q⁻¹)` (eigenvalue `-q⁻¹`).
A Markov trace with parameter `z` has `tr 1 = 1`, `tr σ = z`, so on `a + bσ` it is `a + b z`.

* `trace_sign_eq_zero_iff` — `tr_z p₋ = 0` iff `z = q`: only the augmentation trace kills the
  sign (Fermi) channel.
* `trace_sym_eq_zero_iff` — `tr_z p₊ = 0` iff `z = -q⁻¹`.
* `zD_trace_sign`, `zD_trace_sym` — at convention D, `z_D = q³/(q² + 1)`, the weights are
  `q²/(q² + 1)²` and `(q⁴ + q² + 1)/(q² + 1)²`.
* `zD_keeps_both` — for `q`, `q² + 1`, `q⁴ + q² + 1` units (in a nonzero ring), both weights are
  nonzero.

So convention D keeps both channels and does not choose between them. This is a scope-(a)
negative: it says the Markov trace at `z_D` does not supply the choice, not that no
construction does. The one trace that does kill a channel, the augmentation `z = q`, kills
the Fermi channel, which is the opposite of what matter needs.

Base ring: a generic commutative ring `K` (§7c), with `q`, `q² + 1` units (over a field:
`q ≠ 0`, `q² + 1 ≠ 0`); `x⁻¹` and `a / b` are `Ring.inverse x` and `a * Ring.inverse b`. No empirical input.
-/

namespace QOU.EightfoldWay.MarkovTraceKeepsBothChannels

universe u

variable {K : Type*} [CommRing K]

/-- Markov trace with parameter `z` on `a + b σ ∈ H₂(q)`. -/
def tr (z a b : K) : K := a + b * z

/-- `tr_z p₋`, with `p₋ = (q - σ)/(q + q⁻¹)`. -/
noncomputable def trSign (q z : K) : K :=
  tr z (q * Ring.inverse (q + Ring.inverse q)) (-1 * Ring.inverse (q + Ring.inverse q))

/-- `tr_z p₊`, with `p₊ = (σ + q⁻¹)/(q + q⁻¹)`. -/
noncomputable def trSym (q z : K) : K :=
  tr z (Ring.inverse q * Ring.inverse (q + Ring.inverse q)) (1 * Ring.inverse (q + Ring.inverse q))

/-- Convention D. -/
noncomputable def zD (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- `(q + q⁻¹)⁻¹ = q/(q² + 1)`. -/
private theorem inverse_two {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  have hm : (q + Ring.inverse q) * (q * Ring.inverse (q ^ 2 + 1)) = 1 := by
    linear_combination hA + Ring.inverse (q ^ 2 + 1) * h1
  exact Ring.inverse_unit (⟨_, _, hm, by rw [mul_comm]; exact hm⟩ : Kˣ)

theorem trace_sign_eq_zero_iff {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (z : K) :
    trSign q z = 0 ↔ z = q := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  unfold trSign tr
  rw [inverse_two hq h2]
  constructor
  · intro h
    linear_combination (-(q + Ring.inverse q)) * h + (q - z) * hA + (q - z) * Ring.inverse (q ^ 2 + 1) * h1
  · rintro rfl
    ring

theorem trace_sym_eq_zero_iff {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (z : K) :
    trSym q z = 0 ↔ z = -Ring.inverse q := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  unfold trSym tr
  rw [inverse_two hq h2]
  constructor
  · intro h
    linear_combination (q + Ring.inverse q) * h - (Ring.inverse q + z) * hA -
      (Ring.inverse q + z) * Ring.inverse (q ^ 2 + 1) * h1
  · rintro rfl
    ring

theorem zD_trace_sign {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    trSign q (zD q) = q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  unfold trSign tr zD
  rw [inverse_two hq h2, ← Ring.inverse_pow]
  linear_combination (-(Ring.inverse (q ^ 2 + 1))*q^2) * hA

theorem zD_trace_sym {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    trSym q (zD q) = (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  unfold trSym tr zD
  rw [inverse_two hq h2, ← Ring.inverse_pow]
  linear_combination ((Ring.inverse (q ^ 2 + 1))) * h1 + (-(Ring.inverse (q ^ 2 + 1))) * hA

/-- Convention D gives both two-strand channels nonzero weight. -/
theorem zD_keeps_both [Nontrivial K] {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h4 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    trSign q (zD q) ≠ 0 ∧ trSym q (zD q) ≠ 0 := by
  rw [zD_trace_sign hq h2, zD_trace_sym hq h2]
  have hi : IsUnit (Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
    rw [Ring.inverse_of_isUnit (h2.pow 2)]; exact Units.isUnit _
  exact ⟨((hq.pow 2).mul hi).ne_zero, (h4.mul hi).ne_zero⟩

/-- The two weights sum to `1` for every `z` (the trace of `p₊ + p₋ = 1`). -/
theorem trSign_add_trSym {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (z : K) :
    trSign q z + trSym q z = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  unfold trSign trSym tr
  rw [inverse_two hq h2]
  linear_combination ((Ring.inverse (q ^ 2 + 1))) * h1 + (1) * hA

section Channels

variable {A : Type*} [Ring A] [Algebra K A]

/-- `trSign q z` and `trSym q z` are the values on `p₋` and `p₊` of every linear functional `φ` with
`φ 1 = 1` and `φ σ = z`. -/
theorem trace_on_idempotents (q z : K) (σ : A) (φ : A →+ K)
    (hφ : ∀ (c : K) x, φ (c • x) = c * φ x) (h1 : φ 1 = 1) (hz : φ σ = z) :
    φ (Ring.inverse (q + Ring.inverse q) • (q • 1 - σ)) = trSign q z ∧
      φ (Ring.inverse (q + Ring.inverse q) • (σ + Ring.inverse q • 1)) = trSym q z := by
  constructor <;> simp only [hφ, map_sub, map_add, h1, hz, trSign, trSym, tr] <;>
    ring

/-- `p₋` and `p₊` are complementary orthogonal idempotents, the `-q⁻¹` and `q` channels of `σ`. -/
theorem channel_idempotents {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (σ : A)
    (hσ : σ * σ = (q - Ring.inverse q) • σ + 1) :
    let m := Ring.inverse (q + Ring.inverse q) • (q • (1 : A) - σ)
    let p := Ring.inverse (q + Ring.inverse q) • (σ + Ring.inverse q • (1 : A))
    m + p = 1 ∧ m * m = m ∧ p * p = p ∧ m * p = 0 ∧ σ * m = -Ring.inverse q • m ∧ σ * p = q • p := by
  have hi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hu : IsUnit (q + Ring.inverse q) := by
    have e : q ^ 2 + 1 = q * (q + Ring.inverse q) := by linear_combination -hi
    exact isUnit_of_mul_isUnit_right (e ▸ h2)
  have hr := Ring.mul_inverse_cancel _ hu
  set j := Ring.inverse q
  set r := Ring.inverse (q + j)
  intro m p
  have hs : m + p = 1 := by
    simp only [m, p]
    linear_combination (norm := module) hr • (1 : A)
  have hm : σ * m = -j • m := by
    simp only [m, mul_smul_comm, mul_sub, mul_one, hσ]
    linear_combination (norm := module) (r * hi) • (1 : A)
  have hp : σ * p = q • p := by
    simp only [p, mul_smul_comm, mul_add, mul_one, hσ]
    linear_combination (norm := module) (-(r * hi)) • (1 : A)
  have hpm : p * m = 0 := by
    have : p * m = r • (σ * m + j • m) := by simp only [p, smul_mul_assoc, add_mul, one_mul]
    rw [this, hm]; module
  have hmp : m * p = 0 := by
    have : m * p = r • (q • p - σ * p) := by simp only [m, smul_mul_assoc, sub_mul, one_mul]
    rw [this, hp]; module
  refine ⟨hs, ?_, ?_, hmp, hm, hp⟩
  · have := congrArg (· * m) hs; simpa [add_mul, hpm] using this
  · have := congrArg (· * p) hs; simpa [add_mul, hmp] using this

end Channels

/-- **The Markov trace keeps both channels**, every item of `prop:markov-trace-keeps-both-channels`,
over a commutative ring in which `q` and `q² + 1` are units. The first
conjunct says what `trSign q z` and `trSym q z` are: in every algebra with `σ² = (q - q⁻¹)σ + 1`, the
elements `p₋` and `p₊` are complementary orthogonal idempotents, the channels `-q⁻¹` and `q` of `σ`, and
every linear `φ` with `φ 1 = 1` and `φ σ = z` takes these values on them. -/
theorem markov_trace_keeps_both_channels {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (∀ (A : Type u) [Ring A] [Algebra K A] (σ : A), σ * σ = (q - Ring.inverse q) • σ + 1 →
      let m := Ring.inverse (q + Ring.inverse q) • (q • (1 : A) - σ)
      let p := Ring.inverse (q + Ring.inverse q) • (σ + Ring.inverse q • (1 : A))
      (m + p = 1 ∧ m * m = m ∧ p * p = p ∧ m * p = 0 ∧ σ * m = -Ring.inverse q • m ∧
        σ * p = q • p) ∧
      ∀ (φ : A →+ K) (z : K), (∀ (c : K) x, φ (c • x) = c * φ x) → φ 1 = 1 → φ σ = z →
        φ m = trSign q z ∧ φ p = trSym q z) ∧
    (∀ z, trSign q z + trSym q z = 1) ∧
    (∀ z, (trSign q z = 0 ↔ z = q) ∧ (trSym q z = 0 ↔ z = -Ring.inverse q)) ∧
    trSign q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) = q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) ∧
    trSym q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) =
      (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) ∧
    (q ^ 4 + q ^ 2 + 1 ≠ 0 → trSign q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ≠ 0 ∧
      trSym q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ≠ 0) := by
  have hs := zD_trace_sign hq h2
  have hy := zD_trace_sym hq h2
  have hi : IsUnit (Ring.inverse ((q ^ 2 + 1) ^ 2)) := (h2.pow 2).ringInverse
  refine ⟨fun A _ _ σ hσ => ⟨channel_idempotents hq h2 σ hσ, fun φ z hφ h1 hz =>
    trace_on_idempotents q z σ φ hφ h1 hz⟩, trSign_add_trSym hq h2, fun z => ⟨trace_sign_eq_zero_iff hq h2 z,
    trace_sym_eq_zero_iff hq h2 z⟩, hs, hy, fun h4 => ⟨fun h => h4 ?_, fun h => h4 ?_⟩⟩
  · have h0 : q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) = 0 := hs.symm.trans h
    have h1 : (1 : K) = 0 :=
      ((hq.pow 2).mul hi).mul_left_cancel ((mul_one _).trans (h0.trans (mul_zero _).symm))
    rw [← mul_one (q ^ 4 + q ^ 2 + 1), h1, mul_zero]
  · exact hi.mul_right_cancel ((hy.symm.trans h).trans (zero_mul _).symm)

end QOU.EightfoldWay.MarkovTraceKeepsBothChannels
