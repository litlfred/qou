import Mathlib.RingTheory.Derivation.Basic
import MathlibExt.KashaevJones.KashaevInvariant

/-!
# Kashaev's invariant as a quotient of derivatives, for every braid

The unnormalised `N`-coloured invariant of a closed braid is `P(b) = J(b) · D` in `ℤ[T, T⁻¹]`, `s = T²`, where `J(b)` is the
normalised invariant `jonesPoly` and `D = ∑_{i<N} s^{2i-N+1} = [N]` is the value on the unknot. Let `N ≥ 2` and let `r` be a
root of `Φ_{4N}` in a commutative ring in which `N` is invertible. Then `D(r) = 0`, so `P(b)(r) = 0` as well, and `J(b)(r)`
is a quotient `0/0`. With the derivative `eul = T d/dT`:

* `qdim_root`, `unnorm_root`: `D(r) = 0`, `P(b)(r) = 0`;
* `eul_qdim`: `D'(r) (s - s⁻¹) = -4N`, so `D'(r)` is a unit when `2` is invertible (`eul_qdim_unit`): the zero is simple;
* `kashaev_lhopital`: `D'(r) · T_{S_K,1}(b) = P(b)'(r) · id`.

So the invariant of Kashaev's operator is the quotient of the derivatives of the unnormalised invariants of the closed braid
and of the unknot. The derivative is the formal one; no limit is taken.

-- Ref: [murakami-murakami2001] Theorem 4.9
-/

namespace MathlibExt.KashaevJones

open Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance LaurentPolynomial
open Finsupp (single)

/-- `T d/dT` as a linear map on coefficients. -/
noncomputable def eulL : (ℤ →₀ ℤ) →ₗ[ℤ] (ℤ →₀ ℤ) :=
  Finsupp.lsum ℤ fun k : ℤ => k • (Finsupp.lsingle k : ℤ →ₗ[ℤ] (ℤ →₀ ℤ))

theorem eul_aux (k c : ℤ) : eulL (single k c) = single k (k * c) := by
  refine (Finsupp.lsum_single ℤ _ k c).trans ?_
  rw [LinearMap.smul_apply, Finsupp.lsingle_apply, Finsupp.smul_single, smul_eq_mul]

/-- `T d/dT` on `ℤ[T, T⁻¹]`: `T^k ↦ k T^k`. -/
noncomputable def eul : Derivation ℤ ℤ[T;T⁻¹] ℤ[T;T⁻¹] :=
  Derivation.mk' eulL fun a b => by
    induction a using LaurentPolynomial.induction_on' with
    | add a a' h h' => rw [add_mul, map_add, h, h', map_add, add_smul, smul_add]; abel
    | C_mul_T m a =>
      induction b using LaurentPolynomial.induction_on' with
      | add b b' h h' => rw [mul_add, map_add, h, h', map_add, add_smul, smul_add]; abel
      | C_mul_T n b =>
        rw [← single_eq_C_mul_T, ← single_eq_C_mul_T, AddMonoidAlgebra.single_mul_single]
        refine (eul_aux _ _).trans ?_
        refine Eq.trans ?_ (congrArg₂ (· + ·)
          (congrArg (fun z : ℤ[T;T⁻¹] => (AddMonoidAlgebra.single m a : ℤ[T;T⁻¹]) * z) (eul_aux n b).symm)
          (congrArg (fun z : ℤ[T;T⁻¹] => (AddMonoidAlgebra.single n b : ℤ[T;T⁻¹]) * z) (eul_aux m a).symm))
        dsimp only
        refine Eq.trans ?_ (congrArg₂ (· + ·) (AddMonoidAlgebra.single_mul_single ..).symm
          (AddMonoidAlgebra.single_mul_single ..).symm)
        rw [add_comm n m]
        refine Eq.trans ?_ (Finsupp.single_add ..)
        congr 1; ring

theorem eul_T (k : ℤ) : eul (T k) = (k : ℤ[T;T⁻¹]) * T k := by
  refine (show eul (T k) = (single k (k * 1) : ℤ →₀ ℤ) from eul_aux k 1).trans ?_
  rw [← zsmul_eq_mul]
  refine Eq.trans ?_ (Finsupp.smul_single k k (1 : ℤ)).symm
  rfl

variable (N : ℕ)

/-- `D = ∑_{i<N} s^{2i-N+1}`, the unnormalised value on the unknot. -/
noncomputable def qdim : ℤ[T;T⁻¹] := tr (tens (jonesMu tU N) 1)

theorem qdim_eq : qdim N = ∑ i ∈ range N, T (2 * (2 * (i : ℤ) - N + 1)) := by
  rw [qdim, tr_jonesMu, ← Fin.sum_univ_eq_sum_range (fun i : ℕ => (T (2 * (2 * (i : ℤ) - N + 1)) : ℤ[T;T⁻¹]))]
  exact sum_congr rfl fun i _ => tU_zpow _

/-- `D (s - s⁻¹) = s^N - s^{-N}`. -/
theorem qdim_mul : qdim N * (T 2 - T (-2)) = T (2 * N) - T (-(2 * N)) := by
  rw [qdim_eq, sum_mul]
  have h := sum_range_sub (fun i : ℕ => (T (4 * i - 2 * N) : ℤ[T;T⁻¹])) N
  rw [show (4 * (N : ℤ) - 2 * N) = 2 * N by ring, show (4 * ((0 : ℕ) : ℤ) - 2 * N) = -(2 * N) by push_cast; ring] at h
  rw [← h]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sub, ← T_add, ← T_add]
  congr 2 <;> push_cast <;> ring

variable [NeZero N]

/-- The unnormalised `N`-coloured invariant of a closed braid, in `ℤ[T, T⁻¹]`, `s = T²`. -/
noncomputable def unnorm (b : Σ n, BraidGroup n) : ℤ[T;T⁻¹] :=
  tr ((jonesGen N).openInv b.1 b.2 * tens (jonesMu tU N) 1)

/-- `P(b) = J(b) D`. -/
theorem unnorm_eq (b : Σ n, BraidGroup n) : unnorm N b = jonesPoly N b * qdim N := by
  obtain ⟨n, b⟩ := b
  rw [unnorm, jonesGen_openInv, smul_mul_assoc, one_mul, map_smul, smul_eq_mul]; rfl

variable {N} {R : Type*} [CommRing R] {r : Rˣ}

omit [NeZero N] in
theorem spec_T (k : ℤ) : spec r (T k) = zp r k := (LaurentPolynomial.eval₂_T _ r k)

variable (hr : (Polynomial.cyclotomic (4 * N) R).IsRoot (r : R)) (hN : 2 ≤ N)

include hr hN in
/-- `D(r) = 0`. -/
theorem qdim_root : spec r (qdim N) = 0 := by
  have h := sum_eq_zero_of_ne hr (x := 1) (by intro h; have := Int.le_of_dvd one_pos h; omega)
  rw [qdim_eq, map_sum]
  have h1 : ∀ i ∈ range N, spec r (T (2 * (2 * (i : ℤ) - N + 1))) = zp r (4 * 1 * i) * zp r (2 * (1 - N)) := by
    intro i _
    rw [spec_T, ← zp_add]; congr 1; ring
  rw [sum_congr rfl h1, ← sum_mul, h, zero_mul]

include hr hN in
/-- `P(b)(r) = 0`. -/
theorem unnorm_root (b : Σ n, BraidGroup n) : spec r (unnorm N b) = 0 := by
  rw [unnorm_eq, map_mul, qdim_root hr hN, mul_zero]

include hr hN in
/-- `D'(r) (s - s⁻¹) = -4N`. -/
theorem eul_qdim : spec r (eul (qdim N)) * (zp r 2 - zp r (-2)) = -(4 * N) := by
  have h := congrArg (fun z => spec r (eul z)) (qdim_mul N)
  dsimp only at h
  rw [Derivation.leibniz, map_sub eul (T (2 * N)), eul_T, eul_T, map_add, map_sub, smul_eq_mul, smul_eq_mul, map_mul, map_mul,
    qdim_root hr hN, zero_mul, zero_add, map_sub, spec_T, spec_T, map_sub (spec r) (_ * _), map_mul, map_mul, spec_T, spec_T, map_intCast,
    map_intCast, half hr] at h
  have h2 : zp r (-(2 * N)) = -1 := by
    rw [← zp_period hr _ 1, show -(2 * (N : ℤ)) + 4 * N * 1 = 2 * N by ring, half hr]
  rw [h2] at h
  rw [mul_comm, h]; push_cast; ring

include hr hN in
/-- The zero of `D` at `r` is simple when `2` and `N` are invertible. -/
theorem eul_qdim_unit [Invertible (N : R)] (h2 : IsUnit (2 : R)) : IsUnit (spec r (eul (qdim N))) := by
  refine isUnit_of_mul_isUnit_left (y := zp r 2 - zp r (-2)) ?_
  rw [eul_qdim hr hN]
  refine (IsUnit.mul ?_ (isUnit_of_invertible _)).neg
  rw [show (4 : R) = 2 * 2 by norm_num]; exact h2.mul h2

include hr hN in
/-- `P(b)'(r) = J(b)(r) D'(r)`. -/
theorem eul_unnorm (b : Σ n, BraidGroup n) :
    spec r (eul (unnorm N b)) = colouredJones N r b * spec r (eul (qdim N)) := by
  rw [unnorm_eq, Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul, qdim_root hr hN, zero_mul,
    add_zero]; rfl

include hN in
/-- **Kashaev's invariant is the quotient of the derivatives**: `D'(r) · T_{S_K,1}(b) = P(b)'(r) · id` for every braid `b`,
where `P(b)` and `D` are the unnormalised coloured Jones invariants of the closed braid and of the unknot, which both vanish
at `r`. -/
theorem kashaev_lhopital [Invertible (N : R)] (n : ℕ) (b : BraidGroup n) :
    spec r (eul (qdim N)) • (kashaevEnh hr).openInv n b = spec r (eul (unnorm N ⟨n, b⟩)) • 1 := by
  rw [kashaevEnh_openInv, eul_unnorm hr hN, smul_smul, mul_comm]

end MathlibExt.KashaevJones
