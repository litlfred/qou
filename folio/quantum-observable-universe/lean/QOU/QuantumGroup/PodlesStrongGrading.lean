/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.Algebra.Operations
import CompactQuantumMetrics.OqSU2ModularNakayama

/-!
# The quantum Hopf fibration `O_q(SU(2)) → S²_q` is strongly `ℤ`-graded

Owner, 2026-12-07: *"Does podles sphere help?"*, *"Lean prove connection. Apply"*. Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §3.

The right `U(1)` coaction on `O_q(SU(2))` is the `ℤ`-grading in which `α, γ` have weight `+1`
and `β, δ` weight `−1` (`wt`). The degree-0 part is the standard Podleś sphere `S²_q`.
By Ulbrich's theorem (cited: K.-H. Ulbrich, *Vollgraduierte Algebren*, Abh. Math. Sem. Hamburg
51 (1981) 136; S. Montgomery, *Hopf Algebras and Their Actions on Rings*, CBMS 82, Thm 8.1.7), a
`G`-graded algebra is a `k[G]`-Hopf–Galois extension of its degree-0 part **iff** it is strongly
graded, `A_g A_h = A_{g+h}`. For `G = ℤ`, `k[ℤ] = O(U(1))`. This file proves the strong grading.

## Results

* `strongly_graded_of_one_le` (any additive group `G`, any `R`-algebra `A`): if a family of
  submodules `F : G → Submodule R A` satisfies `F g * F h ≤ F (g + h)` and `1 ≤ F (−g) * F g`
  for every `g`, then `F g * F h = F (g + h)`.
* `one_le_of_unit_step` (`G = ℤ`): the hypothesis for all `n` follows from `n = ±1`.
* `wtSpan_mul_le`: the weight spans of `O_q(SU(2))` multiply as a grading.
* `translation_plus`, `translation_minus`: the explicit translation elements
  `1 = α δ − q γ β ∈ F₁ F₋₁` and `1 = δ α − q⁻¹ β γ ∈ F₋₁ F₁`, from the two quantum
  determinant relations and `β γ = γ β`.
* `oqSU2_strongly_graded`: `F m * F n = F (m + n)` for all `m n : ℤ`, at every unit `q` over
  every commutative ring.
* `cayley_obstruction_in_podles`: `β γ` has weight 0, so the stage-2 obstruction of
  `FormalProjectiveCayleyTower` (`circle_relation`, `cayley_commutator`) lies in the Podleś
  sphere.

Scope: the Hopf–Galois statement itself is Ulbrich's theorem, cited, not re-proved; what is
formalised is its hypothesis. The weight spans are not shown to be independent (the relations are
homogeneous, standard); independence is not used. Ring arithmetic only; no measured value.
-/

namespace QOU.QuantumGroup.PodlesStrongGrading

open scoped Pointwise

section Abstract

variable {R A : Type*} [CommSemiring R] [Semiring A] [Algebra R A]

/-- A family of submodules with `1 ≤ F (−g) F g` for every `g` is strongly graded. -/
theorem strongly_graded_of_one_le {G : Type*} [AddGroup G] (F : G → Submodule R A)
    (hmul : ∀ g h, F g * F h ≤ F (g + h)) (hone : ∀ g, 1 ≤ F (-g) * F g) (g h : G) :
    F g * F h = F (g + h) := by
  refine le_antisymm (hmul g h) ?_
  calc F (g + h) = F (g + h) * 1 := (mul_one _).symm
    _ ≤ F (g + h) * (F (-h) * F h) := mul_le_mul' le_rfl (hone h)
    _ = F (g + h) * F (-h) * F h := (mul_assoc _ _ _).symm
    _ ≤ F (g + h + -h) * F h := mul_le_mul' (hmul _ _) le_rfl
    _ = F g * F h := by rw [add_neg_cancel_right]

/-- For `ℤ`, the translation condition at `±1` gives it at every `n`. -/
theorem one_le_of_unit_step (F : ℤ → Submodule R A) (hmul : ∀ m n, F m * F n ≤ F (m + n))
    (hp : 1 ≤ F 1 * F (-1)) (hm : 1 ≤ F (-1) * F 1) : ∀ n : ℤ, 1 ≤ F (-n) * F n := by
  -- the two one-sided chains, by induction on `k : ℕ`
  have up : ∀ k : ℕ, 1 ≤ F (-(k : ℤ)) * F k := by
    intro k
    induction k with
    | zero =>
      calc (1 : Submodule R A) = 1 * 1 := (mul_one 1).symm
        _ ≤ (F (-1) * F 1) * (F (-1) * F 1) := mul_le_mul' hm hm
        _ ≤ F 0 * F 0 := by
          refine mul_le_mul' ?_ ?_ <;> exact (hmul _ _).trans (by norm_num)
        _ = F (-((0 : ℕ) : ℤ)) * F ((0 : ℕ) : ℤ) := by norm_num
    | succ k ih =>
      calc (1 : Submodule R A) ≤ F (-1) * F 1 := hm
        _ = F (-1) * 1 * F 1 := by rw [mul_one]
        _ ≤ F (-1) * (F (-(k : ℤ)) * F k) * F 1 := mul_le_mul' (mul_le_mul' le_rfl ih) le_rfl
        _ = (F (-1) * F (-(k : ℤ))) * (F k * F 1) := by simp only [mul_assoc]
        _ ≤ F (-1 + -(k : ℤ)) * F ((k : ℤ) + 1) := mul_le_mul' (hmul _ _) (hmul _ _)
        _ = F (-((k + 1 : ℕ) : ℤ)) * F ((k + 1 : ℕ) : ℤ) := by push_cast; ring_nf
  have down : ∀ k : ℕ, 1 ≤ F (k : ℤ) * F (-(k : ℤ)) := by
    intro k
    induction k with
    | zero => simpa using up 0
    | succ k ih =>
      calc (1 : Submodule R A) ≤ F 1 * F (-1) := hp
        _ = F 1 * 1 * F (-1) := by rw [mul_one]
        _ ≤ F 1 * (F (k : ℤ) * F (-(k : ℤ))) * F (-1) :=
          mul_le_mul' (mul_le_mul' le_rfl ih) le_rfl
        _ = (F 1 * F (k : ℤ)) * (F (-(k : ℤ)) * F (-1)) := by simp only [mul_assoc]
        _ ≤ F (1 + (k : ℤ)) * F (-(k : ℤ) + -1) := mul_le_mul' (hmul _ _) (hmul _ _)
        _ = F ((k + 1 : ℕ) : ℤ) * F (-((k + 1 : ℕ) : ℤ)) := by push_cast; ring_nf
  intro n
  obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg n
  · exact up k
  · simpa using down k

end Abstract

section OqSU2

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `U(1)` weights of the generators `α, β, γ, δ`: the right action of `diag(t, t⁻¹)`. -/
def wt : Fin 4 → ℤ := ![1, -1, 1, -1]

/-- Weight of a word in the generators. -/
def wordWt (l : List (Fin 4)) : ℤ := (l.map wt).sum

/-- The monomial of a word. -/
noncomputable def mono (l : List (Fin 4)) : OqSU2 R q := (l.map (gen q)).prod

/-- The weight-`n` span: `R`-span of the monomials of weight `n`. -/
noncomputable def F (n : ℤ) : Submodule R (OqSU2 R q) :=
  Submodule.span R {x | ∃ l, wordWt l = n ∧ mono q l = x}

/-- The weight spans multiply as a grading. -/
theorem wtSpan_mul_le (m n : ℤ) : F (R := R) q m * F q n ≤ F q (m + n) := by
  rw [F, F, Submodule.span_mul_span]
  apply Submodule.span_mono
  rintro _ ⟨x, ⟨l, hl, rfl⟩, y, ⟨l', hl', rfl⟩, rfl⟩
  exact ⟨l ++ l', by rw [← hl, ← hl']; simp [wordWt], by simp [mono]⟩

theorem gen_mem (i : Fin 4) : gen (R := R) q i ∈ F q (wt i) :=
  Submodule.subset_span ⟨[i], by simp [wordWt], by simp [mono]⟩

theorem alpha_mem : α (R := R) q ∈ F q 1 := gen_mem q 0
theorem beta_mem : β (R := R) q ∈ F q (-1) := gen_mem q 1
theorem gamma_mem : γ (R := R) q ∈ F q 1 := gen_mem q 2
theorem delta_mem : δ (R := R) q ∈ F q (-1) := gen_mem q 3

/-- Translation element of weight `+1`: `1 = α δ − q γ β`. -/
theorem translation_plus : α (R := R) q * δ q - (q : R) • (γ q * β q) = 1 := by
  rw [← rel_bg]; exact rel_det_left q

/-- Translation element of weight `−1`: `1 = δ α − q⁻¹ β γ`. -/
theorem translation_minus :
    δ (R := R) q * α q - (((q⁻¹ : Rˣ) : R)) • (β q * γ q) = 1 := rel_det_right q

theorem one_le_plus : 1 ≤ F (R := R) q 1 * F q (-1) := by
  rw [Submodule.one_le, ← translation_plus]
  exact Submodule.sub_mem _ (Submodule.mul_mem_mul (alpha_mem q) (delta_mem q))
    (Submodule.smul_mem _ _ (Submodule.mul_mem_mul (gamma_mem q) (beta_mem q)))

theorem one_le_minus : 1 ≤ F (R := R) q (-1) * F q 1 := by
  rw [Submodule.one_le, ← translation_minus]
  exact Submodule.sub_mem _ (Submodule.mul_mem_mul (delta_mem q) (alpha_mem q))
    (Submodule.smul_mem _ _ (Submodule.mul_mem_mul (beta_mem q) (gamma_mem q)))

/-- **`O_q(SU(2))` is strongly `ℤ`-graded** over the Podleś sphere `F 0`, at every unit `q`. -/
theorem oqSU2_strongly_graded (m n : ℤ) : F (R := R) q m * F q n = F q (m + n) :=
  strongly_graded_of_one_le (F q) (wtSpan_mul_le q)
    (one_le_of_unit_step (F q) (wtSpan_mul_le q) (one_le_plus q) (one_le_minus q)) m n

/-- `β γ` has weight 0: the stage-2 Cayley obstruction is a function on the Podleś sphere. -/
theorem cayley_obstruction_in_podles : β (R := R) q * γ q ∈ F q 0 := by
  have := Submodule.mul_mem_mul (beta_mem (R := R) q) (gamma_mem q)
  simpa using wtSpan_mul_le q (-1) 1 this

end OqSU2

end QOU.QuantumGroup.PodlesStrongGrading
