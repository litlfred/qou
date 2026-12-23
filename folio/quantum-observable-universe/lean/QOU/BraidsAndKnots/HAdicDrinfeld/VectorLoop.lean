import QOU.BraidsAndKnots.HAdicDrinfeld.VectorWords
import BraidKnotOctonion.BMWVectorBase

/-!
# The loop value of Drinfeld's braids is Jimbo's

Bean `qou-kzjb`. The loop value of the corrected self-duality in the h-adic Drinfeld category for
`so(N)` or `sp(N)` equals the quantum dimension of Jimbo's `R`-matrix (`loop_eq`).

The skein relation fixes the loop value only up to an element that `z = q − q⁻¹` kills. Both values are
natural in the base ring, so they can be compared over `ℚ[h]/(h^{m+1})`, where they differ by a multiple
of `h^m`. Therefore the associator has to be given to one order more than `c`: `c^m = 0` and `m < M`.
The exponential `E` has to be different from `1` in degree one.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow strand)
open scoped TensorProduct

universe u v

attribute [local instance 10] ratEnd

/-! ## 1. Change of the base ring -/

section Lift

variable {K : Type u} {L : Type v} [CommRing K] [CommRing L] [Algebra ℚ K] [Algebra ℚ L]
  (σ : K →ₐ[ℚ] L) (N : ℕ) (t : VecType)

/-- `liftEnd` as a homomorphism of `ℚ`-algebras. -/
noncomputable def liftRat (n : ℕ) :
    Module.End K (TPow K (Fin N → K) n) →ₐ[ℚ] Module.End L (TPow L (Fin N → L) n) :=
  (liftEnd σ.toRingHom N n).toRatAlgHom

lemma liftRat_smul (n : ℕ) (a : K) (x : Module.End K (TPow K (Fin N → K) n)) :
    liftRat σ N n (a • x) = σ a • liftRat σ N n x := liftEnd_smul σ.toRingHom N a x

lemma liftRat_flip (n : ℕ) (i : Fin (n + 1)) :
    liftRat σ N (n + 2) (rstrand (flip2 K (Fin N → K)) n i) = rstrand (flip2 L (Fin N → L)) n i :=
  liftEnd_flipS σ.toRingHom N n _

lemma liftRat_cup (n : ℕ) (i : Fin (n + 1)) :
    liftRat σ N (n + 2) (rstrand (weightQ (unitWeight K t N)) n i) =
      rstrand (weightQ (unitWeight L t N)) n i :=
  liftEnd_cupS σ.toRingHom N t n _

theorem isMiddle_map {c : K} {Φ : FreeAlgebra ℚ (Fin 2)} {a : K} (h : IsMiddle t N c Φ a) :
    IsMiddle t N (σ c) Φ (σ a) := by
  have h1 := congrArg (liftRat σ N 3) h
  have e (q : ℚ) (x : Module.End K (TPow K (Fin N → K) 3)) :
      liftRat σ N 3 (q • x) = q • liftRat σ N 3 x := map_smul (liftRat σ N 3) q x
  simp only [map_mul, map_eval, map_sub, liftRat_smul, e, map_one, liftRat_flip,
    liftRat_cup σ N t 1] at h1
  exact h1

end Lift

section Loop

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0)
  {Φ : FreeAlgebra ℚ (Fin 2)} {c : k}

include ht hN in
theorem isMiddle_unique {a b : k} (ha : IsMiddle t N c Φ a) (hb : IsMiddle t N c Φ b) : a = b := by
  have h := ha.symm.trans hb
  rw [← sub_eq_zero, ← sub_smul] at h
  refine sub_eq_zero.mp (eq_zero_of_smul_lift (K := k) N
    (cupS_mul_ne_zero (n := 1) t ht hN one_lt_two) ?_)
  rw [map_mul, liftEnd_cupS, liftEnd_cupS]
  exact h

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

/-- On the last two strands the cup and cap are not deformed. -/
theorem vCap_last {M : ℕ} {E : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) :
    vCap t N c Φ 1 1 = cupS k t N 1 0 := by
  change eval ((c • 1) * _) ((c • 1) * 0) Φ * _ * eval ((c • 1) * 0) ((c • 1) * _) Φ = _
  rw [smul_mul_assoc, one_mul, mul_zero, (eval_axis hΦ hc _).1, (eval_axis hΦ hc _).2, one_mul,
    mul_one]
  rfl

end Loop

end QOU.BraidsAndKnots.HAdicDrinfeld
