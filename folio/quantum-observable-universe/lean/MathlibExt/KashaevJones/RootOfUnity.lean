import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import MathlibExt.KashaevJones.Tensor
import MathlibExt.RootsOfUnityProduct

/-!
# Roots of cyclotomic polynomials in a commutative ring

Let `r` be a root of `Φ_{4N}` in a commutative ring `R`, `N ≥ 1`, `s = r²`, `q = r⁴`. Then

* `half`: `s^N = -1`;
* `sum_eq_zero_of_ne`: `∑_{e<N} q^{xe} = 0` when `N ∤ x`;
* `prod_eq`: `∏_{k=1}^{N-1} (1 - q^k) = N`.

`R` need not be a domain: the three statements hold in `ℤ[X]/Φ_{4N}`, a domain in which `X` is a primitive root of unity of
order `4N`, and `X ↦ r` carries them to `R`.

-- Ref: [murakami-murakami2001] §4
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset

section Domain

variable (n : ℕ) [NeZero n]

/-- `ℤ[X]/Φ_n`. -/
abbrev Cyc := AdjoinRoot (cyclotomic n ℤ)

instance : IsDomain (Cyc n) :=
  AdjoinRoot.isDomain_of_prime (cyclotomic.irreducible (NeZero.pos n)).prime

instance : CharZero (Cyc n) :=
  charZero_of_injective_ringHom (f := AdjoinRoot.of (cyclotomic n ℤ))
    (AdjoinRoot.of.injective_of_degree_ne_zero (by
      rw [degree_cyclotomic]; exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos n)).ne'))

theorem root_primitive : IsPrimitiveRoot (AdjoinRoot.root (cyclotomic n ℤ)) n := by
  rw [← isRoot_cyclotomic_iff, IsRoot.def, ← map_cyclotomic n (AdjoinRoot.of (cyclotomic n ℤ)), eval_map]
  exact AdjoinRoot.eval₂_root _

end Domain

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N]

/-- `ℤ[X]/Φ_{4N} → R`, `X ↦ r`. -/
noncomputable def cycTo (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) : Cyc (4 * N) →+* R :=
  AdjoinRoot.lift (Int.castRingHom R) (r : R) (by rw [← eval_map, map_cyclotomic]; exact hr)

omit [NeZero N] in
theorem cycTo_root (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) : cycTo hr (AdjoinRoot.root _) = r :=
  AdjoinRoot.lift_root _

theorem four_prim : IsPrimitiveRoot (AdjoinRoot.root (cyclotomic (4 * N) ℤ) ^ 4) N :=
  (root_primitive (4 * N)).pow (NeZero.pos _) rfl

theorem zp_natCast (r : Rˣ) (n : ℕ) : zp r n = (r : R) ^ n := by
  rw [zp, zpow_natCast, Units.val_pow_eq_pow_val]

/-- `s^N = -1`. -/
theorem half (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) : zp r (2 * N) = -1 := by
  have h1 : (AdjoinRoot.root (cyclotomic (4 * N) ℤ)) ^ (2 * N) = -1 := by
    have h := root_primitive (4 * N)
    have h2 : (AdjoinRoot.root (cyclotomic (4 * N) ℤ) ^ (2 * N)) ^ 2 = 1 := by
      rw [← pow_mul, show 2 * N * 2 = 4 * N by ring]; exact h.pow_eq_one
    refine (mul_self_eq_one_iff.mp (by rw [← sq]; exact h2)).resolve_left ?_
    intro h3
    have := Nat.le_of_dvd (by have := NeZero.pos N; omega) (h.dvd_of_pow_eq_one _ h3)
    have := NeZero.pos N
    omega
  have h2 := congrArg (cycTo hr) h1
  rw [map_pow, cycTo_root, map_neg, map_one] at h2
  rw [show (2 * N : ℤ) = ((2 * N : ℕ) : ℤ) by push_cast; ring, zp_natCast, h2]

/-- `q^N = 1`. -/
theorem full (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) : zp r (4 * N) = 1 := by
  rw [show (4 * N : ℤ) = 2 * N + 2 * N by ring, zp_add, half hr]; ring

theorem zp_period (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) (x y : ℤ) : zp r (x + 4 * N * y) = zp r x := by
  have h : zp r (4 * N * y) = 1 := by
    rw [zp, zpow_mul, show r ^ (4 * N : ℤ) = 1 from Units.ext (full hr), one_zpow, Units.val_one]
  rw [zp_add, h, mul_one]

/-- `∑_{e<N} q^{xe} = 0` when `N ∤ x`. -/
theorem sum_eq_zero_of_ne (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) {x : ℤ} (hx : ¬ (N : ℤ) ∣ x) :
    ∑ e ∈ range N, zp r (4 * x * e) = 0 := by
  have hN := NeZero.pos N
  obtain ⟨y, hy⟩ : ∃ y : ℕ, (y : ℤ) = x % N := ⟨(x % N).toNat, Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))⟩
  have hy1 : ¬ N ∣ y := by
    rw [← Int.natCast_dvd_natCast, hy]; rwa [Int.dvd_iff_emod_eq_zero, Int.emod_emod_of_dvd _ (dvd_refl _),
      ← Int.dvd_iff_emod_eq_zero]
  have h1 : ∀ e : ℕ, zp r (4 * x * e) = (r : R) ^ (4 * y * e) := by
    intro e
    rw [← zp_natCast, ← zp_period hr ((4 * y * e : ℕ) : ℤ) (x / N * e)]
    congr 1
    push_cast
    rw [hy]
    linear_combination -4 * (e : ℤ) * Int.emod_add_mul_ediv x N
  have h2 : ∑ e ∈ range N, ((AdjoinRoot.root (cyclotomic (4 * N) ℤ) ^ 4) ^ y) ^ e = 0 := by
    have h3 : ((AdjoinRoot.root (cyclotomic (4 * N) ℤ) ^ 4) ^ y) ≠ 1 := fun h => hy1 (four_prim.dvd_of_pow_eq_one _ h)
    refine (mul_eq_zero.mp ?_).resolve_right (sub_ne_zero.mpr h3)
    rw [geom_sum_mul, ← pow_mul, mul_comm y, pow_mul, four_prim.pow_eq_one, one_pow, sub_self]
  have h3 := congrArg (cycTo hr) h2
  rw [map_sum, map_zero] at h3
  rw [← h3]
  refine sum_congr rfl fun e _ => ?_
  rw [h1, map_pow, map_pow, map_pow, cycTo_root, ← pow_mul, ← pow_mul, mul_assoc]

/-- `∏_{k=1}^{N-1} (1 - q^k) = N`. -/
theorem prod_eq (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) :
    ∏ k ∈ range (N - 1), (1 - zp r (4 * (k + 1))) = N := by
  have h1 := congrArg (cycTo hr) (RootsOfUnityProduct.prod_one_sub_pow_eq (NeZero.pos N) four_prim)
  rw [map_prod, map_natCast, prod_Ico_eq_prod_range] at h1
  rw [← h1]
  refine prod_congr rfl fun k _ => ?_
  rw [map_sub, map_one, map_pow, map_pow, cycTo_root, ← pow_mul, ← zp_natCast]
  congr 2
  push_cast; ring

end MathlibExt.KashaevJones
