import QOU.MassTheory.OcneanuCoherentTower
import BraidKnotOctonion.JetTowerUniformDeltaMax
import HeckeTemperleyLieb.SkewSYT

/-!
# `OcneanuCoherentTower` on the real carrier: `C_q = 0` and the `Δ⁽ⁿ⁾` instance

The two consumer classes are stated over `ℝ` (`SkewSYT.ConvergenceBound`,
`BraidKnot.JetTowerUniformDeltaMax`), so their instances name `ℝ` as carrier. Nothing here is
analytic: only the order on `ℝ` (`1 < q` gives genericity) and the algebra of
`QOU/MassTheory/OcneanuCoherentTower.lean`.

* `ocneanuConvergenceBound`: the `ConvergenceBound` shape for the actual Ocneanu branching
  fraction at real `q > 1`, every `z`, with every positive constant (deviation `0`; bean `qou-alds`).
* `markovBindingDeltaMax`: a non-trivial `JetTowerUniformDeltaMax`, inhabited by
  `ocneanuOneSigmaPair` with `Δ⁽ⁿ⁾ = 1 − z` at every level.

The infinite tower sum (the one archimedean step) is
`QOU/Transcendental/MassTheory/OcneanuCoherentTowerReal.lean`.
-/

namespace QOU.MassTheory.OcneanuCoherentTower

open Finset QOU.SchurWeyl QOU.Mathlib QOU.Archimedean.CoherentBranching
open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.Hecke
  QOU.SchurWeyl.HeckeInclusion

/-- A real `q > 1` is generic: `(q²)^k ≠ 1` for every integer `k ≠ 0`. -/
theorem hgen_of_one_lt {q : ℝ} (hq : 1 < q) : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : ℝ)) ^ k ≠ 1 := by
  intro k hk h
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq two_ne_zero
  have hinj := zpow_right_injective₀ (by linarith : (0 : ℝ) < q ^ 2) hq2.ne'
  exact hk (hinj (h.trans (zpow_zero _).symm))

/-- **`C_q` replaced.** Over `ℝ`, for `1 < q` and every `z`, the `SkewSYT.ConvergenceBound` shape
holds for the actual Ocneanu branching fraction (level `m + (k − 3)` against level `m`) with
**any** positive constant: the deviation is `0`. -/
noncomputable def ocneanuConvergenceBound {q : ℝ} (hq : 1 < q) (z : ℝ) (m : ℕ) (μ : YLevel m)
    (k : ℕ) (hk : k ≥ 4) (C : ℝ) (hC : C > 0) :
    QOU.Archimedean.SkewSYT.ConvergenceBound k hk C hC
      (fraction youngGraph (ocneanuW q z) m (k - 3) μ)
      (fraction youngGraph (ocneanuW q z) m 0 μ) where
  bound := by
    rw [ocneanuFraction_exact (by linarith : q ≠ 0) (hgen_of_one_lt hq) z m (k - 3) μ,
      sub_self, abs_zero]
    have : (3 : ℝ) < k := by exact_mod_cast (by omega : 3 < k)
    exact div_nonneg hC.le (by linarith)

/-- A pair of words with a real Markov trace family: the carrier `ρ` of the instance below. -/
structure MarkovBindingPair (q qi z : ℝ) where
  U : MarkovTraceFamily ℝ q qi z
  m : ℕ
  m' : ℕ
  x : Hecke ℝ q qi m
  y : Hecke ℝ q qi m'

/-- **A non-trivial instance of `JetTowerUniformDeltaMax`.** `Δ⁽ⁿ⁾` is the level-`n` trace
binding, `Δ_max = |tr_m x − tr_{m'} y|`; the bound holds with equality at every level. -/
noncomputable def markovBindingDeltaMax {q qi z : ℝ} (P : MarkovBindingPair q qi z) :
    QOU.BraidKnot.JetTowerUniformDeltaMax (MarkovBindingPair q qi z) where
  delta := levelBinding P.U P.x P.y
  delta_max := |P.U.tr P.m P.x - P.U.tr P.m' P.y|
  delta_max_nonneg := abs_nonneg _
  uniform_bound n _ := by rw [levelBinding_eq]


/-- A real `q > 1` is not a root of unity. -/
theorem notRootOfUnity_of_one_lt {q : ℝ} (hq : 1 < q) : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q :=
  fun _ hm => (one_lt_pow₀ hq hm.ne').ne'

/-- **The instance is inhabited by the Ocneanu trace.** For real `q > 1` and every `z`, the pair
`(1 ∈ H_0, σ₀ ∈ H_1)` under the Ocneanu Markov trace has `Δ⁽ⁿ⁾ = 1 − z` at every level. -/
noncomputable def ocneanuOneSigmaPair {q : ℝ} (hq : 1 < q) (z : ℝ) : MarkovBindingPair q q⁻¹ z where
  U := QOU.SchurWeyl.SeminormalRep.ocneanuMarkovTraceEveryZ q (by linarith) (notRootOfUnity_of_one_lt hq) (hgen_of_one_lt hq) z
  m := 0
  m' := 1
  x := 1
  y := σ ℝ q q⁻¹ 1 (Fin.last 0)

theorem ocneanuOneSigmaPair_delta {q : ℝ} (hq : 1 < q) (z : ℝ) (n : ℕ) :
    (markovBindingDeltaMax (ocneanuOneSigmaPair hq z)).delta n = 1 - z :=
  levelBinding_one_sigma _ n

end QOU.MassTheory.OcneanuCoherentTower
