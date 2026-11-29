import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import ToricConicOpt.MatrixFarkasInstance

/-!
# QOU.Confinement.lp_dual_stability — LP Dual Stability & Radical Quotient Invariance

Formalizes `prop:lp-dual-stability` (`nuclear-interactions/lp-dual-stability.md`)
over the standard-form operator-selection linear program (`opSelA`, `opSelRhs`,
`opSelCost`, with one slack variable per channel):

* `lpStable_radical_invariant` — over any commutative ring `R`, adding a scalar
  multiple of any vector in the Gram radical `∀ i, ∑ j, G i j * v j = 0` leaves
  every channel pairing `∑ j, G i j * x j` strictly unchanged, so the LP
  stability predicate `G x ≥ 0` descends canonically to the quotient by the
  radical (specifically the 5-dimensional Temperley–Lieb quotient of `H₃(q)` at
  `z = q³/(q²+1)`).
* `stable_of_feasible` — any primal-feasible point satisfies `G x ≥ 0` in every
  channel.
* `count_of_feasible` — any primal-feasible point satisfies `∑ j, x j = n`.
* `lp_dual_stability` — at a primal optimum there exists a dual optimum `l`
  whose net-constraint shadow price `y₀ = l (Fin.last k)` satisfies
  `tᵀ x = n · y₀`, derived unconditionally from
  `QOU.Optimization.lp_strong_duality_uncond`.

Backward-compatible aliases are also exported in `QOU.ParticleInteractions`.

LaTeX label: `prop:lp-dual-stability`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization

section RadicalQuotient

variable {R : Type*} [CommRing R]

/-- **Radical-quotient invariance of Gram channel pairings.**
If `v` lies in the right kernel (radical) of `G`, i.e. `∑ j, G i j * v j = 0`
for every channel `i`, then translating `x` along `v` by any scalar `c : R`
leaves every channel of `G (x + c • v)` identically equal to `G x`. -/
theorem lpStable_radical_invariant {k : ℕ}
    (G : Fin k → Fin k → R) (x v : Fin k → R) (c : R)
    (hv : ∀ i : Fin k, ∑ j : Fin k, G i j * v j = 0) (i : Fin k) :
    ∑ j : Fin k, G i j * (x j + c * v j) = ∑ j : Fin k, G i j * x j := by
  have hsplit :
      ∑ j : Fin k, G i j * (x j + c * v j) =
        (∑ j : Fin k, G i j * x j) + c * (∑ j : Fin k, G i j * v j) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl ?_
    intro j _
    ring
  rw [hsplit, hv i, mul_zero, add_zero]

end RadicalQuotient

/-- Constraint matrix of the operator-selection LP in standard form, over
`k` channel variables followed by `k` slacks. Row `castSucc i` reads
`∑ j, G i j * x j − s i = 0`; the last row reads `∑ j, x j = n_target`. -/
def opSelA (k : ℕ) (G : Fin k → Fin k → ℝ) : Fin (k + 1) → Fin (k + k) → ℝ :=
  Fin.lastCases
    (fun col => Fin.addCases (fun _ => (1 : ℝ)) (fun _ => 0) col)
    (fun i col => Fin.addCases (fun j => G i j) (fun i' => if i' = i then -1 else 0) col)

/-- Right-hand side: `0` on the `G` rows, `n_target` on the count row. -/
def opSelRhs (k n : ℕ) : Fin (k + 1) → ℝ :=
  Fin.lastCases (n : ℝ) (fun _ => 0)

/-- Cost: `t` on the channel variables, `0` on the slacks. -/
def opSelCost (k : ℕ) (t : Fin k → ℝ) : Fin (k + k) → ℝ :=
  Fin.addCases t (fun _ => 0)

/-- The channel variables of a standard-form point. -/
def chan {k : ℕ} (z : Fin (k + k) → ℝ) (j : Fin k) : ℝ := z (Fin.castAdd k j)

/-- **LP stability is feasibility.** Every feasible point of the
operator-selection LP satisfies `G x ≥ 0` in every channel. -/
theorem stable_of_feasible {k n : ℕ} {G : Fin k → Fin k → ℝ} {z : Fin (k + k) → ℝ}
    (hz : PrimalFeasible (opSelA k G) (opSelRhs k n) z) (i : Fin k) :
    0 ≤ ∑ j, G i j * chan z j := by
  have h := hz.eq (Fin.castSucc i)
  simp only [opSelA, opSelRhs, Fin.lastCases_castSucc, Fin.sum_univ_add,
    Fin.addCases_left, Fin.addCases_right] at h
  have hs : ∑ i' : Fin k, (if i' = i then (-1 : ℝ) else 0) * z (Fin.natAdd k i')
      = - z (Fin.natAdd k i) := by
    simp [ite_mul, Finset.sum_ite_eq']
  rw [hs] at h
  have hnn := hz.nonneg (Fin.natAdd k i)
  simp only [chan]
  linarith

/-- Every feasible point carries `n_target` in total. -/
theorem count_of_feasible {k n : ℕ} {G : Fin k → Fin k → ℝ} {z : Fin (k + k) → ℝ}
    (hz : PrimalFeasible (opSelA k G) (opSelRhs k n) z) :
    ∑ j, chan z j = n := by
  have h := hz.eq (Fin.last k)
  simp only [opSelA, opSelRhs, Fin.lastCases_last, Fin.sum_univ_add,
    Fin.addCases_left, Fin.addCases_right, one_mul, zero_mul,
    Finset.sum_const_zero, add_zero] at h
  simpa [chan] using h

/-- The primal objective of the standard form is `tᵀ x` on the channels. -/
theorem primalObj_opSelCost {k : ℕ} (t : Fin k → ℝ) (z : Fin (k + k) → ℝ) :
    primalObj (opSelCost k t) z = ∑ j, t j * chan z j := by
  unfold primalObj opSelCost chan
  rw [Fin.sum_univ_add]
  simp only [Fin.addCases_left, Fin.addCases_right, zero_mul, Finset.sum_const_zero,
    add_zero]

/-- The dual objective collapses to `n_target · y₀`. -/
theorem dualObj_opSelRhs (k n : ℕ) (l : Fin (k + 1) → ℝ) :
    dualObj (opSelRhs k n) l = (n : ℝ) * l (Fin.last k) := by
  simp [dualObj, opSelRhs, Fin.sum_univ_castSucc]

/-- **LP dual stability of confined hadrons** (`prop:lp-dual-stability`).
At a primal optimum `z` of the operator-selection LP, (1) `G x ≥ 0` in every
channel and `∑ j, x j = n`, and (2) there is a dual optimum `l` whose
net-constraint shadow price `y₀ = l (Fin.last k)` satisfies `tᵀ x = n · y₀`. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP strong duality)
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/lp-dual-stability.md
theorem lp_dual_stability {k n : ℕ} (G : Fin k → Fin k → ℝ) (t : Fin k → ℝ)
    (z : Fin (k + k) → ℝ)
    (hz : PrimalOptimal (opSelA k G) (opSelRhs k n) (opSelCost k t) z) :
    (∀ i, 0 ≤ ∑ j, G i j * chan z j) ∧
    (∑ j, chan z j = n) ∧
    ∃ l, DualOptimal (opSelA k G) (opSelRhs k n) (opSelCost k t) l ∧
      ∑ j, t j * chan z j = (n : ℝ) * l (Fin.last k) := by
  refine ⟨stable_of_feasible hz.1, count_of_feasible hz.1, ?_⟩
  obtain ⟨l, hl, hobj⟩ := lp_strong_duality_uncond hz
  refine ⟨l, hl, ?_⟩
  rw [← primalObj_opSelCost, ← hobj, dualObj_opSelRhs]

end QOU.Confinement

namespace QOU.ParticleInteractions

export QOU.Confinement
  (lpStable_radical_invariant opSelA opSelRhs opSelCost chan
   stable_of_feasible count_of_feasible primalObj_opSelCost
   dualObj_opSelRhs lp_dual_stability)

end QOU.ParticleInteractions
