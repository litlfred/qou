import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.ExistsExtension

/-!
# jones short words

**Short braid words.** At the roots of unity of the density theorem, every element of the product
of the special unitary groups of the irreducible summands is approximated to `2 ^ (-k)` by the
operator of a braid word of length `C (k + 1) ^ d`.

One step of `BraidWords.lean`.

Archimedean step: T3 `jones_short_words`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Main

variable {r : ℕ}

/-- **Short braid words.** At the roots of unity of the density theorem, every element of the product
of the special unitary groups of the irreducible summands is approximated to `2 ^ (-k)` by the
operator of a braid word of length `C (k + 1) ^ d`. -/
theorem jones_short_words (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) {n : ℕ} (hn : 2 ≤ n)
    (h10 : r = 10 → 4 ≤ n) :
    ∃ C d : ℕ, ∀ g ∈ SU (jonesBraiding (three_le h5) hq) (n + 1), ∀ k : ℕ,
      ∃ l : List (Fin n × Bool), l.length ≤ C * (k + 1) ^ d ∧
        ‖(g : Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) -
          (jones (three_le h5) hq n (wordProd σ l) : unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1)))‖ ≤
            (1 / 2) ^ k := by
  obtain ⟨C, d, h⟩ := exists_short_gate_words (jonesBraiding (three_le h5) hq)
    (jones_offDiag h5 h6 hq hn h10)
  refine ⟨C, d, fun g hg k => ?_⟩
  obtain ⟨l, h1, h2⟩ := h g hg k
  refine ⟨l, h1, ?_⟩
  have e : jones (three_le h5) hq n (wordProd σ l) = wordProd (gate (jonesBraiding (three_le h5) hq) n) l :=
    braidRep_word _ _ n l
  rw [e]; exact h2

end Main

end QOU.PathTower
