import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# The trace-preserving conditional expectation of a finite-dimensional inclusion

Let `N = ⊕_k M_{n_k}` sit in `M = ⊕_l M_{d_l}` with embedding matrix `a k l` (how many copies of
the block `k` lie in the block `l`). The space on which `M` acts has the basis `Idx a n`: a block
`k`, a copy of it (a block `l` and one of the `a k l` copies inside `l`), and a vector `x` of the
block `k`. A trace on `M` has weights `t l`, its restriction to `N` has weights
`s k = Σ_l a k l t l`.

The conditional expectation averages the copies of each block: on the block `k`,
`E(Z)_k = Σ_l w k l Σ_{copies j in l} Z_{(k,j),(k,j)}` with `s k · w k l = t l`, and `E(Z)` puts
`E(Z)_k` into every copy.

* `condExp_incl`: `E` fixes `N`.
* `trace_condExp`: `tr(Y E(Z)) = tr(Y Z)` for `Y` in `N`. Together these say that `E` is the
  trace-preserving conditional expectation onto `N`.
* `quadForm_condExp`: the quadratic form of `E(ξ ξᵀ)` is a weighted sum of squares.
* `sum_incl`, `incl_apply`, `sum_big`: the bookkeeping of the basis.

Everything holds over any commutative ring. Matrices are written as functions of two indices.

-- Ref: [pimsner-popa-1986] §6
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {R L K : Type*} [CommRing R]

/-- The basis of the space on which the large algebra acts: a block `k` of the small algebra, a
copy of it inside a block `l` of the large one, and a basis vector of the block `k`. -/
abbrev Idx (a : K → L → ℕ) (n : K → ℕ) := Σ k : K, (Σ l : L, Fin (a k l)) × Fin (n k)

variable {a : K → L → ℕ} {n : K → ℕ}

/-- The block of the large algebra to which a basis vector belongs. -/
def Idx.big (p : Idx a n) : L := p.2.1.1

variable [Fintype L] [Fintype K] [DecidableEq L] [DecidableEq K]

/-- The weighted partial trace onto the block `k`: the average of the copies of that block. -/
def partialTrace (w : K → L → R) (Z : Idx a n → Idx a n → R) (k : K) (x x' : Fin (n k)) : R :=
  ∑ v : Σ l : L, Fin (a k l), w k v.1 * Z ⟨k, v, x⟩ ⟨k, v, x'⟩

/-- The inclusion of the small algebra: `Y k` in every copy of the block `k`. -/
def incl (Y : ∀ k, Fin (n k) → Fin (n k) → R) (p q : Idx a n) : R :=
  ∑ k, ∑ u, ∑ x, ∑ x', (if p = ⟨k, u, x⟩ then 1 else 0) * (if q = ⟨k, u, x'⟩ then 1 else 0)
    * Y k x x'

/-- The conditional expectation: average the copies of each block, then put the average back in
every copy. -/
def condExp (w : K → L → R) (Z : Idx a n → Idx a n → R) : Idx a n → Idx a n → R :=
  incl (partialTrace w Z)

/-- Summing against an element of the small algebra. -/
theorem sum_incl (Y : ∀ k, Fin (n k) → Fin (n k) → R) (F : Idx a n → Idx a n → R) :
    ∑ p, ∑ q, F p q * incl Y p q
      = ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ x, ∑ x', F ⟨k, u, x⟩ ⟨k, u, x'⟩ * Y k x x' := by
  have h : ∀ p q, F p q * incl Y p q = ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ x, ∑ x',
      (if p = ⟨k, u, x⟩ then (if q = ⟨k, u, x'⟩ then F p q * Y k x x' else 0) else 0) :=
    fun p q => by
      simp only [incl, mul_sum]
      refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => sum_congr rfl fun x _ =>
        sum_congr rfl fun x' _ => ?_
      split_ifs <;> ring
  simp only [h]
  calc _ = ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ x, ∑ x', ∑ p, ∑ q,
      (if p = ⟨k, u, x⟩ then (if q = ⟨k, u, x'⟩ then F p q * Y k x x' else 0) else 0) := by
        rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
        refine sum_congr rfl fun k _ => ?_
        rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
        refine sum_congr rfl fun u _ => ?_
        rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
        refine sum_congr rfl fun x _ => ?_
        rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
    _ = _ := by
        refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => sum_congr rfl fun x _ =>
          sum_congr rfl fun x' _ => ?_
        simp [sum_ite_irrel]

/-- An element of the small algebra is `Y k` inside each copy and `0` between copies. -/
theorem incl_apply (Y : ∀ k, Fin (n k) → Fin (n k) → R) (k : K) (u u' : Σ l : L, Fin (a k l))
    (x x' : Fin (n k)) : incl Y ⟨k, u, x⟩ ⟨k, u', x'⟩ = if u = u' then Y k x x' else 0 := by
  rw [incl, Fintype.sum_eq_single k, Fintype.sum_eq_single u, Fintype.sum_eq_single x,
    Fintype.sum_eq_single x']
  · by_cases hu : u = u'
    · subst hu; simp
    · rw [if_neg (c := (⟨k, u', x'⟩ : Idx a n) = ⟨k, u, x'⟩), if_neg hu]
      · ring
      · intro h; cases h; exact hu rfl
  · intro y hy
    rw [if_neg (c := (⟨k, u', x'⟩ : Idx a n) = ⟨k, u, y⟩)]
    · ring
    · intro h; cases h; exact hy rfl
  · intro y hy
    refine sum_eq_zero fun y' _ => ?_
    rw [if_neg (c := (⟨k, u, x⟩ : Idx a n) = ⟨k, u, y⟩)]
    · ring
    · intro h; cases h; exact hy rfl
  · intro v hv
    refine sum_eq_zero fun y _ => sum_eq_zero fun y' _ => ?_
    rw [if_neg (c := (⟨k, u, x⟩ : Idx a n) = ⟨k, v, y⟩)]
    · ring
    · intro h; cases h; exact hv rfl
  · intro k' hk
    refine sum_eq_zero fun v _ => sum_eq_zero fun y _ => sum_eq_zero fun y' _ => ?_
    rw [if_neg (c := (⟨k, u, x⟩ : Idx a n) = ⟨k', v, y⟩)]
    · ring
    · intro h; cases h; exact hk rfl

/-- **`E` fixes the small algebra**, when the weights of each block sum to `1`. -/
theorem condExp_incl {w : K → L → R} (hw : ∀ k, ∑ l, (a k l : R) * w k l = 1)
    (Y : ∀ k, Fin (n k) → Fin (n k) → R) :
    condExp w (incl (a := a) Y) = incl Y := by
  have : partialTrace w (incl (a := a) Y) = Y := by
    funext k x x'
    simp only [partialTrace, incl_apply, if_true]
    rw [← sum_mul, Fintype.sum_sigma]
    simp [hw k]
  rw [condExp, this]

/-- **`E` preserves the trace against the small algebra**: `tr(Y E(Z)) = tr(Y Z)` for `Y` in it. -/
theorem trace_condExp {w : K → L → R} {t : L → R} {s : K → R} (hs : ∀ k l, s k * w k l = t l)
    (hst : ∀ k, ∑ l, (a k l : R) * t l = s k)
    (Y : ∀ k, Fin (n k) → Fin (n k) → R) (Z : Idx a n → Idx a n → R) :
    ∑ p, ∑ q, t p.big * incl Y q p * condExp w Z p q
      = ∑ p, ∑ q, t p.big * incl Y q p * Z p q := by
  have h2 : ∑ p, ∑ q, t p.big * incl Y q p * Z p q
      = ∑ q, ∑ p, (t p.big * Z p q) * incl Y q p := by
    rw [sum_comm]; exact sum_congr rfl fun q _ => sum_congr rfl fun p _ => by ring
  rw [h2, sum_incl, condExp, sum_incl]
  refine sum_congr rfl fun k _ => ?_
  simp only [incl_apply, if_true, partialTrace, Idx.big]
  have e : ∑ u : Σ l : L, Fin (a k l), t u.1 = s k := by
    rw [Fintype.sum_sigma]; simpa using hst k
  calc _ = ∑ x, ∑ x', (∑ u : Σ l : L, Fin (a k l), t u.1) * (Y k x' x *
        ∑ v : Σ l : L, Fin (a k l), w k v.1 * Z ⟨k, v, x⟩ ⟨k, v, x'⟩) := by
        rw [sum_comm]
        refine sum_congr rfl fun x _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun x' _ => ?_
        rw [sum_mul]
        exact sum_congr rfl fun u _ => by ring
    _ = ∑ x, ∑ x', ∑ v : Σ l : L, Fin (a k l), t v.1 * Z ⟨k, v, x⟩ ⟨k, v, x'⟩ * Y k x' x := by
        refine sum_congr rfl fun x _ => sum_congr rfl fun x' _ => ?_
        rw [e, mul_sum, mul_sum]
        refine sum_congr rfl fun v _ => ?_
        rw [← hs k v.1]; ring
    _ = _ := by
        rw [sum_comm]
        rw [sum_congr rfl fun x _ => sum_comm, sum_comm]

omit [DecidableEq L] [DecidableEq K] in
/-- A sum over the basis vectors of one block `l` of the large algebra. -/
theorem sum_big (f : Idx a n → R) (l : L) (hf : ∀ p, p.big ≠ l → f p = 0) :
    ∑ p, f p = ∑ k, ∑ i : Fin (a k l), ∑ x, f ⟨k, ⟨l, i⟩, x⟩ := by
  rw [Fintype.sum_sigma]
  refine sum_congr rfl fun k _ => ?_
  rw [Fintype.sum_prod_type, Fintype.sum_sigma, Fintype.sum_eq_single l]
  intro l' hl
  exact sum_eq_zero fun i _ => sum_eq_zero fun x _ => hf _ hl

/-- The quadratic form of `E(ξ ξᵀ)`: one square for each pair of copies of each block. -/
theorem quadForm_condExp (w : K → L → R) (ξ y : Idx a n → R) :
    ∑ p, ∑ q, y p * y q * condExp w (fun p q => ξ p * ξ q) p q
      = ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ v : Σ l : L, Fin (a k l),
          w k v.1 * (∑ x, ξ ⟨k, v, x⟩ * y ⟨k, u, x⟩) ^ 2 := by
  rw [condExp, sum_incl _ (fun p q : Idx a n => y p * y q)]
  refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => ?_
  simp only [partialTrace, sq, sum_mul_sum]
  simp only [mul_sum]
  rw [sum_congr rfl fun x _ => sum_comm, sum_comm]
  exact sum_congr rfl fun v _ => sum_congr rfl fun x _ => sum_congr rfl fun x' _ => by ring

omit [Fintype L] [Fintype K] [DecidableEq L] [DecidableEq K] in
/-- The `a × n` array with ones on the diagonal has `min a n` of them. -/
theorem sum_diag (a n : ℕ) : ∑ j : Fin a, ∑ x : Fin n, (if j.val = x.val then (1 : R) else 0)
    = (min a n : ℕ) := by
  have h : ∀ j : Fin a, ∑ x : Fin n, (if j.val = x.val then (1 : R) else 0)
      = if j.val < n then 1 else 0 := fun j => by
    split_ifs with hj
    · rw [Fintype.sum_eq_single ⟨j.val, hj⟩ fun x hx => if_neg fun h => hx (Fin.ext h.symm)]
      simp
    · exact sum_eq_zero fun x _ => if_neg fun h : j.val = x.val => hj (h ▸ x.isLt)
  simp only [h]
  rw [Fin.sum_univ_eq_sum_range (fun j => if j < n then (1 : R) else 0), ← sum_filter,
    sum_const, nsmul_eq_mul, mul_one]
  congr 1
  rw [show (range a).filter (· < n) = range (min a n) by ext; simp, card_range]

end MathlibExt.PimsnerPopa
