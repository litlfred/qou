import Mathlib.Algebra.DirectSum.LinearMap
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# The trace of an operator whose power is a monomial

Let `K` be a commutative ring that contains the Laurent polynomials `ℤ[T;T⁻¹]`, `V` a finite free module, and `G` an operator on `V` with

  `G^{p+1} = T^n G`,  `p > 0`,

whose trace is a Laurent polynomial `τ`. Then `τ` is determined by its value at `T = 1`:

* `eq_zero_of_eval_one`: if `τ(1) = 0`, then `τ = 0`;
* `eq_monomial`: if `n = p e`, then `τ = τ(1) T^e`.

*Proof.* Some prime ideal of `K` contains no nonzero Laurent polynomial, so `K` may be replaced by an algebraically closed field. Let `u`
be a `p`-th root of `T`. The operator `B = u^{-n} G` has `B^{p+1} = B`, so its eigenvalues are `0` and roots of
unity, and its trace `x = u^{-n} τ` is integral over `ℤ`. So `x^p = T^{-n} τ^p` is an integral Laurent polynomial. An integral Laurent
polynomial is constant, because `ℤ[T]` and `ℤ[T⁻¹]` are integrally closed. If the constant is `0`, then `τ = 0`. If `n = p e`,
the same argument applies to `T^{-e} τ`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.FiniteOrderTrace

open Polynomial LaurentPolynomial Module

/-! ### Integral Laurent polynomials -/

/-- An integral element of `ℤ[T;T⁻¹]` is a polynomial. -/
theorem exists_toLaurent {f : ℤ[T;T⁻¹]} (hf : IsIntegral ℤ f) : ∃ g : ℤ[X], toLaurent g = f := by
  obtain ⟨m, F, hF⟩ := f.exists_T_pow
  let K := FractionRing ℤ[X]
  have hX : (algebraMap ℤ[X] K X) ≠ 0 := fun h => X_ne_zero (IsFractionRing.injective ℤ[X] K (h.trans (map_zero _).symm))
  let φ : ℤ[T;T⁻¹] →+* K := LaurentPolynomial.eval₂ (Int.castRingHom K) (Units.mk0 _ hX)
  have hφ : ∀ P : ℤ[X], φ (toLaurent P) = algebraMap ℤ[X] K P := fun P => by
    refine DFunLike.congr_fun (f := φ.comp (toLaurent : ℤ[X] →+* ℤ[T;T⁻¹])) (Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_) P
    simp [φ, Polynomial.toLaurent_X]
  have h2 : IsIntegral ℤ[X] (φ f) := by
    obtain ⟨P, hP, hP0⟩ := hf
    refine ⟨P.map (Int.castRingHom ℤ[X]), hP.map _, ?_⟩
    have h0 := congrArg φ hP0
    rw [map_zero, Polynomial.hom_eval₂] at h0
    rw [Polynomial.eval₂_map, ← h0]
    exact congrArg (fun r => P.eval₂ r (φ f)) (RingHom.ext_int _ _)
  obtain ⟨g, hg⟩ := IsIntegrallyClosed.algebraMap_eq_of_integral h2
  refine ⟨g, ?_⟩
  have h3 := congrArg φ hF
  rw [hφ, map_mul, ← hg, show φ (T m) = algebraMap ℤ[X] K (X ^ m) by rw [← toLaurent_X_pow, hφ], ← map_mul] at h3
  have h4 := congrArg toLaurent (IsFractionRing.injective ℤ[X] K h3)
  rw [hF, map_mul, toLaurent_X_pow] at h4
  exact ((isUnit_T (R := ℤ) (m : ℤ)).mul_right_cancel h4).symm

/-- **An integral Laurent polynomial is constant.** -/
theorem eq_C {f : ℤ[T;T⁻¹]} (hf : IsIntegral ℤ f) : ∃ c : ℤ, f = LaurentPolynomial.C c := by
  obtain ⟨g, rfl⟩ := exists_toLaurent hf
  have h1 : IsIntegral ℤ g := by
    refine (isIntegral_algHom_iff (toLaurent : ℤ[X] →+* ℤ[T;T⁻¹]).toIntAlgHom ?_).1 hf
    exact Polynomial.toLaurent_injective
  obtain ⟨P, hP, hP0⟩ := h1
  have h2 : (P.comp g) = 0 := by rw [← hP0]; rfl
  have h3 := natDegree_comp (p := P) (q := g)
  rw [h2, natDegree_zero] at h3
  rcases mul_eq_zero.1 h3.symm with h | h
  · rw [Polynomial.eq_one_of_monic_natDegree_zero hP h, one_comp] at h2; exact absurd h2 one_ne_zero
  · obtain ⟨c, hc⟩ := natDegree_eq_zero.1 h
    exact ⟨c, by rw [← hc, toLaurent_C]⟩

/-- The value at `T = 1`. -/
noncomputable def one' : ℤ[T;T⁻¹] →+* ℤ := LaurentPolynomial.eval₂ (RingHom.id ℤ) 1

@[simp] theorem one'_T (n : ℤ) : one' (T n) = 1 := by simp [one']

@[simp] theorem one'_C (c : ℤ) : one' (LaurentPolynomial.C c) = c := by simp [one']

/-! ### The trace -/

section Main

/-- The trace of an endomorphism on a generalised eigenspace is the eigenvalue times the dimension. -/
theorem trace_restrict_maxGenEigenspace {L V : Type*} [Field L] [AddCommGroup V] [Module L V]
    [FiniteDimensional L V] (B : End L V) (μ : L)
    (hf : Set.MapsTo B (B.maxGenEigenspace μ) (B.maxGenEigenspace μ)) :
    LinearMap.trace L _ (B.restrict hf) = μ * finrank L (B.maxGenEigenspace μ) := by
  have hg := End.mapsTo_maxGenEigenspace_of_comm (Algebra.mul_sub_algebraMap_commutes B μ) μ
  have h2 := LinearMap.isNilpotent_trace_of_isNilpotent
    (End.isNilpotent_restrict_maxGenEigenspace_sub_algebraMap B μ hg)
  rw [isNilpotent_iff_eq_zero] at h2
  have h3 : B.restrict hf = (B - algebraMap L (End L V) μ).restrict hg + μ • LinearMap.id :=
    LinearMap.ext fun x => Subtype.ext (sub_add_cancel (B x) (μ • (x : V))).symm
  rw [h3, map_add, h2, zero_add, map_smul, smul_eq_mul, LinearMap.trace_id]

variable {K W : Type*} [CommRing K] [AddCommGroup W] [Module K W] [Module.Free K W] [Module.Finite K W] {φ : ℤ[T;T⁻¹] →+* K}
  (hφ : Function.Injective φ) {τ : ℤ[T;T⁻¹]} {G : End K W} {p : ℕ} {n : ℤ}
include hφ

/-- `T^{-n} τ^p` is constant. -/
theorem exists_const (hp : 0 < p) (hG : G ^ (p + 1) = φ (T n) • G) (hτ : LinearMap.trace K W G = φ τ) :
    ∃ c : ℤ, T (-n) * τ ^ p = LaurentPolynomial.C c := by
  -- a prime ideal without nonzero Laurent polynomials
  have hdis : Disjoint ((⊥ : Ideal K) : Set K) ((nonZeroDivisors ℤ[T;T⁻¹]).map φ : Set K) := by
    rw [Set.disjoint_left]
    rintro x hx ⟨f, hf, rfl⟩
    exact nonZeroDivisors.ne_zero hf (hφ ((Submodule.mem_bot K).1 hx |>.trans (map_zero φ).symm))
  obtain ⟨P, hP, -, hPd⟩ := Ideal.exists_le_prime_disjoint _ _ hdis
  let L := AlgebraicClosure (FractionRing (K ⧸ P))
  letI : Algebra K L := ((algebraMap (FractionRing (K ⧸ P)) L).comp ((algebraMap (K ⧸ P) _).comp (Ideal.Quotient.mk P))).toAlgebra
  let ι := algebraMap K L
  have hι : Function.Injective (ι.comp φ) := by
    refine (injective_iff_map_eq_zero _).2 fun f hf => ?_
    by_contra h0
    have h1 : (algebraMap (K ⧸ P) (FractionRing (K ⧸ P))) (Ideal.Quotient.mk P (φ f)) = 0 :=
      (algebraMap (FractionRing (K ⧸ P)) L).injective (hf.trans (map_zero _).symm)
    have h2 := Ideal.Quotient.eq_zero_iff_mem.1 (IsFractionRing.injective (K ⧸ P) _ (h1.trans (map_zero _).symm))
    exact Set.disjoint_left.1 hPd h2 ⟨f, mem_nonZeroDivisors_of_ne_zero h0, rfl⟩
  have hT : ∀ m : ℤ, ι (φ (T m)) ≠ 0 := fun m => ((isUnit_T m).map (ι.comp φ)).ne_zero
  obtain ⟨u, hu⟩ := IsAlgClosed.exists_pow_nat_eq (ι (φ (T 1))) hp
  have hu0 : u ≠ 0 := fun h => by
    rw [h, zero_pow hp.ne'] at hu
    exact hT 1 hu.symm
  have hun : ∀ m : ℤ, (u ^ m) ^ p = ι (φ (T m)) := fun m => by
    have h1 : ι (φ (T m)) = ι (φ (T 1)) ^ m := by
      have h2 : ∀ k : ℕ, ι (φ (T k)) = ι (φ (T 1)) ^ k := fun k => by rw [← map_pow, ← map_pow, T_pow, mul_one]
      obtain ⟨k, rfl | rfl⟩ := m.eq_nat_or_neg
      · rw [h2, zpow_natCast]
      · rw [zpow_neg, zpow_natCast, ← h2]
        refine eq_inv_of_mul_eq_one_left ?_
        rw [← map_mul, ← map_mul, ← T_add, neg_add_cancel, T_zero, map_one, map_one]
    rw [← zpow_natCast, zpow_comm, zpow_natCast, hu, h1]
  let B : End L (TensorProduct K L W) := u ^ (-n) • G.baseChange L
  have hB : B ^ (p + 1) = B := by
    have h1 : (G.baseChange L) ^ (p + 1) = ι (φ (T n)) • G.baseChange L := by
      rw [← LinearMap.baseChange_pow, hG, LinearMap.baseChange_smul, algebraMap_smul]
    have h2 : (u ^ (-n)) ^ (p + 1) * ι (φ (T n)) = u ^ (-n) := by
      rw [pow_succ, ← hun n, mul_right_comm, ← mul_pow, ← zpow_add₀ hu0, neg_add_cancel, zpow_zero, one_pow, one_mul]
    rw [smul_pow, h1, smul_smul, h2]
  -- the trace of `B` is an algebraic integer
  have h1 : IsIntegral ℤ (LinearMap.trace L (TensorProduct K L W) B) := by
    obtain ⟨_⟩ : Nonempty (DecidableEq L) :=
      haveI : ∀ a b : L, Nonempty (Decidable (a = b)) := fun a b => (em (a = b)).elim (fun h => ⟨isTrue h⟩) fun h => ⟨isFalse h⟩
      inferInstanceAs (Nonempty (∀ a b : L, Decidable (a = b)))
    have hint : DirectSum.IsInternal B.maxGenEigenspace :=
      DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top B.independent_maxGenEigenspace B.iSup_maxGenEigenspace_eq_top
    have hf : ∀ μ, Set.MapsTo B (B.maxGenEigenspace μ) (B.maxGenEigenspace μ) := fun μ =>
      End.mapsTo_maxGenEigenspace_of_comm (Commute.refl B) μ
    have hfin : {μ | B.maxGenEigenspace μ ≠ ⊥}.Finite := WellFoundedGT.finite_ne_bot_of_iSupIndep B.independent_maxGenEigenspace
    rw [LinearMap.trace_eq_sum_trace_restrict' hint hfin hf]
    refine IsIntegral.sum _ fun μ hμ => ?_
    have h1 : LinearMap.trace L _ (B.restrict (hf μ)) = μ * finrank L (B.maxGenEigenspace μ) :=
      trace_restrict_maxGenEigenspace B μ (hf μ)
    have h3 : B.HasEigenvalue μ := (show B.HasUnifEigenvalue μ ⊤ from hfin.mem_toFinset.1 hμ).lt zero_lt_one
    obtain ⟨v, hv⟩ := h3.exists_hasEigenvector
    have h4 : μ ^ (p + 1) = μ := by
      have h5 := hv.pow_apply (p + 1)
      rw [hB, hv.apply_eq_smul] at h5
      exact (smul_left_injective L hv.2 h5).symm
    rw [h1]
    refine IsIntegral.mul ⟨X ^ (p + 1) - X, monic_X_pow_sub (by rw [degree_X]; exact_mod_cast Nat.succ_lt_succ hp), by simp [h4]⟩ ?_
    exact_mod_cast isIntegral_algebraMap (R := ℤ) (x := ((finrank L (B.maxGenEigenspace μ) : ℕ) : ℤ))
  have h2 : LinearMap.trace L _ B = u ^ (-n) * ι (φ τ) := by
    rw [map_smul, LinearMap.trace_baseChange, hτ, smul_eq_mul]
  have h3 : (LinearMap.trace L _ B) ^ p = (ι.comp φ) (T (-n) * τ ^ p) := by
    rw [h2, mul_pow, hun, RingHom.comp_apply, map_mul, map_mul, map_pow, map_pow]
  have h4 : IsIntegral ℤ ((ι.comp φ) (T (-n) * τ ^ p)) := h3 ▸ h1.pow p
  obtain ⟨F, hF, h0⟩ := h4
  refine eq_C ⟨F, hF, hι ?_⟩
  rw [Polynomial.hom_eval₂, map_zero, ← h0]
  exact congrArg (fun f => F.eval₂ f _) (RingHom.ext_int _ _)

/-- **If `τ(1) = 0`, then `τ = 0`.** -/
theorem eq_zero_of_eval_one (hp : 0 < p) (hG : G ^ (p + 1) = φ (T n) • G) (hτ : LinearMap.trace K W G = φ τ) (h : one' τ = 0) :
    τ = 0 := by
  obtain ⟨c, hc⟩ := exists_const hφ hp hG hτ
  have h1 := congrArg one' hc
  rw [map_mul, map_pow, h, zero_pow hp.ne', mul_zero, one'_C] at h1
  rw [← h1, map_zero] at hc
  have h2 := (isUnit_T (R := ℤ) (-n)).mul_right_eq_zero.1 hc
  exact pow_eq_zero_iff hp.ne' |>.1 h2

/-- **If `n = p e`, then `τ = τ(1) T^e`.** -/
theorem eq_monomial (hp : 0 < p) {e : ℤ} (hG : G ^ (p + 1) = φ (T (p * e)) • G) (hτ : LinearMap.trace K W G = φ τ) :
    τ = LaurentPolynomial.C (one' τ) * T e := by
  obtain ⟨c, hc⟩ := exists_const hφ hp hG hτ
  have h1 : (T (-e) * τ) ^ p = LaurentPolynomial.C c := by
    rw [mul_pow, T_pow, ← hc]; congr 2; ring
  have h2 : IsIntegral ℤ ((T (-e) * τ) ^ p) := by
    rw [h1]; exact (isIntegral_algebraMap (R := ℤ) (x := c))
  obtain ⟨d, hd⟩ := eq_C (IsIntegral.of_pow hp h2)
  have h3 := congrArg one' hd
  rw [map_mul, one'_T, one_mul, one'_C] at h3
  rw [h3, ← hd, mul_right_comm, ← T_add, neg_add_cancel, T_zero, one_mul]

end Main

end MathlibExt.FiniteOrderTrace
