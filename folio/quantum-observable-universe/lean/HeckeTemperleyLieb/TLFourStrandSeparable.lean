import HeckeTemperleyLieb.TLSeparableCoboundary

/-!
# Four strands: separable ⟺ `Φ_δ` a coboundary ⟺ `[3] [4]` a unit

Over any commutative ring `K` with loop weight `δ`, on `End(4) ≅ TL_4(δ)`:

* `tl4_sepCoord`: if `[3] [4] = (δ² − 1)(δ³ − 2δ)` is a unit, `TL_4(δ)` has a separability
  idempotent, with entries `Q(c, d) / den`, `Q` integral of degree `≤ 7` and
  `den = δ³ (δ² − 1)(δ² − 2) = δ² [3] [4]`. Hence `Φ_δ` is a coboundary
  (`tl4_isCoboundary_of_isUnit`).
* Three fixed functionals on the coboundary system (`obstruction`) give, for a coboundary,
  `δ` a unit (`λ0`), `2δ ∈ ([3])` (`λ3`) and `4 ∈ (δ² − 2)` (`λ4`).
* `tl4_isCoboundary_iff`, `tl4_separable_iff`: when `2` is a unit, all three conditions agree.

The proofs are by computation: the fourteen diagrams are literal Dyck words, their composition
table is checked by `decide`, and every identity (2,744 separability equations, 14 unit
equations, 3 × 196 obstruction equations) is an identity in `ℤ[δ]` checked by the kernel on
coefficient lists (`IPoly`), then transported to `K` by the evaluation homomorphism `pe`.

The idempotent and the functionals were found by exact linear algebra over `ℚ(δ)` (sympy);
they enter here only as data, and every property used is checked in Lean.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLFourStrandSeparable

open RTL QOU.HeckeTemperleyLieb.TLLoopWeightCocycle QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary
  QOU.HeckeTemperleyLieb.TLSeparableCoboundary

/-! ## Integer polynomials as coefficient lists -/

/-- A polynomial in `ℤ[δ]` as its coefficient list, lowest degree first. -/
abbrev IPoly := List ℤ

/-- Sum. -/
def padd : IPoly → IPoly → IPoly
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => (a + b) :: padd p q

/-- Scalar multiple. -/
def pscale (c : ℤ) (p : IPoly) : IPoly := p.map (c * ·)

/-- Product. -/
def pmul : IPoly → IPoly → IPoly
  | [], _ => []
  | a :: p, q => padd (pscale a q) (0 :: pmul p q)

/-- The monomial `δ^k`. -/
def pmon : ℕ → IPoly
  | 0 => [1]
  | k + 1 => 0 :: pmon k

/-- Difference. -/
def psub (p q : IPoly) : IPoly := padd p (pscale (-1) q)

/-- All coefficients vanish. -/
def pzero (p : IPoly) : Bool := p.all (· == 0)

/-- Sum over `Fin n`. -/
def fsum : (n : ℕ) → (Fin n → IPoly) → IPoly
  | 0, _ => []
  | n + 1, f => padd (f 0) (fsum n fun i => f i.succ)

section Eval

variable {K : Type*} [CommRing K] (δ : K)

/-- Evaluation at `δ`. -/
def pe : IPoly → K
  | [] => 0
  | a :: p => a + δ * pe p

@[simp] theorem pe_nil : pe δ [] = 0 := rfl
@[simp] theorem pe_cons (a : ℤ) (p : IPoly) : pe δ (a :: p) = a + δ * pe δ p := rfl

theorem pe_padd (p q : IPoly) : pe δ (padd p q) = pe δ p + pe δ q := by
  induction p generalizing q with
  | nil => simp [padd]
  | cons a p ih =>
    cases q with
    | nil => simp [padd]
    | cons b q => simp only [padd, pe_cons, ih]; push_cast; ring

theorem pe_pscale (c : ℤ) (p : IPoly) : pe δ (pscale c p) = c * pe δ p := by
  induction p with
  | nil => simp [pscale]
  | cons a p ih =>
    simp only [pscale, List.map_cons, pe_cons] at ih ⊢
    rw [ih]; push_cast; ring

theorem pe_pmul (p q : IPoly) : pe δ (pmul p q) = pe δ p * pe δ q := by
  induction p with
  | nil => simp [pmul]
  | cons a p ih => simp only [pmul, pe_padd, pe_pscale, pe_cons, ih]; push_cast; ring

theorem pe_pmon (k : ℕ) : pe δ (pmon k) = δ ^ k := by
  induction k with
  | zero => simp [pmon]
  | succ k ih => simp [pmon, ih, pow_succ]; ring

theorem pe_psub (p q : IPoly) : pe δ (psub p q) = pe δ p - pe δ q := by
  rw [psub, pe_padd, pe_pscale]; push_cast; ring

theorem pe_of_pzero (p : IPoly) (h : pzero p = true) : pe δ p = 0 := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [pzero, List.all_cons, Bool.and_eq_true, beq_iff_eq] at h
    simp [h.1, ih h.2]

theorem pe_eq_of_pzero (p q : IPoly) (h : pzero (psub p q) = true) : pe δ p = pe δ q := by
  have := pe_of_pzero δ _ h
  rw [pe_psub] at this
  exact sub_eq_zero.1 this

theorem pe_fsum (n : ℕ) (f : Fin n → IPoly) : pe δ (fsum n f) = ∑ i, pe δ (f i) := by
  induction n with
  | zero => simp [fsum]
  | succ n ih => rw [fsum, pe_padd, ih, Fin.sum_univ_succ]

end Eval

/-! ## The fourteen diagrams and their composition table -/

/-- The fourteen four-strand diagrams, in the order of `RTL.elemsList 4 4`. -/
def s : Fin 14 → TLDiagram 4 4 := ![
  ⟨[true, false, true, false, true, false, true, false], rfl, rfl⟩,
  ⟨[true, true, false, false, true, false, true, false], rfl, rfl⟩,
  ⟨[true, false, true, true, false, false, true, false], rfl, rfl⟩,
  ⟨[true, true, false, true, false, false, true, false], rfl, rfl⟩,
  ⟨[true, true, true, false, false, false, true, false], rfl, rfl⟩,
  ⟨[true, false, true, false, true, true, false, false], rfl, rfl⟩,
  ⟨[true, true, false, false, true, true, false, false], rfl, rfl⟩,
  ⟨[true, false, true, true, false, true, false, false], rfl, rfl⟩,
  ⟨[true, true, false, true, false, true, false, false], rfl, rfl⟩,
  ⟨[true, true, true, false, false, true, false, false], rfl, rfl⟩,
  ⟨[true, false, true, true, true, false, false, false], rfl, rfl⟩,
  ⟨[true, true, false, true, true, false, false, false], rfl, rfl⟩,
  ⟨[true, true, true, false, true, false, false, false], rfl, rfl⟩,
  ⟨[true, true, true, true, false, false, false, false], rfl, rfl⟩]

/-- Composition table: `s i ∘ s j = δ^L · s k` with `(k, L) = tab i j`. -/
def tabL : List (List (Fin 14 × ℕ)) := [
  [(0, 2), (0, 1), (0, 1), (0, 0), (0, 1), (5, 2), (5, 1), (5, 1), (5, 0), (5, 1), (0, 1), (0, 0), (0, 1), (0, 0)],
  [(1, 2), (1, 1), (1, 1), (1, 0), (1, 1), (6, 2), (6, 1), (6, 1), (6, 0), (6, 1), (1, 1), (1, 0), (1, 1), (1, 0)],
  [(0, 1), (0, 0), (2, 1), (2, 0), (0, 0), (5, 1), (5, 0), (7, 1), (7, 0), (5, 0), (10, 1), (10, 0), (0, 0), (2, 0)],
  [(1, 1), (1, 0), (3, 1), (3, 0), (1, 0), (6, 1), (6, 0), (8, 1), (8, 0), (6, 0), (11, 1), (11, 0), (1, 0), (3, 0)],
  [(0, 1), (0, 0), (4, 1), (4, 0), (0, 0), (5, 1), (5, 0), (9, 1), (9, 0), (5, 0), (12, 1), (12, 0), (0, 0), (4, 0)],
  [(0, 1), (0, 2), (0, 0), (0, 1), (0, 0), (5, 1), (5, 2), (5, 0), (5, 1), (5, 0), (0, 0), (0, 1), (0, 0), (5, 0)],
  [(1, 1), (1, 2), (1, 0), (1, 1), (1, 0), (6, 1), (6, 2), (6, 0), (6, 1), (6, 0), (1, 0), (1, 1), (1, 0), (6, 0)],
  [(0, 0), (0, 1), (2, 0), (2, 1), (2, 0), (5, 0), (5, 1), (7, 0), (7, 1), (7, 0), (10, 0), (10, 1), (10, 0), (7, 0)],
  [(1, 0), (1, 1), (3, 0), (3, 1), (3, 0), (6, 0), (6, 1), (8, 0), (8, 1), (8, 0), (11, 0), (11, 1), (11, 0), (8, 0)],
  [(0, 0), (0, 1), (4, 0), (4, 1), (4, 0), (5, 0), (5, 1), (9, 0), (9, 1), (9, 0), (12, 0), (12, 1), (12, 0), (9, 0)],
  [(0, 1), (0, 0), (0, 0), (2, 0), (2, 1), (5, 1), (5, 0), (5, 0), (7, 0), (7, 1), (0, 0), (10, 0), (10, 1), (10, 0)],
  [(1, 1), (1, 0), (1, 0), (3, 0), (3, 1), (6, 1), (6, 0), (6, 0), (8, 0), (8, 1), (1, 0), (11, 0), (11, 1), (11, 0)],
  [(0, 1), (0, 0), (0, 0), (4, 0), (4, 1), (5, 1), (5, 0), (5, 0), (9, 0), (9, 1), (0, 0), (12, 0), (12, 1), (12, 0)],
  [(0, 0), (1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0)]]

/-- The integral numerators of the separability idempotent (`E = Q / den`), as
coefficient lists in `δ`, lowest degree first. -/
def QL : List (List IPoly) := [
  [[0, -4, 0, 3, 0, -2], [0, 0, -2, 0, 3], [], [0, 0, 0, 2, 0, -3], [0, 0, 0, 0, 0, 0, 1], [4, 0, -3, 0, 2], [0, 2, 0, -3], [0, 0, 0, -1], [0, 0, -4, 0, 5], [0, 0, 0, 1, 0, -2], [0, 0, 0, 0, 1], [0, 0, 0, 2, 0, -3], [0, 0, 0, 0, -1, 0, 1], [0, 0, 0, 0, 0, 1]],
  [[4, 0, -3, 0, 2], [0, 2, 0, -3], [], [0, 0, -2, 0, 3], [0, 0, 0, 0, 0, -1], [0, -4, 0, 3, 0, -1], [], [0, 0, 0, 0, 1], [0, 0, 0, 2, 0, -3], [0, 0, 0, 0, 0, 0, 1], [0, 0, 0, -1], [0, 0, -2, 0, 3], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, -1]],
  [[0, 0, 0, 0, -1, 0, 1], [0, 0, 0, 3, 0, -3], [], [0, 0, 3, 0, -6, 0, 3], [0, 0, 0, -1, 0, 2, 0, -1], [0, 0, 0, 1, 0, -1], [0, 0, -3, 0, 3], [], [0, 0, 0, 2, 0, -2], [0, 0, 1, 0, -2, 0, 1], [], [0, 0, -2, 0, 2], [], [0, 0, -1, 0, 2, 0, -1]],
  [[0, 0, 0, 1, 0, -2], [0, 0, -5, 0, 6], [], [0, 0, 0, 3, 0, -3], [0, 0, 0, 0, -1, 0, 1], [0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 2, 0, -3], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, -3, 0, 3], [0, 0, 0, 0, 0, 1, 0, -1], [0, 0, -1, 0, 1], [0, 0, 0, 3, 0, -3], [0, 0, 1, 0, -2, 0, 1], [0, 0, 0, -1, 0, 1]],
  [[0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 2, 0, -3], [], [0, 0, -3, 0, 3], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, 0, -1], [0, 0, -2, 0, 3], [0, 0, -1, 0, 1], [0, 0, 0, 3, 0, -3], [0, 0, 0, 0, -1, 0, 1], [0, 0, 0, 1, 0, -1], [0, 0, 2, 0, -5, 0, 3], [0, 0, 0, -1, 0, 2, 0, -1], [0, 0, 1, 0, -1]],
  [[0, 0, 0, 0, 1], [0, 0, 0, -1], [], [0, 0, 0, 0, 1], [0, 0, 0, 0, 0, -1], [0, 0, 0, -1], [0, 0, 1], [0, 0, 1], [0, 0, 0, -1], [0, 0, -1, 0, 2], [0, 0, 0, -1], [0, 0, 0, 0, 1], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, -1]],
  [[0, 0, 0, -1], [0, 0, 1], [], [0, 0, 0, -1], [0, 0, 0, 0, 1], [], [], [0, 0, 0, -1], [0, 0, 0, 0, 1], [0, 0, 0, 0, 0, -1], [0, 0, 1], [0, 0, 0, -1], [0, 0, -1, 0, 1], [0, 0, 0, 1]],
  [[0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 1], [], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, -1, 0, 1], [0, 0, 0, 0, 1], [0, 0, 0, -1], [], [], [0, 0, 0, 1, 0, -1], [], [], [], [0, 0, 0, -1, 0, 1]],
  [[0, 0, 0, 0, 1], [0, 0, 0, -1], [0, 0, 0, -1, 0, 1], [], [0, 0, 0, 1, 0, -1], [0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 1], [], [], [0, 0, 0, 0, -1, 0, 1], [], [], [], [0, 0, 0, 0, 1, 0, -1]],
  [[0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 1], [0, 0, 1, 0, -1], [], [0, 0, -1, 0, 1], [0, 0, 0, 0, 1], [0, 0, 0, -1], [], [], [0, 0, 0, 1, 0, -1], [0, 0, -1, 0, 1], [0, 0, 0, 1, 0, -1], [0, 0, 1, 0, -2, 0, 1], [0, 0, 0, -1, 0, 1]],
  [[0, 0, 0, 0, 1], [0, 0, 0, -1], [], [0, 0, -1, 0, 1], [0, 0, 0, 1, 0, -1], [0, 0, 0, -1], [0, 0, 1], [], [], [0, 0, -1, 0, 1], [], [], [], [0, 0, 1, 0, -1]],
  [[0, 0, 0, -1], [0, 0, 1], [0, 0, 1, 0, -1], [], [0, 0, -1, 0, 1], [0, 0, 0, 0, 1], [0, 0, 0, -1], [], [], [0, 0, 0, 1, 0, -1], [], [], [], [0, 0, 0, -1, 0, 1]],
  [[], [], [0, 0, 0, -1, 0, 1], [0, 0, 1, 0, -1], [], [], [], [0, 0, 1, 0, -1], [0, 0, 0, -1, 0, 1], [], [], [], [], [0, 0, -1, 0, 2, 0, -1]],
  [[0, 0, 0, 0, 0, 1], [0, 0, 0, 0, -1], [0, 0, -1, 0, 2, 0, -1], [0, 0, 0, -1, 0, 1], [0, 0, 1, 0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 1], [0, 0, 0, -1, 0, 1], [0, 0, 0, 0, 1, 0, -1], [0, 0, 0, -1, 0, 1], [0, 0, 1, 0, -1], [0, 0, 0, -1, 0, 1], [0, 0, -1, 0, 2, 0, -1], [0, 0, 0, 2, 0, -3, 0, 1]]]

/-- `den = δ³ (δ² − 1)(δ² − 2) = δ² [3] [4]`. -/
def den : IPoly := [0, 0, 0, 2, 0, -3, 0, 1]

/-- Obstruction functional `λ0`: keys `(a, b, e)` with weights in `ℤ[δ]`. -/
def lam0 : List ((Fin 14 × Fin 14 × Fin 14) × IPoly) := [
  ((0, 1, 0), [-2]),
  ((0, 3, 2), [2]),
  ((0, 3, 4), [2]),
  ((0, 11, 2), [-2]),
  ((0, 11, 4), [-2]),
  ((1, 1, 1), [1])]
/-- Quotients `W_λ0(c, x) = f · r(c, x)`. -/
def rL0 : List (List IPoly) := [
  [[], [], [], [], [], [0, -2], [], [], [], [], [], [], [], []],
  [[0, -1], [-1], [-1], [], [-1], [], [0, 1], [], [1], [], [-1], [], [-1], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []]]
def f0 : IPoly := [0, 1]
def v0 : IPoly := [-1]

/-- Obstruction functional `λ3`: keys `(a, b, e)` with weights in `ℤ[δ]`. -/
def lam3 : List ((Fin 14 × Fin 14 × Fin 14) × IPoly) := [
  ((0, 0, 0), [1]),
  ((0, 0, 13), [2]),
  ((0, 1, 0), [0, -1]),
  ((0, 5, 13), [0, -1]),
  ((1, 0, 13), [0, -1]),
  ((5, 0, 0), [0, -1]),
  ((5, 1, 0), [1])]
/-- Quotients `W_λ3(c, x) = f · r(c, x)`. -/
def rL3 : List (List IPoly) := [
  [[], [0, -1], [], [-1], [], [0, -1], [], [-1], [], [-1], [], [-1], [], [-2]],
  [[0, -1], [], [-1], [], [-1], [], [], [], [], [], [-1], [], [-1], [0, 1]],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[0, -1], [], [-1], [], [-1], [], [], [], [], [], [-1], [], [-1], [0, 1]],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []]]
def f3 : IPoly := [-1, 0, 1]
def v3 : IPoly := [0, 2]

/-- Obstruction functional `λ4`: keys `(a, b, e)` with weights in `ℤ[δ]`. -/
def lam4 : List ((Fin 14 × Fin 14 × Fin 14) × IPoly) := [
  ((3, 3, 2), [2]),
  ((3, 3, 3), [0, 1]),
  ((4, 3, 2), [0, -2]),
  ((4, 3, 4), [0, -2]),
  ((4, 3, 7), [-2]),
  ((4, 3, 9), [-2]),
  ((4, 3, 12), [0, -1]),
  ((4, 3, 13), [2]),
  ((4, 4, 2), [2]),
  ((4, 4, 4), [1]),
  ((4, 4, 10), [-1]),
  ((4, 10, 4), [-2]),
  ((4, 10, 12), [1]),
  ((9, 3, 2), [2]),
  ((9, 3, 3), [0, 2]),
  ((9, 3, 4), [2]),
  ((9, 4, 2), [0, -1]),
  ((9, 4, 3), [-2]),
  ((9, 9, 4), [-2]),
  ((9, 9, 9), [0, -1]),
  ((9, 10, 4), [0, 2]),
  ((9, 10, 12), [0, -1]),
  ((10, 3, 2), [0, -1]),
  ((10, 4, 2), [1]),
  ((10, 10, 2), [-2]),
  ((10, 10, 4), [-1]),
  ((10, 10, 10), [1])]
/-- Quotients `W_λ4(c, x) = f · r(c, x)`. -/
def rL4 : List (List IPoly) := [
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [-1], [], [-1], [], [], [], [1], [], [-1], [], [], []],
  [[], [], [], [-2], [], [], [], [-2], [], [-2], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [-1], [], [], [], [1], [], [-1], [], [-1], []],
  [[], [], [], [2], [], [], [], [-1], [], [], [], [-1], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [[], [], [], [], [], [], [], [], [], [], [], [], [], []]]
def f4 : IPoly := [-2, 0, 1]
def v4 : IPoly := [4]

/-- Table lookup. -/
def tab (i j : Fin 14) : Fin 14 × ℕ := (tabL.getD i []).getD j (0, 0)

/-- Numerator lookup. -/
def Q (i j : Fin 14) : IPoly := (QL.getD i []).getD j []

theorem comp_s : ∀ i j : Fin 14, (s i).comp (s j) = some (s (tab i j).1, (tab i j).2) := by
  decide

theorem s_inj : ∀ i j : Fin 14, s i = s j → i = j := by decide

theorem s_surj : ∀ a : TLDiagram 4 4, ∃ i, s i = a := by decide

theorem s_id : ∀ i : Fin 14, s i = TLDiagram.id 4 ↔ i = 13 := by decide

theorem sum4 {K : Type*} [AddCommMonoid K] (F : TLDiagram 4 4 → K) :
    ∑ c, F c = ∑ i : Fin 14, F (s i) :=
  (Fintype.sum_bijective s ⟨fun i j h => s_inj i j h, s_surj⟩ _ _ fun _ => rfl).symm


/-- Polynomial coefficient of `s k` in `s i ∘ s j`. -/
def pc (i j k : Fin 14) : IPoly := if (tab i j).1 = k then pmon (tab i j).2 else []

theorem chk_one : ∀ t : Fin 14,
    pzero (psub (fsum 14 fun c => fsum 14 fun d => pmul (Q c d) (pc c d t))
      (if t = 13 then den else [])) = true := by
  decide +kernel

theorem chk_sep : ∀ b u v : Fin 14,
    pzero (psub (fsum 14 fun c => pmul (Q c v) (pc b c u))
      (fsum 14 fun d => pmul (Q u d) (pc d b v))) = true := by
  decide +kernel


section Ring

variable {K : Type*} [CommRing K] (δ : K)

theorem coef_s (i j k : Fin 14) : coef δ (s i) (s j) (s k) = pe δ (pc i j k) := by
  rw [coef, comp_s, pc]
  by_cases h : (tab i j).1 = k
  · simp [h, pe_pmon]
  · have : s (tab i j).1 ≠ s k := fun e => h (s_inj _ _ e)
    simp [h, this]

/-- Inverse of `s`. -/
def idx (a : TLDiagram 4 4) : Fin 14 :=
  ((List.finRange 14).find? fun i => s i = a).getD 0

theorem s_idx : ∀ a : TLDiagram 4 4, s (idx a) = a := by decide

theorem idx_s : ∀ i : Fin 14, idx (s i) = i := by decide

/-- `den` evaluates to `δ² [3] [4]`. -/
theorem pe_den : pe δ den = δ ^ 2 * ((δ ^ 2 - 1) * (δ ^ 3 - 2 * δ)) := by
  simp [den]; ring

/-- **Four strands: a separability idempotent when `[3] [4]` is a unit.** -/
noncomputable def tl4_sepCoord (h : IsUnit ((δ ^ 2 - 1) * (δ ^ 3 - 2 * δ))) : SepCoord δ 4 :=
  have hδ : IsUnit δ :=
    isUnit_of_mul_isUnit_left (x := δ) (y := δ ^ 2 - 2)
      (by have := isUnit_of_mul_isUnit_right h; convert this using 1; ring)
  have hd : IsUnit (pe δ den) := by rw [pe_den]; exact (hδ.pow 2).mul h
  { E := fun c d => ((hd.unit⁻¹ : Kˣ) : K) * pe δ (Q (idx c) (idx d))
    hone := fun t => by
      have hu : ((hd.unit⁻¹ : Kˣ) : K) * pe δ den = 1 := hd.val_inv_mul
      obtain ⟨k, rfl⟩ := s_surj t
      have := pe_eq_of_pzero δ _ _ (chk_one k)
      simp only [pe_fsum, pe_pmul] at this
      rw [sum4]; simp only [sum4, idx_s, coef_s, mul_assoc, ← Finset.mul_sum, this]
      by_cases hk : k = 13
      · simp [hk, idHom, (s_id 13).2 rfl, hu]
      · simp [hk, idHom, mt (s_id k).1 hk]
    hsep := fun b u v => by
      obtain ⟨i, rfl⟩ := s_surj b
      obtain ⟨j, rfl⟩ := s_surj u
      obtain ⟨k, rfl⟩ := s_surj v
      have := pe_eq_of_pzero δ _ _ (chk_sep i j k)
      simp only [pe_fsum, pe_pmul] at this
      simp only [sum4, idx_s, coef_s, mul_assoc, ← Finset.mul_sum, this] }

theorem tl4_isCoboundary_of_isUnit (h : IsUnit ((δ ^ 2 - 1) * (δ ^ 3 - 2 * δ))) :
    IsCoboundary δ 4 :=
  tl_isCoboundary_of_separable δ 4 (tl4_sepCoord δ h)

/-! ## Obstructions -/

/-- Polynomial value of `Φ_δ` at `s k` on `(s i, s j)`. -/
def pd (i j k : Fin 14) : IPoly :=
  if (tab i j).1 = k then pscale (tab i j).2 (pmon ((tab i j).2 - 1)) else []

theorem coefD_s (i j k : Fin 14) : coefD δ (s i) (s j) (s k) = pe δ (pd i j k) := by
  rw [coefD, comp_s, pd]
  by_cases h : (tab i j).1 = k
  · simp [h, pe_pscale, pe_pmon]
  · have : s (tab i j).1 ≠ s k := fun e => h (s_inj _ _ e)
    simp [h, this]

/-- Coefficient of `P(s c, s x)` in the coboundary equation at `(s a, s b, s e)`. -/
def Mk (k : Fin 14 × Fin 14 × Fin 14) (c x : Fin 14) : IPoly :=
  padd (padd (if c = k.2.1 then pc k.1 x k.2.2 else [])
    (pscale (-1) (if x = k.2.2 then pc k.1 k.2.1 c else []))) (if c = k.1 then pc x k.2.1 k.2.2 else [])

theorem Lp_s (P : TLDiagram 4 4 → TLDiagram 4 4 → K) (k : Fin 14 × Fin 14 × Fin 14) :
    Lp δ P (s k.1) (s k.2.1) (s k.2.2) = ∑ c, ∑ x, P (s c) (s x) * pe δ (Mk k c x) := by
  simp only [Lp, sum4, coef_s, Mk, pe_padd, pe_pscale, apply_ite (pe δ), pe_nil, mul_add,
    Finset.sum_add_distrib, mul_ite, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]
  push_cast
  have e1 : ∀ (b : Fin 14) (F : Fin 14 → Fin 14 → K),
      (∑ c, ∑ x, if c = b then F c x else 0) = ∑ x, F b x := by
    intro b F
    rw [Finset.sum_eq_single b (fun c _ hc => by simp [hc]) (by simp)]
    simp
  rw [e1, e1]
  simp only [neg_one_mul, mul_neg, Finset.sum_neg_distrib]
  have hc : ∑ x, pe δ (pc k.1 k.2.1 x) * P (s x) (s k.2.2) =
      ∑ x, P (s x) (s k.2.2) * pe δ (pc k.1 k.2.1 x) :=
    Finset.sum_congr rfl fun _ _ => mul_comm _ _
  rw [hc]
  ring

/-- The functional applied to the coefficient columns. -/
def Wl (lam : List ((Fin 14 × Fin 14 × Fin 14) × IPoly)) (c x : Fin 14) : IPoly :=
  lam.foldr (fun p acc => padd (pmul p.2 (Mk p.1 c x)) acc) []

/-- The functional applied to `Φ_δ`. -/
def Vl (lam : List ((Fin 14 × Fin 14 × Fin 14) × IPoly)) : IPoly :=
  lam.foldr (fun p acc => padd (pmul p.2 (pd p.1.1 p.1.2.1 p.1.2.2)) acc) []

/-- Lookup in a table of polynomials. -/
def look (L : List (List IPoly)) (c x : Fin 14) : IPoly := (L.getD c []).getD x []

/-- **Obstruction.** If a functional `λ` sends every coboundary column to `f · r` and sends
`Φ_δ` to `v`, then a coboundary forces `v ∈ (f)`. -/
theorem obstruction (lam : List ((Fin 14 × Fin 14 × Fin 14) × IPoly)) (f v : IPoly)
    (rL : List (List IPoly))
    (hW : ∀ c x : Fin 14, pzero (psub (Wl lam c x) (pmul f (look rL c x))) = true)
    (hv : pzero (psub (Vl lam) v) = true) (h : IsCoboundary δ 4) :
    ∃ y : K, pe δ v = pe δ f * y := by
  obtain ⟨P, hP⟩ := (isCoboundary_iff δ 4).1 h
  have key : ∀ l : List ((Fin 14 × Fin 14 × Fin 14) × IPoly),
      pe δ (Vl l) = ∑ c, ∑ x, P (s c) (s x) * pe δ (Wl l c x) := by
    intro l
    induction l with
    | nil => simp [Vl, Wl]
    | cons p l ih =>
      simp only [Vl, Wl, List.foldr_cons] at ih ⊢
      rw [pe_padd, pe_pmul, ih, ← coefD_s, ← hP, Lp_s]
      simp only [pe_padd, pe_pmul, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  refine ⟨∑ c, ∑ x, P (s c) (s x) * pe δ (look rL c x), ?_⟩
  rw [← pe_eq_of_pzero δ _ _ hv, key]
  simp only [fun c x => pe_eq_of_pzero δ _ _ (hW c x), pe_pmul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem chk_W0 : ∀ c x : Fin 14, pzero (psub (Wl lam0 c x) (pmul f0 (look rL0 c x))) = true := by
  decide +kernel
theorem chk_W3 : ∀ c x : Fin 14, pzero (psub (Wl lam3 c x) (pmul f3 (look rL3 c x))) = true := by
  decide +kernel
theorem chk_W4 : ∀ c x : Fin 14, pzero (psub (Wl lam4 c x) (pmul f4 (look rL4 c x))) = true := by
  decide +kernel
theorem chk_v0 : pzero (psub (Vl lam0) v0) = true := by decide +kernel
theorem chk_v3 : pzero (psub (Vl lam3) v3) = true := by decide +kernel
theorem chk_v4 : pzero (psub (Vl lam4) v4) = true := by decide +kernel

/-- A coboundary forces `δ` to be a unit (functional `λ0`, value `−1`, factor `δ`). -/
theorem isUnit_of_isCoboundary (h : IsCoboundary δ 4) : IsUnit δ := by
  obtain ⟨y, hy⟩ := obstruction δ lam0 f0 v0 rL0 chk_W0 chk_v0 h
  simp [f0, v0] at hy
  exact IsUnit.of_mul_eq_one (a := δ) (-y) (by linear_combination hy)

/-- A coboundary forces `2δ ∈ ([3])` (functional `λ3`). -/
theorem two_mul_mem_of_isCoboundary (h : IsCoboundary δ 4) :
    ∃ y : K, 2 * δ = (δ ^ 2 - 1) * y := by
  obtain ⟨y, hy⟩ := obstruction δ lam3 f3 v3 rL3 chk_W3 chk_v3 h
  simp [f3, v3] at hy
  exact ⟨y, by linear_combination hy⟩

/-- A coboundary forces `4 ∈ (δ² − 2)` (functional `λ4`). -/
theorem four_mem_of_isCoboundary (h : IsCoboundary δ 4) :
    ∃ y : K, 4 = (δ ^ 2 - 2) * y := by
  obtain ⟨y, hy⟩ := obstruction δ lam4 f4 v4 rL4 chk_W4 chk_v4 h
  simp [f4, v4] at hy
  exact ⟨y, by linear_combination hy⟩

/-- **Four strands, `2` a unit: `Φ_δ` is a coboundary iff `[3] [4]` is a unit.** -/
theorem tl4_isCoboundary_iff (h2 : IsUnit (2 : K)) :
    IsCoboundary δ 4 ↔ IsUnit ((δ ^ 2 - 1) * (δ ^ 3 - 2 * δ)) := by
  refine ⟨fun h => ?_, tl4_isCoboundary_of_isUnit δ⟩
  have hδ := isUnit_of_isCoboundary δ h
  obtain ⟨y3, hy3⟩ := two_mul_mem_of_isCoboundary δ h
  obtain ⟨y4, hy4⟩ := four_mem_of_isCoboundary δ h
  have h3 : IsUnit (δ ^ 2 - 1) := isUnit_of_mul_isUnit_left (y := y3) (hy3 ▸ h2.mul hδ)
  have h4u : IsUnit (4 : K) := by
    have := h2.mul h2
    rwa [show (2 : K) * 2 = 4 by norm_num] at this
  have h4' : IsUnit (δ ^ 2 - 2) := isUnit_of_mul_isUnit_left (y := y4) (hy4 ▸ h4u)
  exact h3.mul (by convert hδ.mul h4' using 1; ring)

/-- **Four strands, `2` a unit: separable ⟺ `Φ_δ` a coboundary ⟺ `[3] [4]` a unit.** -/
theorem tl4_separable_iff (h2 : IsUnit (2 : K)) :
    Nonempty (SepCoord δ 4) ↔ IsUnit ((δ ^ 2 - 1) * (δ ^ 3 - 2 * δ)) :=
  ⟨fun ⟨S⟩ => (tl4_isCoboundary_iff δ h2).1 (tl_isCoboundary_of_separable δ 4 S),
    fun h => ⟨tl4_sepCoord δ h⟩⟩

end Ring

end QOU.HeckeTemperleyLieb.TLFourStrandSeparable
