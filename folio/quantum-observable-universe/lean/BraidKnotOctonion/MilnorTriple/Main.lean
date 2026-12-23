import BraidKnotOctonion.MilnorTriple.Longitude
import BraidKnotOctonion.MilnorTriple.Borromean

set_option autoImplicit false

/-!
# Milnor's triple linking number of a closed braid

The five statements of the content block `prop:milnor-triple-number`, collected in one theorem.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier

/-- **Milnor's triple linking number**, for three different components `T 0, T 1, T 2` of the
closure of any braid, with linking numbers `ℓ_de` and `Δ` their greatest common divisor.

1. A colouring of the strands by truncated Magnus series over a commutative ring `R`, with `T 0`
   sent to `1 + X + ∗ XY`, `T 1` to `1 + Y + ∗ XY` and the other components to `1`, exists exactly
   when `ℓ₀₁ = 0` in `R`. The longitude of `T 2` is then `1 + ℓ₂₀ X + ℓ₂₁ Y + z XY`, and `z` is
   the same for all colourings exactly when `ℓ₂₀ = ℓ₂₁ = 0` in `R`.
2. If all three linking numbers vanish in `R`, equivalently if there is a ring homomorphism
   `φ : ℤ/Δ → R`, then `z = φ(μ̄)` for one element `μ̄` of `ℤ/Δ`, for every colouring and every
   starting strand.
3. Permuting the components multiplies `μ̄` by the sign.
4. Markov equivalent braids have corresponding components with the same linking numbers and the
   same values of `μ̄`.
5. For `(σ₀ σ₁⁻¹)³` one has `Δ = 0`, and `μ̄` is `1` or `-1`. -/
theorem milnor_triple_number :
    (∀ (m : ℕ) (b : Braid m) (T : Fin 3 → Comp b), Function.Injective T →
      (∀ d e, d ≠ e → lk b (T d) (T e) = lk b (T e) (T d)) ∧
      (∀ (R : Type) [CommRing R] (p : Fin (m + 1)), comp b p = T 2 →
        ((∃ t : Fin (m + 1) → Magnus R, IsColouring b T t) ↔ (lk b (T 0) (T 1) : R) = 0) ∧
        (∀ t : Fin (m + 1) → Magnus R, IsColouring b T t →
          (longitude b t p).a = (lk b (T 2) (T 0) : R) ∧
          (longitude b t p).b = (lk b (T 2) (T 1) : R)) ∧
        ((lk b (T 0) (T 1) : R) = 0 →
          ((∀ t t' : Fin (m + 1) → Magnus R, IsColouring b T t → IsColouring b T t' →
            (longitude b t p).z = (longitude b t' p).z) ↔
              (lk b (T 2) (T 0) : R) = 0 ∧ (lk b (T 2) (T 1) : R) = 0)) ∧
        ((∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0) ↔ Nonempty (ZMod (linkGcd b T) →+* R))) ∧
      ∃ μ : ZMod (linkGcd b T), ∀ (R : Type) [CommRing R] (φ : ZMod (linkGcd b T) →+* R),
        (∀ (p : Fin (m + 1)), comp b p = T 2 → ∀ t : Fin (m + 1) → Magnus R, IsColouring b T t →
          longitude b t p = ⟨0, 0, φ μ⟩) ∧
        ∀ (s : Equiv.Perm (Fin 3)) (r : R),
          IsTriple b (T ∘ s) r ↔ r = ((Equiv.Perm.sign s : ℤ) : R) * φ μ) ∧
    (∀ x y : AnyBraid, MarkovEquiv x y → ∃ e : Comp x.2 ≃ Comp y.2,
      (∀ I J, I ≠ J → lk y.2 (e I) (e J) = lk x.2 I J) ∧
      ∀ (R : Type) [CommRing R] (T : Fin 3 → Comp x.2), Function.Injective T → ∀ r : R,
        IsTriple y.2 (e ∘ T) r ↔ IsTriple x.2 T r) ∧
    (linkGcd borromean borromeanComp = 0 ∧
      ∃ r : ℤ, (r = 1 ∨ r = -1) ∧ IsTriple borromean borromeanComp r) := by
  refine ⟨fun m b T hT => ?_, fun x y h => transfer_of_markovEquiv h, borromean_triple ℤ⟩
  have key : ∀ (R : Type) [CommRing R],
      (∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0) ↔ Nonempty (ZMod (linkGcd b T) →+* R) := by
    intro R _
    rw [← exists_labelling_iff b hT, ← exists_triple_iff b hT]
    exact ⟨fun ⟨t, ht⟩ => ⟨_, t, ht, rfl⟩, fun ⟨_, t, ht, _⟩ => ⟨t, ht⟩⟩
  obtain ⟨μ, hμ⟩ := exists_tripleNumber b hT
  refine ⟨fun d e h => lk_symm b hT h, fun R _ p hp => ?_, μ, fun R _ φ => ⟨fun p hp t ht => ?_,
    fun s r => ?_⟩⟩
  · exact ⟨exists_colouring_iff b hT, fun t ht => longitude_eq hT ht hp,
      fun hl => longitude_independent_iff hT hl hp, key R⟩
  · exact longitude_triple hT ((key R).2 ⟨φ⟩) ht hp (hμ.map φ)
  · have h1 := (hμ.map φ).perm hT s
    exact ⟨fun h => h.unique (hT.comp s.injective) h1, fun h => h ▸ h1⟩

end BraidKnotOctonion.MilnorTriple
