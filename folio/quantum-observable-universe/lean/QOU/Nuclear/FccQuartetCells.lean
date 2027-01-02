/-
Copyright (c) 2027 QOU contributors. Released under CC BY 4.0.

# The quartet count on FCC cells

The quartet cell term (`def:quartet-cell-term`) gives a nucleus `n_q` cell
energies, with `n_q = min (Z / 2) (N / 2)`. This file proves what the lattice
says about that count.

* The FCC lattice (doubled integer coordinates with even sum) is the disjoint
  union of the nearest-neighbour tetrahedra `c + offset i` over the even cubes
  `c`, and the four corners of each carry the four sublattice classes
  (`tet_isFcc`, `cubeOf_tet`, `cosetOf_tet`, `tet_cubeOf_cosetOf`).
* Every nearest-neighbour pair lies in two different classes (`coset_ne_of_nn`),
  so a nearest-neighbour cell has one site of each class.
* A placement reads the four classes as `p↑, p↓, n↑, n↓`. Each cell of the
  partition then holds a subset of the four labels (Pauli), and a complete cell
  holds all four. The number of complete cells is at most `min (Z / 2) (N / 2)`
  (`two_mul_complete_le_Z`, `two_mul_complete_le_N`, `complete_le_nq`).
* That bound is reached (`exists_placement_complete_eq_nq`).

So `n_q` is the maximum number of disjoint complete cells. That a nucleus
reaches the maximum is a separate premise, which is not proved here.
Mathlib only, no measured values.
-/
import Mathlib.Tactic

namespace QOU.Nuclear.FccQuartetCells

/-- A site of the FCC lattice in doubled coordinates: integer vector with even
coordinate sum. Nearest neighbours are at squared distance `2`. -/
def IsFcc (x : ℤ × ℤ × ℤ) : Prop := (x.1 + x.2.1 + x.2.2) % 2 = 0

/-- An even cube corner. -/
def IsCube (c : ℤ × ℤ × ℤ) : Prop := c.1 % 2 = 0 ∧ c.2.1 % 2 = 0 ∧ c.2.2 % 2 = 0

/-- The four corners of the tetrahedron attached to a cube corner. -/
def offset : Fin 4 → ℤ × ℤ × ℤ
  | 0 => (0, 0, 0)
  | 1 => (1, 1, 0)
  | 2 => (1, 0, 1)
  | 3 => (0, 1, 1)

/-- The tetrahedron of the cube `c`. -/
def tet (c : ℤ × ℤ × ℤ) (i : Fin 4) : ℤ × ℤ × ℤ := c + offset i

/-- The cube a site belongs to. -/
def cubeOf (x : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (x.1 - x.1 % 2, x.2.1 - x.2.1 % 2, x.2.2 - x.2.2 % 2)

/-- The sublattice class of a site, read from the parities of its first two
coordinates. -/
def cosetOf (x : ℤ × ℤ × ℤ) : Fin 4 :=
  if x.1 % 2 = 0 then (if x.2.1 % 2 = 0 then 0 else 3)
  else (if x.2.1 % 2 = 0 then 2 else 1)

/-- Squared distance. -/
def sqDist (x y : ℤ × ℤ × ℤ) : ℤ :=
  (x.1 - y.1) ^ 2 + (x.2.1 - y.2.1) ^ 2 + (x.2.2 - y.2.2) ^ 2

theorem tet_isFcc {c : ℤ × ℤ × ℤ} (hc : IsCube c) (i : Fin 4) : IsFcc (tet c i) := by
  obtain ⟨h1, h2, h3⟩ := hc
  fin_cases i <;> simp [tet, offset, IsFcc] <;> omega

theorem cubeOf_tet {c : ℤ × ℤ × ℤ} (hc : IsCube c) (i : Fin 4) : cubeOf (tet c i) = c := by
  obtain ⟨c1, c2, c3⟩ := c
  obtain ⟨h1, h2, h3⟩ := hc
  simp only at h1 h2 h3
  fin_cases i <;> simp [tet, offset, cubeOf, Prod.ext_iff] <;> omega

theorem cosetOf_tet {c : ℤ × ℤ × ℤ} (hc : IsCube c) (i : Fin 4) : cosetOf (tet c i) = i := by
  obtain ⟨c1, c2, c3⟩ := c
  obtain ⟨h1, h2, h3⟩ := hc
  simp only at h1 h2 h3
  fin_cases i <;> simp [tet, offset, cosetOf, Int.add_emod, h1, h2]

theorem cubeOf_isCube (x : ℤ × ℤ × ℤ) : IsCube (cubeOf x) := by
  simp only [IsCube, cubeOf]; omega

/-- Every FCC site is a corner of the tetrahedron of its own cube, at its own
class. With `cubeOf_tet` and `cosetOf_tet` this says the tetrahedra partition
the lattice. -/
theorem tet_cubeOf_cosetOf {x : ℤ × ℤ × ℤ} (hx : IsFcc x) :
    tet (cubeOf x) (cosetOf x) = x := by
  obtain ⟨x1, x2, x3⟩ := x
  simp only [IsFcc] at hx
  unfold cosetOf
  by_cases a : x1 % 2 = 0 <;> by_cases b : x2 % 2 = 0 <;>
    simp [a, b, tet, offset, cubeOf, Prod.ext_iff] <;> (try omega)

/-- The corners of one tetrahedron are pairwise nearest neighbours. -/
theorem tet_nn (c : ℤ × ℤ × ℤ) {i j : Fin 4} (h : i ≠ j) : sqDist (tet c i) (tet c j) = 2 := by
  fin_cases i <;> fin_cases j <;> simp_all [sqDist, tet, offset]

private lemma abs_le_one_of_sq {a b c : ℤ} (h : a ^ 2 + b ^ 2 + c ^ 2 = 2) :
    -1 ≤ a ∧ a ≤ 1 := by
  constructor <;> nlinarith [sq_nonneg b, sq_nonneg c, sq_nonneg (a - 1), sq_nonneg (a + 1)]

private lemma parity_of_coset_eq {x y : ℤ × ℤ × ℤ} (h : cosetOf x = cosetOf y) :
    x.1 % 2 = y.1 % 2 ∧ x.2.1 % 2 = y.2.1 % 2 := by
  unfold cosetOf at h
  rcases Int.emod_two_eq_zero_or_one x.1 with a | a <;>
  rcases Int.emod_two_eq_zero_or_one x.2.1 with b | b <;>
  rcases Int.emod_two_eq_zero_or_one y.1 with c | c <;>
  rcases Int.emod_two_eq_zero_or_one y.2.1 with d | d <;>
  simp [a, b, c, d] at h ⊢

/-- Nearest neighbours lie in different classes. -/
theorem coset_ne_of_nn {x y : ℤ × ℤ × ℤ} (h : sqDist x y = 2) : cosetOf x ≠ cosetOf y := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨y1, y2, y3⟩ := y
  simp only [sqDist] at h
  obtain ⟨a1, a2⟩ := abs_le_one_of_sq h
  have h' : (x2 - y2) ^ 2 + (x1 - y1) ^ 2 + (x3 - y3) ^ 2 = 2 := by linarith
  obtain ⟨b1, b2⟩ := abs_le_one_of_sq h'
  have h'' : (x3 - y3) ^ 2 + (x1 - y1) ^ 2 + (x2 - y2) ^ 2 = 2 := by linarith
  obtain ⟨c1, c2⟩ := abs_le_one_of_sq h''
  obtain ⟨u, hu⟩ : ∃ u, x1 - y1 = u := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, x2 - y2 = v := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, x3 - y3 = w := ⟨_, rfl⟩
  rw [hu, hv, hw] at h
  rw [hu] at a1 a2; rw [hv] at b1 b2; rw [hw] at c1 c2
  intro heq
  obtain ⟨p1, p2⟩ := parity_of_coset_eq heq
  simp only at p1 p2
  interval_cases u <;> interval_cases v <;> interval_cases w <;> norm_num at h <;> omega

/-! ## Counting complete cells

A placement is read cell by cell: each cell of the partition holds the set of
labels present (Pauli: each label at most once). Labels `0, 1` are protons,
`2, 3` neutrons. Distinct cells are distinct elements of the multiset. -/

/-- Proton labels. -/
def protons : Finset (Fin 4) := {0, 1}
/-- Neutron labels. -/
def neutrons : Finset (Fin 4) := {2, 3}

/-- Number of protons of a placement. -/
def Zof (M : Multiset (Finset (Fin 4))) : ℕ := (M.map fun s => (s ∩ protons).card).sum
/-- Number of neutrons of a placement. -/
def Nof (M : Multiset (Finset (Fin 4))) : ℕ := (M.map fun s => (s ∩ neutrons).card).sum
/-- Number of complete cells. -/
def complete (M : Multiset (Finset (Fin 4))) : ℕ := M.count Finset.univ

theorem two_mul_complete_le_Z (M : Multiset (Finset (Fin 4))) : 2 * complete M ≤ Zof M := by
  induction M using Multiset.induction_on with
  | empty => simp [complete, Zof]
  | cons s M ih =>
    simp only [complete, Zof, Multiset.map_cons, Multiset.sum_cons] at ih ⊢
    by_cases hs : s = Finset.univ
    · subst hs
      rw [Multiset.count_cons_self]
      have : (Finset.univ ∩ protons).card = 2 := by decide
      omega
    · rw [Multiset.count_cons_of_ne (Ne.symm hs)]
      omega

theorem two_mul_complete_le_N (M : Multiset (Finset (Fin 4))) : 2 * complete M ≤ Nof M := by
  induction M using Multiset.induction_on with
  | empty => simp [complete, Nof]
  | cons s M ih =>
    simp only [complete, Nof, Multiset.map_cons, Multiset.sum_cons] at ih ⊢
    by_cases hs : s = Finset.univ
    · subst hs
      rw [Multiset.count_cons_self]
      have : (Finset.univ ∩ neutrons).card = 2 := by decide
      omega
    · rw [Multiset.count_cons_of_ne (Ne.symm hs)]
      omega

/-- At most `n_q = min (Z / 2) (N / 2)` disjoint complete cells. -/
theorem complete_le_nq (M : Multiset (Finset (Fin 4))) :
    complete M ≤ min (Zof M / 2) (Nof M / 2) := by
  have h1 := two_mul_complete_le_Z M
  have h2 := two_mul_complete_le_N M
  exact le_min (by omega) (by omega)

/-- The bound is reached: for every `Z, N` some placement has exactly
`min (Z / 2) (N / 2)` complete cells (the rest of the nucleons one to a cell). -/
theorem exists_placement_complete_eq_nq (Z N : ℕ) :
    ∃ M : Multiset (Finset (Fin 4)),
      Zof M = Z ∧ Nof M = N ∧ complete M = min (Z / 2) (N / 2) := by
  set n := min (Z / 2) (N / 2)
  refine ⟨Multiset.replicate n Finset.univ + Multiset.replicate (Z - 2 * n) {0} +
    Multiset.replicate (N - 2 * n) {2}, ?_, ?_, ?_⟩
  · have a : (Finset.univ ∩ protons).card = 2 := by decide
    have b : (({0} : Finset (Fin 4)) ∩ protons).card = 1 := by decide
    have c : (({2} : Finset (Fin 4)) ∩ protons).card = 0 := by decide
    simp only [Zof, Multiset.map_add, Multiset.map_replicate, Multiset.sum_add,
      Multiset.sum_replicate, a, b, c, smul_eq_mul]
    omega
  · have a : (Finset.univ ∩ neutrons).card = 2 := by decide
    have b : (({0} : Finset (Fin 4)) ∩ neutrons).card = 0 := by decide
    have c : (({2} : Finset (Fin 4)) ∩ neutrons).card = 1 := by decide
    simp only [Nof, Multiset.map_add, Multiset.map_replicate, Multiset.sum_add,
      Multiset.sum_replicate, a, b, c, smul_eq_mul]
    omega
  · simp [complete, Multiset.count_replicate]

/-! ## The cell weight is not fixed by quartet-free data

Any cell readout of the form "a label-wise part plus `c` per complete cell" is
additive over cells and agrees, for every `c`, on every placement without a
complete cell. So no property of quartet-free placements fixes `c`; only a
premise about complete cells (the closed-cell readout) can. -/

/-- A readout: a per-cell part `f` plus weight `c` for each complete cell. -/
def readout {R : Type*} [CommRing R] (f : Finset (Fin 4) → R) (c : R)
    (M : Multiset (Finset (Fin 4))) : R :=
  (M.map f).sum + c * (complete M : R)

theorem readout_add {R : Type*} [CommRing R] (f : Finset (Fin 4) → R) (c : R)
    (M M' : Multiset (Finset (Fin 4))) :
    readout f c (M + M') = readout f c M + readout f c M' := by
  simp only [readout, complete, Multiset.map_add, Multiset.sum_add, Multiset.count_add]
  push_cast; ring

theorem readout_eq_of_no_complete {R : Type*} [CommRing R] (f : Finset (Fin 4) → R)
    (c c' : R) {M : Multiset (Finset (Fin 4))} (h : complete M = 0) :
    readout f c M = readout f c' M := by
  simp [readout, h]

theorem readout_quartet {R : Type*} [CommRing R] (f : Finset (Fin 4) → R) (c : R) :
    readout f c {Finset.univ} = f Finset.univ + c := by
  simp [readout, complete]

end QOU.Nuclear.FccQuartetCells
