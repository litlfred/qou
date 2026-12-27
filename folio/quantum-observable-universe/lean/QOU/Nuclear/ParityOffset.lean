import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Positivity

/-!
# The parity offset of the decay energy has no derivation

Bean `qou-ue9e`. The paper sets `Q = (Σ + δ_A) m_e`, where `Σ = a ^ Z * b ^ (N - 1) * (a - b)` is the
sum over channels and `δ_A` depends on the number `A` of nucleons only.

* `proton_sum`, `neutron_sum`: with the definition of the paper, `4 a = -h³` and
  `4 b = -3 h (h² + 4)`. The tritium formula in the paper uses `a = -h/2`.
* `tritium_sum`: with the right `a`, `32 Σ = 3 h⁵ (h² + 4) (h² + 6)` for tritium.
* `no_offset`: if a nucleon far away does not change the decay energy, then `(a - b)² = 0`, whatever
  the numbers `δ_A` are. So no offset can be derived that depends on `A` only.
* `no_offset_of_pos`: for `q > 1` this is a contradiction.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ParityOffset

section ChannelSums

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The regular trace of the Hecke algebra on three strands, on the words that are needed. The values
are `q ^ k + (-q⁻¹) ^ k` plus twice the trace of the two-dimensional module. -/
structure RegularTrace (h : R) (x y : A) (t : A → R) : Prop where
  linear : ∀ (r : R) (u v : A), t (r • u + v) = r * t u + t v
  sq_x : x * x = h • x + 1
  one : t 1 = 6
  first : t x = 3 * h
  second : t y = 3 * h
  pair : t (x * y) = h ^ 2
  pair' : t (y * x) = h ^ 2
  triple : t (x * y * x) = h ^ 3 + 3 * h

variable {h c : R} {x y : A} {t : A → R}

/-- **The proton**, with crossings `uu`, `ud`, `ud`: `4 a = -h³`. -/
theorem proton_sum (T : RegularTrace h x y t) (hc : 2 * c = h) :
    4 * t (x * (y - c • 1) * (x - c • 1)) = -h ^ 3 := by
  have t0 : t 0 = 0 := by simpa using T.linear (-1) 0 0
  have e : x * (y - c • 1) * (x - c • 1) =
      (1 : R) • (x * y * x) + ((-c) • (x * y) + ((c ^ 2 - c * h) • x + ((-c) • (1 : A) + 0))) := by
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, T.sq_x]
    module
  rw [e]
  simp only [T.linear, t0, T.one, T.first, T.pair, T.triple]
  subst hc
  ring

/-- **The neutron**, with crossings `ud`, `dd`, `ud`: `4 b = -3 h (h² + 4)`. -/
theorem neutron_sum (T : RegularTrace h x y t) (hc : 2 * c = h) :
    4 * t ((x - c • 1) * (y - h • 1) * (x - c • 1)) = -3 * h * (h ^ 2 + 4) := by
  have t0 : t 0 = 0 := by simpa using T.linear (-1) 0 0
  have e : (x - c • 1) * (y - h • 1) * (x - c • 1) =
      (1 : R) • (x * y * x) + ((-c) • (x * y) + ((-c) • (y * x) + ((c ^ 2) • y +
        ((2 * c * h - h ^ 2) • x + ((-h - c ^ 2 * h) • (1 : A) + 0))))) := by
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, T.sq_x]
    module
  rw [e]
  simp only [T.linear, t0, T.one, T.first, T.second, T.pair, T.pair', T.triple]
  subst hc
  ring

end ChannelSums

section Offset

variable {R : Type*} [CommRing R]

/-- The sum over channels for the decay of `N` neutrons and `Z` protons. -/
def channelSum (a b : R) (Z N : ℕ) : R := a ^ Z * b ^ (N - 1) * (a - b)

/-- **Tritium**, with the channel sums of the definition. -/
theorem tritium_sum {a b h : R} (ha : 4 * a = -h ^ 3) (hb : 4 * b = -3 * h * (h ^ 2 + 4)) :
    64 * channelSum a b 1 2 = 6 * h ^ 5 * (h ^ 2 + 4) * (h ^ 2 + 6) := by
  have e : 64 * channelSum a b 1 2 = 4 * a * (4 * b) * (4 * a - 4 * b) := by
    simp only [channelSum]; ring
  rw [e, ha, hb]
  ring

/-- **No offset can depend on `A` only.** A free neutron decays with `Z = 0`, `N = 1`. If one proton
far away, or one neutron far away, leaves the energy as it is, then `(a - b)² = 0`. -/
theorem no_offset {a b : R} (δ : ℕ → R)
    (hp : channelSum a b 1 1 + δ 2 = channelSum a b 0 1 + δ 1)
    (hn : channelSum a b 0 2 + δ 2 = channelSum a b 0 1 + δ 1) : (a - b) ^ 2 = 0 := by
  simp only [channelSum] at hp hn
  linear_combination hp - hn

/-- For `h > 0`, that is `q > 1`, the two channel sums differ, so there is no such offset. -/
theorem no_offset_of_pos [LinearOrder R] [IsStrictOrderedRing R] {a b h : R} (hh : 0 < h)
    (ha : 4 * a = -h ^ 3) (hb : 4 * b = -3 * h * (h ^ 2 + 4)) (δ : ℕ → R)
    (hp : channelSum a b 1 1 + δ 2 = channelSum a b 0 1 + δ 1) :
    channelSum a b 0 2 + δ 2 ≠ channelSum a b 0 1 + δ 1 := by
  intro hn
  have h0 := no_offset δ hp hn
  have e : 4 * (a - b) = 2 * h ^ 3 + 12 * h := by linear_combination ha - hb
  have hpos : 0 < (4 * (a - b)) ^ 2 := by rw [e]; positivity
  rw [mul_pow, h0, mul_zero] at hpos
  exact lt_irrefl _ hpos

end Offset

end QOU.Nuclear.ParityOffset
