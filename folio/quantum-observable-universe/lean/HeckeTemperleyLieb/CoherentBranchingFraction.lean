import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Branching fractions under a coherent weight are exactly constant in `k`

Replaces, for the coherent case, the class `SkewSYT.ConvergenceBound`
(`HeckeTemperleyLieb/SkewSYT.lean` §11, bean `qou-alds`). That class bounds
`|f_k − f_∞| ≤ C_q/(k − 3)` over **free reals** `f_k, f_∞, C_q`; its only
instance is reflexivity, and its docstring sizes `C_q ≈ 0.088` against a
numerical error, so that value is a fitted input (owner ruling 2026-12-04). Nothing ties `f_k` to a branching fraction.

Here `f_k` is defined from the graph: for a graded graph with edge
multiplicities `e`, `paths m j μ λ` counts paths from level `m` to level
`m + j` (for the Young graph these are skew standard tableaux, i.e. the
branching multiplicities `m_μ^λ` of `H_{m+j}(q) ↓ H_m(q)`), and

  `f_μ^{(j)} = Σ_λ w(λ) paths(μ, λ) / Σ_ν Σ_λ w(λ) paths(ν, λ)`.

**Theorem (`fraction_exact`).** If the weights are *coherent*,
`w_k(x) = Σ_y e(x, y) w_{k+1}(y)`, then `f^{(j)} = f^{(0)}` for every `j`:
the deviation is `0`, with no constant and no rate.

**Which weights are coherent.** Kerov's `q`-Plancherel process (Féray–Méliot,
*Asymptotics of q-Plancherel measures*, Def–Prop 2.1; the path probability
is `D_λ(Q)/{n!}_Q`, which depends only on the endpoint, so the process is
central) gives coherent path weights `w_k(λ) = D_λ(Q)/{k!}_Q`. That is a
theorem for all `k`, proved in `BraidKnotOctonion/QPlancherelProcess.lean`
(`QOU.QPlancherelProcess.feray_meliot_proposition_2_1`).
This file proves the level `3 → 4` case (`kerov_coherence_34`,
`kerovFraction4_eq`); `computations/probes/q_plancherel_branching_fraction_probe.py`
checks coherence exactly over `ℚ(q)` for `k = 3..8` and constancy of `f` for
`k = 3..9`.

**What this does not cover.** The weight in the `SkewSYT` docstring,
`d_q(λ)²/[k]_q!`, is not coherent: the same probe finds `f^{(k)}` varying with
`k` (at `q = 2`: `4/33, 457/2085, 150893/690697, …` for `μ = (3)`). For that
weight no rate is derived here, and the constant `C_q ≈ 0.088` has no support
(scope (a)).
-/

namespace QOU.Archimedean.CoherentBranching

open Finset

universe u

/-- A graded graph with finitely many vertices per level and `ℕ`-valued edge
multiplicities from level `k` to level `k + 1`. -/
structure GradedGraph where
  V : ℕ → Type u
  [fin : ∀ k, Fintype (V k)]
  [deq : ∀ k, DecidableEq (V k)]
  e : ∀ k, V k → V (k + 1) → ℕ

attribute [instance] GradedGraph.fin GradedGraph.deq

variable (G : GradedGraph.{u})

/-- Number of paths from `μ` at level `m` to `λ` at level `m + j`. -/
def paths (m : ℕ) : (j : ℕ) → G.V m → G.V (m + j) → ℕ
  | 0, μ, lam => if μ = lam then 1 else 0
  | j + 1, μ, Λ => ∑ lam : G.V (m + j), paths m j μ lam * G.e (m + j) lam Λ

variable {R : Type*} [CommRing R]

/-- Coherence (down-recursion) of a weight family. -/
def Coherent (w : ∀ k, G.V k → R) : Prop :=
  ∀ k (x : G.V k), w k x = ∑ y : G.V (k + 1), (G.e k x y : R) * w (k + 1) y

/-- Numerator of the branching fraction. -/
def numer (w : ∀ k, G.V k → R) (m j : ℕ) (μ : G.V m) : R :=
  ∑ lam : G.V (m + j), w (m + j) lam * (paths G m j μ lam : R)

/-- The branching fraction `f_μ^{(j)}`, tied by definition to path counts. -/
noncomputable def fraction (w : ∀ k, G.V k → R) (m j : ℕ) (μ : G.V m) : R :=
  numer G w m j μ * Ring.inverse (∑ ν : G.V m, numer G w m j ν)

variable {G}

-- Ref: [kerov1993]; [feray-meliot2012] Def–Prop 2.1 (central measures on the Young graph)
theorem numer_eq_of_coherent {w : ∀ k, G.V k → R} (hw : Coherent G w) (m : ℕ) :
    ∀ j (μ : G.V m), numer G w m j μ = w m μ := by
  intro j
  induction j with
  | zero =>
    intro μ
    simp [numer, paths]
  | succ j ih =>
    intro μ
    rw [← ih μ]
    unfold numer
    simp only [paths, Nat.cast_sum, Nat.cast_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun lam _ => ?_
    rw [hw (m + j) lam, Finset.sum_mul]
    refine Finset.sum_congr rfl fun Λ _ => ?_
    change w (m + j + 1) Λ * _ = _
    ring

theorem fraction_eq_of_coherent {w : ∀ k, G.V k → R} (hw : Coherent G w) (m j : ℕ)
    (μ : G.V m) : fraction G w m j μ = w m μ * Ring.inverse (∑ ν : G.V m, w m ν) := by
  unfold fraction
  rw [numer_eq_of_coherent hw m j μ]
  congr 2
  exact Finset.sum_congr rfl fun ν _ => numer_eq_of_coherent hw m j ν

theorem fraction_exact {w : ∀ k, G.V k → R} (hw : Coherent G w) (m j : ℕ) (μ : G.V m) :
    fraction G w m j μ = fraction G w m 0 μ := by
  rw [fraction_eq_of_coherent hw, fraction_eq_of_coherent hw]

theorem abs_fraction_sub_eq_zero {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {w : ∀ k, G.V k → R} (hw : Coherent G w) (m j : ℕ) (μ : G.V m) :
    |fraction G w m j μ - fraction G w m 0 μ| = 0 := by
  rw [fraction_exact hw, sub_self, abs_zero]

/-! ## Young graph, levels 3 → 4, Kerov q-Plancherel weights

Partitions of 3 in the order `(3), (2,1), (1,1,1)`; of 4 in the order
`(4), (3,1), (2,2), (2,1,1), (1,1,1,1)`. `youngEdge34 μ λ = 1` iff `λ` is
obtained from `μ` by adding one box; for a one-box step this is the
branching multiplicity `m_μ^λ` (`SkewSYT.branchingMult`, table
`branching_*_check`). `D` are the generic degrees
`D_λ(Q) = Q^{b(λ)} {n!}_Q / ∏ {h}_Q` of Féray–Méliot (Def–Prop 2.1), with
`Q` the Hecke parameter of `(T − Q)(T + 1) = 0` (in the paper's
normalisation `Q = q²`). -/

/-- Young covering matrix from level 3 to level 4. -/
def youngEdge34 : Fin 3 → Fin 5 → ℕ :=
  ![![1, 1, 0, 0, 0], ![0, 1, 1, 1, 0], ![0, 0, 0, 1, 1]]

/-- Generic degrees at level 3: `1, Q + Q², Q³`. -/
def genDeg3 (Q : R) : Fin 3 → R := ![1, Q + Q ^ 2, Q ^ 3]

/-- Generic degrees at level 4: `1, Q+Q²+Q³, Q²+Q⁴, Q³+Q⁴+Q⁵, Q⁶`. -/
def genDeg4 (Q : R) : Fin 5 → R :=
  ![1, Q + Q ^ 2 + Q ^ 3, Q ^ 2 + Q ^ 4, Q ^ 3 + Q ^ 4 + Q ^ 5, Q ^ 6]

/-- `{4}_Q = 1 + Q + Q² + Q³`. -/
def brace4 (Q : R) : R := 1 + Q + Q ^ 2 + Q ^ 3

/-- **Kerov coherence, level 3 → 4 (polynomial form).**
`Σ_λ m_μ^λ D_λ = {4}_Q D_μ` for every `μ ⊢ 3`. -/
-- Ref: [feray-meliot2012] Def–Prop 2.1 (q-Plancherel process); [kerov1993]
theorem kerov_coherence_34 (Q : R) (μ : Fin 3) :
    ∑ lam : Fin 5, (youngEdge34 μ lam : R) * genDeg4 Q lam = brace4 Q * genDeg3 Q μ := by
  fin_cases μ <;>
    simp [Fin.sum_univ_five, youngEdge34, genDeg4, genDeg3, brace4] <;> ring

/-- Branching fraction from level 4 to level 3 with the Kerov path weights
`w₄(λ) = D_λ / {4!}_Q`; the factor `{4!}_Q` cancels in the ratio, so it is
`(Σ_λ m_μ^λ D_λ) / Σ_ν Σ_λ m_ν^λ D_λ`. -/
noncomputable def kerovFraction4 (Q : R) (μ : Fin 3) : R :=
  (∑ lam : Fin 5, (youngEdge34 μ lam : R) * genDeg4 Q lam) *
    Ring.inverse (∑ ν : Fin 3, ∑ lam : Fin 5, (youngEdge34 ν lam : R) * genDeg4 Q lam)

/-- **The level-4 branching fraction equals the level-3 one exactly**
(`f_μ^{(4)} = D_μ / Σ_ν D_ν`), whenever `{4}_Q ≠ 0`. No constant, no rate. -/
theorem kerovFraction4_eq (Q : R) (hQ : IsUnit (brace4 Q)) (μ : Fin 3) :
    kerovFraction4 Q μ = genDeg3 Q μ * Ring.inverse (∑ ν : Fin 3, genDeg3 Q ν) := by
  unfold kerovFraction4
  simp_rw [kerov_coherence_34]
  rw [← Finset.mul_sum, Ring.mul_inverse_rev]
  linear_combination
    genDeg3 Q μ * Ring.inverse (∑ ν : Fin 3, genDeg3 Q ν) * Ring.mul_inverse_cancel _ hQ

end QOU.Archimedean.CoherentBranching
