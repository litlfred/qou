import QOU.Confinement.PhaseBoundariesFinite
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Algebra.Polynomial

/-!
# The confinement locus is open when the normalisation does not depend on `q`

`StrictlyFeasible ρ e q` asks for coefficients `c` that satisfy the equations `e` and make every
block `∑ w, c w * ρ l w q` a positive definite form. When the equations do not involve `q` (their
coefficients are constants, as for the trace normalisation of the confinement program) and every
entry `ρ l w · i j` is continuous on an open set `G`, the set of strictly feasible `q ∈ G` is open.

Why. Fix a witness `c` at `q₀`. A form is positive definite exactly when it is positive on the unit
sphere, because the form is homogeneous of degree two. The sphere of the finite-dimensional space
`n l → ℝ` is compact and the form is jointly continuous in `(q, x)`, so positivity on the sphere
persists for `q` near `q₀`. The same `c` still satisfies the equations, which do not see `q`.

The hypothesis on `e` cannot be dropped: the single equation `q = 0`, read as a polynomial in `c`
with coefficient `q`, is strictly feasible only at `q = 0`.

Archimedean step: T3 `isOpen_strictlyFeasible`

-- Ref: [leitner2026] bean qou-t3cf
-/

open Polynomial Filter Topology

namespace QOU.Confinement

/-- **Openness of the confinement locus.** With equations whose coefficients do not depend on `q`
and block entries continuous on the open set `G`, the strictly feasible parameters form an open
subset of `G`. -/
theorem isOpen_strictlyFeasible {Λ W J : Type} [Finite Λ] [Fintype W] {n : Λ → Type}
    [∀ l, Fintype (n l)] {G : Set ℝ} (hG : IsOpen G) {ρ : ∀ l, W → ℝ → n l → n l → ℝ}
    (hρ : ∀ l w i j, ContinuousOn (fun q => ρ l w q i j) G) (e : J → MvPolynomial W ℝ) :
    IsOpen {q ∈ G | StrictlyFeasible ρ (fun j => MvPolynomial.map Polynomial.C (e j)) q} := by
  rw [isOpen_iff_mem_nhds]
  rintro q₀ ⟨hq₀, c, hce, hpos⟩
  -- the form of block `l` at `(q, x)`
  set Q : ∀ l, ℝ → (n l → ℝ) → ℝ := fun l q x => ∑ i, ∑ j, ∑ w, x i * x j * (c w * ρ l w q i j)
  have hhom : ∀ l q (t : ℝ) (x : n l → ℝ), Q l q (t • x) = t * t * Q l q x := by
    intro l q t x
    simp only [Q, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun w _ => by ring
  -- near `q₀`, every block is positive on the unit sphere
  have hsph : ∀ l, ∀ᶠ q in 𝓝 q₀, ∀ x ∈ Metric.sphere (0 : n l → ℝ) 1, 0 < Q l q x := by
    intro l
    refine (isCompact_sphere (0 : n l → ℝ) 1).eventually_forall_of_forall_eventually ?_
    intro x hx
    have hx0 : x ≠ 0 := by
      rintro rfl
      simp at hx
    have hca : ContinuousAt (fun p : ℝ × (n l → ℝ) => Q l p.1 p.2) (q₀, x) := by
      simp only [Q]
      refine tendsto_finset_sum _ fun i _ => tendsto_finset_sum _ fun j _ =>
        tendsto_finset_sum _ fun w _ => ?_
      show ContinuousAt (fun p : ℝ × (n l → ℝ) => p.2 i * p.2 j * (c w * ρ l w p.1 i j)) (q₀, x)
      have hr : ContinuousAt (fun p : ℝ × (n l → ℝ) => ρ l w p.1 i j) (q₀, x) :=
        ContinuousAt.comp (g := fun q => ρ l w q i j) (f := Prod.fst)
          ((hρ l w i j).continuousAt (hG.mem_nhds hq₀)) continuous_fst.continuousAt
      have hi : Continuous (fun p : ℝ × (n l → ℝ) => p.2 i) := (continuous_apply i).comp continuous_snd
      have hj : Continuous (fun p : ℝ × (n l → ℝ) => p.2 j) := (continuous_apply j).comp continuous_snd
      exact (hi.continuousAt.mul hj.continuousAt).mul (continuousAt_const.mul hr)
    exact hca.eventually (lt_mem_nhds (hpos l x hx0))
  have hall : ∀ᶠ q in 𝓝 q₀, ∀ l, ∀ x ∈ Metric.sphere (0 : n l → ℝ) 1, 0 < Q l q x :=
    eventually_all.2 hsph
  filter_upwards [hall, hG.mem_nhds hq₀] with q hq hqG
  refine ⟨hqG, c, fun j => ?_, fun l x hx => ?_⟩
  · have hC : ∀ p : ℝ, (evalRingHom p).comp C = RingHom.id ℝ := fun p => by ext; simp
    have := hce j
    rw [MvPolynomial.eval₂_map, hC] at this ⊢
    exact this
  · have hn : 0 < ‖x‖ := norm_pos_iff.2 hx
    have hy : ‖x‖⁻¹ • x ∈ Metric.sphere (0 : n l → ℝ) 1 := by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
    have h1 := hq l _ hy
    have h2 : Q l q x = ‖x‖ * ‖x‖ * Q l q (‖x‖⁻¹ • x) := by
      rw [hhom, ← mul_assoc, ← mul_assoc, mul_assoc ‖x‖, mul_inv_cancel₀ hn.ne', mul_one,
        mul_inv_cancel₀ hn.ne', one_mul]
    show 0 < Q l q x
    rw [h2]
    positivity

end QOU.Confinement
