import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Star.BigOperators
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Trace

/-!
# Bialgebras with a Haar functional: orthogonality and fusion

Let `R` be a commutative ring with an involution. A `HaarAlgebra` is a bialgebra over `R` with an involution, a basis of matrix
coefficients of unitary corepresentations, and an invariant linear form `h` with `h(1) = 1`. No positivity is assumed. A compact quantum
group is the case `R = ℂ` with `h(x* x) > 0` for `x ≠ 0`.

* `HaarAlgebra.haar_character`: the characters of the basis are orthonormal for `⟨x, y⟩ = h(x* y)`;
* `HaarAlgebra.character_eq`: the character of a finite corepresentation is a finite combination of them, with coefficients `mult`;
* `HaarAlgebra.exists_mult_eq_natCast`: over a domain these coefficients are natural numbers;
* `HaarAlgebra.finite_haar`: for fixed `b, c` only finitely many members `a` of the basis have a coefficient `x` with `h(b* x c) ≠ 0`.

-- Ref: Woronowicz, Compact matrix pseudogroups (1987); Dijkhuizen–Koornwinder, CQG algebras (1994);
-- [banica1998-quantum-subfactors].
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset TensorProduct Coalgebra

namespace MathlibExt

universe u v w

variable (R : Type*) [CommRing R] [StarRing R] (A : Type u) [Ring A] [StarRing A] [Bialgebra R A] [StarModule R A]

/-- A finite-dimensional corepresentation in matrix form. -/
structure Corep (ι : Type w) [Fintype ι] where
  /-- The matrix of coefficients. -/
  mat : ι → ι → A
  comul_mat : ∀ i j, comul (R := R) (mat i j) = ∑ k, mat i k ⊗ₜ[R] mat k j

/-- A unitary corepresentation. -/
structure UnitaryCorep (ι : Type w) [Fintype ι] [DecidableEq ι] extends Corep R A ι where
  star_mul_mat : ∀ i j, ∑ k, star (mat k i) * mat k j = if i = j then 1 else 0
  mat_mul_star : ∀ i j, ∑ k, mat i k * star (mat j k) = if i = j then 1 else 0

/-- A bialgebra with involution, a basis of coefficients of unitary corepresentations and an invariant linear form. -/
structure HaarAlgebra where
  /-- The irreducible corepresentations, up to equivalence. -/
  Irr : Type v
  [decIrr : DecidableEq Irr]
  /-- The index set of a basis of each. -/
  J : Irr → Type w
  [fintypeJ : ∀ a, Fintype (J a)]
  [decJ : ∀ a, DecidableEq (J a)]
  [nonemptyJ : ∀ a, Nonempty (J a)]
  /-- The irreducible unitary corepresentations. -/
  irr : ∀ a, UnitaryCorep R A (J a)
  /-- Their coefficients are a basis. -/
  basis : Module.Basis (Σ a, J a × J a) R A
  basis_apply : ∀ a i j, basis ⟨a, i, j⟩ = (irr a).mat i j
  /-- The trivial corepresentation. -/
  triv : Irr
  triv_mat : ∀ i j, (irr triv).mat i j = 1
  /-- The comultiplication respects the involution. -/
  comul_star : ∀ (x : A) {ι : Type w} (s : Finset ι) (y z : ι → A),
    comul (R := R) x = ∑ i ∈ s, y i ⊗ₜ[R] z i →
      comul (R := R) (star x) = ∑ i ∈ s, star (y i) ⊗ₜ[R] star (z i)
  /-- The Haar functional. -/
  haar : A →ₗ[R] R
  haar_one : haar 1 = 1
  haar_star : ∀ x, haar (star x) = star (haar x)
  haar_inv : ∀ x, TensorProduct.lid R A (haar.rTensor A (comul x)) = haar x • (1 : A)

variable {R A}

namespace Corep

variable {ι κ : Type w} [Fintype ι] [Fintype κ]

/-- The character. -/
def character (u : Corep R A ι) : A := ∑ i, u.mat i i

/-- The tensor product of two corepresentations. -/
def tensor (u : Corep R A ι) (v : Corep R A κ) : Corep R A (ι × κ) where
  mat p r := u.mat p.1 r.1 * v.mat p.2 r.2
  comul_mat p r := by
    rw [Bialgebra.comul_mul, u.comul_mat, v.comul_mat, sum_mul_sum, ← univ_product_univ, sum_product]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]

theorem character_tensor (u : Corep R A ι) (v : Corep R A κ) :
    (u.tensor v).character = u.character * v.character := by
  rw [character, character, character, sum_mul_sum, ← univ_product_univ, sum_product]; rfl

end Corep

namespace UnitaryCorep

variable {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep R A ι)

theorem counit_mat [FaithfulSMul R A] (i j : ι) :
    counit (R := R) (u.mat i j) = if i = j then 1 else 0 := by
  have h : ∀ l, ∑ k, counit (R := R) (u.mat i k) • u.mat k l = u.mat i l := fun l => by
    have := congrArg (TensorProduct.lid R A) (rTensor_counit_comul (R := R) (u.mat i l))
    rw [u.comul_mat, map_sum, map_sum] at this
    simpa using this
  have h2 : ∑ l, (∑ k, counit (R := R) (u.mat i k) • u.mat k l) * star (u.mat j l) =
      algebraMap R A (counit (R := R) (u.mat i j)) := by
    simp only [sum_mul, smul_mul_assoc]
    rw [sum_comm]
    simp only [← smul_sum, u.mat_mul_star, smul_ite, smul_zero, sum_ite_eq', mem_univ, if_true,
      Algebra.algebraMap_eq_smul_one]
  simp only [h, u.mat_mul_star] at h2
  have hinj : Function.Injective (algebraMap R A) := FaithfulSMul.algebraMap_injective R A
  apply hinj
  rw [← h2]; split_ifs <;> simp

theorem counit_character [FaithfulSMul R A] :
    counit (R := R) u.character = (Fintype.card ι : R) := by
  simp [Corep.character, map_sum, u.counit_mat]

end UnitaryCorep

namespace HaarAlgebra

attribute [instance] decIrr fintypeJ decJ nonemptyJ

variable (G : HaarAlgebra.{u, v, w} R A)

include G in
theorem faithful : FaithfulSMul R A := (faithfulSMul_iff_algebraMap_injective R A).2 fun c d h => by
  have := congrArg G.haar h
  rwa [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, map_smul, map_smul, G.haar_one, smul_eq_mul, smul_eq_mul,
    mul_one, mul_one] at this

include G in
theorem nontrivial [Nontrivial R] : Nontrivial A := by
  haveI := G.faithful
  exact (FaithfulSMul.algebraMap_injective R A).nontrivial

/-- The irreducible character. -/
def chi (a : G.Irr) : A := (G.irr a).character

theorem haar_inv_sum {x : A} {ι : Type*} {s : Finset ι} {y z : ι → A}
    (h : comul (R := R) x = ∑ i ∈ s, y i ⊗ₜ[R] z i) :
    ∑ i ∈ s, G.haar (y i) • z i = G.haar x • (1 : A) := by
  rw [← G.haar_inv, h, map_sum, map_sum]
  simp

include G in
theorem comul_star_mat {ι : Type w} [Fintype ι] (u : Corep R A ι) (i j : ι) :
    comul (R := R) (star (u.mat i j)) = ∑ k, star (u.mat i k) ⊗ₜ[R] star (u.mat k j) :=
  G.comul_star _ _ _ _ (u.comul_mat i j)

/-! ## Coordinates -/

/-- The coordinate at a coefficient. -/
noncomputable def coord (a : G.Irr) (i j : G.J a) : A →ₗ[R] R := G.basis.coord ⟨a, i, j⟩

theorem coord_self (a : G.Irr) (i j k l : G.J a) :
    G.coord a i j ((G.irr a).mat k l) = if k = i ∧ l = j then 1 else 0 := by
  rw [coord, ← G.basis_apply, Module.Basis.coord_apply, Module.Basis.repr_self,
    Finsupp.single_apply]
  refine if_congr ?_ rfl rfl
  simp

theorem coord_ne {a b : G.Irr} (h : b ≠ a) (i j : G.J a) (k l : G.J b) :
    G.coord a i j ((G.irr b).mat k l) = 0 := by
  rw [coord, ← G.basis_apply, Module.Basis.coord_apply, Module.Basis.repr_self,
    Finsupp.single_eq_of_ne]
  exact fun e => h (congrArg Sigma.fst e).symm

/-! ## Orthogonality -/

theorem haar_relation {ι κ : Type w} [Fintype ι] [DecidableEq ι] [Fintype κ]
    (u : UnitaryCorep R A ι) (v : Corep R A κ) (i s : ι) (k l : κ) :
    ∑ r, G.haar (star (u.mat i s) * v.mat k r) • v.mat r l =
      ∑ j, G.haar (star (u.mat i j) * v.mat k l) • u.mat s j := by
  have h : ∀ j, ∑ p : ι × κ, G.haar (star (u.mat i p.1) * v.mat k p.2) •
      (star (u.mat p.1 j) * v.mat p.2 l) = G.haar (star (u.mat i j) * v.mat k l) • (1 : A) :=
    fun j => G.haar_inv_sum (by
      rw [Bialgebra.comul_mul, G.comul_star_mat, v.comul_mat, sum_mul_sum, ← univ_product_univ,
        sum_product]
      simp only [Algebra.TensorProduct.tmul_mul_tmul])
  have h2 : ∑ j, u.mat s j * ∑ p : ι × κ, G.haar (star (u.mat i p.1) * v.mat k p.2) •
      (star (u.mat p.1 j) * v.mat p.2 l) = ∑ j, G.haar (star (u.mat i j) * v.mat k l) • u.mat s j :=
    sum_congr rfl fun j _ => by rw [h j, mul_smul_comm, mul_one]
  rw [← h2]
  simp only [mul_sum, mul_smul_comm, ← mul_assoc]
  rw [sum_comm]
  simp only [← smul_sum, ← sum_mul, u.mat_mul_star]
  rw [← univ_product_univ, sum_product, sum_eq_single_of_mem s (mem_univ s)]
  · simp
  · intro p _ hp
    simp [hp.symm]

theorem haar_mat_ne {a b : G.Irr} (h : a ≠ b) (i s : G.J a) (k r : G.J b) :
    G.haar (star ((G.irr a).mat i s) * (G.irr b).mat k r) = 0 := by
  have := congrArg (G.coord b r r) (G.haar_relation (G.irr a) (G.irr b).toCorep i s k r)
  simp only [map_sum, map_smul, G.coord_self, G.coord_ne h, smul_zero, sum_const_zero] at this
  simpa using this

theorem haar_mat_self (a : G.Irr) (i s k r l : G.J a) :
    G.haar (star ((G.irr a).mat i s) * (G.irr a).mat k r) =
      if s = r then G.haar (star ((G.irr a).mat i l) * (G.irr a).mat k l) else 0 := by
  have := congrArg (G.coord a r l) (G.haar_relation (G.irr a) (G.irr a).toCorep i s k l)
  simp only [map_sum, map_smul, G.coord_self, smul_eq_mul, mul_ite, mul_one, mul_zero,
    and_true] at this
  rw [sum_ite_eq' univ r, if_pos (mem_univ r)] at this
  rw [this]
  split_ifs with h
  · simp [h]
  · simp [h]

/-- The irreducible characters are orthonormal. -/
theorem haar_character (a b : G.Irr) :
    G.haar (star (G.chi a) * G.chi b) = if a = b then 1 else 0 := by
  rw [chi, chi, Corep.character, Corep.character, star_sum, sum_mul_sum]
  simp only [map_sum]
  split_ifs with h
  · subst h
    obtain ⟨l⟩ := G.nonemptyJ a
    have e : ∀ i k, G.haar (star ((G.irr a).mat i i) * (G.irr a).mat k k) =
        if i = k then G.haar (star ((G.irr a).mat i l) * (G.irr a).mat k l) else 0 :=
      fun i k => G.haar_mat_self a i i k k l
    simp only [e, sum_ite_eq, mem_univ, if_true]
    rw [← map_sum, (G.irr a).star_mul_mat, if_pos rfl, G.haar_one]
  · exact sum_eq_zero fun i _ => sum_eq_zero fun k _ => G.haar_mat_ne h i i k k

theorem chi_triv : G.chi G.triv = 1 := by
  obtain ⟨i⟩ := G.nonemptyJ G.triv
  have h := (G.irr G.triv).star_mul_mat i i
  simp only [G.triv_mat, star_one, one_mul, if_true] at h
  rw [chi, Corep.character]
  simpa only [G.triv_mat] using h

/-! ## Decomposition of characters -/

theorem coord_comul (a : G.Irr) (k r s l : G.J a) (x : A) :
    TensorProduct.lid R R (TensorProduct.map (G.coord a k r) (G.coord a s l) (comul x)) =
      if r = s then G.coord a k l x else 0 := by
  have : (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (G.coord a k r) (G.coord a s l) ∘ₗ
      comul = if r = s then G.coord a k l else 0 := by
    refine G.basis.ext ?_
    rintro ⟨b, p, q⟩
    rw [G.basis_apply]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, (G.irr b).comul_mat, map_sum,
      TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul]
    by_cases h : b = a
    · subst h
      simp only [G.coord_self]
      split_ifs with hrs
      · subst hrs
        rw [G.coord_self, sum_eq_single_of_mem r (mem_univ r)]
        · by_cases h1 : p = k <;> by_cases h2 : q = l <;> simp [h1, h2]
        · intro t _ ht; simp [ht]
      · refine sum_eq_zero fun t _ => ?_
        by_cases h1 : t = r
        · subst h1; simp [hrs]
        · simp [h1]
    · simp only [G.coord_ne h, zero_mul, sum_const_zero]
      split_ifs
      · rw [G.coord_ne h]
      · rfl
  have h2 := LinearMap.congr_fun this x
  rw [LinearMap.comp_apply, LinearMap.comp_apply] at h2
  refine h2.trans ?_
  split_ifs <;> rfl

/-- The multiplicity of an irreducible corepresentation in a corepresentation. -/
theorem exists_multiplicity {ι : Type w} [Fintype ι] [DecidableEq ι] (v : Corep R A ι) (a : G.Irr) :
    ∃ (T : Module.End R (ι → R)) (m : R), IsIdempotentElem T ∧ LinearMap.trace R (ι → R) T = m ∧
      ∀ i j, G.coord a i j v.character = if i = j then m else 0 := by
  let E : G.J a → G.J a → Module.End R (ι → R) := fun k l =>
    LinearMap.pi fun i => ∑ j, G.coord a k l (v.mat i j) • LinearMap.proj j
  have hEa : ∀ k l x i, E k l x i = ∑ j, G.coord a k l (v.mat i j) * x j := fun k l x i => by
    simp [E, LinearMap.sum_apply]
  have hE : ∀ k r s l, E k r * E s l = if r = s then E k l else 0 := by
    intro k r s l
    refine LinearMap.ext fun x => funext fun i => ?_
    have h1 : ∀ j, ∑ t, G.coord a k r (v.mat i t) * G.coord a s l (v.mat t j) =
        if r = s then G.coord a k l (v.mat i j) else 0 := fun j => by
      have := G.coord_comul a k r s l (v.mat i j)
      rw [v.comul_mat] at this
      simpa only [map_sum, TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul] using this
    rw [Module.End.mul_apply, hEa]
    simp only [hEa, mul_sum, ← mul_assoc]
    rw [sum_comm]
    simp only [← sum_mul, h1]
    split_ifs
    · rw [hEa]
    · simp
  have htr : ∀ k l, G.coord a k l v.character = LinearMap.trace R (ι → R) (E k l) := fun k l => by
    rw [Corep.character, map_sum, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R ι)]
    refine sum_congr rfl fun i _ => ?_
    change _ = LinearMap.toMatrix (Pi.basisFun R ι) (Pi.basisFun R ι) (E k l) i i
    rw [LinearMap.toMatrix_apply, Pi.basisFun_repr, hEa]
    simp [Pi.single_apply]
  obtain ⟨o⟩ := G.nonemptyJ a
  have hidem : IsIdempotentElem (E o o) := by rw [IsIdempotentElem, hE, if_pos rfl]
  refine ⟨E o o, _, hidem, rfl, fun i j => ?_⟩
  rw [htr]
  split_ifs with h
  · subst h
    have e1 := hE i o o i
    have e2 := hE o i i o
    rw [if_pos rfl] at e1 e2
    rw [← e1, LinearMap.trace_mul_comm, e2]
  · have e1 := hE i i i j
    have e2 := hE i j i i
    rw [if_pos rfl] at e1
    rw [if_neg (Ne.symm h)] at e2
    rw [← e1, LinearMap.trace_mul_comm, e2, map_zero]

/-- The multiplicity `⟨χ_a, χ_v⟩`. -/
noncomputable def mult {ι : Type w} [Fintype ι] [DecidableEq ι] (v : Corep R A ι) (a : G.Irr) : R :=
  (G.exists_multiplicity v a).choose_spec.choose

variable {ι : Type w} [Fintype ι] [DecidableEq ι]

theorem coord_character (v : Corep R A ι) (a : G.Irr) (i j : G.J a) :
    G.coord a i j v.character = if i = j then G.mult v a else 0 :=
  (G.exists_multiplicity v a).choose_spec.choose_spec.2.2 i j

/-- The trace of an idempotent matrix over a domain is a natural number: the rank over the field of fractions. -/
theorem exists_trace_eq_natCast [IsDomain R] {T : Module.End R (ι → R)} (hT : IsIdempotentElem T) :
    ∃ n : ℕ, LinearMap.trace R (ι → R) T = n := by
  have pid : ∀ (K V : Type _) [CommRing K] [IsDomain K] [IsPrincipalIdealRing K] [AddCommGroup V] [Module K V] [Module.Free K V]
      [Module.Finite K V] (S : Module.End K V), IsIdempotentElem S →
      ∃ n : ℕ, LinearMap.trace K V S = n := fun K V _ _ _ _ _ _ _ S hS =>
    haveI : NoZeroSMulDivisors K V := Module.Free.noZeroSMulDivisors K V
    haveI : Module.Free K (LinearMap.range S) := Module.free_of_finite_type_torsion_free'
    haveI : Module.Free K (LinearMap.ker S) := Module.free_of_finite_type_torsion_free'
    ⟨_, (LinearMap.IsIdempotentElem.isProj_range _ hS).trace⟩
  have h : IsIdempotentElem (T.baseChange (FractionRing R)) := by rw [IsIdempotentElem, ← LinearMap.baseChange_mul, hT]
  obtain ⟨n, h2⟩ := pid (FractionRing R) _ _ h
  rw [LinearMap.trace_baseChange, ← map_natCast (algebraMap R (FractionRing R))] at h2
  exact ⟨n, IsFractionRing.injective R (FractionRing R) h2⟩

/-- **Over a domain a multiplicity is a natural number.** -/
theorem exists_mult_eq_natCast [IsDomain R] (v : Corep R A ι) (a : G.Irr) : ∃ n : ℕ, G.mult v a = n := by
  obtain ⟨h1, h2, -⟩ := (G.exists_multiplicity v a).choose_spec.choose_spec
  obtain ⟨n, hn⟩ := exists_trace_eq_natCast h1
  exact ⟨n, h2.symm.trans hn⟩

theorem finite_mult (v : Corep R A ι) : (Function.support (G.mult v)).Finite := by
  refine ((G.basis.repr v.character).support.finite_toSet.image Sigma.fst).subset fun a ha => ?_
  obtain ⟨o⟩ := G.nonemptyJ a
  refine ⟨⟨a, o, o⟩, Finsupp.mem_support_iff.2 ?_, rfl⟩
  change G.coord a o o v.character ≠ 0
  rwa [G.coord_character, if_pos rfl]

/-- The multiplicities as a finitely supported function. -/
noncomputable def multF (v : Corep R A ι) : G.Irr →₀ R := Finsupp.ofSupportFinite _ (G.finite_mult v)

/-- A finite combination of the characters. -/
noncomputable def comb : (G.Irr →₀ R) →ₗ[R] A := Finsupp.linearCombination R G.chi

theorem comb_apply (x : G.Irr →₀ R) : G.comb x = x.sum fun a t => t • G.chi a := rfl

/-- **A character is a combination of the characters of the basis.** -/
theorem character_eq (v : Corep R A ι) : v.character = G.comb (G.multF v) := by
  refine G.basis.repr.injective (Finsupp.ext ?_)
  rintro ⟨a, i, j⟩
  change G.coord a i j v.character = G.coord a i j (G.comb (G.multF v))
  rw [G.coord_character, comb_apply, Finsupp.sum, map_sum]
  have e : ∀ b, G.coord a i j (G.chi b) = if b = a then (if i = j then 1 else 0) else 0 := by
    intro b
    rw [chi, Corep.character, map_sum]
    split_ifs with h h'
    · subst h; subst h'; simp [G.coord_self]
    · subst h
      refine sum_eq_zero fun s _ => ?_
      rw [G.coord_self, if_neg]; rintro ⟨rfl, rfl⟩; exact h' rfl
    · exact sum_eq_zero fun s _ => G.coord_ne h _ _ _ _
  simp only [map_smul, e, smul_eq_mul, mul_ite, mul_one, mul_zero, sum_ite_eq']
  by_cases ha : a ∈ (G.multF v).support
  · simp only [ha, if_true]; rfl
  · have : G.mult v a = 0 := Finsupp.notMem_support_iff.1 ha
    simp [ha, this]

/-! ## Finiteness -/

theorem finite_haar_mat (p q : G.Irr) (s y : G.J p) (z y' : G.J q) :
    {a | ∃ i r, G.haar (star ((G.irr p).mat s y) * (G.irr a).mat i r * (G.irr q).mat z y') ≠ 0}.Finite := by
  let F : Set G.Irr := ⋃ t : G.J p, ⋃ o : G.J q,
    Sigma.fst '' ((G.basis.repr ((G.irr p).mat y t * star ((G.irr q).mat y' o))).support :
      Set (Σ a, G.J a × G.J a))
  have hF : F.Finite := Set.finite_iUnion fun t => Set.finite_iUnion fun o =>
    (Finset.finite_toSet _).image _
  refine hF.subset ?_
  rintro a ⟨i, r, h⟩
  by_contra hn
  have key : ∑ r', G.haar (star ((G.irr p).mat s y) * (G.irr a).mat i r' * (G.irr q).mat z y') •
      (G.irr a).mat r' r = ∑ t, ∑ o, G.haar (star ((G.irr p).mat s t) * (G.irr a).mat i r *
        (G.irr q).mat z o) • ((G.irr p).mat y t * star ((G.irr q).mat y' o)) := by
    have h1 : ∀ t o, ∑ e : (G.J p × G.J a) × G.J q,
        G.haar (star ((G.irr p).mat s e.1.1) * (G.irr a).mat i e.1.2 * (G.irr q).mat z e.2) •
          (star ((G.irr p).mat e.1.1 t) * (G.irr a).mat e.1.2 r * (G.irr q).mat e.2 o) =
        G.haar (star ((G.irr p).mat s t) * (G.irr a).mat i r * (G.irr q).mat z o) • (1 : A) :=
      fun t o => G.haar_inv_sum (by
        rw [Bialgebra.comul_mul, Bialgebra.comul_mul, G.comul_star_mat, (G.irr a).comul_mat,
          (G.irr q).comul_mat, sum_mul_sum, ← univ_product_univ, sum_product, ← univ_product_univ,
          sum_product, sum_mul]
        refine sum_congr rfl fun x _ => ?_
        rw [sum_mul]
        refine sum_congr rfl fun x' _ => ?_
        rw [mul_sum]
        simp only [Algebra.TensorProduct.tmul_mul_tmul])
    have h2 : ∀ t o, G.haar (star ((G.irr p).mat s t) * (G.irr a).mat i r * (G.irr q).mat z o) •
        ((G.irr p).mat y t * star ((G.irr q).mat y' o)) = ∑ e : (G.J p × G.J a) × G.J q,
        G.haar (star ((G.irr p).mat s e.1.1) * (G.irr a).mat i e.1.2 * (G.irr q).mat z e.2) •
          (((G.irr p).mat y t * star ((G.irr p).mat e.1.1 t)) * (G.irr a).mat e.1.2 r *
            ((G.irr q).mat e.2 o * star ((G.irr q).mat y' o))) := by
      intro t o
      have := congrArg (fun x => (G.irr p).mat y t * x * star ((G.irr q).mat y' o)) (h1 t o)
      simp only [mul_smul_comm, smul_mul_assoc, mul_one, mul_sum, sum_mul] at this
      rw [← this]
      exact sum_congr rfl fun e _ => by simp only [mul_assoc]
    simp only [h2]
    have h3 : ∀ e : (G.J p × G.J a) × G.J q, ∑ t, ∑ o,
        G.haar (star ((G.irr p).mat s e.1.1) * (G.irr a).mat i e.1.2 * (G.irr q).mat z e.2) •
          (((G.irr p).mat y t * star ((G.irr p).mat e.1.1 t)) * (G.irr a).mat e.1.2 r *
            ((G.irr q).mat e.2 o * star ((G.irr q).mat y' o))) =
        G.haar (star ((G.irr p).mat s e.1.1) * (G.irr a).mat i e.1.2 * (G.irr q).mat z e.2) •
          ((if y = e.1.1 then 1 else 0) * (G.irr a).mat e.1.2 r * if e.2 = y' then 1 else 0) := by
      intro e
      simp only [← smul_sum, ← mul_sum, ← sum_mul, (G.irr p).mat_mul_star, (G.irr q).mat_mul_star]
    rw [sum_congr rfl fun t _ => sum_comm, sum_comm]
    simp only [h3]
    rw [← univ_product_univ, sum_product, ← univ_product_univ, sum_product,
      sum_eq_single_of_mem y (mem_univ y) fun b _ hb => sum_eq_zero fun x _ => sum_eq_zero fun x' _ => by
        simp [hb.symm]]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_eq_single_of_mem y' (mem_univ y') fun b _ hb => by simp [hb]]
    simp
  have := congrArg (G.coord a r r) key
  simp only [map_sum, map_smul, G.coord_self, smul_eq_mul, and_true, mul_ite, mul_one, mul_zero,
    sum_ite_eq', mem_univ, if_true] at this
  rw [this] at h
  refine h (sum_eq_zero fun t _ => sum_eq_zero fun o _ => ?_)
  have : G.coord a r r ((G.irr p).mat y t * star ((G.irr q).mat y' o)) = 0 := by
    by_contra h'
    exact hn (Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨o, ⟨a, r, r⟩, Finsupp.mem_support_iff.2 h', rfl⟩⟩)
  rw [this, mul_zero]

/-- For fixed `b` and `c`, only finitely many irreducible corepresentations have a coefficient `x`
with `h(b* x c) ≠ 0`. -/
theorem finite_haar (b c : A) : {a | ∃ i r, G.haar (star b * (G.irr a).mat i r * c) ≠ 0}.Finite := by
  have hspan := G.basis.span_eq
  have hb : b ∈ Submodule.span R (Set.range G.basis) := hspan ▸ Submodule.mem_top
  have hc : c ∈ Submodule.span R (Set.range G.basis) := hspan ▸ Submodule.mem_top
  induction hb using Submodule.span_induction with
  | zero => simp
  | smul t x _ ih =>
    refine ih.subset ?_
    rintro a ⟨i, r, h⟩
    refine ⟨i, r, fun h' => h ?_⟩
    rw [star_smul, smul_mul_assoc, smul_mul_assoc, map_smul, h', smul_zero]
  | add x y _ _ ih1 ih2 =>
    refine (ih1.union ih2).subset ?_
    rintro a ⟨i, r, h⟩
    by_contra hn
    simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_exists, not_not] at hn
    exact h (by rw [star_add, add_mul, add_mul, map_add, hn.1, hn.2, add_zero])
  | mem x hx =>
    obtain ⟨⟨p, s, y⟩, rfl⟩ := hx
    induction hc using Submodule.span_induction with
    | zero => simp
    | smul t x _ ih =>
      refine ih.subset ?_
      rintro a ⟨i, r, h⟩
      refine ⟨i, r, fun h' => h ?_⟩
      rw [mul_smul_comm, map_smul, h', smul_zero]
    | add x y _ _ ih1 ih2 =>
      refine (ih1.union ih2).subset ?_
      rintro a ⟨i, r, h⟩
      by_contra hn
      simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_exists, not_not] at hn
      exact h (by rw [mul_add, map_add, hn.1, hn.2, add_zero])
    | mem x hx =>
      obtain ⟨⟨q, z, y'⟩, rfl⟩ := hx
      simp only [G.basis_apply]
      exact G.finite_haar_mat p q s y z y'

end HaarAlgebra

end MathlibExt
