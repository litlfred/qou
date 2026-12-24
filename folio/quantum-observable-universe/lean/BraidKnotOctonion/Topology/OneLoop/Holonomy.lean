import MathlibExt.OneLoopTorsion.Adjoint
import QOU.Core.TwoBridgeLevels

/-!
# A representation of the 2-bridge knot group from the segment variables

Over any commutative ring `S`. Let the segment variables `x 1, …, x p` satisfy the recursion that the
critical point equations of the Yokota potential give (`Word.IsRec`; `Word.isRec_of_crit` in
`OneLoop.Recursion`). Label one outer region by `1`, the other one by `B = [[1, 1], [0, 1]]`, the region
below the crossing `0` by `T = [[1, 0], [z, 1]]` with `z = ± (x 1 - 1)`, and all other regions by
Dehn's relations (`Word.openLabels`).

* `Word.exists_state`: below the crossing `i`, the meridians of the two outer strands are
  parabolic, with the lower left entries `A`, `-D` and fixed points at the distance `(x i - 1)⁻¹`,
  and `A D x + (A + D) (x - 1)² = 0`.
* `Word.dehn_holonomy`: if `x p = 0`, the last equation, then all of Dehn's relations hold.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion

namespace Word

variable {n : ℕ} {S : Type*} [CommRing S]

/-- The parabolic matrix with the lower left entry `t` and the fixed point `f`. -/
def para (t f : S) : SL2 S := ⟨1 + t * f, -(t * f ^ 2), t, 1 - t * f, by
  ring⟩

/-- The meridian at the outer region. -/
def merB : SL2 S := ⟨1, 1, 0, 1, by ring⟩

section entries

variable (t f : S)

theorem para_a : (para t f).a = 1 + t * f := rfl
theorem para_b : (para t f).b = -(t * f ^ 2) := rfl
theorem para_c : (para t f).c = t := rfl
theorem para_d : (para t f).d = 1 - t * f := rfl
theorem merB_a : (merB : SL2 S).a = 1 := rfl
theorem merB_b : (merB : SL2 S).b = 1 := rfl
theorem merB_c : (merB : SL2 S).c = 0 := rfl
theorem merB_d : (merB : SL2 S).d = 1 := rfl

end entries

/-- The entries of `(para D g)⁻¹ B (para A f)⁻¹`. -/
theorem middle_entries (A D g f : S) :
    let M := (para D g)⁻¹ * merB * (para A f)⁻¹
    M.a = (1 - D * g) * (1 - A * f) - (1 - D * g + D * g ^ 2) * A ∧
      M.b = (1 - D * g) * (A * f ^ 2) + (1 - D * g + D * g ^ 2) * (1 + A * f) ∧
      M.c = -D * (1 - A * f) - (1 + D * g - D) * A ∧
      M.d = -D * (A * f ^ 2) + (1 + D * g - D) * (1 + A * f) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d, para_a, para_b,
      para_c, para_d, merB_a, merB_b, merB_c, merB_d] <;> ring

/-- **The middle strand** is parabolic as well. -/
theorem middle_eq {A D g k x j : S} (hk : k * (x - 1) = 1) (hc : A * D * x * k ^ 2 + A + D = 0)
    (hj : D * x * k * j = -1) :
    (para D g)⁻¹ * merB * (para A (g + k))⁻¹ = para (A * D * x ^ 2 * k ^ 2) (g + j) := by
  obtain ⟨h1, h2, h3, h4⟩ := middle_entries A D g (g + k)
  apply SL2.ext
  · rw [h1, para_a]
    linear_combination (-A*D*g*k*x - A*D*g - A*D*j*k*x) * hk +
      (-g) * hc +
      (-A*k - A) * hj
  · rw [h2, para_b]
    linear_combination (A*D*g^2*k*x + A*D*g^2 + 2*A*D*g*j*k*x + A*D*g*k + A*D*j^2*k*x - D*j) * hk +
      (g^2 - g - j*k - j) * hc +
      (2*A*g*k + 2*A*g + A*j*k + A*j + A*k^2 + A*k + 1) * hj
  · rw [h3, para_c]
    linear_combination (-A*D*k*x - A*D) * hk +
      (-1) * hc
  · rw [h4, para_d]
    linear_combination (A*D*g*k*x + A*D*g + A*D*j*k*x + A*D*k) * hk +
      (g - 1) * hc +
      (A*k + A) * hj

/-- **The state of a level**, with the regions `a`, `b` in the inner columns: `x` is the segment
variable. -/
structure State (x : S) (s : SL2 S × SL2 S) (A D g k : S) : Prop where
  left : s.1 = para A (g + k)
  right : s.2 = (para D g)⁻¹ * merB
  hk : k * (x - 1) = 1
  rel : A * D * x * k ^ 2 + A + D = 0
  unitA : IsUnit A
  unitD : IsUnit D

/-- The strand that a crossing with the letter `b` keeps. -/
def keep (b : Bool) (A D : S) : S := if b then A else D

/-- **One crossing.** -/
theorem State.step {x : S} {s : SL2 S × SL2 S} {A D g k : S} (h : State x s A D g k)
    (hx : IsUnit x) (b : Bool) {x' : S} (hx' : x' - 1 = -(keep b A D * x * k)) :
    ∃ A' D' g' k', State x' (setSide b s (below' merB b s)) A' D' g' k' ∧
      keep b A' D' = keep b A D ∧ keep (!b) A' D' = A * D * x ^ 2 * k ^ 2 := by
  have hku : IsUnit k := isUnit_iff_exists_inv.2 ⟨_, h.hk⟩
  obtain ⟨u, hu⟩ := (h.unitD.mul hx).mul hku
  have hj : D * x * k * -↑u⁻¹ = -1 := by rw [← hu]; simp
  have hM := middle_eq (g := g) h.hk h.rel hj
  have hC : IsUnit (A * D * x ^ 2 * k ^ 2) :=
    ((h.unitA.mul h.unitD).mul (hx.pow 2)).mul (hku.pow 2)
  have hmid : s.2 * s.1⁻¹ = para (A * D * x ^ 2 * k ^ 2) (g + -↑u⁻¹) := by
    rw [h.left, h.right, hM]
  cases b
  · refine ⟨A * D * x ^ 2 * k ^ 2, D, g, -↑u⁻¹, ⟨?_, h.right, ?_, ?_, hC, h.unitD⟩, rfl, rfl⟩
    · change s.2 * s.1⁻¹ * 1 = _
      rw [mul_one, hmid]
    · rw [hx']; change -↑u⁻¹ * -(D * x * k) = 1
      linear_combination -hj
    · rw [show x' = 1 - D * x * k by
        have h' : x' - 1 = -(D * x * k) := hx'
        linear_combination h']
      linear_combination (A*D*(-↑u⁻¹)^2*x - A*D*(-↑u⁻¹)*k*x + A*D*(-↑u⁻¹)*x + D^2*(-↑u⁻¹)^2*x +
        D^2*(-↑u⁻¹)*x) * h.hk +
      (-D^2*(-↑u⁻¹)^2*k*x^2 + D*(-↑u⁻¹)^2*x + (-↑u⁻¹)*x - (-↑u⁻¹) + x) * h.rel +
      (A*D*(-↑u⁻¹)*x - A*(-↑u⁻¹)*x + A*(-↑u⁻¹) - A*x + D^2*(-↑u⁻¹)*x - D*(-↑u⁻¹)*x + D*(-↑u⁻¹) -
        D*x + D) * hj
  · refine ⟨A, A * D * x ^ 2 * k ^ 2, g + -↑u⁻¹, k + ↑u⁻¹, ⟨?_, ?_, ?_, ?_, h.unitA, hC⟩, rfl, rfl⟩
    · change s.1 = _
      rw [h.left]; congr 1; ring
    · change s.1 * s.2⁻¹ * merB = _
      rw [← hmid]; group
    · rw [hx']; change _ * -(A * x * k) = 1
      linear_combination (A*(-↑u⁻¹) - A*k + D*(-↑u⁻¹)) * h.hk +
      ((-↑u⁻¹)*k + (-↑u⁻¹)) * h.rel +
      (-A*k^2 - A*k - 1) * hj
    · rw [show x' = 1 - A * x * k by
        have h' : x' - 1 = -(A * x * k) := hx'
        linear_combination h']
      linear_combination (A^3*(-↑u⁻¹)^2*x + A^3*(-↑u⁻¹)^2 - 2*A^3*(-↑u⁻¹)*k*x - 2*A^3*(-↑u⁻¹)*k -
        A^3*(-↑u⁻¹) + A^3*k^2*x + A^3*k^2 + A^3*k + A^2*D*(-↑u⁻¹)^2*k*x + A^2*D*(-↑u⁻¹)^2*x +
        A^2*D*(-↑u⁻¹)^2 - 2*A^2*D*(-↑u⁻¹)*k^2*x - 2*A^2*D*(-↑u⁻¹)*k*x - A^2*D*(-↑u⁻¹)*k -
        A^2*D*(-↑u⁻¹) + A^2*D*k^3*x + A^2*D*k^2*x - A*D*(-↑u⁻¹) + A*D*k*x + A*D*k + A*D) * h.hk +
      (-A^2*(-↑u⁻¹)^2*k*x^2 + A^2*(-↑u⁻¹)^2*k + A^2*(-↑u⁻¹)^2*x + A^2*(-↑u⁻¹)^2 +
        2*A^2*(-↑u⁻¹)*k^2*x^2 - A^2*(-↑u⁻¹)*k^2 - 2*A^2*(-↑u⁻¹)*k - A^2*(-↑u⁻¹) - A^2*k^3*x^2 -
        A*(-↑u⁻¹)*k - A*(-↑u⁻¹) + A*k^2 + 2*A*k + A) * h.rel +
      (-A^3*(-↑u⁻¹)*k^2 - A^3*(-↑u⁻¹)*k*x - A^3*(-↑u⁻¹)*k + A^3*k^3 + 2*A^3*k^2 + A^3*k +
        A^2*(-↑u⁻¹)*k + A^2*(-↑u⁻¹) - A^2*k^2 - 2*A^2*k - A^2 + A) * hj

/-! ## The recursion of the segment variables -/

/-- **The recursion** that the critical point equations of the potential give for the segment variables, one step
for each crossing. The equation at the step to `p` says that `x p`, which is no variable of the potential,
is given by the same formula; the last critical point equation is `x p = 0`. -/
structure IsRec (l : ℕ → Bool) (p : ℕ) (x : ℕ → S) : Prop where
  unit_one : IsUnit (x 1 - 1)
  unit : ∀ i, 1 ≤ i → i < p → IsUnit (x i)
  one_same : 1 < p → l 2 = l 1 → x 2 = x 1 + 1
  one_ne : 1 < p → l 2 ≠ l 1 → x 2 = x 1 + (x 1 - 1) ^ 2
  same : ∀ i, 1 ≤ i → i + 1 < p → l (i + 2) = l (i + 1) →
    (x (i + 2) - x (i + 1) - 1) * x i = -x (i + 1)
  ne : ∀ i, 1 ≤ i → i + 1 < p → l (i + 2) ≠ l (i + 1) →
    (x (i + 2) - x (i + 1)) * (x i - x (i + 1)) = x i * (x (i + 1) - 1) ^ 2

/-- The entries `A`, `D` of a level in the segment variables: `K` belongs to the strand that the crossing
has kept, `C` to the other one. -/
def LevelEq (x : ℕ → S) (K C : S) : ℕ → Prop
  | 0 => False
  | 1 => K = -(x 1 - 1) ∧ C = -(x 1 - 1) ^ 2
  | i + 2 => K * x (i + 1) = -((x (i + 2) - 1) * (x (i + 1) - 1)) ∧
      C * (x (i + 2) - x (i + 1)) = (x (i + 2) - 1) ^ 2 * (x (i + 1) - 1) ∧ IsUnit (x (i + 1) - 1)

theorem keep_cases {b c : Bool} (A D : S) :
    (c = b ∧ keep c A D = keep b A D) ∨ (c ≠ b ∧ keep c A D = keep (!b) A D) := by
  cases b <;> cases c <;> simp

/-- The next segment variable, from the entries. -/
theorem IsRec.next {l : ℕ → Bool} {p : ℕ} {x : ℕ → S} (h : IsRec l p x) {i : ℕ} (hi : i + 1 < p)
    {s : SL2 S × SL2 S} {A D g k : S} (hs : State (x (i + 1)) s A D g k)
    (he : LevelEq x (keep (l (i + 1)) A D) (keep (!l (i + 1)) A D) (i + 1)) :
    x (i + 2) - 1 = -(keep (l (i + 2)) A D * x (i + 1) * k) := by
  have hk := hs.hk
  have hC : IsUnit (keep (!l (i + 1)) A D) := by
    cases l (i + 1)
    · exact hs.unitA
    · exact hs.unitD
  rcases keep_cases (b := l (i + 1)) (c := l (i + 2)) A D with ⟨hl, hK⟩ | ⟨hl, hK⟩ <;>
    rw [hK]
  · cases i with
    | zero => rw [he.1, h.one_same hi hl]; linear_combination (-x 1) * hk
    | succ i =>
      refine (h.unit (i + 1) (by omega) (by omega)).mul_right_cancel ?_
      linear_combination h.same (i + 1) (by omega) hi hl + (x (i + 2) * k) * he.1 -
        (x (i + 2) * (x (i + 1) - 1)) * hk
  · cases i with
    | zero => rw [he.2, h.one_ne hi hl]; linear_combination (-x 1 * (x 1 - 1)) * hk
    | succ i =>
      have hu : IsUnit (x (i + 2) - x (i + 1)) := by
        have h1 : IsUnit (x (i + 2) - 1) := isUnit_iff_exists_inv'.2 ⟨_, hk⟩
        have h2 := he.2.1 ▸ (h1.pow 2).mul he.2.2
        exact isUnit_of_mul_isUnit_right h2
      refine hu.mul_right_cancel ?_
      linear_combination (-1 : S) * h.ne (i + 1) (by omega) hi hl + (x (i + 2) * k) * he.2.1 +
        (x (i + 2) * (x (i + 2) - 1) * (x (i + 1) - 1)) * hk

/-- The corner entry of the matrix `T`. -/
def startZ (l : ℕ → Bool) (x : ℕ → S) : S := if l 1 then 1 - x 1 else x 1 - 1

/-- **All levels** are given by the segment variables. -/
theorem exists_state (w : Word n) {p : ℕ} {x : ℕ → S} (h : IsRec w.lt p x) (i : ℕ)
    (hi : i + 1 ≤ p) : ∃ A D g k,
      State (x (i + 1)) (w.lev merB (para (startZ w.lt x) 0) (i + 1)) A D g k ∧
        LevelEq x (keep (w.lt (i + 1)) A D) (keep (!w.lt (i + 1)) A D) (i + 1) := by
  induction i with
  | zero =>
    obtain ⟨u, hu⟩ := h.unit_one
    have hk : (↑u⁻¹ : S) * (x 1 - 1) = 1 := by rw [← hu]; simp
    have h2 := (h.unit_one.pow 2).neg
    have h1 := h.unit_one.neg
    cases hl : w.lt 1
    · have hz : startZ w.lt x = x 1 - 1 := by rw [startZ, hl]; rfl
      refine ⟨-(x 1 - 1) ^ 2, -(x 1 - 1), 0, ↑u⁻¹, ⟨?_, ?_, hk, ?_, h2, h1⟩, rfl, rfl⟩
      · rw [lev, hl, hz]
        change para (x 1 - 1) 0 * merB * (para (x 1 - 1) 0)⁻¹ * 1 = _
        rw [mul_one]
        apply SL2.ext <;> simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c,
          SL2.inv_d, para_a, para_b, para_c, para_d, merB_a, merB_b, merB_c, merB_d]
        · linear_combination (x 1 - 1) * hk
        · linear_combination (-((x 1 - 1) * ↑u⁻¹ + 1)) * hk
        · ring
        · linear_combination (-(x 1 - 1)) * hk
      · rw [lev, hl, hz]
        change para (x 1 - 1) 0 * merB = _
        apply SL2.ext <;> simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c,
          SL2.inv_d, para_a, para_b, para_c, para_d, merB_a, merB_b, merB_c, merB_d] <;> ring
      · linear_combination ((x 1 - 1) * x 1 * ((x 1 - 1) * ↑u⁻¹ + 1)) * hk
    · have hz : startZ w.lt x = 1 - x 1 := by rw [startZ, hl]; rfl
      refine ⟨-(x 1 - 1), -(x 1 - 1) ^ 2, -↑u⁻¹, ↑u⁻¹, ⟨?_, ?_, hk, ?_, h1, h2⟩, rfl, rfl⟩
      · rw [lev, hl, hz]
        change para (1 - x 1) 0 = _
        congr 1 <;> ring
      · rw [lev, hl, hz]
        change para (1 - x 1) 0 * (para (1 - x 1) 0 * merB)⁻¹ * merB = _
        rw [_root_.mul_inv_rev, ← mul_assoc]
        refine congrArg (· * merB) ?_
        apply SL2.ext <;> simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c,
          SL2.inv_d, para_a, para_b, para_c, para_d, merB_a, merB_b, merB_c, merB_d]
        · linear_combination (x 1 - 1) * hk
        · linear_combination ((x 1 - 1) * ↑u⁻¹ + 1) * hk
        · ring
        · linear_combination (-(x 1 - 1)) * hk
      · linear_combination ((x 1 - 1) * x 1 * ((x 1 - 1) * ↑u⁻¹ + 1)) * hk
  | succ i ih =>
    obtain ⟨A, D, g, k, hs, he⟩ := ih (by omega)
    have hn := h.next (by omega) hs he
    obtain ⟨A', D', g', k', hs', e1, e2⟩ := hs.step (h.unit (i + 1) (by omega) (by omega)) _ hn
    refine ⟨A', D', g', k', hs', ?_, ?_, isUnit_iff_exists_inv'.2 ⟨_, hs.hk⟩⟩
    · rw [e1]
      linear_combination (x (i + 1) - 1) * hn -
        (keep (w.lt (i + 2)) A D * x (i + 1)) * hs.hk
    · rw [e2, show x (i + 2) = 1 - keep (w.lt (i + 2)) A D * x (i + 1) * k by
        linear_combination hn]
      have hk := hs.hk
      have hr := hs.rel
      cases w.lt (i + 2)
      · change A * D * x (i + 1) ^ 2 * k ^ 2 * (1 - D * x (i + 1) * k - x (i + 1)) =
          (1 - D * x (i + 1) * k - 1) ^ 2 * (x (i + 1) - 1)
        linear_combination (-(x (i + 1) ^ 2 * k ^ 2 * D * (x (i + 1) - 1))) * hr +
          (D ^ 2 * A * x (i + 1) ^ 3 * k ^ 3) * hk
      · change A * D * x (i + 1) ^ 2 * k ^ 2 * (1 - A * x (i + 1) * k - x (i + 1)) =
          (1 - A * x (i + 1) * k - 1) ^ 2 * (x (i + 1) - 1)
        linear_combination (-(x (i + 1) ^ 2 * k ^ 2 * A * (x (i + 1) - 1))) * hr +
          (A ^ 2 * D * x (i + 1) ^ 3 * k ^ 3) * hk

/-! ## The last crossing -/

/-- The middle strand of a level, as the quotient of its two regions. -/
theorem State.middle {x : S} {s : SL2 S × SL2 S} {A D g k : S} (h : State x s A D g k) :
    (s.2 * s.1⁻¹).a = 1 + A * x * k ^ 2 * (D * g * x - x + 1) ∧
      (s.2 * s.1⁻¹).c = A * D * x ^ 2 * k ^ 2 ∧
      (s.2 * s.1⁻¹).d = 1 - A * x * k ^ 2 * (D * g * x - x + 1) := by
  obtain ⟨h1, -, h3, h4⟩ := middle_entries A D g (g + k)
  rw [h.left, h.right, h1, h3, h4]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (-(A * D * g * k * x) - A * D * g + A * k * x + A) * h.hk - g * h.rel
  · linear_combination (-(A * D * k * x) - A * D) * h.hk - h.rel
  · linear_combination (A * D * g * k * x + A * D * g + A * D * k - A * k * x - A) * h.hk +
      (g - 1) * h.rel

/-- **At `x = 0` the middle strand is the strand at the outer region.** -/
theorem State.middle_zero {s : SL2 S × SL2 S} {A D g k : S} (h : State 0 s A D g k) :
    s.2 * s.1⁻¹ = merB := by
  have hk : k = -1 := by linear_combination -h.hk
  have hD : D = -A := by linear_combination h.rel
  obtain ⟨h1, h2, h3, h4⟩ := middle_entries A D g (g + k)
  rw [h.left, h.right]
  apply SL2.ext
  · rw [h1, merB_a, hk, hD]; ring
  · rw [h2, merB_b, hk, hD]; ring
  · rw [h3, merB_c, hk, hD]; ring
  · rw [h4, merB_d, hk, hD]; ring

/-- The label of the region below a crossing with the letter `b` is the one of an outer region
exactly if the middle strand above it is the strand at the outer region. -/
theorem below'_eq_out {b : Bool} {s : SL2 S × SL2 S} (h : s.2 * s.1⁻¹ = merB) :
    below' merB b s = out merB (!b) := by
  cases b
  · change s.2 * s.1⁻¹ * 1 = merB
    rw [mul_one, h]
  · change s.1 * s.2⁻¹ * merB = 1
    rw [← h]; group

variable (w : Word n)

/-- **The representation.** The labels of the regions given by the segment variables. -/
def holonomy (x : ℕ → S) : RegionLabels n (SL2 S) := w.openLabels merB (para (startZ w.lt x) 0)

/-- **Dehn's relations hold** if the last equation holds: the labels are a representation of the
group of the knot. -/
theorem dehn_holonomy {p : ℕ} (hp : p + 1 = n) (h1 : 1 ≤ p) {x : ℕ → S} (h : IsRec w.lt p x)
    (h0 : x p = 0) : w.Dehn (w.holonomy x) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  obtain ⟨A, D, g, k, hs, -⟩ := w.exists_state h i le_rfl
  rw [h0] at hs
  refine (w.openLabels_dehn_iff _ _).2 ?_
  rw [reg_openLabels w _ _ (i := i + 1) (by rw [Fin.val_last]; exact hp),
    below'_eq_out hs.middle_zero]
  rfl

/-! ## The first order -/

open DualNumber

theorem tan_merB {A : Type*} [CommRing A] : tan (merB : SL2 A[ε]) = 0 := by
  ext i
  fin_cases i <;> simp [tan, merB_a, merB_b, merB_c, merB_d]

theorem base_merB {A : Type*} [CommRing A] : base (merB : SL2 A[ε]) = merB := by
  apply SL2.ext <;> simp only [base_a, base_b, base_c, base_d] <;> simp [merB_a, merB_b, merB_c, merB_d]

theorem base_para {A : Type*} [CommRing A] (t f : A[ε]) :
    base (para t f) = para t.fst f.fst := by
  apply SL2.ext <;> simp only [base_a, base_b, base_c, base_d] <;> simp [para_a, para_b, para_c, para_d, pow_two]

/-- The value of a state at `ε = 0`. -/
theorem State.base {A : Type*} [CommRing A] {s : SL2 A[ε] × SL2 A[ε]} {P D g k x : A[ε]}
    (h : State x s P D g k) :
    State x.fst (base s.1, base s.2) P.fst D.fst g.fst k.fst where
  left := by rw [h.left, base_para, TrivSqZeroExt.fst_add]
  right := by rw [h.right, map_mul, map_inv, base_para, base_merB]
  hk := by simpa using congrArg TrivSqZeroExt.fst h.hk
  rel := by simpa [pow_two] using congrArg TrivSqZeroExt.fst h.rel
  unitA := h.unitA.map (TrivSqZeroExt.fstHom A A A)
  unitD := h.unitD.map (TrivSqZeroExt.fstHom A A A)

/-- **The closing relation to first order.** If the last segment variable is `ε δ`, then the closing
relation fails by a tangent vector with the coordinates `h = ± A δ` and `f = 0`. -/
theorem State.tan_close {A : Type*} [CommRing A] {s : SL2 A[ε] × SL2 A[ε]} {P D g k x : A[ε]}
    (h : State x s P D g k) (hx : x.fst = 0) (b : Bool) :
    let X := tan (below' merB b s) - tan (out merB (!b))
    X 1 = (if b then -1 else 1) * (P.fst * x.snd) ∧ X 2 = 0 := by
  obtain ⟨h1, h2, -⟩ := h.middle
  have hb := h.base
  rw [hx] at hb
  have hM : OneLoopTorsion.base (s.2 * s.1⁻¹) = merB := by
    rw [map_mul, map_inv]; exact hb.middle_zero
  have hk : k.fst = -1 := by linear_combination -hb.hk
  have e00 : ((s.2 * s.1⁻¹).a).fst = 1 := congrArg (fun g : SL2 A => g.a) hM
  have e10 : ((s.2 * s.1⁻¹).c).fst = 0 := congrArg (fun g : SL2 A => g.c) hM
  have e11 : ((s.2 * s.1⁻¹).d).fst = 1 := congrArg (fun g : SL2 A => g.d) hM
  have t1 : tan (s.2 * s.1⁻¹) 1 = P.fst * x.snd := by
    change ((s.2 * s.1⁻¹).a).snd * ((s.2 * s.1⁻¹).d).fst -
      ((s.2 * s.1⁻¹).b).snd * ((s.2 * s.1⁻¹).c).fst = _
    rw [e10, e11, h1]
    simp [hx, hk, pow_two]
  have t2 : tan (s.2 * s.1⁻¹) 2 = 0 := by
    change ((s.2 * s.1⁻¹).c).snd * ((s.2 * s.1⁻¹).d).fst -
      ((s.2 * s.1⁻¹).d).snd * ((s.2 * s.1⁻¹).c).fst = _
    rw [e10, e11, h2]
    simp [hx, pow_two]
  cases b
  · have e : below' merB false s = s.2 * s.1⁻¹ := mul_one _
    intro X
    have hX : X = tan (s.2 * s.1⁻¹) := by
      change tan (below' merB false s) - tan (merB : SL2 A[ε]) = _
      rw [e, tan_merB, sub_zero]
    rw [hX, t1, t2]; simp
  · have e : below' merB true s = (s.2 * s.1⁻¹)⁻¹ * merB := by
      change s.1 * s.2⁻¹ * merB = _
      group
    intro X
    have hX : X = -(Ad (merB : SL2 A)⁻¹ (tan (s.2 * s.1⁻¹))) := by
      change tan (below' merB true s) - tan (1 : SL2 A[ε]) = _
      rw [e, tan_mul, tan_merB, map_zero, tan_inv, hM, tan_one, add_zero, sub_zero]
    rw [hX, Ad_apply]
    simp [SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d, merB_a, merB_b, merB_c, merB_d,
      t1, t2]

end Word

end QOU.Core.OctahedralGluing
