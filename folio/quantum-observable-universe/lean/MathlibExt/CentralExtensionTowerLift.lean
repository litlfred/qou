import MathlibExt.CentralExtensionH2

/-!
# Lifting along a tower of central extensions of groups

For central extensions `1 → A_n → E_n → G_n → 1` with `A_n` commutative and homomorphisms `φ_n : H_n → G_n`, the class
`κ(φ_n)` in `H²(H_n, A_n)` does not depend on the section, and `φ_n` lifts to `E_n` exactly when it vanishes. The obstruction
of level `n`, put in the `n`-th factor of `∏ H²(H_n, A_n)`, vanishes exactly when `κ(φ_n)` does.
-/

namespace CentralExtension

/-- **The lifting condition holds for every tower of central extensions of groups.** -/
theorem tower_lifting_every_item {A E G H : ℕ → Type*} [∀ n, CommGroup (A n)] [∀ n, Group (E n)] [∀ n, Group (G n)] [∀ n, Group (H n)]
    (S : ∀ n, GroupExtension (A n) (E n) (G n)) (hcen : ∀ n (a : A n) (e : E n), (S n).inl a * e = e * (S n).inl a)
    (φ : ∀ n, H n →* G n) :
    -- set-theoretic sections exist, the cochain `c` is defined by `σ(φ g) σ(φ h) = c(g, h) σ(φ (g h))`, and it is a cocycle
    (∀ n, Nonempty (S n).Section) ∧
    (∀ n (σ : (S n).Section) (g h : H n), σ (φ n g) * σ (φ n h) = (S n).inl (obstruction σ (φ n) g h) * σ (φ n (g * h))) ∧
    (∀ n (σ : (S n).Section) (g h k : H n), obstruction σ (φ n) (g * h) k * obstruction σ (φ n) g h =
      obstruction σ (φ n) h k * obstruction σ (φ n) g (h * k)) ∧
    -- another section changes it by a coboundary, so the class does not depend on the section
    (∀ n (σ σ' : (S n).Section), (∃ t : H n → A n, ∀ g h, obstruction σ' (φ n) g h = obstruction σ (φ n) g h * (t h / t (g * h) * t g)) ∧
      obstructionClass (hcen n) σ (φ n) = obstructionClass (hcen n) σ' (φ n)) ∧
    -- the lifting criterion
    (∀ n (σ : (S n).Section), obstructionClass (hcen n) σ (φ n) = 1 ↔ ∃ ψ : H n →* E n, (S n).rightHom.comp ψ = φ n) ∧
    -- the obstruction placed in the product over all levels
    ∀ (σ : ∀ n, (S n).Section) n,
      (Pi.single n (Additive.ofMul (obstructionClass (hcen n) (σ n) (φ n))) : ∀ m, Additive (H2 (H m) (A m))) = 0 ↔
        ∃ ψ : H n →* E n, (S n).rightHom.comp ψ = φ n := by
  refine ⟨fun n => ⟨⟨Function.surjInv (S n).rightHom_surjective, Function.surjInv_eq (S n).rightHom_surjective⟩⟩,
    fun n σ g h => ?_, fun n σ => obstruction_cocycle σ (φ n) (hcen n), fun n σ σ' =>
    ⟨obstruction_section_change σ (φ n) (hcen n) σ', obstructionClass_section_indep (hcen n) σ (φ n) σ'⟩,
    fun n σ => obstructionClass_eq_one_iff (hcen n) σ (φ n), fun σ n => ?_⟩
  · exact obstruction_spec σ (φ n) g h
  · rw [Pi.single_eq_zero_iff, ← obstructionClass_eq_one_iff (hcen n) (σ n) (φ n)]
    exact Iff.rfl

end CentralExtension
