import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.Separable
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination

/-!
# The branch sextic of the colour tube cubic is irreducible over `ℚ`

`16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16` is irreducible over `ℚ`. With `x = 16z` it becomes a monic integer polynomial.
Modulo `3` that polynomial has no factor of degree `1` or `2`, and modulo `7` it has no factor of degree `3`.
(No single prime does it: the sextic is reducible modulo every prime tried.)
-/

namespace QOU.BraidKnot.ColourRatioBranch

open Polynomial

/-- The monic integer polynomial with roots `16 z`. -/
noncomputable def monicSextic : ℤ[X] :=
  X ^ 6 + C 24 * X ^ 5 + C 560 * X ^ 4 + C 12800 * X ^ 3 + C 143360 * X ^ 2 + C 1572864 * X + C 16777216

theorem monicSextic_natDegree : monicSextic.natDegree = 6 := by unfold monicSextic; compute_degree!

theorem monicSextic_monic : monicSextic.Monic := by unfold monicSextic; monicity!

theorem no_quadratic_mod_three : ∀ a b : ZMod 3, ∀ c d e f : ZMod 3, c + a = 0 → d + c * a + b = 2 → e + d * a + c * b = 2 →
    f + e * a + d * b = 2 → f * a + e * b = 0 → f * b = 1 → False := by decide

theorem no_linear_mod_three : ∀ a : ZMod 3, ∀ c d e f g : ZMod 3, c + a = 0 → d + c * a = 2 → e + d * a = 2 → f + e * a = 2 →
    g + f * a = 0 → g * a = 1 → False := by decide

theorem no_cubic_mod_seven : ∀ a b c : ZMod 7, ¬ (
    (4 - c - a * (0 - b - a * (3 - a)) - b * (3 - a)) * a + (0 - b - a * (3 - a)) * b + (3 - a) * c = 0 ∧
    (4 - c - a * (0 - b - a * (3 - a)) - b * (3 - a)) * b + (0 - b - a * (3 - a)) * c = 6 ∧
    (4 - c - a * (0 - b - a * (3 - a)) - b * (3 - a)) * c = 1) := by decide +kernel

theorem monicSextic_irreducible : Irreducible monicSextic := by
  rw [monicSextic_monic.irreducible_iff_natDegree']
  refine ⟨fun h => by simpa [h] using monicSextic_natDegree, fun f g hf hg h hk => ?_⟩
  rw [monicSextic_natDegree, Finset.mem_Ioc] at hk
  have hd : f.natDegree + g.natDegree = 6 := by rw [← hf.natDegree_mul hg, h, monicSextic_natDegree]
  have hc : ∀ n, ∑ k ∈ Finset.range (n + 1), f.coeff k * g.coeff (n - k) = monicSextic.coeff n := fun n => by
    rw [← h, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  have h0 := hc 0
  have h1 := hc 1
  have h2 := hc 2
  have h3 := hc 3
  have h4 := hc 4
  have h5 := hc 5
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, monicSextic, coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C,
    Nat.reduceSub, Nat.reduceEqDiff, if_true, if_false, zero_add, OfNat.ofNat_ne_zero, one_ne_zero, mul_one, mul_zero,
    add_zero, Nat.sub_self, tsub_zero, OfNat.zero_ne_ofNat, OfNat.one_ne_ofNat] at h0 h1 h2 h3 h4 h5
  have fl := hf.coeff_natDegree
  have gl := hg.coeff_natDegree
  have fz : ∀ n, f.natDegree < n → f.coeff n = 0 := fun n => coeff_eq_zero_of_natDegree_lt
  have gz : ∀ n, g.natDegree < n → g.coeff n = 0 := fun n => coeff_eq_zero_of_natDegree_lt
  obtain ⟨k1, k2⟩ := hk
  rcases (by omega : g.natDegree = 1 ∧ f.natDegree = 5 ∨ g.natDegree = 2 ∧ f.natDegree = 4 ∨ g.natDegree = 3 ∧ f.natDegree = 3) with
    ⟨e, e'⟩ | ⟨e, e'⟩ | ⟨e, e'⟩ <;> rw [e] at gl gz <;> rw [e'] at fl fz
  · simp only [fl, gl, gz 2 (by norm_num), gz 3 (by norm_num), gz 4 (by norm_num), gz 5 (by norm_num), mul_zero, add_zero, zero_add,
      mul_one, one_mul] at h0 h1 h2 h3 h4 h5
    apply_fun (Int.cast : ℤ → ZMod 3) at h0 h1 h2 h3 h4 h5
    push_cast at h0 h1 h2 h3 h4 h5
    exact no_linear_mod_three (g.coeff 0) (f.coeff 4) (f.coeff 3) (f.coeff 2) (f.coeff 1) (f.coeff 0)
      (h5.trans (by decide)) (h4.trans (by decide)) (h3.trans (by decide)) (h2.trans (by decide)) (h1.trans (by decide))
      (h0.trans (by decide))
  · simp only [fl, gl, fz 5 (by norm_num), gz 3 (by norm_num), gz 4 (by norm_num), gz 5 (by norm_num), mul_zero, add_zero, zero_add,
      mul_one, one_mul, zero_mul] at h0 h1 h2 h3 h4 h5
    apply_fun (Int.cast : ℤ → ZMod 3) at h0 h1 h2 h3 h4 h5
    push_cast at h0 h1 h2 h3 h4 h5
    exact no_quadratic_mod_three (g.coeff 1) (g.coeff 0) (f.coeff 3) (f.coeff 2) (f.coeff 1) (f.coeff 0)
      (h5.trans (by decide)) (h4.trans (by decide)) (h3.trans (by decide)) (h2.trans (by decide)) (h1.trans (by decide))
      (h0.trans (by decide))
  · simp only [fl, gl, fz 4 (by norm_num), fz 5 (by norm_num), gz 4 (by norm_num), gz 5 (by norm_num), mul_zero, add_zero, zero_add,
      mul_one, one_mul, zero_mul] at h0 h1 h2 h3 h4 h5
    apply_fun (Int.cast : ℤ → ZMod 7) at h0 h1 h2 h3 h4 h5
    push_cast at h0 h1 h2 h3 h4 h5
    have e5 : (f.coeff 2 : ZMod 7) = 3 - g.coeff 2 := by linear_combination h5.trans (by decide : (24 : ZMod 7) = 3)
    have e4 : (f.coeff 1 : ZMod 7) = 0 - g.coeff 1 - g.coeff 2 * (3 - g.coeff 2) := by
      rw [← e5]; linear_combination h4.trans (by decide : (560 : ZMod 7) = 0)
    have e3 : (f.coeff 0 : ZMod 7) = 4 - g.coeff 0 - g.coeff 2 * (0 - g.coeff 1 - g.coeff 2 * (3 - g.coeff 2)) -
        g.coeff 1 * (3 - g.coeff 2) := by
      rw [← e4, ← e5]; linear_combination h3.trans (by decide : (12800 : ZMod 7) = 4)
    refine no_cubic_mod_seven (g.coeff 2) (g.coeff 1) (g.coeff 0) ⟨?_, ?_, ?_⟩ <;> rw [← e3]
    · rw [← e4, ← e5]; linear_combination h2.trans (by decide : (143360 : ZMod 7) = 0)
    · rw [← e4]; linear_combination h1.trans (by decide : (1572864 : ZMod 7) = 6)
    · exact h0.trans (by decide)

/-- The branch sextic over `ℚ`. -/
noncomputable def sextic : ℚ[X] := C 16 * X ^ 6 + C 24 * X ^ 5 + C 35 * X ^ 4 + C 50 * X ^ 3 + C 35 * X ^ 2 + C 24 * X + C 16

theorem sextic_natDegree : sextic.natDegree = 6 := by unfold sextic; compute_degree!

theorem sextic_irreducible : Irreducible sextic := by
  have h := (monicSextic_monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).1 monicSextic_irreducible
  letI : Invertible (16 : ℚ) := invertibleOfNonzero (by norm_num)
  have h' := (MulEquiv.irreducible_iff (algEquivCMulXAddC (16 : ℚ) 0)).2 h
  have e : algEquivCMulXAddC (16 : ℚ) 0 (monicSextic.map (algebraMap ℤ ℚ)) = C (16 ^ 5) * sextic := by
    rw [algEquivCMulXAddC_apply]
    simp only [monicSextic, sextic, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow, map_X, map_ofNat, map_add,
      map_mul, map_pow, aeval_X, Polynomial.map_ofNat, C_0, add_zero]
    ring
  rw [e] at h'
  exact (irreducible_isUnit_mul (isUnit_C.2 (by norm_num))).1 h'

theorem sextic_six_roots : (sextic.rootSet (AlgebraicClosure ℚ)).ncard = 6 := by
  rw [← Nat.card_coe_set_eq, Nat.card_eq_fintype_card,
    card_rootSet_eq_natDegree sextic_irreducible.separable (IsAlgClosed.splits_codomain _), sextic_natDegree]

end QOU.BraidKnot.ColourRatioBranch
