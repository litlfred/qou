/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Operator, Multipole, and Comparison-Boundary Completeness

Stage-`T2` algebraic completeness proofs showing that the multipole invariants, two-fermion
central spin-isospin exchange operators, and bare-vs-neutral comparison-boundary decompositions
used in the nuclear and mass sectors exhaust their respective symmetry algebras without empirical
patches or omitted terms:

1. **$W(A_3) \cong S_4 \cong T_d$ Chevalley fundamental invariant completeness (`degrees {2, 3, 4}`):**
   On the trace-zero $A_3$ root hyperplane $e_1 = x_1 + x_2 + x_3 + x_4 = 0$
   ($\Lambda_{\mathrm{FCC}} \otimes R$), the elementary symmetric polynomials $(e_2, e_3, e_4)$
   determine $p_1 = 0$, $p_2 = -2 e_2$, $p_3 = 3 e_3$, $p_4 = 2 e_2^2 - 4 e_4$,
   $p_5 = -5 e_2 e_3$, $p_6 = -2 e_2^3 + 3 e_3^2 + 6 e_2 e_4$, and satisfy the Newton-Vieta
   recurrence $p_{k+4} = -e_2 p_{k+2} + e_3 p_{k+1} - e_4 p_k$ for all $k \in \mathbb{N}$.
   Consequently every power sum $p_k$ ($k \in \mathbb{N}$) lies inductively in
   `Subring.closure {e_2, e_3, e_4}`: quadrupole ($L = 2$), octupole ($L = 3$), and
   hexadecapole ($L = 4$) exhaust all independent $W(A_3)$-symmetric polynomial invariants on
   $\Lambda_{\mathrm{FCC}}$, with zero independent generator at $L \ge 5$.
2. **Two-fermion spin-isospin centralizer basis completeness (`rank = 4`):**
   Over `[CommRing R]`, the four cleared Wigner supermultiplet projectors
   $4 e_{ab} = (1 \pm P_\sigma)(1 \pm P_\tau)$ on commuting involutions
   ($P_\sigma^2 = 1, P_\tau^2 = 1$) satisfy pairwise orthogonality, cleared idempotence
   $(4 e_u)^2 = 4(4 e_u)$, cleared partition of unity $\sum_u 4 e_u = 4$, and cleared spanning
   plus linear independence over the rank-4 centralizer carrier `SpinIsospinCentralizer R`
   spanned by $\{1, P_\sigma, P_\tau, P_\sigma P_\tau\}$ (Wigner, Bartlett, Heisenberg, Majorana).
3. **Typed bare-vs-neutral comparison-boundary carrier:**
   Distinct single-field structures `BareNuclearEnergy R` and `NeutralAtomicEnergy R` linked
   solely by the atomic electron-shell functor `toNeutralAtom` make bare-vs-neutral mixing a
   compile-time type error and prove `isobaric_atomic_qbeta_decomposition`.

All declarations are generic-ring algebra (`[CommRing R]` or
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `AGENTS.md` §7c) with zero division,
zero `sorry`, and zero custom axioms.

-- Ref: [humphreys1990] https://doi.org/10.1017/CBO9780511623646
-- Ref: [macdonald1995]
-- Ref: [stanley1999]
-- Ref: [wigner1937] https://doi.org/10.1103/PhysRev.51.106
-/

set_option autoImplicit false

namespace QOU.Core.OperatorAndMultipoleCompleteness

section ChevalleyA3MultipoleCompleteness

variable {R : Type*} [CommRing R]

/-- Degree-1 elementary symmetric polynomial $e_1 = x_1 + x_2 + x_3 + x_4$ on $R^4$. -/
def elemSym1 (x1 x2 x3 x4 : R) : R :=
  x1 + x2 + x3 + x4

/-- Degree-2 elementary symmetric polynomial $e_2$ (quadrupole $W(A_3)$ generator). -/
def elemSym2 (x1 x2 x3 x4 : R) : R :=
  x1 * x2 + x1 * x3 + x1 * x4 + x2 * x3 + x2 * x4 + x3 * x4

/-- Degree-3 elementary symmetric polynomial $e_3$ (octupole $W(A_3)$ generator). -/
def elemSym3 (x1 x2 x3 x4 : R) : R :=
  x1 * x2 * x3 + x1 * x2 * x4 + x1 * x3 * x4 + x2 * x3 * x4

/-- Degree-4 elementary symmetric polynomial $e_4$ (hexadecapole $W(A_3)$ generator). -/
def elemSym4 (x1 x2 x3 x4 : R) : R :=
  x1 * x2 * x3 * x4

/-- Degree-$k$ four-coordinate power sum $p_k = x_1^k + x_2^k + x_3^k + x_4^k$. -/
def powerSum (k : ℕ) (x1 x2 x3 x4 : R) : R :=
  x1 ^ k + x2 ^ k + x3 ^ k + x4 ^ k

/-- Adjacent $S_4$ transposition invariance of $(e_2, e_3, e_4)$ and $p_k$. -/
theorem elemSym_and_powerSum_swap12 (k : ℕ) (x1 x2 x3 x4 : R) :
    elemSym2 x2 x1 x3 x4 = elemSym2 x1 x2 x3 x4 ∧
      elemSym3 x2 x1 x3 x4 = elemSym3 x1 x2 x3 x4 ∧
      elemSym4 x2 x1 x3 x4 = elemSym4 x1 x2 x3 x4 ∧
      powerSum k x2 x1 x3 x4 = powerSum k x1 x2 x3 x4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [elemSym2, elemSym3, elemSym4, powerSum] <;> ring

/-- Adjacent transposition $(2\,3)$ invariance of $(e_2, e_3, e_4)$ and $p_k$. -/
theorem elemSym_and_powerSum_swap23 (k : ℕ) (x1 x2 x3 x4 : R) :
    elemSym2 x1 x3 x2 x4 = elemSym2 x1 x2 x3 x4 ∧
      elemSym3 x1 x3 x2 x4 = elemSym3 x1 x2 x3 x4 ∧
      elemSym4 x1 x3 x2 x4 = elemSym4 x1 x2 x3 x4 ∧
      powerSum k x1 x3 x2 x4 = powerSum k x1 x2 x3 x4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [elemSym2, elemSym3, elemSym4, powerSum] <;> ring

/-- Adjacent transposition $(3\,4)$ invariance of $(e_2, e_3, e_4)$ and $p_k$. -/
theorem elemSym_and_powerSum_swap34 (k : ℕ) (x1 x2 x3 x4 : R) :
    elemSym2 x1 x2 x4 x3 = elemSym2 x1 x2 x3 x4 ∧
      elemSym3 x1 x2 x4 x3 = elemSym3 x1 x2 x3 x4 ∧
      elemSym4 x1 x2 x4 x3 = elemSym4 x1 x2 x3 x4 ∧
      powerSum k x1 x2 x4 x3 = powerSum k x1 x2 x3 x4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [elemSym2, elemSym3, elemSym4, powerSum] <;> ring

/-- Zeroth power sum $p_0 = 4$. -/
theorem powerSum_zero (x1 x2 x3 x4 : R) :
    powerSum 0 x1 x2 x3 x4 = 4 := by
  unfold powerSum
  ring

/-- Unconditional four-variable Vieta quartic relation on each coordinate. -/
theorem vieta_quartic_unconditional (x1 x2 x3 x4 : R) :
    (x1 ^ 4 - elemSym1 x1 x2 x3 x4 * x1 ^ 3 + elemSym2 x1 x2 x3 x4 * x1 ^ 2 -
        elemSym3 x1 x2 x3 x4 * x1 + elemSym4 x1 x2 x3 x4 = 0) ∧
      (x2 ^ 4 - elemSym1 x1 x2 x3 x4 * x2 ^ 3 + elemSym2 x1 x2 x3 x4 * x2 ^ 2 -
        elemSym3 x1 x2 x3 x4 * x2 + elemSym4 x1 x2 x3 x4 = 0) ∧
      (x3 ^ 4 - elemSym1 x1 x2 x3 x4 * x3 ^ 3 + elemSym2 x1 x2 x3 x4 * x3 ^ 2 -
        elemSym3 x1 x2 x3 x4 * x3 + elemSym4 x1 x2 x3 x4 = 0) ∧
      (x4 ^ 4 - elemSym1 x1 x2 x3 x4 * x4 ^ 3 + elemSym2 x1 x2 x3 x4 * x4 ^ 2 -
        elemSym3 x1 x2 x3 x4 * x4 + elemSym4 x1 x2 x3 x4 = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [elemSym1, elemSym2, elemSym3, elemSym4] <;> ring

/-- Trace-zero Cayley-Hamilton / Vieta quartic on the $A_3$ hyperplane $e_1 = 0$:
each coordinate satisfies $x_i^4 = -e_2 x_i^2 + e_3 x_i - e_4$. -/
theorem vieta_quartic_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    x1 ^ 4 = -elemSym2 x1 x2 x3 x4 * x1 ^ 2 + elemSym3 x1 x2 x3 x4 * x1 - elemSym4 x1 x2 x3 x4 ∧
      x2 ^ 4 = -elemSym2 x1 x2 x3 x4 * x2 ^ 2 + elemSym3 x1 x2 x3 x4 * x2 - elemSym4 x1 x2 x3 x4 ∧
      x3 ^ 4 = -elemSym2 x1 x2 x3 x4 * x3 ^ 2 + elemSym3 x1 x2 x3 x4 * x3 - elemSym4 x1 x2 x3 x4 ∧
      x4 ^ 4 = -elemSym2 x1 x2 x3 x4 * x4 ^ 2 + elemSym3 x1 x2 x3 x4 * x4 - elemSym4 x1 x2 x3 x4 := by
  obtain ⟨h1, h2, h3, h4⟩ := vieta_quartic_unconditional x1 x2 x3 x4
  rw [he1, zero_mul, sub_zero] at h1 h2 h3 h4
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination h1
  · linear_combination h2
  · linear_combination h3
  · linear_combination h4

/-- Trace-zero Newton-Cayley-Hamilton recurrence on the $A_3$ root hyperplane:
for all $k \in \mathbb{N}$, $p_{k+4} = -e_2 p_{k+2} + e_3 p_{k+1} - e_4 p_k$. -/
theorem powerSum_add_four_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0)
    (k : ℕ) :
    powerSum (k + 4) x1 x2 x3 x4 =
      -elemSym2 x1 x2 x3 x4 * powerSum (k + 2) x1 x2 x3 x4 +
        elemSym3 x1 x2 x3 x4 * powerSum (k + 1) x1 x2 x3 x4 -
        elemSym4 x1 x2 x3 x4 * powerSum k x1 x2 x3 x4 := by
  obtain ⟨h1, h2, h3, h4⟩ := vieta_quartic_of_trace_zero he1
  unfold powerSum
  have p1 : x1 ^ (k + 4) = x1 ^ k * x1 ^ 4 := by ring
  have p2 : x2 ^ (k + 4) = x2 ^ k * x2 ^ 4 := by ring
  have p3 : x3 ^ (k + 4) = x3 ^ k * x3 ^ 4 := by ring
  have p4 : x4 ^ (k + 4) = x4 ^ k * x4 ^ 4 := by ring
  rw [p1, p2, p3, p4, h1, h2, h3, h4]
  ring

/-- On $e_1 = 0$, $p_1 = 0$. -/
theorem powerSum_one_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 1 x1 x2 x3 x4 = 0 := by
  unfold powerSum elemSym1 at *
  linear_combination he1

/-- On $e_1 = 0$, $p_2 = -2 e_2$. -/
theorem powerSum_two_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 2 x1 x2 x3 x4 = -2 * elemSym2 x1 x2 x3 x4 := by
  unfold powerSum elemSym2 elemSym1 at *
  linear_combination (x1 + x2 + x3 + x4) * he1

/-- On $e_1 = 0$, $p_3 = 3 e_3$. -/
theorem powerSum_three_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 3 x1 x2 x3 x4 = 3 * elemSym3 x1 x2 x3 x4 := by
  have hnewton :
      powerSum 3 x1 x2 x3 x4 - 3 * elemSym3 x1 x2 x3 x4 =
        elemSym1 x1 x2 x3 x4 * (powerSum 2 x1 x2 x3 x4 - elemSym2 x1 x2 x3 x4) := by
    unfold powerSum elemSym1 elemSym2 elemSym3
    ring
  rw [he1, zero_mul, sub_eq_zero] at hnewton
  exact hnewton

/-- On $e_1 = 0$, $p_4 = 2 e_2^2 - 4 e_4$. -/
theorem powerSum_four_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 4 x1 x2 x3 x4 = 2 * elemSym2 x1 x2 x3 x4 ^ 2 - 4 * elemSym4 x1 x2 x3 x4 := by
  have h4 := powerSum_add_four_of_trace_zero he1 0
  simp only [zero_add] at h4
  rw [h4, powerSum_two_of_trace_zero he1, powerSum_one_of_trace_zero he1, powerSum_zero]
  ring

/-- On $e_1 = 0$, $p_5 = -5 e_2 e_3$ (no degree-5 independent invariant exists on $\Lambda_{\mathrm{FCC}}$). -/
theorem powerSum_five_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 5 x1 x2 x3 x4 = -5 * elemSym2 x1 x2 x3 x4 * elemSym3 x1 x2 x3 x4 := by
  have h5 := powerSum_add_four_of_trace_zero he1 1
  rw [show (1 : ℕ) + 4 = 5 by rfl, show (1 : ℕ) + 2 = 3 by rfl, show (1 : ℕ) + 1 = 2 by rfl] at h5
  rw [h5, powerSum_three_of_trace_zero he1, powerSum_two_of_trace_zero he1,
    powerSum_one_of_trace_zero he1]
  ring

/-- On $e_1 = 0$, $p_6 = -2 e_2^3 + 3 e_3^2 + 6 e_2 e_4$. -/
theorem powerSum_six_of_trace_zero {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    powerSum 6 x1 x2 x3 x4 =
      -2 * elemSym2 x1 x2 x3 x4 ^ 3 + 3 * elemSym3 x1 x2 x3 x4 ^ 2 +
        6 * elemSym2 x1 x2 x3 x4 * elemSym4 x1 x2 x3 x4 := by
  have h6 := powerSum_add_four_of_trace_zero he1 2
  rw [show (2 : ℕ) + 4 = 6 by rfl, show (2 : ℕ) + 2 = 4 by rfl, show (2 : ℕ) + 1 = 3 by rfl] at h6
  rw [h6, powerSum_four_of_trace_zero he1, powerSum_three_of_trace_zero he1,
    powerSum_two_of_trace_zero he1]
  ring

/-- The Chevalley invariant subring $\mathbb{Z}[e_2, e_3, e_4] \subseteq R$ generated by the
quadrupole, octupole, and hexadecapole $W(A_3)$ invariants. -/
def chevalleySubringA3 (x1 x2 x3 x4 : R) : Subring R :=
  Subring.closure ({elemSym2 x1 x2 x3 x4, elemSym3 x1 x2 x3 x4, elemSym4 x1 x2 x3 x4} : Set R)

/-- **Chevalley $W(A_3)$ power-sum completeness (`degrees {2, 3, 4}`).**
On the trace-zero $A_3$ hyperplane $e_1 = 0$, every power sum $p_k$ ($k \in \mathbb{N}$) lies in
the subring generated over $\mathbb{Z}$ by $(e_2, e_3, e_4)$. -/
theorem powerSum_mem_chevalleySubringA3 {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0) :
    ∀ k : ℕ, powerSum k x1 x2 x3 x4 ∈ chevalleySubringA3 x1 x2 x3 x4
  | 0 => by
      rw [powerSum_zero]
      have h1 : (1 : R) ∈ chevalleySubringA3 x1 x2 x3 x4 := (chevalleySubringA3 x1 x2 x3 x4).one_mem
      have h2 : (1 : R) + 1 ∈ chevalleySubringA3 x1 x2 x3 x4 :=
        (chevalleySubringA3 x1 x2 x3 x4).add_mem h1 h1
      have h4 : ((1 : R) + 1) + (1 + 1) ∈ chevalleySubringA3 x1 x2 x3 x4 :=
        (chevalleySubringA3 x1 x2 x3 x4).add_mem h2 h2
      have eq4 : ((1 : R) + 1) + (1 + 1) = 4 := by ring
      rwa [eq4] at h4
  | 1 => by
      rw [powerSum_one_of_trace_zero he1]
      exact (chevalleySubringA3 x1 x2 x3 x4).zero_mem
  | 2 => by
      rw [powerSum_two_of_trace_zero he1]
      have he2 : elemSym2 x1 x2 x3 x4 ∈ chevalleySubringA3 x1 x2 x3 x4 :=
        Subring.subset_closure (by simp)
      have hsum : -(elemSym2 x1 x2 x3 x4 + elemSym2 x1 x2 x3 x4) ∈
          chevalleySubringA3 x1 x2 x3 x4 :=
        (chevalleySubringA3 x1 x2 x3 x4).neg_mem ((chevalleySubringA3 x1 x2 x3 x4).add_mem he2 he2)
      have heq : -(elemSym2 x1 x2 x3 x4 + elemSym2 x1 x2 x3 x4) = -2 * elemSym2 x1 x2 x3 x4 := by
        ring
      rwa [heq] at hsum
  | 3 => by
      rw [powerSum_three_of_trace_zero he1]
      have he3 : elemSym3 x1 x2 x3 x4 ∈ chevalleySubringA3 x1 x2 x3 x4 :=
        Subring.subset_closure (by simp)
      have hsum : elemSym3 x1 x2 x3 x4 + elemSym3 x1 x2 x3 x4 + elemSym3 x1 x2 x3 x4 ∈
          chevalleySubringA3 x1 x2 x3 x4 :=
        (chevalleySubringA3 x1 x2 x3 x4).add_mem
          ((chevalleySubringA3 x1 x2 x3 x4).add_mem he3 he3) he3
      have heq : elemSym3 x1 x2 x3 x4 + elemSym3 x1 x2 x3 x4 + elemSym3 x1 x2 x3 x4 =
          3 * elemSym3 x1 x2 x3 x4 := by
        ring
      rwa [heq] at hsum
  | k + 4 => by
      rw [powerSum_add_four_of_trace_zero he1 k]
      let S := chevalleySubringA3 x1 x2 x3 x4
      have he2 : elemSym2 x1 x2 x3 x4 ∈ S := Subring.subset_closure (by simp)
      have he3 : elemSym3 x1 x2 x3 x4 ∈ S := Subring.subset_closure (by simp)
      have he4 : elemSym4 x1 x2 x3 x4 ∈ S := Subring.subset_closure (by simp)
      have ih2 : powerSum (k + 2) x1 x2 x3 x4 ∈ S := powerSum_mem_chevalleySubringA3 he1 (k + 2)
      have ih1 : powerSum (k + 1) x1 x2 x3 x4 ∈ S := powerSum_mem_chevalleySubringA3 he1 (k + 1)
      have ih0 : powerSum k x1 x2 x3 x4 ∈ S := powerSum_mem_chevalleySubringA3 he1 k
      exact S.sub_mem
        (S.add_mem (S.mul_mem (S.neg_mem he2) ih2) (S.mul_mem he3 ih1))
        (S.mul_mem he4 ih0)

end ChevalleyA3MultipoleCompleteness

section SpinIsospinCentralizerCompleteness

variable {R : Type*} [CommRing R]

/-- Cleared Wigner supermultiplet projector $4 e_{11} = (1 + P_\sigma)(1 + P_\tau)$
(spin-triplet, isospin-triplet channel). -/
def wignerProj11 (ps pt : R) : R :=
  (1 + ps) * (1 + pt)

/-- Cleared Wigner supermultiplet projector $4 e_{10} = (1 + P_\sigma)(1 - P_\tau)$
(spin-triplet, isospin-singlet deuteron channel). -/
def wignerProj10 (ps pt : R) : R :=
  (1 + ps) * (1 - pt)

/-- Cleared Wigner supermultiplet projector $4 e_{01} = (1 - P_\sigma)(1 + P_\tau)$
(spin-singlet, isospin-triplet dinucleon channel). -/
def wignerProj01 (ps pt : R) : R :=
  (1 - ps) * (1 + pt)

/-- Cleared Wigner supermultiplet projector $4 e_{00} = (1 - P_\sigma)(1 - P_\tau)$
(spin-singlet, isospin-singlet channel). -/
def wignerProj00 (ps pt : R) : R :=
  (1 - ps) * (1 - pt)

/-- Cleared partition of unity: $4 e_{11} + 4 e_{10} + 4 e_{01} + 4 e_{00} = 4$. -/
theorem wignerProj_partition_of_unity (ps pt : R) :
    wignerProj11 ps pt + wignerProj10 ps pt + wignerProj01 ps pt + wignerProj00 ps pt = 4 := by
  unfold wignerProj11 wignerProj10 wignerProj01 wignerProj00
  ring

/-- Pairwise orthogonality of all distinct cleared Wigner supermultiplet projectors when
$P_\sigma^2 = 1$ and $P_\tau^2 = 1$. -/
theorem wignerProj_pairwise_orthogonal {ps pt : R} (hps : ps ^ 2 = 1) (hpt : pt ^ 2 = 1) :
    wignerProj11 ps pt * wignerProj10 ps pt = 0 ∧
      wignerProj11 ps pt * wignerProj01 ps pt = 0 ∧
      wignerProj11 ps pt * wignerProj00 ps pt = 0 ∧
      wignerProj10 ps pt * wignerProj01 ps pt = 0 ∧
      wignerProj10 ps pt * wignerProj00 ps pt = 0 ∧
      wignerProj01 ps pt * wignerProj00 ps pt = 0 := by
  unfold wignerProj11 wignerProj10 wignerProj01 wignerProj00
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination -(1 + ps) ^ 2 * hpt
  · linear_combination -(1 + pt) ^ 2 * hps
  · linear_combination -(1 - pt ^ 2) * hps
  · linear_combination -(1 - pt ^ 2) * hps
  · linear_combination -(1 - pt) ^ 2 * hps
  · linear_combination -(1 - ps) ^ 2 * hpt

/-- Cleared idempotence $(4 e_{ab})^2 = 4 (4 e_{ab})$ for all four spin-isospin channels. -/
theorem wignerProj_cleared_idempotent {ps pt : R} (hps : ps ^ 2 = 1) (hpt : pt ^ 2 = 1) :
    wignerProj11 ps pt ^ 2 = 4 * wignerProj11 ps pt ∧
      wignerProj10 ps pt ^ 2 = 4 * wignerProj10 ps pt ∧
      wignerProj01 ps pt ^ 2 = 4 * wignerProj01 ps pt ∧
      wignerProj00 ps pt ^ 2 = 4 * wignerProj00 ps pt := by
  unfold wignerProj11 wignerProj10 wignerProj01 wignerProj00
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (1 + pt) ^ 2 * hps + 2 * (1 + ps) * hpt
  · linear_combination (1 - pt) ^ 2 * hps + 2 * (1 + ps) * hpt
  · linear_combination (1 + pt) ^ 2 * hps + 2 * (1 - ps) * hpt
  · linear_combination (1 - pt) ^ 2 * hps + 2 * (1 - ps) * hpt

/-- Cleared reconstruction of the four classical exchange operators
$\{1, P_\sigma, P_\tau, P_\sigma P_\tau\}$ (Wigner, Bartlett, Heisenberg, Majorana) from the four
Wigner projectors. -/
theorem exchange_operators_from_wignerProj (ps pt : R) :
    wignerProj11 ps pt + wignerProj10 ps pt + wignerProj01 ps pt + wignerProj00 ps pt = 4 * 1 ∧
      wignerProj11 ps pt + wignerProj10 ps pt - wignerProj01 ps pt - wignerProj00 ps pt =
        4 * ps ∧
      wignerProj11 ps pt - wignerProj10 ps pt + wignerProj01 ps pt - wignerProj00 ps pt =
        4 * pt ∧
      wignerProj11 ps pt - wignerProj10 ps pt - wignerProj01 ps pt + wignerProj00 ps pt =
        4 * (ps * pt) := by
  unfold wignerProj11 wignerProj10 wignerProj01 wignerProj00
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Rank-4 carrier $R[\mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}]$ of the two-fermion
central spin-isospin algebra $c_W \cdot 1 + c_B P_\sigma + c_H P_\tau + c_M P_\sigma P_\tau$. -/
@[ext]
structure SpinIsospinCentralizer (R : Type*) where
  /-- Wigner ($1$) coefficient. -/
  cW : R
  /-- Bartlett ($P_\sigma$) coefficient. -/
  cB : R
  /-- Heisenberg ($P_\tau$) coefficient. -/
  cH : R
  /-- Majorana-exchange ($P_\sigma P_\tau = -P_x$) coefficient. -/
  cM : R
  deriving DecidableEq

namespace SpinIsospinCentralizer

/-- Zero element of the two-fermion spin-isospin centralizer. -/
def zero : SpinIsospinCentralizer R := ⟨0, 0, 0, 0⟩

/-- Addition in the two-fermion spin-isospin centralizer. -/
def add (x y : SpinIsospinCentralizer R) : SpinIsospinCentralizer R :=
  ⟨x.cW + y.cW, x.cB + y.cB, x.cH + y.cH, x.cM + y.cM⟩

/-- Scalar multiplication on `SpinIsospinCentralizer R`. -/
def smul (r : R) (x : SpinIsospinCentralizer R) : SpinIsospinCentralizer R :=
  ⟨r * x.cW, r * x.cB, r * x.cH, r * x.cM⟩

/-- Multiplication induced by $P_\sigma^2 = 1$, $P_\tau^2 = 1$, $P_\sigma P_\tau = P_\tau P_\sigma$. -/
def mul (x y : SpinIsospinCentralizer R) : SpinIsospinCentralizer R :=
  ⟨x.cW * y.cW + x.cB * y.cB + x.cH * y.cH + x.cM * y.cM,
   x.cW * y.cB + x.cB * y.cW + x.cH * y.cM + x.cM * y.cH,
   x.cW * y.cH + x.cH * y.cW + x.cB * y.cM + x.cM * y.cB,
   x.cW * y.cM + x.cM * y.cW + x.cB * y.cH + x.cH * y.cB⟩

/-- Wigner identity generator $1$. -/
def one : SpinIsospinCentralizer R := ⟨1, 0, 0, 0⟩

/-- Bartlett spin-exchange generator $P_\sigma$. -/
def pSigma : SpinIsospinCentralizer R := ⟨0, 1, 0, 0⟩

/-- Heisenberg isospin-exchange generator $P_\tau$. -/
def pTau : SpinIsospinCentralizer R := ⟨0, 0, 1, 0⟩

/-- Spin-isospin product generator $P_\sigma P_\tau$ ($= -P_x$ on antisymmetric states). -/
def pSigmaTau : SpinIsospinCentralizer R := ⟨0, 0, 0, 1⟩

/-- Cleared projector $4 e_{11} = 1 + P_\sigma + P_\tau + P_\sigma P_\tau$ in the centralizer. -/
def proj11 : SpinIsospinCentralizer R := ⟨1, 1, 1, 1⟩

/-- Cleared projector $4 e_{10} = 1 + P_\sigma - P_\tau - P_\sigma P_\tau$ in the centralizer. -/
def proj10 : SpinIsospinCentralizer R := ⟨1, 1, -1, -1⟩

/-- Cleared projector $4 e_{01} = 1 - P_\sigma + P_\tau - P_\sigma P_\tau$ in the centralizer. -/
def proj01 : SpinIsospinCentralizer R := ⟨1, -1, 1, -1⟩

/-- Cleared projector $4 e_{00} = 1 - P_\sigma - P_\tau + P_\sigma P_\tau$ in the centralizer. -/
def proj00 : SpinIsospinCentralizer R := ⟨1, -1, -1, 1⟩

/-- Involution and commutativity laws $P_\sigma^2 = 1$, $P_\tau^2 = 1$,
$P_\sigma P_\tau = pSigmaTau = P_\tau P_\sigma$. -/
theorem generator_relations :
    mul (pSigma (R := R)) pSigma = one ∧
      mul (pTau (R := R)) pTau = one ∧
      mul (pSigma (R := R)) pTau = pSigmaTau ∧
      mul (pTau (R := R)) pSigma = pSigmaTau := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [mul, pSigma, pTau, pSigmaTau, one]

/-- **Cleared spanning of the two-fermion centralizer by the four Wigner projectors.**
Every element $x \in \mathrm{SpinIsospinCentralizer}\,R$ satisfies
$4 x = \lambda_{11}(4 e_{11}) + \lambda_{10}(4 e_{10}) + \lambda_{01}(4 e_{01}) + \lambda_{00}(4 e_{00})$. -/
theorem four_smul_eq_proj_sum (x : SpinIsospinCentralizer R) :
    smul 4 x =
      add
        (add (smul (x.cW + x.cB + x.cH + x.cM) proj11)
             (smul (x.cW + x.cB - x.cH - x.cM) proj10))
        (add (smul (x.cW - x.cB + x.cH - x.cM) proj01)
             (smul (x.cW - x.cB - x.cH + x.cM) proj00)) := by
  ext <;> simp [smul, add, proj11, proj10, proj01, proj00] <;> ring

/-- **Cleared linear independence of the four Wigner supermultiplet projectors.**
Any vanishing linear combination $\sum a_{uv} (4 e_{uv}) = 0$ satisfies $4 a_{uv} = 0$ on all
four channels (and hence $a_{uv} = 0$ whenever $4$ is torsion-free on $R$). -/
theorem proj_cleared_linear_independent {a11 a10 a01 a00 : R}
    (h : add (add (smul a11 proj11) (smul a10 proj10))
             (add (smul a01 proj01) (smul a00 proj00)) = zero) :
    4 * a11 = 0 ∧ 4 * a10 = 0 ∧ 4 * a01 = 0 ∧ 4 * a00 = 0 := by
  have hW : a11 * 1 + a10 * 1 + (a01 * 1 + a00 * 1) = 0 := congrArg cW h
  have hB : a11 * 1 + a10 * 1 + (a01 * (-1) + a00 * (-1)) = 0 := congrArg cB h
  have hH : a11 * 1 + a10 * (-1) + (a01 * 1 + a00 * (-1)) = 0 := congrArg cH h
  have hM : a11 * 1 + a10 * (-1) + (a01 * (-1) + a00 * 1) = 0 := congrArg cM h
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hW + hB + hH + hM
  · linear_combination hW + hB - hH - hM
  · linear_combination hW - hB + hH - hM
  · linear_combination hW - hB - hH + hM

/-- Exact linear independence of $\{1, P_\sigma, P_\tau, P_\sigma P_\tau\}$ over any `[CommRing R]`. -/
theorem exchange_basis_linear_independent (aW aB aH aM : R) :
    add (add (smul aW one) (smul aB pSigma))
        (add (smul aH pTau) (smul aM pSigmaTau)) = zero ↔
      aW = 0 ∧ aB = 0 ∧ aH = 0 ∧ aM = 0 := by
  constructor
  · intro h
    have hW := congrArg cW h
    have hB := congrArg cB h
    have hH := congrArg cH h
    have hM := congrArg cM h
    simp only [add, smul, one, pSigma, pTau, pSigmaTau, zero, mul_one, mul_zero, add_zero,
      zero_add] at hW hB hH hM
    exact ⟨hW, hB, hH, hM⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    ext <;> simp [add, smul, one, pSigma, pTau, pSigmaTau, zero]

end SpinIsospinCentralizer

end SpinIsospinCentralizerCompleteness

section TypedComparisonBoundary

/-- Nominal energy carrier for a bare nucleus (zero atomic electrons attached). -/
@[ext]
structure BareNuclearEnergy (R : Type*) where
  /-- Bare nuclear rest energy in the chosen ring `R`. -/
  val : R
  deriving DecidableEq

/-- Nominal energy carrier for a neutral atom ($Z$ bound electrons attached).
Distinct from `BareNuclearEnergy R` so bare-vs-neutral mixing is a compile-time type error. -/
@[ext]
structure NeutralAtomicEnergy (R : Type*) where
  /-- Neutral atomic rest energy in the chosen ring `R`. -/
  val : R
  deriving DecidableEq

/-- Explicit neutral-atom dress functor: attaches $Z$ electron rest masses $Z m_e$ and subtracts
the total atomic electron-shell binding energy $B_e(Z)$. -/
def toNeutralAtom {R : Type*} [CommRing R] (E_nuc : BareNuclearEnergy R) (Z : ℕ)
    (m_e B_elec : R) : NeutralAtomicEnergy R :=
  ⟨E_nuc.val + (Z : R) * m_e - B_elec⟩

/-- Bare nuclear $\beta^-$ release energy $Q_{\beta^-}^{\mathrm{nuc}} = E_{\mathrm{nuc}}(A, Z) -
E_{\mathrm{nuc}}(A, Z + 1) - m_e$. -/
def bareNuclearQBeta {R : Type*} [CommRing R] (E_parent E_daughter : BareNuclearEnergy R)
    (m_e : R) : R :=
  E_parent.val - E_daughter.val - m_e

/-- Neutral-atom mass-table $\beta^-$ release energy
$Q_{\beta^-}^{\mathrm{atom}} = M_{\mathrm{atom}}(A, Z) - M_{\mathrm{atom}}(A, Z + 1)$. -/
def neutralAtomicQBeta {R : Type*} [CommRing R]
    (M_parent M_daughter : NeutralAtomicEnergy R) : R :=
  M_parent.val - M_daughter.val

/-- **Typed bare-vs-neutral isobaric $Q_{\beta^-}$ boundary decomposition.**
Passing bare nuclear parent and daughter energies through `toNeutralAtom` cancels $Z$ spectator
electron rest masses, generates the $-m_e$ emitted-electron rest energy automatically, and shifts
$Q_{\beta^-}$ by the exact atomic electron-shell rearrangement $\Delta B_e(Z) = B_e(Z+1) - B_e(Z)$. -/
theorem isobaric_atomic_qbeta_decomposition {R : Type*} [CommRing R]
    (E_parent E_daughter : BareNuclearEnergy R) (Z : ℕ) (m_e B_elec_Z B_elec_Z1 : R) :
    neutralAtomicQBeta (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_daughter (Z + 1) m_e B_elec_Z1) =
      bareNuclearQBeta E_parent E_daughter m_e + (B_elec_Z1 - B_elec_Z) := by
  unfold neutralAtomicQBeta toNeutralAtom bareNuclearQBeta
  push_cast
  ring

/-- When atomic electron binding grows strictly with nuclear charge ($B_e(Z) < B_e(Z + 1)$),
the neutral-atom mass-table $Q_{\beta^-}^{\mathrm{atom}}$ strictly exceeds the bare nuclear
$Q_{\beta^-}^{\mathrm{nuc}}$. -/
theorem isobaric_atomic_qbeta_gt_bare {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (E_parent E_daughter : BareNuclearEnergy R) (Z : ℕ)
    (m_e B_elec_Z B_elec_Z1 : R) (hB : B_elec_Z < B_elec_Z1) :
    bareNuclearQBeta E_parent E_daughter m_e <
      neutralAtomicQBeta (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_daughter (Z + 1) m_e B_elec_Z1) := by
  rw [isobaric_atomic_qbeta_decomposition]
  linarith

end TypedComparisonBoundary

section MobiusConnectedCumulants

variable {R : Type*} [CommRing R]

/-- Connected two-body Boolean-lattice Möbius cumulant $\kappa_2(L_{12}, L_1, L_2) = L_{12} - L_1 - L_2$. -/
def mobiusCum2 (L12 L1 L2 : R) : R :=
  L12 - L1 - L2

/-- Connected three-body Boolean-lattice Möbius cumulant
$\kappa_3 = L_{123} - (L_{12} + L_{13} + L_{23}) + (L_1 + L_2 + L_3)$. -/
def mobiusCum3 (L123 L12 L13 L23 L1 L2 L3 : R) : R :=
  L123 - (L12 + L13 + L23) + (L1 + L2 + L3)

/-- **Three-body Boolean-lattice Möbius reconstruction and disconnected-split vanishing.**
Every three-component functional $L_{123}$ decomposes into one-body, connected two-body, and
connected three-body Möbius cumulants without remainder, and whenever body $1$ decouples additively
from $\{2, 3\}$ ($L_{12} = L_1 + L_2$, $L_{13} = L_1 + L_3$, $L_{123} = L_1 + L_{23}$), all mixed
connected cumulants touching body $1$ vanish identically. -/
theorem mobius_three_body_reconstruction_and_cluster_vanishing
    (L123 L12 L13 L23 L1 L2 L3 : R) :
    ((L1 + L2 + L3) +
        (mobiusCum2 L12 L1 L2 + mobiusCum2 L13 L1 L3 + mobiusCum2 L23 L2 L3) +
        mobiusCum3 L123 L12 L13 L23 L1 L2 L3 = L123) ∧
      ((L12 = L1 + L2 ∧ L13 = L1 + L3 ∧ L123 = L1 + L23) →
        mobiusCum2 L12 L1 L2 = 0 ∧
          mobiusCum2 L13 L1 L3 = 0 ∧
          mobiusCum3 L123 L12 L13 L23 L1 L2 L3 = 0) := by
  constructor
  · unfold mobiusCum2 mobiusCum3
    ring
  · rintro ⟨h12, h13, h123⟩
    unfold mobiusCum2 mobiusCum3
    rw [h12, h13, h123]
    refine ⟨?_, ?_, ?_⟩ <;> ring

end MobiusConnectedCumulants

/-- **Bundled Stage-`T2` operator, multipole, Möbius-cumulant, and comparison-boundary completeness package.** -/
theorem operator_and_multipole_completeness_package {R : Type*} [CommRing R]
    {x1 x2 x3 x4 : R} (he1 : elemSym1 x1 x2 x3 x4 = 0)
    {ps pt : R} (hps : ps ^ 2 = 1) (hpt : pt ^ 2 = 1)
    (x : SpinIsospinCentralizer R)
    (L123 L12 L13 L23 L1 L2 L3 : R)
    (E_parent E_daughter : BareNuclearEnergy R) (Z : ℕ) (m_e B_elec_Z B_elec_Z1 : R) :
    (∀ k : ℕ, powerSum (k + 4) x1 x2 x3 x4 =
        -elemSym2 x1 x2 x3 x4 * powerSum (k + 2) x1 x2 x3 x4 +
          elemSym3 x1 x2 x3 x4 * powerSum (k + 1) x1 x2 x3 x4 -
          elemSym4 x1 x2 x3 x4 * powerSum k x1 x2 x3 x4 ∧
      powerSum k x1 x2 x3 x4 ∈ chevalleySubringA3 x1 x2 x3 x4) ∧
    (wignerProj11 ps pt + wignerProj10 ps pt + wignerProj01 ps pt + wignerProj00 ps pt = 4 ∧
      (wignerProj11 ps pt ^ 2 = 4 * wignerProj11 ps pt ∧
        wignerProj10 ps pt ^ 2 = 4 * wignerProj10 ps pt ∧
        wignerProj01 ps pt ^ 2 = 4 * wignerProj01 ps pt ∧
        wignerProj00 ps pt ^ 2 = 4 * wignerProj00 ps pt) ∧
      SpinIsospinCentralizer.smul 4 x =
        SpinIsospinCentralizer.add
          (SpinIsospinCentralizer.add
            (SpinIsospinCentralizer.smul (x.cW + x.cB + x.cH + x.cM) SpinIsospinCentralizer.proj11)
            (SpinIsospinCentralizer.smul (x.cW + x.cB - x.cH - x.cM) SpinIsospinCentralizer.proj10))
          (SpinIsospinCentralizer.add
            (SpinIsospinCentralizer.smul (x.cW - x.cB + x.cH - x.cM) SpinIsospinCentralizer.proj01)
            (SpinIsospinCentralizer.smul (x.cW - x.cB - x.cH + x.cM) SpinIsospinCentralizer.proj00))) ∧
    (((L1 + L2 + L3) +
        (mobiusCum2 L12 L1 L2 + mobiusCum2 L13 L1 L3 + mobiusCum2 L23 L2 L3) +
        mobiusCum3 L123 L12 L13 L23 L1 L2 L3 = L123) ∧
      ((L12 = L1 + L2 ∧ L13 = L1 + L3 ∧ L123 = L1 + L23) →
        mobiusCum2 L12 L1 L2 = 0 ∧
          mobiusCum2 L13 L1 L3 = 0 ∧
          mobiusCum3 L123 L12 L13 L23 L1 L2 L3 = 0)) ∧
    (neutralAtomicQBeta (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_daughter (Z + 1) m_e B_elec_Z1) =
      bareNuclearQBeta E_parent E_daughter m_e + (B_elec_Z1 - B_elec_Z)) := by
  refine ⟨fun k => ⟨powerSum_add_four_of_trace_zero he1 k,
      powerSum_mem_chevalleySubringA3 he1 k⟩,
    ⟨wignerProj_partition_of_unity ps pt,
      wignerProj_cleared_idempotent hps hpt,
      SpinIsospinCentralizer.four_smul_eq_proj_sum x⟩,
    mobius_three_body_reconstruction_and_cluster_vanishing L123 L12 L13 L23 L1 L2 L3,
    isobaric_atomic_qbeta_decomposition E_parent E_daughter Z m_e B_elec_Z B_elec_Z1⟩

end QOU.Core.OperatorAndMultipoleCompleteness
