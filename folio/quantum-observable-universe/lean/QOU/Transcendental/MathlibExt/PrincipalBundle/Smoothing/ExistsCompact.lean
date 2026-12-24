import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing.TwistedMulRight
import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing.ExistsLocal

/-!
# Smoothing near a compact set

Archimedean step: T3 exists_compact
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

/-- The step for a compact set. -/
theorem exists_compact [SigmaCompactSpace M] (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) {O K : Set M} (hO : IsOpen O) (hK : IsCompact K) (hKO : K ⊆ O)
    {u : M → G} (hu : Continuous u) :
    ∃ u' : M → G, Continuous u' ∧ (∀ x ∉ O, u' x = u x) ∧ (∀ x, S u x → S u' x) ∧
      ∀ x ∈ K, S u' x := by
  have key : ∀ N ∈ 𝓝 (1 : G), ∃ N' ∈ 𝓝 (1 : G), ∀ g : M → G, Continuous g → (∀ x, g x ∈ N') →
      ∃ g' : M → G, Continuous g' ∧ (∀ x, g' x ∈ N) ∧ (∀ x ∉ O, g' x = g x) ∧
        (∀ x, S (g * u) x → S (g' * u) x) ∧ ∀ x ∈ K, S (g' * u) x := by
    refine hK.induction_on (p := fun t => ∀ N ∈ 𝓝 (1 : G), ∃ N' ∈ 𝓝 (1 : G), ∀ g : M → G,
      Continuous g → (∀ x, g x ∈ N') → ∃ g' : M → G, Continuous g' ∧ (∀ x, g' x ∈ N) ∧
        (∀ x ∉ O, g' x = g x) ∧ (∀ x, S (g * u) x → S (g' * u) x) ∧ ∀ x ∈ t, S (g' * u) x)
      ?_ ?_ ?_ ?_
    · exact fun N hN => ⟨N, hN, fun g cg hg => ⟨g, cg, hg, fun _ _ => rfl, fun _ h => h, by simp⟩⟩
    · intro s t hst ht N hN
      obtain ⟨N', hN', h⟩ := ht N hN
      refine ⟨N', hN', fun g cg hg => ?_⟩
      obtain ⟨g', a, b, c, d, e⟩ := h g cg hg
      exact ⟨g', a, b, c, d, fun x hx => e x (hst hx)⟩
    · intro s t hs ht N hN
      obtain ⟨N₁, hN₁, h₁⟩ := ht N hN
      obtain ⟨N₂, hN₂, h₂⟩ := hs N₁ hN₁
      refine ⟨N₂, hN₂, fun g cg hg => ?_⟩
      obtain ⟨g₁, a, b, c, d, e⟩ := h₂ g cg hg
      obtain ⟨g₂, a', b', c', d', e'⟩ := h₁ g₁ a b
      exact ⟨g₂, a', b', fun x hx => (c' x hx).trans (c x hx), fun x hx => d' x (d x hx),
        fun x hx => hx.elim (fun h => d' x (e x h)) (e' x)⟩
    · intro x hx
      obtain ⟨t, ht, h⟩ := exists_local hG (hS.mul_right hG hu) hO (hKO hx)
      exact ⟨t, mem_nhdsWithin_of_mem_nhds ht, h⟩
  obtain ⟨N', hN', h⟩ := key univ univ_mem
  obtain ⟨g', a, -, c, d, e⟩ := h 1 continuous_const fun _ => mem_of_mem_nhds hN'
  exact ⟨g' * u, a.mul hu, fun x hx => by simp [c x hx], fun x hx => d x (by simpa using hx), e⟩

end LieSmoothing
