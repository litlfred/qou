import BraidKnotOctonion.HeckeCharacterTable
import HeckeTemperleyLieb.HeckeSymmetricAlgebra
import Mathlib.Algebra.Polynomial.Laurent

/-!
# Specialising the Hecke algebra, and the rank of its centre over every ring

A ring map `φ : R → S` induces `heckeMap φ : H_{n+1}(R, q) → H_{n+1}(S, φ q)`, `T_w ↦ T_w`, and it
is injective when `φ` is (`heckeMap_injective`). So an identity between elements of
`H_{n+1}(ℤ[t^{±1}], t)` may be checked over the field of fractions, where `t` is generic, and then
read at any unit `q` of any commutative ring.

The application here: over every commutative ring in which `q` is a unit, with no other condition,

* `exists_dual_trace`: for each `μ ⊢ n + 1` there is a trace function that is `1` on the block word
  of `μ` and `0` on the others;
* `cocenterWord_basis`: the block words are a basis of `H/[H, H]`;
* `centreEquiv`: the centre is free of rank the number of partitions of `n + 1`.

Proof of the first: over the field of fractions the trace functions exist by the invertible
character table; the coefficients that write `T_w` through the block words modulo commutators lie in
`ℤ[t^{±1}]`, and they are the values of these trace functions.

## Base ring (§7c)

`[CommRing R]`, `q` a unit.

-- Ref: [geckpfeiffer2000] §8.2 (class polynomials and the centre).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeSpecialization

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.HeckeDeltaQ QOU.IwahoriHecke.HeckeCocenter QOU.Information
open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HeckeTraceReversal
open Equiv

section Map

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (q qi : R) (n : ℕ)

/-- `T_w ↦ T_w`, along a ring map of the coefficients. -/
noncomputable def heckeMap : Hecke R q qi n →+* Hecke S (φ q) (φ qi) n :=
  letI : Algebra R (Hecke S (φ q) (φ qi) n) := Algebra.compHom _ φ
  (Hecke.lift R q qi n (A := Hecke S (φ q) (φ qi) n) (Hecke.σ S (φ q) (φ qi) n)
    (fun i => by
      have h := Hecke.σ_quadratic S (φ q) (φ qi) n i
      rw [← map_mul, ← map_sub] at h
      exact h)
    (Hecke.σ_braid S (φ q) (φ qi) n) (Hecke.σ_commute S (φ q) (φ qi) n)).toRingHom

@[simp] theorem heckeMap_σ (i : Fin n) :
    heckeMap φ q qi n (Hecke.σ R q qi n i) = Hecke.σ S (φ q) (φ qi) n i := by
  letI : Algebra R (Hecke S (φ q) (φ qi) n) := Algebra.compHom _ φ
  exact Hecke.lift_σ R q qi n _ _ _ _ i

theorem heckeMap_smul (r : R) (x : Hecke R q qi n) :
    heckeMap φ q qi n (r • x) = φ r • heckeMap φ q qi n x := by
  letI : Algebra R (Hecke S (φ q) (φ qi) n) := Algebra.compHom _ φ
  exact map_smul (Hecke.lift R q qi n (A := Hecke S (φ q) (φ qi) n) _ _ _ _) r x

theorem heckeMap_stdElt (w : Perm (Fin (n + 1))) :
    heckeMap φ q qi n (stdElt n w) = stdElt n w := by
  rw [stdElt_eq_prod_word, stdElt_eq_prod_word, map_list_prod, List.map_map]
  congr 2
  funext i
  exact heckeMap_σ φ q qi n i

theorem heckeMap_repr (x : Hecke R q qi n) (w : Perm (Fin (n + 1))) :
    (stdBasisAny (φ q) (φ qi) n).repr (heckeMap φ q qi n x) w
      = φ ((stdBasisAny q qi n).repr x w) := by
  conv_lhs => rw [← (stdBasisAny q qi n).sum_repr x]
  simp only [map_sum, heckeMap_smul, stdBasisAny_apply, heckeMap_stdElt]
  simp only [← stdBasisAny_apply (φ q) (φ qi) n]
  rw [← map_sum, Module.Basis.repr_sum_self]

theorem heckeMap_injective (hφ : Function.Injective φ) :
    Function.Injective (heckeMap φ q qi n) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  apply (stdBasisAny q qi n).repr.injective
  ext w
  apply hφ
  rw [← heckeMap_repr, hx]
  simp

/-- The block word, written in the generators. -/
theorem cocenterWord_eq (μ : Nat.Partition (n + 1)) :
    cocenterWord (q := q) qi n μ
      = blockWord (fun i => if h : i < n then Hecke.σ R q qi n ⟨i, h⟩ else 0) μ.parts.toList :=
  map_blockWord (presEquivHecke q qi n).toAlgHom
    (fun i hi => by rw [dif_pos hi]; exact presEquivHecke_pgen q qi n hi) _
    (by rw [Multiset.sum_toList, μ.parts_sum])

theorem heckeMap_cocenterWord (μ : Nat.Partition (n + 1)) :
    heckeMap φ q qi n (cocenterWord qi n μ) = cocenterWord (φ qi) n μ := by
  have hs : μ.parts.toList.sum ≤ n + 1 := by rw [Multiset.sum_toList, μ.parts_sum]
  rw [cocenterWord_eq, cocenterWord_eq]
  refine map_blockWord (R := ℤ) (heckeMap φ q qi n).toIntAlgHom (fun i hi => ?_) _ hs
  rw [dif_pos hi, dif_pos hi]
  exact heckeMap_σ φ q qi n ⟨i, hi⟩

theorem heckeMap_commutator {x : Hecke R q qi n}
    (hx : x ∈ commutatorSubmodule R (Hecke R q qi n)) :
    heckeMap φ q qi n x ∈ commutatorSubmodule S (Hecke S (φ q) (φ qi) n) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨a, b, rfl⟩ := h
    rw [map_sub, map_mul, map_mul]
    exact Submodule.subset_span ⟨_, _, rfl⟩
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [heckeMap_smul]; exact Submodule.smul_mem _ _ hx

end Map

/-! ## The generic ring -/

open LaurentPolynomial in
/-- `ℤ[t^{±1}] → R`, `t ↦ q`. -/
noncomputable def evalAt {R : Type*} [CommRing R] (u : Rˣ) : LaurentPolynomial ℤ →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) u

/-- The fractions of `ℤ[t^{±1}]`. -/
abbrev GenericField : Type := FractionRing (LaurentPolynomial ℤ)

/-- `t` in the field of fractions. -/
noncomputable def genT : GenericField := algebraMap (LaurentPolynomial ℤ) _ (LaurentPolynomial.T 1)

theorem algebraMap_generic_injective :
    Function.Injective (algebraMap (LaurentPolynomial ℤ) GenericField) :=
  IsFractionRing.injective _ _

theorem T_mul_T_neg : (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) * LaurentPolynomial.T (-1) = 1 := by
  rw [← LaurentPolynomial.T_add]; rfl

theorem genericUnits_genT : GenericUnits genT := by
  refine notRootOfUnity_iff_genericUnits.1 fun m hm h => ?_
  rw [genT, ← map_pow, LaurentPolynomial.T_pow, ← map_one (algebraMap (LaurentPolynomial ℤ) GenericField)] at h
  have h1 := algebraMap_generic_injective h
  have h2 : (LaurentPolynomial.T (↑m * 1) : LaurentPolynomial ℤ) = LaurentPolynomial.T 0 := h1
  have h3 := (AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ))) h2
  omega

/-! ## Trace functions -/

section Trace

variable {R : Type*} [CommRing R] {q : R} (qi : R) (hqi : q * qi = 1) (n : ℕ)

include hqi in
/-- Over a generic ring the trace functions dual to the block words exist. -/
theorem exists_dual_trace_generic (hq : GenericUnits q) (μ : Nat.Partition (n + 1)) :
    ∃ t : Hecke R q qi n →ₗ[R] R, (∀ x y, t (x * y) = t (y * x)) ∧
      ∀ ν, t (cocenterWord qi n ν) = if ν = μ then 1 else 0 := by
  let f : (Nat.Partition (n + 1) → R) →ₗ[R] (Nat.Partition (n + 1) → R) :=
    Fintype.linearCombination R fun ν => deltaQ qi hqi hq n (cocenterWord qi n ν)
  have hs : Function.Surjective f := fun b => by
    obtain ⟨y, rfl⟩ := deltaQ_surjective qi hqi hq n b
    obtain ⟨c, hc⟩ := exists_cocenterWord qi hqi n y
    refine ⟨c, ?_⟩
    rw [← ker_deltaQ qi hqi hq n, LinearMap.mem_ker, map_sub, sub_eq_zero, map_sum] at hc
    rw [hc, Fintype.linearCombination_apply]
    exact sum_congr rfl fun ν _ => (map_smul _ _ _).symm
  let e := LinearEquiv.ofBijective f ⟨OrzechProperty.injective_of_surjective_endomorphism f hs, hs⟩
  refine ⟨(LinearMap.proj μ).comp (e.symm.toLinearMap.comp (deltaQ qi hqi hq n)), fun x y => ?_,
    fun ν => ?_⟩
  · simp only [LinearMap.comp_apply, deltaQ_mul_comm]
  · have h : deltaQ qi hqi hq n (cocenterWord qi n ν) = e (Pi.single ν 1) := by
      change _ = f _
      rw [Fintype.linearCombination_apply_single, one_smul]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
    rw [h, LinearEquiv.symm_apply_apply, LinearMap.proj_apply, Pi.single_apply]
    simp only [eq_comm]

/-- The trace functions exist already over `ℤ[t^{±1}]`. -/
theorem exists_dual_trace_laurent (μ : Nat.Partition (n + 1)) :
    ∃ t : Hecke (LaurentPolynomial ℤ) (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) n →ₗ[LaurentPolynomial ℤ] LaurentPolynomial ℤ,
      (∀ x y, t (x * y) = t (y * x)) ∧
      ∀ ν, t (cocenterWord (LaurentPolynomial.T (-1)) n ν) = if ν = μ then 1 else 0 := by
  set φ := algebraMap (LaurentPolynomial ℤ) GenericField
  have hu : φ (LaurentPolynomial.T 1) * φ (LaurentPolynomial.T (-1)) = 1 := by rw [← map_mul, T_mul_T_neg, map_one]
  obtain ⟨tK, hcyc, hdual⟩ := exists_dual_trace_generic (φ (LaurentPolynomial.T (-1))) hu n genericUnits_genT μ
  choose c hc using fun x => exists_cocenterWord (LaurentPolynomial.T (-1)) T_mul_T_neg n x
  let B := stdBasisAny (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1)) n
  let t := B.constr (LaurentPolynomial ℤ) fun w => c (B w) μ
  have key : ∀ x, φ (t x) = tK (heckeMap φ _ _ n x) := by
    have h1 : ∀ w, φ (t (B w)) = tK (heckeMap φ _ _ n (B w)) := fun w => by
      have h2 := heckeMap_commutator φ _ _ n (hc (B w))
      have h3 := trace_eq_of_sub_mem_commutator tK hcyc (by simpa only [map_sub] using h2)
      rw [h3, map_sum, map_sum, B.constr_basis]
      simp only [heckeMap_smul, heckeMap_cocenterWord, map_smul, hdual, smul_eq_mul, mul_ite,
        mul_one, mul_zero, sum_ite_eq', mem_univ, if_true]
    intro x
    conv_lhs => rw [← B.sum_repr x]
    conv_rhs => rw [← B.sum_repr x]
    simp only [map_sum, map_smul, heckeMap_smul, smul_eq_mul, map_mul, h1]
  refine ⟨t, fun x y => algebraMap_generic_injective ?_, fun ν => algebraMap_generic_injective ?_⟩
  · exact (key _).trans (by rw [map_mul, hcyc, ← map_mul]; exact (key _).symm)
  · refine (key _).trans ?_
    rw [heckeMap_cocenterWord, hdual]
    split_ifs <;> simp

include hqi in
/-- **Trace functions dual to the block words**, over every ring in which `q` is a unit. -/
theorem exists_dual_trace (μ : Nat.Partition (n + 1)) :
    ∃ t : Hecke R q qi n →ₗ[R] R, (∀ x y, t (x * y) = t (y * x)) ∧
      ∀ ν, t (cocenterWord qi n ν) = if ν = μ then 1 else 0 := by
  obtain ⟨tA, hcyc, hdual⟩ := exists_dual_trace_laurent n μ
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  set ψ := evalAt u
  suffices H : ∀ p pi, p = ψ (LaurentPolynomial.T 1) → pi = ψ (LaurentPolynomial.T (-1)) →
      ∃ t : Hecke R p pi n →ₗ[R] R, (∀ x y, t (x * y) = t (y * x)) ∧
        ∀ ν, t (cocenterWord pi n ν) = if ν = μ then 1 else 0 from
    H q qi (by simp [ψ, evalAt, u]) (by simp [ψ, evalAt, u])
  rintro _ _ rfl rfl
  let B := stdBasisAny (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1)) n
  let B' := stdBasisAny (ψ (LaurentPolynomial.T 1)) (ψ (LaurentPolynomial.T (-1))) n
  have hB : ∀ w, B' w = heckeMap ψ _ _ n (B w) := fun w => by
    simp only [B, B', stdBasisAny_apply, heckeMap_stdElt]
  let t := B'.constr R fun w => ψ (tA (B w))
  have key : ∀ x, t (heckeMap ψ _ _ n x) = ψ (tA x) := by
    intro x
    conv_lhs => rw [← B.sum_repr x]
    conv_rhs => rw [← B.sum_repr x]
    simp only [map_sum, map_smul, heckeMap_smul, smul_eq_mul, map_mul, ← hB, t, B'.constr_basis]
  refine ⟨t, fun x y => ?_, fun ν => ?_⟩
  · have h2 : (LinearMap.mul R (Hecke R (ψ (LaurentPolynomial.T 1)) (ψ (LaurentPolynomial.T (-1))) n)).compr₂ t
        = (LinearMap.mul R _).flip.compr₂ t := by
      refine B'.ext fun v => B'.ext fun w => ?_
      simp only [LinearMap.compr₂_apply, LinearMap.flip_apply, LinearMap.mul_apply']
      rw [hB, hB, ← map_mul (heckeMap ψ _ _ n), ← map_mul (heckeMap ψ _ _ n), key, key, hcyc]
    exact LinearMap.congr_fun₂ h2 x y
  · rw [← heckeMap_cocenterWord, key, hdual]
    split_ifs <;> simp

/-! ## The cocentre and the centre -/

include hqi in
/-- **The block words are independent modulo commutators**, over every ring in which `q` is a
unit. -/
theorem cocenterWord_independent (c : Nat.Partition (n + 1) → R)
    (hc : ∑ μ, c μ • cocenterWord qi n μ ∈ commutatorSubmodule R (Hecke R q qi n)) : c = 0 := by
  funext μ
  obtain ⟨t, hcyc, hdual⟩ := exists_dual_trace qi hqi n μ
  have h := trace_eq_of_sub_mem_commutator t hcyc (a := ∑ μ, c μ • cocenterWord qi n μ) (b := 0)
    (by rwa [sub_zero])
  simpa [hdual] using h

/-- Trace functions, as a submodule of the dual. -/
def traceSubmodule : Submodule R (Hecke R q qi n →ₗ[R] R) where
  carrier := {t | ∀ x y, t (x * y) = t (y * x)}
  add_mem' ha hb x y := by simp [ha x y, hb x y]
  zero_mem' x y := rfl
  smul_mem' r t ht x y := by simp [ht x y]

/-- **A trace function is any assignment of values to the block words.** -/
noncomputable def traceEquiv : traceSubmodule (q := q) qi n ≃ₗ[R] (Nat.Partition (n + 1) → R) :=
  LinearEquiv.ofBijective
    { toFun := fun t μ => t.1 (cocenterWord qi n μ)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } (by
    refine ⟨(injective_iff_map_eq_zero _).2 fun t ht => ?_, fun b => ?_⟩
    · exact Subtype.ext (eq_zero_of_cocenterWord qi hqi n t.1 t.2 fun μ => congrFun ht μ)
    · choose t hcyc hdual using exists_dual_trace (q := q) qi hqi n
      refine ⟨∑ μ, b μ • ⟨t μ, hcyc μ⟩, ?_⟩
      funext ν
      simp [hdual])

theorem symTrace_central_cyclic {z : Hecke R q qi n}
    (hz : z ∈ Subalgebra.center R (Hecke R q qi n)) (x y : Hecke R q qi n) :
    (symTrace q qi n ∘ₗ LinearMap.mulLeft R z) (x * y)
      = (symTrace q qi n ∘ₗ LinearMap.mulLeft R z) (y * x) := by
  have h := Subalgebra.mem_center_iff.1 hz y
  simp only [LinearMap.comp_apply, LinearMap.mulLeft_apply]
  rw [← mul_assoc, symTrace_mul_comm, ← mul_assoc, h, mul_assoc]

/-- A central element `z` gives the trace function `x ↦ τ(z x)`, and every trace function is one
of these. -/
noncomputable def centreEquivTrace :
    Subalgebra.toSubmodule (Subalgebra.center R (Hecke R q qi n)) ≃ₗ[R]
      traceSubmodule (q := q) qi n :=
  have hτ : ∀ x : Hecke R q qi n, (∀ y, symTrace q qi n (x * y) = 0) → x = 0 :=
    eq_zero_of_symTrace_mul_eq_zero q qi (by rw [hqi]; exact isUnit_one) n
  LinearEquiv.ofBijective
    { toFun := fun z => ⟨symTrace q qi n ∘ₗ LinearMap.mulLeft R z.1, symTrace_central_cyclic qi n z.2⟩
      map_add' := fun a b => by ext x; simp [add_mul]
      map_smul' := fun r a => by ext x; simp } (by
    refine ⟨(injective_iff_map_eq_zero _).2 fun z hz => ?_, fun t => ?_⟩
    · exact Subtype.ext (hτ z.1 fun y => LinearMap.congr_fun (congrArg Subtype.val hz) y)
    · let B := stdBasisAny q qi n
      let z : Hecke R q qi n := ∑ w, t.1 (stdElt n w⁻¹) • stdElt n w
      have hz : ∀ y, symTrace q qi n (z * y) = t.1 y := by
        have h : (symTrace q qi n).comp (LinearMap.mulLeft R z) = t.1 := by
          refine B.ext fun v => ?_
          simp only [LinearMap.comp_apply, LinearMap.mulLeft_apply, B, stdBasisAny_apply, z,
            Finset.sum_mul, map_sum, smul_mul_assoc, map_smul, symTrace_stdElt_mul_stdElt, hqi,
            one_pow, smul_eq_mul, mul_ite, mul_one, mul_zero]
          rw [sum_eq_single v⁻¹ (fun w _ hw => if_neg fun h => hw (by rw [h, inv_inv]))
            (fun h => absurd (mem_univ _) h), inv_inv, if_pos rfl]
        exact LinearMap.congr_fun h
      refine ⟨⟨z, (Subalgebra.mem_center_iff (R := R)).2 fun x => ?_⟩, Subtype.ext (LinearMap.ext hz)⟩
      refine sub_eq_zero.1 (hτ _ fun y => ?_)
      rw [sub_mul, map_sub, mul_assoc, symTrace_mul_comm, mul_assoc, mul_assoc, hz, hz, t.2,
        sub_self])

/-- **The centre of the Hecke algebra** is free of rank the number of partitions of `n + 1`, over
every ring in which `q` is a unit. -/
noncomputable def centreEquiv :
    Subalgebra.toSubmodule (Subalgebra.center R (Hecke R q qi n)) ≃ₗ[R]
      (Nat.Partition (n + 1) → R) :=
  (centreEquivTrace qi hqi n).trans (traceEquiv qi hqi n)

end Trace

end QOU.SchurWeyl.HeckeSpecialization
