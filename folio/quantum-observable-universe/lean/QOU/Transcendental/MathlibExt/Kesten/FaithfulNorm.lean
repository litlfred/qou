import QOU.Transcendental.MathlibExt.Kesten.CompletionNorm
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.CStarAlgebra.Hom

/-!
# A completion with a faithful Haar state is the reduced C*-algebra

Let `j : A → B` be a *-homomorphism into a C*-algebra, such that the Haar state extends to
a continuous functional `φ` on `B`. If `φ(b* b) = 0` only for `b = 0`, then `‖j(a)‖ = ‖λ(a)‖`.

*Why.* Let `C` be the closure of all pairs `(j(a), λ(a))` in the product of the two C*-algebras.
Both projections of `C` are injective. If `(0, t)` is a limit of pairs, `t = 0` because `‖λ(a)‖ ≤
‖j(a)‖`. If `(b, 0)` is one, `φ(b* b)` is the limit of `h(a* a) = ‖λ(a) 1‖²`, which is `0`, so `b =
0`. An injective *-homomorphism of C*-algebras preserves the norm.

Archimedean step: T3 norm_eq_norm_lam

-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.3, (ii) implies (i)
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- If the Haar state is faithful on a completion, the norm of the completion is the reduced norm.
-/
theorem norm_eq_norm_lam (V : G.GNS) {B : Type*} [CStarAlgebra B] (j : A →⋆ₐ[ℂ] B) (φ : B →L[ℂ] ℂ)
    (hφ : ∀ a, φ (j a) = G.haar a) (hf : ∀ b, φ (star b * b) = 0 → b = 0) (a : A) :
    ‖j a‖ = ‖V.lam a‖ := by
  let ρ : A →⋆ₐ[ℂ] B × (V.H →L[ℂ] V.H) := j.prod V.lam
  let C := ρ.range.topologicalClosure
  haveI : IsClosed (C : Set (B × (V.H →L[ℂ] V.H))) := StarSubalgebra.isClosed_topologicalClosure _
  let p : C →⋆ₐ[ℂ] B := (StarAlgHom.fst ℂ B (V.H →L[ℂ] V.H)).comp C.subtype
  let q : C →⋆ₐ[ℂ] (V.H →L[ℂ] V.H) := (StarAlgHom.snd ℂ B (V.H →L[ℂ] V.H)).comp C.subtype
  have hC : ∀ c : C, ∃ s : ℕ → A, Filter.Tendsto (fun n => ρ (s n)) Filter.atTop (nhds c.1) := by
    intro c
    obtain ⟨t, ht, h⟩ := mem_closure_iff_seq_limit.1 c.2
    choose s hs using ht
    exact ⟨s, (funext hs : (fun n => ρ (s n)) = t) ▸ h⟩
  have hp : Function.Injective p := by
    refine (injective_iff_map_eq_zero p).2 fun c hc => Subtype.ext (Prod.ext hc ?_)
    obtain ⟨s, hs⟩ := hC c
    have h1 := (hs.fst_nhds).norm
    have h2 := (hs.snd_nhds).norm
    rw [show c.1.1 = 0 from hc, norm_zero] at h1
    exact norm_le_zero_iff.1 (le_of_tendsto_of_tendsto' h2 h1 fun n => norm_lam_le V j φ hφ (s n))
  have hq : Function.Injective q := by
    refine (injective_iff_map_eq_zero q).2 fun c hc => Subtype.ext (Prod.ext ?_ hc)
    obtain ⟨s, hs⟩ := hC c
    refine hf _ ?_
    have h1 : Filter.Tendsto (fun n => φ (star (j (s n)) * j (s n))) Filter.atTop
        (nhds (φ (star c.1.1 * c.1.1))) :=
      (φ.continuous.tendsto _).comp ((hs.fst_nhds.star).mul hs.fst_nhds)
    have h2 : Filter.Tendsto (fun n => inner ℂ (V.lam (s n) (V.vec 1)) (V.lam (s n) (V.vec 1)))
        Filter.atTop (nhds (inner ℂ (0 : V.H) 0)) := by
      have h3 : Filter.Tendsto (fun n => V.lam (s n) (V.vec 1)) Filter.atTop (nhds 0) := by
        have := ((ContinuousLinearMap.apply ℂ V.H (V.vec 1)).continuous.tendsto _).comp hs.snd_nhds
        rwa [show c.1.2 = 0 from hc, map_zero] at this
      exact h3.inner h3
    rw [inner_zero_left] at h2
    refine tendsto_nhds_unique h1 (h2.congr fun n => ?_)
    rw [V.lam_vec, V.inner_vec, mul_one, ← map_star, ← map_mul, hφ]
  let c : C := ⟨ρ a, StarSubalgebra.le_topologicalClosure _ ⟨a, rfl⟩⟩
  exact (NonUnitalStarAlgHom.norm_map p hp c).trans (NonUnitalStarAlgHom.norm_map q hq c).symm

end MathlibExt.CompactQuantumGroup
