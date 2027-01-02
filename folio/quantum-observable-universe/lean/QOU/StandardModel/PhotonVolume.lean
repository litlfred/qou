import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The volume form on the space of passages

One exchange has two outcomes, `1` (nothing happens) and `σ`. The outcomes `a₀ + a₁ σ` form a free
module of rank two, with the volume form `vol a b = a₀ b₁ - a₁ b₀`. One passage of a pair is an
element of the tensor square: four weights `M i j`, where `M i j` is the weight of
`σ₀ ^ i σ₁ ^ (-j)`.

* `vol_flip`: `1 ∧ σ⁻¹ = 1 ∧ σ`. The volume form does not depend on writing the exchange as `σ`
  or as `σ⁻¹`, although the weight of `1` does.
* `disc`: the discriminant `M₀₀ M₁₁ - M₀₁ M₁₀`, the volume of the two rows of weights.
  `disc_step_add_step`: for a sum of two ordered steps it is the product of the two volumes.
  `exists_two_steps`: every passage is a sum of two steps.
* `form`: the volume form of the projective space of passages. `form_change`: every pair of
  changes of outcome with volume `1` preserves it; `form_smul_add`: divided by `disc ^ 2` it
  depends only on the point of projective space and the tangent vectors there.

-- Ref: [leitner2026] def:photon, prop:photon-volume-form
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonVolume

variable {R : Type*} [CommRing R]

/-- The volume form on the outcomes of one exchange. -/
def vol (a b : Fin 2 → R) : R := a 0 * b 1 - a 1 * b 0

/-- The coordinates of the outcome `a₀ + a₁ σ` in the basis `1, σ⁻¹`, where `σ = σ⁻¹ + h`. -/
def flip (h : R) (a : Fin 2 → R) : Fin 2 → R := ![a 0 + h * a 1, a 1]

/-- The volume form is the same in the basis `1, σ` and in the basis `1, σ⁻¹`. -/
theorem vol_flip (h : R) (a b : Fin 2 → R) : vol (flip h a) (flip h b) = vol a b := by
  simp [vol, flip]; ring

/-- `flip` is the change of basis: it names the same element of any algebra. -/
theorem flip_eval {A : Type*} [Ring A] [Algebra R A] (h : R) (s t : A) (hs : s = t + h • 1)
    (a : Fin 2 → R) :
    a 0 • (1 : A) + a 1 • s = flip h a 0 • (1 : A) + flip h a 1 • t := by
  simp [flip, hs, add_smul, smul_smul, mul_comm h (a 1)]; abel

/-- One ordered step: outcome `a` at the first exchange, then outcome `b` at the second. -/
def step (a b : Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j => a i * b j

/-- The discriminant of a passage: the volume of its two rows. The row `M i` is the outcome at the
second exchange when the first exchange gives `σ₀ ^ i`. -/
def disc (M : Fin 2 → Fin 2 → R) : R := vol (M 0) (M 1)

/-- **The discriminant of two steps is the product of their volumes.** -/
theorem disc_step_add_step (a a' b b' : Fin 2 → R) :
    disc (step a b + step a' b') = vol a a' * vol b b' := by
  simp only [disc, step, vol, Pi.add_apply]; ring

theorem disc_step (a b : Fin 2 → R) : disc (step a b) = 0 := by
  simp only [disc, step, vol]; ring

/-- Every passage is a sum of two steps. -/
theorem exists_two_steps (M : Fin 2 → Fin 2 → R) :
    ∃ a a' b b' : Fin 2 → R, M = step a b + step a' b' :=
  ⟨![1, 0], ![0, 1], M 0, M 1, by
    ext i j; fin_cases i <;> simp [step]⟩

/-- A passage of discriminant `0` with a unit weight is one step. Over a field this is every passage
of discriminant `0`. -/
theorem exists_step (M : Fin 2 → Fin 2 → R) (hM : disc M = 0) (i j : Fin 2)
    (hu : IsUnit (M i j)) : ∃ a b : Fin 2 → R, M = step a b := by
  obtain ⟨u, hu⟩ := hu
  have e : (↑u⁻¹ : R) * M i j = 1 := by rw [← hu]; exact u.inv_mul
  have hd : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 0 := hM
  refine ⟨fun k => M k j, fun l => ↑u⁻¹ * M i l, ?_⟩
  have key : ∀ k l, M k l * M i j = M k j * M i l := by
    intro k l
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp <;>
      first | ring1 | linear_combination (exp := 1) hd | linear_combination (exp := 1) -hd
  ext k l
  simp only [step]
  linear_combination (-(M k l)) * e + (↑u⁻¹ : R) * key k l

/-- A change of outcomes: `P` at the first exchange and `Q` at the second. The new weight of the
pair of outcomes `i, j` is the sum over the old pairs `k, l`. -/
def change (P Q M : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j =>
  P i 0 * (M 0 0 * Q j 0 + M 0 1 * Q j 1) + P i 1 * (M 1 0 * Q j 0 + M 1 1 * Q j 1)

/-- No change of outcomes. -/
def same : Fin 2 → Fin 2 → R := ![![1, 0], ![0, 1]]

/-- The change of outcomes that writes `σ` as `σ⁻¹ + h`. -/
def flipChange (h : R) : Fin 2 → Fin 2 → R := ![![1, h], ![0, 1]]

theorem disc_same : disc (same : Fin 2 → Fin 2 → R) = 1 := by simp [disc, vol, same]

theorem disc_flipChange (h : R) : disc (flipChange h) = 1 := by simp [disc, vol, flipChange]

theorem disc_change (P Q M : Fin 2 → Fin 2 → R) :
    disc (change P Q M) = disc P * disc Q * disc M := by
  simp only [disc, vol, change]; ring

/-- The volume of three vectors. -/
def vol₃ (x y z : Fin 3 → R) : R :=
  x 0 * (y 1 * z 2 - y 2 * z 1) - x 1 * (y 0 * z 2 - y 2 * z 0) + x 2 * (y 0 * z 1 - y 1 * z 0)

/-- The degree-four form on the space of passages: the volume of the passage `c` and three tangent
vectors, in the coordinates `1, σ₀, σ₁⁻¹, σ₀σ₁⁻¹`, expanded along `c`. -/
def form (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) : R :=
  c 0 0 * vol₃ ![t₁ 1 0, t₁ 0 1, t₁ 1 1] ![t₂ 1 0, t₂ 0 1, t₂ 1 1] ![t₃ 1 0, t₃ 0 1, t₃ 1 1]
  - c 1 0 * vol₃ ![t₁ 0 0, t₁ 0 1, t₁ 1 1] ![t₂ 0 0, t₂ 0 1, t₂ 1 1] ![t₃ 0 0, t₃ 0 1, t₃ 1 1]
  + c 0 1 * vol₃ ![t₁ 0 0, t₁ 1 0, t₁ 1 1] ![t₂ 0 0, t₂ 1 0, t₂ 1 1] ![t₃ 0 0, t₃ 1 0, t₃ 1 1]
  - c 1 1 * vol₃ ![t₁ 0 0, t₁ 1 0, t₁ 0 1] ![t₂ 0 0, t₂ 1 0, t₂ 0 1] ![t₃ 0 0, t₃ 1 0, t₃ 0 1]

theorem form_eq (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) :
    form c t₁ t₂ t₃ =
      c 0 0 * (t₁ 1 0 * (t₂ 0 1 * t₃ 1 1 - t₂ 1 1 * t₃ 0 1)
        - t₁ 0 1 * (t₂ 1 0 * t₃ 1 1 - t₂ 1 1 * t₃ 1 0)
        + t₁ 1 1 * (t₂ 1 0 * t₃ 0 1 - t₂ 0 1 * t₃ 1 0))
      - c 1 0 * (t₁ 0 0 * (t₂ 0 1 * t₃ 1 1 - t₂ 1 1 * t₃ 0 1)
        - t₁ 0 1 * (t₂ 0 0 * t₃ 1 1 - t₂ 1 1 * t₃ 0 0)
        + t₁ 1 1 * (t₂ 0 0 * t₃ 0 1 - t₂ 0 1 * t₃ 0 0))
      + c 0 1 * (t₁ 0 0 * (t₂ 1 0 * t₃ 1 1 - t₂ 1 1 * t₃ 1 0)
        - t₁ 1 0 * (t₂ 0 0 * t₃ 1 1 - t₂ 1 1 * t₃ 0 0)
        + t₁ 1 1 * (t₂ 0 0 * t₃ 1 0 - t₂ 1 0 * t₃ 0 0))
      - c 1 1 * (t₁ 0 0 * (t₂ 1 0 * t₃ 0 1 - t₂ 0 1 * t₃ 1 0)
        - t₁ 1 0 * (t₂ 0 0 * t₃ 0 1 - t₂ 0 1 * t₃ 0 0)
        + t₁ 0 1 * (t₂ 0 0 * t₃ 1 0 - t₂ 1 0 * t₃ 0 0)) := rfl

theorem change_eq (P Q M : Fin 2 → Fin 2 → R) :
    change P Q M = change P same (change same Q M) := by
  ext i j
  fin_cases j <;> simp [change, same]

theorem change_same_right (P M : Fin 2 → Fin 2 → R) (i j : Fin 2) :
    change P same M i j = P i 0 * M 0 j + P i 1 * M 1 j := by
  fin_cases j <;> simp [change, same]

theorem change_same_left_zero (Q M : Fin 2 → Fin 2 → R) (j : Fin 2) :
    change same Q M 0 j = M 0 0 * Q j 0 + M 0 1 * Q j 1 := by
  simp [change, same]

theorem change_same_left_one (Q M : Fin 2 → Fin 2 → R) (j : Fin 2) :
    change same Q M 1 j = M 1 0 * Q j 0 + M 1 1 * Q j 1 := by
  simp [change, same]

theorem form_change_first (P c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) :
    form (change P same c) (change P same t₁) (change P same t₂) (change P same t₃)
      = disc P ^ 2 * form c t₁ t₂ t₃ := by
  simp only [form_eq, disc, vol, change_same_right]
  ring

theorem form_change_second (Q c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) :
    form (change same Q c) (change same Q t₁) (change same Q t₂) (change same Q t₃)
      = disc Q ^ 2 * form c t₁ t₂ t₃ := by
  simp only [form_eq, disc, vol, change_same_left_zero, change_same_left_one]
  ring

/-- A change of outcomes `P` at the first exchange and `Q` at the second multiplies the form by
`disc P ^ 2 disc Q ^ 2`. -/
theorem form_change (P Q c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) :
    form (change P Q c) (change P Q t₁) (change P Q t₂) (change P Q t₃)
      = disc P ^ 2 * disc Q ^ 2 * form c t₁ t₂ t₃ := by
  rw [change_eq P Q c, change_eq P Q t₁, change_eq P Q t₂, change_eq P Q t₃, form_change_first,
    form_change_second, mul_assoc]

/-- The form is homogeneous of degree four, and does not see the part of a tangent vector along
`c`. With `disc (l • c) ^ 2 = l ^ 4 disc c ^ 2`, the quotient `form / disc ^ 2` is a volume form on
the projective space of passages, away from the single steps. -/
theorem form_smul_add (l m₁ m₂ m₃ : R) (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) :
    form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
      = l ^ 4 * form c t₁ t₂ t₃ := by
  simp only [form_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem disc_smul_sq (l : R) (c : Fin 2 → Fin 2 → R) :
    disc (l • c) ^ 2 = l ^ 4 * disc c ^ 2 := by
  simp only [disc, vol, Pi.smul_apply, smul_eq_mul]; ring

/-- **The quotient `form / disc ^ 2` depends only on the point of projective space.** Let `disc c`
have inverse `d` and let `l` have inverse `k`. Then `disc (l • c)` has inverse `k ^ 2 * d`, and the
quotient does not change when the four vectors are rescaled by `l` and multiples of `c` are added
to the tangent vectors. -/
theorem volume_smul_add {l k d : R} (hl : l * k = 1) (m₁ m₂ m₃ : R)
    (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R) (hd : disc c * d = 1) :
    disc (l • c) * (k ^ 2 * d) = 1 ∧
    (k ^ 2 * d) ^ 2 * form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
      = d ^ 2 * form c t₁ t₂ t₃ := by
  have e : disc (l • c) = l ^ 2 * disc c := by
    simp only [disc, vol, Pi.smul_apply, smul_eq_mul]; ring
  have p₂ : l ^ 2 * k ^ 2 = 1 := by rw [← mul_pow, hl, one_pow]
  have p₄ : l ^ 4 * k ^ 4 = 1 := by rw [← mul_pow, hl, one_pow]
  constructor
  · rw [e]; linear_combination (l ^ 2 * k ^ 2) * hd + p₂
  · rw [form_smul_add]; linear_combination (d ^ 2 * form c t₁ t₂ t₃) * p₄

/-- `flip` is the change of outcomes `flipChange`. -/
theorem flip_eq (h : R) (a : Fin 2 → R) (i : Fin 2) :
    flip h a i = flipChange h i 0 * a 0 + flipChange h i 1 * a 1 := by
  fin_cases i <;> simp [flip, flipChange]

/-- Braid conjugation identifies photons with different weights: for the half twist
`D = s₀ s₁ s₀`, conjugation exchanges `φ₀` and `φ₁` when `φ₀₁ = 0`. -/
theorem half_twist {A : Type*} [Ring A] [Algebra R A] (s₀ s₁ : A)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (φ₀ φ₁ : R) :
    (s₀ * s₁ * s₀) * (1 + φ₀ • s₀ + φ₁ • s₁) = (1 + φ₁ • s₀ + φ₀ • s₁) * (s₀ * s₁ * s₀) := by
  have e₀ : (s₀ * s₁ * s₀) * s₀ = s₁ * (s₀ * s₁ * s₀) := by
    rw [hb]; simp only [mul_assoc] at hb ⊢; rw [← hb]
  have e₁ : (s₀ * s₁ * s₀) * s₁ = s₀ * (s₀ * s₁ * s₀) := by
    simp only [mul_assoc] at hb ⊢; rw [hb]
  simp only [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, e₀, e₁]
  abel

end QOU.StandardModel.PhotonVolume
