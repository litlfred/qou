/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.GroupTheory.SpecificGroups.Alternating
import QOU.QuantumGroup.PodlesStrongGrading

/-!
# Bring's degree-3 map is Hopf–Galois after all, and the `√5` swap is strongly graded

Owner, 2026-12-07: *"Is there galois action? Should be equivalent."*; 03:04Z *"Keep trying to
derive it"*. Preregistration §7 P3, P4 of
`docs/audits/2026-12-07-podles-bring-galois-connection.md`; results §8.

## P3: the non-Galois cubic has exactly one Hopf–Galois structure

Bring's degree-3 projection `B → ℙ¹` is not Galois (monodromy `S₃`). Greither–Pareigis
(J. Algebra 106 (1987) 239, Thm 2.1 and §4, cited): for a separable `L/K` whose Galois closure
has group `G` acting on the cosets `X = G/G'`, Hopf–Galois structures on `L/K` correspond to
**regular** subgroups `N ≤ Perm(X)` normalised by `G`; the Hopf algebra is `(E[N])^G`.

Here `X = Fin 3`, `G = S₃`. `regular_iff_even`: a regular subgroup of `Perm (Fin 3)` is exactly
`A₃`; `alternating_regular`: `A₃` is regular; and it is normal (Mathlib). So the function-field
extension of Bring's degree-3 map carries **exactly one** Hopf–Galois structure, for the
three-dimensional Hopf algebra `(E[A₃])^{S₃}`, a twisted form of `K[ℤ/3]`, and it is not the
classical (Galois) one because `L/K` is not normal. The Galois action the owner asked about exists
on this map as a Hopf action, not a group action.

## P4: the `√5` swap is the same theorem as Podleś

`sqrt_five_strongly_graded`: if `s² = 5` in an `R`-algebra and `5` is a unit in `R`, then
`F 0 = R·1`, `F 1 = R·s` is a strongly `ℤ/2`-graded family. By Ulbrich (cited) this is the
`R[ℤ/2]`-Hopf–Galois property; the grading is the eigenspace decomposition of `√5 ↦ −√5`. It is
the same lemma (`strongly_graded_of_one_le`) that gives the Podleś `U(1)` structure. The translation
element is `1 = (5⁻¹ s) s`.

Labels: the group theory and the gradings are Derived (Lean). The Hopf–Galois conclusions are
Derived from the cited theorems (Greither–Pareigis, Ulbrich), not re-proved. No measured value.
-/

namespace QOU.QuantumGroup.GreitherPareigis

open Equiv

/-- A subgroup acting regularly (simply transitively) on `Fin 3`. -/
def IsRegular (N : Subgroup (Perm (Fin 3))) : Prop :=
  ∀ x y : Fin 3, ∃! n : N, (n : Perm (Fin 3)) x = y

/-- The 3-cycle `i ↦ i + 1`. -/
def c3 : Perm (Fin 3) := finRotate 3

theorem c3_facts : c3 0 = 1 ∧ (c3 ^ 2) 0 = 2 ∧ Perm.sign c3 = 1 ∧ Perm.sign (c3 ^ 2) = 1 := by
  decide

theorem eq_c3 : ∀ g : Perm (Fin 3), g 0 = 1 → g 2 ≠ 2 → g = c3 := by decide

theorem even_cases : ∀ n : Perm (Fin 3), Perm.sign n = 1 → n = 1 ∨ n = c3 ∨ n = c3 ^ 2 := by
  decide

/-- A regular subgroup of `Perm (Fin 3)` is `A₃`. -/
theorem regular_iff_even {N : Subgroup (Perm (Fin 3))} (h : IsRegular N) (n : Perm (Fin 3)) :
    n ∈ N ↔ Perm.sign n = 1 := by
  -- the element of `N` taking `0` to `1` is the 3-cycle
  obtain ⟨⟨g, hgN⟩, hg, -⟩ := h 0 1
  have hg2 : g 2 ≠ 2 := by
    intro h2
    obtain ⟨_, -, huniq⟩ := h 2 2
    have e1 := huniq ⟨g, hgN⟩ h2
    have e2 := huniq ⟨1, N.one_mem⟩ rfl
    have : g = 1 := congrArg Subtype.val (e1.trans e2.symm)
    simp only at hg
    rw [this] at hg
    exact absurd hg (by decide)
  have hc : c3 ∈ N := eq_c3 g hg hg2 ▸ hgN
  have hc2 : c3 ^ 2 ∈ N := N.pow_mem hc 2
  constructor
  · intro hn
    -- compare `n` with the even element taking `0` to `n 0`
    obtain ⟨_, -, huniq⟩ := h 0 (n 0)
    have key : ∀ m : Perm (Fin 3), m ∈ N → m 0 = n 0 → n = m := fun m hm hm0 =>
      congrArg Subtype.val ((huniq ⟨n, hn⟩ rfl).trans (huniq ⟨m, hm⟩ hm0).symm)
    have : ∀ y : Fin 3, y = 0 ∨ y = 1 ∨ y = 2 := by decide
    rcases this (n 0) with h0 | h0 | h0
    · rw [key 1 N.one_mem (by rw [h0]; rfl)]; decide
    · rw [key c3 hc (by rw [h0]; decide)]; exact c3_facts.2.2.1
    · rw [key (c3 ^ 2) hc2 (by rw [h0]; decide)]; exact c3_facts.2.2.2
  · intro hs
    rcases even_cases n hs with rfl | rfl | rfl
    · exact N.one_mem
    · exact hc
    · exact hc2

theorem even_unique : ∀ m : Perm (Fin 3), Perm.sign m = 1 → ∀ x y : Fin 3, m x = y →
    m = c3 ^ ((y - x : Fin 3) : ℕ) := by
  decide

/-- `A₃` acts regularly on `Fin 3`. -/
theorem alternating_regular : IsRegular (alternatingGroup (Fin 3)) := by
  intro x y
  refine ⟨⟨c3 ^ ((y - x : Fin 3) : ℕ), ?_⟩, ?_, ?_⟩
  · rw [Equiv.Perm.mem_alternatingGroup, map_pow, c3_facts.2.2.1, one_pow]
  · revert x y; decide
  · rintro ⟨m, hm⟩ hmx
    rw [Equiv.Perm.mem_alternatingGroup] at hm
    exact Subtype.ext (even_unique m hm x y hmx)

/-- `A₃` is normalised by `S₃`. -/
theorem alternating_normal : (alternatingGroup (Fin 3)).Normal := inferInstance

section SqrtFive

open QOU.QuantumGroup.PodlesStrongGrading

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The `ℤ/2`-grading by the eigenspaces of `√5 ↦ −√5`. -/
noncomputable def sqrtFiveGrading (s : A) (g : ZMod 2) : Submodule R A :=
  if g = 0 then Submodule.span R {1} else Submodule.span R {s}

set_option backward.isDefEq.respectTransparency false in
/-- `R ⊕ R√5` is strongly `ℤ/2`-graded when `5` is a unit: Hopf–Galois for `R[ℤ/2]` (Ulbrich). -/
theorem sqrt_five_strongly_graded (s : A) (hs : s * s = algebraMap R A 5) (h5 : IsUnit (5 : R))
    (g h : ZMod 2) : sqrtFiveGrading (R := R) s g * sqrtFiveGrading s h =
      sqrtFiveGrading s (g + h) := by
  obtain ⟨w, hw⟩ := h5.exists_left_inv
  have h1 : (1 : ZMod 2) ≠ 0 := by decide
  have h11 : (1 : ZMod 2) + 1 = 0 := by decide
  apply strongly_graded_of_one_le
  · intro g h
    fin_cases g <;> fin_cases h <;>
      simp only [sqrtFiveGrading, Fin.zero_eta, Fin.mk_one, zero_add, add_zero, h11, h1,
        if_true, if_false, ↓reduceIte, Submodule.span_mul_span, Set.singleton_mul_singleton,
        mul_one, one_mul, le_refl]
    rw [Submodule.span_le, Set.singleton_subset_iff, hs, Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
  · intro g
    have e0 : sqrtFiveGrading (R := R) s 0 = Submodule.span R {1} := if_pos rfl
    have e1 : sqrtFiveGrading (R := R) s 1 = Submodule.span R {s} := if_neg h1
    rw [Submodule.one_le]
    rcases (by decide : ∀ g : ZMod 2, g = 0 ∨ g = 1) g with rfl | rfl
    · rw [neg_zero, e0]
      have := Submodule.mul_mem_mul (Submodule.mem_span_singleton_self (R := R) (1 : A))
        (Submodule.mem_span_singleton_self (R := R) (1 : A))
      rwa [mul_one] at this
    · rw [show -(1 : ZMod 2) = 1 by decide, e1]
      have : (1 : A) = (w • s) * s := by
        rw [smul_mul_assoc, hs, Algebra.smul_def, ← map_mul, hw, map_one]
      rw [this]
      exact Submodule.mul_mem_mul (Submodule.smul_mem _ _ (Submodule.subset_span rfl))
        (Submodule.subset_span rfl)

end SqrtFive

end QOU.QuantumGroup.GreitherPareigis
