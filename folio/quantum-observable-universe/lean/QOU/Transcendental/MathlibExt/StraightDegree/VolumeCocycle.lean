import QOU.Transcendental.MathlibExt.StraightDegree.SumSignedVolume

/-!
# The volume cochain is a cocycle

Archimedean step: T3 Quot.cochain_sbd

The volume cochain of a quotient vanishes on boundaries, over any set `A`.

**Why.** The signed volume is a cocycle on tuples (`Geom.sum_svol`), and simplices lift.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] {p : C(Y, M)}
  (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ d, Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
include h hν hf hI in
theorem Geom.Quot.cochain_sbd (A : Set M) (y : SC (singular M) ℝ (d + 1)) :
    I A (sbd d y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single σ c =>
    obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
    rw [← smul_single_one, map_smul, map_smul, sbd_single, map_sum]
    have e : ∀ i : Fin (d + 2), I A ((-1 : ℝ) ^ (i : ℕ) • single ((singular M).act (fv d i)
        (p.comp τ)) 1) = (-1 : ℝ) ^ (i : ℕ) * g.svol ν (p ⁻¹' A) (vts τ ∘ i.succAbove) := by
      intro i
      rw [map_smul, smul_eq_mul]
      congr 1
      refine (hI A (τ.comp (linC (fv d i)))).trans (congrArg _ (funext fun a => ?_))
      exact vts_act τ (fv d i) a
    rw [Finset.sum_congr rfl fun i _ => e i, Geom.sum_svol hν hf, smul_zero]

end MathlibExt.StraightDegree
