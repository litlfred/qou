import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.JonesVertices

/-!
# Compilation of quantum circuits into braid words, uniformly in the number of qubits

Each qubit takes four strands. A gate on two neighbouring qubits is approximated by a braid word on
their eight strands, whose length depends only on the accuracy, and the word acts in the same way
wherever the eight strands stand and whatever the state of the other qubits. So the error of a
circuit is at most the sum of the errors of its gates, and a circuit of `T` gates on `m` qubits
becomes a braid word on `4 m` strands of length `C m T (1 + log (m T / ε)) ^ d`, with constants that
depend only on the root of unity (`jones_simulates_circuits`).

Ref: M. Freedman, A. Kitaev, M. Larsen, Z. Wang, *Topological quantum computation*, Bull. Amer. Math.
Soc. 40 (2003).

Archimedean step: T3 `jones_simulates_circuits`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Main

variable {r : ℕ}

/-- **Braids simulate quantum circuits.** Let `r ≥ 5` with `r ≠ 6`, and `q ^ 2 = e^{±2πi/r}`. There
are constants `C` and `d` and, for each number `m + 2` of qubits, an injective map `c` from the basis
states of the qubits to the paths on `4 (m + 2)` strands that return to the base vertex, with the
following property. Every circuit of `T` gates, each an arbitrary unitary on two qubits, is
approximated within `ε` in the encoding by `c`, up to a global phase, by a braid word of length at
most `C N (1 + log (N / ε)) ^ d` with `N = (m + 2) T`. -/
theorem jones_simulates_circuits (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) :
    ∃ C d : ℕ, ∀ m : ℕ, ∃ (c : (Fin (m + 2) → Fin 2) → P (jonesBraiding (three_le h5) hq).toData
        (4 * m + 7 + 1) (jonesBraiding (three_le h5) hq).base) (hc : Function.Injective c),
      ∀ (G : List (QGate (m + 2))) (ε : ℝ), 0 < ε → ε ≤ 1 →
      ∃ (l : List (Fin (4 * m + 7) × Bool)) (z : ℂ), ‖z‖ = 1 ∧
        (l.length : ℝ) ≤ C * ((m + 2) * G.length) *
          (1 + Real.log ((m + 2) * G.length / ε)) ^ d ∧
        ∀ ψ : Reg (m + 2),
          ‖(jones (three_le h5) hq (4 * m + 7) (wordProd σ l)).1 _ (encode hc ψ) -
            z • encode hc (run G ψ)‖ ≤ ε * ‖ψ‖ := by
  obtain ⟨v₁, v₂, h₁, h₂, hne⟩ := jones_vertices h5 hq
  obtain ⟨C, d, h⟩ := jones_compile h5 h6 hq (n := 7) (by norm_num) (fun _ => by norm_num)
  have H : Compiles (jonesBraiding (three_le h5) hq) h₁ h₂ hne C d := fun U k => by
    obtain ⟨l, z, hl, hz, hφ⟩ := h (jonesBraiding (three_le h5) hq).base
      (encode (code₂_injective h₁ h₂ hne)) [U] k
    refine ⟨l, z, hl, hz, fun φ => ?_⟩
    have e : jones (three_le h5) hq 7 (wordProd σ l) =
      wordProd (gate (jonesBraiding (three_le h5) hq) 7) l := braidRep_word _ _ 7 l
    have h7 := hφ φ
    rw [e, List.prod_singleton] at h7
    exact h7
  refine ⟨2 * C * 3 ^ d, d, fun m => ⟨codeS h₁ h₂ m, codeS_injective h₁ h₂ hne m,
    fun G ε hε hε1 => ?_⟩⟩
  obtain ⟨G', hG1, hG2⟩ := exists_neighbour_circuit G
  have hG1' : (G'.length : ℝ) ≤ 2 * ((m + 2) * G.length) := by exact_mod_cast hG1
  rcases Nat.eq_zero_or_pos G.length with h0 | h0
  · obtain ⟨l, z, hl, hz, hψ⟩ := exists_circuit_word H m 0 G'
    have h0' : G'.length = 0 := by rw [h0] at hG1; omega
    rw [h0', zero_mul] at hl
    refine ⟨l, z, hz, ?_, fun ψ => ?_⟩
    · rw [Nat.le_zero.1 hl, h0]; simp
    · have e : jones (three_le h5) hq (4 * m + 7) (wordProd σ l) =
        wordProd (gate (jonesBraiding (three_le h5) hq) (4 * m + 7)) l := braidRep_word _ _ _ l
      rw [e, ← hG2]
      refine (hψ ψ).trans ?_
      rw [h0']; simp only [Nat.cast_zero, zero_mul]; positivity
  have hN : (1 : ℝ) ≤ (m + 2) * G.length := by
    have : (1 : ℝ) ≤ G.length := by exact_mod_cast h0
    have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    nlinarith
  obtain ⟨k, hk1, hk2⟩ := exists_exponent hN hε hε1
  obtain ⟨l, z, hl, hz, hψ⟩ := exists_circuit_word H m k G'
  refine ⟨l, z, hz, ?_, fun ψ => ?_⟩
  · calc (l.length : ℝ) ≤ G'.length * (C * ((k : ℝ) + 1) ^ d) := by exact_mod_cast hl
      _ ≤ (2 * ((m + 2) * G.length)) *
          (C * (3 * (1 + Real.log ((m + 2) * G.length / ε))) ^ d) := by gcongr
      _ = _ := by rw [mul_pow]; push_cast; ring
  · have e : jones (three_le h5) hq (4 * m + 7) (wordProd σ l) =
      wordProd (gate (jonesBraiding (three_le h5) hq) (4 * m + 7)) l := braidRep_word _ _ _ l
    rw [e, ← hG2]
    refine (hψ ψ).trans ?_
    gcongr
    exact (mul_le_mul_of_nonneg_right hG1' (by positivity)).trans hk1

end Main

end QOU.PathTower
