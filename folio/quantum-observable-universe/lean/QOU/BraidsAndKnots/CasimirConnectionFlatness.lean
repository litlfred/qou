/-
Copyright (c) 2026 Leitner. All rights reserved.
Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Data.Matrix.Basis

/-!
# Holonomy relations of the Casimir connection in type A

The Casimir connection of `𝔤𝔩_n` on the complement of the root hyperplanes is
`∇ = d − h Σ_{α > 0} (dα / α) K_α`, where for the positive root `α = ε_i − ε_j`
the coefficient is `K_α = x_{ij} x_{ji} + x_{ji} x_{ij}`, with `x_{ij}` the image
of the matrix unit `E_{ij}`. By Kohno's lemma the connection is flat once the
coefficients satisfy, for every rank-two root subsystem `Ψ` and every `α ∈ Ψ`,
`[K_α, Σ_{β ∈ Ψ} K_β] = 0` [kohno1987] (for general root systems this form is due to
Millson and Toledano Laredo, not yet in the bibliography). In type A
there are two kinds of rank-two subsystem:

* `A₁ × A₁`, the roots `ε_i − ε_j` and `ε_k − ε_l` with `{i,j} ∩ {k,l} = ∅`;
  the relation is `[K_{ij}, K_{kl}] = 0` (`casimirK_commute_of_disjoint`);
* `A₂`, the roots `ε_i − ε_j`, `ε_j − ε_k`, `ε_i − ε_k` for distinct `i, j, k`;
  the relation is `[K_{ij}, K_{ij} + K_{jk} + K_{ik}] = 0` (`casimirK_commute_A2`).

These are the algebraic half of flatness. They are proved here in any
associative ring `A` containing elements `x i j` that satisfy the `𝔤𝔩_n`
commutation relations `[x_{ij}, x_{kl}] = δ_{jk} x_{il} − δ_{li} x_{kj}`, and
the relations hold in particular in `U(𝔤𝔩_n)` (`ugl_relations`).

The proof of the `A₂` relation: `K_{ij} + K_{jk} + K_{ik}` is the Casimir of the
copy of `𝔤𝔩_3` on the indices `{i, j, k}` minus its diagonal part
`x_{ii}² + x_{jj}² + x_{kk}²`; the Casimir commutes with `x_{ij}` and `x_{ji}`
(`casimir_commute`), and `K_{ij}` has weight zero, so it commutes with each
`x_{mm}` (`diag_commute_casimirK`).

What is not here: the one-form half of Kohno's lemma (the Arnold relations
among the `dα / α`), the connection itself, and its monodromy. Bean `qou-t3cm`.
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset

variable {ι : Type*} [DecidableEq ι] {A : Type*} [Ring A]

/-- Elements `x i j` of a ring satisfying the `𝔤𝔩` commutation relations
`x_{ij} x_{kl} − x_{kl} x_{ij} = δ_{jk} x_{il} − δ_{li} x_{kj}`. -/
def GLRelations (x : ι → ι → A) : Prop :=
  ∀ i j k l, x i j * x k l - x k l * x i j =
    (if j = k then x i l else 0) - (if l = i then x k j else 0)

/-- The Casimir connection coefficient `K_{ij} = x_{ij} x_{ji} + x_{ji} x_{ij}`. -/
def casimirK (x : ι → ι → A) (i j : ι) : A := x i j * x j i + x j i * x i j

/-- The Casimir of the `𝔤𝔩` on the index set `s`: `Σ_{a, b ∈ s} x_{ab} x_{ba}`. -/
def casimir (x : ι → ι → A) (s : Finset ι) : A := ∑ a ∈ s, ∑ b ∈ s, x a b * x b a

private lemma comm_mul (a b y : A) :
    a * b * y - y * (a * b) = a * (b * y - y * b) + (a * y - y * a) * b := by
  noncomm_ring

/-- The Casimir of `𝔤𝔩_s` commutes with every `x_{kl}`, `k, l ∈ s`. -/
theorem casimir_commute {x : ι → ι → A} (hx : GLRelations x) {s : Finset ι}
    {k l : ι} (hk : k ∈ s) (hl : l ∈ s) : Commute (casimir x s) (x k l) := by
  rw [Commute, SemiconjBy, ← sub_eq_zero, casimir, Finset.sum_mul, Finset.mul_sum]
  simp_rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib, comm_mul]
  have h1 : ∀ a b, x b a * x k l - x k l * x b a =
      (if a = k then x b l else 0) - (if l = b then x k a else 0) := fun a b => hx b a k l
  simp only [← neg_sub (x k l * _) (_ * x k l)]
  simp only [neg_sub, h1, mul_sub, sub_mul, mul_ite, ite_mul, mul_zero, zero_mul,
    Finset.sum_add_distrib, Finset.sum_sub_distrib]
  simp only [Finset.sum_ite_eq', Finset.sum_ite_eq, hk, hl, if_true, Finset.sum_ite_irrel,
    Finset.sum_const_zero]
  abel

/-- `x_{mm}` commutes with `x_{ij} x_{ji}` for `i ≠ j`: that product has weight zero. -/
theorem diag_commute_prod {x : ι → ι → A} (hx : GLRelations x) (m : ι) {i j : ι}
    (hij : i ≠ j) : Commute (x m m) (x i j * x j i) := by
  rw [Commute, SemiconjBy, ← sub_eq_zero]
  have e : x m m * (x i j * x j i) - x i j * x j i * x m m =
      (x m m * x i j - x i j * x m m) * x j i + x i j * (x m m * x j i - x j i * x m m) := by
    noncomm_ring
  rw [e, hx m m i j, hx m m j i]
  by_cases hmi : m = i
  · subst hmi
    simp [hij, Ne.symm hij]
  · by_cases hmj : m = j
    · subst hmj
      simp [hmi, Ne.symm hmi]
    · simp [hmi, hmj, Ne.symm hmi, Ne.symm hmj]

/-- `x_{mm}` commutes with `K_{ij}` for `i ≠ j`. -/
theorem diag_commute_casimirK {x : ι → ι → A} (hx : GLRelations x) (m : ι) {i j : ι}
    (hij : i ≠ j) : Commute (x m m) (casimirK x i j) :=
  (diag_commute_prod hx m hij).add_right (diag_commute_prod hx m (Ne.symm hij))

/-- `x_{ij}` and `x_{kl}` commute when `j ≠ k` and `l ≠ i`. -/
theorem commute_of_ne {x : ι → ι → A} (hx : GLRelations x) {i j k l : ι}
    (hjk : j ≠ k) (hli : l ≠ i) : Commute (x i j) (x k l) := by
  rw [Commute, SemiconjBy, ← sub_eq_zero, hx i j k l]
  simp [hjk, hli]

/-- The `A₁ × A₁` holonomy relation: `[K_{ij}, K_{kl}] = 0` when `{i, j}` and
`{k, l}` are disjoint. -/
theorem casimirK_commute_of_disjoint {x : ι → ι → A} (hx : GLRelations x) {i j k l : ι}
    (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
    Commute (casimirK x i j) (casimirK x k l) := by
  have c1 : ∀ {a b : ι}, a ≠ k → a ≠ l → b ≠ k → b ≠ l →
      Commute (x a b) (casimirK x k l) := by
    intro a b hak hal hbk hbl
    exact ((commute_of_ne hx hbk (Ne.symm hal)).mul_right
        (commute_of_ne hx hbl (Ne.symm hak))).add_right
      ((commute_of_ne hx hbl (Ne.symm hak)).mul_right
        (commute_of_ne hx hbk (Ne.symm hal)))
  exact ((c1 hik hil hjk hjl).mul_left (c1 hjk hjl hik hil)).add_left
    ((c1 hjk hjl hik hil).mul_left (c1 hik hil hjk hjl))

/-- On three distinct indices the Casimir of `𝔤𝔩_3` is its diagonal part plus the
three `K`'s. -/
theorem casimir_three {x : ι → ι → A} {i j k : ι} (hij : i ≠ j) (hik : i ≠ k)
    (hjk : j ≠ k) :
    casimir x {i, j, k} = (x i i * x i i + x j j * x j j + x k k * x k k) +
      (casimirK x i j + casimirK x j k + casimirK x i k) := by
  simp only [casimir, casimirK, Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton,
    hij, hik, hjk, or_self, not_false_eq_true, Finset.sum_singleton]
  abel

/-- The `A₂` holonomy relation: `[K_{ij}, K_{ij} + K_{jk} + K_{ik}] = 0` for distinct
`i, j, k`. -/
theorem casimirK_commute_A2 {x : ι → ι → A} (hx : GLRelations x) {i j k : ι}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    Commute (casimirK x i j) (casimirK x i j + casimirK x j k + casimirK x i k) := by
  have hsum : casimirK x i j + casimirK x j k + casimirK x i k =
      casimir x {i, j, k} - (x i i * x i i + x j j * x j j + x k k * x k k) := by
    rw [casimir_three hij hik hjk]; abel
  have mi : i ∈ ({i, j, k} : Finset ι) := by simp
  have mj : j ∈ ({i, j, k} : Finset ι) := by simp
  have cC : ∀ {a b : ι}, a ∈ ({i, j, k} : Finset ι) → b ∈ ({i, j, k} : Finset ι) →
      Commute (x a b) (casimir x {i, j, k}) := fun ha hb =>
    (casimir_commute hx ha hb).symm
  have hK : Commute (casimirK x i j) (casimir x {i, j, k}) :=
    ((cC mi mj).mul_left (cC mj mi)).add_left ((cC mj mi).mul_left (cC mi mj))
  have hD : Commute (casimirK x i j) (x i i * x i i + x j j * x j j + x k k * x k k) := by
    have d : ∀ m, Commute (casimirK x i j) (x m m * x m m) := fun m =>
      ((diag_commute_casimirK hx m hij).symm.mul_right (diag_commute_casimirK hx m hij).symm)
    exact ((d i).add_right (d j)).add_right (d k)
  rw [hsum]
  exact hK.sub_right hD

/-! ### The relations hold in `U(𝔤𝔩_n)` -/

section Enveloping

variable (R : Type*) [CommRing R] (n : Type*) [Fintype n] [DecidableEq n]

/-- The images of the matrix units in the universal enveloping algebra of `𝔤𝔩_n`. -/
noncomputable def uglUnit (i j : n) : UniversalEnvelopingAlgebra R (Matrix n n R) :=
  UniversalEnvelopingAlgebra.ι R (Matrix.single i j (1 : R))

/-- The matrix units satisfy the `𝔤𝔩` relations in `U(𝔤𝔩_n)`, so the holonomy
relations above hold there. -/
theorem ugl_relations : GLRelations (uglUnit R n) := by
  intro i j k l
  have hb : uglUnit R n i j * uglUnit R n k l - uglUnit R n k l * uglUnit R n i j =
      UniversalEnvelopingAlgebra.ι R
        ⁅Matrix.single i j (1 : R), Matrix.single k l (1 : R)⁆ := by
    rw [LieHom.map_lie, Ring.lie_def]; rfl
  rw [hb, Ring.lie_def]
  by_cases hjk : j = k
  · subst hjk
    by_cases hli : l = i
    · subst hli
      simp [uglUnit, Matrix.single_mul_single_same]
    · simp [uglUnit, Matrix.single_mul_single_same, hli]
  · by_cases hli : l = i
    · subst hli
      simp [uglUnit, Matrix.single_mul_single_same, hjk]
    · simp [hjk, hli]

end Enveloping

end QOU.BraidsAndKnots.CasimirFlatness
