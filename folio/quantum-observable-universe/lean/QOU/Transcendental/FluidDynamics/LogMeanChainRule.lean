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
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace QOU.Transcendental.FluidDynamics.LogMean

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

variable {V E : Type*}

/-- Coboundary / incidence linear operator `d₀ : (V → ℝ) →ₗ[ℝ] (E → ℝ)` of an oriented graph:
`(d₀ f)(e) = f(tgt e) − f(src e)`. -/
def incidence (src tgt : E → V) : (V → ℝ) →ₗ[ℝ] (E → ℝ) where
  toFun f e := f (tgt e) - f (src e)
  map_add' f g := by funext e; simp only [Pi.add_apply]; ring
  map_smul' c f := by funext e; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

@[simp] theorem incidence_apply (src tgt : E → V) (f : V → ℝ) (e : E) :
    incidence src tgt f e = f (tgt e) - f (src e) := rfl

/-- Adjoint / divergence linear operator `d₀ᵀ : (E → ℝ) →ₗ[ℝ] (V → ℝ)` of an oriented graph. -/
def incidenceAdj [Fintype E] [DecidableEq V] (src tgt : E → V) : (E → ℝ) →ₗ[ℝ] (V → ℝ) where
  toFun g v := ∑ e : E, ((if v = tgt e then (1 : ℝ) else 0) - (if v = src e then 1 else 0)) * g e
  map_add' g h := by
    funext v
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c g := by
    funext v
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => by ring

/-- The edge weight: logarithmic mean of the end values. -/
noncomputable def edgeWeight (src tgt : E → V) (ρ : V → ℝ) (e : E) : ℝ :=
  logMean (ρ (src e)) (ρ (tgt e))

/-- **Exact discrete chain rule on every edge:** `L · d₀ log ρ = d₀ ρ`. -/
theorem chain_rule_edge (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) (e : E) :
    edgeWeight src tgt ρ e * incidence src tgt (fun v => Real.log (ρ v)) e =
      incidence src tgt ρ e :=
  logMean_mul_log_sub (hρ _) (hρ _)

/-- **Exact discrete Nelson/Fokker–Planck identity:** `d₀ᵀ (L ⊙ d₀ log ρ) = (d₀ᵀ ∘ d₀) ρ`. -/
theorem chain_rule_div [Fintype E] [DecidableEq V]
    (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) :
    incidenceAdj src tgt
        (fun e => edgeWeight src tgt ρ e * incidence src tgt (fun v => Real.log (ρ v)) e) =
      (incidenceAdj src tgt ∘ₗ incidence src tgt) ρ := by
  rw [LinearMap.comp_apply]
  congr 1
  funext e
  exact chain_rule_edge src tgt ρ hρ e

end QOU.Transcendental.FluidDynamics.LogMean
