import QOU.Transcendental.MathlibExt.Kesten.HaarTwist
import Mathlib.Analysis.CStarAlgebra.Classes

/-!
# The Haar state is faithful on the reduced C*-algebra

Let `j : A → B` be a *-homomorphism with dense image into a C*-algebra, with `‖j(a)‖ = ‖λ(a)‖`, such
that the Haar state extends to a continuous functional `φ` on `B`. Then `φ(b* b) = 0` only for `b =
0`.

*Why.* Let `j(a_n) → b`. Then `λ(a_n)` converges to an operator `T` with `‖T 1‖² = φ(b* b) = 0`.
With `x'` from `exists_haar_twist`, `⟨y, T x⟩ = lim h(y* a_n x) = lim h(x' y* a_n) = ⟨(x' y*)*, T 1⟩
= 0` for all `x` and `y` in `A`. So `T = 0`, and `‖b‖ = ‖T‖ = 0`.

Archimedean step: T3 eq_zero_of_haar_eq_zero

-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.3, (i) implies (ii)
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- The Haar state is faithful on a completion for the reduced norm. -/
theorem eq_zero_of_haar_eq_zero (V : G.GNS) {B : Type*} [CStarAlgebra B] (j : A →⋆ₐ[ℂ] B)
    (hj : DenseRange j) (φ : B →L[ℂ] ℂ) (hφ : ∀ a, φ (j a) = G.haar a)
    (hn : ∀ a, ‖j a‖ = ‖V.lam a‖) (b : B) (hb : φ (star b * b) = 0) : b = 0 := by
  obtain ⟨t, ht, hs⟩ := mem_closure_iff_seq_limit.1 (hj b)
  choose s hs' using ht
  have hs1 : Filter.Tendsto (fun n => j (s n)) Filter.atTop (nhds b) := 
    (funext hs' : (fun n => j (s n)) = t) ▸ hs
  have hc : CauchySeq fun n => V.lam (s n) := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 hs1.cauchySeq ε hε
    refine ⟨N, fun n h => ?_⟩
    have := hN n h
    rwa [dist_eq_norm, ← map_sub, hn, map_sub, ← dist_eq_norm] at this
  obtain ⟨T, hT⟩ := cauchySeq_tendsto_of_complete hc
  have app : ∀ x, Filter.Tendsto (fun n => V.lam (s n) x) Filter.atTop (nhds (T x)) := fun x =>
    ((ContinuousLinearMap.apply ℂ V.H x).continuous.tendsto _).comp hT
  have h1 : T (V.vec 1) = 0 := by
    have e1 := (app (V.vec 1)).inner (𝕜 := ℂ) (app (V.vec 1))
    have e2 : Filter.Tendsto (fun n => φ (star (j (s n)) * j (s n))) Filter.atTop
        (nhds (φ (star b * b))) := (φ.continuous.tendsto _).comp (hs1.star.mul hs1)
    rw [hb] at e2
    refine inner_self_eq_zero.1 (tendsto_nhds_unique e1 (e2.congr fun n => ?_))
    rw [V.lam_vec, V.inner_vec, mul_one, ← map_star, ← map_mul, hφ]
  have h2 : ∀ y x, inner ℂ (V.vec y) (T (V.vec x)) = 0 := by
    intro y x
    obtain ⟨x', hx'⟩ := exists_haar_twist G x
    have e1 := (tendsto_const_nhds (x := V.vec y)).inner (𝕜 := ℂ) (app (V.vec x))
    have e2 := (tendsto_const_nhds (x := V.vec (star (x' * star y)))).inner (𝕜 := ℂ) (app (V.vec 1))
    rw [h1, inner_zero_right] at e2
    refine tendsto_nhds_unique e1 (e2.congr fun n => ?_)
    rw [V.lam_vec, V.lam_vec, V.inner_vec, V.inner_vec, mul_one, star_star, ← mul_assoc, hx',
      mul_assoc]
  have h3 : T = 0 := by
    refine ContinuousLinearMap.ext fun x => ?_
    refine V.dense.induction_on x (isClosed_eq T.continuous continuous_const) fun x => ?_
    refine ext_inner_left ℂ fun y => ?_
    rw [ContinuousLinearMap.zero_apply, inner_zero_right]
    exact V.dense.induction_on y (isClosed_eq (by fun_prop) continuous_const) fun y => h2 y x
  rw [h3] at hT
  have e1 := hs1.norm
  have e2 := hT.norm
  rw [norm_zero] at e2
  exact norm_eq_zero.1 (tendsto_nhds_unique e1 (e2.congr fun n => (hn _).symm))

end MathlibExt.CompactQuantumGroup
