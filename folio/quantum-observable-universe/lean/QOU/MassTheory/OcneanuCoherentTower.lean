import BraidKnotOctonion.OcneanuMarkovTraceEveryZ
import HeckeTemperleyLieb.CoherentBranchingFraction
import HeckeTemperleyLieb.HeckeDirectedSystem

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Ocneanu weights are coherent on the whole Young graph: `C_q = 0` and a real `Δ⁽ⁿ⁾`

Bean `qou-alds` (fitted `C_q ≈ 0.088` in `SkewSYT.ConvergenceBound`) and the retired `δ ≡ 0`
instance of `JetTowerUniformDeltaMax` (red-team `docs/audits/2026-12-04-gg-derivation-chain-red-team.md`,
gap 8). Both come from one fact already on main: the Ocneanu weight satisfies the branching
identity `Σ_{s addable} w_{ν+s}(z) = w_ν(z)` for **every** Young diagram `ν` and **every** `z`
(`QOU.SchurWeyl.sum_addable_ocneanuWeight`, by interpolation in `z` over the Wenzl lattice).

## Part 1. Branching fractions at every level (replaces `C_q`)

`CoherentBranchingFraction.fraction_exact` says: on any graded graph, a coherent weight family
gives a branching fraction that does not depend on the level. That file instantiated it at the
single step `3 → 4`. Here the graph is the whole Young graph (`youngGraph`: level `k` is the
diagrams with `k` cells, edge multiplicity = number of addable cells landing on the target),
and the Ocneanu weights are coherent on it at every `k` (`ocneanu_coherent`). Hence

  `f_μ^{(j)} = f_μ^{(0)} = w_μ / Σ_ν w_ν`  for every `m`, `j`, `μ ⊢ m`, every `z`
  (`ocneanuFraction_exact`, `ocneanuFraction_eq`),

over any field and at generic `q`. Over `ℝ` with `1 < q` this discharges the
`SkewSYT.ConvergenceBound` shape for the actual fraction with **every** positive constant
(`ocneanuConvergenceBound`, in the archimedean companion
`QOU/Transcendental/MassTheory/OcneanuCoherentTowerReal.lean`): the sharp constant is `0`, so the fitted `C_q ≈ 0.088` is replaced by
a proof, not by another number. The convention-`D` trace is the case `z = z_D`.

What this does **not** cover: the weight `d_q(λ)²/[k]_q!` written in the `SkewSYT` §11 docstring is
not a trace weight and is not coherent (its fraction moves with `k`; probe
`computations/probes/q_plancherel_branching_fraction_probe.py`). No rate is claimed for it. The
mass is a Markov trace, so its branching weights are the Ocneanu weights, which are covered.

## Part 2. Level-`n` binding along the Hecke tower (a non-trivial `Δ⁽ⁿ⁾`)

For any Markov trace family (`HeckeCoset.MarkovTraceFamily`) the trace of an element of `H_m`
read at level `m + n` through the iterated inclusion is the level-`m` trace
(`tr_heckeInclLE`). So if the level-`n` value of a word is its trace at level `m + n`, the
level-`n` binding contribution of a pair `(x ∈ H_m, y ∈ H_{m'})`,

  `Δ⁽ⁿ⁾ = tr_{m+n}(ι x) − tr_{m'+n}(ι y)`,

is the constant `tr_m x − tr_{m'} y` (`levelBinding_eq`). This is a genuine instance of
`JetTowerUniformDeltaMax` (`markovBindingDeltaMax`), with `Δ_max = |tr_m x − tr_{m'} y|`, which is
not zero in general (`x = 1`, `y = σ₀`: `Δ = 1 − z`, `levelBinding_one_sigma`; inhabited over `ℝ`
by the Ocneanu trace at every `q > 1`, `z`: `ocneanuOneSigmaPair`). The tower sum then has a closed form
(`tower_sum_closed`):

  `Σ_{n ≥ 1} r^n Δ⁽ⁿ⁾ = Δ · r / (1 − r)`  for `0 ≤ r < 1`, in particular `r = ℏ_q²`.

**Reading, not theorem.** "The level-`n` mass of a word is its Markov trace after `n` inclusions"
is the identification that makes Part 2 the brane-tower `Δ⁽ⁿ⁾` of
`prop:jet-tower-convergence`; the recursive brane tower `A_{n+1} = A_n ⊗ Ω¹(A_n)` is not proved
here to act by Hecke inclusion. Under that reading the corpus observation "`Δ⁽ⁿ⁾` roughly
constant, each level smaller by exactly `ℏ_q²`" (`rem:jet-tower-convergence-context`) is exact,
and the tower factor reduces to the `ℏ_q^{2n}` weight alone. The weight itself stays as ruled.

## Base ring (§7c)

This file is generic: Part 1 over any field `R` with `q` generic, Part 2 over any commutative ring
(including the finite tower sum `tower_partial_sum`). Everything over `ℝ` (the `ConvergenceBound`
corollary, the `JetTowerUniformDeltaMax` instance, the infinite geometric sum, which is the single
archimedean step) is in `QOU/Transcendental/MassTheory/OcneanuCoherentTowerReal.lean`. No measured
value enters.

-- Ref: [jones1987] Ann. of Math. 126 (1987), §5 (Ocneanu trace).
-- Ref: [kerov1993]; [feray-meliot2012] Def–Prop 2.1 (central / coherent measures on the Young graph).
-/

namespace QOU.MassTheory.OcneanuCoherentTower

open Finset QOU.SchurWeyl QOU.Mathlib QOU.Archimedean.CoherentBranching

/-! ## Part 1 -/

/-- Level `k` of the Young graph: diagrams with `k` cells. -/
abbrev YLevel (k : ℕ) := {ν : YoungDiagram // ν.cells.card = k}

/-- Adding an addable cell, as a map to the next level. -/
noncomputable def addTo {k : ℕ} (ν : YLevel k) (s : {s : ℕ × ℕ // IsAddableCell ν.1 s}) :
    YLevel (k + 1) :=
  ⟨addCellOrSelf ν.1 s.1, by rw [addCellOrSelf_of s.2, QOU.Mathlib.card_addCell, ν.2]⟩


/-- **The Young graph.** The edge multiplicity from `ν` to `λ` is the number of addable cells of
`ν` whose addition gives `λ` (the branching multiplicity of `H_{k+1} ↓ H_k`). -/
noncomputable def youngGraph : GradedGraph.{0} where
  V := YLevel
  e _ ν lam := (univ.filter fun s : {s : ℕ × ℕ // IsAddableCell ν.1 s} => addTo ν s = lam).card

section FieldPart

variable {R : Type*} [Field R]

/-- The Ocneanu weights as a weight family on the Young graph. -/
noncomputable def ocneanuW (q z : R) : ∀ k, youngGraph.V k → R :=
  fun _ ν => ocneanuWeight q z ν.1

/-- **Coherence of the Ocneanu weights on the whole Young graph, at every `z`.** -/
theorem ocneanu_coherent {q : R} (hq0 : q ≠ 0)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : R)) ^ k ≠ 1) (z : R) :
    Coherent youngGraph (ocneanuW q z) := by
  intro k ν
  have hb := sum_addable_ocneanuWeight hq0 hgen z ν.1
  change ocneanuWeight q z ν.1 = _
  rw [← hb]
  calc (∑ s : {s : ℕ × ℕ // IsAddableCell ν.1 s}, ocneanuWeight q z (addCellOrSelf ν.1 s.1))
      = ∑ s : {s : ℕ × ℕ // IsAddableCell ν.1 s}, ocneanuW q z (k + 1) (addTo ν s) := rfl
    _ = ∑ lam : YLevel (k + 1), ∑ s ∈ univ.filter (fun s => addTo ν s = lam),
          ocneanuW q z (k + 1) (addTo ν s) :=
        (Finset.sum_fiberwise univ (addTo ν) _).symm
    _ = ∑ lam : YLevel (k + 1), ((youngGraph.e k ν lam : ℕ) : R) * ocneanuW q z (k + 1) lam := by
        refine Finset.sum_congr rfl fun lam _ => ?_
        rw [Finset.sum_congr rfl (g := fun _ => ocneanuW q z (k + 1) lam)
          (fun s hs => by rw [(Finset.mem_filter.mp hs).2]), Finset.sum_const, nsmul_eq_mul]
        simp only [youngGraph]

/-- **The Ocneanu branching fraction does not depend on the level**, for every `z`. -/
theorem ocneanuFraction_exact {q : R} (hq0 : q ≠ 0)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : R)) ^ k ≠ 1) (z : R) (m j : ℕ) (μ : YLevel m) :
    fraction youngGraph (ocneanuW q z) m j μ = fraction youngGraph (ocneanuW q z) m 0 μ :=
  fraction_exact (ocneanu_coherent hq0 hgen z) m j μ

/-- The common value: `w_μ / Σ_ν w_ν` at level `m`. -/
theorem ocneanuFraction_eq {q : R} (hq0 : q ≠ 0)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : R)) ^ k ≠ 1) (z : R) (m j : ℕ) (μ : YLevel m) :
    fraction youngGraph (ocneanuW q z) m j μ
      = ocneanuWeight q z μ.1 / ∑ ν : YLevel m, ocneanuWeight q z ν.1 := by
  rw [fraction_eq_of_coherent (ocneanu_coherent hq0 hgen z), Ring.inverse_eq_inv',
    ← div_eq_mul_inv]
  rfl

end FieldPart

/-! ## Part 2 -/

open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.Hecke
  QOU.SchurWeyl.HeckeInclusion

/-- **The trace does not see the inclusion level.** For a Markov trace family, the trace at level
`j` of an element of `H_i` included through `H_i → H_j` is its trace at level `i`. -/
theorem tr_heckeInclLE {K : Type*} [CommRing K] {q qi z : K} (U : MarkovTraceFamily K q qi z)
    (i j : ℕ) (h : i ≤ j) (x : Hecke K q qi i) :
    U.tr j (heckeInclLE K q qi i j h x) = U.tr i x := by
  induction j, h using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
      rw [heckeInclLE_succ K q qi i n hn, AlgHom.comp_apply, U.tr_incl, ih]

/-- Level-`n` binding of a pair `x ∈ H_m`, `y ∈ H_{m'}`: their traces after `n` inclusions. -/
noncomputable def levelBinding {K : Type*} [CommRing K] {q qi z : K}
    (U : MarkovTraceFamily K q qi z) {m m' : ℕ} (x : Hecke K q qi m) (y : Hecke K q qi m')
    (n : ℕ) : K :=
  U.tr (m + n) (heckeInclLE K q qi m (m + n) (Nat.le_add_right m n) x)
    - U.tr (m' + n) (heckeInclLE K q qi m' (m' + n) (Nat.le_add_right m' n) y)

/-- **`Δ⁽ⁿ⁾` is constant in `n`.** -/
theorem levelBinding_eq {K : Type*} [CommRing K] {q qi z : K}
    (U : MarkovTraceFamily K q qi z) {m m' : ℕ} (x : Hecke K q qi m) (y : Hecke K q qi m')
    (n : ℕ) : levelBinding U x y n = U.tr m x - U.tr m' y := by
  simp only [levelBinding, tr_heckeInclLE]

/-- Witness that the instance is not the retired `δ ≡ 0`: with `x = 1 ∈ H_0`, `y = σ₀ ∈ H_1`,
`Δ⁽ⁿ⁾ = 1 − z` at every level. -/
theorem levelBinding_one_sigma {K : Type*} [CommRing K] {q qi z : K}
    (U : MarkovTraceFamily K q qi z) (n : ℕ) :
    levelBinding U (1 : Hecke K q qi 0) (σ K q qi 1 (Fin.last 0)) n = 1 - z := by
  rw [levelBinding_eq, U.tr_one, U.param_eq]

/-- **Finite tower sum, algebraic form.** Over any commutative ring,
`Σ_{n=1}^{N} r^n Δ⁽ⁿ⁾ = Δ · Σ_{n=1}^{N} r^n`; the infinite sum is the one archimedean step, in
`QOU.Transcendental.MassTheory.OcneanuCoherentTowerReal`. -/
theorem tower_partial_sum {K : Type*} [CommRing K] {q qi z : K} (U : MarkovTraceFamily K q qi z)
    {m m' : ℕ} (x : Hecke K q qi m) (y : Hecke K q qi m') (r : K) (N : ℕ) :
    ∑ n ∈ Finset.range N, r ^ (n + 1) * levelBinding U x y (n + 1)
      = (U.tr m x - U.tr m' y) * ∑ n ∈ Finset.range N, r ^ (n + 1) := by
  simp_rw [levelBinding_eq, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

end QOU.MassTheory.OcneanuCoherentTower
