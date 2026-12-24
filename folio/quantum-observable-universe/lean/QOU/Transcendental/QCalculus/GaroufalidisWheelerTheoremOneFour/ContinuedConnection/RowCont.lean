/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.GSolD
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `row_cont`

The connection formula for `|q| < 1`, wherever the solutions at `t = ∞` are given by their series.

Archimedean step: T3 `row_cont`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

/-- **The connection formula for the continued solutions**, for `|q| < 1`: wherever the solutions at `t = ∞` are given by
their series. Along the line `(z + s, α₀ - s)` the argument of these series is constant, and for large `Im s` the solutions at
`t = 0` are given by their series too. -/
theorem row_cont (h : 0 < τ.im) (j : Fin (n + 1)) {z : ℂ} {p : Param n} (hr : τ ∉ Resonant p) (hz : ¬ InLattice z τ) (hza : ∀ l, ¬ InLattice (z + p.1 l) τ)
    (hT : ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e z)‖ < 1) :
    contSolution j z p τ = ∑ l, gSol l z p τ * Mexp z p τ l j := by
  let c : (Unit ⊕ Fin n ⊕ Fin n) ⊕ (Unit ⊕ Fin n) → ℂ := Sum.elim (Sum.elim (fun _ => -p.1 0) (Sum.elim (fun k => p.2 k - p.1 0) fun k => p.1 k.succ - p.1 0))
    (Sum.elim (fun _ => z) fun k => z + p.1 k.succ)
  have flip : ∀ {x y : ℂ}, ¬ InLattice x τ → y = -x → ¬ InLattice y τ := fun hx hy => hy ▸ not_lat_neg hx
  have good : ∀ s, (∀ k, ¬ InLattice (s + c k) τ) → τ ∉ Resonant (slideParam p s) ∧ ¬ InLattice (z + s) τ ∧ ∀ l, ¬ InLattice (z + s + (slideParam p s).1 l) τ := fun s hs => by
    simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr ⊢
    obtain ⟨r1, r2, r3, r4, r5⟩ := hr
    have s1 := hs (.inl (.inl ())); have s2 := fun k => hs (.inl (.inr (.inl k))); have s3 := fun k => hs (.inl (.inr (.inr k)))
    have s4 := hs (.inr (.inl ())); have s5 := fun k => hs (.inr (.inr k))
    simp only [c, Sum.elim_inl, Sum.elim_inr] at s1 s2 s3 s4 s5
    refine ⟨⟨fun i => ?_, r2, fun i k => ?_, fun i k => ?_, r5⟩, by rwa [add_comm], fun l => ?_⟩
    · refine Fin.cases ?_ (fun i => ?_) i
      · exact flip s1 (by simp only [slideParam, Fin.cons_zero]; ring)
      · exact r1 i.succ
    · refine Fin.cases ?_ (fun i => ?_) i
      · exact flip (s2 k) (by simp only [slideParam, Fin.cons_zero]; ring)
      · exact r3 i.succ k
    · refine Fin.cases (Fin.cases (fun rawIntegrand => absurd rfl rawIntegrand) (fun k _ => ?_) k) (fun i => Fin.cases (fun _ => ?_) (fun k rawIntegrand => ?_) k) i
      · exact flip (s3 k) (by simp only [slideParam, Fin.cons_zero, Fin.cons_succ]; ring)
      · rw [show (slideParam p s).1 i.succ - (slideParam p s).1 0 = s + (p.1 i.succ - p.1 0) by simp only [slideParam, Fin.cons_zero, Fin.cons_succ]; ring]; exact s3 i
      · exact r4 _ _ rawIntegrand
    · refine Fin.cases ?_ (fun l => ?_) l
      · rw [show z + s + (slideParam p s).1 0 = z + p.1 0 by simp only [slideParam, Fin.cons_zero]; ring]; exact hza 0
      · rw [show z + s + (slideParam p s).1 l.succ = s + (z + p.1 l.succ) by simp only [slideParam, Fin.cons_succ]; ring]; exact s5 l
  have dz : Differentiable ℂ fun s => z + s := (differentiable_const _).add differentiable_id
  have da : ∀ i, Differentiable ℂ fun s => (slideParam p s).1 i := fun i => by
    refine Fin.cases ?_ (fun i => ?_) i
    · simp only [slideParam, Fin.cons_zero]; exact (differentiable_const _).sub differentiable_id
    · simp only [slideParam, Fin.cons_succ]; exact differentiable_const _
  have db : ∀ i, Differentiable ℂ fun s => (slideParam p s).2 i := fun i => differentiable_const _
  have eT : ∀ s, e τ * (∏ k : Fin n, e ((slideParam p s).2 k)) / ((∏ k, a (slideParam p s) k) * e (z + s)) = e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e z) := fun s => by
    congr 1
    rw [prod_a, prod_a, ← e_add, ← e_add, Fin.sum_univ_succ, Fin.sum_univ_succ]
    simp only [slideParam, Fin.cons_zero, Fin.cons_succ]
    congr 1; ring
  have key := line_zero h c (f := fun s => contSolution j (z + s) (slideParam p s) τ - ∑ l, gSol l (z + s) (slideParam p s) τ * Mexp (z + s) (slideParam p s) τ l j)
    (fun s hs => by
      obtain ⟨g1, g2, g3⟩ := good s hs
      exact (contSolution_d h dz da db g1 g2 j).sub (DifferentiableAt.fun_sum fun l _ => (gSol_d h dz da db g1 g2 l (by rw [eT]; exact hT)).mul
        (Mexp_d h (dz s) (fun i => da i s) (fun i => db i s) g1 l j g2 (g3 l))))
    (-z.im) (fun s hs him => by
      obtain ⟨g1, g2, g3⟩ := good s hs
      have hn : ‖e (z + s)‖ < 1 := norm_e_lt (by rw [add_im]; linarith)
      have hR := nonRes h (p := -slideParam p s) (res_neg g1) j
      rw [neg_neg] at hR
      have e1 : contSolution j (z + s) (slideParam p s) τ = fSol j (z + s) (slideParam p s) τ := (fSol_eq h _ hn j).symm
      show contSolution j (z + s) (slideParam p s) τ - _ = 0
      rw [e1, sub_eq_zero]
      refine row_eq (norm_e_lt h) j hR hn ?_ (th_ne h g2) fun l => ?_
      · have h1 := eT s ▸ hT
        rwa [Finset.prod_div_distrib, Fin.prod_univ_succ (b τ (slideParam p s)), div_div]
      · have := th_ne h (g3 l)
        unfold th at this
        rwa [add_comm, e_add] at this)
    0 (fun k => by
      simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
      obtain ⟨r1, r2, r3, r4, r5⟩ := hr
      rw [zero_add]
      rcases k with (k | k | k) | (k | k)
      · exact flip (r1 0) rfl
      · exact flip (r3 0 k) (by simp only [c, Sum.elim_inl, Sum.elim_inr]; ring)
      · exact r4 k.succ 0 (Fin.succ_ne_zero k)
      · exact hz
      · exact hza k.succ)
  simp only [add_zero, slideParam_zero] at key
  exact sub_eq_zero.1 key

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
