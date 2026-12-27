import QOU.MathlibExt.Plucker.Adapted
import QOU.MathlibExt.Plucker.RatFuncDeriv
import QOU.MathlibExt.Plucker.Extend
import QOU.MathlibExt.FunctionFieldGenus.CoordinateChange
import Mathlib.FieldTheory.IsAlgClosed.Basic

/-!
# `d/dx` at the places of a function field

* `RatFunc.deriv_poly`, `RatFunc.deriv_mem_inftyRing`: `d/dx` keeps `k[x]` and the functions
  regular at `∞`.
* `trivialOn_ord`, `residueIs_ord`, `boundedBelow_ord`: at a prime of a Dedekind domain `R` with
  fraction field `F`, the order is trivial on `k`, its residue field is `k` when `k` is
  algebraically closed and the residue field is finite over `k`, and a derivation that maps a
  ring `A` over which `R` is finite into `R` lowers orders of integral elements by a bounded
  amount.
* `exists_dx`: a function field `F / k(x)` has a `k`-derivation `D` extending `d/dx`.
* `IsDx.trivialOn`, `IsDx.residueIs`, `IsDx.boundedBelow`, `IsDx.exists_ne_zero`: the
  hypotheses of the local lemmas, at every place.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain

namespace RatFunc

variable {k : Type*} [Field k]

theorem deriv_poly (p : k[X]) :
    formalDeriv (algebraMap k[X] (RatFunc k) p) = algebraMap k[X] (RatFunc k) (derivative p) := by
  have e : algebraMap k[X] (RatFunc k) p =
      algebraMap k[X] (RatFunc k) p / algebraMap k[X] (RatFunc k) 1 := by
    rw [map_one, div_one]
  rw [e, deriv_eq _ one_ne_zero, quotDeriv]
  simp

theorem deriv_mem_inftyRing {f : RatFunc k} (hf : f ∈ inftyRing k) : formalDeriv f ∈ inftyRing k := by
  rw [mem_inftyRing] at hf ⊢
  set p := f.num
  set q := f.denom
  have hq : q ≠ 0 := f.denom_ne_zero
  have hdeg : p.natDegree ≤ q.natDegree := by
    by_cases hp : p = 0
    · rw [hp, natDegree_zero]; exact Nat.zero_le _
    have := hf
    rw [eq_div f, intDegree_div_poly hp hq] at this
    omega
  rw [formalDeriv, quotDeriv]
  by_cases hn : derivative p * q - p * derivative q = 0
  · rw [hn, map_zero, zero_div, intDegree_zero]
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero _ hq
  rw [← map_pow, intDegree_div_poly hn hq2, natDegree_pow]
  have h1 : (derivative p * q).natDegree ≤ 2 * q.natDegree :=
    (natDegree_mul_le).trans (by have := natDegree_derivative_le p; omega)
  have h2 : (p * derivative q).natDegree ≤ 2 * q.natDegree :=
    (natDegree_mul_le).trans (by have := natDegree_derivative_le q; omega)
  have := natDegree_sub_le (derivative p * q) (p * derivative q)
  omega

end RatFunc

namespace RiemannRoch

section dedekind

variable {k F R : Type*} [Field k] [Field F] [Algebra k F] [CommRing R] [IsDedekindDomain R]
  [Algebra R F] [IsFractionRing R F] [Algebra k R] [IsScalarTower k R F]

theorem trivialOn_ord (v : HeightOneSpectrum R) : IsNormVal.TrivialOn (ord F v) k := by
  intro c hc
  rw [IsScalarTower.algebraMap_apply k R F]
  apply ord_eq_zero_of_not_mem
  intro hm
  exact v.isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ hm ((isUnit_iff_ne_zero.2 hc).map _))

theorem residueIs_ord [IsAlgClosed k] (v : HeightOneSpectrum R)
    [FiniteDimensional k (R ⧸ v.asIdeal)] : IsNormVal.ResidueIs (ord F v) k := by
  haveI : v.asIdeal.IsPrime := v.isPrime
  haveI : Algebra.IsIntegral k (R ⧸ v.asIdeal) := Algebra.IsIntegral.of_finite k _
  have hsurj : Function.Surjective (algebraMap k (R ⧸ v.asIdeal)) :=
    IsAlgClosed.algebraMap_bijective_of_isIntegral.2
  intro u hu
  by_cases hu0 : u = 0
  · exact ⟨0, Or.inl (by rw [hu0, map_zero, sub_zero])⟩
  obtain ⟨r, a, hr, hra⟩ := exists_frac v hu0 (hu.resolve_left hu0)
  obtain ⟨cr, hcr⟩ := hsurj (Ideal.Quotient.mk _ r)
  obtain ⟨ca, hca⟩ := hsurj (Ideal.Quotient.mk _ a)
  have hcr0 : cr ≠ 0 := by
    rintro rfl
    rw [map_zero, eq_comm, Ideal.Quotient.eq_zero_iff_mem] at hcr
    exact hr hcr
  refine ⟨ca / cr, ?_⟩
  set c := ca / cr
  have hmem : a - r * algebraMap k R c ∈ v.asIdeal := by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_mul, ← hca, ← hcr,
      ← Ideal.Quotient.algebraMap_eq, ← IsScalarTower.algebraMap_apply, ← map_mul,
      ← map_sub]
    simp only [c]
    rw [mul_div_cancel₀ _ hcr0, sub_self, map_zero]
  have hr0 : algebraMap R F r ≠ 0 := by
    rw [ne_eq, map_eq_zero_iff _ (IsFractionRing.injective R F)]
    rintro rfl; exact hr v.asIdeal.zero_mem
  have he : algebraMap R F r * (u - algebraMap k F c) =
      algebraMap R F (a - r * algebraMap k R c) := by
    rw [mul_sub, hra, map_sub, map_mul, ← IsScalarTower.algebraMap_apply]
  by_cases h0 : u - algebraMap k F c = 0
  · exact Or.inl h0
  right
  have hne : a - r * algebraMap k R c ≠ 0 := by
    intro h1
    rw [h1, map_zero] at he
    exact mul_ne_zero hr0 h0 he
  have h1 := one_le_ord_of_mem (K := F) v hne hmem
  rw [← he, ord_mul v hr0 h0, ord_eq_zero_of_not_mem v hr, zero_add] at h1
  exact h1

/-- `y = 0` or `c ≤ ord y`: a fractional ideal. -/
def Ge (v : HeightOneSpectrum R) (c : ℤ) (y : F) : Prop := y = 0 ∨ c ≤ ord F v y

theorem Ge.add {v : HeightOneSpectrum R} {c : ℤ} {x y : F} (hx : Ge v c x) (hy : Ge v c y) :
    Ge v c (x + y) := by
  by_cases hx0 : x = 0
  · rw [hx0, zero_add]; exact hy
  by_cases hy0 : y = 0
  · rw [hy0, add_zero]; exact hx
  by_cases hxy : x + y = 0
  · exact Or.inl hxy
  have := min_le_ord_add v hx0 hy0 hxy
  have h1 := hx.resolve_left hx0
  have h2 := hy.resolve_left hy0
  exact Or.inr (by omega)

theorem Ge.neg {v : HeightOneSpectrum R} {c : ℤ} {x : F} (hx : Ge v c x) : Ge v c (-x) := by
  rcases hx with h | h
  · left; rw [h, neg_zero]
  · right; rw [ord_neg]; exact h

theorem Ge.mul {v : HeightOneSpectrum R} {c d : ℤ} {x y : F} (hx : Ge v c x) (hy : Ge v d y) :
    Ge v (c + d) (x * y) := by
  by_cases hx0 : x = 0
  · left; rw [hx0, zero_mul]
  by_cases hy0 : y = 0
  · left; rw [hy0, mul_zero]
  right
  rw [ord_mul v hx0 hy0]
  have h1 := hx.resolve_left hx0
  have h2 := hy.resolve_left hy0
  omega

theorem Ge.mono {v : HeightOneSpectrum R} {c d : ℤ} {x : F} (hx : Ge v c x) (h : d ≤ c) :
    Ge v d x := by
  rcases hx with h0 | h0
  · exact Or.inl h0
  · exact Or.inr (h.trans h0)

theorem ge_algebraMap (v : HeightOneSpectrum R) (r : R) : Ge v 0 (algebraMap R F r) := by
  by_cases hr : algebraMap R F r = 0
  · exact Or.inl hr
  · exact Or.inr (ord_algebraMap_nonneg v r)

/-- **A derivation lowers orders by a bounded amount.** -/
theorem boundedBelow_ord {A : Type*} [CommRing A] [Algebra A R] [Algebra A F]
    [IsScalarTower A R F] [Module.Finite A R] (D : Derivation k F F)
    (hD : ∀ a : A, ∃ r : R, D (algebraMap A F a) = algebraMap R F r) (v : HeightOneSpectrum R) :
    IsNormVal.BoundedBelow (ord F v) D := by
  obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := A) (M := R)
  set B : ℤ := ∑ b ∈ s, |ord F v (D (algebraMap R F b))|
  have hB0 : 0 ≤ B := Finset.sum_nonneg fun b _ => abs_nonneg _
  have hR : ∀ z : R, Ge v (-B) (D (algebraMap R F z)) := by
    intro z
    have hz : z ∈ Submodule.span A (s : Set R) := by rw [hs]; trivial
    induction hz using Submodule.span_induction with
    | mem b hb =>
      by_cases h0 : D (algebraMap R F b) = 0
      · exact Or.inl h0
      right
      have := Finset.single_le_sum (f := fun b => |ord F v (D (algebraMap R F b))|)
        (fun b _ => abs_nonneg _) hb
      have := neg_abs_le (ord F v (D (algebraMap R F b)))
      (try simp only at *)
      omega
    | zero => left; rw [map_zero, map_zero]
    | add x y _ _ hx hy => rw [map_add, map_add]; exact hx.add hy
    | smul a z _ hz =>
      rw [Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply, D.leibniz, smul_eq_mul,
        smul_eq_mul]
      obtain ⟨r, hr⟩ := hD a
      refine Ge.add ?_ ?_
      · have h1 : Ge v 0 (algebraMap A F a) := by
          rw [IsScalarTower.algebraMap_apply A R F]; exact ge_algebraMap v _
        simpa using h1.mul hz
      · rw [hr]
        exact ((ge_algebraMap v z).mul (ge_algebraMap v r)).mono (by omega)
  refine ⟨B, fun w hw => ?_⟩
  by_cases hw0 : w = 0
  · left; rw [hw0, map_zero]
  obtain ⟨r, a, hr, hra⟩ := exists_frac v hw0 (hw.resolve_left hw0)
  have hr0 : algebraMap R F r ≠ 0 := by
    rw [ne_eq, map_eq_zero_iff _ (IsFractionRing.injective R F)]
    rintro rfl; exact hr v.asIdeal.zero_mem
  have he : D w = (algebraMap R F r)⁻¹ * (D (algebraMap R F a) + -(w * D (algebraMap R F r))) := by
    have := congrArg D hra
    rw [D.leibniz, smul_eq_mul, smul_eq_mul] at this
    first
      | linear_combination -((algebraMap R F) r)⁻¹ * this - D w * mul_inv_cancel₀ hr0
      | linear_combination ((algebraMap R F) r)⁻¹ * this - D w * mul_inv_cancel₀ hr0
  have hinv : Ge v 0 (algebraMap R F r)⁻¹ := by
    right
    rw [(isNormVal_ord (K := F) v).inv hr0, ord_eq_zero_of_not_mem v hr, neg_zero]
  have hwge : Ge v 0 w := Or.inr (hw.resolve_left hw0)
  have h2 : Ge v (-B) (-(w * D (algebraMap R F r))) := by
    have := (hwge.mul (hR r)).neg; rwa [zero_add] at this
  have := hinv.mul ((hR a).add h2)
  rw [zero_add] at this
  rw [he]
  exact this

end dedekind

theorem finrank_residue_eq_one {k R : Type*} [Field k] [CommRing R] [Algebra k R] [IsAlgClosed k]
    (v : HeightOneSpectrum R) [FiniteDimensional k (R ⧸ v.asIdeal)] :
    Module.finrank k (R ⧸ v.asIdeal) = 1 := by
  haveI : v.asIdeal.IsPrime := v.isPrime
  haveI : Algebra.IsIntegral k (R ⧸ v.asIdeal) := Algebra.IsIntegral.of_finite k _
  have hb := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := k) (K := R ⧸ v.asIdeal)
  rw [← (AlgEquiv.ofBijective (Algebra.ofId k (R ⧸ v.asIdeal)) hb).toLinearEquiv.finrank_eq,
    Module.finrank_self]

section functionField

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `D` extends `d/dx`. -/
def IsDx (D : Derivation k F F) : Prop :=
  ∀ f : RatFunc k, D (algebraMap (RatFunc k) F f) = algebraMap (RatFunc k) F (RatFunc.formalDeriv f)

variable (k F) in
/-- **`d/dx` extends to `F`.** -/
theorem exists_dx : ∃ D : Derivation k F F, IsDx D := by
  obtain ⟨D, hD⟩ := exists_derivation_extend (k := k) (F := F) (RatFunc.derivation k)
  exact ⟨D, fun f => (hD f).trans (by rw [RatFunc.derivation_apply])⟩

variable {D : Derivation k F F} (hD : IsDx D)
include hD

theorem IsDx.poly (p : k[X]) : D (algebraMap k[X] F p) = algebraMap k[X] F (derivative p) := by
  rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, hD, RatFunc.deriv_poly,
    ← IsScalarTower.algebraMap_apply]

theorem IsDx.x : D (algebraMap k[X] F X) = 1 := by
  rw [hD.poly, derivative_X, map_one]

theorem IsDx.exists_ne_zero : ∃ y, D y ≠ 0 := ⟨_, by rw [hD.x]; exact one_ne_zero⟩

theorem IsDx.boundedBelow (p : Place (chart₁ k F) (chart₂ k F)) :
    IsNormVal.BoundedBelow (pord p) D := by
  rcases p with v | v
  · refine boundedBelow_ord (A := k[X]) D (fun a => ⟨algebraMap k[X] (chart₁ k F) (derivative a), ?_⟩) v
    rw [hD.poly, ← IsScalarTower.algebraMap_apply]
  · refine boundedBelow_ord (A := RatFunc.inftyRing k) D (fun a =>
      ⟨algebraMap (RatFunc.inftyRing k) (chart₂ k F)
        ⟨RatFunc.formalDeriv (a : RatFunc k), RatFunc.deriv_mem_inftyRing a.2⟩, ?_⟩) v
    rw [← IsScalarTower.algebraMap_apply,
      IsScalarTower.algebraMap_apply (RatFunc.inftyRing k) (RatFunc k) F, hD,
      IsScalarTower.algebraMap_apply (RatFunc.inftyRing k) (RatFunc k) F]
    rfl

omit hD in
theorem trivialOn_pord (p : Place (chart₁ k F) (chart₂ k F)) : IsNormVal.TrivialOn (pord p) k := by
  rcases p with v | v
  · exact trivialOn_ord v
  · exact trivialOn_ord v

omit hD in
theorem residueIs_pord [IsAlgClosed k] (p : Place (chart₁ k F) (chart₂ k F)) :
    IsNormVal.ResidueIs (pord p) k := by
  rcases p with v | v
  · exact residueIs_ord v
  · exact residueIs_ord v

omit hD in
theorem Plucker.placeDeg_eq_one [IsAlgClosed k] (p : Place (chart₁ k F) (chart₂ k F)) :
    placeDeg k (chart₁ k F) (chart₂ k F) p = 1 := by
  rcases p with v | v
  · exact finrank_residue_eq_one v
  · exact finrank_residue_eq_one v

omit hD in
theorem closed_of_isAlgClosed' [IsAlgClosed k] :
    ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := fun f hf =>
  minpoly.mem_range_of_degree_eq_one k f
    (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible hf.isIntegral))

variable [IsAlgClosed k] (p : Place (chart₁ k F) (chart₂ k F)) {π : F} (hπ : pord p π = 1)
include hπ

theorem unif_ne_zero : π ≠ 0 := by
  rintro rfl
  have h0 : pord p (0 : F) = 0 := by
    rcases p with v | v <;> simp [pord, ord, FractionalIdeal.spanSingleton_zero,
      FractionalIdeal.count_zero]
  rw [h0] at hπ; exact zero_ne_one hπ

/-- **`dπ/dx ≠ 0`.** -/
theorem IsDx.deriv_unif_ne_zero : D π ≠ 0 :=
  (isNormVal_pord p).deriv_unif_ne_zero hπ (unif_ne_zero hD p hπ) (residueIs_pord p)
    (hD.boundedBelow p) hD.exists_ne_zero

/-- **The order of a derivative at a place.** -/
theorem IsDx.ord_deriv [CharZero k] {t : F} (ht : t ≠ 0) (hne : pord p t ≠ 0) :
    D t ≠ 0 ∧ pord p (D t) = pord p t - 1 + pord p (D π) :=
  (isNormVal_pord p).ord_deriv hπ (unif_ne_zero hD p hπ) (trivialOn_pord p) (residueIs_pord p)
    (hD.boundedBelow p) hD.exists_ne_zero ht hne

end functionField

end RiemannRoch
