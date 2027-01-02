import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.NormTwo

/-!
# exists gate word

**One gate in a register.**

One step of `RegisterCompile.lean`.

Archimedean step: T3 `exists_gate_word`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

variable {v₁ v₂ : V} (h₁ : B.A B.base v₁) (h₂ : B.A v₁ v₂) (hne : v₂ ≠ B.base)

/-- Every gate on two qubits has a short word on their eight strands. -/
def Compiles (B : Braiding V) {v₁ v₂ : V} (h₁ : B.A B.base v₁) (h₂ : B.A v₁ v₂)
    (hne : v₂ ≠ B.base) (C d : ℕ) : Prop :=
  ∀ (U : unitary (Two →L[ℂ] Two)) (k : ℕ), ∃ (l : List (Fin 7 × Bool)) (z : ℂ),
    l.length ≤ C * (k + 1) ^ d ∧ ‖z‖ = 1 ∧ ∀ φ : Two,
      ‖(wordProd (gate B 7) l).1 B.base (encode (code₂_injective h₁ h₂ hne) φ) -
        z • encode (code₂_injective h₁ h₂ hne) (U.1 φ)‖ ≤ (1 / 2) ^ k * ‖φ‖

variable {h₁ h₂ hne}

/-- **One gate in a register.** -/
theorem exists_gate_word {C d : ℕ} (H : Compiles B h₁ h₂ hne C d) (m : ℕ) (i : Fin (m + 1))
    (U : unitary (Two →L[ℂ] Two)) :
    (∀ ψ : Reg (m + 2), ‖act i.castSucc i.succ U ψ‖ = ‖ψ‖) ∧
    ∀ k : ℕ, ∃ (l : List (Fin (4 * m + 7) × Bool)) (z : ℂ), l.length ≤ C * (k + 1) ^ d ∧
      ‖z‖ = 1 ∧ ∀ ψ : Reg (m + 2),
        ‖(wordProd (gate B (4 * m + 7)) l).1 B.base (encode (codeS_injective h₁ h₂ hne m) ψ) -
          z • encode (codeS_injective h₁ h₂ hne m) (act i.castSucc i.succ U ψ)‖ ≤
            (1 / 2) ^ k * ‖ψ‖ := by
  obtain ⟨Y, _, e, Φ, J, hΦ, hcode, hbits, hctx, hres⟩ := exists_slot h₁ h₂ hne m i
  have hij : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  have hact : ∀ (ψ : Reg (m + 2)) y, restr (fun b => e.symm (y, b)) (act i.castSucc i.succ U ψ) =
      U.1 (restr (fun b => e.symm (y, b)) ψ) := by
    intro ψ y
    refine PiLp.ext fun b => ?_
    have h3 := hbits (e.symm (y, b))
    rw [e.apply_symm_apply] at h3
    show U.1 _ ((e.symm (y, b)) i.castSucc, (e.symm (y, b)) i.succ) = _
    rw [← h3]
    refine congrArg (fun φ : Two => U.1 φ b) (PiLp.ext fun b' => congrArg ψ ?_)
    refine e.injective (Prod.ext ?_ ?_)
    · dsimp only
      rw [e.apply_symm_apply]
      refine (hctx _ (e.symm (y, b)) fun k hk hk' => ?_).trans (by rw [e.apply_symm_apply])
      rw [Function.update_of_ne hk', Function.update_of_ne hk]
    · rw [e.apply_symm_apply, hbits]
      dsimp only
      rw [Function.update_of_ne hij, Function.update_self,
        Function.update_self]
  refine ⟨fun ψ => ?_, fun k => ?_⟩
  · refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
    rw [← sum_norm_restr e, ← sum_norm_restr e ψ]
    refine sum_congr rfl fun y _ => ?_
    rw [hact, norm_two]
  · obtain ⟨l, z, hl, hz, hφ⟩ := H U k
    refine ⟨l.map fun p => (J p.1, p.2), z, by rwa [List.length_map], hz, fun ψ => ?_⟩
    set A : EuclideanSpace ℂ (P B.toData (4 * m + 7 + 1) B.base) →L[ℂ]
      EuclideanSpace ℂ (P B.toData (4 * m + 7 + 1) B.base) :=
      (wordProd (gate B (4 * m + 7)) (l.map fun p => (J p.1, p.2))).1 B.base with hA
    set A₀ : EuclideanSpace ℂ (P B.toData 8 B.base) →L[ℂ] EuclideanSpace ℂ (P B.toData 8 B.base) :=
      (wordProd (gate B 7) l).1 B.base with hA₀
    have h1 : ∀ v, ‖A v‖ = ‖v‖ := fun v => norm_unitary_apply _ _ v
    have h2 : ∀ v, ‖A₀ v‖ = ‖v‖ := fun v => norm_unitary_apply (n := 7 + 1) _ _ v
    have h3 : ∀ y v, restr (Φ y) (A v) = A₀ (restr (Φ y) v) := fun y v =>
      restrictsU_word (s := 7) (hres y) l v
    clear_value A A₀
    exact norm_placed_le (A := A) (A₀ := A₀) (U := U.1) hΦ (code₂_injective h₁ h₂ hne)
      (codeS_injective h₁ h₂ hne m) e hcode h1 h2 h3 (by positivity) hφ (hact ψ)

end Words

end QOU.PathTower
