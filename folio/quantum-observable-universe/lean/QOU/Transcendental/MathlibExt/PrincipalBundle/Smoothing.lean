import MathlibExt.StableSequence
import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing.ExistsCompact

/-!
# Smoothing maps into a Lie group

Let `M` be a σ-compact Hausdorff finite-dimensional manifold and `G` a Lie group, not necessarily
of finite dimension. A *smoothness condition* on maps `g : M → G` is one that, near each point,
says that `g · k` is `C^n` for a fixed continuous `k` (`Twisted`). `exists_twisted` gives a
continuous `g` that satisfies the condition everywhere. Sections of a smooth principal bundle are of
this form, relative to a continuous section (`PrincipalBundle/SmoothSection.lean`).

## The argument

Near a point `x₀` compose `g k k(x₀)⁻¹` with the chart of `G` at `1`. The result is a continuous map
into a vector space, so a partition of unity gives a smooth map `f` as close to it as wanted. Move
towards `f` inside the chart, with a bump function as parameter. The new map is smooth where the bump
function is `1`, and it is still smooth wherever the old one was (`exists_local`). Finitely many
steps treat a compact set (`exists_compact`), and an exhaustion by compact sets treats `M`: step `n`
changes nothing on the `n`-th set, so the limit exists.

The steps are in `PrincipalBundle/Smoothing/`, one analytic statement to a file.

Archimedean step: T3 exists_twisted
-/

set_option autoImplicit false

namespace LieSmoothing

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  [IsManifold IM ∞ M] [T2Space M]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [I.Boundaryless] [TopologicalSpace G] [ChartedSpace H G] [Group G]
  {n : ℕ∞} [LieGroup I n G]

/-- **Smoothing.** For every smoothness condition there is a continuous map that satisfies it
everywhere. -/
theorem exists_twisted [SigmaCompactSpace M] (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) : ∃ g : M → G, Continuous g ∧ ∀ x, S g x := by
  haveI : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional IM
  let K := CompactExhaustion.choice M
  -- step `j` changes nothing on `K j`
  have step : ∀ (j : ℕ) (u : {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 1), S u x}),
      ∃ u' : {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 2), S u x}, ∀ x ∈ K j, u'.1 x = u.1 x := by
    rintro j ⟨u, cu, hu⟩
    obtain ⟨u', cu', h1, h2, h3⟩ := exists_compact hG hS (O := (K j)ᶜ)
      (K := K (j + 2) \ interior (K (j + 1))) (K.isCompact j).isClosed.isOpen_compl
      ((K.isCompact (j + 2)).diff isOpen_interior)
      (fun x hx hxj => hx.2 (K.subset_interior_succ j hxj)) cu
    refine ⟨⟨u', cu', fun x hx => ?_⟩, fun x hx => h1 x fun h => h hx⟩
    by_cases hx' : x ∈ interior (K (j + 1))
    · exact h2 x (hu x (interior_subset hx'))
    · exact h3 x ⟨hx, hx'⟩
  obtain ⟨u₀, cu₀, -, -, hu₀⟩ := exists_compact hG hS isOpen_univ (K.isCompact 1)
    (subset_univ _) (u := 1) continuous_const
  choose next hnext using step
  let u : ∀ j, {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 1), S u x} :=
    fun j => Nat.rec ⟨u₀, cu₀, hu₀⟩ next j
  have hu : ∀ j, ∀ x ∈ K j, (u (j + 1)).1 x = (u j).1 x := fun j => hnext j (u j)
  obtain ⟨v, hv⟩ := StableSequence.exists_eq (K := fun j => K j) (fun _ _ h => K.subset h)
    K.exists_mem (fun j => (u j).1) hu
  have hev : ∀ x, v =ᶠ[𝓝 x] (u (K.find x + 1)).1 := fun x => by
    filter_upwards [mem_interior_iff_mem_nhds.1 (K.subset_interior_succ _ (K.mem_find x))] with y hy
    exact hv _ y hy
  refine ⟨v, continuous_iff_continuousAt.2 fun x =>
    (u (K.find x + 1)).2.1.continuousAt.congr (hev x).symm,
    fun x => hS.congr (hev x) ((u (K.find x + 1)).2.2 x ?_)⟩
  exact K.subset (by omega) (K.mem_find x)

end LieSmoothing
