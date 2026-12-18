import MathlibExt.VoltageCount
import Mathlib.Tactic.LinearCombination


/-!
# `VoltageGraph` — Riemann–Hurwitz for voltage lifts of hypermaps

Thread "Close the Bring surface gaps", bean `qou-gu23`, stage 3b of the hypermap port.

For a hypermap `(σ, τ)` with voltages in a finite group `G` of order `n`, each cell `c` of the
base (a cycle of `σ`, of `τ` or of `στ`) contributes `n − n / m_c`, where `m_c` is the order of its
local monodromy. `branches` lists these contributions over all cells. If the base has genus `h`
and the lift has genus `g`, both connected, then

  `2 g + 2 n = 2 n h + 2 + Σ branches`  (`rh`),

which is the combinatorial Riemann–Hurwitz formula in the shape of `RH` in
`BraidKnotOctonion.IrreducibleH1ForcesGenusFour`.

No `sorry`, no axiom, no `native_decide`.

Ref: J. L. Gross and T. W. Tucker, *Topological Graph Theory*, Wiley 1987, §4.2 (branched
coverings from voltage assignments) — not held in the library.
-/

set_option autoImplicit false

namespace VoltageGraph

open Equiv VoltageLift Function
open Hypermap (numCycles)

namespace Sys

variable {G E : Type*} [Group G] [Fintype G] [Fintype E] [DecidableEq E] (s : Sys G E)

/-- The branch contributions `n − n / m_c` of the cells of tag `j`. -/
noncomputable def branch (j : Tag) : List ℕ :=
  (Finset.univ : Finset (Quotient (Perm.SameCycle.setoid (s.base j)))).toList.map
    (fun q => Fintype.card G - Fintype.card G / orderOf (mon (s.base j) (s.vol j) q.out))

/-- All branch contributions. -/
noncomputable def branches : List ℕ := s.branch .P ++ s.branch .T ++ s.branch .M

/-- A sum over `Finset.univ` does not depend on the `Fintype` instance (Lean v4.35 port: the
two sides of `branch_sum` now carry different, propositionally equal, instances). -/
theorem sum_univ_fintype_irrel {α : Type*} (i₁ i₂ : Fintype α) (f : α → ℚ) :
    @Finset.sum α ℚ _ (@Finset.univ α i₁) f = @Finset.sum α ℚ _ (@Finset.univ α i₂) f := by
  rw [Subsingleton.elim i₁ i₂]

theorem branch_sum (j : Tag) :
    ((s.branch j).sum : ℚ) =
      Fintype.card G * numCycles (s.base j) - numCycles (s.lift j) := by
  rw [lift, numCycles_liftPerm, branch]
  have hn : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [Finset.sum_map_toList, Nat.cast_sum]
  rw [Finset.sum_congr rfl (g := fun q : Quotient (Perm.SameCycle.setoid (s.base j)) =>
      (Fintype.card G : ℚ) - Fintype.card G * (1 / orderOf (mon (s.base j) (s.vol j) q.out)))
    (fun q _ => by
      have hd := orderOf_dvd_card (x := mon (s.base j) (s.vol j) q.out)
      have hm : (orderOf (mon (s.base j) (s.vol j) q.out) : ℚ) ≠ 0 := by
        exact_mod_cast (orderOf_pos _).ne'
      rw [Nat.cast_sub (Nat.div_le_self _ _), Nat.cast_div hd hm]
      ring)]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, numCycles, Fintype.card_eq_nat_card, mul_comm]
  -- Lean v4.35 port: the two sums run over `Finset.univ` for two (equal) `Fintype` instances.
  exact congrArg₂ (· - ·) rfl (congrArg₂ (· * ·) rfl (sum_univ_fintype_irrel _ _ _))

/-- **Riemann–Hurwitz for voltage lifts.** -/
theorem rh (g h : ℕ)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * g = Nat.card (Lift G E) + 2)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h = Nat.card E + 2) :
    2 * g + 2 * Fintype.card G = 2 * Fintype.card G * h + 2 + s.branches.sum := by
  have hP := s.branch_sum .P
  have hT := s.branch_sum .T
  have hM := s.branch_sum .M
  rw [← lift_M] at hg
  have hcard : Nat.card (Lift G E) = Fintype.card G * Nat.card E := by
    rw [show Nat.card (Lift G E) = Nat.card (G × E) from rfl, Nat.card_prod,
      Nat.card_eq_fintype_card (α := G)]
  rw [hcard] at hg
  have hg' : (numCycles (s.lift .P) : ℚ) + numCycles (s.lift .T) + numCycles (s.lift .M) +
      2 * g = Fintype.card G * Nat.card E + 2 := by exact_mod_cast hg
  have hh' : (numCycles s.σ : ℚ) + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h =
      Nat.card E + 2 := by exact_mod_cast hh
  have hb : (s.branches.sum : ℚ) = (s.branch .P).sum + (s.branch .T).sum + (s.branch .M).sum := by
    simp only [branches, List.sum_append, Nat.cast_add]
  have : (2 * g + 2 * Fintype.card G : ℚ) = 2 * Fintype.card G * h + 2 + s.branches.sum := by
    rw [hb, hP, hT, hM]
    simp only [base] at *
    linear_combination hg' - (Fintype.card G : ℚ) * hh'
  exact_mod_cast this

end Sys

end VoltageGraph
