/-
Copyright (c) 2026 Leitner. All rights reserved.
Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NoncommRing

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
the relations hold in particular in `U(𝔤𝔩_n)` (`ugl_relations`, in
`CasimirConnectionFlatnessUgl`, kept apart so this file stays ring-first).

The proof of the `A₂` relation: `K_{ij} + K_{jk} + K_{ik}` is the Casimir of the
copy of `𝔤𝔩_3` on the indices `{i, j, k}` minus its diagonal part
`x_{ii}² + x_{jj}² + x_{kk}²`; the Casimir commutes with `x_{ij}` and `x_{ji}`
(`casimir_commute`), and `K_{ij}` has weight zero, so it commutes with each
`x_{mm}` (`diag_commute_casimirK`).

On three strands the two halves are put together: `omega_sq_eq_zero` derives
`Ω ∧ Ω = 0` from the Arnold relation and the `A₂` relations, and
`CasimirConnectionFlatnessUgl.casimirOmega_sq_eq_zero` realises it pointwise in
`Λ(R³) ⊗ U(𝔤𝔩₃)`.

What is not here: `dω_{ij} = 0`, the assembly for `n > 3` strands, the connection as an
object over configuration space, and its monodromy (Toledano Laredo's theorem). Bean `qou-t3cm`.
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

omit [DecidableEq ι] in
/-- `K_{ij} = K_{ji}`. -/
theorem casimirK_symm (x : ι → ι → A) (i j : ι) : casimirK x i j = casimirK x j i :=
  add_comm _ _

/-! ### Kohno's lemma on three strands

Write the connection one-form on three strands as `Ω = ω₁₂ K₁₂ + ω₂₃ K₂₃ + ω₁₃ K₁₃`,
with the one-forms `ω` and the coefficients `K` in one ring, each `ω` commuting with each
`K`. If the `ω` anticommute, square to zero and satisfy the Arnold relation
`ω₁₂ ω₂₃ + ω₂₃ ω₃₁ + ω₃₁ ω₁₂ = 0`, then the `A₂` holonomy relations give `Ω ∧ Ω = 0`.
Since each `ω = d log(z_i − z_j)` is closed, this is the flatness of `d − h Ω`. -/

private theorem swap_mid {x y a b : A} (h : Commute a y) : x * a * (y * b) = x * y * (a * b) := by
  rw [mul_assoc, ← mul_assoc a, h.eq]; noncomm_ring

/-- **Kohno's lemma, three strands.** -/
theorem omega_sq_eq_zero {p q r K₁₂ K₂₃ K₁₃ : A}
    (hp : p * p = 0) (hq : q * q = 0) (hr : r * r = 0)
    (hpq : q * p = -(p * q)) (hpr : r * p = -(p * r)) (hqr : r * q = -(q * r))
    (harnold : p * q + q * r + r * p = 0)
    (c₁p : Commute K₁₂ p) (c₁q : Commute K₁₂ q) (c₁r : Commute K₁₂ r)
    (c₂p : Commute K₂₃ p) (c₂q : Commute K₂₃ q) (c₂r : Commute K₂₃ r)
    (c₃p : Commute K₁₃ p) (c₃q : Commute K₁₃ q) (c₃r : Commute K₁₃ r)
    (h₁ : Commute K₁₂ (K₁₂ + K₂₃ + K₁₃)) (h₂ : Commute K₂₃ (K₁₂ + K₂₃ + K₁₃)) :
    (p * K₁₂ + q * K₂₃ + r * K₁₃) * (p * K₁₂ + q * K₂₃ + r * K₁₃) = 0 := by
  have e : (p * K₁₂ + q * K₂₃ + r * K₁₃) * (p * K₁₂ + q * K₂₃ + r * K₁₃) =
      p * K₁₂ * (p * K₁₂) + p * K₁₂ * (q * K₂₃) + p * K₁₂ * (r * K₁₃) +
      q * K₂₃ * (p * K₁₂) + q * K₂₃ * (q * K₂₃) + q * K₂₃ * (r * K₁₃) +
      r * K₁₃ * (p * K₁₂) + r * K₁₃ * (q * K₂₃) + r * K₁₃ * (r * K₁₃) := by noncomm_ring
  rw [e, swap_mid c₁p, swap_mid c₁q, swap_mid c₁r, swap_mid c₂p, swap_mid c₂q, swap_mid c₂r,
    swap_mid c₃p, swap_mid c₃q, swap_mid c₃r, hp, hq, hr, hpq, hpr, hqr]
  have hqr' : q * r = p * r - p * q := by
    have := harnold; rw [hpr] at this
    rw [← sub_eq_zero, ← this]; noncomm_ring
  rw [hqr']
  have h₁' : K₁₂ * K₂₃ - K₂₃ * K₁₂ = -(K₁₂ * K₁₃ - K₁₃ * K₁₂) := by
    have := h₁.eq; rw [← sub_eq_zero] at this ⊢; rw [← this]; noncomm_ring
  have h₂' : K₂₃ * K₁₃ - K₁₃ * K₂₃ = K₁₂ * K₂₃ - K₂₃ * K₁₂ := by
    have := h₂.eq; rw [← sub_eq_zero] at this ⊢; rw [← this]; noncomm_ring
  have key : p * q * (K₁₂ * K₂₃ - K₂₃ * K₁₂) + p * r * (K₁₂ * K₁₃ - K₁₃ * K₁₂) +
      (p * r - p * q) * (K₂₃ * K₁₃ - K₁₃ * K₂₃) = 0 := by
    rw [h₂', h₁']; noncomm_ring
  calc _ = p * q * (K₁₂ * K₂₃ - K₂₃ * K₁₂) + p * r * (K₁₂ * K₁₃ - K₁₃ * K₁₂) +
        (p * r - p * q) * (K₂₃ * K₁₃ - K₁₃ * K₂₃) := by noncomm_ring
    _ = 0 := key

end QOU.BraidsAndKnots.CasimirFlatness
