import QOU.Transcendental.InformationTheory.BraidDensity.Density.SqNeOneOfIsRoot

/-!
# `prop:flw-jones-wenzl-density`: density and compilation at roots of unity

The three items of the content block in one statement: no density on the tensor power, density in the
product of the special unitary groups of the summands, and compilation of circuits into short braid
words, for a fixed summand and uniformly in the number of qubits. Here `n + 1` is the number of strands.

Ref: M. Freedman, M. Larsen, Z. Wang, *The two-eigenvalue problem and density of Jones
representation of braid groups*, Comm. Math. Phys. 228 (2002), Theorem 0.1.

Archimedean step: T3 `flw_jones_wenzl_density`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

/-- **Density and compilation at roots of unity.** Let `r ≥ 5` and `q ^ 2 = e^{±2πi/r}`.

1. For every `n`, the image of the braid group on `n + 1` strands on `(ℂ²)^{⊗(n+1)}` is not dense in
   the special unitary group.
2. If `r ≠ 6`, on three or more strands, and on five or more when `r = 10`, the closure of the image
   on the Jones–Wenzl summands contains the product of the groups `SU(W_c)`, and the summands are
   irreducible.
3. Under the same conditions, every circuit on a space `E` that is encoded isometrically in a summand
   is approximated to `2 ^ (-k)`, up to a global phase, by a braid word of length `C (k + 1) ^ d`,
   where `C` and `d` depend only on `r`, `q` and `n`.
4. If `r ≠ 6`, there are constants `C` and `d` that depend only on `r` and `q`, such that every
   circuit of `T` gates on `m + 2` qubits, each gate an arbitrary unitary on two of them, is
   approximated within `ε`, up to a global phase, by a braid word on `4 (m + 2)` strands of length at
   most `C N (1 + log (N / ε)) ^ d` with `N = (m + 2) T`. The basis states of the qubits are encoded
   by paths. -/
theorem flw_jones_wenzl_density {r : ℕ} (h5 : 5 ≤ r) {q : ℂ} (hq : IsRoot r q) :
    (∀ n, ¬ FLWJonesWenzlDensity.BraidDense (tensorRep (ne_zero_of_isRoot hq) n)
      (specialUnitary (Qubits n))) ∧
    (∀ n, r ≠ 6 → 2 ≤ n → (r = 10 → 4 ≤ n) →
      FLWJonesWenzlDensity.BraidDense (jones (three_le h5) hq n)
        (SU (jonesBraiding (three_le h5) hq) (n + 1)) ∧
      (∀ (c : Fin (r - 1)) (T : EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c)
          →L[ℂ] EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c)),
        (∀ i, (jones (three_le h5) hq n (σ i)).1 c * T = T * (jones (three_le h5) hq n (σ i)).1 c) →
          ∃ z : ℂ, T = z • 1) ∧
      ∃ C d : ℕ, ∀ {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
        [FiniteDimensional ℂ E] [CompleteSpace E] (c : Fin (r - 1))
        (J : E →ₗᵢ[ℂ] EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c))
        (gates : List (unitary (E →L[ℂ] E))) (k : ℕ),
        ∃ (l : List (Fin n × Bool)) (z : ℂ), l.length ≤ C * (k + 1) ^ d ∧ ‖z‖ = 1 ∧ ∀ ψ : E,
          ‖(jones (three_le h5) hq n (wordProd σ l)).1 c (J ψ) -
            z • J (((gates.prod : unitary (E →L[ℂ] E)) : E →L[ℂ] E) ψ)‖ ≤ (1 / 2) ^ k * ‖ψ‖) ∧
    (r ≠ 6 → ∃ C d : ℕ, ∀ m : ℕ, ∃ (c : (Fin (m + 2) → Fin 2) →
        P (jonesBraiding (three_le h5) hq).toData (4 * m + 7 + 1) (jonesBraiding (three_le h5) hq).base)
        (hc : Function.Injective c),
      ∀ (G : List (QGate (m + 2))) (ε : ℝ), 0 < ε → ε ≤ 1 →
      ∃ (l : List (Fin (4 * m + 7) × Bool)) (z : ℂ), ‖z‖ = 1 ∧
        (l.length : ℝ) ≤ C * ((m + 2) * G.length) *
          (1 + Real.log ((m + 2) * G.length / ε)) ^ d ∧
        ∀ ψ : Reg (m + 2),
          ‖(jones (three_le h5) hq (4 * m + 7) (wordProd σ l)).1 _ (encode hc ψ) -
            z • encode hc (run G ψ)‖ ≤ ε * ‖ψ‖) :=
  ⟨tensor_not_dense _ (sq_ne_one_of_isRoot h5 hq), fun _ h6 hn h10 =>
    ⟨jones_dense h5 h6 hq hn h10, fun c _ hT => jones_irreducible h5 h6 hq hn h10 c hT,
      jones_compile h5 h6 hq hn h10⟩,
    fun h6 => jones_simulates_circuits h5 h6 hq⟩

end QOU.PathTower
