/-
  The logarithmic mean makes the discrete chain rule exact
  (review of the 25 Nov discussion, `docs/audits/2026-12-03-discussion-review.md` S8).

  On an oriented graph with incidence matrix `d₀` (`(d₀ f)(e) = f(tgt e) − f(src e)`), set the
  edge weight of a positive density `ρ` to the logarithmic mean
  `L(a, b) = (b − a) / (log b − log a)` (and `L(a, a) = a`) of its end values. Then
  `L · (d₀ log ρ) = d₀ ρ` on every edge, exactly (`logMean_mul_log_sub`,
  `chain_rule_edge`). Hence `d₀ᵀ (L ⊙ d₀ log ρ) = (d₀ᵀ d₀) ρ = Δ₀ ρ` on any finite graph
  (`chain_rule_div`). This is the identity behind the Maas–Mielke gradient-flow structure of
  Markov chains. With the arithmetic mean it holds only to second order in the jump.

  In the Nelson reading of `DECNavierStokes`, this is the exact form of
  `div(ρ u_osm) = ν Δρ` for `u_osm = ν d₀ log ρ`. The repo theorem `nelson_consistency` is a
  different, scalar statement (`ℏ_q²/2 = 2ν_q²`); this file does not strengthen it.

  -- Ref: [maas2011] J. Maas, Gradient flows of the entropy for finite Markov chains,
  J. Funct. Anal. 261 (2011) 2250–2292, §1 (logarithmic mean).
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace QOU.Transcendental.FluidDynamics.LogMean

open Matrix

/-- The logarithmic mean of two reals, with `L(a, a) = a`. -/
noncomputable def logMean (a b : ℝ) : ℝ :=
  if a = b then a else (b - a) / (Real.log b - Real.log a)

/-- **Exact chain rule for the logarithmic mean.** -/
theorem logMean_mul_log_sub {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    logMean a b * (Real.log b - Real.log a) = b - a := by
  unfold logMean
  split_ifs with h
  · subst h; ring
  · have hne : Real.log b - Real.log a ≠ 0 := by
      intro h0
      apply h
      have hlog : Real.log b = Real.log a := by linarith
      exact (Real.log_injOn_pos (Set.mem_Ioi.2 hb) (Set.mem_Ioi.2 ha) hlog).symm
    field_simp

variable {V E : Type*} [Fintype V] [DecidableEq V]

/-- Incidence matrix of an oriented graph: `+1` at the head, `−1` at the tail. -/
def incidence (src tgt : E → V) : Matrix E V ℝ :=
  fun e v => (if v = tgt e then 1 else 0) - (if v = src e then 1 else 0)

theorem incidence_mulVec (src tgt : E → V) (f : V → ℝ) :
    incidence src tgt *ᵥ f = fun e => f (tgt e) - f (src e) := by
  funext e
  simp [incidence, mulVec, dotProduct, sub_mul, Finset.sum_sub_distrib]

/-- The edge weight: logarithmic mean of the end values. -/
noncomputable def edgeWeight (src tgt : E → V) (ρ : V → ℝ) (e : E) : ℝ :=
  logMean (ρ (src e)) (ρ (tgt e))

/-- **Exact discrete chain rule on every edge:** `L · d₀ log ρ = d₀ ρ`. -/
theorem chain_rule_edge (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) (e : E) :
    edgeWeight src tgt ρ e * (incidence src tgt *ᵥ fun v => Real.log (ρ v)) e =
      (incidence src tgt *ᵥ ρ) e := by
  rw [incidence_mulVec, incidence_mulVec]
  exact logMean_mul_log_sub (hρ _) (hρ _)

/-- **Exact discrete Nelson/Fokker–Planck identity:** `d₀ᵀ (L ⊙ d₀ log ρ) = (d₀ᵀ d₀) ρ`. -/
theorem chain_rule_div [Fintype E] (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) :
    (incidence src tgt)ᵀ *ᵥ
        (fun e => edgeWeight src tgt ρ e * (incidence src tgt *ᵥ fun v => Real.log (ρ v)) e) =
      ((incidence src tgt)ᵀ * incidence src tgt) *ᵥ ρ := by
  rw [← mulVec_mulVec]
  congr 1
  funext e
  exact chain_rule_edge src tgt ρ hρ e

end QOU.Transcendental.FluidDynamics.LogMean
