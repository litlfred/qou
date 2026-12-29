import BraidKnotOctonion.TorusKnotColouredJones.TorusKnots
import BraidKnotOctonion.QHabiroTorusKnot
import MathlibExt.HabiroKnot.Knot
import QCalculus.CyclotomicInterpolation
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots

/-!
# Habiro's cyclotomic expansion of the coloured Jones polynomials, for every knot

`J_N ∈ ℤ[T^{±1}]` is the coloured Jones polynomial of dimension `N` of the closure of a braid, with `q = T⁴` and the value `1`
on the unknot. For every knot:

1. `J_N` lies in `ℤ[q^{±1}]`, and there are unique `a_0, a_1, … ∈ ℤ[q^{±1}]` that do not depend on `N` with
   `J_N = ∑_{i<N} a_i ∏_{j=1}^i (q^N + q^{-N} - q^j - q^{-j})` (`cyclotomic_expansion`).
2. There is an element of the Habiro ring whose value at every root of unity of order `N` is the value of `J_N` there
   (`exists_habiro_element`).

*Why it holds.* The values `J_N` for `N ≤ K` are values of one Laurent polynomial in `q` and `q^N` (`exists_poly`), and at a root of
unity of order `r` the values for `N` and `r - N` agree (`MathlibExt.HabiroKnot.colouredJones_symm`). By
`QCalculus.CyclotomicInterpolation.exists_cyclotomic_expansion` these two properties give the expansion.

-- Ref: [habiro2008] Habiro, "A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres", Section 6.2, formula (6.5)
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HabiroEveryKnot

open Finset LaurentPolynomial QOU.MathlibExt.Braid MathlibExt.KashaevJones MathlibExt.TorusJones MathlibExt.HabiroKnot
open QOU.Mass.QuantumSl2.Alg QCalculus.CyclotomicInterpolation QOU.BraidKnot.QHabiro

local notation "𝔸" => ℤ[T;T⁻¹]

/-! ### The variable `q = T⁴` -/

theorem qT4_injective : Function.Injective qT4 := by
  rw [injective_iff_map_eq_zero]
  intro p hp
  obtain ⟨n, q, hq⟩ := p.exists_T_pow
  have h1 : qT4 (Polynomial.toLaurent q) = Polynomial.toLaurent (Polynomial.expand ℤ 4 q) := by
    refine DFunLike.congr_fun (f := qT4.comp Polynomial.toLaurent)
      (g := (Polynomial.toLaurent (R := ℤ)).comp (Polynomial.expand ℤ 4 : Polynomial ℤ →ₐ[ℤ] Polynomial ℤ).toRingHom)
      (Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_) q
    have h2 := Polynomial.toLaurent_X (R := ℤ)
    simp only [RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, Polynomial.expand_X, map_pow, h2, qT4_T, T_pow]
    norm_num
  rw [hq, map_mul, hp, zero_mul] at h1
  have h3 : q = 0 := by
    refine Polynomial.expand_injective (R := ℤ) (n := 4) (by norm_num) ?_
    rw [map_zero]
    exact Polynomial.toLaurent_injective (by rw [← h1, map_zero])
  rw [h3, map_zero] at hq
  calc p = p * T n * T (-n) := by rw [mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one]
    _ = 0 := by rw [← hq, zero_mul]

theorem qT4_T_pow (ν : ℤ) (c : ℕ) : qT4 (T ν ^ c) = T (4 * (c * ν)) := by rw [T_pow, qT4_T]

/-- **A Laurent polynomial in `q` and `q^ν` is a polynomial in `q^ν` over `ℤ[q^{±1}]`, up to a power of `q^ν`.** -/
theorem exists_poly {f : ℤ → 𝔸} (hf : f ∈ PolS tU) :
    ∃ (c : ℕ) (P : Polynomial 𝔸), ∀ ν : ℤ, T (4 * (c * ν)) * f ν = qT4 (P.eval (T ν)) := by
  refine Subring.closure_induction (p := fun f _ => ∃ (c : ℕ) (P : Polynomial 𝔸), ∀ ν : ℤ,
    T (4 * (c * ν)) * f ν = qT4 (P.eval (T ν))) ?_ ?_ ?_ ?_ ?_ ?_ hf
  · rintro _ ⟨⟨a, b⟩, rfl⟩
    refine ⟨b.natAbs, Polynomial.C (T a) * Polynomial.X ^ (b + b.natAbs).toNat, fun ν => ?_⟩
    have h : (((b + b.natAbs).toNat : ℕ) : ℤ) = b + b.natAbs := Int.toNat_of_nonneg (by omega)
    rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, map_mul, qT4_T, qT4_T_pow, h]
    dsimp only
    rw [tU_zpow, ← T_add, ← T_add]; congr 1; ring
  · exact ⟨0, 0, fun ν => by simp⟩
  · exact ⟨0, 1, fun ν => by simp⟩
  · rintro f g _ _ ⟨c, P, h⟩ ⟨c', P', h'⟩
    refine ⟨c + c', Polynomial.X ^ c' * P + Polynomial.X ^ c * P', fun ν => ?_⟩
    have e : (T (4 * (((c + c' : ℕ) : ℤ) * ν)) : 𝔸) = T (4 * (c' * ν)) * T (4 * (c * ν)) := by
      rw [← T_add]; congr 1; push_cast; ring
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X, map_add, map_mul, qT4_T_pow,
      ← h, ← h', Pi.add_apply, e]
    ring
  · rintro f _ ⟨c, P, h⟩
    exact ⟨c, -P, fun ν => by rw [Polynomial.eval_neg, map_neg, ← h, Pi.neg_apply, mul_neg]⟩
  · rintro f g _ _ ⟨c, P, h⟩ ⟨c', P', h'⟩
    refine ⟨c + c', P * P', fun ν => ?_⟩
    have e : (T (4 * (((c + c' : ℕ) : ℤ) * ν)) : 𝔸) = T (4 * (c' * ν)) * T (4 * (c * ν)) := by
      rw [← T_add]; congr 1; push_cast; ring
    rw [Polynomial.eval_mul, map_mul, ← h, ← h', Pi.mul_apply, e]; ring

/-! ### The two properties -/

variable {n : ℕ} {b : BraidGroup n}

/-- `J : ℕ → ℤ[q^{±1}]` gives the coloured Jones polynomials of the braid. -/
def IsColoured (b : BraidGroup n) (J : ℕ → 𝔸) : Prop := ∀ d : ℕ, qT4 (J (d + 1)) = jonesPoly (d + 1) ⟨n, b⟩

/-- The values for `N ≤ K` are values of one polynomial. -/
theorem data (hb : KnotBraid b) (K : ℕ) : ∃ (c : ℕ) (P : Polynomial 𝔸), ∀ d < K,
    T (4 * (c * ((d + 1 : ℕ) : ℤ))) * jonesPoly (d + 1) ⟨n, b⟩ = qT4 (P.eval (T ((d + 1 : ℕ) : ℤ))) := by
  obtain ⟨w, rfl⟩ := exists_brd b
  obtain ⟨c, P, h⟩ := exists_poly (nF_mem tU K n (wd w) (wd_lt w) (even_wr_add hb) 0 0)
  refine ⟨c, P, fun d hd => ?_⟩
  rw [← h, jonesPoly_eq (d + 1) n w 0, nF, nF, cF_restrict tU d.succ_pos hd (wd_lt w) (oneCycle_wd hb)]

/-- **The coloured Jones polynomials of a knot lie in `ℤ[q^{±1}]`.** -/
theorem exists_isColoured (hb : KnotBraid b) : ∃ J, IsColoured b J := by
  have h : ∀ d : ℕ, ∃ p, qT4 p = jonesPoly (d + 1) ⟨n, b⟩ := fun d => by
    obtain ⟨c, P, h⟩ := data hb (d + 1)
    refine ⟨T (-(c * ((d + 1 : ℕ) : ℤ))) * P.eval (T ((d + 1 : ℕ) : ℤ)), ?_⟩
    rw [map_mul, ← h d (Nat.lt_succ_self d), qT4_T, ← mul_assoc, ← T_add, mul_neg, neg_add_cancel, T_zero, one_mul]
  choose J hJ using h
  exact ⟨fun N => J (N - 1), hJ⟩

theorem interpolates (hb : KnotBraid b) {J : ℕ → 𝔸} (hJ : IsColoured b J) : Interpolates J := by
  intro K
  obtain ⟨c, P, h⟩ := data hb K
  refine ⟨c, P, fun N h1 h2 => ?_⟩
  obtain ⟨d, rfl⟩ : ∃ d, N = d + 1 := ⟨N - 1, by omega⟩
  refine qT4_injective ?_
  rw [← h d (by omega), map_mul, qT4_T, hJ]; push_cast; rfl

theorem spec_qT4 {R : Type*} [CommRing R] (r : Rˣ) (p : 𝔸) : spec r (qT4 p) = lev (r ^ 4) p := by
  refine DFunLike.congr_fun (f := (spec r).comp qT4) (ringHom_ext' ?_) _
  rw [RingHom.comp_apply, qT4_T, lev_T, spec_T, zp, ← zpow_natCast r 4, ← zpow_mul]
  rfl

theorem symmetric (hb : KnotBraid b) {J : ℕ → 𝔸} (hJ : IsColoured b J) : Symmetric J := by
  intro r N hN hr
  let F := CyclotomicField (4 * r) ℚ
  haveI : NeZero (4 * r) := ⟨by omega⟩
  haveI : NeZero ((4 * r : ℕ) : ℚ) := ⟨by exact_mod_cast (by omega : 4 * r ≠ 0)⟩
  haveI : IsCyclotomicExtension {4 * r} ℚ F := CyclotomicField.isCyclotomicExtension (4 * r) ℚ
  have hζ := IsCyclotomicExtension.zeta_spec (4 * r) ℚ F
  obtain ⟨ρ, hρ⟩ : ∃ ρ : Fˣ, (ρ : F) = IsCyclotomicExtension.zeta (4 * r) ℚ F := hζ.isUnit (by omega)
  have hρ' : IsPrimitiveRoot ρ (4 * r) := by rw [← hρ] at hζ; exact IsPrimitiveRoot.coe_units_iff.1 hζ
  have hz : IsPrimitiveRoot ((ρ ^ 4 : Fˣ) : F) r := IsPrimitiveRoot.coe_units_iff.2 (hρ'.pow (by omega) rfl)
  have hv : ∀ d, lev (ρ ^ 4) (J (d + 1)) = colouredJones (d + 1) ρ ⟨n, b⟩ := fun d => by
    rw [← spec_qT4, hJ]; rfl
  refine cyclotomic_dvd_of_root (by omega) hz ?_
  obtain ⟨d, rfl⟩ : ∃ d, N = d + 1 := ⟨N - 1, by omega⟩
  obtain ⟨d', hd'⟩ : ∃ d', r - (d + 1) = d' + 1 := ⟨r - (d + 1) - 1, by omega⟩
  have hsum : d' + 1 + (d + 1) = r := by omega
  rw [hd', map_sub, hv, hv, sub_eq_zero]
  symm
  refine colouredJones_symm ρ (d + 1) (d' + 1) ?_ (fun a h1 h2 => ?_) hb
  · rw [hsum, zp, show (4 : ℤ) * r = (4 * r : ℕ) by push_cast; ring, zpow_natCast, hρ'.pow_eq_one]; rfl
  · refine (IsRegular.of_ne_zero fun h => ?_).left
    rw [num, sub_eq_zero, zp, zp] at h
    have h3 := Units.ext h
    rw [← mul_inv_eq_one, ← zpow_neg, ← zpow_add, show (2 : ℤ) * a + -(-2 * a) = (4 * a : ℕ) by push_cast; ring,
      zpow_natCast] at h3
    have := Nat.le_of_dvd (by omega) (hρ'.dvd_of_pow_eq_one _ h3)
    omega

/-! ### The expansion -/

theorem pp_ne_zero (i : ℕ) : pp i (i + 1) ≠ 0 := by
  refine prod_ne_zero_iff.2 fun j hj => ?_
  have hj := mem_Icc.1 hj
  rw [uu_sub]
  exact mul_ne_zero (T_ne_zero' _) (mul_ne_zero (sub_ne_zero.2 (T_ne (by omega))) (sub_ne_zero.2 (T_ne (by omega))))
where
  T_ne_zero' (a : ℤ) : (T a : 𝔸) ≠ 0 := fun h => one_ne_zero (by rw [← T_mul_T_neg a, h, zero_mul] : (1 : 𝔸) = 0)

theorem expansion_unique {a a' : ℕ → 𝔸} (h : ∀ N, 1 ≤ N → ∑ i ∈ range N, a i * pp i N = ∑ i ∈ range N, a' i * pp i N) :
    a = a' := by
  funext i
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    have h1 := h (i + 1) (by omega)
    rw [sum_range_succ, sum_range_succ, sum_congr rfl fun j hj => by rw [ih j (mem_range.1 hj)]] at h1
    exact mul_right_cancel₀ (pp_ne_zero i) (add_left_cancel h1)

/-- **Habiro's cyclotomic expansion, for every knot.** There are unique `a_i ∈ ℤ[q^{±1}]` with
`J_N = ∑_{i<N} a_i ∏_{j=1}^i (q^N + q^{-N} - q^j - q^{-j})` for all `N ≥ 1`, where `q = T⁴`. -/
theorem cyclotomic_expansion (hb : KnotBraid b) : ∃! a : ℕ → 𝔸, ∀ d : ℕ,
    jonesPoly (d + 1) ⟨n, b⟩ = ∑ i ∈ range (d + 1), qT4 (a i) *
      ∏ j ∈ Icc 1 i, (T (4 * (d + 1 : ℕ)) + T (-(4 * (d + 1 : ℕ))) - (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ))))) := by
  have hp : ∀ i d : ℕ, ∏ j ∈ Icc 1 i, (T (4 * (d + 1 : ℕ)) + T (-(4 * (d + 1 : ℕ))) - (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ))))) =
      qT4 (pp i (d + 1)) := fun i d => by
    simp only [pp, uu, map_prod, map_sub, map_add, qT4_T, mul_neg]
  simp only [hp, ← map_mul, ← map_sum]
  obtain ⟨J, hJ⟩ := exists_isColoured hb
  obtain ⟨a, ha⟩ := exists_cyclotomic_expansion (interpolates hb hJ) (symmetric hb hJ)
  refine ⟨a, fun d => by rw [← hJ, ha _ (by omega)], fun a' ha' => expansion_unique fun N hN => ?_⟩
  obtain ⟨d, rfl⟩ : ∃ d, N = d + 1 := ⟨N - 1, by omega⟩
  rw [← ha _ hN]
  exact qT4_injective (by rw [← ha' d, hJ])

/-- The expansion at a unit `r` of a commutative ring, `q = r⁴`. -/
theorem colouredJones_expansion {R : Type*} [CommRing R] (r : Rˣ) {a : ℕ → 𝔸} (ha : ∀ d : ℕ,
    jonesPoly (d + 1) ⟨n, b⟩ = ∑ i ∈ range (d + 1), qT4 (a i) *
      ∏ j ∈ Icc 1 i, (T (4 * (d + 1 : ℕ)) + T (-(4 * (d + 1 : ℕ))) - (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ)))))) (d : ℕ) :
    colouredJones (d + 1) r ⟨n, b⟩ = ∑ i ∈ range (d + 1), lev (r ^ 4) (a i) *
      ∏ j ∈ Icc 1 i, (zp r (4 * (d + 1 : ℕ)) + zp r (-(4 * (d + 1 : ℕ))) - (zp r (4 * (j : ℤ)) + zp r (-(4 * (j : ℤ))))) := by
  rw [colouredJones, ha, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [map_mul, spec_qT4, map_prod]
  simp only [map_sub, map_add, spec_T]

end QOU.BraidKnot.HabiroEveryKnot
