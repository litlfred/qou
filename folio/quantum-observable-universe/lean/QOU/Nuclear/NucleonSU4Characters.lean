/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# Nucleon-level SU(4) characters: s-shell, p-shell, Casimir, branching, and what edge classes cannot carry

Companion of `docs/audits/2026-12-05-nucleon-su4-characters-proved.md`. Core Lean only, no Mathlib,
no `sorry` (`#print axioms`: the finite `decide +kernel` results use no axiom; the polynomial and
Bool-free ones use only `propext`, `Classical.choice`, `Quot.sound`), no measured value. Everything is a
finite exact computation or a polynomial identity over `Int`.

## What is proved

1. **Casimir and content.** For a Young shape with at most four rows `λ = (a,b,c,d)` and `n = |λ|`,
   `casimir4x λ = 4·C₂(λ)` with `C₂ = Σ λᵢ² + Σ λᵢ(5 − 2i) − n²/4` (Racah 1943). It equals
   `8·content(λ) + 16 n − n²`, where `content` is the sum of `col − row` over the cells
   (`casimir4x_eq_content`, for every shape). The content sum is the eigenvalue of the class sum
   of all transpositions of `S_n` on the block `λ` (Frobenius; Jucys 1966; Murphy 1981; proved in
   `GelfandZetlinTrace.sum_jucysMurphy_acts`). So the Casimir is twice the central character of the *pair-exchange* class.
2. **Most symmetric shape.** Rows `(a+u, a+v, a−v, a−u)` have `4 C₂ = 4(S² + T² + 2S + 4T)` with
   `S = u − v`, `T = u + v` (`casimir4x_symmetric_shape`).
3. **s-shell.** The Pauli-allowed shapes of four nucleons in one orbital are the columns `[1^k]`,
   `k = 0..4`: dimensions `1,4,6,4,1`, `4 C₂ = 5k(4−k)`, and the branching to
   `SU(2)_S × SU(2)_T` is the Wigner table (`sShell_*`). The Kostant–Dirac table of PR 12066 is the
   same list.
4. **p-shell.** The Pauli-allowed orbital shapes of `m` nucleons in the three `p` orbitals are the
   `35` shapes in a `3 × 4` box; the spin-isospin shape is the conjugate (at most four rows, three
   columns). Howe duality is checked exactly: `Σ_{|α| = m} dim SU(3)(α) · dim SU(4)(α') = C(12, m)`
   for every `m = 0..12`, total `4096` (`pShell_howe`, `pShell_total`).
5. **Branching.** For every one of the `35` p-shell spin-isospin shapes and the five s-shell shapes,
   the `SU(4) ↓ SU(2)_S × SU(2)_T` branching (`4 = (½,½)`), computed from Gelfand–Tsetlin patterns, has
   non-negative multiplicities and reproduces the dimension (`branching_dim_sum`).
6. **Negative theorem.** Any energy that is a sum over like/unlike *pair classes* of a fixed nucleon
   number depends on `t = N − Z` only through `t²` (`pairClass_even_in_t`). It cannot satisfy
   `SU4ExtensionOfIsospinEdgeClasses` (PR 12064), whose isospin-edge energy is `κ (t² + 8t)`, unless
   `κ = 0` (`pairClass_not_su4`). The linear term needs a pair-*exchange* operator.

## Not proved

* That the class sum of transpositions acts by the content sum: proved elsewhere, in
  `QOU.BraidKnot.GelfandZetlinTrace.sum_jucysMurphy_acts`.
* That any nuclide's ground state lies in a given supermultiplet (that is dynamics, not Pauli).
* Any energy scale `κ`. Nothing is wired.
-/

namespace QOU.Nuclear.NucleonSU4

/-! ### Shapes, dimensions, Casimir, content -/

/-- A Young shape with at most four rows (weakly decreasing is not enforced in the type). -/
structure Sh4 where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq

/-- Number of cells. -/
def Sh4.size (s : Sh4) : Nat := s.a + s.b + s.c + s.d

/-- Weyl dimension of the `SU(4)` irrep (rows weakly decreasing). -/
def dim4 (s : Sh4) : Nat :=
  let l1 := s.a + 3
  let l2 := s.b + 2
  let l3 := s.c + 1
  let l4 := s.d
  ((l1 - l2) * (l1 - l3) * (l1 - l4) * (l2 - l3) * (l2 - l4) * (l3 - l4)) / 12

/-- Weyl dimension of the `SU(3)` irrep with rows `(x, y, z)`. -/
def dim3 (x y z : Nat) : Nat :=
  let l1 := x + 2
  let l2 := y + 1
  let l3 := z
  ((l1 - l2) * (l1 - l3) * (l2 - l3)) / 2

/-- `4 C₂` for `SU(4)` (Racah): `4 Σ λᵢ² + 4 Σ λᵢ (5 − 2i) − n²`, over `Int` rows. -/
def casimir4xI (a b c d : Int) : Int :=
  4 * (a * a + b * b + c * c + d * d) + 4 * (3 * a + b - c - 3 * d) - (a + b + c + d) * (a + b + c + d)

/-- `4 C₂` of a shape. -/
def casimir4x (s : Sh4) : Int := casimir4xI s.a s.b s.c s.d

/-- Sum of `col − row` over the cells of a row of length `l` in row `i` (zero-indexed). -/
def rowContent : Nat → Int → Int
  | 0, _ => 0
  | l + 1, i => rowContent l i + ((l : Int) - i)

/-- `2 · rowContent = l² − l − 2 i l`. -/
theorem rowContent_eq (l : Nat) (i : Int) :
    2 * rowContent l i = (l : Int) * l - l - 2 * i * l := by
  induction l with
  | zero => simp [rowContent]
  | succ l ih => simp only [rowContent]; push_cast; grind

/-- Content sum of a shape. -/
def content (s : Sh4) : Int :=
  rowContent s.a 0 + rowContent s.b 1 + rowContent s.c 2 + rowContent s.d 3

/-- **Casimir = twice the pair-exchange content, plus a number-only term.**
`4 C₂(λ) = 8·content(λ) + 16 n − n²`, for every shape. -/
theorem casimir4x_eq_content (s : Sh4) :
    casimir4x s = 8 * content s + 16 * (s.size : Int) - (s.size : Int) * s.size := by
  have h0 := rowContent_eq s.a 0
  have h1 := rowContent_eq s.b 1
  have h2 := rowContent_eq s.c 2
  have h3 := rowContent_eq s.d 3
  simp only [casimir4x, casimir4xI, content, Sh4.size]
  push_cast
  grind

/-- Most symmetric shape for spin `S = u − v` and isospin `T = u + v`:
`4 C₂ = 4 (S² + T² + 2S + 4T)`. -/
theorem casimir4x_symmetric_shape (a u v : Int) :
    casimir4xI (a + u) (a + v) (a - v) (a - u) =
      4 * ((u - v) * (u - v) + (u + v) * (u + v) + 2 * (u - v) + 4 * (u + v)) := by
  simp only [casimir4xI]
  grind

/-! ### s-shell: columns `[1^k]` -/

/-- The column shape `[1^k]` for `k ≤ 4`. -/
def col (k : Nat) : Sh4 :=
  ⟨if 1 ≤ k then 1 else 0, if 2 ≤ k then 1 else 0, if 3 ≤ k then 1 else 0, if 4 ≤ k then 1 else 0⟩

theorem sShell_dims : (List.range 5).map (fun k => dim4 (col k)) = [1, 4, 6, 4, 1] := by decide

/-- `4 C₂([1^k]) = 5 k (4 − k)`. -/
theorem sShell_casimir :
    (List.range 5).map (fun k => casimir4x (col k)) = [0, 15, 20, 15, 0] := by decide

/-- Affine in the pair count: `4 C₂([1^k]) = 15 k − 5 k (k−1)` (cf. `SU4CasimirIsAffineInPairCount`). -/
theorem sShell_casimir_affine : ∀ k ∈ List.range 5,
    casimir4x (col k) = 15 * (k : Int) - 5 * ((k : Int) * ((k : Int) - 1)) := by decide

/-- Content of the column `[1^k]` is minus the pair count: `−k(k−1)/2`. -/
theorem sShell_content : ∀ k ∈ List.range 5,
    2 * content (col k) = -((k : Int) * ((k : Int) - 1)) := by decide

/-! ### Branching `SU(4) ↓ SU(2)_S × SU(2)_T` by Gelfand–Tsetlin patterns -/

/-- Integers `lo, lo+1, …, hi` (empty if `hi < lo`). -/
def rng (lo hi : Nat) : List Nat := (List.range (hi + 1 - lo)).map (lo + ·)

/-- Torus weights `(2 S_z, 2 T_z)` of all basis states of the irrep, one entry per state.
The four fundamental states are `p↑, p↓, n↑, n↓` with `x₁, …, x₄` occurrences. -/
def weights (s : Sh4) : List (Int × Int) :=
  (rng s.b s.a).flatMap fun m1 =>
  (rng s.c s.b).flatMap fun m2 =>
  (rng s.d s.c).flatMap fun m3 =>
  (rng m2 m1).flatMap fun n1 =>
  (rng m3 m2).flatMap fun n2 =>
  (rng n2 n1).map fun (r0 : Nat) =>
    let r : Int := r0
    let x4 : Int := (s.size : Int) - ((m1 + m2 + m3 : Nat) : Int)
    let x3 : Int := ((m1 + m2 + m3 : Nat) : Int) - ((n1 + n2 : Nat) : Int)
    let x2 : Int := ((n1 + n2 : Nat) : Int) - r
    let x1 : Int := r
    (x1 - x2 + x3 - x4, x1 + x2 - x3 - x4)

/-- Number of states of weight `(σ, τ)`. -/
def wcount (ws : List (Int × Int)) (σ τ : Int) : Int :=
  (ws.filter fun w => w.1 == σ && w.2 == τ).length

/-- Multiplicity of the `(2S, 2T) = (σ, τ)` multiplet: the usual peel of a two-dimensional weight diagram. -/
def mult (ws : List (Int × Int)) (σ τ : Int) : Int :=
  wcount ws σ τ - wcount ws (σ + 2) τ - wcount ws σ (τ + 2) + wcount ws (σ + 2) (τ + 2)

/-- All `(2S, 2T, multiplicity)` with `0 ≤ 2S, 2T ≤ n`. -/
def branching (s : Sh4) : List (Int × Int × Int) :=
  let ws := weights s
  let n := s.size
  (List.range (n + 1)).flatMap fun (i : Nat) =>
    (List.range (n + 1)).filterMap fun (j : Nat) =>
      let m := mult ws (i : Int) (j : Int)
      if m == 0 then none else some ((i : Int), (j : Int), m)

/-- `Σ mult · (2S+1)(2T+1)`. -/
def branchDim (s : Sh4) : Int :=
  ((branching s).map fun x => x.2.2 * (x.1 + 1) * (x.2.1 + 1)).foldl (· + ·) 0

/-- All multiplicities are positive. -/
def branchPos (s : Sh4) : Bool := (branching s).all fun x => decide (0 < x.2.2)

/-- s-shell branching reproduces the Dirac/Kostant table (PR 12066): `(2S, 2T, mult)` per `k`. -/
theorem sShell_branching :
    (List.range 5).map (fun k => (branching (col k)).map fun x => (x.1, x.2.1, x.2.2)) =
      [ [(0, 0, 1)],
        [(1, 1, 1)],
        [(0, 2, 1), (2, 0, 1)],
        [(1, 1, 1)],
        [(0, 0, 1)] ] := by decide +kernel

theorem sShell_branching_dim :
    (List.range 5).all (fun k => branchDim (col k) == (dim4 (col k) : Int) && branchPos (col k)) = true := by
  decide +kernel

/-! ### p-shell: the 35 Pauli-allowed orbital shapes -/

/-- Orbital shapes `(α₁ ≥ α₂ ≥ α₃)` with `α₁ ≤ 4`: the `3 × 4` box. -/
def boxShapes : List (Nat × Nat × Nat) :=
  (List.range 5).flatMap fun a =>
    (List.range (a + 1)).flatMap fun b =>
      (List.range (b + 1)).map fun c => (a, b, c)

/-- Conjugate (spin-isospin) shape of an orbital shape in the box. -/
def conj (x : Nat × Nat × Nat) : Sh4 :=
  let cnt (j : Nat) : Nat :=
    (if j < x.1 then 1 else 0) + (if j < x.2.1 then 1 else 0) + (if j < x.2.2 then 1 else 0)
  ⟨cnt 0, cnt 1, cnt 2, cnt 3⟩

theorem box_count : boxShapes.length = 35 := by decide

/-- Binomial coefficient (Pascal recursion). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Number of box shapes with `m` cells: `1,1,2,3,4,4,5,4,4,3,2,1,1`. -/
theorem box_by_size :
    (List.range 13).map (fun m => (boxShapes.filter fun x => x.1 + x.2.1 + x.2.2 == m).length)
      = [1, 1, 2, 3, 4, 4, 5, 4, 4, 3, 2, 1, 1] := by decide

/-- **Howe duality, exactly.** The orbital `SU(3)` irrep times the spin-isospin `SU(4)` irrep, summed
over the allowed shapes of `m` nucleons in the `p` shell, is the dimension `C(12, m)` of the `m`-particle
Fock space of 12 single-nucleon states. -/
theorem pShell_howe :
    (List.range 13).all (fun m =>
      ((boxShapes.filter fun x => x.1 + x.2.1 + x.2.2 == m).map
        fun x => dim3 x.1 x.2.1 x.2.2 * dim4 (conj x)).foldl (· + ·) 0 == binom 12 m) = true := by
  decide +kernel

/-- The whole `p`-shell Fock space has dimension `2^12 = 4096`. -/
theorem pShell_total :
    (boxShapes.map fun x => dim3 x.1 x.2.1 x.2.2 * dim4 (conj x)).foldl (· + ·) 0 = 4096 := by
  decide +kernel

/-- The conjugate shape has the same number of cells and `Casimir = 2 content + …` holds on it. -/
theorem pShell_casimir_content :
    boxShapes.all (fun x =>
      casimir4x (conj x) == 8 * content (conj x) + 16 * ((conj x).size : Int)
        - ((conj x).size : Int) * (conj x).size) = true := by
  decide +kernel

/-- Content flips sign under conjugation: the orbital and spin-isospin exchange eigenvalues are opposite,
so `P^σ P^τ = − P^r` on every Pauli-allowed state. -/
def contentConj (x : Nat × Nat × Nat) : Int :=
  rowContent x.1 0 + rowContent x.2.1 1 + rowContent x.2.2 2

theorem pShell_content_opposite :
    boxShapes.all (fun x => contentConj x + content (conj x) == 0) = true := by
  decide +kernel

/-- Branching of every `p`-shell spin-isospin shape has positive multiplicities and the right dimension. -/
theorem branching_dim_sum :
    boxShapes.all (fun x => branchDim (conj x) == (dim4 (conj x) : Int) && branchPos (conj x)) = true := by
  decide +kernel

/-! ### What pair-class edge energies cannot carry -/

/-- Twice a pair-class energy for `Z` protons and `N` neutrons: like pairs weight `wl`, unlike pairs `wp`. -/
def pairClass2 (wl wp : Int) (Z N : Int) : Int :=
  wl * (Z * (Z - 1) + N * (N - 1)) + 2 * wp * Z * N

/-- At fixed `A = Z + N`, the pair-class energy depends on `t = N − Z` only through `t²`. -/
theorem pairClass_even_in_t (wl wp Z N A t : Int) (hA : A = Z + N) (ht : t = N - Z) :
    2 * pairClass2 wl wp Z N = (wl - wp) * (t * t) + (wl + wp) * (A * A) - 2 * wl * A := by
  subst hA ht
  simp only [pairClass2]
  grind

/-- The class of PR 12064, restated on `Int`-valued isospin-edge energy only (the `s = 0` slice). -/
def IsoEdgeIsSu4 (isoEdge : Nat → Int) : Prop :=
  ∃ κ : Int, ∀ t : Nat, isoEdge t = κ * ((t * t + 8 * t : Nat) : Int)

/-- A pair-class energy `α + β t²` over all even `t` is `κ (t² + 8t)` only if `κ = 0 ∧ α = 0 ∧ β = 0`. -/
theorem pairClass_not_su4_even (α β κ : Int)
    (h : ∀ t : Nat, t % 2 = 0 → α + β * ((t : Int) * t) = κ * ((t * t + 8 * t : Nat) : Int)) :
    κ = 0 ∧ α = 0 ∧ β = 0 := by
  have h0 := h 0 (by decide)
  have h2 := h 2 (by decide)
  have h4 := h 4 (by decide)
  simp at h0 h2 h4
  omega

/-- Same for all odd `t` (odd mass number). -/
theorem pairClass_not_su4_odd (α β κ : Int)
    (h : ∀ t : Nat, t % 2 = 1 → α + β * ((t : Int) * t) = κ * ((t * t + 8 * t : Nat) : Int)) :
    κ = 0 ∧ α = 0 ∧ β = 0 := by
  have h1 := h 1 (by decide)
  have h3 := h 3 (by decide)
  have h5 := h 5 (by decide)
  simp at h1 h3 h5
  omega

end QOU.Nuclear.NucleonSU4
