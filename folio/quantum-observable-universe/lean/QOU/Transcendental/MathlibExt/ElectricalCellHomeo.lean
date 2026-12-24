import Mathlib.Topology.Algebra.Module.Basic
import QOU.Transcendental.MathlibExt.ElectricalCellRegularLimit

/-!
# The parametrisations of the cells are homeomorphisms (Lam–Pylyavskyy, Proposition 4.2)

Let `K` be a topological commutative ring in which inversion is continuous at the invertible
elements, for example a topological field, a complete normed commutative ring, or a commutative ring
with the discrete topology. For a reduced word `l`, the map `ψ_l(a) = u_{i₁}(a₁) ⋯ u_{i_ℓ}(a_ℓ)` is a
homeomorphism from the invertible parameters onto its image, for the topology of pointwise
convergence on the group. For free modules of finite rank this is the topology of the matrix entries.

Proof. The parameters are regular functions of the matrix entries of the product
(`exists_isRegular_param`), and regular functions are continuous (`IsRegular.tendsto`).

Archimedean step: T3 `MathlibExt.Electrical.Cells.isEmbedding_evalWord`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid Filter Topology

/-- **The parametrisation of a cell is a homeomorphism onto its image**, for invertible parameters
in a topological commutative ring with continuous inversion, and the topology of pointwise
convergence. The vectors `x` form a path with a left end `y`, the forms `ω(xᵢ, ·)` are continuous,
and the coordinates on the span of `x` are given by a continuous linear map `g`. -/
theorem isEmbedding_evalWord {K : Type*} [CommRing K] [TopologicalSpace K] [IsTopologicalRing K]
    {m : ℕ} {V : Type*} [AddCommGroup V] [Module K V] [TopologicalSpace V] [IsTopologicalAddGroup V]
    [ContinuousSMul K V] {ω : LinearMap.BilinForm K V} {x : Fin m → V}
    (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K)) (hω : ω.IsAlt)
    (hx : IsPath ω x) (hc : ∀ i, Continuous (ω (x i))) (g : V →L[K] (Fin m → K))
    (hg : ∀ i, g (x i) = Pi.single i 1) {y : V} (hy : IsLeftEnd ω x y) {l : List (Fin m)} {w}
    (hl : IsReduced l w) :
    IsEmbedding fun (a : {a : Fin l.length → K // ∀ k, IsUnit (a k)}) (v : V) =>
      evalWord (expGen hω x) l a v := by
  have hgx : ∀ c : Fin m → K, g (∑ i, c i • x i) = c := fun c => by
    rw [map_sum]
    simp only [map_smul, hg]
    funext k
    simp [Finset.sum_apply, Pi.single_apply]
  have hword : ∀ l : List (Fin m), Continuous fun p : (Fin l.length → K) × V =>
      evalWord (expGen hω x) l p.1 p.2 := by
    intro l
    induction l with
    | nil => exact continuous_snd
    | cons i l ih =>
      simp only [evalWord, Module.End.mul_apply]
      have h1 : Continuous fun p : (Fin (i :: l).length → K) × V =>
          evalWord (expGen hω x) l (fun k => p.1 k.succ) p.2 :=
        ih.comp (f := fun p : (Fin (i :: l).length → K) × V =>
          ((fun k : Fin l.length => p.1 k.succ), p.2)) ((continuous_pi fun k => (continuous_apply _).comp continuous_fst).prodMk
          continuous_snd)
      simp only [expGen_eq, gen, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply,
        ExpBraid.trans_apply]
      exact h1.add (((continuous_apply _).comp continuous_fst).smul
        ((((hc i).comp h1).smul continuous_const).const_smul _))
  have hcont : Continuous fun (a : {a : Fin l.length → K // ∀ k, IsUnit (a k)}) (v : V) =>
      evalWord (expGen hω x) l a v :=
    continuous_pi fun v => (hword l).comp
      (continuous_subtype_val.prodMk continuous_const)
  refine ⟨isInducing_iff_nhds.mpr fun a₀ => le_antisymm (hcont.tendsto a₀).le_comap ?_, ?_⟩
  · rw [nhds_subtype_eq_comap, ← tendsto_iff_comap]
    obtain ⟨f, hf, hfa⟩ := exists_isRegular_param (K := K) hl
    suffices h : Tendsto (fun a : {a : Fin l.length → K // ∀ k, IsUnit (a k)} =>
        f (evalWord (stdExp K m) l a.1)) (comap (fun (a : {a : Fin l.length → K // ∀ k, IsUnit (a k)})
          (v : V) => evalWord (expGen hω x) l a v) (𝓝 fun v => evalWord (expGen hω x) l a₀ v))
        (𝓝 (f (evalWord (stdExp K m) l a₀.1))) by
      rw [hfa _ a₀.2] at h
      exact h.congr fun a => hfa _ a.2
    refine tendsto_pi_nhds.mpr fun k => (hf k).tendsto hinv ⟨a₀.1, a₀.2, rfl⟩ ?_
    rintro _ ⟨v, k, rfl⟩
    have hrec : ∀ (a : Fin l.length → K) (k : Fin m), evalWord (stdExp K m) l a v k.succ
        = g (evalWord (expGen hω x) l a (fromStd x y v) - v 0 • y) k := fun a k => by
      rw [← fromStd_evalWord hω hx hy, fromStd_apply, evalWord_stdExp_zero, add_sub_cancel_left, hgx]
    refine Fin.cases ?_ (fun k => ?_) k
    · simp only [evalWord_stdExp_zero]; exact tendsto_const_nhds
    · simp only [hrec]
      exact ((continuous_apply k).comp g.continuous).continuousAt.tendsto.comp
        ((tendsto_pi_nhds.mp tendsto_comap (fromStd x y v)).sub_const _)
  · intro a a' h
    exact Subtype.ext (evalWord_injective hω hx hy hl (fun k => (a.2 k).mem_nonZeroDivisors)
      (fun k => (a'.2 k).mem_nonZeroDivisors) (LinearMap.ext fun v => congrFun h v))

end MathlibExt.Electrical.Cells
