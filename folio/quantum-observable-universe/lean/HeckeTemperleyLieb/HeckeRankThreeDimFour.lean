/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic

/-!
# A Hecke symmetry of rank three on a free module of rank four

Over any commutative ring `A` with an element `q`, this file builds an endomorphism `R̂` of
`W ⊗ W`, for `W = A⁴`, and proves:

* `hecke`: `R̂² = (q² − 1) R̂ + q²`, that is `(R̂ − q²)(R̂ + 1) = 0`;
* `braid`: `R̂₁₂ R̂₂₃ R̂₁₂ = R̂₂₃ R̂₁₂ R̂₂₃` on `W ⊗ W ⊗ W`;
* `ker_phi_eq`, `phi_surjective`: when `q` and `q² + 1` are units, the degree-three part of the
  quantum exterior algebra, `W⊗³ / (im(R̂₁₂ + 1) + im(R̂₂₃ + 1))`, is free of rank one. An explicit
  `R̂`-alternating 3-form `φ` has exactly these relations as its kernel, and `φ(e₃ ⊗ e₁ ⊗ e₂) = 1`.

So the Hecke rank is three while the rank of `W` is four. The construction glues a Gurevich-type
rank-two symmetry `q² + q e` on `A³`, with `e = |B⟩⟨qB⁻¹|`, `B = [[0,0,−1],[−1,0,0],[q,−q,−1]]`
(so `e² = −(q² + 1) e` and `e₁ e₂ e₁ = q² e₁`), to the rank-one symmetry `q²` on `A`, following
Majid–Markl: `R̂(eᵢ ⊗ e₃) = q e₃ ⊗ eᵢ` and `R̂(e₃ ⊗ eᵢ) = q eᵢ ⊗ e₃ + (q² − 1) e₃ ⊗ eᵢ` for `i < 3`.
All entries are polynomials in `q` with integer coefficients, so `hecke` and `braid` hold with no
hypothesis on `q`.

Vectors are finitely supported functions on index pairs or triples, and every operator is given by
its values on basis vectors. Each identity is checked one basis vector at a time; the spanning
certificates for `Λ³` were produced by exact elimination over `ℤ[q, q⁻¹, (q² + 1)⁻¹]`.
-/

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace HeckeDim4
open Finsupp
noncomputable section
variable {A : Type*} [CommRing A] (q : A)

abbrev P2 := Fin 4 × Fin 4
abbrev T3 := Fin 4 × Fin 4 × Fin 4
/-- The basis vector `e_a ⊗ e_b`. -/
abbrev p (a b : Fin 4) : P2 →₀ A := Finsupp.single (a, b) 1

/-- Row 0 of the braiding: `R̂ (e_0 ⊗ e_j)`. -/
def row0 : Fin 4 → (P2 →₀ A)
  | 0 => (q^2 : A) • p 0 0
  | 1 => (q^2 : A) • p 0 1 + (q : A) • p 0 2 + (q : A) • p 1 0 + (-q^2 : A) • p 2 0 + (q^2 : A) • p 2 1 + (q : A) • p 2 2
  | 2 => (q^2 : A) • p 0 2
  | 3 => (q : A) • p 3 0
/-- Row 1 of the braiding: `R̂ (e_1 ⊗ e_j)`. -/
def row1 : Fin 4 → (P2 →₀ A)
  | 0 => (-1 : A) • p 0 2 + (q^2 - 1 : A) • p 1 0 + (q : A) • p 2 0 + (-q : A) • p 2 1 + (-1 : A) • p 2 2
  | 1 => (q : A) • p 0 2 + (q : A) • p 1 0 + (q^2 : A) • p 1 1 + (-q^2 : A) • p 2 0 + (q^2 : A) • p 2 1 + (q : A) • p 2 2
  | 2 => (1 : A) • p 0 2 + (1 : A) • p 1 0 + (q^2 : A) • p 1 2 + (-q : A) • p 2 0 + (q : A) • p 2 1 + (1 : A) • p 2 2
  | 3 => (q : A) • p 3 1
/-- Row 2 of the braiding: `R̂ (e_2 ⊗ e_j)`. -/
def row2 : Fin 4 → (P2 →₀ A)
  | 0 => (q : A) • p 0 2 + (q : A) • p 1 0 + (q^2 : A) • p 2 1 + (q : A) • p 2 2
  | 1 => (q^2 : A) • p 2 1
  | 2 => (q^2 : A) • p 2 2
  | 3 => (q : A) • p 3 2
/-- Row 3 of the braiding: `R̂ (e_3 ⊗ e_j)`. -/
def row3 : Fin 4 → (P2 →₀ A)
  | 0 => (q : A) • p 0 3 + (q^2 - 1 : A) • p 3 0
  | 1 => (q : A) • p 1 3 + (q^2 - 1 : A) • p 3 1
  | 2 => (q : A) • p 2 3 + (q^2 - 1 : A) • p 3 2
  | 3 => (q^2 : A) • p 3 3

/-- `R̂ (e_i ⊗ e_j)`. -/
def rv : Fin 4 → Fin 4 → (P2 →₀ A)
  | 0 => row0 q | 1 => row1 q | 2 => row2 q | 3 => row3 q

/-- The braiding `R̂` on `W ⊗ W`. -/
def R : (P2 →₀ A) →ₗ[A] (P2 →₀ A) := linearCombination A (fun t => rv q t.1 t.2)
/-- `R̂ ⊗ 1` on `W ⊗ W ⊗ W`. -/
def R12 : (T3 →₀ A) →ₗ[A] (T3 →₀ A) :=
  linearCombination A (fun t => (rv q t.1 t.2.1).mapDomain (fun s => (s.1, s.2, t.2.2)))
/-- `1 ⊗ R̂` on `W ⊗ W ⊗ W`. -/
def R23 : (T3 →₀ A) →ₗ[A] (T3 →₀ A) :=
  linearCombination A (fun t => (rv q t.2.1 t.2.2).mapDomain (fun s => (t.1, s.1, s.2)))

lemma R_single (a b : Fin 4) : R q (p a b) = rv q a b := by simp [R, p]
lemma R12_single (a b c : Fin 4) : R12 q (single (a, b, c) 1) =
    (rv q a b).mapDomain (fun s => (s.1, s.2, c)) := by simp [R12]
lemma R23_single (a b c : Fin 4) : R23 q (single (a, b, c) 1) =
    (rv q b c).mapDomain (fun s => (a, s.1, s.2)) := by simp [R23]


lemma hecke_00 : R q (R q (p 0 0)) = (q ^ 2 - 1) • R q (p 0 0) + q ^ 2 • p 0 0 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_01 : R q (R q (p 0 1)) = (q ^ 2 - 1) • R q (p 0 1) + q ^ 2 • p 0 1 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_02 : R q (R q (p 0 2)) = (q ^ 2 - 1) • R q (p 0 2) + q ^ 2 • p 0 2 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_03 : R q (R q (p 0 3)) = (q ^ 2 - 1) • R q (p 0 3) + q ^ 2 • p 0 3 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_10 : R q (R q (p 1 0)) = (q ^ 2 - 1) • R q (p 1 0) + q ^ 2 • p 1 0 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_11 : R q (R q (p 1 1)) = (q ^ 2 - 1) • R q (p 1 1) + q ^ 2 • p 1 1 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_12 : R q (R q (p 1 2)) = (q ^ 2 - 1) • R q (p 1 2) + q ^ 2 • p 1 2 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_13 : R q (R q (p 1 3)) = (q ^ 2 - 1) • R q (p 1 3) + q ^ 2 • p 1 3 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_20 : R q (R q (p 2 0)) = (q ^ 2 - 1) • R q (p 2 0) + q ^ 2 • p 2 0 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_21 : R q (R q (p 2 1)) = (q ^ 2 - 1) • R q (p 2 1) + q ^ 2 • p 2 1 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_22 : R q (R q (p 2 2)) = (q ^ 2 - 1) • R q (p 2 2) + q ^ 2 • p 2 2 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_23 : R q (R q (p 2 3)) = (q ^ 2 - 1) • R q (p 2 3) + q ^ 2 • p 2 3 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_30 : R q (R q (p 3 0)) = (q ^ 2 - 1) • R q (p 3 0) + q ^ 2 • p 3 0 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_31 : R q (R q (p 3 1)) = (q ^ 2 - 1) • R q (p 3 1) + q ^ 2 • p 3 1 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_32 : R q (R q (p 3 2)) = (q ^ 2 - 1) • R q (p 3 2) + q ^ 2 • p 3 2 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma hecke_33 : R q (R q (p 3 3)) = (q ^ 2 - 1) • R q (p 3 3) + q ^ 2 • p 3 3 := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_000 : R12 q (R23 q (R12 q (single (0, 0, 0) 1))) =
    R23 q (R12 q (R23 q (single (0, 0, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_001 : R12 q (R23 q (R12 q (single (0, 0, 1) 1))) =
    R23 q (R12 q (R23 q (single (0, 0, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_002 : R12 q (R23 q (R12 q (single (0, 0, 2) 1))) =
    R23 q (R12 q (R23 q (single (0, 0, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_003 : R12 q (R23 q (R12 q (single (0, 0, 3) 1))) =
    R23 q (R12 q (R23 q (single (0, 0, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_010 : R12 q (R23 q (R12 q (single (0, 1, 0) 1))) =
    R23 q (R12 q (R23 q (single (0, 1, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_011 : R12 q (R23 q (R12 q (single (0, 1, 1) 1))) =
    R23 q (R12 q (R23 q (single (0, 1, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_012 : R12 q (R23 q (R12 q (single (0, 1, 2) 1))) =
    R23 q (R12 q (R23 q (single (0, 1, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_013 : R12 q (R23 q (R12 q (single (0, 1, 3) 1))) =
    R23 q (R12 q (R23 q (single (0, 1, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_020 : R12 q (R23 q (R12 q (single (0, 2, 0) 1))) =
    R23 q (R12 q (R23 q (single (0, 2, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_021 : R12 q (R23 q (R12 q (single (0, 2, 1) 1))) =
    R23 q (R12 q (R23 q (single (0, 2, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_022 : R12 q (R23 q (R12 q (single (0, 2, 2) 1))) =
    R23 q (R12 q (R23 q (single (0, 2, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_023 : R12 q (R23 q (R12 q (single (0, 2, 3) 1))) =
    R23 q (R12 q (R23 q (single (0, 2, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_030 : R12 q (R23 q (R12 q (single (0, 3, 0) 1))) =
    R23 q (R12 q (R23 q (single (0, 3, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_031 : R12 q (R23 q (R12 q (single (0, 3, 1) 1))) =
    R23 q (R12 q (R23 q (single (0, 3, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_032 : R12 q (R23 q (R12 q (single (0, 3, 2) 1))) =
    R23 q (R12 q (R23 q (single (0, 3, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_033 : R12 q (R23 q (R12 q (single (0, 3, 3) 1))) =
    R23 q (R12 q (R23 q (single (0, 3, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_100 : R12 q (R23 q (R12 q (single (1, 0, 0) 1))) =
    R23 q (R12 q (R23 q (single (1, 0, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_101 : R12 q (R23 q (R12 q (single (1, 0, 1) 1))) =
    R23 q (R12 q (R23 q (single (1, 0, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_102 : R12 q (R23 q (R12 q (single (1, 0, 2) 1))) =
    R23 q (R12 q (R23 q (single (1, 0, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_103 : R12 q (R23 q (R12 q (single (1, 0, 3) 1))) =
    R23 q (R12 q (R23 q (single (1, 0, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_110 : R12 q (R23 q (R12 q (single (1, 1, 0) 1))) =
    R23 q (R12 q (R23 q (single (1, 1, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_111 : R12 q (R23 q (R12 q (single (1, 1, 1) 1))) =
    R23 q (R12 q (R23 q (single (1, 1, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_112 : R12 q (R23 q (R12 q (single (1, 1, 2) 1))) =
    R23 q (R12 q (R23 q (single (1, 1, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_113 : R12 q (R23 q (R12 q (single (1, 1, 3) 1))) =
    R23 q (R12 q (R23 q (single (1, 1, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_120 : R12 q (R23 q (R12 q (single (1, 2, 0) 1))) =
    R23 q (R12 q (R23 q (single (1, 2, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_121 : R12 q (R23 q (R12 q (single (1, 2, 1) 1))) =
    R23 q (R12 q (R23 q (single (1, 2, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_122 : R12 q (R23 q (R12 q (single (1, 2, 2) 1))) =
    R23 q (R12 q (R23 q (single (1, 2, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_123 : R12 q (R23 q (R12 q (single (1, 2, 3) 1))) =
    R23 q (R12 q (R23 q (single (1, 2, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_130 : R12 q (R23 q (R12 q (single (1, 3, 0) 1))) =
    R23 q (R12 q (R23 q (single (1, 3, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_131 : R12 q (R23 q (R12 q (single (1, 3, 1) 1))) =
    R23 q (R12 q (R23 q (single (1, 3, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_132 : R12 q (R23 q (R12 q (single (1, 3, 2) 1))) =
    R23 q (R12 q (R23 q (single (1, 3, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_133 : R12 q (R23 q (R12 q (single (1, 3, 3) 1))) =
    R23 q (R12 q (R23 q (single (1, 3, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_200 : R12 q (R23 q (R12 q (single (2, 0, 0) 1))) =
    R23 q (R12 q (R23 q (single (2, 0, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_201 : R12 q (R23 q (R12 q (single (2, 0, 1) 1))) =
    R23 q (R12 q (R23 q (single (2, 0, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_202 : R12 q (R23 q (R12 q (single (2, 0, 2) 1))) =
    R23 q (R12 q (R23 q (single (2, 0, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_203 : R12 q (R23 q (R12 q (single (2, 0, 3) 1))) =
    R23 q (R12 q (R23 q (single (2, 0, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_210 : R12 q (R23 q (R12 q (single (2, 1, 0) 1))) =
    R23 q (R12 q (R23 q (single (2, 1, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_211 : R12 q (R23 q (R12 q (single (2, 1, 1) 1))) =
    R23 q (R12 q (R23 q (single (2, 1, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_212 : R12 q (R23 q (R12 q (single (2, 1, 2) 1))) =
    R23 q (R12 q (R23 q (single (2, 1, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_213 : R12 q (R23 q (R12 q (single (2, 1, 3) 1))) =
    R23 q (R12 q (R23 q (single (2, 1, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_220 : R12 q (R23 q (R12 q (single (2, 2, 0) 1))) =
    R23 q (R12 q (R23 q (single (2, 2, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_221 : R12 q (R23 q (R12 q (single (2, 2, 1) 1))) =
    R23 q (R12 q (R23 q (single (2, 2, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_222 : R12 q (R23 q (R12 q (single (2, 2, 2) 1))) =
    R23 q (R12 q (R23 q (single (2, 2, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_223 : R12 q (R23 q (R12 q (single (2, 2, 3) 1))) =
    R23 q (R12 q (R23 q (single (2, 2, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_230 : R12 q (R23 q (R12 q (single (2, 3, 0) 1))) =
    R23 q (R12 q (R23 q (single (2, 3, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_231 : R12 q (R23 q (R12 q (single (2, 3, 1) 1))) =
    R23 q (R12 q (R23 q (single (2, 3, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_232 : R12 q (R23 q (R12 q (single (2, 3, 2) 1))) =
    R23 q (R12 q (R23 q (single (2, 3, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_233 : R12 q (R23 q (R12 q (single (2, 3, 3) 1))) =
    R23 q (R12 q (R23 q (single (2, 3, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_300 : R12 q (R23 q (R12 q (single (3, 0, 0) 1))) =
    R23 q (R12 q (R23 q (single (3, 0, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_301 : R12 q (R23 q (R12 q (single (3, 0, 1) 1))) =
    R23 q (R12 q (R23 q (single (3, 0, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_302 : R12 q (R23 q (R12 q (single (3, 0, 2) 1))) =
    R23 q (R12 q (R23 q (single (3, 0, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_303 : R12 q (R23 q (R12 q (single (3, 0, 3) 1))) =
    R23 q (R12 q (R23 q (single (3, 0, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_310 : R12 q (R23 q (R12 q (single (3, 1, 0) 1))) =
    R23 q (R12 q (R23 q (single (3, 1, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_311 : R12 q (R23 q (R12 q (single (3, 1, 1) 1))) =
    R23 q (R12 q (R23 q (single (3, 1, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_312 : R12 q (R23 q (R12 q (single (3, 1, 2) 1))) =
    R23 q (R12 q (R23 q (single (3, 1, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_313 : R12 q (R23 q (R12 q (single (3, 1, 3) 1))) =
    R23 q (R12 q (R23 q (single (3, 1, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_320 : R12 q (R23 q (R12 q (single (3, 2, 0) 1))) =
    R23 q (R12 q (R23 q (single (3, 2, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_321 : R12 q (R23 q (R12 q (single (3, 2, 1) 1))) =
    R23 q (R12 q (R23 q (single (3, 2, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_322 : R12 q (R23 q (R12 q (single (3, 2, 2) 1))) =
    R23 q (R12 q (R23 q (single (3, 2, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_323 : R12 q (R23 q (R12 q (single (3, 2, 3) 1))) =
    R23 q (R12 q (R23 q (single (3, 2, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_330 : R12 q (R23 q (R12 q (single (3, 3, 0) 1))) =
    R23 q (R12 q (R23 q (single (3, 3, 0) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_331 : R12 q (R23 q (R12 q (single (3, 3, 1) 1))) =
    R23 q (R12 q (R23 q (single (3, 3, 1) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_332 : R12 q (R23 q (R12 q (single (3, 3, 2) 1))) =
    R23 q (R12 q (R23 q (single (3, 3, 2) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

lemma braid_333 : R12 q (R23 q (R12 q (single (3, 3, 3) 1))) =
    R23 q (R12 q (R23 q (single (3, 3, 3) 1))) := by
  simp only [R_single, R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    map_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, smul_add, smul_sub, Fin.isValue] <;>
  module

/-- **Hecke relation.** `R̂² = (q² − 1) R̂ + q²`, i.e. `(R̂ − q²)(R̂ + 1) = 0`. -/
theorem hecke : R q ∘ₗ R q = (q ^ 2 - 1) • R q + q ^ 2 • LinearMap.id := by
  ext ⟨i, j⟩ : 2
  change R q (R q (p i j)) = (q ^ 2 - 1) • R q (p i j) + q ^ 2 • p i j
  fin_cases i <;> fin_cases j
  exacts [hecke_00 q, hecke_01 q, hecke_02 q, hecke_03 q, hecke_10 q, hecke_11 q, hecke_12 q, hecke_13 q, hecke_20 q, hecke_21 q, hecke_22 q, hecke_23 q, hecke_30 q, hecke_31 q, hecke_32 q, hecke_33 q]

/-- **Braid relation.** `R̂₁₂ R̂₂₃ R̂₁₂ = R̂₂₃ R̂₁₂ R̂₂₃`. -/
theorem braid : R12 q ∘ₗ R23 q ∘ₗ R12 q = R23 q ∘ₗ R12 q ∘ₗ R23 q := by
  ext ⟨i, j, k⟩ : 2
  change R12 q (R23 q (R12 q (single (i, j, k) 1))) = R23 q (R12 q (R23 q (single (i, j, k) 1)))
  fin_cases i <;> fin_cases j <;> fin_cases k
  exacts [braid_000 q, braid_001 q, braid_002 q, braid_003 q, braid_010 q, braid_011 q, braid_012 q, braid_013 q, braid_020 q, braid_021 q, braid_022 q, braid_023 q, braid_030 q, braid_031 q, braid_032 q, braid_033 q, braid_100 q, braid_101 q, braid_102 q, braid_103 q, braid_110 q, braid_111 q, braid_112 q, braid_113 q, braid_120 q, braid_121 q, braid_122 q, braid_123 q, braid_130 q, braid_131 q, braid_132 q, braid_133 q, braid_200 q, braid_201 q, braid_202 q, braid_203 q, braid_210 q, braid_211 q, braid_212 q, braid_213 q, braid_220 q, braid_221 q, braid_222 q, braid_223 q, braid_230 q, braid_231 q, braid_232 q, braid_233 q, braid_300 q, braid_301 q, braid_302 q, braid_303 q, braid_310 q, braid_311 q, braid_312 q, braid_313 q, braid_320 q, braid_321 q, braid_322 q, braid_323 q, braid_330 q, braid_331 q, braid_332 q, braid_333 q]


/-! ### `Λ³` has rank one -/

/-- Coefficients of `φ` on `e_0 ⊗ e_0 ⊗ e_c`. -/
def pc00 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_0 ⊗ e_1 ⊗ e_c`. -/
def pc01 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (q^3 : A)
/-- Coefficients of `φ` on `e_0 ⊗ e_2 ⊗ e_c`. -/
def pc02 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_0 ⊗ e_3 ⊗ e_c`. -/
def pc03 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (-q^2 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
def pc0 : Fin 4 → Fin 4 → A
  | 0 => pc00 q | 1 => pc01 q | 2 => pc02 q | 3 => pc03 q
/-- Coefficients of `φ` on `e_1 ⊗ e_0 ⊗ e_c`. -/
def pc10 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (-q^2 : A)
/-- Coefficients of `φ` on `e_1 ⊗ e_1 ⊗ e_c`. -/
def pc11 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (q^3 : A)
/-- Coefficients of `φ` on `e_1 ⊗ e_2 ⊗ e_c`. -/
def pc12 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (q^2 : A)
/-- Coefficients of `φ` on `e_1 ⊗ e_3 ⊗ e_c`. -/
def pc13 (q : A) : Fin 4 → A
  | 0 => (q : A)
  | 1 => (-q^2 : A)
  | 2 => (-q : A)
  | 3 => (0 : A)
def pc1 : Fin 4 → Fin 4 → A
  | 0 => pc10 q | 1 => pc11 q | 2 => pc12 q | 3 => pc13 q
/-- Coefficients of `φ` on `e_2 ⊗ e_0 ⊗ e_c`. -/
def pc20 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (q^3 : A)
/-- Coefficients of `φ` on `e_2 ⊗ e_1 ⊗ e_c`. -/
def pc21 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_2 ⊗ e_2 ⊗ e_c`. -/
def pc22 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_2 ⊗ e_3 ⊗ e_c`. -/
def pc23 (q : A) : Fin 4 → A
  | 0 => (-q^2 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
def pc2 : Fin 4 → Fin 4 → A
  | 0 => pc20 q | 1 => pc21 q | 2 => pc22 q | 3 => pc23 q
/-- Coefficients of `φ` on `e_3 ⊗ e_0 ⊗ e_c`. -/
def pc30 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (q : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_3 ⊗ e_1 ⊗ e_c`. -/
def pc31 (q : A) : Fin 4 → A
  | 0 => (-1 : A)
  | 1 => (q : A)
  | 2 => (1 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_3 ⊗ e_2 ⊗ e_c`. -/
def pc32 (q : A) : Fin 4 → A
  | 0 => (q : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
/-- Coefficients of `φ` on `e_3 ⊗ e_3 ⊗ e_c`. -/
def pc33 (q : A) : Fin 4 → A
  | 0 => (0 : A)
  | 1 => (0 : A)
  | 2 => (0 : A)
  | 3 => (0 : A)
def pc3 : Fin 4 → Fin 4 → A
  | 0 => pc30 q | 1 => pc31 q | 2 => pc32 q | 3 => pc33 q
def pc : Fin 4 → Fin 4 → Fin 4 → A
  | 0 => pc0 q | 1 => pc1 q | 2 => pc2 q | 3 => pc3 q

/-- The `R̂`-alternating 3-form: it kills the images of `R̂₁₂ + 1` and `R̂₂₃ + 1`. -/
def phi : (T3 →₀ A) →ₗ[A] A := linearCombination A (fun t => pc q t.1 t.2.1 t.2.2)

lemma phi_000 : phi q (single (0, 0, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_001 : phi q (single (0, 0, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_002 : phi q (single (0, 0, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_003 : phi q (single (0, 0, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_010 : phi q (single (0, 1, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_011 : phi q (single (0, 1, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_012 : phi q (single (0, 1, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_013 : phi q (single (0, 1, 3) 1) = (q^3 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_020 : phi q (single (0, 2, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_021 : phi q (single (0, 2, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_022 : phi q (single (0, 2, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_023 : phi q (single (0, 2, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_030 : phi q (single (0, 3, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_031 : phi q (single (0, 3, 1) 1) = (-q^2 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_032 : phi q (single (0, 3, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_033 : phi q (single (0, 3, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_100 : phi q (single (1, 0, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_101 : phi q (single (1, 0, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_102 : phi q (single (1, 0, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_103 : phi q (single (1, 0, 3) 1) = (-q^2 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_110 : phi q (single (1, 1, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_111 : phi q (single (1, 1, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_112 : phi q (single (1, 1, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_113 : phi q (single (1, 1, 3) 1) = (q^3 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_120 : phi q (single (1, 2, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_121 : phi q (single (1, 2, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_122 : phi q (single (1, 2, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_123 : phi q (single (1, 2, 3) 1) = (q^2 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_130 : phi q (single (1, 3, 0) 1) = (q : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_131 : phi q (single (1, 3, 1) 1) = (-q^2 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_132 : phi q (single (1, 3, 2) 1) = (-q : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_133 : phi q (single (1, 3, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_200 : phi q (single (2, 0, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_201 : phi q (single (2, 0, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_202 : phi q (single (2, 0, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_203 : phi q (single (2, 0, 3) 1) = (q^3 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_210 : phi q (single (2, 1, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_211 : phi q (single (2, 1, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_212 : phi q (single (2, 1, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_213 : phi q (single (2, 1, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_220 : phi q (single (2, 2, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_221 : phi q (single (2, 2, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_222 : phi q (single (2, 2, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_223 : phi q (single (2, 2, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_230 : phi q (single (2, 3, 0) 1) = (-q^2 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_231 : phi q (single (2, 3, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_232 : phi q (single (2, 3, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_233 : phi q (single (2, 3, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_300 : phi q (single (3, 0, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_301 : phi q (single (3, 0, 1) 1) = (q : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_302 : phi q (single (3, 0, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_303 : phi q (single (3, 0, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_310 : phi q (single (3, 1, 0) 1) = (-1 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_311 : phi q (single (3, 1, 1) 1) = (q : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_312 : phi q (single (3, 1, 2) 1) = (1 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_313 : phi q (single (3, 1, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_320 : phi q (single (3, 2, 0) 1) = (q : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_321 : phi q (single (3, 2, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_322 : phi q (single (3, 2, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_323 : phi q (single (3, 2, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_330 : phi q (single (3, 3, 0) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_331 : phi q (single (3, 3, 1) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_332 : phi q (single (3, 3, 2) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_333 : phi q (single (3, 3, 3) 1) = (0 : A) := by
  simp [phi, pc, pc0, pc1, pc2, pc3, pc00, pc01, pc02, pc03, pc10, pc11, pc12, pc13, pc20, pc21, pc22, pc23, pc30, pc31, pc32, pc33]
lemma phi_R12_000 : phi q (R12 q (single (0, 0, 0) 1) + single (0, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_001 : phi q (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_002 : phi q (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_003 : phi q (R12 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_010 : phi q (R12 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_011 : phi q (R12 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_012 : phi q (R12 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_013 : phi q (R12 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_020 : phi q (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_021 : phi q (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_022 : phi q (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_023 : phi q (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_030 : phi q (R12 q (single (0, 3, 0) 1) + single (0, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_031 : phi q (R12 q (single (0, 3, 1) 1) + single (0, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_032 : phi q (R12 q (single (0, 3, 2) 1) + single (0, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_033 : phi q (R12 q (single (0, 3, 3) 1) + single (0, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_100 : phi q (R12 q (single (1, 0, 0) 1) + single (1, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_101 : phi q (R12 q (single (1, 0, 1) 1) + single (1, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_102 : phi q (R12 q (single (1, 0, 2) 1) + single (1, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_103 : phi q (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_110 : phi q (R12 q (single (1, 1, 0) 1) + single (1, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_111 : phi q (R12 q (single (1, 1, 1) 1) + single (1, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_112 : phi q (R12 q (single (1, 1, 2) 1) + single (1, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_113 : phi q (R12 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_120 : phi q (R12 q (single (1, 2, 0) 1) + single (1, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_121 : phi q (R12 q (single (1, 2, 1) 1) + single (1, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_122 : phi q (R12 q (single (1, 2, 2) 1) + single (1, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_123 : phi q (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_130 : phi q (R12 q (single (1, 3, 0) 1) + single (1, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_131 : phi q (R12 q (single (1, 3, 1) 1) + single (1, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_132 : phi q (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_133 : phi q (R12 q (single (1, 3, 3) 1) + single (1, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_200 : phi q (R12 q (single (2, 0, 0) 1) + single (2, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_201 : phi q (R12 q (single (2, 0, 1) 1) + single (2, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_202 : phi q (R12 q (single (2, 0, 2) 1) + single (2, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_203 : phi q (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_210 : phi q (R12 q (single (2, 1, 0) 1) + single (2, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_211 : phi q (R12 q (single (2, 1, 1) 1) + single (2, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_212 : phi q (R12 q (single (2, 1, 2) 1) + single (2, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_213 : phi q (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_220 : phi q (R12 q (single (2, 2, 0) 1) + single (2, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_221 : phi q (R12 q (single (2, 2, 1) 1) + single (2, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_222 : phi q (R12 q (single (2, 2, 2) 1) + single (2, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_223 : phi q (R12 q (single (2, 2, 3) 1) + single (2, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_230 : phi q (R12 q (single (2, 3, 0) 1) + single (2, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_231 : phi q (R12 q (single (2, 3, 1) 1) + single (2, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_232 : phi q (R12 q (single (2, 3, 2) 1) + single (2, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_233 : phi q (R12 q (single (2, 3, 3) 1) + single (2, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_300 : phi q (R12 q (single (3, 0, 0) 1) + single (3, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_301 : phi q (R12 q (single (3, 0, 1) 1) + single (3, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_302 : phi q (R12 q (single (3, 0, 2) 1) + single (3, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_303 : phi q (R12 q (single (3, 0, 3) 1) + single (3, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_310 : phi q (R12 q (single (3, 1, 0) 1) + single (3, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_311 : phi q (R12 q (single (3, 1, 1) 1) + single (3, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_312 : phi q (R12 q (single (3, 1, 2) 1) + single (3, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_313 : phi q (R12 q (single (3, 1, 3) 1) + single (3, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_320 : phi q (R12 q (single (3, 2, 0) 1) + single (3, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_321 : phi q (R12 q (single (3, 2, 1) 1) + single (3, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_322 : phi q (R12 q (single (3, 2, 2) 1) + single (3, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_323 : phi q (R12 q (single (3, 2, 3) 1) + single (3, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_330 : phi q (R12 q (single (3, 3, 0) 1) + single (3, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_331 : phi q (R12 q (single (3, 3, 1) 1) + single (3, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_332 : phi q (R12 q (single (3, 3, 2) 1) + single (3, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R12_333 : phi q (R12 q (single (3, 3, 3) 1) + single (3, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_000 : phi q (R23 q (single (0, 0, 0) 1) + single (0, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_001 : phi q (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_002 : phi q (R23 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_003 : phi q (R23 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_010 : phi q (R23 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_011 : phi q (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_012 : phi q (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_013 : phi q (R23 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_020 : phi q (R23 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_021 : phi q (R23 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_022 : phi q (R23 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_023 : phi q (R23 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_030 : phi q (R23 q (single (0, 3, 0) 1) + single (0, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_031 : phi q (R23 q (single (0, 3, 1) 1) + single (0, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_032 : phi q (R23 q (single (0, 3, 2) 1) + single (0, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_033 : phi q (R23 q (single (0, 3, 3) 1) + single (0, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_100 : phi q (R23 q (single (1, 0, 0) 1) + single (1, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_101 : phi q (R23 q (single (1, 0, 1) 1) + single (1, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_102 : phi q (R23 q (single (1, 0, 2) 1) + single (1, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_103 : phi q (R23 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_110 : phi q (R23 q (single (1, 1, 0) 1) + single (1, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_111 : phi q (R23 q (single (1, 1, 1) 1) + single (1, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_112 : phi q (R23 q (single (1, 1, 2) 1) + single (1, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_113 : phi q (R23 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_120 : phi q (R23 q (single (1, 2, 0) 1) + single (1, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_121 : phi q (R23 q (single (1, 2, 1) 1) + single (1, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_122 : phi q (R23 q (single (1, 2, 2) 1) + single (1, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_123 : phi q (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_130 : phi q (R23 q (single (1, 3, 0) 1) + single (1, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_131 : phi q (R23 q (single (1, 3, 1) 1) + single (1, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_132 : phi q (R23 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_133 : phi q (R23 q (single (1, 3, 3) 1) + single (1, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_200 : phi q (R23 q (single (2, 0, 0) 1) + single (2, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_201 : phi q (R23 q (single (2, 0, 1) 1) + single (2, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_202 : phi q (R23 q (single (2, 0, 2) 1) + single (2, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_203 : phi q (R23 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_210 : phi q (R23 q (single (2, 1, 0) 1) + single (2, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_211 : phi q (R23 q (single (2, 1, 1) 1) + single (2, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_212 : phi q (R23 q (single (2, 1, 2) 1) + single (2, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_213 : phi q (R23 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_220 : phi q (R23 q (single (2, 2, 0) 1) + single (2, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_221 : phi q (R23 q (single (2, 2, 1) 1) + single (2, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_222 : phi q (R23 q (single (2, 2, 2) 1) + single (2, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_223 : phi q (R23 q (single (2, 2, 3) 1) + single (2, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_230 : phi q (R23 q (single (2, 3, 0) 1) + single (2, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_231 : phi q (R23 q (single (2, 3, 1) 1) + single (2, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_232 : phi q (R23 q (single (2, 3, 2) 1) + single (2, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_233 : phi q (R23 q (single (2, 3, 3) 1) + single (2, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_300 : phi q (R23 q (single (3, 0, 0) 1) + single (3, 0, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_301 : phi q (R23 q (single (3, 0, 1) 1) + single (3, 0, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_302 : phi q (R23 q (single (3, 0, 2) 1) + single (3, 0, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_303 : phi q (R23 q (single (3, 0, 3) 1) + single (3, 0, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_310 : phi q (R23 q (single (3, 1, 0) 1) + single (3, 1, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_311 : phi q (R23 q (single (3, 1, 1) 1) + single (3, 1, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_312 : phi q (R23 q (single (3, 1, 2) 1) + single (3, 1, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_313 : phi q (R23 q (single (3, 1, 3) 1) + single (3, 1, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_320 : phi q (R23 q (single (3, 2, 0) 1) + single (3, 2, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_321 : phi q (R23 q (single (3, 2, 1) 1) + single (3, 2, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_322 : phi q (R23 q (single (3, 2, 2) 1) + single (3, 2, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_323 : phi q (R23 q (single (3, 2, 3) 1) + single (3, 2, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_330 : phi q (R23 q (single (3, 3, 0) 1) + single (3, 3, 0) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_331 : phi q (R23 q (single (3, 3, 1) 1) + single (3, 3, 1) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_332 : phi q (R23 q (single (3, 3, 2) 1) + single (3, 3, 2) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
lemma phi_R23_333 : phi q (R23 q (single (3, 3, 3) 1) + single (3, 3, 3) 1) = 0 := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul,
    one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue, smul_eq_mul, phi_000, phi_001, phi_002, phi_003, phi_010, phi_011, phi_012, phi_013, phi_020, phi_021, phi_022, phi_023, phi_030, phi_031, phi_032, phi_033, phi_100, phi_101, phi_102, phi_103, phi_110, phi_111, phi_112, phi_113, phi_120, phi_121, phi_122, phi_123, phi_130, phi_131, phi_132, phi_133, phi_200, phi_201, phi_202, phi_203, phi_210, phi_211, phi_212, phi_213, phi_220, phi_221, phi_222, phi_223, phi_230, phi_231, phi_232, phi_233, phi_300, phi_301, phi_302, phi_303, phi_310, phi_311, phi_312, phi_313, phi_320, phi_321, phi_322, phi_323, phi_330, phi_331, phi_332, phi_333] <;>
  ring
/-- `φ` kills the image of `R̂12 + 1`. -/
theorem phi_comp_R12 : phi q ∘ₗ (R12 q + LinearMap.id) = 0 := by
  ext ⟨i, j, k⟩ : 2
  change phi q (R12 q (single (i, j, k) 1) + single (i, j, k) 1) = 0
  fin_cases i <;> fin_cases j <;> fin_cases k
  exacts [phi_R12_000 q, phi_R12_001 q, phi_R12_002 q, phi_R12_003 q, phi_R12_010 q, phi_R12_011 q, phi_R12_012 q, phi_R12_013 q, phi_R12_020 q, phi_R12_021 q, phi_R12_022 q, phi_R12_023 q, phi_R12_030 q, phi_R12_031 q, phi_R12_032 q, phi_R12_033 q, phi_R12_100 q, phi_R12_101 q, phi_R12_102 q, phi_R12_103 q, phi_R12_110 q, phi_R12_111 q, phi_R12_112 q, phi_R12_113 q, phi_R12_120 q, phi_R12_121 q, phi_R12_122 q, phi_R12_123 q, phi_R12_130 q, phi_R12_131 q, phi_R12_132 q, phi_R12_133 q, phi_R12_200 q, phi_R12_201 q, phi_R12_202 q, phi_R12_203 q, phi_R12_210 q, phi_R12_211 q, phi_R12_212 q, phi_R12_213 q, phi_R12_220 q, phi_R12_221 q, phi_R12_222 q, phi_R12_223 q, phi_R12_230 q, phi_R12_231 q, phi_R12_232 q, phi_R12_233 q, phi_R12_300 q, phi_R12_301 q, phi_R12_302 q, phi_R12_303 q, phi_R12_310 q, phi_R12_311 q, phi_R12_312 q, phi_R12_313 q, phi_R12_320 q, phi_R12_321 q, phi_R12_322 q, phi_R12_323 q, phi_R12_330 q, phi_R12_331 q, phi_R12_332 q, phi_R12_333 q]

/-- `φ` kills the image of `R̂23 + 1`. -/
theorem phi_comp_R23 : phi q ∘ₗ (R23 q + LinearMap.id) = 0 := by
  ext ⟨i, j, k⟩ : 2
  change phi q (R23 q (single (i, j, k) 1) + single (i, j, k) 1) = 0
  fin_cases i <;> fin_cases j <;> fin_cases k
  exacts [phi_R23_000 q, phi_R23_001 q, phi_R23_002 q, phi_R23_003 q, phi_R23_010 q, phi_R23_011 q, phi_R23_012 q, phi_R23_013 q, phi_R23_020 q, phi_R23_021 q, phi_R23_022 q, phi_R23_023 q, phi_R23_030 q, phi_R23_031 q, phi_R23_032 q, phi_R23_033 q, phi_R23_100 q, phi_R23_101 q, phi_R23_102 q, phi_R23_103 q, phi_R23_110 q, phi_R23_111 q, phi_R23_112 q, phi_R23_113 q, phi_R23_120 q, phi_R23_121 q, phi_R23_122 q, phi_R23_123 q, phi_R23_130 q, phi_R23_131 q, phi_R23_132 q, phi_R23_133 q, phi_R23_200 q, phi_R23_201 q, phi_R23_202 q, phi_R23_203 q, phi_R23_210 q, phi_R23_211 q, phi_R23_212 q, phi_R23_213 q, phi_R23_220 q, phi_R23_221 q, phi_R23_222 q, phi_R23_223 q, phi_R23_230 q, phi_R23_231 q, phi_R23_232 q, phi_R23_233 q, phi_R23_300 q, phi_R23_301 q, phi_R23_302 q, phi_R23_303 q, phi_R23_310 q, phi_R23_311 q, phi_R23_312 q, phi_R23_313 q, phi_R23_320 q, phi_R23_321 q, phi_R23_322 q, phi_R23_323 q, phi_R23_330 q, phi_R23_331 q, phi_R23_332 q, phi_R23_333 q]



/-- The relations of the quantum exterior algebra in degree three. -/
def Irel := LinearMap.range (R12 q + LinearMap.id) ⊔ LinearMap.range (R23 q + LinearMap.id)

lemma m12 (t : T3) : R12 q (single t 1) + single t 1 ∈ Irel q :=
  SetLike.le_def.mp le_sup_left (LinearMap.mem_range_self (R12 q + LinearMap.id) (single t 1))
lemma m23 (t : T3) : R23 q (single t 1) + single t 1 ∈ Irel q :=
  SetLike.le_def.mp le_sup_right (LinearMap.mem_range_self (R23 q + LinearMap.id) (single t 1))

lemma mem_of_unit_smul {x : T3 →₀ A} {c : A} (hc : IsUnit c) (h : c • x ∈ Irel q) : x ∈ Irel q := by
  obtain ⟨u, rfl⟩ := hc
  simpa [smul_smul] using SMulMemClass.smul_mem (↑u⁻¹ : A) h

lemma span_000 : (q^2 + 1 : A) • (single (0, 0, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 0) 1) + single (0, 0, 0) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_000 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 0, 0) 1 - phi q (single (0, 0, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_000]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_000]
  exact SMulMemClass.smul_mem _ (m12 q (0, 0, 0))

lemma span_001 : (q^2 + 1 : A) • (single (0, 0, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_001 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 0, 1) 1 - phi q (single (0, 0, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_001]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_001]
  exact SMulMemClass.smul_mem _ (m12 q (0, 0, 1))

lemma span_002 : (q^2 + 1 : A) • (single (0, 0, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_002 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 0, 2) 1 - phi q (single (0, 0, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_002]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_002]
  exact SMulMemClass.smul_mem _ (m12 q (0, 0, 2))

lemma span_003 : (q^2 + 1 : A) • (single (0, 0, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_003 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 0, 3) 1 - phi q (single (0, 0, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_003]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_003]
  exact SMulMemClass.smul_mem _ (m12 q (0, 0, 3))

lemma span_010 : (q*(q^2 + 1) : A) • (single (0, 1, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-q^2 - 1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) +
      (q^2 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (-q^2 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (-q : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_010 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 1, 0) 1 - phi q (single (0, 1, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_010]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_010]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 1)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))

lemma span_011 : (q^2 + 1 : A) • (single (0, 1, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (1 : A) • (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_011 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 1, 1) 1 - phi q (single (0, 1, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_011]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_011]
  exact add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 1)))

lemma span_012 : (q*(q^2 + 1) : A) • (single (0, 1, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_012 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 1, 2) 1 - phi q (single (0, 1, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_012]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_012]
  exact add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 2)))

lemma span_013 : (q^2 + 1 : A) • (single (0, 1, 3) 1 - (q^3 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) +
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_013 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 1, 3) 1 - phi q (single (0, 1, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_013]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_013]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_020 : (q^2 + 1 : A) • (single (0, 2, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_020 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 2, 0) 1 - phi q (single (0, 2, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_020]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_020]
  exact SMulMemClass.smul_mem _ (m12 q (0, 2, 0))

lemma span_021 : (q^2 + 1 : A) • (single (0, 2, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_021 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 2, 1) 1 - phi q (single (0, 2, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_021]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_021]
  exact SMulMemClass.smul_mem _ (m12 q (0, 2, 1))

lemma span_022 : (q^2 + 1 : A) • (single (0, 2, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_022 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 2, 2) 1 - phi q (single (0, 2, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_022]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_022]
  exact SMulMemClass.smul_mem _ (m12 q (0, 2, 2))

lemma span_023 : (q^2 + 1 : A) • (single (0, 2, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_023 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 2, 3) 1 - phi q (single (0, 2, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_023]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_023]
  exact SMulMemClass.smul_mem _ (m12 q (0, 2, 3))

lemma span_030 : (q*(q^2 + 1) : A) • (single (0, 3, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_030 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 3, 0) 1 - phi q (single (0, 3, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_030]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_030]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 3))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 3)))

lemma span_031 : (q*(q^2 + 1) : A) • (single (0, 3, 1) 1 - (-q^2 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) +
      (q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^4 + q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) +
      (-q^3 - q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_031 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 3, 1) 1 - phi q (single (0, 3, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_031]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_031]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_032 : (q*(q^2 + 1) : A) • (single (0, 3, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_032 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 3, 2) 1 - phi q (single (0, 3, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_032]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_032]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 3))) (SMulMemClass.smul_mem _ (m23 q (0, 2, 3)))

lemma span_033 : (q^2 + 1 : A) • (single (0, 3, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R23 q (single (0, 3, 3) 1) + single (0, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_033 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (0, 3, 3) 1 - phi q (single (0, 3, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_033]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_033]
  exact SMulMemClass.smul_mem _ (m23 q (0, 3, 3))

lemma span_100 : (q^2*(q^2 + 1) : A) • (single (1, 0, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (q^2 + 1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) +
      (q : A) • (R12 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) +
      (-q^2 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (q^2 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (q : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (q^2 : A) • (R12 q (single (1, 0, 0) 1) + single (1, 0, 0) 1) +
      (-q^2 - 1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_100 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 0, 0) 1 - phi q (single (1, 0, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_100]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_100]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 1)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 0)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))

lemma span_101 : (q*(q^2 + 1) : A) • (single (1, 0, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (1 : A) • (R12 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) +
      (q : A) • (R12 q (single (1, 0, 1) 1) + single (1, 0, 1) 1) +
      (1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_101 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 0, 1) 1 - phi q (single (1, 0, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_101]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_101]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 1)))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 1)))

lemma span_102 : (q^2*(q^2 + 1) : A) • (single (1, 0, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R12 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) +
      (q^2 : A) • (R12 q (single (1, 0, 2) 1) + single (1, 0, 2) 1) +
      (1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_102 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 0, 2) 1 - phi q (single (1, 0, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_102]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_102]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 2)))

lemma span_103 : (q^2 + 1 : A) • (single (1, 0, 3) 1 - (-q^2 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (1 : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^3 + q : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_103 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 0, 3) 1 - phi q (single (1, 0, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_103]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_103]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 0, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_110 : (q*(q^2 + 1) : A) • (single (1, 1, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-q^2 - 1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) +
      (-q : A) • (R12 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) +
      (q^2 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (-q^2 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (-q : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (q : A) • (R12 q (single (1, 1, 0) 1) + single (1, 1, 0) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_110 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 1, 0) 1 - phi q (single (1, 1, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_110]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_110]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 1)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 1, 0)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))

lemma span_111 : (q^2 + 1 : A) • (single (1, 1, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R12 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) +
      (1 : A) • (R12 q (single (1, 1, 1) 1) + single (1, 1, 1) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (1 : A) • (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_111 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 1, 1) 1 - phi q (single (1, 1, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_111]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_111]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 1)))) (SMulMemClass.smul_mem _ (m12 q (1, 1, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 1)))

lemma span_112 : (q*(q^2 + 1) : A) • (single (1, 1, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) +
      (q : A) • (R12 q (single (1, 1, 2) 1) + single (1, 1, 2) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_112 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 1, 2) 1 - phi q (single (1, 1, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_112]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_112]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 1, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 2)))

lemma span_113 : (q^2 + 1 : A) • (single (1, 1, 3) 1 - (q^3 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) +
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_113 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 1, 3) 1 - phi q (single (1, 1, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_113]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_113]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_120 : (q^2*(q^2 + 1) : A) • (single (1, 2, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-q^2 - 1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) +
      (-q : A) • (R12 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) +
      (q^2 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (-q^2 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (-q : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (q^2 : A) • (R12 q (single (1, 2, 0) 1) + single (1, 2, 0) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_120 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 2, 0) 1 - phi q (single (1, 2, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_120]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_120]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 1)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 0)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))

lemma span_121 : (q*(q^2 + 1) : A) • (single (1, 2, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R12 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) +
      (q : A) • (R12 q (single (1, 2, 1) 1) + single (1, 2, 1) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (1 : A) • (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_121 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 2, 1) 1 - phi q (single (1, 2, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_121]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_121]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 1)))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 1)))

lemma span_122 : (q^2*(q^2 + 1) : A) • (single (1, 2, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) +
      (q^2 : A) • (R12 q (single (1, 2, 2) 1) + single (1, 2, 2) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_122 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 2, 2) 1 - phi q (single (1, 2, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_122]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_122]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 2)))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 2)))

lemma span_123 : (1 : A) • (single (1, 2, 3) 1 - (q^2 : A) • single (3, 1, 2) 1) =
      (-q : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (1 : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_123 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 2, 3) 1 - phi q (single (1, 2, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_123]
  refine mem_of_unit_smul q (c := (1 : A)) (by exact isUnit_one) ?_
  rw [span_123]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (1, 3, 2))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_130 : (q*(q^2 + 1) : A) • (single (1, 3, 0) 1 - (q : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (-1 : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^3 - q : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (q^2 + 1 : A) • (R23 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_130 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 3, 0) 1 - phi q (single (1, 3, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_130]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_130]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 0, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 0, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_131 : (q*(q^2 + 1) : A) • (single (1, 3, 1) 1 - (-q^2 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) +
      (q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^4 + q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (q^2 + 1 : A) • (R23 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) +
      (-q^3 - q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_131 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 3, 1) 1 - phi q (single (1, 3, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_131]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_131]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 1, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_132 : (1 : A) • (single (1, 3, 2) 1 - (-q : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_132 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 3, 2) 1 - phi q (single (1, 3, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_132]
  refine mem_of_unit_smul q (c := (1 : A)) (by exact isUnit_one) ?_
  rw [span_132]
  exact SMulMemClass.smul_mem _ (m12 q (1, 3, 2))

lemma span_133 : (q^2 + 1 : A) • (single (1, 3, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R23 q (single (1, 3, 3) 1) + single (1, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_133 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (1, 3, 3) 1 - phi q (single (1, 3, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_133]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_133]
  exact SMulMemClass.smul_mem _ (m23 q (1, 3, 3))

lemma span_200 : (q*(q^2 + 1) : A) • (single (2, 0, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-q^2 - 1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 0, 2) 1) + single (0, 0, 2) 1) +
      (-q : A) • (R12 q (single (0, 1, 0) 1) + single (0, 1, 0) 1) +
      (q^2 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (-q^2 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (-q : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (q : A) • (R12 q (single (2, 0, 0) 1) + single (2, 0, 0) 1) +
      (q^2 + 1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_200 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 0, 0) 1 - phi q (single (2, 0, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_200]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_200]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 0)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 1)))) (SMulMemClass.smul_mem _ (m12 q (0, 2, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 0)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))

lemma span_201 : (q^2 + 1 : A) • (single (2, 0, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-1 : A) • (R12 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) +
      (1 : A) • (R12 q (single (2, 0, 1) 1) + single (2, 0, 1) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (1 : A) • (R23 q (single (0, 1, 1) 1) + single (0, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_201 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 0, 1) 1 - phi q (single (2, 0, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_201]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_201]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 1)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 1)))

lemma span_202 : (q*(q^2 + 1) : A) • (single (2, 0, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (-q : A) • (R12 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) +
      (q : A) • (R12 q (single (2, 0, 2) 1) + single (2, 0, 2) 1) +
      (-1 : A) • (R23 q (single (0, 0, 1) 1) + single (0, 0, 1) 1) +
      (q : A) • (R23 q (single (0, 1, 2) 1) + single (0, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_202 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 0, 2) 1 - phi q (single (2, 0, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_202]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_202]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 1))) (SMulMemClass.smul_mem _ (m12 q (0, 1, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 1)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 2)))

lemma span_203 : (q^2 + 1 : A) • (single (2, 0, 3) 1 - (q^3 : A) • single (3, 1, 2) 1) =
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (1 : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_203 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 0, 3) 1 - phi q (single (2, 0, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_203]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_203]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_210 : (q^2 + 1 : A) • (single (2, 1, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (2, 1, 0) 1) + single (2, 1, 0) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_210 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 1, 0) 1 - phi q (single (2, 1, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_210]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_210]
  exact SMulMemClass.smul_mem _ (m12 q (2, 1, 0))

lemma span_211 : (q^2 + 1 : A) • (single (2, 1, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (2, 1, 1) 1) + single (2, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_211 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 1, 1) 1 - phi q (single (2, 1, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_211]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_211]
  exact SMulMemClass.smul_mem _ (m12 q (2, 1, 1))

lemma span_212 : (q^2 + 1 : A) • (single (2, 1, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (2, 1, 2) 1) + single (2, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_212 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 1, 2) 1 - phi q (single (2, 1, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_212]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_212]
  exact SMulMemClass.smul_mem _ (m12 q (2, 1, 2))

lemma span_213 : (q^2 + 1 : A) • (single (2, 1, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_213 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 1, 3) 1 - phi q (single (2, 1, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_213]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_213]
  exact SMulMemClass.smul_mem _ (m12 q (2, 1, 3))

lemma span_220 : (q^2 + 1 : A) • (single (2, 2, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 0) 1) + single (0, 2, 0) 1) +
      (-1 : A) • (R12 q (single (1, 0, 0) 1) + single (1, 0, 0) 1) +
      (q : A) • (R12 q (single (2, 0, 0) 1) + single (2, 0, 0) 1) +
      (-q : A) • (R12 q (single (2, 1, 0) 1) + single (2, 1, 0) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_220 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 2, 0) 1 - phi q (single (2, 2, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_220]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_220]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 0))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 0)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 0)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 0)))

lemma span_221 : (q^2 + 1 : A) • (single (2, 2, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 1) 1) + single (0, 2, 1) 1) +
      (-1 : A) • (R12 q (single (1, 0, 1) 1) + single (1, 0, 1) 1) +
      (q : A) • (R12 q (single (2, 0, 1) 1) + single (2, 0, 1) 1) +
      (-q : A) • (R12 q (single (2, 1, 1) 1) + single (2, 1, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_221 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 2, 1) 1 - phi q (single (2, 2, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_221]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_221]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 1))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 1)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 1)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 1)))

lemma span_222 : (q^2 + 1 : A) • (single (2, 2, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 2) 1) + single (0, 2, 2) 1) +
      (-1 : A) • (R12 q (single (1, 0, 2) 1) + single (1, 0, 2) 1) +
      (q : A) • (R12 q (single (2, 0, 2) 1) + single (2, 0, 2) 1) +
      (-q : A) • (R12 q (single (2, 1, 2) 1) + single (2, 1, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_222 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 2, 2) 1 - phi q (single (2, 2, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_222]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_222]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 2))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 2)))

lemma span_223 : (q^2 + 1 : A) • (single (2, 2, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) +
      (-1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (q : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (-q : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_223 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 2, 3) 1 - phi q (single (2, 2, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_223]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_223]
  exact add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 3)))

lemma span_230 : (q*(q^2 + 1) : A) • (single (2, 3, 0) 1 - (-q^2 : A) • single (3, 1, 2) 1) =
      (q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^4 + q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (-1 : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (-q^3 - q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_230 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 3, 0) 1 - phi q (single (2, 3, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_230]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_230]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m23 q (2, 0, 3)))

lemma span_231 : (q*(q^2 + 1) : A) • (single (2, 3, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_231 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 3, 1) 1 - phi q (single (2, 3, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_231]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_231]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (2, 1, 3))) (SMulMemClass.smul_mem _ (m23 q (2, 1, 3)))

lemma span_232 : (q*(q^2 + 1) : A) • (single (2, 3, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) +
      (1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (-q : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (q : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) +
      (q^2 + 1 : A) • (R23 q (single (2, 2, 3) 1) + single (2, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_232 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 3, 2) 1 - phi q (single (2, 3, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_232]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_232]
  exact add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 3)))) (SMulMemClass.smul_mem _ (m23 q (2, 2, 3)))

lemma span_233 : (q^2 + 1 : A) • (single (2, 3, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R23 q (single (2, 3, 3) 1) + single (2, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_233 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (2, 3, 3) 1 - phi q (single (2, 3, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_233]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_233]
  exact SMulMemClass.smul_mem _ (m23 q (2, 3, 3))

lemma span_300 : (q^2*(q^2 + 1) : A) • (single (3, 0, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) +
      (q^3 + q : A) • (R12 q (single (0, 3, 0) 1) + single (0, 3, 0) 1) +
      (-q^2 - 1 : A) • (R23 q (single (0, 0, 3) 1) + single (0, 0, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_300 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 0, 0) 1 - phi q (single (3, 0, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_300]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_300]
  exact add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 0, 3))) (SMulMemClass.smul_mem _ (m12 q (0, 3, 0)))) (SMulMemClass.smul_mem _ (m23 q (0, 0, 3)))

lemma span_301 : (q^2*(q^2 + 1) : A) • (single (3, 0, 1) 1 - (q : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) +
      (q^3 + q : A) • (R12 q (single (0, 3, 1) 1) + single (0, 3, 1) 1) +
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (0, 1, 3) 1) + single (0, 1, 3) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_301 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 0, 1) 1 - phi q (single (3, 0, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_301]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_301]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (0, 3, 1)))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 1, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_302 : (q^2*(q^2 + 1) : A) • (single (3, 0, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) +
      (q^3 + q : A) • (R12 q (single (0, 3, 2) 1) + single (0, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_302 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 0, 2) 1 - phi q (single (3, 0, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_302]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_302]
  exact add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (0, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (0, 2, 3)))

lemma span_303 : (q*(q^2 + 1) : A) • (single (3, 0, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (q^2 + 1 : A) • (R12 q (single (0, 3, 3) 1) + single (0, 3, 3) 1) +
      (-1 : A) • (R23 q (single (0, 3, 3) 1) + single (0, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_303 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 0, 3) 1 - phi q (single (3, 0, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_303]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_303]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (0, 3, 3))) (SMulMemClass.smul_mem _ (m23 q (0, 3, 3)))

lemma span_310 : (q^2*(q^2 + 1) : A) • (single (3, 1, 0) 1 - (-1 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (1 : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^3 + q : A) • (R12 q (single (1, 3, 0) 1) + single (1, 3, 0) 1) +
      (q^3 + q : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (-q^2 - 1 : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_310 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 1, 0) 1 - phi q (single (3, 1, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_310]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_310]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 0, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 0)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 0, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_311 : (q^2*(q^2 + 1) : A) • (single (3, 1, 1) 1 - (q : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) +
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (q^3 + q : A) • (R12 q (single (1, 3, 1) 1) + single (1, 3, 1) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (1, 1, 3) 1) + single (1, 1, 3) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_311 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 1, 1) 1 - phi q (single (3, 1, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_311]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_311]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 1)))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (1, 1, 3)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))

lemma span_313 : (q*(q^2 + 1) : A) • (single (3, 1, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (q^2 + 1 : A) • (R12 q (single (1, 3, 3) 1) + single (1, 3, 3) 1) +
      (-1 : A) • (R23 q (single (1, 3, 3) 1) + single (1, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_313 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 1, 3) 1 - phi q (single (3, 1, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_313]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_313]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (1, 3, 3))) (SMulMemClass.smul_mem _ (m23 q (1, 3, 3)))

lemma span_320 : (q^2*(q^2 + 1) : A) • (single (3, 2, 0) 1 - (q : A) • single (3, 1, 2) 1) =
      (-q : A) • (R12 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^4 - q^2 : A) • (R12 q (single (1, 3, 2) 1) + single (1, 3, 2) 1) +
      (1 : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (q^3 + q : A) • (R12 q (single (2, 3, 0) 1) + single (2, 3, 0) 1) +
      (q^3 + q : A) • (R23 q (single (1, 2, 3) 1) + single (1, 2, 3) 1) +
      (-q^2 - 1 : A) • (R23 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_320 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 2, 0) 1 - phi q (single (3, 2, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_320]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_320]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (1, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 3, 2)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 3, 0)))) (SMulMemClass.smul_mem _ (m23 q (1, 2, 3)))) (SMulMemClass.smul_mem _ (m23 q (2, 0, 3)))

lemma span_321 : (q^2*(q^2 + 1) : A) • (single (3, 2, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) +
      (q^3 + q : A) • (R12 q (single (2, 3, 1) 1) + single (2, 3, 1) 1) +
      (-q^2 - 1 : A) • (R23 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_321 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 2, 1) 1 - phi q (single (3, 2, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_321]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_321]
  exact add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (2, 1, 3))) (SMulMemClass.smul_mem _ (m12 q (2, 3, 1)))) (SMulMemClass.smul_mem _ (m23 q (2, 1, 3)))

lemma span_322 : (q^2*(q^2 + 1) : A) • (single (3, 2, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (-1 : A) • (R12 q (single (0, 2, 3) 1) + single (0, 2, 3) 1) +
      (-1 : A) • (R12 q (single (1, 0, 3) 1) + single (1, 0, 3) 1) +
      (q : A) • (R12 q (single (2, 0, 3) 1) + single (2, 0, 3) 1) +
      (-q : A) • (R12 q (single (2, 1, 3) 1) + single (2, 1, 3) 1) +
      (q^3 + q : A) • (R12 q (single (2, 3, 2) 1) + single (2, 3, 2) 1) +
      (-q^2 - 1 : A) • (R23 q (single (2, 2, 3) 1) + single (2, 2, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_322 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 2, 2) 1 - phi q (single (3, 2, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_322]
  refine mem_of_unit_smul q (c := (q^2*(q^2 + 1) : A)) (by exact (hq.pow 2).mul hq2) ?_
  rw [span_322]
  exact add_mem (add_mem (add_mem (add_mem (add_mem (SMulMemClass.smul_mem _ (m12 q (0, 2, 3))) (SMulMemClass.smul_mem _ (m12 q (1, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 0, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 1, 3)))) (SMulMemClass.smul_mem _ (m12 q (2, 3, 2)))) (SMulMemClass.smul_mem _ (m23 q (2, 2, 3)))

lemma span_323 : (q*(q^2 + 1) : A) • (single (3, 2, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (q^2 + 1 : A) • (R12 q (single (2, 3, 3) 1) + single (2, 3, 3) 1) +
      (-1 : A) • (R23 q (single (2, 3, 3) 1) + single (2, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_323 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 2, 3) 1 - phi q (single (3, 2, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_323]
  refine mem_of_unit_smul q (c := (q*(q^2 + 1) : A)) (by exact hq.mul hq2) ?_
  rw [span_323]
  exact add_mem (SMulMemClass.smul_mem _ (m12 q (2, 3, 3))) (SMulMemClass.smul_mem _ (m23 q (2, 3, 3)))

lemma span_330 : (q^2 + 1 : A) • (single (3, 3, 0) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (3, 3, 0) 1) + single (3, 3, 0) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_330 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 3, 0) 1 - phi q (single (3, 3, 0) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_330]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_330]
  exact SMulMemClass.smul_mem _ (m12 q (3, 3, 0))

lemma span_331 : (q^2 + 1 : A) • (single (3, 3, 1) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (3, 3, 1) 1) + single (3, 3, 1) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_331 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 3, 1) 1 - phi q (single (3, 3, 1) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_331]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_331]
  exact SMulMemClass.smul_mem _ (m12 q (3, 3, 1))

lemma span_332 : (q^2 + 1 : A) • (single (3, 3, 2) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (3, 3, 2) 1) + single (3, 3, 2) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_332 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 3, 2) 1 - phi q (single (3, 3, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_332]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_332]
  exact SMulMemClass.smul_mem _ (m12 q (3, 3, 2))

lemma span_333 : (q^2 + 1 : A) • (single (3, 3, 3) 1 - (0 : A) • single (3, 1, 2) 1) =
      (1 : A) • (R12 q (single (3, 3, 3) 1) + single (3, 3, 3) 1) := by
  simp only [R12_single, R23_single, rv, row0, row1, row2, row3, map_add, map_smul, smul_add,
    smul_sub, one_smul, mapDomain_add, mapDomain_smul, mapDomain_single, Fin.isValue] <;>
  module

lemma mem_333 (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 3, 3) 1 - phi q (single (3, 3, 3) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_333]
  refine mem_of_unit_smul q (c := (q^2 + 1 : A)) (by exact hq2) ?_
  rw [span_333]
  exact SMulMemClass.smul_mem _ (m12 q (3, 3, 3))

lemma mem_312 (_hq : IsUnit q) (_hq2 : IsUnit (q ^ 2 + 1)) :
    single (3, 1, 2) 1 - phi q (single (3, 1, 2) 1) • single (3, 1, 2) 1 ∈ Irel q := by
  rw [phi_312, one_smul, sub_self]; exact zero_mem _

/-- Every vector of `W⊗³` is `φ(v) e₃₁₂` modulo the degree-three relations. -/
theorem sub_phi_mem (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (v : T3 →₀ A) :
    v - phi q v • single (3, 1, 2) 1 ∈ Irel q := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw =>
    rw [map_add, add_smul]
    convert add_mem hv hw using 1
    abel
  | single s a =>
    rw [← Finsupp.smul_single_one, map_smul, smul_eq_mul, ← smul_smul, ← smul_sub]
    refine SMulMemClass.smul_mem a ?_
    obtain ⟨i, j, k⟩ := s
    fin_cases i <;> fin_cases j <;> fin_cases k
    exacts [mem_000 q hq hq2, mem_001 q hq hq2, mem_002 q hq hq2, mem_003 q hq hq2, mem_010 q hq hq2, mem_011 q hq hq2, mem_012 q hq hq2, mem_013 q hq hq2, mem_020 q hq hq2, mem_021 q hq hq2, mem_022 q hq hq2, mem_023 q hq hq2, mem_030 q hq hq2, mem_031 q hq hq2, mem_032 q hq hq2, mem_033 q hq hq2, mem_100 q hq hq2, mem_101 q hq hq2, mem_102 q hq hq2, mem_103 q hq hq2, mem_110 q hq hq2, mem_111 q hq hq2, mem_112 q hq hq2, mem_113 q hq hq2, mem_120 q hq hq2, mem_121 q hq hq2, mem_122 q hq hq2, mem_123 q hq hq2, mem_130 q hq hq2, mem_131 q hq hq2, mem_132 q hq hq2, mem_133 q hq hq2, mem_200 q hq hq2, mem_201 q hq hq2, mem_202 q hq hq2, mem_203 q hq hq2, mem_210 q hq hq2, mem_211 q hq hq2, mem_212 q hq hq2, mem_213 q hq hq2, mem_220 q hq hq2, mem_221 q hq hq2, mem_222 q hq hq2, mem_223 q hq hq2, mem_230 q hq hq2, mem_231 q hq hq2, mem_232 q hq hq2, mem_233 q hq hq2, mem_300 q hq hq2, mem_301 q hq hq2, mem_302 q hq hq2, mem_303 q hq hq2, mem_310 q hq hq2, mem_311 q hq hq2, mem_312 q hq hq2, mem_313 q hq hq2, mem_320 q hq hq2, mem_321 q hq hq2, mem_322 q hq hq2, mem_323 q hq hq2, mem_330 q hq hq2, mem_331 q hq hq2, mem_332 q hq hq2, mem_333 q hq hq2]

/-- **`Λ³ W` is free of rank one.** When `q` and `q² + 1` are units, the degree-three
relations of the quantum exterior algebra are exactly the kernel of the 3-form `φ`, and
`φ` is onto (`φ(e₃₁₂) = 1`). So `W⊗³ / (im(R̂₁₂ + 1) + im(R̂₂₃ + 1)) ≅ A`. -/
theorem ker_phi_eq (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    LinearMap.ker (phi q) = Irel q := by
  apply le_antisymm
  · intro v hv
    simpa [LinearMap.mem_ker.mp hv] using sub_phi_mem q hq hq2 v
  · apply sup_le
    · rw [LinearMap.range_le_ker_iff]; exact phi_comp_R12 q
    · rw [LinearMap.range_le_ker_iff]; exact phi_comp_R23 q

theorem phi_surjective : Function.Surjective (phi q) := fun a =>
  ⟨a • single (3, 1, 2) 1, by rw [map_smul, phi_312, smul_eq_mul, mul_one]⟩

end
end HeckeDim4
