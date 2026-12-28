import MathlibExt.RingTheory.Coalgebra.CovariantMultiplicity
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.InnerProductSpace.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.Minpoly.Field

/-!
# Eigenvalues of a left-covariant operator: every item in one theorem

`exists_eigen_in`: over an ordered field in which every element `≥ 0` is a square and every irreducible
polynomial has degree at most two (a real closed field), an operator that is symmetric for a positive definite
form has an eigenvector in every nonzero invariant subspace of finite dimension. The proof is algebraic: a factor
`X² + 2βX + c` of the minimal polynomial and a vector `v` that it kills give `B(u, u) = (β² - c) B(v, v)` for
`u = Sv + βv`, so `β² - c ≥ 0` is a square and the factor splits.

`symmetric_covariant`: such an operator that is left covariant has eigenvalues of high multiplicity.
`covariant_multiplicity_every_item`: every item of `prop:p1-spectral-sobolev`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra Polynomial

namespace MathlibExt.Covariant

universe u₁ u₂ u₃ u₄ u₅

/-- A symmetric operator that maps a nonzero subspace of finite dimension to itself has an eigenvector in it, over
a real closed field. -/
theorem exists_eigen_in {K V : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (hK : IsField K)
    (hsq : ∀ a : K, 0 ≤ a → IsSquare a) (hirr : ∀ f : K[X], Irreducible f → f.natDegree ≤ 2)
    [AddCommGroup V] [Module K V] (B : V → V → K) (hcomm : ∀ x y, B x y = B y x)
    (hadd : ∀ x y z, B (x + y) z = B x z + B y z) (hsmul : ∀ (c : K) x y, B (c • x) y = c * B x y)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) (S : V →ₗ[K] V) (hsym : ∀ x y, B (S x) y = B x (S y))
    (W : Submodule K V) [Module.Finite K W] [Nontrivial W] (hW : ∀ v ∈ W, S v ∈ W) :
    ∃ (μ : K) (v : V), v ∈ W ∧ v ≠ 0 ∧ S v = μ • v := by
  letI := hK.toField
  set T := S.restrict hW with hT
  obtain ⟨f, hfm, hfi, g, hg⟩ := Polynomial.exists_monic_irreducible_factor _ (minpoly.not_isUnit K T)
  have hT0 : IsIntegral K T := Algebra.IsIntegral.isIntegral T
  have hg0 : g ≠ 0 := fun h => minpoly.ne_zero hT0 (by rw [hg, h, mul_zero])
  have hgT : aeval T g ≠ 0 := fun h => by
    have h1 := natDegree_le_of_dvd (minpoly.dvd K T h) hg0
    have h2 : (minpoly K T).natDegree = f.natDegree + g.natDegree := by rw [hg, natDegree_mul hfm.ne_zero hg0]
    have h3 := hfi.natDegree_pos
    omega
  obtain ⟨w, hw⟩ : ∃ w, aeval T g w ≠ 0 := by
    by_contra h
    push_neg at h
    exact hgT (LinearMap.ext h)
  have hv0 : aeval T f (aeval T g w) = 0 := by
    rw [← Module.End.mul_apply, ← map_mul, ← hg, minpoly.aeval, LinearMap.zero_apply]
  generalize aeval T g w = v at hw hv0
  have hTv : ∀ x : W, ((T x : W) : V) = S x := fun x => rfl
  have hv : (v : V) ≠ 0 := fun h => hw (Subtype.ext h)
  have hd := hirr f hfi
  have hd1 := hfi.natDegree_pos
  obtain hd | hd : f.natDegree = 1 ∨ f.natDegree = 2 := by omega
  · rw [hfm.eq_X_add_C hd] at hv0
    have h := congrArg (Subtype.val) hv0
    simp only [map_add, aeval_X, aeval_C, LinearMap.add_apply, Module.algebraMap_end_apply, Submodule.coe_add,
      Submodule.coe_smul, Submodule.coe_zero, hTv] at h
    exact ⟨-f.coeff 0, v, v.2, hv, by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left h⟩
  · have h2 : (2 : K) ≠ 0 := two_ne_zero
    obtain ⟨β, hβ⟩ : ∃ β : K, f.coeff 1 = 2 * β := ⟨f.coeff 1 / 2, by rw [mul_div_cancel₀ _ h2]⟩
    have hf : f = C (f.coeff 0) + C (2 * β) * X + X ^ 2 := by
      conv_lhs => rw [hfm.as_sum, hd]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, mul_one, pow_one, hβ]
      ring
    generalize f.coeff 0 = c at hf
    rw [hf] at hv0
    have h := congrArg (Subtype.val) hv0
    simp only [map_add, map_mul, aeval_X, aeval_C, LinearMap.add_apply, Module.algebraMap_end_apply,
      Module.End.mul_apply, pow_two, Submodule.coe_add, Submodule.coe_smul, Submodule.coe_zero, hTv] at h
    obtain ⟨v, hvW⟩ := v
    simp only at h hv
    have hSS : S (S v) = -(c • v) - (2 * β) • S v := by
      rw [add_assoc] at h
      rw [← sub_eq_zero, ← h]; module
    by_cases hu : S v + β • v = 0
    · exact ⟨-β, v, hvW, hv, by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left hu⟩
    have hadd' : ∀ x y z, B x (y + z) = B x y + B x z := fun x y z => by
      rw [hcomm, hadd, hcomm y, hcomm z]
    have hsmul' : ∀ (a : K) x y, B x (a • y) = a * B x y := fun a x y => by rw [hcomm, hsmul, hcomm y]
    have key : B (S v + β • v) (S v + β • v) = (β ^ 2 - c) * B v v := by
      have e1 : B (S (S v)) v = -c * B v v - 2 * β * B (S v) v := by
        rw [hSS, show -(c • v) - (2 * β) • S v = (-c) • v + (-(2 * β)) • S v by module, hadd, hsmul, hsmul]
        ring
      rw [hsym] at e1
      rw [hadd, hadd', hadd', hsmul, hsmul, hsmul', hsmul', e1, hcomm v (S v)]
      ring
    have hdisc : 0 ≤ β ^ 2 - c := by
      by_contra hneg
      have h1 := hpos _ hu
      rw [key] at h1
      exact absurd h1 (not_lt.2 (mul_nonpos_of_nonpos_of_nonneg (le_of_lt (not_le.1 hneg)) (hpos v hv).le))
    obtain ⟨r, hr⟩ := hsq _ hdisc
    by_cases hz : S v + (β + r) • v = 0
    · exact ⟨-(β + r), v, hvW, hv, by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left hz⟩
    · refine ⟨r - β, _, W.add_mem (hW v hvW) (W.smul_mem _ hvW), hz, ?_⟩
      rw [map_add, map_smul, hSS]
      have hc : c = β ^ 2 - r * r := by linear_combination -hr
      rw [hc]
      module

/-- The real numbers satisfy the hypotheses of `exists_eigen_in`. -/
theorem exists_eigen_real {V : Type*} [AddCommGroup V] [Module ℝ V] (ip : InnerProductSpace.Core ℝ V)
    (S : V →ₗ[ℝ] V) (hsym : ∀ f g, ip.inner (S f) g = ip.inner f (S g)) (W : Submodule ℝ V)
    [Module.Finite ℝ W] [Nontrivial W] (hW : ∀ v ∈ W, S v ∈ W) :
    ∃ (μ : ℝ) (v : V), v ∈ W ∧ v ≠ 0 ∧ S v = μ • v :=
  exists_eigen_in (Field.toIsField ℝ) (fun _ h => Real.isSquare_iff.2 h) (fun _ h => h.natDegree_le_two) ip.inner
    (fun x y => ip.conj_inner_symm y x) ip.add_left (fun c x y => ip.smul_left x y c)
    (fun x hx => lt_of_le_of_ne (ip.re_inner_nonneg x) fun h => hx (ip.definite x h.symm)) S hsym W hW

/-- **A symmetric left-covariant operator has an eigenvalue of multiplicity at least `n`** for every
`n × n` corepresentation with linearly independent entries, `n ≥ 1`: the span of the forms `u m k ω_i` is
invariant and has finite dimension, so it contains an eigenform, and that gives `n` of them. -/
theorem symmetric_covariant {A : Type*} [AddCommGroup A] [Module ℝ A] [Coalgebra ℝ A] {ι κ : Type*}
    [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ] [DecidableEq κ]
    (T : ι → ι → A →ₗ[ℝ] A) (hT : ∀ i j, comul (R := ℝ) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul)
    (S : (ι → A) →ₗ[ℝ] (ι → A)) (hS : ∀ f i, S f i = ∑ j, T i j (f j))
    (ip : InnerProductSpace.Core ℝ (ι → A)) (hsym : ∀ f g, ip.inner (S f) g = ip.inner f (S g))
    (u : κ → κ → A) (hu : ∀ m k, comul (R := ℝ) (u m k) = ∑ l, u m l ⊗ₜ[ℝ] u l k)
    (hli : LinearIndependent ℝ fun p : κ × κ => u p.1 p.2) :
    ∃ (μ : ℝ) (w : κ → ι → A), LinearIndependent ℝ w ∧ ∀ m, S (w m) = μ • w m := by
  obtain ⟨-, inv, mult⟩ := covariant_every_item u hu T hT
  let Φ : (κ → κ → ι → ℝ) →ₗ[ℝ] (ι → A) := LinearMap.pi fun i =>
    ∑ m, ∑ k, (LinearMap.toSpanSingleton ℝ A (u m k)) ∘ₗ LinearMap.proj i ∘ₗ LinearMap.proj k ∘ₗ LinearMap.proj m
  have hΦ : ∀ x i, Φ x i = ∑ m, ∑ k, x m k i • u m k := fun x i => by simp [Φ]
  have hinj : Function.Injective Φ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    funext m k i
    have h := congrFun hx i
    rw [hΦ, ← Fintype.sum_prod_type (f := fun p : κ × κ => x p.1 p.2 i • u p.1 p.2)] at h
    exact Fintype.linearIndependent_iff.mp hli (fun p => x p.1 p.2 i) h (m, k)
  let W := LinearMap.range Φ
  have hW : ∀ v ∈ W, S v ∈ W := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := inv x
    refine ⟨y, ?_⟩
    funext i
    rw [hΦ, hS, ← hy i]; simp only [hΦ]
  haveI : FiniteDimensional ℝ W := LinearMap.finiteDimensional_range Φ
  haveI : Nontrivial W := (LinearEquiv.ofInjective Φ hinj).symm.toEquiv.nontrivial
  obtain ⟨μ, _, ⟨x, rfl⟩, hx0, hx⟩ := exists_eigen_real ip S hsym W hW
  obtain ⟨w, hw, hw2⟩ := mult hli μ x (fun h => hx0 (by rw [h, map_zero])) fun i => by
    have h := congrFun hx i
    rw [hS] at h
    simpa only [hΦ, Pi.smul_apply] using h
  exact ⟨μ, w, hw, fun m => funext fun i => by rw [hS, hw2]; rfl⟩

/-- **`prop:p1-spectral-sobolev`, every item.** Let `Δ u_{mk} = ∑ l, u_{ml} ⊗ u_{lk}` and let the components
`T_{ij}` be left covariant. (1) `T_{ij}(u_{mk}) = ∑ l, ε(T_{ij}(u_{lk})) u_{ml}`, so `T` maps the span of the
forms `u_{mk} ω_i` to itself. (2) Over a domain and for linearly independent `u_{mk}`, one nonzero eigenform
in that span gives `n` linearly independent eigenforms with the same eigenvalue.

The paragraph on the `q`-Laplacian: over `ℝ` let `S` be the operator with these components, symmetric for an
inner product, and let there be such an array of every size `d + 1`, with linearly independent entries. Then
`S` has an eigenvalue of multiplicity at least `d + 1` for every `d`. No injective linear map `U` satisfies
`U S = M U` for a linear operator `M` whose eigenspaces have real dimension at most `N`. A complex operator
with multiplicities at most two is the case `N = 4`. -/
theorem covariant_multiplicity_every_item :
    (∀ (R : Type u₁) (A : Type u₂) (κ : Type u₃) (ι : Type u₄) [CommRing R] [AddCommGroup A] [Module R A]
      [Coalgebra R A] [Fintype κ] [Fintype ι] (u : κ → κ → A),
      (∀ m k, comul (R := R) (u m k) = ∑ l, u m l ⊗ₜ[R] u l k) → ∀ T : ι → ι → A →ₗ[R] A,
      (∀ i j, comul (R := R) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) →
      (∀ i j m k, T i j (u m k) = ∑ l, counit (R := R) (T i j (u l k)) • u m l) ∧
      (∀ x : κ → κ → ι → R, ∃ y : κ → κ → ι → R, ∀ i,
        ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = ∑ m, ∑ k, y m k i • u m k) ∧
      ∀ [IsDomain R], (LinearIndependent R fun p : κ × κ => u p.1 p.2) →
        ∀ (μ : R) (x : κ → κ → ι → R), x ≠ 0 →
          (∀ i, ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = μ • ∑ m, ∑ k, x m k i • u m k) →
          ∃ w : κ → ι → A, LinearIndependent R w ∧ ∀ m i, ∑ j, T i j (w m j) = μ • w m i) ∧
    ∀ (A : Type u₂) (ι : Type u₄) [AddCommGroup A] [Module ℝ A] [Coalgebra ℝ A] [Fintype ι] [Nonempty ι]
      (T : ι → ι → A →ₗ[ℝ] A), (∀ i j, comul (R := ℝ) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) →
      ∀ S : (ι → A) →ₗ[ℝ] (ι → A), (∀ f i, S f i = ∑ j, T i j (f j)) →
      ∀ ip : InnerProductSpace.Core ℝ (ι → A), (∀ f g, ip.inner (S f) g = ip.inner f (S g)) →
      ∀ u : ∀ d : ℕ, Fin (d + 1) → Fin (d + 1) → A,
      (∀ d m k, comul (R := ℝ) (u d m k) = ∑ l, u d m l ⊗ₜ[ℝ] u d l k) →
      (∀ d, LinearIndependent ℝ fun p : Fin (d + 1) × Fin (d + 1) => u d p.1 p.2) →
      (∀ d : ℕ, ∃ (μ : ℝ) (w : Fin (d + 1) → ι → A), LinearIndependent ℝ w ∧ ∀ m, S (w m) = μ • w m) ∧
      ∀ (H : Type u₅) [AddCommGroup H] [Module ℝ H] (M : H →ₗ[ℝ] H) (N : ℕ),
        (∀ (μ : ℝ) (w : Fin (N + 1) → H), (∀ m, M (w m) = μ • w m) → ¬ LinearIndependent ℝ w) →
        ¬ ∃ U : (ι → A) →ₗ[ℝ] H, Function.Injective U ∧ ∀ f, U (S f) = M (U f) := by
  refine ⟨fun R A κ ι _ _ _ _ _ _ u hu T hT => covariant_every_item u hu T hT, ?_⟩
  intro A ι _ _ _ _ _ T hT S hS ip hsym u hu hli
  have h1 := fun d => symmetric_covariant T hT S hS ip hsym (u d) (hu d) (hli d)
  refine ⟨h1, fun H _ _ M N hM ⟨U, hU, hc⟩ => ?_⟩
  obtain ⟨μ, w, hw, he⟩ := h1 N
  exact hM μ (fun m => U (w m)) (fun m => by rw [← hc, he, map_smul])
    (hw.map' U (LinearMap.ker_eq_bot.2 hU))

end MathlibExt.Covariant
