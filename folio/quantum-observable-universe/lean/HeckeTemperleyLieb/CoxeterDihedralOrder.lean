import HeckeTemperleyLieb.CoxeterGeometricRepresentationFull
import HeckeTemperleyLieb.CoxeterRankTwo

/-!
# `σᵢσⱼ` has order exactly `M i j` — `DihedralExact`, for every Coxeter system

This module proves that for every Coxeter system `(M, W)` and distinct simple
generators `i ≠ j`:
1. **`dihedralExact_full`**: no positive power `(σᵢσⱼ)^k` with `0 < k < M i j`
   is equal to `1` (`QOU.Machinery.CoxeterRankTwo.DihedralExact`).
2. **`bond_ne_zero_of_pow_eq_one`**: if `(σᵢσⱼ)^k = 1` for some `k > 0`, then
   `M i j ≠ 0` (at an infinite bond `M i j = 0`, `fᵢfⱼ` acts as an unipotent
   shear of infinite order in characteristic zero).

## Cyclotomic Chebyshev Orbit Identity

Along the orbit `xSeq k = ⟨αᵢ, (fᵢfⱼ)^k αᵢ⟩` in `GeomField = AlgebraicClosure ℚ`,
eliminating `ySeq` from `formLin_i_pair` and `formLin_j_pair` yields the
two-step Chebyshev recursion

    x (k + 2) = (4c² - 2) · x (k + 1) - x k.

At finite off-diagonal bond order `m ≥ 2`, `c = -(ζ + ζ⁻¹) / 2` where `ζ` is a
primitive `(2m)`-th root of unity and `ω = ζ²` is a primitive `m`-th root of
unity. Since `4c² - 2 = ω + ω⁻¹`, `x 0 = 1 = (ω⁰ + ω⁻⁰) / 2`, and
`x 1 = 2c² - 1 = (ω + ω⁻¹) / 2`, two-step uniqueness gives

    xSeq k = (ω^k + (ω⁻¹)^k) / 2   for every k : ℕ.

If `(fᵢfⱼ)^k = 1`, then `xSeq k = 1`, hence `(ω^k - 1)² = 0` and `ω^k = 1`,
which is impossible for `0 < k < m` because `ζ^(2k) ≠ 1` for `0 < 2k < 2m`.

-- Ref: [bourbaki1968] Groupes et algèbres de Lie, Ch. V §4
-- Ref: [humphreys1990] Reflection Groups and Coxeter Groups, §5.3–5.4
-/

namespace QOU.Machinery.CoxeterDihedralOrder

open CoxeterSystem
open QOU.Machinery.HeckeGeneral QOU.Machinery.CoxeterParabolic
open QOU.Machinery.CoxeterRankTwo

variable {B : Type*} {M : CoxeterMatrix B}

/-! ## A two-step recursion is determined by its first two terms -/

private theorem two_step_eq' (T : GeomField) (u v : ℕ → GeomField)
    (hu : ∀ k, u (k + 2) = T * u (k + 1) - u k)
    (hv : ∀ k, v (k + 2) = T * v (k + 1) - v k)
    (h0 : u 0 = v 0) (h1 : u 1 = v 1) : ∀ k, u k = v k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => exact h0
    | 1 => exact h1
    | (k + 2) => rw [hu, hv, ih (k + 1) (by omega), ih k (by omega)]

/-! ## The scalar pair along the orbit of `αᵢ` -/

variable (M) in
/-- `xSeq i j k = ⟨αᵢ, (fᵢfⱼ)^k αᵢ⟩` in `GeomField`. -/
noncomputable def xSeq (i j : B) (k : ℕ) : GeomField :=
  formLin M i (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1))

variable (M) in
/-- `ySeq i j k = ⟨αⱼ, (fᵢfⱼ)^k αᵢ⟩` in `GeomField`. -/
noncomputable def ySeq (i j : B) (k : ℕ) : GeomField :=
  formLin M j (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1))

theorem xSeq_succ (i j : B) (k : ℕ) :
    xSeq M i j (k + 1) = -(xSeq M i j k) + 2 * bilinCoeff M i j * ySeq M i j k := by
  show formLin M i (((reflEnd M i * reflEnd M j) ^ (k + 1)) _) = _
  rw [pow_succ']
  exact formLin_i_pair M i j _

theorem ySeq_succ (i j : B) (k : ℕ) :
    ySeq M i j (k + 1)
      = -(2 * bilinCoeff M i j) * xSeq M i j k
        + (4 * bilinCoeff M i j ^ 2 - 1) * ySeq M i j k := by
  show formLin M j (((reflEnd M i * reflEnd M j) ^ (k + 1)) _) = _
  rw [pow_succ']
  exact formLin_j_pair M i j _

/-- **The Chebyshev recursion.** Eliminating `ySeq` between the two first-order
relations leaves a single two-step recursion with `T = 4c² - 2`. -/
theorem xSeq_two_step (i j : B) (k : ℕ) :
    xSeq M i j (k + 2)
      = (4 * bilinCoeff M i j ^ 2 - 2) * xSeq M i j (k + 1) - xSeq M i j k := by
  have e1 := xSeq_succ (M := M) i j (k + 1)
  have e2 := ySeq_succ (M := M) i j k
  have e3 := xSeq_succ (M := M) i j k
  rw [e1, e2]
  linear_combination (1 - 4 * bilinCoeff M i j ^ 2) * e3

/-! ## Initial data -/

@[simp] theorem xSeq_zero (i j : B) : xSeq M i j 0 = 1 := by
  show formLin M i (((reflEnd M i * reflEnd M j) ^ 0) _) = _
  rw [pow_zero]
  show formLin M i (Finsupp.single i 1) = 1
  rw [formLin_single, bilinCoeff_diag, mul_one]

@[simp] theorem ySeq_zero (i j : B) : ySeq M i j 0 = bilinCoeff M i j := by
  show formLin M j (((reflEnd M i * reflEnd M j) ^ 0) _) = _
  rw [pow_zero]
  show formLin M j (Finsupp.single i 1) = _
  rw [formLin_single, mul_one, bilinCoeff_symm]

theorem xSeq_one (i j : B) : xSeq M i j 1 = 2 * bilinCoeff M i j ^ 2 - 1 := by
  have h := xSeq_succ (M := M) i j 0
  rw [xSeq_zero, ySeq_zero] at h
  rw [h]
  ring

/-! ## `xSeq` is the cyclotomic Chebyshev sequence `(ω^k + ω⁻ᵏ) / 2` -/

/-- **`⟨αᵢ, (fᵢfⱼ)^k αᵢ⟩ = (ω^k + (ω⁻¹)^k) / 2`** where `ω = (primRootTwoMul m)²`
is the primitive `m`-th root of unity associated with `M i j = m ≥ 1`. -/
theorem xSeq_eq_chebyshev {i j : B} (hij : i ≠ j) {m : ℕ} (hm : M i j = m)
    (hm1 : 1 ≤ m) (k : ℕ) :
    let ω := (primRootTwoMul m) ^ 2
    xSeq M i j k = (ω ^ k + (ω⁻¹) ^ k) / 2 := by
  set ζ := primRootTwoMul m
  have hζ : IsPrimitiveRoot ζ (2 * m) := primRootTwoMul_isPrimitiveRoot hm1
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hζinv : ζ * ζ⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hζ0)
  set ω := ζ ^ 2 with hω_def
  have hω0 : ω ≠ 0 := pow_ne_zero 2 hζ0
  have hωinv : ω * ω⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hω0)
  have hc : bilinCoeff M i j = -(ζ + ζ⁻¹) / 2 := by
    unfold bilinCoeff
    rw [if_neg hij, hm, if_neg (by omega : m ≠ 0)]
  have hT : 4 * bilinCoeff M i j ^ 2 - 2 = ω + ω⁻¹ := by
    rw [hc, hω_def, ← inv_pow]
    linear_combination 2 * hζinv
  show xSeq M i j k = (ω ^ k + (ω⁻¹) ^ k) / 2
  refine two_step_eq' (4 * bilinCoeff M i j ^ 2 - 2) (xSeq M i j)
    (fun n => (ω ^ n + (ω⁻¹) ^ n) / 2) (xSeq_two_step i j) ?_ ?_ ?_ k
  · intro n
    simp only [hT, pow_add, pow_one]
    linear_combination -((ω ^ n + (ω⁻¹) ^ n) / 2) * hωinv
  · (try dsimp only)
    rw [xSeq_zero]
    norm_num
  · (try dsimp only)
    rw [xSeq_one, pow_one, pow_one]
    linear_combination (1 / 2 : GeomField) * hT

/-! ## The order is exactly `M i j` -/

/-- **No smaller positive power of `fᵢfⱼ` is the identity.** -/
theorem reflEnd_pair_pow_ne_one {i j : B} (hij : i ≠ j) {m : ℕ} (hm : M i j = m)
    {k : ℕ} (hk : 0 < k) (hkm : k < m) :
    (reflEnd M i * reflEnd M j) ^ k ≠ 1 := by
  intro hpow
  have hm1 : 1 ≤ m := by omega
  set ζ := primRootTwoMul m
  have hζ : IsPrimitiveRoot ζ (2 * m) := primRootTwoMul_isPrimitiveRoot hm1
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  set ω := ζ ^ 2 with hω_def
  have hω0 : ω ≠ 0 := pow_ne_zero 2 hζ0
  have hx : xSeq M i j k = 1 := by
    have h0 : ((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1) = Finsupp.single i 1 := by
      rw [hpow]; rfl
    show formLin M i (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1)) = 1
    rw [h0, formLin_single, bilinCoeff_diag, mul_one]
  have hcheb : xSeq M i j k = (ω ^ k + (ω⁻¹) ^ k) / 2 := xSeq_eq_chebyshev hij hm hm1 k
  rw [hcheb] at hx
  have hu_inv : ω ^ k * (ω⁻¹) ^ k - 1 = 0 := by
    rw [← mul_pow, mul_inv_cancel₀ hω0, one_pow, sub_self]
  have hsq : (ω ^ k - 1) ^ 2 = 0 := by
    linear_combination 2 * ω ^ k * hx - hu_inv
  have hωk : ω ^ k = 1 := sub_eq_zero.mp (eq_zero_of_pow_eq_zero hsq)
  have hζ2k : ζ ^ (2 * k) = 1 := by
    rwa [hω_def, ← pow_mul] at hωk
  exact hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega) hζ2k

/-! ## The infinite-bond case: unipotent shear of infinite order -/

/-- At an infinite bond (`M i j = 0`) the scalar pair is constant `(1, -1)`. -/
theorem xSeq_ySeq_of_infinite {i j : B} (hij : i ≠ j) (hm : M i j = 0) :
    ∀ k : ℕ, xSeq M i j k = 1 ∧ ySeq M i j k = -1 := by
  have hc : bilinCoeff M i j = -1 := bilinCoeff_of_eq_zero hij hm
  intro k
  induction k with
  | zero => exact ⟨xSeq_zero i j, by rw [ySeq_zero, hc]⟩
  | succ k ih =>
    refine ⟨?_, ?_⟩
    · rw [xSeq_succ, ih.1, ih.2, hc]; ring
    · rw [ySeq_succ, ih.1, ih.2, hc]; ring

/-- **The shear.** At an infinite bond, one step adds `2αᵢ + 2αⱼ` to the orbit vector. -/
theorem orbit_succ_of_infinite {i j : B} (hij : i ≠ j) (hm : M i j = 0) (k : ℕ) :
    ((reflEnd M i * reflEnd M j) ^ (k + 1)) (Finsupp.single i 1)
      = ((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1)
        + Finsupp.single i 2 + Finsupp.single j 2 := by
  have hc : bilinCoeff M i j = -1 := bilinCoeff_of_eq_zero hij hm
  obtain ⟨hx, hy⟩ := xSeq_ySeq_of_infinite hij hm k
  rw [pow_succ', Module.End.mul_apply, reflEnd_pair_apply]
  have hxv : formLin M i (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1)) = 1 := hx
  have hyv : formLin M j (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1)) = -1 := hy
  rw [hxv, hyv, hc]
  norm_num
  abel

/-- **The `αᵢ`-coefficient along the orbit is `1 + 2k`.** -/
theorem orbit_coeff_of_infinite {i j : B} (hij : i ≠ j) (hm : M i j = 0) (k : ℕ) :
    (((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1)) i = 1 + 2 * (k : GeomField) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [orbit_succ_of_infinite hij hm k]
    simp only [Finsupp.add_apply, Finsupp.single_eq_same, ih]
    have hzero : (Finsupp.single j (2 : GeomField)) i = 0 :=
      Finsupp.single_eq_of_ne hij
    rw [hzero]
    push_cast
    ring

/-- **At an infinite bond, `fᵢfⱼ` has infinite order.** -/
theorem reflEnd_pair_pow_ne_one_of_infinite {i j : B} (hij : i ≠ j) (hm : M i j = 0)
    {k : ℕ} (hk : 0 < k) : (reflEnd M i * reflEnd M j) ^ k ≠ 1 := by
  intro hpow
  have h0 : ((reflEnd M i * reflEnd M j) ^ k) (Finsupp.single i 1) = Finsupp.single i 1 := by
    rw [hpow]; rfl
  have h1 := orbit_coeff_of_infinite hij hm k
  rw [h0, Finsupp.single_eq_same] at h1
  have h2k : (2 : GeomField) * (k : GeomField) = 0 := by linear_combination -h1
  have hk0 : (k : GeomField) = 0 :=
    (mul_eq_zero.mp h2k).resolve_left (by norm_num : (2 : GeomField) ≠ 0)
  exact (Nat.ne_of_gt hk) (Nat.cast_eq_zero.mp hk0)

/-! ## `DihedralExact`, in general -/

variable {W : Type*} [Group W]

private theorem reflEnd_pow_eq_one_of_simple (cs : CoxeterSystem M W) {i j : B} {k : ℕ}
    (hpow : (cs.simple i * cs.simple j) ^ k = 1) :
    (reflEnd M i * reflEnd M j) ^ k = 1 := by
  have h := congrArg (geomRepFull cs) hpow
  rw [map_pow, map_mul, geomRepFull_simple, geomRepFull_simple, map_one] at h
  exact h

/-- **`σᵢσⱼ` has order exactly `M i j`, in every Coxeter system.** -/
theorem dihedralExact_full (cs : CoxeterSystem M W) : DihedralExact cs :=
  fun _ _ hij _ hk hkm hpow =>
    reflEnd_pair_pow_ne_one hij rfl hk hkm (reflEnd_pow_eq_one_of_simple cs hpow)

/-- **A trivial positive power of `σᵢσⱼ` forces the bond order to be finite.** -/
theorem bond_ne_zero_of_pow_eq_one (cs : CoxeterSystem M W) {i j : B} (hij : i ≠ j)
    {k : ℕ} (hk : 0 < k) (hpow : (cs.simple i * cs.simple j) ^ k = 1) : M i j ≠ 0 :=
  fun h0 =>
    reflEnd_pair_pow_ne_one_of_infinite hij h0 hk (reflEnd_pow_eq_one_of_simple cs hpow)

end QOU.Machinery.CoxeterDihedralOrder
