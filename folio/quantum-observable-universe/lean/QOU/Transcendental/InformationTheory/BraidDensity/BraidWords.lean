import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.JonesShortWords

/-!
# Compilation of circuits into braid words

At the roots of unity of the Freedman–Larsen–Wang theorem, the elements of the product of the groups
`SU(W_c)` are approximated to `2 ^ (-k)` by the operators of braid words of length polynomial in `k`
(`jones_short_words`). So every circuit on an encoded space is approximated, up to a global phase, by
a braid word of that length (`jones_compile`). The bound does not depend on the number of gates of
the circuit, because the constants depend only on the summand.

Archimedean step: T3 `jones_compile`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Main

variable {r : ℕ}

/-- **Compilation of circuits.** Let `J` encode a finite-dimensional Hilbert space `E`, such as `m`
qubits, isometrically in the summand `W_c`. Every product of unitary gates on `E` is approximated to
`2 ^ (-k)`, up to a global phase `z`, by a braid word of length `C (k + 1) ^ d`. The constants do not
depend on the circuit or on its number of gates. -/
theorem jones_compile (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) {n : ℕ} (hn : 2 ≤ n)
    (h10 : r = 10 → 4 ≤ n) :
    ∃ C d : ℕ, ∀ {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
      [CompleteSpace E] (c : Fin (r - 1))
      (J : E →ₗᵢ[ℂ] EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c))
      (gates : List (unitary (E →L[ℂ] E))) (k : ℕ),
      ∃ (l : List (Fin n × Bool)) (z : ℂ), l.length ≤ C * (k + 1) ^ d ∧ ‖z‖ = 1 ∧ ∀ ψ : E,
        ‖(jones (three_le h5) hq n (wordProd σ l) :
            unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1))).1 c (J ψ) -
          z • J (((gates.prod : unitary (E →L[ℂ] E)) : E →L[ℂ] E) ψ)‖ ≤ (1 / 2) ^ k * ‖ψ‖ := by
  obtain ⟨C, d, h⟩ := jones_short_words h5 h6 hq hn h10
  refine ⟨C, d, fun {E} _ _ _ _ c J gates k => ?_⟩
  obtain ⟨g, z, hg, hdet, hz, hact⟩ := exists_extension J gates.prod
  obtain ⟨hGu, hGd⟩ := exists_block (jonesBraiding (three_le h5) hq) c hg hdet
  set G : Lev (jonesBraiding (three_le h5) hq).toData (n + 1) := Function.update 1 c g with hG
  have hGc : G c = g := Function.update_self _ _ _
  obtain ⟨l, h1, h2⟩ := h ⟨G, hGu⟩ hGd k
  refine ⟨l, z, h1, hz, fun ψ => ?_⟩
  rw [← hact, ← hGc, norm_sub_rev, ← ContinuousLinearMap.sub_apply]
  refine (ContinuousLinearMap.le_opNorm _ _).trans ?_
  rw [J.norm_map]
  gcongr
  exact (norm_le_pi_norm (G - (jones (three_le h5) hq n (wordProd σ l) :
    unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1))).1) c).trans h2

end Main

end QOU.PathTower
