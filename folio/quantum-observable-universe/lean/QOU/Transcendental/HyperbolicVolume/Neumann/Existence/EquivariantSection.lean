import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.EquivariantStep

/-!
# An equivariant section without zeros

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_equivariant_ne_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric Topology Module Filter

/-- **An equivariant section without zeros.** A group `G` acts on an open set `U` of `E`. Let `r` be a section for a cocycle with values in the
endomorphisms of `F`, where `dim E < dim F`. Let finitely many charts `N i`, each disjoint from its translates, have functions `f i` with
locally finite supports `A i ⊆ N i`. If `r` has no zero outside the translates of the sets `{f i ≠ 0}`, then there is a section `r'`
without zeros that is equal to `r` outside these translates. -/
theorem exists_equivariant_ne_zero {E F G ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F] (hdim : finrank ℝ E < finrank ℝ F) [Group G] [MulAction G E] {U : Set E} (hU : IsOpen U)
    (hs : ∀ γ : G, ContDiffOn ℝ (⊤ : ℕ∞) (fun p : E => γ • p) U)
    {c : G → E → F →L[ℝ] F} (hc : ∀ γ, ContDiffOn ℝ (⊤ : ℕ∞) (c γ) U) (h1 : ∀ p ∈ U, ∀ v, c 1 p v = v)
    (hmul : ∀ γ δ, ∀ p ∈ U, ∀ v, c (γ * δ) p v = c γ (δ • p) (c δ p v)) {r : E → F} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r U)
    (heq : ∀ γ, ∀ p ∈ U, r (γ • p) = c γ p (r p)) (I : Finset ι) {A N : ι → Set E} (hAN : ∀ i, A i ⊆ N i) (hN : ∀ i, IsOpen (N i))
    (hNU : ∀ i, N i ⊆ U) (hdis : ∀ i, ∀ γ : G, ∀ p ∈ N i, γ • p ∈ N i → γ = 1)
    (hA : ∀ i, ∀ p ∈ U, (∀ γ : G, γ • p ∉ A i) → ∀ᶠ q in 𝓝 p, ∀ γ : G, γ • q ∉ A i)
    {f : ι → E → ℝ} (hf : ∀ i, ContDiff ℝ (⊤ : ℕ∞) (f i)) (hfA : ∀ i p, f i p ≠ 0 → p ∈ A i)
    (h0 : ∀ p ∈ U, r p = 0 → ∃ i ∈ I, ∃ γ : G, f i (γ • p) ≠ 0) :
    ∃ r' : E → F, ContDiffOn ℝ (⊤ : ℕ∞) r' U ∧ (∀ γ, ∀ p ∈ U, r' (γ • p) = c γ p (r' p)) ∧ (∀ p ∈ U, r' p ≠ 0) ∧
      ∀ p ∈ U, (∀ i ∈ I, ∀ γ : G, f i (γ • p) = 0) → r' p = r p := by
  induction I using Finset.cons_induction generalizing r with
  | empty => exact ⟨r, hr, heq, fun p hp h => by obtain ⟨i, hi, -⟩ := h0 p hp h; exact absurd hi (Finset.notMem_empty i), fun _ _ _ => rfl⟩
  | cons i I hi ih =>
    obtain ⟨r₁, a1, a2, a3, a4⟩ := exists_equivariant_step hdim hU hs hc h1 hmul hr heq (hAN i) (hN i) (hNU i) (hdis i) (hA i) (hf i) (hfA i)
    obtain ⟨r', b1, b2, b3, b4⟩ := ih a1 a2 fun p hp h => by
      by_cases h2 : ∀ γ : G, f i (γ • p) = 0
      · obtain ⟨j, hj, γ, hγ⟩ := h0 p hp ((a4 p h2).symm.trans h)
        rcases Finset.mem_cons.1 hj with rfl | hj
        · exact absurd (h2 γ) hγ
        · exact ⟨j, hj, γ, hγ⟩
      · push_neg at h2
        obtain ⟨γ, hγ⟩ := h2
        exact absurd h (a3 p hp γ hγ)
    exact ⟨r', b1, b2, b3, fun p hp h =>
      (b4 p hp fun j hj => h j (Finset.mem_cons_of_mem hj)).trans (a4 p (h i (Finset.mem_cons_self i I)))⟩

end QOU.HyperbolicVolume.Neumann
