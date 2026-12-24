import QOU.Transcendental.MathlibExt.ChartInduction.Manifold
import QOU.Transcendental.MathlibExt.FibreEuler
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Degree
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.FiniteOrder
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.FiniteSupport
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.SmallSet

/-!
# The Riemann–Hurwitz formula for holomorphic maps

Let `π : S → Y` be a non-constant holomorphic map of connected Riemann surfaces with `S` compact, and
`e_x = mult π x` its multiplicity at `x`. Then there is a number `d > 0` such that every fibre is finite
with `d` points counted with multiplicity, only finitely many points have `e_x ≠ 1`, and

  `χ(S) + ∑ (e_x - 1) = d χ(Y)`

(`riemann_hurwitz`). The Euler characteristics are those of singular homology. Coefficients may be taken in
any commutative Artinian ring `k`; the lengths of the homology modules are then counted, and the sum is
multiplied by the length of `k`. Artinian is the weakest hypothesis under which these lengths are finite,
since a point has `H₀ = k`. For a field the length is one (`riemann_hurwitz_simple` in `OverField`).

**Why.** Over a small set `W` that is convex in a chart, `π⁻¹(W)` is a disjoint union of discs. There are
`d` of them if `W` misses the branch point `y`, and one for each point of the fibre if `W` contains it; in
the second case the missing discs are exactly `∑ (e_x - 1)`. The formula therefore holds over `W`. By
Mayer–Vietoris in `Y` and in `S` it passes to unions, and `Y` is a finite union of such sets whose
intersections are again of this kind.

No triangulation is used, and compactness of `Y` is a consequence, since `π` is onto.

Archimedean step: T3 riemann_hurwitz
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold ContDiff MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge

universe u

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **The Riemann–Hurwitz formula** for a non-constant holomorphic map of connected Riemann surfaces, the
first compact, with singular homology over a commutative Artinian ring. -/
theorem riemann_hurwitz (k : Type u) [CommRing k] [IsArtinianRing k] {S Y : Type u}
    [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y] [ChartedSpace ℂ Y]
    [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] [CompactSpace S] [T2Space S] [T2Space Y]
    [PreconnectedSpace S] [PreconnectedSpace Y] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hne : ∃ a b, π a ≠ π b) :
    ∃ d : ℕ, 0 < d ∧ (∀ y, (π ⁻¹' {y}).Finite ∧ ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = d) ∧
      (∀ x, mult π x ≠ 0) ∧ (Function.support fun x => mult π x - 1).Finite ∧
      FinLen (fullCpx k (singular S)) ∧ FinLen (fullCpx k (singular Y)) ∧ ∃ M,
        Bdd (fullCpx k (singular S)) M ∧ Bdd (fullCpx k (singular Y)) M ∧ ∀ M', M ≤ M' →
          χ (fullCpx k (singular S)) M' +
              (∑ᶠ x, (mult π x - 1) : ℕ) * EulerCharExactSequence.len (k := k) k =
            d * χ (fullCpx k (singular Y)) M' := by
  have hfin := order_ne_top hπ hne
  have hw := finite_support_mult hπ hfin
  have hm : ∀ x, mult π x ≠ 0 := fun x => (exists_local_form hπ x (hfin x) univ_mem).1
  choose F α r U hU h using exists_fibreCharts hπ hfin
  let deg : Y → ℕ := fun y => ∑ᶠ x ∈ π ⁻¹' {y}, mult π x
  have hdeg : ∀ y, deg y = ∑ x ∈ F y, mult π x := fun y =>
    (degree_near (h y) (mem_of_mem_nhds (hU y))).2
  have hloc : IsLocallyConstant deg := (IsLocallyConstant.iff_eventually_eq deg).2 fun y => by
    filter_upwards [hU y] with y' hy'
    exact (degree_near (h y) hy').2.trans (hdeg y).symm
  obtain ⟨a, b, hab⟩ := hne
  set d := deg (π a) with hd
  have hconst : ∀ y, deg y = d := fun y => hloc.apply_eq_of_preconnectedSpace y (π a)
  have hd0 : 0 < d := by
    rw [hd, hdeg]
    exact Finset.sum_pos (fun x _ => Nat.pos_of_ne_zero (hm x)) ⟨a, ((h (π a)).fibre a).2 rfl⟩
  have hsurj : Function.Surjective π := fun y => by
    by_contra hy
    push_neg at hy
    have : F y = ∅ := Finset.eq_empty_of_forall_notMem fun x hx => hy x (((h y).fibre x).1 hx)
    have h0 := hdeg y
    rw [this, Finset.sum_empty, hconst] at h0
    omega
  haveI : CompactSpace Y := ⟨by rw [← hsurj.range_eq]; exact isCompact_range hπ.continuous⟩
  -- with the same charts, `Y` is a smooth real surface
  haveI : IsManifold 𝓘(ℝ, ℂ) ∞ Y := by
    refine isManifold_of_contDiffOn _ _ _ fun e e' he he' => ?_
    have h : e.symm ≫ₕ e' ∈ contDiffGroupoid 1 𝓘(ℂ) := HasGroupoid.compatible he he'
    have h1 : ContDiffOn ℂ 1 (e.symm ≫ₕ e') (e.symm ≫ₕ e').source := by
      have := (mem_groupoid_of_pregroupoid.1 h).1
      simpa [contDiffPregroupoid] using this
    have h2 : ContDiffOn ℂ ∞ (e.symm ≫ₕ e') (e.symm ≫ₕ e').source :=
      (h1.differentiableOn (by simp)).contDiffOn (e.symm ≫ₕ e').open_source
    simpa using h2.restrict_scalars ℝ
  let p : C(S, Y) := ⟨π, hπ.continuous⟩
  have h0 : Balanced k p d (fun x => mult π x - 1) ∅ := by
    obtain ⟨fB, M, bB, hB⟩ := euler_pieces k (fun i : Fin 0 => (∅ : Set Y)) (fun i => i.elim0)
      (fun i => i.elim0) fun i => i.elim0
    obtain ⟨fE, N, bE, hE⟩ := euler_pieces k (fun i : Fin 0 => (∅ : Set S)) (fun i => i.elim0)
      (fun i => i.elim0) fun i => i.elim0
    rw [iUnion_of_empty] at fB bB hB fE bE hE
    refine ⟨fB, by rw [preimage_empty]; exact fE, max N M, bB.mono (le_max_right _ _),
      by rw [preimage_empty]; exact bE.mono (le_max_left _ _), fun M' hM' => ?_⟩
    rw [preimage_empty, hE M' ((le_max_left _ _).trans hM'), hB M' ((le_max_right _ _).trans hM')]
    simp
  obtain ⟨fB, fE, M, bB, bE, hχ⟩ : Balanced k p d (fun x => mult π x - 1) univ := by
    refine ChartInduction.chart_induction (E := ℂ) h0
      (fun A B hA hB gA gB gI => Balanced.union k hw hA hB gA gB gI) fun y =>
        ⟨U y, hU y, fun W hWU hWo hWn _ hWc => ?_⟩
    have := balanced_of_convex k (π := p) (h y) hWU hWo hWn hWc
    rwa [show ∑ x ∈ F y, mult p x = d from (hdeg y).symm.trans (hconst y)] at this
  rw [preimage_univ] at fE bE hχ
  let eB := chainHomotopyEquiv k (Homeomorph.Set.univ Y).toHomotopyEquiv
  let eE := chainHomotopyEquiv k (Homeomorph.Set.univ S).toHomotopyEquiv
  refine ⟨d, hd0, fun y => ⟨(degree_near (h y) (mem_of_mem_nhds (hU y))).1, hconst y⟩, hm, hw,
    fE.of_homotopyEquiv eE, fB.of_homotopyEquiv eB, M, bE.of_homotopyEquiv eE,
    bB.of_homotopyEquiv eB, fun M' hM' => ?_⟩
  rw [← eulerChar_eq eE, ← eulerChar_eq eB, ← finsum_mem_univ]
  exact hχ M' hM'

end MathlibExt.RiemannHurwitzHolomorphic

end
