import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `exists_uniform_near_compact_norm`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
section Aux

/-- Normed-group form of `exists_uniform_near_compact`. -/
lemma exists_uniform_near_compact_norm {α β : Type*} [PseudoMetricSpace α]
    [SeminormedAddCommGroup β] {s : Set α} (hs : IsCompact s) (f : α → β)
    (hf : ∀ a ∈ s, ContinuousAt f a) {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ a ∈ s, ∀ b, dist a b < η → ‖f b - f a‖ < ε := by
  obtain ⟨η, hη, h⟩ := exists_uniform_near_compact hs f hf hε
  exact ⟨η, hη, fun a ha b hab => by rw [← dist_eq_norm, dist_comm]; exact h a ha b hab⟩

end Aux
end KZHolonomy
