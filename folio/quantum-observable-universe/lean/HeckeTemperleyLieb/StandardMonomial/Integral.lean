import HeckeTemperleyLieb.StandardMonomial.Spanning
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Ideal.Quotient.Basic

/-!
# The standard products of minors over the integers

Let `b` be the generic upper triangular frame, whose entries are independent variables. Over `ℤ` the
product of minors of every sequence of sets with sizes `ks`, taken at `b e_{w 0}, …, b e_{w n}`, is a
unique integral combination of the products that are standard below `w` (`integral_expansion`), and the
coefficient vectors of the standard products span `ℤ ^ B_w` (`span_coeff_eq_top`), because the standard
products stay independent modulo every prime.
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure MvPolynomial

variable {n : ℕ}

section Map

variable {K L : Type*} [CommRing K] [CommRing L] {ι : Type*} [LinearOrder ι]

theorem flagMinor_map (φ : K →+* L) {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) :
    φ (flagMinor r g) = flagMinor r fun j x => φ (g j x) := by
  rw [flagMinor_eq_sum, flagMinor_eq_sum, map_sum]
  exact Finset.sum_congr rfl fun σ _ => by rw [map_zsmul, map_prod]

theorem seqMinor_map (φ : K →+* L) (T : List (Finset ι)) (g : ℕ → ι → K) :
    φ (seqMinor T g) = seqMinor T fun j x => φ (g j x) := by
  rw [seqMinor, seqMinor, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun C _ => flagMinor_map φ _ g

end Map

/-- The generic upper triangular frame. -/
noncomputable def generic (R : Type*) [CommRing R] (y x : Fin (n + 1)) :
    MvPolynomial (Fin (n + 1) × Fin (n + 1)) R := if x ≤ y then X (y, x) else 0

/-- The product of minors of `T` at the generic point of the cell of `w`. -/
noncomputable def minorPoly (R : Type*) [CommRing R] (w : Perm (Fin (n + 1))) (T : List (Finset (Fin (n + 1)))) :
    MvPolynomial (Fin (n + 1) × Fin (n + 1)) R := seqMinor T (point (generic R) w)

theorem map_minorPoly {R S : Type*} [CommRing R] [CommRing S]
    (φ : MvPolynomial (Fin (n + 1) × Fin (n + 1)) R →+* S) (w : Perm (Fin (n + 1)))
    (T : List (Finset (Fin (n + 1)))) :
    φ (minorPoly R w T) =
      seqMinor T (point (fun y x => if x ≤ y then φ (X (y, x)) else 0) w) := by
  rw [minorPoly, seqMinor_map]
  congr 1
  funext j x
  unfold point
  split_ifs
  · rw [generic, apply_ite φ, map_zero]
  · exact map_zero φ

theorem minorPoly_map (R : Type*) [CommRing R] (w : Perm (Fin (n + 1)))
    (T : List (Finset (Fin (n + 1)))) :
    MvPolynomial.map (Int.castRingHom R) (minorPoly ℤ w T) = minorPoly R w T := by
  rw [map_minorPoly, minorPoly]
  simp only [map_X]
  rfl

theorem coeff_minorPoly (R : Type*) [CommRing R] (w : Perm (Fin (n + 1)))
    (T : List (Finset (Fin (n + 1)))) (m : Fin (n + 1) × Fin (n + 1) →₀ ℕ) :
    (minorPoly R w T).coeff m = (((minorPoly ℤ w T).coeff m : ℤ) : R) := by
  rw [← minorPoly_map, coeff_map]; rfl

theorem eval_minorPoly {K : Type*} [CommRing K] {b : Fin (n + 1) → Fin (n + 1) → K}
    (hb : ∀ y x, y < x → b y x = 0) (w : Perm (Fin (n + 1))) (T : List (Finset (Fin (n + 1)))) :
    eval (fun p => b p.1 p.2) (minorPoly K w T) = seqMinor T (point b w) := by
  rw [map_minorPoly]
  congr 2
  funext y x
  split_ifs with h
  · exact eval_X _
  · exact (hb y x (not_le.1 h)).symm

section Domain

variable {K : Type*} [CommRing K] [IsDomain K] [Infinite K]

/-- A combination of products of minors is zero at the generic point if and only if it vanishes on the
cell. -/
theorem vanish_iff {α : Type*} (S : Finset α) (U : α → List (Finset (Fin (n + 1)))) (c : α → K)
    (w : Perm (Fin (n + 1))) : Vanish (fun g => ∑ T ∈ S, c T * seqMinor (U T) g) w ↔
      ∑ T ∈ S, C (c T) * minorPoly K w (U T) = 0 := by
  have hev : ∀ b : Fin (n + 1) → Fin (n + 1) → K, (∀ y x, y < x → b y x = 0) →
      eval (fun p => b p.1 p.2) (∑ T ∈ S, C (c T) * minorPoly K w (U T)) =
        ∑ T ∈ S, c T * seqMinor (U T) (point b w) := fun b hb => by
    rw [map_sum]
    exact Finset.sum_congr rfl fun T _ => by rw [map_mul, eval_C, eval_minorPoly hb]
  constructor
  · intro h
    have h1 : (∑ T ∈ S, C (c T) * minorPoly K w (U T)) * ∏ y : Fin (n + 1), X (y, y) = 0 := by
      refine MvPolynomial.funext fun a => ?_
      rw [map_mul, map_zero, map_prod]
      by_cases ha : ∀ y, a (y, y) ≠ 0
      · let b : Fin (n + 1) → Fin (n + 1) → K := fun y x => if x ≤ y then a (y, x) else 0
        have hb : Upper b := ⟨fun y x h => if_neg (not_le.2 h), fun y => by simp [b, ha]⟩
        have h2 : eval a (∑ T ∈ S, C (c T) * minorPoly K w (U T)) = 0 := by
          rw [← h b hb, map_sum]
          refine Finset.sum_congr rfl fun T _ => ?_
          rw [map_mul, eval_C, map_minorPoly]
          simp only [eval_X]
          rfl
        rw [h2, zero_mul]
      · push_neg at ha
        obtain ⟨y, hy⟩ := ha
        rw [Finset.prod_eq_zero (Finset.mem_univ y) (by rw [eval_X, hy]), mul_zero]
    exact (mul_eq_zero.1 h1).resolve_right (Finset.prod_ne_zero_iff.2 fun y _ => X_ne_zero _)
  · intro h b hb
    have := hev b hb.zero
    rw [h, map_zero] at this
    exact this.symm

end Domain

/-- **The coefficient vectors of the standard products span `ℤ ^ B_w`.** -/
theorem span_coeff_eq_top {ks : List ℕ} (hk : ∀ k ∈ ks, k ≤ n + 1) (w : Perm (Fin (n + 1))) :
    Submodule.span ℤ (Set.range fun (m : Fin (n + 1) × Fin (n + 1) →₀ ℕ) (S : std w ks) =>
      (minorPoly ℤ w S.1).coeff m) = ⊤ := by
  by_contra hne
  obtain ⟨P, hP, hle⟩ := (eq_top_or_exists_le_coatom _).resolve_left hne
  haveI := isSimpleModule_iff_isCoatom.2 hP
  obtain ⟨I, hI, ⟨e⟩⟩ := isSimpleModule_iff_quot_maximal.1 this
  haveI := hI.isPrime
  haveI : IsDomain (ℤ ⧸ I) := Ideal.Quotient.isDomain I
  let φ : (std w ks → ℤ) →ₗ[ℤ] ℤ ⧸ I := e.toLinearMap ∘ₗ P.mkQ
  have hφ : ∀ v, φ v = ∑ S, (v S : ℤ ⧸ I) * φ (Pi.single S 1) := fun v => by
    conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
    refine Finset.sum_congr rfl fun S _ => ?_
    rw [← mul_one (v S), ← smul_eq_mul, Pi.single_smul, map_smul, zsmul_eq_mul, smul_eq_mul, mul_one]
  let c : List (Finset (Fin (n + 1))) → Polynomial (ℤ ⧸ I) := fun S =>
    if h : S ∈ std w ks then .C (φ (Pi.single ⟨S, h⟩ 1)) else 0
  have hc : ∀ S ∈ std w ks, c S = 0 := by
    refine std_independent hk {w} _ (fun S hS => ⟨w, rfl, mem_std.1 hS⟩) c ?_
    intro w' hw'
    rw [show w' = w from hw']
    rw [vanish_iff (U := fun T => T)]
    refine MvPolynomial.ext _ _ fun m => ?_
    rw [coeff_sum, MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply, ← Finset.sum_coe_sort]
    have h1 := hφ fun S : std w ks => (minorPoly ℤ w S.1).coeff m
    have h2 : φ (fun S : std w ks => (minorPoly ℤ w S.1).coeff m) = 0 := by
      have : P.mkQ (fun S : std w ks => (minorPoly ℤ w S.1).coeff m) = 0 := by
        rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
        exact hle (Submodule.subset_span ⟨m, rfl⟩)
      show e _ = 0
      rw [this, map_zero]
    rw [h2] at h1
    have h3 := congrArg (Polynomial.C : (ℤ ⧸ I) →+* Polynomial (ℤ ⧸ I)) h1
    rw [map_zero, map_sum] at h3
    refine Eq.trans ?_ h3.symm
    refine Finset.sum_congr rfl fun S _ => ?_
    rw [coeff_C_mul, coeff_minorPoly]
    simp only [c, dif_pos S.2]
    rw [map_mul, mul_comm]
    simp
  have hzero : ∀ v, φ v = 0 := fun v => by
    rw [hφ]
    refine Finset.sum_eq_zero fun S _ => ?_
    have := hc S.1 S.2
    simp only [c, dif_pos S.2, Polynomial.C_eq_zero] at this
    rw [this, mul_zero]
  obtain ⟨v, hv⟩ := (e.surjective.comp P.mkQ_surjective) 1
  exact one_ne_zero (hv.symm.trans (hzero v))

/-- **Integral expansion.** There are integers `a T S`, given by finitely many coefficients, such that
over `ℤ` every product of minors at the generic point of the cell of `w` is `∑_{S ∈ B_w} a T S · S`, and
`a T S` is the Kronecker symbol for `T ∈ B_w`. -/
theorem integral_expansion {ks : List ℕ} (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1) (w : Perm (Fin (n + 1))) :
    ∃ N : std w ks → (Fin (n + 1) × Fin (n + 1) →₀ ℕ) →₀ ℤ,
      (∀ S S' : std w ks, (N S).sum (fun m z => z * (minorPoly ℤ w S'.1).coeff m) =
        if S = S' then 1 else 0) ∧
      ∀ T : List (Finset (Fin (n + 1))), HasShape ks T →
        minorPoly ℤ w T = ∑ S : std w ks,
          C ((N S).sum fun m z => z * (minorPoly ℤ w T).coeff m) * minorPoly ℤ w S.1 := by
  have hk' : ∀ k ∈ ks, k ≤ n + 1 := fun k h => (hk k h).2
  have h1 : ∀ S : std w ks, ∃ N : (Fin (n + 1) × Fin (n + 1) →₀ ℕ) →₀ ℤ, ∀ S' : std w ks,
      N.sum (fun m z => z * (minorPoly ℤ w S'.1).coeff m) = if S = S' then 1 else 0 := fun S => by
    have h2 : (Pi.single S 1 : std w ks → ℤ) ∈ Submodule.span ℤ (Set.range
        fun (m : Fin (n + 1) × Fin (n + 1) →₀ ℕ) (S : std w ks) => (minorPoly ℤ w S.1).coeff m) := by
      rw [span_coeff_eq_top hk' w]; trivial
    obtain ⟨N, hN⟩ := Finsupp.mem_span_range_iff_exists_finsupp.1 h2
    refine ⟨N, fun S' => ?_⟩
    have := congrFun hN S'
    rw [Finsupp.sum, Finset.sum_apply] at this
    rw [Finsupp.sum]
    refine Eq.trans ?_ (this.trans ?_)
    · rfl
    · rw [Pi.single_apply]; simp only [eq_comm]
  choose N hN using h1
  refine ⟨N, hN, fun T hT => ?_⟩
  obtain ⟨m0, hm0, c, hc⟩ := good_cell (K := ℤ) hk w hT
  -- the relation at the generic point
  have hrel : C m0 * minorPoly ℤ w T = ∑ S : std w ks, C (c S.1) * minorPoly ℤ w S.1 := by
    have h2 := (vanish_iff (K := ℤ) (Finset.univ : Finset (Option (std w ks)))
      (fun j => j.elim T Subtype.val) (fun j => j.elim m0 fun S => -c S.1) w).1 fun b hb => by
        rw [← hc b hb]
        simp only [Fintype.sum_option, Option.elim, neg_mul, Finset.sum_neg_distrib]
        rw [Finset.sum_coe_sort (std w ks) fun U => c U * seqMinor U (point b w), sub_eq_add_neg]
    simp only [Fintype.sum_option, Option.elim, C_neg, neg_mul, Finset.sum_neg_distrib] at h2
    exact add_neg_eq_zero.1 h2
  let lam : std w ks → MvPolynomial (Fin (n + 1) × Fin (n + 1)) ℤ →ₗ[ℤ] ℤ := fun S =>
    { toFun := fun P => (N S).sum fun m z => z * P.coeff m
      map_add' := fun P Q => by
        simp only [Finsupp.sum, MvPolynomial.coeff_add, mul_add, Finset.sum_add_distrib]
      map_smul' := fun z P => by
        simp only [Finsupp.sum, coeff_smul, smul_eq_mul, Finset.mul_sum, RingHom.id_apply]
        exact Finset.sum_congr rfl fun m _ => by ring }
  have hlam : ∀ S, m0 * lam S (minorPoly ℤ w T) = c S.1 := fun S => by
    have h2 := congrArg (lam S) hrel
    simp only [← smul_eq_C_mul] at h2
    rw [map_smul, map_sum, smul_eq_mul] at h2
    rw [h2, Finset.sum_eq_single S]
    · rw [map_smul, smul_eq_mul, show lam S (minorPoly ℤ w S.1) = 1 from (hN S S).trans (if_pos rfl),
        mul_one]
    · intro S' _ hne
      rw [map_smul, smul_eq_mul, show lam S (minorPoly ℤ w S'.1) = 0 from
        (hN S S').trans (if_neg hne.symm), mul_zero]
    · simp
  have hC : (C m0 : MvPolynomial (Fin (n + 1) × Fin (n + 1)) ℤ) ≠ 0 := by simpa using hm0
  refine mul_left_cancel₀ hC ?_
  rw [hrel, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [← hlam S, C_mul, mul_assoc]
  rfl

end StandardMonomial
