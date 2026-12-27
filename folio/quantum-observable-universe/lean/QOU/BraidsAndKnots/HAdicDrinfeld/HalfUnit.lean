import QOU.BraidsAndKnots.AssociatorLaws.StrandWordsCap
import QOU.BraidsAndKnots.RationalAssociator.ExpHalfTrunc
import BraidKnotOctonion.BMWVectorType
import BraidKnotOctonion.TruncatedPolynomials

/-!
# The deformation parameter of Drinfeld's braids, in a commutative ring

The ring facts behind the comparison of Drinfeld's braids with Jimbo's, split out of the files on
Jimbo's tensor powers (bean `qou-dkt3`); none of them uses a module.

* `expUnit` is a homomorphism from `(k, +)` to `kˣ` (`expUnit_add`), and `s = E(c/2)` squares to
  `q = E(c)` (`halfUnit_sq`), with `s ≡ 1` modulo `c` (`halfUnit_near`) and the twist of Jimbo's
  `R`-matrix in terms of `E` (`twist_eq`).
* Modulo `c` the associator words are not deformed (`deformedAt_sub_mem`, `crossingWord_sub_mem`),
  and `Φ(c y, 0) = Φ(0, c y) = 1` (`eval_axis`).
* `q − q⁻¹` is a unit times `h` in `ℚ[h]/(h^m)` (`exists_unit_z`), and the half exponential has a
  linear term (`expHalfTrunc_linear`).

Base ring (§7c): a commutative `ℚ`-algebra `k`.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor

universe u

section Unit

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N M : ℕ} {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0)

lemma expUnit_add (x y : k) :
    expUnit hE hΦ hc (x + y) = expUnit hE hΦ hc x * expUnit hE hΦ hc y := Units.ext <| by
  change eval (c * (x + y)) 0 E = eval (c * x) 0 E * eval (c * y) 0 E
  rw [mul_add]
  exact formal_add hΦ (multiples_wordsVanish hc) ⟨x, rfl⟩ ⟨y, rfl⟩ (Commute.all _ _)

lemma expUnit_zero : expUnit hE hΦ hc 0 = 1 := by
  have h := expUnit_add hE hΦ hc 0 0
  rw [add_zero] at h
  exact (mul_eq_left.mp h.symm)

lemma expUnit_neg (x : k) : expUnit hE hΦ hc (-x) = (expUnit hE hΦ hc x)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← expUnit_add, neg_add_cancel, expUnit_zero])

lemma expUnit_nat (n : ℕ) (x : k) : expUnit hE hΦ hc (n * x) = expUnit hE hΦ hc x ^ n := by
  induction n with
  | zero => rw [Nat.cast_zero, zero_mul, expUnit_zero, pow_zero]
  | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, expUnit_add, ih, pow_succ]

/-- `s = E(c/2)`. -/
noncomputable def halfUnit : kˣ := expUnit hE hΦ hc (algebraMap ℚ k (1 / 2))

lemma halfUnit_sq : halfUnit hE hΦ hc ^ 2 = expUnit hE hΦ hc 1 := by
  rw [halfUnit, ← expUnit_nat, Nat.cast_ofNat, ← map_ofNat (algebraMap ℚ k) 2, ← map_mul]
  norm_num

lemma halfUnit_sq_val : ((halfUnit hE hΦ hc ^ 2 : kˣ) : k) = eval c 0 E := by
  rw [halfUnit_sq]; exact congrArg (fun x => eval x 0 E) (mul_one c)

lemma halfUnit_sq_inv : (((halfUnit hE hΦ hc ^ 2)⁻¹ : kˣ) : k) = eval (-c) 0 E := by
  rw [halfUnit_sq]; exact congrArg (fun x => eval (-x) 0 E) (mul_one c)

/-- `s ≡ 1` modulo `c`. -/
lemma halfUnit_near : ∃ y, ((halfUnit hE hΦ hc : kˣ) : k) - 1 = c * y := by
  obtain ⟨y, hy⟩ := eval_sub_one_mem (K := k) (h := c) hE
    (x := c * algebraMap ℚ k (1 / 2)) ⟨_, rfl⟩
  exact ⟨y, hy⟩

theorem twist_eq (t : VecType) :
    ((t.twist N (halfUnit hE hΦ hc) : kˣ) : k) =
      algebraMap ℚ k t.sign * eval (c * algebraMap ℚ k (t.sign - N)) 0 E := by
  have h (x : k) : ((expUnit hE hΦ hc x : kˣ) : k) = eval (c * x) 0 E := rfl
  have e : expUnit hE hΦ hc 1 = expUnit hE hΦ hc 1 := rfl
  cases t
  · rw [VecType.twist, halfUnit_sq, ← expUnit_neg, ← expUnit_nat, ← expUnit_add, h, VecType.sign]
    rw [Int.cast_one, map_one, one_mul, map_sub, map_one, map_natCast]
    ring_nf
  · rw [VecType.twist, halfUnit_sq, ← expUnit_neg, ← expUnit_nat, neg_mul, ← expUnit_add,
      Units.val_neg, h, VecType.sign]
    rw [Int.cast_neg, Int.cast_one, map_neg, map_one, map_sub, map_neg, map_one, map_natCast]
    ring_nf

end Unit

section Near

variable {k : Type*} [CommRing k] [Algebra ℚ k] {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : FreeAlgebra.algebraMapInv Φ = 1) (s : ℚ)

omit [Algebra ℚ k] in
include hΦ in
/-- Modulo `c` a word is not deformed. -/
theorem deformedAt_sub_mem {R : Type*} [Ring R] [Algebra k R] [Algebra ℚ R] (n : ℕ)
    (x b e : Fin n → R) (i : Fin n) :
    deformedAt Φ s (c • 1) n x b e i - x i ∈ multiples R c := by
  let π : R →ₐ[ℚ] R ⧸ multiples R c := (Ideal.Quotient.mk (multiples R c)).toRatAlgHom
  have h0 : π (c • 1) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr ⟨1, rfl⟩
  have h1 := map_deformedAt π Φ s (c • 1) n x b e i
  rw [h0, deformedAt_zero hΦ] at h1
  exact (Ideal.Quotient.eq).mp h1

omit [Algebra ℚ k] in
include hE hΦ in
theorem crossingWord_sub_mem {R : Type*} [Ring R] [Algebra k R] [Algebra ℚ R] (n : ℕ)
    (b e : Fin n → R) (i : Fin n) :
    crossingWord E Φ s (c • 1) n b e i - b i ∈ multiples R c := by
  let π : R →ₐ[ℚ] R ⧸ multiples R c := (Ideal.Quotient.mk (multiples R c)).toRatAlgHom
  have h0 : π (c • 1) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr ⟨1, rfl⟩
  have h1 := map_crossingWord π E Φ s (c • 1) n b e i
  rw [h0, crossingWord_zero hE hΦ] at h1
  exact (Ideal.Quotient.eq).mp h1

end Near

section Axis

variable {k : Type u} [CommRing k] [Algebra ℚ k] {Φ : FreeAlgebra ℚ (Fin 2)} {c : k}

/-- `Φ(c y, 0) = 1` and `Φ(0, c y) = 1`. -/
theorem eval_axis {A : Type*} [Ring A] [Algebra k A] [Algebra ℚ A] {M : ℕ}
    {E : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) (y : A) :
    eval (c • y) 0 Φ = 1 ∧ eval 0 (c • y) Φ = 1 := by
  let f := (Polynomial.aeval (R := k) y).toRingHom.toRatAlgHom
  have hC : (Polynomial.C c) ^ M = 0 := by rw [← map_pow, hc, map_zero]
  have hS := multiples_wordsVanish (K := Polynomial k) hC
  have hx : Polynomial.C c * Polynomial.X ∈
    (multiples (Polynomial k) (Polynomial.C c)).toAddSubgroup := ⟨Polynomial.X, rfl⟩
  have hf : f (Polynomial.C c * Polynomial.X) = c • y := by
    change Polynomial.aeval y (Polynomial.C c * Polynomial.X) = _
    rw [map_mul, Polynomial.aeval_C, Polynomial.aeval_X, Algebra.smul_def]
  have h1 := congrArg f (formal_commute hΦ hS hx (zero_mem _) (Commute.zero_right _))
  have h2 := congrArg f (formal_commute hΦ hS (zero_mem _) hx (Commute.zero_left _))
  rw [map_eval, hf, map_zero, map_one] at h1 h2
  exact ⟨h1, h2⟩

/-- `q − q⁻¹` is a unit times `h` in `ℚ[h]/(h^m)`. -/
theorem exists_unit_z {m : ℕ} (hm : m ≠ 0) {E : FreeAlgebra ℚ (Fin 2)}
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) :
    ∃ u : Trunc m, IsUnit u ∧
      eval (Trunc.h m) 0 E - eval (-Trunc.h m) 0 E = Trunc.h m * u := by
  let p : Polynomial ℚ := eval Polynomial.X 0 E
  let q : Polynomial ℚ := p.comp (Polynomial.C (-1) * Polynomial.X)
  let π := AdjoinRoot.mkₐ (R := ℚ) (Polynomial.X ^ m : Polynomial ℚ)
  have h1 : eval (Trunc.h m) 0 E = π p := by
    rw [map_eval, map_zero]; rfl
  have h2 : eval (-Trunc.h m) 0 E = π q := by
    have e : q = Polynomial.aeval (Polynomial.C (-1) * Polynomial.X : Polynomial ℚ) p := rfl
    rw [e, map_eval, Polynomial.aeval_X, map_zero, map_eval, map_zero, map_mul,
      show (Polynomial.C (-1) : Polynomial ℚ) = -1 by simp, map_neg, map_one, neg_one_mul]
    rfl
  have h3 (n) : (p - q).coeff n = p.coeff n - p.coeff n * (-1) ^ n := by
    rw [Polynomial.coeff_sub, Polynomial.comp_C_mul_X_coeff]
  obtain ⟨g, hg⟩ := Polynomial.X_dvd_iff.mpr ((h3 0).trans (by simp))
  refine ⟨π g, Trunc.isUnit_of_res hm ?_, ?_⟩
  · change Trunc.res hm (AdjoinRoot.mk _ g) ≠ 0
    rw [Trunc.res_mk]
    have h4 := h3 1
    rw [hg, show (1 : ℕ) = 0 + 1 from rfl, Polynomial.coeff_X_mul] at h4
    rw [h4]
    intro h5
    exact hl (by rw [zero_add] at h5; change p.coeff 1 = 0; linarith)
  · rw [h1, h2, ← map_sub, hg, map_mul]; rfl

end Axis

section Weight

variable {N : ℕ} {t : VecType} (ht : t.Valid N)

include ht in
lemma weight_const {K : Type*} [CommRing K] (s : Kˣ) (i : Fin N) :
    t.weight s i * t.weight s i.rev = Units.map (Int.castRingHom K).toMonoidHom
      ⟨t.sign, t.sign, t.sign_mul_sign, t.sign_mul_sign⟩ :=
  Units.ext ((t.weight_mul_rev ht s i).trans rfl)

end Weight

/-- The series `exp(x/2)` has a nonzero linear term. -/
lemma expHalfTrunc_linear {M : ℕ} (hM : 2 ≤ M) :
    (eval (Polynomial.X : Polynomial ℚ) 0 (expHalfTrunc M)).coeff 1 ≠ 0 := by
  have h (n : ℕ) : (eval (Polynomial.X : Polynomial ℚ) 0
      (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹ • FreeAlgebra.ι ℚ 0 ^ n)).coeff 1 =
        if 1 = n then (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) else 0 := by
    have h0 : eval (Polynomial.X : Polynomial ℚ) 0 (FreeAlgebra.ι ℚ 0) = Polynomial.X := by
      simp [eval]
    rw [map_smul, map_pow, h0, Polynomial.coeff_smul, Polynomial.coeff_X_pow, smul_eq_mul, mul_ite,
      mul_one, mul_zero]
  rw [expHalfTrunc, map_sum, Polynomial.finset_sum_coeff, Finset.sum_congr rfl fun n _ => h n,
    Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega))]
  norm_num

end QOU.BraidsAndKnots.HAdicDrinfeld
