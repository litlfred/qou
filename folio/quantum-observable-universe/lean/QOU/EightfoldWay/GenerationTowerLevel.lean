import HeckeTemperleyLieb.OcneanuTrace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# What the levels of the braid tower do to a strand

Owner question, 2026-12-24: "Are you working with all strands on the q-tower? Generations seen on
level?" The tower is `H 0 ⊆ H 1 ⊆ …`, the braid algebras on `1, 2, …` strands, with one Markov
trace on all levels at once. No measured value appears here.

* `murphy T k` is the full wrap of strand `k + 1` around all strands below it (the Jucys–Murphy
  element, the relative full twist of level `k`). `murphy T 1 = σ₀²` is the meson word.
* `tr_wrap`: for every element `x` of level `n`, wrapping one further strand multiplies the trace by
  `w = 1 + h z`, whatever `x` is and whatever `n` is.
* `tr_murphy`: so `tr (murphy T k) = w ^ k`.
* `level_ratio_constant`: neighbouring levels always stand in the same ratio, the trace of the
  meson word.
* `twist_ladder`: if instead the generation counts full twists on the *same* two strands, the traces
  obey `M (g+2) = (h² + 2) M (g+1) - M g`.
* `tangent_level_unseen`: on the other tower of the paper, where a level adds differentials, a mass
  read through the projection to the level below vanishes on everything new.

So the tower does give a strand's level an action. Reading a quark's generation as that level is
an assumption; these theorems say what it would imply.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GenerationTowerLevel

open QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The full wrap of strand `k + 1` around all strands below it. -/
def murphy (T : MarkovTrace R A) : ℕ → A
  | 0 => 1
  | k + 1 => T.g k * murphy T k * T.g k

theorem murphy_mem (T : MarkovTrace R A) (k : ℕ) : murphy T k ∈ T.H k := by
  induction k with
  | zero => exact one_mem _
  | succ k ih =>
    exact mul_mem (mul_mem (T.g_mem k) (T.H_mono (Nat.le_succ k) ih)) (T.g_mem k)

/-- **One further strand, wrapped once, multiplies the trace of all strands below by `1 + h z`.** -/
theorem tr_wrap (T : MarkovTrace R A) {h : R} (n : ℕ)
    (hquad : T.g n * T.g n = h • T.g n + 1) {x : A} (hx : x ∈ T.H n) :
    T.tr (T.g n * x * T.g n) = (1 + h * T.z) * T.tr x := by
  rw [T.tr_mul_comm, ← mul_assoc, hquad, add_mul, one_mul, smul_mul_assoc, map_add, map_smul,
    T.tr_mul_comm (T.g n) x, T.markov n x hx, smul_eq_mul]
  ring

/-- **The trace of level `k` is the `k`-th power of the trace of the meson word.** -/
theorem tr_murphy (T : MarkovTrace R A) {h : R} (hquad : ∀ n, T.g n * T.g n = h • T.g n + 1)
    (k : ℕ) : T.tr (murphy T k) = (1 + h * T.z) ^ k := by
  induction k with
  | zero => simp [murphy, T.tr_one]
  | succ k ih => rw [murphy, tr_wrap T k (hquad k) (murphy_mem T k), ih, pow_succ']

/-- The meson word is level one of the tower. -/
theorem murphy_one (T : MarkovTrace R A) : murphy T 1 = T.g 0 * T.g 0 := by
  simp [murphy]

/-- **Every step of the tower has the same ratio.** -/
theorem level_ratio_constant (T : MarkovTrace R A) {h : R}
    (hquad : ∀ n, T.g n * T.g n = h • T.g n + 1) (k : ℕ) :
    T.tr (murphy T (k + 1)) = T.tr (T.g 0 * T.g 0) * T.tr (murphy T k) := by
  rw [← murphy_one, tr_murphy T hquad, tr_murphy T hquad, tr_murphy T hquad]
  ring

/-- **The other reading of a level: `g` full twists on the same two strands.** -/
theorem twist_ladder (T : MarkovTrace R A) {h : R} {s : A} (hs : s * s = h • s + 1) (g : ℕ) :
    T.tr (s ^ (2 * (g + 2))) =
      (h ^ 2 + 2) * T.tr (s ^ (2 * (g + 1))) - T.tr (s ^ (2 * g)) := by
  have e : s ^ (2 * (g + 2)) = (h ^ 2 + 2) • s ^ (2 * (g + 1)) - s ^ (2 * g) := by
    have h3 : ∀ m : ℕ, s ^ (m + 2) = h • s ^ (m + 1) + s ^ m := fun m => by
      rw [pow_add, pow_two, hs, mul_add, mul_one, mul_smul_comm, ← pow_succ]
    have a := h3 (2 * g)
    have b := h3 (2 * g + 1)
    have c := h3 (2 * g + 2)
    rw [show 2 * (g + 2) = 2 * g + 2 + 2 by ring, show 2 * (g + 1) = 2 * g + 2 by ring, c,
      show 2 * g + 2 + 1 = 2 * g + 1 + 2 by ring, b, show 2 * g + 1 + 1 = 2 * g + 2 by ring]
    have a' : h • s ^ (2 * g + 1) = s ^ (2 * g + 2) - s ^ (2 * g) := by rw [a]; abel
    rw [smul_add, a', smul_smul]
    module
  rw [e, map_sub, map_smul, smul_eq_mul]

/-- A mass read through the projection `r` to the level below does not see what is new. -/
theorem tangent_level_unseen {B C : Type*} [Ring B] [Ring C] (r : C →+* B) (m : B → R)
    (h0 : m 0 = 0) {x : C} (hx : r x = 0) : m (r x) = 0 := by rw [hx, h0]

end QOU.EightfoldWay.GenerationTowerLevel
