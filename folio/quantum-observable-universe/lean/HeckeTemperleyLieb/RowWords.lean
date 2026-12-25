import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic

/-!
# The Hecke operators on functions of words

`K` is a commutative ring and `Q ∈ K`. A function `u : List ℕ → K` is read as the vector
`Σ_w u(w)·w` of the tensor algebra on letters `0, 1, 2, …`. The operator `T Q i` acts on the letters
in the positions `i, i + 1`:

* `aa ↦ −aa`;
* `ab ↦ ba` for `a > b`, and `ab ↦ Q·ba + (Q − 1)·ab` for `a < b`.

On words of length `n + 1` these satisfy the relations of the Iwahori–Hecke algebra `H_{n+1}(Q)`
(`T_quad`, `T_braid`, `T_comm`). A word of a given content spans, with its rearrangements, the
module induced from the sign character of a Young subgroup.

On shorter words the operators are `0`. `sh F` applies `F` after the first letter. `T_congr`: the value of `T Q i u` at `w` depends on `u`
only at rearrangements of `w`.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

variable {K : Type*} [CommRing K]

/-- `F` applied after the first letter. -/
def sh (F : (List ℕ → K) → List ℕ → K) (u : List ℕ → K) : List ℕ → K
  | [] => 0
  | a :: l => F (fun l' => u (a :: l')) l

/-- The operator on the first two letters. -/
def tau (Q : K) (u : List ℕ → K) : List ℕ → K
  | a :: b :: l =>
      if a = b then -u (a :: b :: l)
      else if a < b then (Q - 1) * u (a :: b :: l) + u (b :: a :: l)
      else Q * u (b :: a :: l)
  | _ => 0

/-- The operator on the letters in the positions `i, i + 1`. -/
def T (Q : K) : ℕ → (List ℕ → K) → List ℕ → K
  | 0 => tau Q
  | i + 1 => sh (T Q i)

variable (Q : K)

theorem T_congr (i : ℕ) : ∀ (u v : List ℕ → K) (l : List ℕ),
    (∀ l', l'.Perm l → u l' = v l') → T Q i u l = T Q i v l := by
  induction i with
  | zero =>
    intro u v l h
    match l with
    | [] => rfl
    | [a] => rfl
    | a :: b :: l =>
      simp only [T, tau, h _ (List.Perm.refl _), h _ (List.Perm.swap a b l)]
  | succ i ih =>
    intro u v l h
    match l with
    | [] => rfl
    | a :: l => exact ih _ _ l fun l' hl' => h _ (hl'.cons a)

theorem T_add (i : ℕ) : ∀ (u v : List ℕ → K) (l : List ℕ),
    T Q i (fun w => u w + v w) l = T Q i u l + T Q i v l := by
  induction i with
  | zero =>
    intro u v l
    match l with
    | [] => simp [T, tau, sh]
    | [a] => simp [T, tau]
    | a :: b :: l => simp only [T, tau]; split_ifs <;> ring
  | succ i ih =>
    intro u v l
    match l with
    | [] => simp [T, tau, sh]
    | a :: l => exact ih _ _ l

/-- `T` commutes with multiplication by a function of the content. -/
theorem T_mul (i : ℕ) : ∀ (φ u : List ℕ → K) (l : List ℕ),
    (∀ l', l'.Perm l → φ l' = φ l) → T Q i (fun w => φ w * u w) l = φ l * T Q i u l := by
  induction i with
  | zero =>
    intro φ u l h
    match l with
    | [] => simp [T, tau, sh]
    | [a] => simp [T, tau]
    | a :: b :: l =>
      simp only [T, tau, h _ (List.Perm.swap a b l)]; split_ifs <;> ring
  | succ i ih =>
    intro φ u l h
    match l with
    | [] => simp [T, tau, sh]
    | a :: l => exact ih (fun w => φ (a :: w)) _ l fun l' hl' => h _ (hl'.cons a)

theorem T_smul (i : ℕ) (c : K) (u : List ℕ → K) (l : List ℕ) :
    T Q i (fun w => c * u w) l = c * T Q i u l :=
  T_mul Q i (fun _ => c) u l fun _ _ => rfl

theorem T_eq_zero (i : ℕ) (u : List ℕ → K) (l : List ℕ) (h : ∀ l', l'.Perm l → u l' = 0) :
    T Q i u l = 0 := by
  rw [T_congr Q i u (fun w => 0 * u w) l fun l' hl' => by simp [h l' hl'], T_smul,
    zero_mul]

/-! ### The Hecke relations -/

theorem T_quad (i : ℕ) : ∀ (u : List ℕ → K) (l : List ℕ), i + 2 ≤ l.length →
    T Q i (T Q i u) l = (Q - 1) * T Q i u l + Q * u l := by
  induction i with
  | zero =>
    intro u l h
    match l with
    | [] => simp at h
    | [a] => simp at h
    | a :: b :: l =>
      rcases lt_trichotomy a b with hab | rfl | hab
      · simp only [T, tau, hab.ne, hab.ne', hab, not_lt_of_gt hab, if_true, if_false]
      · simp only [T, tau, if_true]; ring
      · simp only [T, tau, hab.ne, hab.ne', hab, not_lt_of_gt hab, if_true, if_false]; ring
  | succ i ih =>
    intro u l h
    match l with
    | [] => simp at h
    | a :: l => exact ih _ l (by simpa using h)

theorem T_braid (i : ℕ) : ∀ (u : List ℕ → K) (l : List ℕ),
    T Q i (T Q (i + 1) (T Q i u)) l = T Q (i + 1) (T Q i (T Q (i + 1) u)) l := by
  induction i with
  | zero =>
    intro u l
    match l with
    | [] => simp [T, tau, sh]
    | [a] => simp [T, tau, sh]
    | [a, b] => simp [T, tau, sh]
    | a :: b :: c :: l =>
      rcases lt_trichotomy a b with hab | hab | hab <;>
      rcases lt_trichotomy b c with hbc | hbc | hbc <;>
      rcases lt_trichotomy a c with hac | hac | hac <;>
      first
        | (exfalso; omega)
        | (subst_vars
           simp only [T, tau, sh, *, ne_of_gt, not_lt_of_gt, lt_irrefl, if_true, if_false,
             LT.lt.ne]
           try ring)
  | succ i ih =>
    intro u l
    match l with
    | [] => simp [T, tau, sh]
    | a :: l => exact ih _ l

theorem T_comm (i j : ℕ) : ∀ (u : List ℕ → K) (l : List ℕ),
    T Q i (T Q (i + j + 2) u) l = T Q (i + j + 2) (T Q i u) l := by
  induction i with
  | zero =>
    intro u l
    rw [Nat.zero_add]
    match l with
    | [] => simp [T, tau, sh]
    | [a] => rfl
    | a :: b :: l =>
      show tau Q (sh (sh (T Q j)) u) (a :: b :: l) = T Q j (fun w => tau Q u (a :: b :: w)) l
      simp only [tau, sh]
      split_ifs
      · have := T_smul Q j (-1) (fun w => u (a :: b :: w)) l
        simp only [neg_one_mul] at this; exact this.symm
      · rw [T_add, T_smul]
      · rw [T_smul]
  | succ i ih =>
    intro u l
    match l with
    | [] => rw [show i + 1 + j + 2 = i + j + 2 + 1 by omega]; rfl
    | a :: l =>
      rw [show i + 1 + j + 2 = i + j + 2 + 1 by omega]
      exact ih (fun w => u (a :: w)) l

end QOU.BraidKnot.RowWords
