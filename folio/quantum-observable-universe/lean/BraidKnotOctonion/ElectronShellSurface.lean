import BraidKnotOctonion.Topology.PL.Seifert.FirstHomology
import QOU.BraidsAndKnots.GenBraid.HomogeneousGenus
import QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

/-!
# The Seifert surface of the electron shells

The shell word is `e_n = σ₀ σ₁ σ₀ σ₂ ⋯ σ_n` on `n + 2` strands, and `w` is this word followed by `ℓ` pairs `σ_i σ_i`.

* `components_level`: the closure of `e_n` has two components. The genus formula `2 g + m + μ = c + 1` of a closed positive
  braid becomes `2 g + μ = 2` here, and `μ` is positive.
* `closurePerm_decorated`: the pairs do not change the permutation.
* `shell_surface_every_item`: the permutation of `e_n` is one cycle of length `n + 1`. The Seifert surface `Σ` of the closed braid
  `w` is connected, `χ = - 2 ℓ`, the genus of `Σ` and of the link is `ℓ`, and `H₁(Σ; ℤ)` has the rank `2 ℓ + 1`. For two positive
  words on the same strands with two components, the numbers of letters differ by two exactly when the genera differ by one.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.ElectronShellSurface

open QOU.BraidKnot QOU.LinkCarrier QOU.Knot.BraidClosure QOU.Observations.TorusLinkT2nConway
open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot.ElectronLevelWord
open QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

/-- The braid word of a positive word. -/
abbrev word {m : ℕ} (l : List (Fin m)) : BraidWord (m + 1) := toBraidWord (pos l)

theorem closurePerm_word {m : ℕ} (l : List (Fin m)) : closurePerm (word l) = braidPerm m ((l.map QOU.MathlibExt.Braid.σ).prod) := by
  rw [braidPerm_list_prod]
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.map_cons, List.prod_cons, ← ih]
    rfl

theorem mem_tailGens : ∀ (n : ℕ) (i : Fin (n + 1)), 2 ≤ i.val → i ∈ tailGens n
  | 0, i, h => by omega
  | 1, i, h => by omega
  | k + 2, i, h => by
    rw [tailGens, List.mem_append]
    rcases Nat.lt_or_ge i.val (k + 2) with h' | h'
    · exact .inl (List.mem_map.2 ⟨⟨i.val, h'⟩, mem_tailGens (k + 1) _ h, rfl⟩)
    · exact .inr (List.mem_singleton.2 (Fin.ext (by rw [Fin.val_last]; omega)))

theorem mem_levelList {n : ℕ} (hn : 1 ≤ n) (i : Fin (n + 1)) : i ∈ levelList n := by
  rw [levelList, List.mem_append]
  rcases Nat.lt_or_ge i.val 2 with h | h
  · refine .inl ?_
    have h1 : ((1 : Fin (n + 1)) : ℕ) = 1 := by rw [Fin.val_one']; exact Nat.mod_eq_of_lt (by omega)
    have : i = 0 ∨ i = 1 := by
      rcases Nat.lt_or_ge i.val 1 with h2 | h2
      · exact .inl (Fin.ext (by rw [Fin.val_zero]; omega))
      · exact .inr (Fin.ext (by rw [h1]; omega))
    rcases this with rfl | rfl <;> simp
  · exact .inr (mem_tailGens n i h)

theorem length_levelList {n : ℕ} (hn : 1 ≤ n) : (levelList n).length = n + 2 := by
  simp only [levelList, List.length_append, List.length_cons, List.length_nil, tailGens_length]
  omega

/-- The closure of a braid on at least one strand has a component. -/
theorem components_pos {m : ℕ} (w : BraidWord (m + 1)) : 0 < components w := by
  rw [← closureLink_k_eq_components, closureLink_k, reps_eq_cycleMins]
  refine Finset.card_pos.2 ⟨0, mem_cycleMins.2 fun s _ => Fin.zero_le s⟩

/-- **The closure of the shell word has two components.** -/
theorem components_level {n : ℕ} (hn : 1 ≤ n) : components (word (levelList n)) = 2 := by
  have h := two_mul_seifertGenus_positive (levelList n) (mem_levelList hn)
  have h1 := components_pos (word (levelList n))
  rw [length_levelList hn] at h
  unfold word at *
  omega

/-- The shell word followed by the pairs. -/
def decorated (n : ℕ) (t : List (Fin (n + 1))) : List (Fin (n + 1)) := levelList n ++ t.flatMap fun i => [i, i]

theorem length_decorated {n : ℕ} (hn : 1 ≤ n) (t : List (Fin (n + 1))) : (decorated n t).length = n + 2 + 2 * t.length := by
  rw [decorated, List.length_append, length_levelList hn]
  congr 1
  induction t with
  | nil => rfl
  | cons a t ih => rw [List.flatMap_cons, List.length_append, ih, List.length_cons]; simp only [List.length_cons, List.length_nil]; omega

theorem prod_decorated (n : ℕ) (t : List (Fin (n + 1))) :
    ((decorated n t).map QOU.MathlibExt.Braid.σ).prod = decoratedOrbitalWord n t := by
  rw [decorated, List.map_append, List.prod_append, decoratedOrbitalWord, levelWord, fullTwistWord]
  congr 1
  induction t with
  | nil => rfl
  | cons a t ih => rw [List.flatMap_cons, List.map_append, List.prod_append, ih, List.map_cons, List.prod_cons]; simp

theorem closurePerm_decorated (n : ℕ) (t : List (Fin (n + 1))) :
    closurePerm (word (decorated n t)) = closurePerm (word (levelList n)) := by
  rw [closurePerm_word, closurePerm_word, prod_decorated, braidPerm_decoratedOrbitalWord]; rfl

theorem components_decorated {n : ℕ} (hn : 1 ≤ n) (t : List (Fin (n + 1))) : components (word (decorated n t)) = 2 := by
  have h := components_level hn
  unfold Knot.BraidClosure.components at h ⊢
  rw [closurePerm_decorated, h]

theorem dedges_nonempty' {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L} (h : L.dedges.Nonempty) : S.bdry.Nonempty := by
  obtain ⟨e, he⟩ := h
  rw [S.boundary] at he
  obtain ⟨i, k, -, h⟩ := he
  refine ⟨(S.tri i k, S.tri i (k + 1)), Finset.mem_filter.2 ⟨Finset.mem_image_of_mem _ (Finset.mem_univ (i, k)), fun h' => ?_⟩⟩
  obtain ⟨⟨j, l⟩, -, h1⟩ := Finset.mem_image.1 h'
  exact h j l h1

/-- **The electron shells and their Seifert surfaces.** Let `n ≥ 1`, let `t` be a list of `ℓ` generators, and let `w` be the word `e_n`
followed by the pairs `σ_i σ_i` for `i` in `t`.
1. `w` has `n + 2 + 2 ℓ` letters and is the braid `e_n ∏ σ_i²`. Its permutation is the one of `e_n`: a single cycle of length `n + 1`, which
   moves all strands except the strand `1`, with `0 ↦ 2`, `x ↦ x + 1` for `2 ≤ x ≤ n`, and `n + 1 ↦ 0`. The closed braid has two components.
2. The Seifert surface `Σ` of the closed braid is connected, `χ(Σ) = - 2 ℓ`, and `Σ` has genus `ℓ`. The genus of the link is `ℓ`. For every
   orientation of the edges the first homology of `Σ` over a commutative domain has the rank `2 ℓ + 1`.
3. Let two positive words on `m + 1` strands contain all generators and have closures with two components. Then the numbers of their letters
   differ by two exactly when the genera differ by one, and the signs `(-1)^g` are then opposite. -/
theorem shell_surface_every_item :
    (∀ (n : ℕ), 1 ≤ n → ∀ t : List (Fin (n + 1)),
      ((decorated n t).length = n + 2 + 2 * t.length ∧
        ((decorated n t).map QOU.MathlibExt.Braid.σ).prod = decoratedOrbitalWord n t ∧
        closurePerm (word (decorated n t)) = braidPerm (n + 1) (levelWord n) ∧
        (braidPerm (n + 1) (levelWord n)).IsCycle ∧
        (braidPerm (n + 1) (levelWord n)).support = Finset.univ.erase 1 ∧
        (∀ x : Fin (n + 2), (braidPerm (n + 1) (levelWord n) x).val =
          if x.val = 1 then 1 else if x.val = 0 then 2 else if x.val = n + 1 then 0 else x.val + 1) ∧
        (closureLink (word (decorated n t))).k = 2) ∧
      ((braidSurface (word (decorated n t))).Connected ∧
        (braidSurface (word (decorated n t))).euler = -2 * t.length ∧
        (braidSurface (word (decorated n t))).HasGenus t.length ∧
        seifertGenus (closureLink (word (decorated n t))) = t.length ∧
        (∃ o, (braidSurface (word (decorated n t))).IsOrientation o) ∧
        ∀ (R : Type) [CommRing R] [IsDomain R] (o : (braidSurface (word (decorated n t))).edges → _)
          (ho : (braidSurface (word (decorated n t))).IsOrientation o),
          Module.finrank R (SeifertSurface.H₁ R ho) = 2 * t.length + 1)) ∧
    ∀ (m : ℕ) (u v : List (Fin m)), (∀ i, i ∈ u) → (∀ i, i ∈ v) →
      (closureLink (word u)).k = 2 → (closureLink (word v)).k = 2 →
      ((v.length = u.length + 2 ∨ u.length = v.length + 2) ↔
        (seifertGenus (closureLink (word v)) = seifertGenus (closureLink (word u)) + 1 ∨
          seifertGenus (closureLink (word u)) = seifertGenus (closureLink (word v)) + 1)) ∧
      ((v.length = u.length + 2 ∨ u.length = v.length + 2) →
        (-1 : ℤ) ^ seifertGenus (closureLink (word v)) = -(-1) ^ seifertGenus (closureLink (word u))) := by
  refine ⟨fun n hn t => ?_, fun m u v hu hv hu2 hv2 => ?_⟩
  · have hmem : ∀ i, i ∈ decorated n t := fun i => List.mem_append_left _ (mem_levelList hn i)
    have hp : closurePerm (word (decorated n t)) = braidPerm (n + 1) (levelWord n) := by
      rw [closurePerm_decorated, closurePerm_word]; rfl
    have hk : (closureLink (word (decorated n t))).k = 2 := (closureLink_k_eq_components _).trans (components_decorated hn t)
    have hs : (braidPerm (n + 1) (levelWord n)).support = Finset.univ.erase 1 := by
      ext x
      rw [Equiv.Perm.mem_support, ne_eq, levelWord_fixedPoint_iff hn, Finset.mem_erase, and_iff_left (Finset.mem_univ x)]
      exact not_congr ⟨fun h => Fin.ext (h.trans (Fin.val_one n).symm), fun h => h ▸ Fin.val_one n⟩
    have hcyc : (braidPerm (n + 1) (levelWord n)).IsCycle := by
      have h := components_decorated hn t
      rw [Knot.BraidClosure.components, hp, hs, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, Fintype.card_fin] at h
      exact Equiv.Perm.card_cycleType_eq_one.1 (by omega)
    obtain ⟨-, h, -⟩ := genus_of_positive_braids_and_torus_links
    obtain ⟨h1, h2, -, h4⟩ := h (n + 1) (decorated n t) hmem
    have h5 : (braidSurface (word (decorated n t))).euler = -2 * t.length := by
      rw [h2, length_decorated hn]; push_cast; ring
    refine ⟨⟨length_decorated hn t, prod_decorated n t, hp, hcyc, hs, braidPerm_levelWord_val hn, hk⟩, h1, h5, ⟨h1, ?_⟩, ?_,
      SeifertSurface.exists_orientation _, fun R _ _ o ho => ?_⟩
    · rw [h5, hk]; push_cast; ring
    · have h4' := h4
      unfold word at hk
      rw [hk, length_decorated hn] at h4'
      show seifertGenus (closureLink (toBraidWord (pos (decorated n t)))) = _
      omega
    · have := SeifertSurface.finrank_H₁ R ho h1 (dedges_nonempty' (dedges_nonempty (by rw [hk]; decide)))
      rw [h5] at this
      omega
  · have h1 := two_mul_seifertGenus_positive u hu
    have h2 := two_mul_seifertGenus_positive v hv
    have h3 := (closureLink_k_eq_components (word u)).symm.trans hu2
    have h4 := (closureLink_k_eq_components (word v)).symm.trans hv2
    unfold word at *
    have key : (v.length = u.length + 2 ∨ u.length = v.length + 2) ↔
        (seifertGenus (closureLink (toBraidWord (pos v))) = seifertGenus (closureLink (toBraidWord (pos u))) + 1 ∨
          seifertGenus (closureLink (toBraidWord (pos u))) = seifertGenus (closureLink (toBraidWord (pos v))) + 1) := by omega
    refine ⟨key, fun h => ?_⟩
    rcases key.1 h with h | h <;> rw [h, pow_succ] <;> ring

end QOU.BraidKnotOctonion.ElectronShellSurface
