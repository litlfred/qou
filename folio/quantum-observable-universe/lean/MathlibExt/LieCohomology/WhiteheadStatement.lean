import MathlibExt.LieCohomology.Whitehead

/-!
# The Casimir homotopy, Whitehead's lemmas and Weyl's theorem in one statement

`d K L M n` takes `n`-cochains to `(n+1)`-cochains, and `Exact K L M n` says that every `(n+1)`-cocycle
is a coboundary, so `H^{n+1}(L, M) = 0`. In degree zero the cohomology is the kernel of `d K L M 0`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace LieCohomology

open Finset Function

/-- **The Casimir homotopy, Whitehead's lemmas and Weyl's theorem.** (1) Over every commutative ring, for an
element `∑ e_a ⊗ e'_a` of `L ⊗ L` that `L` kills, `C m = ∑ e_a (e'_a m)` commutes with `L`, and `d h + h d = C`
for `(h f) v = ∑ e_a f (e'_a, v)`. So `C` acts as zero on the cohomology, and if `C` is bijective on `M`, the
cohomology is zero in every degree. The other items are over a field of characteristic zero, for a semisimple
Lie algebra of finite dimension: (2) a simple nontrivial module of finite dimension has no cohomology; (3)
`H^1` and `H^2` are zero for a union of submodules of finite dimension; (4) every submodule of a module of
finite dimension has a complement. -/
theorem whitehead_lemmas :
    (∀ {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]
      [LieRingModule L M] [LieModule R L M] {κ : Type*} [Fintype κ] {e e' : κ → L}, IsInvariantPair R e e' →
    (∀ m, casimirOp R M e e' m = ∑ a, ⁅e a, ⁅e' a, m⁆⁆) ∧
    (∀ (x : L) (m : M), casimirOp R M e e' ⁅x, m⁆ = ⁅x, casimirOp R M e e' m⁆) ∧
    (∀ (n : ℕ) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (v : Fin n → L),
      homotopy e e' f v = ∑ a, ⁅e a, f (Fin.cons (e' a) v)⁆) ∧
    (∀ (n : ℕ) (f : L [⋀^Fin (n + 1)]→ₗ[R] M),
      d R L M n (homotopy e e' f) + homotopy e e' (d R L M (n + 1) f)
        = (casimirOp R M e e').compAlternatingMap f) ∧
    (∀ f : L [⋀^Fin 0]→ₗ[R] M,
      homotopy e e' (d R L M 0 f) = (casimirOp R M e e').compAlternatingMap f) ∧
    (∀ (n : ℕ) (f : L [⋀^Fin (n + 1)]→ₗ[R] M), d R L M (n + 1) f = 0 →
      ∃ g, d R L M n g = (casimirOp R M e e').compAlternatingMap f) ∧
    (∀ f : L [⋀^Fin 0]→ₗ[R] M, d R L M 0 f = 0 → (casimirOp R M e e').compAlternatingMap f = 0) ∧
    (Bijective (casimirOp R M e e') →
      (∀ n, Exact R L M n) ∧ ∀ f : L [⋀^Fin 0]→ₗ[R] M, d R L M 0 f = 0 → f = 0)) ∧
    ∀ {K L : Type*} [CommRing K] [CharZero K] [LieRing L] [LieAlgebra K L] [Module.Finite K L]
      [LieAlgebra.IsSemisimple K L] (M : Type*) [AddCommGroup M] [Module K M] [LieRingModule L M]
      [LieModule K L M], IsField K →
    (Module.Finite K M → LieModule.IsIrreducible K L M → ¬ LieModule.IsTrivial L M →
      (∀ n, Exact K L M n) ∧ ∀ f : L [⋀^Fin 0]→ₗ[K] M, d K L M 0 f = 0 → f = 0) ∧
    ((∀ m : M, ∃ N : LieSubmodule K L M, m ∈ N ∧ Module.Finite K N) →
      Exact K L M 0 ∧ Exact K L M 1) ∧
    (Module.Finite K M → ∀ N : LieSubmodule K L M, ∃ N' : LieSubmodule K L M, IsCompl N N') := by
  refine ⟨?_, fun {K L} _ _ _ _ _ _ M _ _ _ _ hK => ?_⟩
  swap
  · letI := hK.toField
    exact ⟨fun _ _ hM => ⟨exact_of_isIrreducible hM, eq_zero_of_isIrreducible hM⟩,
      fun hM => ⟨whitehead_one hM, whitehead_two hM⟩, fun _ N => exists_isCompl_of_isSemisimple N⟩
  intro R L M _ _ _ _ _ _ _ κ _ e e' h
  have h0 : ∀ f : L [⋀^Fin 0]→ₗ[R] M,
      homotopy e e' (d R L M 0 f) = (casimirOp R M e e').compAlternatingMap f := homotopy_d_zero e e'
  have h1 : ∀ (n : ℕ) (f : L [⋀^Fin (n + 1)]→ₗ[R] M),
      d R L M n (homotopy e e' f) + homotopy e e' (d R L M (n + 1) f)
        = (casimirOp R M e e').compAlternatingMap f := fun _ f => d_homotopy_add_homotopy_d h f
  have hz : ∀ n, homotopy (R := R) (M := M) (n := n) e e' 0 = 0 := fun n => by
    ext v
    simp [homotopy]
  refine ⟨casimirOp_apply e e', h.casimirOp_lie, fun n f v => ?_, h1, h0, fun n f hf => ?_, fun f hf => ?_,
    fun hC => ⟨fun n f hf => exists_d_eq h hC f hf, fun f hf => eq_zero_of_d_eq_zero hC.1 f hf⟩⟩
  · let E : (L [⋀^Fin n]→ₗ[R] M) →+ M := ⟨⟨fun g => g v, rfl⟩, fun _ _ => rfl⟩
    exact map_sum E (fun a => valAct n (e a) (f.curryLeft (e' a))) univ
  · exact ⟨homotopy e e' f, by rw [← h1, hf, hz, add_zero]⟩
  · rw [← h0, hf, hz]

end LieCohomology
