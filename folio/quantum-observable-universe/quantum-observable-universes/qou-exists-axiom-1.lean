import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Star.Basic
import CompactQuantumMetrics.OqSU2PeterWeylPerfect

/-!
# The pairing of axiom W1 of a quantum observable universe from a faithful state

Content block `lem:qou-exists-axiom-1`. Let `A` be a `*`-algebra over a commutative ring `K` and
`h` a linear functional that is faithful: `h(a a*) = 0` forces `a = 0`. Then the pairing
`(a, b) ↦ h(ab)` has trivial left radical on `A` and on every `*`-closed submodule. If `K` is a
field, it is perfect on every finite-dimensional `*`-closed subspace: `W ≃ W^*`. Over a ring that is
not a field this last step fails: `h(a) = 2a` on `ℤ` is faithful and not perfect.

For the Haar state of `𝒪_q(SU(2))` no field is needed: `haar_pairing_perfect` proves that the
pairing is perfect on every Peter–Weyl piece over any commutative ring in which the `q^k - 1`,
`k > 0`, are units, and that `h(a a*) > 0` for `a ≠ 0` over an ordered ring.
-/

namespace QOU.QuantumObservableUniverse.Axiom1

variable {K A : Type*} [CommRing K] [Ring A] [StarRing A] [Algebra K A]

/-- **Trivial left radical.** If `a` pairs to zero with everything, then `a = 0`. -/
theorem radical_trivial (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (a : A)
    (ha : ∀ b : A, h (a * b) = 0) : a = 0 :=
  hf a (ha (star a))

/-- The pairing `(a, b) ↦ h(ab)` restricted to a subspace `W`. -/
def truncPairing (h : A →ₗ[K] K) (W : Submodule K A) : LinearMap.BilinForm K W :=
  ((LinearMap.mul K A).compl₁₂ W.subtype W.subtype).compr₂ h

/-- On a `*`-closed truncation the restricted pairing is non-degenerate. -/
theorem truncPairing_nondegenerate (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0)
    (W : Submodule K A) (hW : ∀ a ∈ W, star a ∈ W) : (truncPairing h W).Nondegenerate := by
  refine ⟨fun a ha => ?_, fun b hb => ?_⟩
  · have := ha ⟨star (a : A), hW a a.2⟩
    exact Subtype.ext (hf a this)
  · have := hb ⟨star (b : A), hW b b.2⟩
    have h0 : star (b : A) = 0 := hf (star (b : A)) (by rw [star_star]; exact this)
    exact Subtype.ext (by simpa using congrArg star h0)

/-- Over a field, a pairing of a finite-dimensional space with trivial left radical is perfect. -/
theorem truncPairing_bijective (hK : IsField K) (h : A →ₗ[K] K)
    (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (W : Submodule K A) [Module.Finite K W]
    (hW : ∀ a ∈ W, star a ∈ W) :
    Function.Bijective (truncPairing h W : W →ₗ[K] Module.Dual K W) := by
  letI := hK.toField
  have hinj : Function.Injective (truncPairing h W : W →ₗ[K] Module.Dual K W) := by
    refine (injective_iff_map_eq_zero _).2 fun a ha => ?_
    exact (truncPairing_nondegenerate h hf W hW).1 a fun b => LinearMap.congr_fun ha b
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq (K := K) (V := W)).symm).1 hinj⟩

/-- **Axiom 1 on truncations.** Over a field, a faithful functional gives a perfect pairing
on every finite-dimensional `*`-closed truncation: `W ≃ W^*`. -/
noncomputable def exists_axiom_1_frobenius (hK : IsField K) (h : A →ₗ[K] K)
    (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (W : Submodule K A) [Module.Finite K W]
    (hW : ∀ a ∈ W, star a ∈ W) : W ≃ₗ[K] Module.Dual K W :=
  LinearEquiv.ofBijective _ (truncPairing_bijective hK h hf W hW)

theorem exists_axiom_1_frobenius_apply (hK : IsField K) (h : A →ₗ[K] K)
    (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (W : Submodule K A) [Module.Finite K W]
    (hW : ∀ a ∈ W, star a ∈ W) (a b : W) :
    exists_axiom_1_frobenius hK h hf W hW a b = h ((a : A) * b) := rfl

/-- **Axiom 1** from a faithful functional: the left radical of `(a, b) ↦ h(ab)`
is trivial, on every `*`-closed submodule the restricted pairing is
non-degenerate, and over a field, on every finite-dimensional `*`-closed subspace `W`, the map
`a ↦ h(a ·)` is an isomorphism `W ≃ W^*` (`exists_axiom_1_frobenius`). -/
theorem exists_axiom_1_holds (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0) :
    (∀ a : A, (∀ b : A, h (a * b) = 0) → a = 0) ∧
      (∀ W : Submodule K A, (∀ a ∈ W, star a ∈ W) → (truncPairing h W).Nondegenerate) ∧
      (IsField K → ∀ (W : Submodule K A) [Module.Finite K W], (∀ a ∈ W, star a ∈ W) →
        ∃ e : W ≃ₗ[K] Module.Dual K W, ∀ a b : W, e a b = h ((a : A) * b)) :=
  ⟨radical_trivial h hf, fun W hW => truncPairing_nondegenerate h hf W hW,
    fun hK W _ hW => ⟨exists_axiom_1_frobenius hK h hf W hW,
      exists_axiom_1_frobenius_apply hK h hf W hW⟩⟩

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.HaarFieldInvarianceFull

/-- **The Haar pairing of `𝒪_q(SU(2))`.** Let `R` be a commutative ring and `q` a unit such that
every `q^k - 1`, `k > 0`, is a unit, and let `W_N` be the span of the matrix coefficients of the
representations of dimension at most `N`. Then `W_N` is closed under the star, and
`a ↦ h(a ·)` is an isomorphism of `W_N` with its dual module. If `R` is linearly ordered,
`h(a a*) > 0` for `a ≠ 0`. -/
theorem haar_pairing_perfect {R : Type*} [CommRing R] (q : Rˣ)
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) :
    (∀ (N : ℕ), ∀ x ∈ SpinCorep.spinTrunc (K := R) q N,
        compactStar q x ∈ SpinCorep.spinTrunc (K := R) q N) ∧
      (∀ N : ℕ, ∃ e : SpinCorep.spinTrunc (K := R) q N ≃ₗ[R]
          Module.Dual R (SpinCorep.spinTrunc (K := R) q N),
        ∀ a b, e a b = haarState q ((a : OqSU2 R q) * b)) ∧
      ∀ [LinearOrder R] [IsStrictOrderedRing R] (a : OqSU2 R q), a ≠ 0 →
        0 < haarState q (a * compactStar q a) :=
  ⟨fun _ _ hx => SpinCorep.compactStar_mem_spinTrunc q hq hx,
    fun N => ⟨LinearEquiv.ofBijective _ (SpinCorep.truncPairing_bijective q hq N), fun _ _ => rfl⟩,
    fun _ ha => SpinCorep.haarState_mul_star_self_pos q hq ha⟩

/-- **`lem:qou-exists-axiom-1`**: the general lemma and its instance for the Haar state of
`𝒪_q(SU(2))`. -/
theorem exists_axiom_1_full :
    (∀ {K A : Type} [CommRing K] [Ring A] [StarRing A] [Algebra K A] (h : A →ₗ[K] K),
      (∀ a : A, h (a * star a) = 0 → a = 0) →
      (∀ a : A, (∀ b : A, h (a * b) = 0) → a = 0) ∧
      (∀ W : Submodule K A, (∀ a ∈ W, star a ∈ W) → (truncPairing h W).Nondegenerate) ∧
      (IsField K → ∀ (W : Submodule K A) [Module.Finite K W], (∀ a ∈ W, star a ∈ W) →
        ∃ e : W ≃ₗ[K] Module.Dual K W, ∀ a b : W, e a b = h ((a : A) * b))) ∧
    (∀ {R : Type} [CommRing R] (q : Rˣ), (∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) →
      (∀ (N : ℕ), ∀ x ∈ SpinCorep.spinTrunc (K := R) q N,
        compactStar q x ∈ SpinCorep.spinTrunc (K := R) q N) ∧
      (∀ N : ℕ, ∃ e : SpinCorep.spinTrunc (K := R) q N ≃ₗ[R]
          Module.Dual R (SpinCorep.spinTrunc (K := R) q N),
        ∀ a b, e a b = haarState q ((a : OqSU2 R q) * b)) ∧
      ∀ [LinearOrder R] [IsStrictOrderedRing R] (a : OqSU2 R q), a ≠ 0 →
        0 < haarState q (a * compactStar q a)) :=
  ⟨fun h hf => exists_axiom_1_holds h hf, fun q hq => haar_pairing_perfect q hq⟩

-- Ref: [woronowicz1987-twisted-su2] faithfulness of the Haar state
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-exists-axiom-1.ts
end QOU.QuantumObservableUniverse.Axiom1
