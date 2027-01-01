import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Ring.Int.Defs

/-!
# Lowest terms through a three-term recurrence

Ring-first bookkeeping of lowest terms in powers of an element `X` of a commutative ring:
`HasLead X f v c` says `f = X ^ v * (c + X * g)` for some `g`. Over `ℤ⟦X⟧` this says that the
lowest term of `f` is `c X ^ v` (or that `f` has order above `v` when `c = 0`).

Main result, `entry_lead`: for the recurrence `R₀ = 1`, `R₁ = P₀`,
`R_{y+2} = P_{y+1} R_{y+1} − c_{y+1} R_y`, if `P_y` has lowest term `X^x` (`x < n − y`),
`−X^(n−y)` (`x = n − y`) or `−2 X^(n−y)` (`x > n − y`), and `c_y` has lowest term `X^(2(n−y)+1)`,
then `R_y` has lowest term `(−1)^t X^(xy − T(t))`, with `t = x + y − n` (truncated) and
`T(t) = t(t−1)/2`. This is step 2 of the audit
`docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md`, applied to the `q`-Racah
entries in the base `b = q²`.
-/

namespace MathlibExt.LowestTerm

variable {A : Type*} [CommRing A] (X : A)

/-- `f = X ^ v * (c + X * g)` for some `g`. -/
def HasLead (f : A) (v : ℕ) (c : ℤ) : Prop := ∃ g : A, f = X ^ v * ((c : A) + X * g)

variable {X}

theorem HasLead.mul {f g : A} {v w : ℕ} {c d : ℤ} (hf : HasLead X f v c) (hg : HasLead X g w d) :
    HasLead X (f * g) (v + w) (c * d) := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg
  exact ⟨c * g' + d * f' + X * f' * g', by push_cast; ring⟩

theorem HasLead.neg {f : A} {v : ℕ} {c : ℤ} (hf : HasLead X f v c) : HasLead X (-f) v (-c) := by
  obtain ⟨f', rfl⟩ := hf; exact ⟨-f', by push_cast; ring⟩

theorem HasLead.add_eq {f g : A} {v : ℕ} {c d : ℤ} (hf : HasLead X f v c) (hg : HasLead X g v d) :
    HasLead X (f + g) v (c + d) := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg; exact ⟨f' + g', by push_cast; ring⟩

theorem HasLead.add_lt {f g : A} {v w : ℕ} {c d : ℤ} (hf : HasLead X f v c) (hg : HasLead X g w d)
    (hvw : v < w) : HasLead X (f + g) v c := by
  obtain ⟨f', rfl⟩ := hf; obtain ⟨g', rfl⟩ := hg
  obtain ⟨k, rfl⟩ : ∃ k, w = v + 1 + k := ⟨w - v - 1, by omega⟩
  exact ⟨f' + X ^ k * (d + X * g'), by rw [pow_add, pow_add]; ring⟩

theorem HasLead.congr_exp {f : A} {v w : ℕ} {c : ℤ} (hf : HasLead X f v c) (h : v = w) :
    HasLead X f w c := h ▸ hf

theorem HasLead.congr_coeff {f : A} {v : ℕ} {c d : ℤ} (hf : HasLead X f v c) (h : c = d) :
    HasLead X f v d := h ▸ hf

/-- Triangular numbers `T t = t (t − 1) / 2`, by recursion. -/
def tri : ℕ → ℕ
  | 0 => 0
  | t + 1 => tri t + t

theorem tri_zero : tri 0 = 0 := rfl
theorem tri_one : tri 1 = 0 := rfl
theorem tri_succ (t : ℕ) : tri (t + 1) = tri t + t := rfl

/-- The exponent of the lowest term of the entry `(x, y)` at depth `n`, in additive form:
`e + T(x + y − n) = x y`. -/
def IsExp (n x y e : ℕ) : Prop := e + tri (x + y - n) = x * y

/-- The sign of the lowest term: `(−1)^(x + y − n)` (truncated subtraction). -/
def sgn (n x y : ℕ) : ℤ := (-1) ^ (x + y - n)

theorem tri_le_mul (n x y : ℕ) (hx : x ≤ n) (hy : y ≤ n) : tri (x + y - n) ≤ x * y := by
  induction y with
  | zero => simp [show x - n = 0 by omega, tri_zero]
  | succ y ih =>
    have ih := ih (by omega)
    rcases Nat.lt_or_ge (x + y) n with h | h
    · rw [show x + (y + 1) - n = 0 by omega, tri_zero]; exact Nat.zero_le _
    · rw [show x + (y + 1) - n = (x + y - n) + 1 by omega, tri_succ, Nat.mul_succ]
      omega

/-- The exponent `x y − T(x + y − n)`. -/
def ex (n x y : ℕ) : ℕ := x * y - tri (x + y - n)

theorem isExp_ex (n x y : ℕ) (hx : x ≤ n) (hy : y ≤ n) : IsExp n x y (ex n x y) := by
  unfold IsExp ex; have := tri_le_mul n x y hx hy; omega

/-- Hypotheses on the recurrence coefficients (step 1 of the audit). -/
structure CoeffLeads (n x : ℕ) (P c : ℕ → A) : Prop where
  P_lt : ∀ y, y < n → x < n - y → HasLead X (P y) x 1
  P_eq : ∀ y, y < n → x = n - y → HasLead X (P y) (n - y) (-1)
  P_gt : ∀ y, y < n → n - y < x → HasLead X (P y) (n - y) (-2)
  c_lead : ∀ y, 1 ≤ y → y < n → HasLead X (c y) (2 * (n - y) + 1) 1

/-- Step 2: every entry of the recurrence has lowest term `(−1)^t X^(xy − T(t))`. -/
theorem entry_lead (n x : ℕ) (hx : x ≤ n) (P c R : ℕ → A) (hC : CoeffLeads (X := X) n x P c)
    (h0 : R 0 = 1) (h1 : R 1 = P 0)
    (hrec : ∀ y, R (y + 2) = P (y + 1) * R (y + 1) - c (y + 1) * R y) :
    ∀ y, y ≤ n → HasLead X (R y) (ex n x y) (sgn n x y) := by
  -- strengthened: the statement for y and y + 1 together
  have key : ∀ y, y + 1 ≤ n →
      HasLead X (R y) (ex n x y) (sgn n x y) ∧ HasLead X (R (y + 1)) (ex n x (y + 1)) (sgn n x (y + 1)) := by
    intro y
    induction y with
    | zero =>
      intro hn
      refine ⟨?_, ?_⟩
      · rw [h0]
        refine ⟨0, ?_⟩
        have e0 : ex n x 0 = 0 := by unfold ex; simp
        have s0 : sgn n x 0 = 1 := by unfold sgn; simp [show x - n = 0 by omega]
        rw [e0, s0]; push_cast; ring
      · rw [h1]
        rcases Nat.lt_or_ge x n with hlt | hge
        · have := hC.P_lt 0 (by omega) (by omega)
          refine (this.congr_exp ?_).congr_coeff ?_
          · unfold ex; rw [show x + 1 - n = 0 by omega, tri_zero]; simp
          · unfold sgn; rw [show x + 1 - n = 0 by omega]; simp
        · have hxn : x = n := by omega
          have := hC.P_eq 0 (by omega) (by omega)
          refine (this.congr_exp ?_).congr_coeff ?_
          · unfold ex; rw [show x + 1 - n = 1 by omega, tri_one]; simp [hxn]
          · unfold sgn; rw [show x + 1 - n = 1 by omega]; simp
    | succ y ih =>
      intro hn
      obtain ⟨hRy, hRy1⟩ := ih (by omega)
      refine ⟨hRy1, ?_⟩
      rw [show y + 1 + 1 = y + 2 from rfl, hrec y, sub_eq_add_neg, ← neg_mul]
      have hy1 : y + 1 < n := by omega
      have Ey := isExp_ex n x y hx (by omega)
      have Ey1 := isExp_ex n x (y + 1) hx (by omega)
      have Ey2 := isExp_ex n x (y + 2) hx (by omega)
      have hc := (hC.c_lead (y + 1) (by omega) hy1).neg
      have t2 := hc.mul hRy
      unfold IsExp at Ey Ey1 Ey2
      rcases Nat.lt_trichotomy x (n - (y + 1)) with hlt | heq | hgt
      · -- x + y + 2 ≤ n: the P-term wins
        have t1 := (hC.P_lt (y + 1) hy1 hlt).mul hRy1
        have hz1 : x + (y + 1) - n = 0 := by omega
        have hz2 : x + (y + 2) - n = 0 := by omega
        have hz0 : x + y - n = 0 := by omega
        rw [hz1, tri_zero] at Ey1; rw [hz2, tri_zero] at Ey2; rw [hz0, tri_zero] at Ey
        refine ((t1.add_lt t2 ?_).congr_exp ?_).congr_coeff ?_
        · have : x * (y + 1) = x * y + x := by ring
          omega
        · have : x * (y + 2) = x * (y + 1) + x := by ring
          omega
        · unfold sgn; rw [hz1, hz2]; simp
      · -- x + y + 1 = n: the P-term wins by one, sign −1
        have t1 := (hC.P_eq (y + 1) hy1 heq).mul hRy1
        have hz1 : x + (y + 1) - n = 0 := by omega
        have hz2 : x + (y + 2) - n = 1 := by omega
        have hz0 : x + y - n = 0 := by omega
        rw [hz1, tri_zero] at Ey1; rw [hz2, tri_one] at Ey2; rw [hz0, tri_zero] at Ey
        refine ((t1.add_lt t2 ?_).congr_exp ?_).congr_coeff ?_
        · have : x * (y + 1) = x * y + x := by ring
          omega
        · have : x * (y + 2) = x * (y + 1) + x := by ring
          omega
        · unfold sgn; rw [hz1, hz2]; simp
      · -- x + y + 1 > n: the two terms tie; coefficients −2(−1)^s and (−1)^s
        have t1 := (hC.P_gt (y + 1) hy1 hgt).mul hRy1
        set s := x + (y + 1) - n with hs
        have hs1 : 1 ≤ s := by omega
        have hz0 : x + y - n = s - 1 := by omega
        have hz2 : x + (y + 2) - n = s + 1 := by omega
        rw [hz0] at Ey; rw [hz2, tri_succ] at Ey2
        have htri : tri s = tri (s - 1) + (s - 1) := by
          obtain ⟨r, hr⟩ : ∃ r, s = r + 1 := ⟨s - 1, by omega⟩
          rw [hr, tri_succ]; simp
        have m1 : x * (y + 1) = x * y + x := by ring
        have m2 : x * (y + 2) = x * (y + 1) + x := by ring
        have hexp : n - (y + 1) + ex n x (y + 1) = 2 * (n - (y + 1)) + 1 + ex n x y := by omega
        refine ((t1.add_eq (t2.congr_exp hexp.symm)).congr_exp ?_).congr_coeff ?_
        · omega
        · unfold sgn
          rw [← hs, hz0, hz2]
          obtain ⟨r, hr⟩ : ∃ r, s = r + 1 := ⟨s - 1, by omega⟩
          rw [hr, show r + 1 - 1 = r by omega]
          ring
  intro y hy
  rcases Nat.eq_zero_or_pos n with hn0 | hnpos
  · subst hn0
    have hy0 : y = 0 := by omega
    subst hy0
    rw [h0]; refine ⟨0, ?_⟩
    have e0 : ex 0 x 0 = 0 := by unfold ex; simp
    have s0 : sgn 0 x 0 = 1 := by unfold sgn; simp [show x = 0 by omega]
    rw [e0, s0]; push_cast; ring
  · rcases Nat.lt_or_ge y n with hlt | hge
    · exact (key y (by omega)).1
    · obtain ⟨r, hr⟩ : ∃ r, y = r + 1 := ⟨y - 1, by omega⟩
      subst hr
      exact (key r (by omega)).2

end MathlibExt.LowestTerm
