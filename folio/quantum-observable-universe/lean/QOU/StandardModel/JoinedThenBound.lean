import Mathlib.Order.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Group.Basic

/-!
# Joined, then bound

Companion of `docs/audits/2027-01-02-joined-then-bound.md`.

One strand `Z`: letters indexed by a linear order `ι`, split by `part : ι → P` into parts (a `V` part and
a `W` part, or more), with scale `s`. The crossing acts on the coordinates `f i j` of a vector
`Σ f i j · eᵢ ⊗ eⱼ` by

`(c f) k l = if k = l then s q f k k else s f l k + [l < k] s h κ(k, l) f k l`,

with `h = q − q⁻¹` and `κ = 1` inside a part, `κ = x` between the parts.

* `braid_joined` (`x = 1`) and `braid_bound` (`x = 0`): the braid relation holds.
* `braid_forces`: if the braid relation holds and there is a letter in each part, then
  `s³ h² x (1 − x) = 0` (the two-letter defect); with `s` a unit, `h² x (1 − x) = 0`.
* `hecke_in_part` (any `x`): inside a part the crossing obeys `c² = s h c + s²`, the Hecke rule with
  the same `q` and scale `s`; `full_turn_unlike` (`x = 0`): a `V` letter and a `W` letter turn fully by
  the number `s²`. These are the two conditions of `def:bound-to-a-line`.
-/

namespace QOU.StandardModel.JoinedThenBound

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [DecidableEq ι]
  {P : Type*} [DecidableEq P]

/-- The exchange weight: `1` inside a part, `x` between the parts. -/
def kappa (part : ι → P) (x : R) (k l : ι) : R := if part k = part l then 1 else x

/-- The crossing on coordinates. -/
def cross (part : ι → P) (s q h x : R) (f : ι → ι → R) (k l : ι) : R :=
  if k = l then s * q * f k k
  else s * f l k + if l < k then s * h * kappa part x k l * f k l else 0

/-- The crossing on the first two factors of a threefold tensor. -/
def c12 (part : ι → P) (s q h x : R) (g : ι → ι → ι → R) (a b c : ι) : R :=
  cross part s q h x (fun k l => g k l c) a b

/-- The crossing on the last two factors. -/
def c23 (part : ι → P) (s q h x : R) (g : ι → ι → ι → R) (a b c : ι) : R :=
  cross part s q h x (fun k l => g a k l) b c

/-- The braid relation. -/
def Braid (part : ι → P) (s q h x : R) : Prop :=
  ∀ g : ι → ι → ι → R, ∀ a b c,
    c12 part s q h x (c23 part s q h x (c12 part s q h x g)) a b c
      = c23 part s q h x (c12 part s q h x (c23 part s q h x g)) a b c

/-- **Joined (`x = 1`): the braid relation holds**, for every split into parts. -/
theorem braid_joined (part : ι → P) (s q h : R) (hh : q ^ 2 = q * h + 1) :
    Braid part s q h 1 := by
  intro g a b c
  simp only [c12, c23, cross, kappa, ite_self, mul_one]
  rcases lt_trichotomy a b with hab | hab | hab <;>
  rcases lt_trichotomy b c with hbc | hbc | hbc <;>
  rcases lt_trichotomy a c with hac | hac | hac <;>
  simp_all [ne_of_lt, ne_of_gt, lt_asymm] <;> grind

set_option maxHeartbeats 4000000 in
/-- **Bound (`x = 0`): the braid relation holds.** -/
theorem braid_bound (part : ι → P) (s q h : R) (hh : q ^ 2 = q * h + 1) :
    Braid part s q h 0 := by
  intro g a b c
  simp only [c12, c23, cross, kappa]
  rcases lt_trichotomy a b with hab | hab | hab <;>
  rcases lt_trichotomy b c with hbc | hbc | hbc <;>
  rcases lt_trichotomy a c with hac | hac | hac <;>
  by_cases h1 : part a = part b <;> by_cases h2 : part b = part c <;>
  by_cases h3 : part a = part c <;>
  simp_all [ne_of_lt, ne_of_gt, lt_asymm] <;> grind

/-- **No halfway.** If the braid relation holds and two letters lie in different parts, then
`s³ q h² x (x − 1) = 0`. So with `s`, `q` units, `h² x (1 − x) = 0`; over an integral domain with
`h ≠ 0` this leaves `x = 0` or `x = 1`. -/
theorem braid_forces (part : ι → P) (s q h x : R) (hh : q ^ 2 = q * h + 1)
    (hB : Braid part s q h x) (v w : ι) (hvw : part v ≠ part w) :
    s ^ 3 * q * h ^ 2 * (x * (x - 1)) = 0 := by
  have hne : v ≠ w := fun e => hvw (e ▸ rfl)
  have key : ∀ a b : ι, b < a → part a ≠ part b → s ^ 3 * q * h ^ 2 * (x * (x - 1)) = 0 := by
    intro a b hba hp
    have hab : a ≠ b := ne_of_gt hba
    have := hB (fun i j k => if i = a ∧ j = b ∧ k = b then 1 else 0) a b b
    simp [c12, c23, cross, kappa, hab, hab.symm, hba, not_lt_of_gt hba, hp] at this
    grind
  rcases lt_or_gt_of_ne hne with h1 | h1
  · exact key w v h1 (Ne.symm hvw)
  · exact key v w h1 hvw

/-- **Inside a part: the Hecke rule** `c² = s h c + s²`, with the same `q` and scale `s`, for every `x`. -/
theorem hecke_in_part (part : ι → P) (s q h x : R) (hh : q ^ 2 = q * h + 1)
    (f : ι → ι → R) (k l : ι) (hp : part k = part l) :
    cross part s q h x (cross part s q h x f) k l
      = s * h * cross part s q h x f k l + s ^ 2 * f k l := by
  rcases lt_trichotomy k l with hkl | hkl | hkl
  · simp [cross, kappa, ne_of_lt hkl, ne_of_gt hkl, hkl, not_lt_of_gt hkl, hp]; ring
  · subst hkl; simp [cross]; linear_combination (s ^ 2 * f k k) * hh
  · simp [cross, kappa, ne_of_lt hkl, ne_of_gt hkl, hkl, not_lt_of_gt hkl, hp]; ring

/-- **Between the parts at `x = 0`: a full turn is the number `s²`.** -/
theorem full_turn_unlike (part : ι → P) (s q h : R) (f : ι → ι → R) (k l : ι)
    (hp : part k ≠ part l) :
    cross part s q h 0 (cross part s q h 0 f) k l = s ^ 2 * f k l := by
  have hkl : k ≠ l := fun e => hp (e ▸ rfl)
  rcases lt_or_gt_of_ne hkl with h1 | h1
  · simp [cross, kappa, hkl, hkl.symm, h1, not_lt_of_gt h1, Ne.symm hp]; ring
  · simp [cross, kappa, hkl, hkl.symm, h1, not_lt_of_gt h1, hp]; ring

section Scales

variable {M : Type*} [CommGroup M]

/-- **One scale, one volume, and a volume for each part force `q = 1`.** If the joined strand has the
volume `s^{a+b} q = 1` and the two parts, at the same scale `s`, each have their own volume
`s^a q = 1`, `s^b q = 1`, then `q = 1`. So after the restriction the parts are bound with one scale,
but their determinants are not trivial on their own: that is where the charges come in. -/
theorem common_scale_forces (s q : M) (a b : ℕ) (hab : s ^ (a + b) * q = 1) (ha : s ^ a * q = 1)
    (hb : s ^ b * q = 1) : q = 1 := by
  have h1 : s ^ a = 1 := by
    have : s ^ (a + b) * q = s ^ a * (s ^ b * q) := by rw [pow_add, mul_assoc]
    rw [this, hb, mul_one] at hab; exact hab
  rw [h1, one_mul] at ha; exact ha

end Scales

end QOU.StandardModel.JoinedThenBound
