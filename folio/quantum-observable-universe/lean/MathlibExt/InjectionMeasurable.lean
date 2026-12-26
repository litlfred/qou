import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
import Mathlib.MeasureTheory.Group.Arithmetic
import MathlibExt.PairPatternWords
import MathlibExt.TruncatedEdgeProduct

/-!
# Measurability of sums over injections

The edge products, their truncations, the sums over injections and the last-exceedance events used in
`QOU.Transcendental.MathlibExt.InjectionStrongLaw` are measurable. No measure and no limit enters.

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

namespace InjectionPairs

open PairPatternWords

variable {I : Type*} [Fintype I] [LinearOrder I]

omit [Fintype I] in
/-- Reading off the edges of an injection is measurable. -/
theorem measurable_eval_edges (g : I ↪ ℕ) : Measurable fun (y : OffDiagPair → ℝ) (e : Edge I) => y (edgeLabel g e) :=
  measurable_pi_lambda _ fun _ => measurable_pi_apply _

section Sums

variable {F : (Edge I → ℝ) → ENNReal}

omit [Fintype I] in
/-- One term of the sum is measurable. -/
theorem measurable_term (hF : Measurable F) (g : I ↪ ℕ) :
    Measurable fun y : OffDiagPair → ℝ => F fun e => y (edgeLabel g e) :=
  hF.comp (measurable_pi_lambda _ fun _ => measurable_pi_apply _)

/-- The sum over injections is measurable. -/
theorem measurable_injSum (hF : Measurable F) (N : ℕ) : Measurable (injSum F N) :=
  Finset.measurable_sum _ fun g _ => measurable_term hF g

/-- The last `N ≤ M` at which the average exceeds `l`. -/
def lastExceed (F : (Edge I → ℝ) → ENNReal) (l : ENNReal) (M N : ℕ) : Set (OffDiagPair → ℝ) :=
  {y | l * (injections I N).card ≤ injSum F N y ∧ ∀ K, N < K → K ≤ M → injSum F K y < l * (injections I K).card}

/-- The last-exceedance event is measurable. -/
theorem measurableSet_lastExceed (hF : Measurable F) (l : ENNReal) (M N : ℕ) :
    MeasurableSet (lastExceed F l M N) := by
  have h : {y : OffDiagPair → ℝ | ∀ K, N < K → K ≤ M → injSum F K y < l * (injections I K).card}
      = ⋂ K : ℕ, ⋂ _ : N < K, ⋂ _ : K ≤ M, {y | injSum F K y < l * (injections I K).card} := by
    ext y; simp
  have h' : MeasurableSet {y : OffDiagPair → ℝ | ∀ K, N < K → K ≤ M → injSum F K y < l * (injections I K).card} := by
    rw [h]
    exact MeasurableSet.iInter fun K => MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
      measurableSet_lt (measurable_injSum hF K) measurable_const
  exact (measurableSet_le measurable_const (measurable_injSum hF N)).inter h'

end Sums

section Products

variable {f : Edge I → Bool → ℝ → ℝ}

omit [Fintype I] in
/-- The common bound is measurable. -/
theorem measurable_absBound (hf : ∀ e b, Measurable (f e b)) (e : Edge I) : Measurable (absBound f e) :=
  ((hf e true).sup (hf e true).neg).add ((hf e false).sup (hf e false).neg)

omit [Fintype I] in
/-- The truncated factor is measurable. -/
theorem measurable_truncate (hf : ∀ e b, Measurable (f e b)) (K : ℕ) (e : Edge I) (b : Bool) :
    Measurable (truncate f K e b) :=
  Measurable.ite (measurableSet_le (measurable_absBound hf e) measurable_const) (hf e b) measurable_const

omit [Fintype I] in
/-- The truncated bound is measurable. -/
theorem measurable_truncBound (hf : ∀ e b, Measurable (f e b)) (K : ℕ) (e : Edge I) :
    Measurable (truncBound f K e) :=
  Measurable.ite (measurableSet_le (measurable_absBound hf e) measurable_const) (measurable_absBound hf e)
    measurable_const

/-- The edge product is measurable. -/
theorem measurable_edgeProd (hf : ∀ e b, Measurable (f e b)) (g : I ↪ ℕ) : Measurable (edgeProd f g) :=
  Finset.measurable_prod _ fun e _ => (hf e _).comp (measurable_pi_apply e)

/-- The truncation error is measurable. -/
theorem measurable_truncError (hf : ∀ e b, Measurable (f e b)) (K : ℕ) : Measurable (truncError f K) :=
  (Finset.measurable_prod _ fun e _ => (measurable_absBound hf e).comp (measurable_pi_apply e)).sub
    (Finset.measurable_prod _ fun e _ => (measurable_truncBound hf K e).comp (measurable_pi_apply e))

end Products

/-- The factor of an edge is measurable. -/
theorem measurable_edgeFactor {m : ℕ} (V : Equiv.Perm (Fin m)) (t : ℝ) (e : Edge (Opener V)) (o : Bool) :
    Measurable (edgeFactor V t e o) := by
  unfold edgeFactor
  split_ifs <;> fun_prop

end InjectionPairs
