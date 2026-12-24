import QOU.Transcendental.MathlibExt.ChartInduction.Manifold
import QOU.Transcendental.MathlibExt.FibreEuler
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Degree
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.FiniteOrder
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Glue
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.PiecesEuler
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.PreimagePieces
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.RealStructure

/-!
# The Riemann–Hurwitz formula for holomorphic maps

Let `π : S → Y` be a non-constant holomorphic map of connected Riemann surfaces with `S` compact, and
`e_x = mult π x` its multiplicity at `x`. Then there is a number `d > 0` such that every fibre is finite
with `d` points counted with multiplicity, only finitely many points have `e_x ≠ 1`, and

  `χ(S) + ∑ (e_x - 1) = d χ(Y)`

(`riemann_hurwitz`). The Euler characteristics are those of singular homology. Coefficients may be taken in
any commutative Artinian ring `k`; the lengths of the homology modules are then counted, and the sum is
multiplied by the length of `k`. Artinian is the weakest hypothesis under which these lengths are finite,
since a point has `H₀ = k`. For a field the length is one (`riemann_hurwitz_simple`).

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

open Set Topology Filter Manifold MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge

universe u

local notation "χ" => EulerCharExactSequence.eulerChar

/-- Only finitely many points have multiplicity other than one. -/
theorem finite_support_mult {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S]
    [TopologicalSpace Y] [ChartedSpace ℂ Y] [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y]
    [CompactSpace S] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hfin : ∀ x, analyticOrderAt (coord π x) (chartAt ℂ x x) ≠ ⊤) :
    (Function.support fun x => mult π x - 1).Finite := by
  choose he α hxα _ hα0 hα using fun x => exists_local_form hπ x (hfin x) univ_mem
  obtain ⟨t, -, htc⟩ := isCompact_univ.elim_nhds_subcover (fun x => (α x).source)
    fun x _ => (α x).open_source.mem_nhds (hxα x)
  refine t.finite_toSet.subset fun z hz => ?_
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (htc (mem_univ z))
  by_contra hzt
  exact hz (by
    change mult π z - 1 = 0
    rw [(hα x z hzx).2.2 fun e => hzt (e ▸ hxt)])

/-- **The formula over a small convex set.** -/
theorem balanced_of_convex (k : Type u) [CommRing k] [IsArtinianRing k] {S Y : Type u}
    [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y] [ChartedSpace ℂ Y] {π : C(S, Y)}
    {y : Y} {F : Finset S} {α : S → OpenPartialHomeomorph S ℂ} {r : ℝ} {U : Set Y}
    (h : FibreCharts π y F α r U) {W : Set Y} (hWU : W ⊆ U) (hWo : IsOpen W) (hWn : W.Nonempty)
    (hWc : Convex ℝ (chartAt ℂ y '' W)) :
    Balanced k π (∑ x ∈ F, mult π x) (fun x => mult π x - 1) W := by
  obtain ⟨n, O, ho, hd, hc, hu, hn⟩ := preimage_pieces h hWU hWo hWn hWc
  obtain ⟨fE, ME, bE, hE⟩ := euler_pieces k O ho hd hc
  haveI : ContractibleSpace W := by
    haveI := hWc.contractibleSpace (hWn.image _)
    exact ((chartAt ℂ y).homeomorphOfImageSubsetSource (hWU.trans h.sub) rfl).contractibleSpace
  obtain ⟨fB, MB, bB, hB⟩ := euler_pieces k (fun _ : Fin 1 => W) (fun _ => hWo)
    (fun i j hij => (hij (Subsingleton.elim i j)).elim) fun _ => inferInstance
  rw [hu] at fE bE hE
  rw [iUnion_const] at fB bB hB
  refine ⟨fB, fE, max ME MB, bB.mono (le_max_right _ _), bE.mono (le_max_left _ _), fun M' hM' => ?_⟩
  rw [hE M' ((le_max_left _ _).trans hM'), hB M' ((le_max_right _ _).trans hM'), ← hn]
  push_cast
  ring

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
  haveI := isManifold_real Y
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

/-- **The Riemann–Hurwitz formula over a field** (a commutative ring that is simple as a module):
`χ(S) = d χ(Y) - ∑ (e_x - 1)`. -/
theorem riemann_hurwitz_simple (k : Type u) [CommRing k] [IsSimpleModule k k] {S Y : Type u}
    [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y] [ChartedSpace ℂ Y]
    [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] [CompactSpace S] [T2Space S] [T2Space Y]
    [PreconnectedSpace S] [PreconnectedSpace Y] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hne : ∃ a b, π a ≠ π b) :
    ∃ d : ℕ, 0 < d ∧ (∀ y, (π ⁻¹' {y}).Finite ∧ ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = d) ∧
      (∀ x, mult π x ≠ 0) ∧ (Function.support fun x => mult π x - 1).Finite ∧
      FinLen (fullCpx k (singular S)) ∧ FinLen (fullCpx k (singular Y)) ∧ ∃ M,
        Bdd (fullCpx k (singular S)) M ∧ Bdd (fullCpx k (singular Y)) M ∧ ∀ M', M ≤ M' →
          χ (fullCpx k (singular S)) M' =
            d * χ (fullCpx k (singular Y)) M' - (∑ᶠ x, (mult π x - 1) : ℕ) := by
  haveI : IsArtinianRing k := inferInstanceAs (IsArtinian k k)
  obtain ⟨d, h1, h2, h3, h4, h5, h6, M, h7, h8, h9⟩ := riemann_hurwitz k hπ hne
  refine ⟨d, h1, h2, h3, h4, h5, h6, M, h7, h8, fun M' hM' => ?_⟩
  have hl : EulerCharExactSequence.len (k := k) k = 1 := by
    simp [EulerCharExactSequence.len]
  have := h9 M' hM'
  rw [hl, mul_one] at this
  linarith

end MathlibExt.RiemannHurwitzHolomorphic

end
