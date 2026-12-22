import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.NoncommRing

/-!
# A fast exact checker for truncated word identities

Bean `qou-rat8`. The pentagon and the hexagon of a rational associator, modulo words of length
`N`, are finite identities between integer combinations of words. This file decides them inside
the Lean kernel, with a soundness proof, fast enough for degree `8`.

## Why it is fast

* **Tries, not lists of words.** A combination of words in `x, y` is a tree `T2`: the node holds
  the constant term, and `p = c + x · p_x + y · p_y`. Adding two of them is one walk down both
  trees; nothing is ever sorted. `T3` is the same with three letters `a₀, a₁, a₂` and a `T2` at
  each node: it holds `Σ a_u · t_w`, the normal form of `U(𝔱₄)` modulo its centre
  (free algebra on `t₁₄, t₂₄, t₃₄`, then free algebra on `t₁₂, t₂₃`).
* **Acting, not multiplying.** To form `φ(A, B) · v` nothing is expanded. Horner's rule reads
  `φ = c + X φ_X + Y φ_Y` as `φ(A, B) v = c v + A (φ_X(A, B) v) + B (φ_Y(A, B) v)`, so only left
  multiplication by the single elements `A` and `B` is needed (`T3.act`). Left multiplication by
  `t₁₂` or `t₂₃` is one pass over the tree, using `t a_i = a_i t + [t, a_i]` (`T3.opP`, `T3.opQ`).
* **Signs as pairs.** A coefficient is a pair of natural numbers `(p, m)`, read as `p − m`. Then
  negation swaps two numbers, and all arithmetic is the kernel's own arithmetic on `ℕ`.

The functions are written with the recursors, which the kernel unfolds in one step.

## What is proved

For any ring `R` with a multiplicative filtration `F` (`Filt F`): each operation has the expected
value, exactly or modulo `F N`; `T3.ev_act` is the value of `φ(A, B) · v`; and a tree whose test
`isZ` succeeds has value `0`. `T2.ev_shift` says when `φ(A + c, B) = φ(A, B)` for `c` commuting
with `A` and `B`, again by a finite test (`T2.noShift`). No division is used: `R` is any ring.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.Trie

/-- Integer combinations of words in two letters: `(p − m) + x · l + y · r`. -/
inductive T2
  | z
  | n (p m : ℕ) (l r : T2)

namespace T2

/-- Sum. -/
noncomputable def add (p : T2) : T2 → T2 :=
  T2.rec (fun q => q) (fun p m l r il ir q => T2.rec (n p m l r)
    (fun p' m' l' r' _ _ => n (Nat.add p p') (Nat.add m m') (il l') (ir r')) q) p

/-- Negative. -/
noncomputable def neg (p : T2) : T2 := T2.rec z (fun p m _ _ il ir => n m p il ir) p

/-- Difference. -/
noncomputable def sub (p : T2) : T2 → T2 :=
  T2.rec (fun q => neg q) (fun p m l r il ir q => T2.rec (n p m l r)
    (fun p' m' l' r' _ _ => n (Nat.add p m') (Nat.add m p') (il l') (ir r')) q) p

/-- `(k − j)` times `p`, words of length `≥ N` dropped. -/
noncomputable def smulT (k j N : ℕ) (p : T2) : T2 :=
  T2.rec (fun _ => z) (fun p m _ _ il ir N => Nat.rec z (fun N _ =>
    n (Nat.add (Nat.mul k p) (Nat.mul j m)) (Nat.add (Nat.mul k m) (Nat.mul j p))
      (il N) (ir N)) N) p N

/-- Test for zero. -/
noncomputable def isZ (p : T2) : Bool :=
  T2.rec true (fun p m _ _ il ir => Bool.rec false (Bool.rec false ir il) (Nat.beq p m)) p

/-- `x · p`. -/
noncomputable def pre0 (p : T2) : T2 := T2.rec z (fun p m l r _ _ => n 0 0 (n p m l r) z) p

/-- `y · p`. -/
noncomputable def pre1 (p : T2) : T2 := T2.rec z (fun p m l r _ _ => n 0 0 z (n p m l r)) p

/-- Exchange the two letters. -/
noncomputable def swap (p : T2) : T2 := T2.rec z (fun p m _ _ il ir => n p m ir il) p

/-- `p(−x, −y)`. -/
noncomputable def alt (p : T2) : T2 := T2.rec z (fun p m _ _ il ir => n p m (neg il) (neg ir)) p

/-- The value of a tree at `x, y`. -/
noncomputable def ev {R : Type*} [Ring R] (x y : R) (p : T2) : R :=
  T2.rec 0 (fun p m _ _ il ir => ((p : R) - (m : R)) + x * il + y * ir) p

section
variable {R : Type*} [Ring R] (x y : R)

@[simp] theorem ev_z : ev x y z = 0 := rfl

theorem ev_n (p m : ℕ) (l r : T2) :
    ev x y (n p m l r) = ((p : R) - (m : R)) + x * ev x y l + y * ev x y r := rfl

theorem ev_add (p q : T2) : ev x y (add p q) = ev x y p + ev x y q := by
  induction p generalizing q with
  | z => exact (zero_add _).symm
  | n p m l r il ir =>
    cases q with
    | z => exact (add_zero _).symm
    | n p' m' l' r' =>
      change ev x y (n (p + p') (m + m') (add l l') (add r r')) = _
      simp only [ev_n, il, ir, Nat.cast_add, mul_add]; abel

theorem ev_neg (p : T2) : ev x y (neg p) = -ev x y p := by
  induction p with
  | z => exact neg_zero.symm
  | n p m l r il ir =>
    change ev x y (n m p (neg l) (neg r)) = _
    simp only [ev_n, il, ir, mul_neg]; abel

theorem ev_sub (p q : T2) : ev x y (sub p q) = ev x y p - ev x y q := by
  induction p generalizing q with
  | z => exact (ev_neg x y q).trans (zero_sub _).symm
  | n p m l r il ir =>
    cases q with
    | z => exact (sub_zero _).symm
    | n p' m' l' r' =>
      change ev x y (n (p + m') (m + p') (sub l l') (sub r r')) = _
      simp only [ev_n, il, ir, Nat.cast_add, mul_sub]; abel

theorem ev_pre0 (p : T2) : ev x y (pre0 p) = x * ev x y p := by
  cases p with
  | z => exact (mul_zero _).symm
  | n p m l r =>
    change ev x y (n 0 0 (n p m l r) z) = _
    rw [ev_n x y 0 0]; simp

theorem ev_pre1 (p : T2) : ev x y (pre1 p) = y * ev x y p := by
  cases p with
  | z => exact (mul_zero _).symm
  | n p m l r =>
    change ev x y (n 0 0 z (n p m l r)) = _
    rw [ev_n x y 0 0]; simp

theorem ev_swap (p : T2) : ev x y (swap p) = ev y x p := by
  induction p with
  | z => rfl
  | n p m l r il ir =>
    change ev x y (n p m (swap r) (swap l)) = _
    simp only [ev_n, il, ir]; abel

theorem ev_alt (p : T2) : ev x y (alt p) = ev (-x) (-y) p := by
  induction p with
  | z => rfl
  | n p m l r il ir =>
    change ev x y (n p m (neg (alt l)) (neg (alt r))) = _
    simp only [ev_n, ev_neg, il, ir, mul_neg, neg_mul]

theorem ev_isZ {p : T2} (h : isZ p = true) : ev x y p = 0 := by
  induction p with
  | z => rfl
  | n p m l r il ir =>
    have h' : (Bool.rec false (Bool.rec false (isZ r) (isZ l)) (Nat.beq p m) : Bool) = true := h
    cases hb : Nat.beq p m with
    | false => rw [hb] at h'; exact absurd h' (by simp)
    | true =>
      rw [hb] at h'
      cases hl : isZ l with
      | false => rw [hl] at h'; exact absurd h' (by simp)
      | true =>
        rw [hl] at h'
        rw [ev_n, il hl, ir h', Nat.eq_of_beq_eq_true hb]; simp

/-! ### Shifting the first variable by a commuting element -/

/-- Sum of two lists of trees, entry by entry. -/
noncomputable def addL : List T2 → List T2 → List T2
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => add a b :: addL p q

/-- `p(x + c, y)` as a polynomial in the commuting element `c`: the list of its coefficients. -/
noncomputable def shift : T2 → List T2
  | z => []
  | n p m l r =>
    addL [n p m z z] (addL ((shift l).map pre0) (addL (z :: shift l) ((shift r).map pre1)))

/-- The value of a list of coefficients. -/
noncomputable def evL (c : R) : List T2 → R
  | [] => 0
  | p :: l => ev x y p + c * evL c l

theorem evL_addL (c : R) : ∀ p q : List T2, evL x y c (addL p q) = evL x y c p + evL x y c q
  | [], q => by simp [addL, evL]
  | a :: p, [] => by simp [addL, evL]
  | a :: p, b :: q => by simp only [addL, evL, ev_add, evL_addL c p q, mul_add]; abel

theorem evL_map (c w : R) (hw : Commute c w) (f : T2 → T2) (hf : ∀ p, ev x y (f p) = w * ev x y p) :
    ∀ l : List T2, evL x y c (l.map f) = w * evL x y c l
  | [] => by simp [evL]
  | p :: l => by
    simp only [List.map_cons, evL, hf, evL_map c w hw f hf l, mul_add]
    rw [← mul_assoc, hw.eq, mul_assoc]

theorem evL_shift {c : R} (hx : Commute c x) (hy : Commute c y) (p : T2) :
    evL x y c (shift p) = ev (x + c) y p := by
  induction p with
  | z => rfl
  | n p m l r il ir =>
    rw [shift, evL_addL, evL_addL, evL_addL, evL_map x y c x hx pre0 (ev_pre0 x y),
      evL_map x y c y hy pre1 (ev_pre1 x y), il, ir, ev_n]
    simp only [evL, ev_n, il, ev_z, mul_zero, add_zero, zero_add, add_mul, add_assoc]

/-- The test that `p(x + c, y) = p(x, y)`: only the constant coefficient in `c` survives, and it
is `p`. -/
noncomputable def noShift (p : T2) : Bool :=
  match shift p with
  | [] => isZ p
  | q :: l => isZ (sub q p) && l.all isZ

theorem evL_eq_zero (c : R) : ∀ l : List T2, l.all isZ = true → evL x y c l = 0
  | [], _ => rfl
  | p :: l, h => by
    rw [List.all_cons, Bool.and_eq_true] at h
    rw [evL, ev_isZ x y h.1, evL_eq_zero c l h.2]; simp

/-- **Invariance under a commuting shift.** -/
theorem ev_shift {p : T2} (h : noShift p = true) {c : R} (hx : Commute c x) (hy : Commute c y) :
    ev (x + c) y p = ev x y p := by
  rw [← evL_shift x y hx hy]
  unfold noShift at h
  cases hs : shift p with
  | nil => rw [hs] at h; exact (ev_isZ x y h).symm
  | cons q l =>
    rw [hs] at h
    simp only [Bool.and_eq_true] at h
    rw [evL, evL_eq_zero x y c l h.2, mul_zero, add_zero]
    exact sub_eq_zero.1 ((ev_sub x y q p).symm.trans (ev_isZ x y h.1))

end

end T2

/-! ### Three more letters -/

/-- `c + a₀ · l₀ + a₁ · l₁ + a₂ · l₂`, with `c` a combination of words in `x, y`. -/
inductive T3
  | z
  | n (c : T2) (l0 l1 l2 : T3)

namespace T3

/-- Sum. -/
noncomputable def add (p : T3) : T3 → T3 :=
  T3.rec (fun q => q) (fun c a b d ia ib id q => T3.rec (n c a b d)
    (fun c' a' b' d' _ _ _ => n (T2.add c c') (ia a') (ib b') (id d')) q) p

/-- Negative. -/
noncomputable def neg (p : T3) : T3 :=
  T3.rec z (fun c _ _ _ ia ib id => n (T2.neg c) ia ib id) p

/-- Difference. -/
noncomputable def sub (p : T3) : T3 → T3 :=
  T3.rec (fun q => neg q) (fun c a b d ia ib id q => T3.rec (n c a b d)
    (fun c' a' b' d' _ _ _ => n (T2.sub c c') (ia a') (ib b') (id d')) q) p

/-- `(k − j)` times `p`, words of total length `≥ N` dropped. -/
noncomputable def smulT (k j N : ℕ) (p : T3) : T3 :=
  T3.rec (fun _ => z) (fun c _ _ _ ia ib id N => Nat.rec z (fun N _ =>
    n (T2.smulT k j (Nat.succ N) c) (ia N) (ib N) (id N)) N) p N

/-- Test for zero. -/
noncomputable def isZ (p : T3) : Bool :=
  T3.rec true (fun c _ _ _ ia ib id =>
    Bool.rec false (Bool.rec false (Bool.rec false id ib) ia) (T2.isZ c)) p

/-- Left multiplication by `x = t₁₂`: `[x, a₀] = [a₀, a₁]`, `[x, a₁] = [a₁, a₀]`, `[x, a₂] = 0`. -/
noncomputable def opP (p : T3) : T3 :=
  T3.rec z (fun c a b _ ia ib id =>
    n (T2.pre0 c) (add ia (n T2.z z (sub a b) z)) (add ib (n T2.z (sub b a) z z)) id) p

/-- Left multiplication by `y = t₂₃`: `[y, a₀] = 0`, `[y, a₁] = [a₁, a₂]`, `[y, a₂] = [a₂, a₁]`. -/
noncomputable def opQ (p : T3) : T3 :=
  T3.rec z (fun c _ b d ia ib id =>
    n (T2.pre1 c) ia (add ib (n T2.z z z (sub b d))) (add id (n T2.z z (sub d b) z))) p

/-- Left multiplication by `x` when it commutes with the `a_i`. -/
noncomputable def opX (p : T3) : T3 :=
  T3.rec z (fun c _ _ _ ia ib id => n (T2.pre0 c) ia ib id) p

/-- Left multiplication by `y` when it commutes with the `a_i`. -/
noncomputable def opY (p : T3) : T3 :=
  T3.rec z (fun c _ _ _ ia ib id => n (T2.pre1 c) ia ib id) p

/-- Left multiplication by `−(a₀ + a₁ + a₂)`. -/
noncomputable def opS (v : T3) : T3 := (fun v => n T2.z v v v) (neg v)

/-- **Horner's rule**: `φ(A, B) · v`, words of length `≥ N` dropped, from left multiplication by
`A` and by `B`. -/
noncomputable def act (A B : T3 → T3) (N : ℕ) (p : T2) (v : T3) : T3 :=
  T2.rec (fun _ => z) (fun p m _ _ il ir N => Nat.rec z (fun N _ =>
    Bool.rec (add (smulT p m (Nat.succ N) v) (add (A (il N)) (B (ir N))))
      (add (A (il N)) (B (ir N))) (Nat.beq p m)) N) p N

/-- The unit. -/
def one : T3 := n (T2.n 1 0 T2.z T2.z) z z z

/-- The value of a tree at `a₀, a₁, a₂` and `x, y`. -/
noncomputable def ev {R : Type*} [Ring R] (a0 a1 a2 x y : R) (p : T3) : R :=
  T3.rec 0 (fun c _ _ _ ia ib id => T2.ev x y c + a0 * ia + a1 * ib + a2 * id) p

section
variable {R : Type*} [Ring R] (a0 a1 a2 x y : R)

local notation "ε" => ev a0 a1 a2 x y

@[simp] theorem ev_z : ε z = 0 := rfl

theorem ev_n (c : T2) (a b d : T3) :
    ε (n c a b d) = T2.ev x y c + a0 * ε a + a1 * ε b + a2 * ε d := rfl

@[simp] theorem ev_one : ε one = 1 := by
  simp [one, ev_n, T2.ev_n]

theorem ev_add (p q : T3) : ε (add p q) = ε p + ε q := by
  induction p generalizing q with
  | z => exact (zero_add _).symm
  | n c a b d ia ib id =>
    cases q with
    | z => exact (add_zero _).symm
    | n c' a' b' d' =>
      change ε (n (T2.add c c') (add a a') (add b b') (add d d')) = _
      simp only [ev_n, ia, ib, id, T2.ev_add, mul_add]; abel

theorem ev_neg (p : T3) : ε (neg p) = -ε p := by
  induction p with
  | z => exact neg_zero.symm
  | n c a b d ia ib id =>
    change ε (n (T2.neg c) (neg a) (neg b) (neg d)) = _
    simp only [ev_n, ia, ib, id, T2.ev_neg, mul_neg]; abel

theorem ev_sub (p q : T3) : ε (sub p q) = ε p - ε q := by
  induction p generalizing q with
  | z => exact (ev_neg a0 a1 a2 x y q).trans (zero_sub _).symm
  | n c a b d ia ib id =>
    cases q with
    | z => exact (sub_zero _).symm
    | n c' a' b' d' =>
      change ε (n (T2.sub c c') (sub a a') (sub b b') (sub d d')) = _
      simp only [ev_n, ia, ib, id, T2.ev_sub, mul_sub]; abel

theorem ev_isZ {p : T3} (h : isZ p = true) : ε p = 0 := by
  induction p with
  | z => rfl
  | n c a b d ia ib id =>
    have h' : (Bool.rec false (Bool.rec false (Bool.rec false (isZ d) (isZ b)) (isZ a))
      (T2.isZ c) : Bool) = true := h
    cases hc : T2.isZ c with
    | false => rw [hc] at h'; exact absurd h' (by simp)
    | true =>
      rw [hc] at h'
      cases ha : isZ a with
      | false => rw [ha] at h'; exact absurd h' (by simp)
      | true =>
        rw [ha] at h'
        cases hb : isZ b with
        | false => rw [hb] at h'; exact absurd h' (by simp)
        | true =>
          rw [hb] at h'
          rw [ev_n, ia ha, ib hb, id h', T2.ev_isZ x y hc]; simp

theorem ev_opP (h0 : x * a0 - a0 * x = a0 * a1 - a1 * a0)
    (h1 : x * a1 - a1 * x = a1 * a0 - a0 * a1) (h2 : Commute x a2) (p : T3) :
    ε (opP p) = x * ε p := by
  induction p with
  | z => exact (mul_zero _).symm
  | n c a b d ia ib id =>
    change ε (n (T2.pre0 c) (add (opP a) (n T2.z z (sub a b) z))
      (add (opP b) (n T2.z (sub b a) z z)) (opP d)) = _
    simp only [ev_n, ev_add, ev_sub, ia, ib, id, T2.ev_pre0, T2.ev_z, ev_z]
    have e0 : x * a0 = a0 * x + (a0 * a1 - a1 * a0) := by rw [← h0]; abel
    have e1 : x * a1 = a1 * x + (a1 * a0 - a0 * a1) := by rw [← h1]; abel
    simp only [mul_add, ← mul_assoc, e0, e1, h2.eq]
    noncomm_ring

theorem ev_opQ (h0 : Commute y a0) (h1 : y * a1 - a1 * y = a1 * a2 - a2 * a1)
    (h2 : y * a2 - a2 * y = a2 * a1 - a1 * a2) (p : T3) :
    ε (opQ p) = y * ε p := by
  induction p with
  | z => exact (mul_zero _).symm
  | n c a b d ia ib id =>
    change ε (n (T2.pre1 c) (opQ a) (add (opQ b) (n T2.z z z (sub b d)))
      (add (opQ d) (n T2.z z (sub d b) z))) = _
    simp only [ev_n, ev_add, ev_sub, ia, ib, id, T2.ev_pre1, T2.ev_z, ev_z]
    have e1 : y * a1 = a1 * y + (a1 * a2 - a2 * a1) := by rw [← h1]; abel
    have e2 : y * a2 = a2 * y + (a2 * a1 - a1 * a2) := by rw [← h2]; abel
    simp only [mul_add, ← mul_assoc, e1, e2, h0.eq]
    noncomm_ring

theorem ev_opX (h0 : Commute x a0) (h1 : Commute x a1) (h2 : Commute x a2) (p : T3) :
    ε (opX p) = x * ε p := by
  induction p with
  | z => exact (mul_zero _).symm
  | n c a b d ia ib id =>
    change ε (n (T2.pre0 c) (opX a) (opX b) (opX d)) = _
    simp only [ev_n, ia, ib, id, T2.ev_pre0, mul_add, ← mul_assoc, h0.eq, h1.eq, h2.eq]

theorem ev_opY (h0 : Commute y a0) (h1 : Commute y a1) (h2 : Commute y a2) (p : T3) :
    ε (opY p) = y * ε p := by
  induction p with
  | z => exact (mul_zero _).symm
  | n c a b d ia ib id =>
    change ε (n (T2.pre1 c) (opY a) (opY b) (opY d)) = _
    simp only [ev_n, ia, ib, id, T2.ev_pre1, mul_add, ← mul_assoc, h0.eq, h1.eq, h2.eq]

theorem ev_opS (p : T3) : ε (opS p) = -(a0 + a1 + a2) * ε p := by
  change ε (n T2.z (neg p) (neg p) (neg p)) = _
  simp only [ev_n, ev_neg, T2.ev_z]; noncomm_ring

end

end T3

/-! ### Truncation -/

/-- A multiplicative filtration of a ring by additive subgroups. -/
structure Filt {R : Type*} [Ring R] (F : ℕ → AddSubgroup R) : Prop where
  top : ∀ x, x ∈ F 0
  mul : ∀ {i j x y}, x ∈ F i → y ∈ F j → x * y ∈ F (i + j)

section Trunc
variable {R : Type*} [Ring R] {F : ℕ → AddSubgroup R} (hF : Filt F)
include hF

theorem Filt.mul_left {N : ℕ} (a : R) {x : R} (hx : x ∈ F N) : a * x ∈ F N := by
  simpa using hF.mul (hF.top a) hx

theorem Filt.mul_right {N : ℕ} (a : R) {x : R} (hx : x ∈ F N) : x * a ∈ F N := by
  simpa using hF.mul hx (hF.top a)

theorem Filt.succ {N : ℕ} {a x : R} (ha : a ∈ F 1) (hx : x ∈ F N) : a * x ∈ F (N + 1) := by
  simpa [add_comm] using hF.mul ha hx

variable {a0 a1 a2 x y : R} (h0 : a0 ∈ F 1) (h1 : a1 ∈ F 1) (h2 : a2 ∈ F 1)
  (hx : x ∈ F 1) (hy : y ∈ F 1)

include hx hy in
theorem T2.ev_smulT (k j N : ℕ) (p : T2) :
    T2.ev x y (T2.smulT k j N p) - ((k : R) - (j : R)) * T2.ev x y p ∈ F N := by
  induction p generalizing N with
  | z => change (0 : R) - _ * 0 ∈ F N; simp [zero_mem]
  | n p m l r il ir =>
    cases N with
    | zero => exact hF.top _
    | succ N =>
      change T2.ev x y (T2.n (k * p + j * m) (k * m + j * p) (T2.smulT k j N l)
        (T2.smulT k j N r)) - _ ∈ _
      have e : ∀ a : R, a * ((k : R) - j) = ((k : R) - j) * a := fun a =>
        ((Nat.cast_commute k a).sub_left (Nat.cast_commute j a)).symm.eq
      have key := add_mem (hF.succ hx (il N)) (hF.succ hy (ir N))
      convert key using 1
      simp only [T2.ev_n, mul_sub, ← mul_assoc, e, Nat.cast_add, Nat.cast_mul]
      noncomm_ring

include h0 h1 h2 hx hy in
theorem T3.ev_smulT (k j N : ℕ) (p : T3) :
    T3.ev a0 a1 a2 x y (T3.smulT k j N p) - ((k : R) - (j : R)) * T3.ev a0 a1 a2 x y p ∈ F N := by
  induction p generalizing N with
  | z => change (0 : R) - _ * 0 ∈ F N; simp [zero_mem]
  | n c a b d ia ib id =>
    cases N with
    | zero => exact hF.top _
    | succ N =>
      change T3.ev a0 a1 a2 x y (T3.n (T2.smulT k j (N + 1) c) (T3.smulT k j N a)
        (T3.smulT k j N b) (T3.smulT k j N d)) - _ ∈ _
      have e : ∀ a : R, a * ((k : R) - j) = ((k : R) - j) * a := fun a =>
        ((Nat.cast_commute k a).sub_left (Nat.cast_commute j a)).symm.eq
      have key := add_mem (add_mem (add_mem (T2.ev_smulT hF hx hy k j (N + 1) c)
        (hF.succ h0 (ia N))) (hF.succ h1 (ib N))) (hF.succ h2 (id N))
      convert key using 1
      simp only [T3.ev_n, mul_sub, ← mul_assoc, e, mul_add]
      abel

include h0 h1 h2 hx hy in
/-- **Soundness of Horner's rule**: `act A B N φ v` has value `φ(α, β) · v` modulo `F N`, when `A`
and `B` are left multiplication by `α, β ∈ F 1`. -/
theorem T3.ev_act {A B : T3 → T3} {α β : R} (hα : α ∈ F 1) (hβ : β ∈ F 1)
    (hA : ∀ v, T3.ev a0 a1 a2 x y (A v) = α * T3.ev a0 a1 a2 x y v)
    (hB : ∀ v, T3.ev a0 a1 a2 x y (B v) = β * T3.ev a0 a1 a2 x y v)
    (N : ℕ) (p : T2) (v : T3) :
    T3.ev a0 a1 a2 x y (T3.act A B N p v) - T2.ev α β p * T3.ev a0 a1 a2 x y v ∈ F N := by
  induction p generalizing N with
  | z => change (0 : R) - 0 * _ ∈ F N; simp [zero_mem]
  | n p m l r il ir =>
    cases N with
    | zero => exact hF.top _
    | succ N =>
      have key := add_mem (hF.succ hα (il N)) (hF.succ hβ (ir N))
      change T3.ev a0 a1 a2 x y (Bool.rec
        (T3.add (T3.smulT p m (N + 1) v) (T3.add (A (T3.act A B N l v)) (B (T3.act A B N r v))))
        (T3.add (A (T3.act A B N l v)) (B (T3.act A B N r v))) (Nat.beq p m)) - _ ∈ _
      cases hb : Nat.beq p m with
      | true =>
        change T3.ev a0 a1 a2 x y (T3.add _ _) - _ ∈ _
        convert key using 1
        simp only [T3.ev_add, hA, hB, T2.ev_n, Nat.eq_of_beq_eq_true hb]
        noncomm_ring
      | false =>
        change T3.ev a0 a1 a2 x y (T3.add _ _) - _ ∈ _
        convert add_mem (T3.ev_smulT hF h0 h1 h2 hx hy p m (N + 1) v) key using 1
        simp only [T3.ev_add, hA, hB, T2.ev_n]
        noncomm_ring

/-- Two factors: from `u ≡ p v` and `v ≡ w` modulo `F N`, `u ≡ p w`. -/
theorem Filt.comp {N : ℕ} {u v w p : R} (h : u - p * v ∈ F N) (h' : v - w ∈ F N) :
    u - p * w ∈ F N := by
  convert add_mem h (hF.mul_left p h') using 1
  noncomm_ring

end Trunc

end QOU.BraidsAndKnots.RationalAssociator.Trie
