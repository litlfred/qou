import QOU.BraidsAndKnots.ConnectedSum.OneCrossingUnlink
import QOU.Transcendental.HyperbolicVolume.BraidClosure

/-!
# QOU.Photon: the support words of a photon are not hyperbolic

Let `w` be a braid word on `k + 1` strands that uses each generator at most once. The complement of its closure in `S³` has
no complete hyperbolic structure of finite volume. If a word misses a generator, its closure is split and there is no
complete hyperbolic structure at all; if `w` uses each generator once, the closure is the unknot. The closure of one
crossing on `m + 2` strands is the unlink with `m + 1` components, the closure of the trivial braid on `m + 1` strands.

The support words of a degree-one element (`𝟙` and `σ_i^{±1}`) and of the photon (`𝟙, σ₀, σ₁, σ₀σ₁⁻¹`) are of this kind.

**Ground ring**: `ℝ` and `ℂ`, because the closures lie in `S³` and the structure is that of `H³`.

LaTeX label: `lem:degree-one-braid-trivial-volume`

## References

- [kashaev1997] https://doi.org/10.1023/A:1007364912784 (the volume of a non-hyperbolic link is zero by convention)
-/

namespace QOU.Photon

open QOU.FluidDynamics QOU.HyperbolicVolume QOU.BraidKnot QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid

/-- **Closures of braid words that use each generator at most once are not hyperbolic**, with the two reasons: a closure is
split when a generator is missing, and it is the unknot when each generator is used once. -/
-- Ref: [leitner2026] lem:degree-one-braid-trivial-volume
theorem support_words_not_hyperbolic {k : ℕ} (w : BraidWord (k + 1)) :
    ((∀ i, (w.map BraidCrossing.gen).count i ≤ 1) →
      ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink w))ᶜ : Set S3)) ∧
    (∀ j, (∀ c ∈ w, c.gen ≠ j) → MathlibExt.SplitSphere.Split (linkInSphere (closureLink w)) ∧
      ∀ q : H3 → ((linkInSphere (closureLink w))ᶜ : Set S3), ¬ IsHyperbolicCover q) ∧
    ((∀ i, (w.map BraidCrossing.gen).count i = 1) → IsUnknot (linkInSphere (closureLink w))) :=
  ⟨closureLink_not_hyperbolic w, fun _ h => ⟨split_closureLink w h, closureLink_not_hyperbolicCover w h⟩,
    fun h => isUnknot_of_deltaEquiv (deltaEquiv_unknot_of_each_once w h)⟩

/-- **The closure of `σ_i^{±1}`** on `m + 2` strands is the unlink with `m + 1` components. -/
-- Ref: [leitner2026] lem:degree-one-braid-trivial-volume
theorem one_crossing_unlink {m : ℕ} (c : BraidCrossing (m + 2)) :
    DeltaEquiv (closureLink [c]) (closureLink ([] : BraidWord (m + 1))) :=
  deltaEquiv_unlink_of_one_crossing c

/-- **The photon's vertex word** `σ₀σ₁⁻¹` closes to the unknot. -/
-- Ref: [leitner2026] lem:degree-one-braid-trivial-volume; def:photon
theorem vertex_word_unknot : DeltaEquiv (closureLink ([⟨0, true⟩, ⟨1, false⟩] : BraidWord 3)) unknot :=
  deltaEquiv_unknot_of_each_once (k := 2) _ (by decide)

/-- **`lem:degree-one-braid-trivial-volume`, every item.** For braid words on `k + 1` strands: (first part) a word that uses
each generator at most once is not hyperbolic of finite volume, a word that misses a generator has a split closure without
any complete hyperbolic structure, and a word that uses each generator once closes to the unknot; (second part) the support
words `𝟙`, `σ_i^{±1}` of a degree-one element are not hyperbolic of finite volume, and `σ_i^{±1}` on `m + 2` strands closes
to the closure of the trivial braid on `m + 1` strands; (third part) the four support words of a photon close to the
three-component unlink, the two-component unlink twice and the unknot, and none is hyperbolic of finite volume. -/
theorem degree_one_braid_every_item :
    (∀ {k : ℕ} (w : BraidWord (k + 1)),
      ((∀ i, (w.map BraidCrossing.gen).count i ≤ 1) →
        ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink w))ᶜ : Set S3)) ∧
      (∀ j, (∀ c ∈ w, c.gen ≠ j) → MathlibExt.SplitSphere.Split (linkInSphere (closureLink w)) ∧
        ∀ q : H3 → ((linkInSphere (closureLink w))ᶜ : Set S3), ¬ IsHyperbolicCover q) ∧
      ((∀ i, (w.map BraidCrossing.gen).count i = 1) → IsUnknot (linkInSphere (closureLink w)))) ∧
    (∀ k : ℕ, ¬ IsHyperbolicOfFiniteVolume
      ((linkInSphere (closureLink ([] : BraidWord (k + 1))))ᶜ : Set S3)) ∧
    (∀ {m : ℕ} (c : BraidCrossing (m + 2)),
      DeltaEquiv (closureLink [c]) (closureLink ([] : BraidWord (m + 1))) ∧
      ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink [c]))ᶜ : Set S3)) ∧
    DeltaEquiv (closureLink ([⟨0, true⟩] : BraidWord 3)) (closureLink ([] : BraidWord 2)) ∧
    DeltaEquiv (closureLink ([⟨1, true⟩] : BraidWord 3)) (closureLink ([] : BraidWord 2)) ∧
    DeltaEquiv (closureLink ([⟨0, true⟩, ⟨1, false⟩] : BraidWord 3)) unknot ∧
    ∀ w ∈ ([[], [⟨0, true⟩], [⟨1, true⟩], [⟨0, true⟩, ⟨1, false⟩]] : List (BraidWord 3)),
      ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink w))ᶜ : Set S3) := by
  refine ⟨support_words_not_hyperbolic, fun k => (support_words_not_hyperbolic _).1 fun i => by simp,
    fun c => ⟨one_crossing_unlink c, (support_words_not_hyperbolic _).1 fun i => ?_⟩,
    one_crossing_unlink _, one_crossing_unlink _, vertex_word_unknot, fun w hw => ?_⟩
  · rw [List.map_cons, List.map_nil]
    exact (List.count_le_length ..).trans (by simp)
  · refine (support_words_not_hyperbolic w).1 ?_
    fin_cases hw <;> decide

end QOU.Photon
