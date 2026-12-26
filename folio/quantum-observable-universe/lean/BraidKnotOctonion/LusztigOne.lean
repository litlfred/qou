import BraidKnotOctonion.QuantumWeylModule
import BraidKnotOctonion.MatrixTits
import BraidKnotOctonion.PolynomialGl

/-!
# Lusztig's operators at `q = 1`

Let `M` be a weight module at `q = 1` over a commutative ring that contains `ℚ`, in which `E = E_i` and `F = F_i` are nilpotent.

**`lusztigT_one`**: `T_i = exp(E) exp(−F) exp(E)`, if this product carries `[E, F]` to `−[E, F]`.

*Proof.* On a vector `x` of weight `μ` the product is the sum of `(−1)^b E^{(i)} F^{(b)} E^{(k)} x` over all `i`, `b`, `k`. The operator `H = [E, F]` has the eigenvalue
`μ_i + 2(i + k − b)` on this term and the eigenvalue `−μ_i` on the sum. So only the terms with `b = i + k + μ_i` remain, and these are the terms of `T_i`. ∎

Base ring: a commutative ring that contains `ℚ`.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open QOU.Mass.QuantumSl2 QOU.SchurWeyl.MatrixFock

variable {K I M : Type*} [CommRing K] [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ} [AddCommGroup M] [Module K M]
  (ρ : QWt (1 : Kˣ) a d (Module.End K M)) (i : I)

/-- `[E_i, F_i]`. -/
def brk : Module.End K M := ρ.E i * ρ.F i - ρ.F i * ρ.E i

theorem brk_P (μ : I → ℤ) : ρ.brk i * ρ.P μ = (μ i : K) • ρ.P μ := by
  rw [brk, ρ.EF, if_pos rfl, one_pow, qIntZ_one]

theorem P_brk (μ : I → ℤ) : ρ.P μ * ρ.brk i = (μ i : K) • ρ.P μ := by
  rw [← brk_P, brk, mul_sub, sub_mul]
  congr 1
  · rw [mul_assoc, ρ.F_P, ← mul_assoc, ← mul_assoc, ρ.E_P, sub_add_cancel]
  · rw [mul_assoc, ρ.E_P, ← mul_assoc, ← mul_assoc, ρ.F_P, add_sub_cancel_right]

variable {i} (hi : a i i = 2)
include hi

theorem brk_E : ρ.brk i * ρ.E i = ρ.E i * ρ.brk i + (2 : K) • ρ.E i := ρ.ext_P fun μ => by
  rw [mul_assoc, ρ.E_P, ← mul_assoc, brk_P, add_mul, mul_assoc, brk_P, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, ρ.E_P, ← add_smul, Pi.add_apply, root, hi]
  push_cast; rfl

theorem brk_F : ρ.brk i * ρ.F i = ρ.F i * ρ.brk i - (2 : K) • ρ.F i := ρ.ext_P fun μ => by
  rw [mul_assoc, ρ.F_P, ← mul_assoc, brk_P, sub_mul, mul_assoc, brk_P, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, ρ.F_P, ← sub_smul, Pi.sub_apply, root, hi]
  push_cast; rfl

theorem brk_pow_E {x : M} {c : ℤ} (h : ρ.brk i x = (c : K) • x) (r : ℕ) : ρ.brk i ((ρ.E i ^ r) x) = ((c + 2 * r : ℤ) : K) • (ρ.E i ^ r) x := by
  induction r with
  | zero => rw [pow_zero, Module.End.one_apply, h, Nat.cast_zero, mul_zero, add_zero]
  | succ r ih =>
    have h1 := LinearMap.congr_fun (ρ.brk_E hi) ((ρ.E i ^ r) x)
    rw [Module.End.mul_apply, LinearMap.add_apply, Module.End.mul_apply, ih, map_smul, LinearMap.smul_apply, ← add_smul] at h1
    rw [pow_succ', Module.End.mul_apply, h1]
    push_cast; ring_nf

theorem brk_pow_F {x : M} {c : ℤ} (h : ρ.brk i x = (c : K) • x) (r : ℕ) : ρ.brk i ((ρ.F i ^ r) x) = ((c - 2 * r : ℤ) : K) • (ρ.F i ^ r) x := by
  induction r with
  | zero => rw [pow_zero, Module.End.one_apply, h, Nat.cast_zero, mul_zero, sub_zero]
  | succ r ih =>
    have h1 := LinearMap.congr_fun (ρ.brk_F hi) ((ρ.F i ^ r) x)
    rw [Module.End.mul_apply, LinearMap.sub_apply, Module.End.mul_apply, ih, map_smul, LinearMap.smul_apply, ← sub_smul] at h1
    rw [pow_succ', Module.End.mul_apply, h1]
    push_cast; ring_nf

omit hi

/-- A nonzero integer is a unit. -/
theorem isUnit_int [Algebra ℚ K] {n : ℤ} (h : n ≠ 0) : IsUnit (n : K) := by
  have := (isUnit_iff_ne_zero.2 (Int.cast_ne_zero.2 h : (n : ℚ) ≠ 0)).map (algebraMap ℚ K)
  rwa [map_intCast] at this

/-- The projection to the eigenvalue `c` of `H`. -/
def eigP (i : I) (c : ℤ) : Module.End K M := ∑ ν ∈ ρ.S, if ν i = c then ρ.P ν else 0

theorem eigP_apply [Algebra ℚ K] {y : M} {c : ℤ} (h : ρ.brk i y = (c : K) • y) (c' : ℤ) : ρ.eigP i c' y = if c = c' then y else 0 := by
  have h1 : ∀ ν : I → ℤ, ν i ≠ c → ρ.P ν y = 0 := fun ν hν => by
    have h2 := LinearMap.congr_fun (ρ.P_brk i ν) y
    rw [Module.End.mul_apply, h, map_smul, LinearMap.smul_apply] at h2
    have h3 : ((ν i : K) - c) • ρ.P ν y = 0 := by rw [sub_smul, h2, sub_self]
    rw [← Int.cast_sub] at h3
    exact (isUnit_int (K := K) (sub_ne_zero.2 hν)).smul_eq_zero.1 h3
  rw [eigP, LinearMap.sum_apply]
  split_ifs with hc
  · subst hc
    refine Eq.trans (Finset.sum_congr rfl fun ν _ => ?_) ((LinearMap.sum_apply _ _ _).symm.trans (LinearMap.congr_fun ρ.P_sum y))
    split_ifs with h2
    · rfl
    · rw [h1 ν h2]; rfl
  · refine Finset.sum_eq_zero fun ν _ => ?_
    split_ifs with h2
    · exact h1 ν fun h3 => hc (h3.symm.trans h2)
    · rfl

theorem divPow_one [Algebra ℚ K] {A : Type*} [Ring A] [Algebra K A] (x : A) (r : ℕ) : divPow (1 : K) 1 x r = TruncExpLog.dpOne K r • x ^ r := by
  have h : qfactOf (1 : K) 1 r = r.factorial := by
    induction r with
    | zero => simp [qfactOf]
    | succ r ih => rw [qfactOf_succ, ih, QOU.SchurWeyl.PolyGl.qintOf_at_one, Nat.factorial_succ]; push_cast; ring
  rw [divPow, h]
  have h1 := TruncExpLog.factorial_mul_dpOne (k := K) r
  exact congrArg (· • _) (Ring.inverse_unit (⟨r.factorial, TruncExpLog.dpOne K r, h1, (mul_comm _ _).trans h1⟩ : Kˣ))

theorem lusztigT_one [Algebra ℚ K] (hi : a i i = 2) {N : ℕ} (hF : ρ.F i ^ N = 0)
    (hT : ∀ x, expSum (ρ.E i) N (expSum (-ρ.F i) N (expSum (ρ.E i) N (ρ.brk i x))) = -ρ.brk i (expSum (ρ.E i) N (expSum (-ρ.F i) N (expSum (ρ.E i) N x)))) :
    ρ.lusztigT N i = expSum (ρ.E i) N * expSum (-ρ.F i) N * expSum (ρ.E i) N := LinearMap.ext fun x => by
  set T := expSum (ρ.E i) N * expSum (-ρ.F i) N * expSum (ρ.E i) N with hTdef
  refine ρ.weight_induction (p := fun x => ρ.lusztigT N i x = T x) (by simp only [map_zero]) (fun x y hx hy => by simp only [map_add] at hx hy ⊢; rw [hx, hy]) (fun μ x hx => ?_) x
  beta_reduce
  have hH : ρ.brk i x = (μ i : K) • x := by
    have := LinearMap.congr_fun (ρ.brk_P i μ) x
    rwa [Module.End.mul_apply, LinearMap.smul_apply, hx] at this
  let c : ℕ → K := TruncExpLog.dpOne K
  let u : ℕ → ℕ → ℕ → M := fun j k b => (c j * (c b * (-1) ^ b) * c k) • (ρ.E i ^ j) ((ρ.F i ^ b) ((ρ.E i ^ k) x))
  have hu : ∀ j k b, ρ.brk i (u j k b) = ((μ i + 2 * k - 2 * b + 2 * j : ℤ) : K) • u j k b := fun j k b => by
    rw [map_smul, ρ.brk_pow_E hi (ρ.brk_pow_F hi (ρ.brk_pow_E hi hH k) b) j, smul_comm]
  have hex : ∀ (z : Module.End K M) (y : M), expSum z N y = ∑ r ∈ Finset.range N, c r • (z ^ r) y := fun z y => by
    rw [expSum_eq, LinearMap.sum_apply]; rfl
  have h1 : T x = ∑ j ∈ Finset.range N, ∑ k ∈ Finset.range N, ∑ b ∈ Finset.range N, u j k b := by
    rw [hTdef, Module.End.mul_apply, Module.End.mul_apply, hex (ρ.E i) x, hex, hex]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm, map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [map_sum, Finset.smul_sum, map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h5 : ∀ y, ((-ρ.F i) ^ b) y = ((-1 : K) ^ b) • (ρ.F i ^ b) y := fun y => by
      rw [← neg_one_smul K, smul_pow, LinearMap.smul_apply]
    simp only [map_smul, h5, smul_smul, u]
    refine congrArg (· • _) ?_
    ring
  have h2 : ρ.brk i (T x) = ((-μ i : ℤ) : K) • T x := by
    have := hT x
    rw [hH] at this
    simp only [map_smul] at this
    rw [eq_neg_iff_add_eq_zero, add_comm, ← eq_neg_iff_add_eq_zero] at this
    rw [Int.cast_neg, neg_smul]; exact this
  have h3 : T x = ∑ j ∈ Finset.range N, ∑ k ∈ Finset.range N, ∑ b ∈ Finset.range N, if μ i + 2 * k - 2 * b + 2 * j = -μ i then u j k b else 0 := by
    refine ((ρ.eigP_apply h2 (-μ i)).trans (if_pos rfl)).symm.trans ?_
    rw [h1, map_sum]; refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_sum]; refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_sum]; exact Finset.sum_congr rfl fun b _ => ρ.eigP_apply (hu j k b) _
  rw [h3, ρ.lusztigT_weight N i hx, one_pow, inv_one, Units.val_one, wop, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hz : ∀ b, N ≤ b → u j k b = 0 := fun b hb => by
    simp only [u]; rw [pow_eq_zero_of_le hb hF, LinearMap.zero_apply, map_zero, smul_zero]
  split_ifs with h0
  · have h4 : ((-(1 : K)) ^ ((j : ℤ) + k + μ i).toNat * 1 ^ (j * k)) • (divPow (1 : K) 1 (ρ.E i) j * divPow (1 : K) 1 (ρ.F i) ((j : ℤ) + k + μ i).toNat * divPow (1 : K) 1 (ρ.E i) k) x =
        u j k ((j : ℤ) + k + μ i).toNat := by
      rw [divPow_one, divPow_one, divPow_one, one_pow, mul_one, Module.End.mul_apply, Module.End.mul_apply]
      simp only [LinearMap.smul_apply, map_smul, smul_smul]
      refine congrArg (· • _) ?_
      simp only [c]; ring
    refine h4.trans ?_
    by_cases hb : ((j : ℤ) + k + μ i).toNat < N
    · rw [Finset.sum_eq_single_of_mem _ (Finset.mem_range.2 hb) fun b _ hb' => if_neg fun h => hb' (by omega), if_pos (by omega)]
    · rw [hz _ (not_lt.1 hb)]
      refine (Finset.sum_eq_zero fun b hb' => if_neg fun h => ?_).symm
      rw [Finset.mem_range] at hb'; omega
  · exact (Finset.sum_eq_zero fun b _ => if_neg fun h => by omega).symm

/-- In a weight module some power of `F_i` vanishes. -/
theorem exists_pow_F (hi : a i i = 2) : ∃ N, ρ.F i ^ N = 0 := by
  obtain ⟨B, hB⟩ := (ρ.S.image fun ν => |ν i|).exists_le
  have h1 : ∀ (n : ℕ) (μ : I → ℤ), ρ.F i ^ n * ρ.P μ = ρ.P (μ - n • root a i) * ρ.F i ^ n := fun n => by
    induction n with
    | zero => intro μ; rw [pow_zero, one_mul, mul_one, zero_smul, sub_zero]
    | succ n ih => intro μ; rw [pow_succ', mul_assoc, ih, ← mul_assoc, ρ.F_P, mul_assoc, succ_nsmul, sub_sub]
  refine ⟨B.toNat + 1, ρ.ext_P fun μ => ?_⟩
  rw [h1, zero_mul]
  by_cases hμ : μ ∈ ρ.S
  · rw [ρ.P_eq_zero (μ := μ - (B.toNat + 1) • root a i) (fun h => ?_), zero_mul]
    have h2 := hB _ (Finset.mem_image_of_mem _ hμ)
    have h3 := hB _ (Finset.mem_image_of_mem _ h)
    rw [Pi.sub_apply, Pi.smul_apply, root, hi, nsmul_eq_mul] at h3
    push_cast at h3
    have h4 := Int.self_le_toNat B
    rw [abs_le] at h2 h3
    omega
  · rw [← h1, ρ.P_eq_zero hμ, mul_zero]

end QuantumWeight.QWt
