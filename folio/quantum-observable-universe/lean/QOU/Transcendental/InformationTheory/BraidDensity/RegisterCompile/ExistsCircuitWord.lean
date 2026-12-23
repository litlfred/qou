import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.ExistsGateWord

/-!
# exists circuit word

**Circuits on neighbouring qubits.** The errors of the gates add, and so do the lengths.

One step of `RegisterCompile.lean`.

Archimedean step: T3 `exists_circuit_word`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

variable {v₁ v₂ : V} (h₁ : B.A B.base v₁) (h₂ : B.A v₁ v₂) (hne : v₂ ≠ B.base)

variable {h₁ h₂ hne}

/-- **Circuits on neighbouring qubits.** The errors of the gates add, and so do the lengths. -/
theorem exists_circuit_word {C d : ℕ} (H : Compiles B h₁ h₂ hne C d) (m k : ℕ) :
    ∀ G : List (Fin (m + 1) × unitary (Two →L[ℂ] Two)),
    ∃ (l : List (Fin (4 * m + 7) × Bool)) (z : ℂ), l.length ≤ G.length * (C * (k + 1) ^ d) ∧
      ‖z‖ = 1 ∧ ∀ ψ : Reg (m + 2),
        ‖(wordProd (gate B (4 * m + 7)) l).1 B.base (encode (codeS_injective h₁ h₂ hne m) ψ) -
          z • encode (codeS_injective h₁ h₂ hne m) (runN G ψ)‖ ≤
            G.length * (1 / 2) ^ k * ‖ψ‖
  | [] => ⟨[], 1, by simp, norm_one, fun ψ => by
      show ‖encode (codeS_injective h₁ h₂ hne m) ψ -
        (1 : ℂ) • encode (codeS_injective h₁ h₂ hne m) ψ‖ ≤ _
      rw [one_smul, sub_self, norm_zero]; simp⟩
  | (i, U) :: G => by
    obtain ⟨l, z, hl, hz, h⟩ := exists_circuit_word H m k G
    obtain ⟨hn, hg⟩ := exists_gate_word H m i U
    obtain ⟨l', z', hl', hz', h'⟩ := hg k
    refine ⟨l ++ l', z' * z, ?_, by rw [norm_mul, hz, hz', one_mul], fun ψ => ?_⟩
    · rw [List.length_append, List.length_cons, add_mul, one_mul]
      exact add_le_add hl hl'
    set I := encode (codeS_injective h₁ h₂ hne m)
    set A := wordProd (gate B (4 * m + 7)) l
    set A' := wordProd (gate B (4 * m + 7)) l'
    set φ := act i.castSucc i.succ U ψ with hφ
    have e1 : (wordProd (gate B (4 * m + 7)) (l ++ l')).1 B.base (I ψ) =
        A.1 B.base (A'.1 B.base (I ψ)) := by
      have : wordProd (gate B (4 * m + 7)) (l ++ l') = A * A' := by
        simp only [A, A', wordProd, List.map_append, List.prod_append]
      rw [this]; rfl
    have e2 : A.1 B.base (A'.1 B.base (I ψ)) - (z' * z) • I (runN ((i, U) :: G) ψ) =
        A.1 B.base (A'.1 B.base (I ψ) - z' • I φ) + z' • (A.1 B.base (I φ) - z • I (runN G φ)) := by
      have : runN ((i, U) :: G) ψ = runN G φ := rfl
      rw [this, map_sub, map_smul]; module
    rw [e1, e2]
    refine (norm_add_le _ _).trans ?_
    rw [norm_unitary_apply, norm_smul, hz', one_mul]
    have h3 := h φ
    rw [hφ, hn] at h3
    refine (add_le_add (h' ψ) h3).trans (le_of_eq ?_)
    rw [List.length_cons]; push_cast; ring

end Words

end QOU.PathTower
