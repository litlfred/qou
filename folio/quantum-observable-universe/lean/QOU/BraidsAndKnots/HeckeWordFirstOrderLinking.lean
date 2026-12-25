import QOU.BraidsAndKnots.HeckeWordTransferAllLengths
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Group

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The degree-1 symbol of a pure braid word is its linking numbers, every word length

Extends `HeckeWordTransferAllLengths` (bean qou-fst3). The first-order part `firstOrder w` of a
word in the Iwahori–Hecke algebra of `S_n` is, for **every** word length,

* (`firstOrder_eq_coef`, any group) a function of the permutation-relative position:
  `firstOrder w g = coef w ((perm w)⁻¹ * g)`, where `coef` is the letter-by-letter recursion
  `coef (a :: w) t = coef w (s⁻¹ t s) + [t = s] · d (perm w)`;
* (`coef_eq_zero_of_not_swap`) supported on transpositions;
* (`two_mul_coef_swap`) on the transposition of strands `u, v`:
  `2 · coef w (u v) = C w u v − inv (perm w) u v`, where `C w u v` is the signed count of the
  crossings of strands `u` and `v` and `inv` is `1` when the pair ends inverted;
* (`two_mul_firstOrder_pure`) for a pure word: `2 · firstOrder w (u v) = C w u v`, twice the
  linking number of strands `u` and `v`, and `firstOrder w` vanishes off transpositions.

The descent weight of `σᵢ` at `g` is `1` when `g` sends the adjacent pair `(i, i+1)` to a
decreasing pair (so `g sᵢ` is shorter) and `0` otherwise; for `σᵢ⁻¹ = σᵢ − h` it is that minus
`1`. Generic `[CommRing R]`; no enumeration. The finite check is probe T7 of
`computations/probes/filtration_story/` (three strands, `L ≤ 8`).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeWordFirstOrderLinking

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths

section General

variable {G R : Type*} [Group G] [DecidableEq G] [CommRing R]

/-- Coefficient of `δ_{perm w · t}` in the first-order part. -/
def coef : List (Letter G R) → G → R
  | [] => fun _ => 0
  | a :: w => fun t => coef w (a.s⁻¹ * t * a.s) + (if t = a.s then a.d (perm w) else 0)

/-- **First-order part in relative position, every word length.** -/
theorem firstOrder_eq_coef (w : List (Letter G R)) (g : G) :
    firstOrder w g = coef w ((perm w)⁻¹ * g) := by
  induction w generalizing g with
  | nil => simp [firstOrder, coef]
  | cons a w ih =>
    simp only [firstOrder, coef, perm, ih]
    have e1 : (perm w)⁻¹ * (g * a.s) = a.s⁻¹ * ((perm w * a.s⁻¹)⁻¹ * g) * a.s := by
      simp [mul_assoc]
    rw [e1]
    congr 1
    unfold basis
    by_cases hg : g = perm w
    · subst hg; simp
    · have : (perm w * a.s⁻¹)⁻¹ * g ≠ a.s := by
        intro h; apply hg
        have := congrArg (fun x => perm w * a.s⁻¹ * x) h
        simpa [mul_assoc] using this
      rw [if_neg this]; simp [hg]

end General

section Symmetric

variable {n : ℕ} {R : Type*} [CommRing R]

/-- Adjacent transposition `(i, i+1)` of `Fin (n+2)`. -/
def adj (i : Fin (n + 1)) : Equiv.Perm (Fin (n + 2)) := Equiv.swap i.castSucc i.succ

/-- `1` when `g` sends the pair `x, y` (with `x ≠ y`) out of order. -/
def inv (g : Equiv.Perm (Fin (n + 2))) (x y : Fin (n + 2)) : R :=
  if (x < y ↔ g x < g y) then 0 else 1

/-- The letter `σᵢ^{±1}`: underlying transposition `adj i`, descent weight as in the docstring. -/
def gen (i : Fin (n + 1)) (pos : Bool) : Letter (Equiv.Perm (Fin (n + 2))) R where
  s := adj i
  d := fun g => inv g i.castSucc i.succ - (if pos then 0 else 1)

/-- A braid word letter: strand gap `i` and sign. -/
abbrev BLetter (n : ℕ) := Fin (n + 1) × Bool

/-- The Hecke-algebra word of a braid word. -/
def toWord (b : List (BLetter n)) : List (Letter (Equiv.Perm (Fin (n + 2))) R) :=
  b.map fun c => gen c.1 c.2

/-- Signed count of the crossings of strands labelled `x`, `y` (labels tracked letter by letter). -/
def C : List (BLetter n) → Fin (n + 2) → Fin (n + 2) → R
  | [], _, _ => 0
  | c :: b, x, y =>
    C b (adj c.1 x) (adj c.1 y) +
      (if (x = c.1.castSucc ∧ y = c.1.succ) ∨ (x = c.1.succ ∧ y = c.1.castSucc) then
        (if c.2 then 1 else -1) else 0)

theorem adj_inv (i : Fin (n + 1)) : (adj i)⁻¹ = adj i := Equiv.swap_inv _ _

theorem adj_mul_self (i : Fin (n + 1)) : adj i * adj i = 1 := Equiv.swap_mul_self _ _

theorem conj_swap (i : Fin (n + 1)) (x y : Fin (n + 2)) :
    (adj i)⁻¹ * Equiv.swap x y * adj i = Equiv.swap (adj i x) (adj i y) := by
  rw [adj_inv, Equiv.swap_apply_apply, adj_inv]

theorem inv_symm (g : Equiv.Perm (Fin (n + 2))) {x y : Fin (n + 2)} (hxy : x ≠ y) :
    (inv g x y : R) = inv g y x := by
  unfold inv
  have hg : g x ≠ g y := fun h => hxy (g.injective h)
  have hyx : y < x ↔ ¬ x < y :=
    ⟨fun h => not_lt.mpr h.le, fun h => lt_of_le_of_ne (not_lt.mp h) hxy.symm⟩
  have hgyx : g y < g x ↔ ¬ g x < g y :=
    ⟨fun h => not_lt.mpr h.le, fun h => lt_of_le_of_ne (not_lt.mp h) hg.symm⟩
  have : (x < y ↔ g x < g y) ↔ (y < x ↔ g y < g x) := by rw [hyx, hgyx, not_iff_not]
  simp only [this]

/-- An adjacent transposition preserves the order of every pair other than its own. -/
theorem adj_lt_iff (i : Fin (n + 1)) {x y : Fin (n + 2)}
    (hp : ¬ ((x = i.castSucc ∧ y = i.succ) ∨ (x = i.succ ∧ y = i.castSucc))) :
    (adj i x < adj i y ↔ x < y) := by
  have h1 : ((i.castSucc : Fin (n + 2)) : ℕ) = i := rfl
  have h2 : ((i.succ : Fin (n + 2)) : ℕ) = i + 1 := rfl
  unfold adj
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def]
  simp only [Fin.ext_iff, h1, h2] at hp
  split_ifs with ha hb hc hd he hf hg hk <;>
    simp only [Fin.ext_iff, Fin.lt_iff_val_lt_val, h1, h2] at * <;> omega

/-- The adjacent transposition flips the order of its own pair. -/
theorem adj_lt_iff_pair (i : Fin (n + 1)) {x y : Fin (n + 2)}
    (hp : (x = i.castSucc ∧ y = i.succ) ∨ (x = i.succ ∧ y = i.castSucc)) :
    (adj i x < adj i y ↔ ¬ x < y) := by
  rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    simp [adj, Fin.lt_iff_val_lt_val, Fin.val_succ]

theorem perm_toWord_cons (c : BLetter n) (b : List (BLetter n)) :
    perm (toWord (R := R) (c :: b)) = perm (toWord (R := R) b) * adj c.1 := by
  simp [toWord, perm, gen, adj_inv]

/-- **Every word length:** `2 · coef w (x y) = C w x y − inv (perm w) x y`. -/
theorem two_mul_coef_swap (b : List (BLetter n)) (x y : Fin (n + 2)) (hxy : x ≠ y) :
    2 * coef (toWord (R := R) b) (Equiv.swap x y) =
      C (R := R) b x y - inv (R := R) (perm (toWord (R := R) b)) x y := by
  induction b generalizing x y with
  | nil => simp [coef, C, toWord, perm, inv]
  | cons c b ih =>
    obtain ⟨i, pos⟩ := c
    set P := perm (toWord (R := R) b) with hPdef
    have hxy' : adj i x ≠ adj i y := fun h => hxy ((adj i).injective h)
    have hcoef : coef (toWord (R := R) ((i, pos) :: b)) (Equiv.swap x y) =
        coef (toWord (R := R) b) (Equiv.swap (adj i x) (adj i y)) +
          (if Equiv.swap x y = adj i then (gen (R := R) i pos).d P else 0) := by
      show coef (gen i pos :: toWord b) _ = _
      simp only [coef]
      rw [show (gen (R := R) i pos).s = adj i from rfl, conj_swap]
    rw [hcoef, perm_toWord_cons, mul_add, ih _ _ hxy']
    simp only [C]
    -- order of the final pair, read through `P`
    have hfin : (inv (R := R) (P * adj i) x y) =
        if (x < y ↔ P (adj i x) < P (adj i y)) then 0 else 1 := rfl
    by_cases hp : (x = i.castSucc ∧ y = i.succ) ∨ (x = i.succ ∧ y = i.castSucc)
    · have hs : Equiv.swap x y = adj i := by
        rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rfl
        · exact Equiv.swap_comm _ _
      rw [if_pos hs, if_pos hp, hfin]
      have hab : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)
      have hne : P i.castSucc ≠ P i.succ := fun h => hab.ne (P.injective h)
      rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
        simp only [adj, Equiv.swap_apply_left, Equiv.swap_apply_right, gen, inv] <;>
        rcases lt_or_gt_of_ne hne with h | h <;> cases pos <;>
        simp [hab, not_lt_of_gt hab, h, not_lt_of_gt h] <;> ring
    · have hs : Equiv.swap x y ≠ adj i := by
        intro h
        have hx := congrArg (fun f => f x) h
        simp only [Equiv.swap_apply_left] at hx
        apply hp
        unfold adj at hx
        rw [Equiv.swap_apply_def] at hx
        split_ifs at hx with h1 h2
        · exact Or.inl ⟨h1, hx⟩
        · exact Or.inr ⟨h2, hx⟩
        · exact absurd hx.symm hxy
      have hl := adj_lt_iff i hp
      rw [if_neg hs, if_neg hp, hfin]
      unfold inv
      simp only [hl]
      ring

/-- `coef` vanishes off the transpositions (every word length). -/
theorem coef_eq_zero_of_not_swap (b : List (BLetter n)) (t : Equiv.Perm (Fin (n + 2)))
    (ht : ∀ x y, x ≠ y → t ≠ Equiv.swap x y) : coef (toWord (R := R) b) t = 0 := by
  induction b generalizing t with
  | nil => rfl
  | cons c b ih =>
    obtain ⟨i, pos⟩ := c
    show coef (gen i pos :: toWord b) t = 0
    simp only [coef]
    rw [show (gen (R := R) i pos).s = adj i from rfl]
    have hts : t ≠ adj i := ht _ _ (Fin.castSucc_lt_succ (i := i)).ne
    rw [if_neg hts, add_zero]
    apply ih
    intro x y hxy h
    apply ht ((adj i) x) ((adj i) y) (fun e => hxy ((adj i).injective e))
    have : t = adj i * ((adj i)⁻¹ * t * adj i) * (adj i)⁻¹ := by group
    rw [this, h, ← conj_swap, adj_inv]

theorem inv_perm_one (x y : Fin (n + 2)) : inv (R := R) 1 x y = 0 := by simp [inv]

/-- **Pure words, every length:** twice the degree-1 symbol at the transposition of strands
`u, v` is the signed crossing count `C w u v`, twice their linking number. -/
theorem two_mul_firstOrder_pure (b : List (BLetter n)) (hb : perm (toWord (R := R) b) = 1)
    (u v : Fin (n + 2)) (huv : u ≠ v) :
    2 * firstOrder (toWord (R := R) b) (Equiv.swap u v) = C (R := R) b u v := by
  rw [firstOrder_eq_coef, hb, _root_.inv_one, one_mul, two_mul_coef_swap b u v huv, hb,
    inv_perm_one, sub_zero]

/-- **Pure words, every length:** the degree-1 symbol vanishes off the transpositions. -/
theorem firstOrder_pure_eq_zero (b : List (BLetter n)) (hb : perm (toWord (R := R) b) = 1)
    (g : Equiv.Perm (Fin (n + 2))) (hg : ∀ x y, x ≠ y → g ≠ Equiv.swap x y) :
    firstOrder (toWord (R := R) b) g = 0 := by
  rw [firstOrder_eq_coef, hb, _root_.inv_one, one_mul]
  exact coef_eq_zero_of_not_swap b g hg

end Symmetric

end QOU.BraidsAndKnots.HeckeWordFirstOrderLinking
