import CompactQuantumMetrics.OqSU2HaarQuantumIntegers
import CompactQuantumMetrics.OqSU2PeterWeyl
import MathlibExt.CosemisimpleHopf
import MathlibExt.LarsonSweedlerAntipode

/-!
# Existence of a Haar integral

`haar_integral_every_item` collects the answer to the question when a Hopf algebra has an integral.

1. `A` finitely generated and projective over a commutative ring `R`. The left integrals form an invertible `R`-module,
and so do the right
   integrals. The pairing `h ⊗ b ↦ h(· b)` is bijective, and the antipode is bijective. Over a field the integrals form a line.
2. Any Hopf algebra over a commutative ring. A normalised two-sided integral is unique. Its kernel is a subcoalgebra
that is complementary to the
   line of `1`, and every such complement is the kernel of a normalised integral.
3. Over a field a normalised integral exists if and only if `A` is a direct sum of simple subcoalgebras. The integral
vanishes on every simple
   subcoalgebra other than the line of `1`.
4. `O_q(SU(2))` over a commutative ring. If every quantum integer `[k+1]_{q²} = 1 + q² + ⋯ + q^{2k}` is a unit, the Haar
state is a normalised
   integral, the only one. If every `q^n − 1`, `n > 0`, is a unit, then the quantum integers are units, and the matrix coefficients of the
   corepresentations `V_n`, of rank `n + 1`, are a basis.
5. `O_q(SU(2))` over an integral domain. If `[N+1]_{q²} = 0`, no left or right integral has `g(1) ≠ 0`, and there is a finitely generated
   subcoalgebra `D` that contains `1`, such that every map of comodules `D → K` vanishes on `1`: the extension of `D/K1`
   by the trivial comodule
   does not split. This happens when `q^{2(N+1)} = 1` and `q² ≠ 1`; when `q² = 1` the quantum integer is `N + 1`. Over a
   field `O_q(SU(2))` is a
   direct sum of simple subcoalgebras if and only if no quantum integer vanishes.

-- Ref: [larson-sweedler1969], [sweedler1969], [klimyk-schmudgen1997]
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.HaarIntegral

open MathlibExt.CosemisimpleIntegral MathlibExt.LarsonSweedler
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.HaarRootOfUnity
  QOU.AlgebraicSubstrate.OqSU2.HaarQuantumIntegers
  QOU.AlgebraicSubstrate.OqSU2.SpinCorep
  QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

/-- `A` is a direct sum of simple subcoalgebras. -/
def IsCosemisimple (k A : Type*) [CommRing k] [Ring A] [HopfAlgebra k A] : Prop :=
  ∃ S : Set (Submodule k A), (∀ D ∈ S, IsSimpleSubcoalgebra D) ∧ sSupIndep S ∧ sSup S = ⊤

theorem simple_eq_or_vanish {k A : Type*} [CommRing k] [Ring A] [HopfAlgebra k A] (hk : IsField k) {h : A →ₗ[k] k} (i : IsIntegral₂ h)
    (h1 : h 1 = 1) {D : Submodule k A} (hD : IsSimpleSubcoalgebra D) : D = Submodule.span k {(1 : A)} ∨ ∀ d ∈ D, h d = 0 := by
  haveI := hk.nontrivial
  by_cases m : (1 : A) ∈ D
  · refine Or.inl ((hD.2.2 _ ((Submodule.span_singleton_le_iff_mem _ _).2 m) isSubcoalgebra_one).resolve_left fun e => ?_).symm
    have h0 : (1 : A) = 0 := (Submodule.span_singleton_eq_bot).1 e
    rw [h0, map_zero] at h1
    exact zero_ne_one h1
  · exact Or.inr (integral_simple hk i hD.1 m)

/-- **When a Haar integral exists.** -/
theorem haar_integral_every_item :
    (∀ (R A : Type*) [CommRing R] [Ring A] [HopfAlgebra R A] [Module.Finite R A] [Module.Projective R A],
      Module.Invertible R (leftIntegrals R A) ∧ Module.Invertible R (rightIntegrals R A) ∧ Function.Bijective (pairing R A) ∧
      Function.Bijective (HopfAlgebra.antipode R (A := A)) ∧
      (IsField R → Module.finrank R (leftIntegrals R A) = 1 ∧ Module.finrank R (rightIntegrals R A) = 1)) ∧
    (∀ (R A : Type*) [CommRing R] [Ring A] [HopfAlgebra R A],
      (∀ h h' : A →ₗ[R] R, IsIntegral₂ h → IsIntegral₂ h' → h 1 = 1 → h' 1 = 1 → h = h') ∧
      ∀ D : Submodule R A, (∃ h : A →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1 ∧ LinearMap.ker h = D) ↔
        IsSubcoalgebra D ∧ IsCompl (Submodule.span R {(1 : A)}) D) ∧
    (∀ (k A : Type*) [CommRing k] [Ring A] [HopfAlgebra k A], IsField k →
      ((∃ h : A →ₗ[k] k, IsIntegral₂ h ∧ h 1 = 1) ↔ IsCosemisimple k A) ∧
      ∀ h : A →ₗ[k] k, IsIntegral₂ h → h 1 = 1 → ∀ D, IsSimpleSubcoalgebra D → D = Submodule.span k {(1 : A)} ∨ ∀ d ∈ D, h d = 0) ∧
    (∀ (K : Type*) [CommRing K] (q : Kˣ),
      ((∀ k, IsUnit (qSqNum q k)) → IsIntegral₂ (haarState (K := K) q) ∧ haarState (K := K) q 1 = 1 ∧
        ∀ h : OqSU2 K q →ₗ[K] K, IsIntegral₂ h → h 1 = 1 → h = haarState q) ∧
      ((∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) → (∀ k, IsUnit (qSqNum q k)) ∧
        (∀ n, IsCorep q (fun i j : Fin (n + 1) => spinCoeff (R := K) q n i j)) ∧
        ∃ B : Module.Basis (Σ n : ℕ, Fin (n + 1) × Fin (n + 1)) K (OqSU2 K q), ∀ x, B x = spinCoeff q x.1 x.2.1 x.2.2)) ∧
    ∀ (K : Type*) [CommRing K] [IsDomain K] (q : Kˣ),
      (∀ N : ℕ, qSqNum q N = 0 → (∀ g : OqSU2 K q →ₗ[K] K, g 1 ≠ 0 → ¬ (∀ x, lo g x = g x • 1) ∧ ¬ ∀ x, ro g x = g x • 1) ∧
        ∃ (D : Submodule K (OqSU2 K q)) (h1 : (1 : OqSU2 K q) ∈ D), D.FG ∧ IsSubcoalgebra D ∧ ∀ p : D →ₗ[K] K, IsInvariantOn D p →
            p ⟨1, h1⟩ = 0) ∧
      (∀ N : ℕ, (q : K) ^ (2 * (N + 1)) = 1 → (q : K) ^ 2 ≠ 1 → qSqNum q N = 0) ∧
      (∀ N : ℕ, (q : K) ^ 2 = 1 → qSqNum q N = (N + 1 : ℕ)) ∧
      (IsField K → (IsCosemisimple K (OqSU2 K q) ↔ ∀ k, qSqNum q k ≠ 0)) := by
  refine ⟨fun R A _ _ _ _ _ => ⟨inferInstance, inferInstance, pairing_bijective, antipode_bijective R A, integrals_line⟩,
    fun R A _ _ _ => ⟨fun h h' i i' e e' => integral_unique i i' e e', fun D => ⟨?_, fun hD => integral_of_isCompl hD.1 hD.2⟩⟩,
    fun k A _ _ _ hk => ⟨cosemisimple_iff hk, fun h i h1 D hD => simple_eq_or_vanish hk i h1 hD⟩,
    fun K _ q => ?_, fun K _ _ q => ?_⟩
  · rintro ⟨h, i, h1, rfl⟩
    exact ⟨ker_isSubcoalgebra i h1, isCompl_ker h1⟩
  · exact ⟨fun hq => ⟨isIntegral₂_haarState_of_units q hq, haarState_one q,
      fun h j h1 => integral_unique j (isIntegral₂_haarState_of_units q hq) h1 (haarState_one q)⟩,
      fun hq => ⟨qSqNum_isUnit_of_not_root q hq, isCorep q hq, spinBasis q hq, spinBasis_apply q hq⟩⟩
  · refine ⟨fun N hN => ⟨not_integral q hN, ?_⟩, fun N h h2 => qSqNum_eq_zero_of_root q h h2, fun N h => ?_,
      fun hK => ⟨fun c k hk => ?_, fun hk => ?_⟩⟩
    · have hs := power_isSubcoalgebra (K := K) q (2 * N)
      have m : (1 : OqSU2 K q) ∈ gens (K := K) q ^ (2 * N) := by simpa using zeta_mem (K := K) q (Nat.zero_le N)
      exact ⟨_, m, power_fg q _, hs, fun p hp => coideal_not_split q hN (isRightCoideal hs) (fun k hk => zeta_mem q hk) m p hp⟩
    · simp [qSqNum, pow_mul, h]
    · obtain ⟨g, i, g1⟩ := (cosemisimple_iff hK).2 c
      exact (not_integral q hk g (by rw [g1]; exact one_ne_zero)).1 i.1
    · have u : ∀ k, IsUnit (qSqNum q k) := fun k => by
        obtain ⟨b, hb⟩ := hK.mul_inv_cancel (hk k)
        exact isUnit_iff_exists_inv.2 ⟨b, hb⟩
      exact (cosemisimple_iff hK).1 ⟨_, isIntegral₂_haarState_of_units q u, haarState_one q⟩

end QOU.AlgebraicSubstrate.HaarIntegral
