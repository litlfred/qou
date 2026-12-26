import QOU.Transcendental.SolovayKitaev.ShortWords.ExistsShortWordsOfCommutators

/-!
# Short words in a finite family of gates

The Solovay–Kitaev theorem for a family of gates in the unitary group of a finite-dimensional real
C*-algebra. The unitary group is compact, so words that are dense in a closed subgroup form nets at
every scale, and the recursion of `solovay_kitaev` applies (`exists_short_words_of_commutators`). For
involutive gates whose tangent directions have brackets that span the skew elements, this covers all
products of unitaries near the identity (`exists_short_words`).

Archimedean step: T3 `exists_short_words`
-/

namespace QOU.InformationTheory

/-- Let involutive gates generate a group whose closure has tangent directions `P i`, `Q i`, and let the
brackets of these span the skew elements. Then products of unitaries near the identity are
approximated to `2 ^ (-n)` by words in the gates of length `c (n + 1) ^ d`. The constants depend
only on the gates. -/
theorem exists_short_words {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡]
    [CStarRing 𝓡] [StarModule ℝ 𝓡] [Nontrivial 𝓡] [FiniteDimensional ℝ 𝓡] {ι : Type*}
    (gate : ι → unitary 𝓡) (hgate : ∀ i, gate i * gate i = 1) {M : ℕ} (P Q : Fin M → 𝓡)
    (hP : ∀ i, P i ∈ tangentSpace (gateClosure gate))
    (hQ : ∀ i, Q i ∈ tangentSpace (gateClosure gate))
    (x : Fin M → 𝓡 → ℝ) {b : ℝ} (hb0 : 0 ≤ b) (hb : ∀ i X, |x i X| ≤ b * ‖X‖)
    (hx : ∀ X : 𝓡, star X = -X → X = ∑ i, x i X • (P i * Q i - Q i * P i)) :
    ∃ (c d : ℕ) (r : ℝ), 0 < r ∧ ∀ us : List (unitary 𝓡), (∀ u ∈ us, ‖(u : 𝓡) - 1‖ ≤ r) →
      ∀ n : ℕ, ∃ l : List ι, l.length ≤ c * (n + 1) ^ d ∧
        ‖((us.prod : unitary 𝓡) : 𝓡) - ((l.map gate).prod : unitary 𝓡)‖ ≤ (1 / 2) ^ n := by
  set K := gateClosure gate with hK
  have hKc : IsClosed (K : Set (unitary 𝓡)) := Subgroup.isClosed_topologicalClosure _
  obtain ⟨c₀, hc₀⟩ := exists_commutators_of_tangent P Q hP hQ x hb0 hb hx
  obtain ⟨r, hr, hnear⟩ := mem_of_norm_sub_one_le hKc (c := c₀) (fun δ h0 h1 u hu => by
    obtain ⟨v, w, -, -, h⟩ := hc₀ δ h0 h1 u hu
    exact ⟨_, SetLike.coe_mem _, h⟩)
  obtain ⟨c, d, hcd⟩ := exists_short_words_of_commutators gate (K := K) le_rfl hK
    (fun δ h0 h1 g hg => hc₀ δ h0 h1 g hg)
  refine ⟨c, d, r, hr, fun us hus n => ?_⟩
  obtain ⟨l, hl, hd⟩ := hcd us.prod (K.list_prod_mem fun u hu => hnear u (hus u hu)) n
  refine ⟨l.map Prod.fst, by simpa using hl, ?_⟩
  have e : wordProd gate l = ((l.map Prod.fst).map gate).prod := by
    rw [wordProd, List.map_map]
    congr 1
    refine List.map_congr_left fun p _ => ?_
    rcases p with ⟨i, _ | _⟩
    · exact inv_eq_of_mul_eq_one_right (hgate i)
    · rfl
  rwa [e] at hd

end QOU.InformationTheory
