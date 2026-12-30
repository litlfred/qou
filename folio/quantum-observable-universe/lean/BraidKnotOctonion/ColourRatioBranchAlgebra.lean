import BraidKnotOctonion.ColourCubicSquareRootModel

namespace QOU.BraidKnot.ColourRatioBranch

open PowerSeries QOU.Brings.ColourCubicMorse QOU.Brings.ColourCubicMorse.SquareRoot

/-- The colour tube cubic. -/
def T {R : Type*} [CommRing R] (c z : R) : R :=
  c ^ 3 + (4 * z + 1) * c ^ 2 + (6 * z ^ 2 + 3 * z + 1) * c + (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1)

/-- Its derivative in `c`. -/
def Tc {R : Type*} [CommRing R] (c z : R) : R := 3 * c ^ 2 + 2 * (4 * z + 1) * c + (6 * z ^ 2 + 3 * z + 1)

/-- Its derivative in `z`. -/
def Tz {R : Type*} [CommRing R] (c z : R) : R := 4 * c ^ 2 + (12 * z + 3) * c + 12 * z ^ 2 + 6 * z + 2

/-- The branch sextic. -/
def D {R : Type*} [CommRing R] (z : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

section ring
variable {R : Type*} [CommRing R] {r z : R}

theorem linear (h0 : T r z = 0) (h1 : Tc r z = 0) :
    (4 * z ^ 2 + 2 * z + 4) * r = -(12 * z ^ 3 + 9 * z ^ 2 + 11 * z + 8) := by
  unfold T at h0; unfold Tc at h1
  linear_combination 9 * h0 + (-3 * r - 4 * z - 1) * h1

theorem D_zero (h0 : T r z = 0) (h1 : Tc r z = 0) : D z = 0 := by
  unfold T at h0; unfold Tc at h1; unfold D
  linear_combination (-12 * r * z ^ 2 - 6 * r * z - 12 * r + 4 * z ^ 3 + 3 * z ^ 2 - 3 * z + 16) * h0 +
    (4 * r ^ 2 * z ^ 2 + 2 * r ^ 2 * z + 4 * r ^ 2 + 4 * r * z ^ 3 + 3 * r * z ^ 2 + 7 * r * z - 4 * r + 5 * z ^ 2 - 5 * z) * h1

theorem rho (h0 : T r z = 0) (h1 : Tc r z = 0) :
    200 * r = 10 * (16 * z ^ 5 + 56 * z ^ 4 + 51 * z ^ 3 + 56 * z ^ 2 + 21 * z) := by
  have hD := D_zero h0 h1
  unfold D at hD
  linear_combination (-48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 124 * z ^ 2 - 129 * z - 6) * linear h0 h1 +
    (12 * r * z + 14 * r + 36 * z ^ 2 + 51 * z + 3) * hD

theorem nonzero (h0 : T r z = 0) (h1 : Tc r z = 0) (h : r = 0) : (10 : R) = 0 := by
  unfold T at h0; unfold Tc at h1
  subst h
  linear_combination (9 - 18 * z) * h0 + (12 * z ^ 2 - 3 * z + 1) * h1

theorem smooth (h0 : T r z = 0) (h1 : Tc r z = 0) :
    (3 * r * z + 2 * r + 4 * z ^ 3 + 9 * z ^ 2 + 3 * z + 4) * Tz r z = 10 := by
  unfold T at h0; unfold Tc at h1; unfold Tz
  linear_combination -(-9 * r - 12 * z ^ 2 - 24 * z + 7) * h0 - (3 * r ^ 2 + 4 * r * z ^ 2 + 8 * r * z - 4 * r - 5 * z - 5) * h1

theorem morse (h0 : T r z = 0) (h1 : Tc r z = 0) :
    (15 * r * z - 5 * r - 12 * z ^ 3 + 9 * z ^ 2 - 12 * z - 15) * (6 * r + 2 * (4 * z + 1)) = 20 := by
  unfold T at h0; unfold Tc at h1
  linear_combination -(90 * r + 132 * z + 60) * h0 - (-30 * r ^ 2 - 84 * r * z - 30 * r - 72 * z ^ 2 - 78 * z - 10) * h1

/-- The sheets over the double cover `z + t²`. -/
theorem sheets (h0 : T r z = 0) (h1 : Tc r z = 0) (ha : IsUnit (6 * r + 2 * (4 * z + 1))) (hz : IsUnit (2 * Tz r z))
    (C₀ : R) (hC : C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z) :
    ∃ x y b : R⟦X⟧, (∀ Y, T Y (C z + X ^ 2) = (Y - x) * (Y - y) * (Y - b)) ∧
      constantCoeff x = r ∧ coeff 1 x = C₀ ∧ constantCoeff y = r ∧ coeff 1 y = -C₀ ∧
      constantCoeff b = -(4 * z + 1) - 2 * r ∧ y = rescale (-1) x ∧
      ∀ w : R, w * C₀ = r → X ^ 2 ∣ x * (C w - X) - y * (X + C w) := by
  obtain ⟨β, hβ⟩ := (isUnit_of_mul_isUnit_right hz).exists_right_inv
  have p0 : P (r + z) z = 0 := by rw [← h0]; unfold P T; ring
  have p1 : PX (r + z) z = 0 := by rw [← h1]; unfold PX Tc; ring
  have pb : Pz (r + z) z = Tz r z := by
    unfold Pz Tz; unfold Tc at h1; linear_combination -h1
  have ha' : IsUnit (2 * SquareRoot.a (r + z) z) := by convert ha using 1; unfold SquareRoot.a; ring
  have hb' : IsUnit (2 * SquareRoot.b (r + z) z) := by unfold SquareRoot.b; rwa [pb]
  have hm : SquareRoot.a (r + z) z * SquareRoot.b (r + z) z * (C₀ * β) ^ 2 = -1 := by
    unfold SquareRoot.b SquareRoot.a; rw [pb]
    linear_combination Tz r z * β ^ 2 * hC - (Tz r z * β + 1) * hβ
  have hZ : rescale (C₀ * β) (zser (r + z) z) = C z + X ^ 2 := by
    have e : (C (SquareRoot.a (r + z) z * SquareRoot.b (r + z) z * (C₀ * β) ^ 2) : R⟦X⟧) = -1 := by
      rw [hm, map_neg, map_one]
    have hc : ∀ s : R, rescale (C₀ * β) (C s) = C s := fun s => by
      ext n; rw [coeff_rescale, coeff_C]; split_ifs with h <;> simp [h]
    simp only [zser, map_sub, map_mul, map_pow, hc, rescale_X]
    simp only [map_mul, map_pow] at e
    linear_combination -X ^ 2 * e
  have hs : ∀ s : R⟦X⟧, coeff 1 (rescale (C₀ * β) s) = C₀ * β * coeff 1 s := fun s => by
    rw [coeff_rescale, pow_one]
  have hk : ∀ s : R⟦X⟧, constantCoeff (rescale (C₀ * β) s) = constantCoeff s := fun s => by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, pow_zero, one_mul, coeff_zero_eq_constantCoeff_apply]
  have hw : coeff 0 (w (r + z) z) = 1 := by
    rw [coeff_zero_eq_constantCoeff_apply]; exact (w_spec ha').1
  have hp : coeff 1 (sheetPlus (r + z) z) = SquareRoot.b (r + z) z := by
    rw [sheetPlus, map_add, coeff_C, mul_assoc, coeff_C_mul, coeff_succ_X_mul, hw]; simp
  have hq : coeff 1 (sheetMinus (r + z) z) = -SquareRoot.b (r + z) z := by
    rw [sheetMinus, σ_apply, coeff_rescale, hp]; ring
  have hZ1 : coeff 1 (C z + X ^ 2 : R⟦X⟧) = 0 := by simp [coeff_X_pow]
  have hZ0 : constantCoeff (C z + X ^ 2 : R⟦X⟧) = z := by simp
  have hbb : C₀ * β * SquareRoot.b (r + z) z = C₀ := by
    unfold SquareRoot.b; rw [pb]; linear_combination C₀ * hβ
  have hx0 : constantCoeff (rescale (C₀ * β) (sheetPlus (r + z) z) - (C z + X ^ 2)) = r := by
    rw [map_sub, hk, constantCoeff_sheetPlus, hZ0]; ring
  have hy0 : constantCoeff (rescale (C₀ * β) (sheetMinus (r + z) z) - (C z + X ^ 2)) = r := by
    rw [map_sub, hk, constantCoeff_sheetMinus, hZ0]; ring
  have hx1 : coeff 1 (rescale (C₀ * β) (sheetPlus (r + z) z) - (C z + X ^ 2)) = C₀ := by
    rw [map_sub, hs, hp, hZ1, hbb, sub_zero]
  have hy1 : coeff 1 (rescale (C₀ * β) (sheetMinus (r + z) z) - (C z + X ^ 2)) = -C₀ := by
    rw [map_sub, hs, hq, hZ1, mul_neg, hbb, sub_zero]
  refine ⟨rescale (C₀ * β) (sheetPlus (r + z) z) - (C z + X ^ 2), rescale (C₀ * β) (sheetMinus (r + z) z) - (C z + X ^ 2),
    rescale (C₀ * β) (thirdSheet (r + z) z) - (C z + X ^ 2), fun Y => ?_, hx0, hx1, hy0, hy1, ?_, ?_, fun w hw => ?_⟩
  · have hthird : rescale (C₀ * β) (thirdSheet (r + z) z) = -(C z + X ^ 2 + 1) -
        rescale (C₀ * β) (sheetPlus (r + z) z) - rescale (C₀ * β) (sheetMinus (r + z) z) := by
      rw [thirdSheet, map_sub, map_sub, map_neg, map_add, map_one, hZ]
    have hν : (-(SquareRoot.a (r + z) z * SquareRoot.b (r + z) z * (C₀ * β))) * (C₀ * β) = 1 := by linear_combination -hm
    have k := congrArg (rescale (C₀ * β)) (cubic_factor p0 p1 ha' hb'
      (rescale (-(SquareRoot.a (r + z) z * SquareRoot.b (r + z) z * (C₀ * β))) (Y + (C z + X ^ 2))))
    rw [P_map, hZ, map_mul, map_mul, map_sub, map_sub, map_sub, rescale_rescale, hν, rescale_one, RingHom.id_apply] at k
    have e : T Y (C z + X ^ 2) = P (Y + (C z + X ^ 2)) (C z + X ^ 2) := by unfold T P; ring
    rw [e, k]; ring
  · rw [map_sub, hk, constantCoeff_thirdSheet, hZ0]; unfold SquareRoot.a; ring
  · have hZs : rescale (-1 : R) (C z + X ^ 2) = C z + X ^ 2 := by
      have hc : rescale (-1 : R) (C z) = C z := by
        ext n; rw [coeff_rescale, coeff_C]; split_ifs with h <;> simp [h]
      rw [map_add, map_pow, rescale_X, hc, map_neg, map_one]; ring
    rw [map_sub, hZs, rescale_rescale, sheetMinus, σ_apply, rescale_rescale, mul_comm (-1 : R)]
  · rw [X_pow_dvd_iff]
    intro m hm2
    interval_cases m
    · rw [coeff_zero_eq_constantCoeff_apply, map_sub, map_mul, map_mul, hx0, hy0]
      simp
    · have h0x := hx0
      have h0y := hy0
      rw [← coeff_zero_eq_constantCoeff_apply] at h0x h0y
      rw [map_sub, coeff_mul, coeff_mul]
      simp only [Finset.Nat.antidiagonal_succ, Finset.Nat.antidiagonal_zero, Finset.sum_cons, Finset.map_singleton,
        Finset.sum_singleton, Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map, Nat.succ_eq_add_one, zero_add]
      have q0 : coeff 0 (C w - X : R⟦X⟧) = w := by simp
      have q1 : coeff 1 (C w - X : R⟦X⟧) = -1 := by simp
      have q2 : coeff 0 (X + C w : R⟦X⟧) = w := by simp
      have q3 : coeff 1 (X + C w : R⟦X⟧) = 1 := by simp
      simp only [Function.Embedding.refl_apply, q0, q1, q2, q3, h0x, h0y, hx1, hy1]
      linear_combination 2 * hw

/-- `ϖ²` in terms of `z`, up to the factor `20`. -/
theorem omega_sq (h0 : T r z = 0) (h1 : Tc r z = 0) {C₀ w : R} (hC : C₀ ^ 2 * (3 * r + 4 * z + 1) = -Tz r z) (hw : w * C₀ = r) :
    20 * w ^ 2 = -48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 84 * z ^ 2 - 79 * z + 4 := by
  have hs := smooth h0 h1
  have e : w ^ 2 * Tz r z = -r ^ 2 * (3 * r + 4 * z + 1) := by
    linear_combination w ^ 2 * hC - (w * C₀ + r) * (3 * r + 4 * z + 1) * hw
  unfold T at h0; unfold Tc at h1
  linear_combination -2 * w ^ 2 * hs + 2 * (3 * r * z + 2 * r + 4 * z ^ 3 + 9 * z ^ 2 + 3 * z + 4) * e +
    (-36 * r * z ^ 2 - 90 * r * z + 6 * r - 72 * z ^ 3 - 96 * z ^ 2 + 65 * z - 7) * h0 +
    (12 * r ^ 2 * z ^ 2 + 24 * r ^ 2 * z - 6 * r ^ 2 + 32 * r * z ^ 3 + 66 * r * z ^ 2 - 13 * r * z - 5 * r + 48 * z ^ 4 +
      84 * z ^ 3 - 4 * z ^ 2 + 19 * z + 3) * h1

/-- The sextic of `ϖ²`, up to the factor `64000000`. -/
theorem omega_sextic {w : R} (hD : D z = 0) (h : 20 * w = -48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 84 * z ^ 2 - 79 * z + 4) :
    64000000 * (32 * w ^ 6 - 135 * w ^ 4 + 100 * w ^ 2 + 100) = 0 := by
  have hy : 80 * (5 * w ^ 2) = 80 * (32 * z ^ 5 + 40 * z ^ 4 + 30 * z ^ 3 + 40 * z ^ 2 + 10 * z - 2) := by
    unfold D at hD
    linear_combination (20 * w + (-48 * z ^ 5 - 104 * z ^ 4 - 89 * z ^ 3 - 84 * z ^ 2 - 79 * z + 4)) * h +
      (144 * z ^ 4 + 408 * z ^ 3 + 283 * z ^ 2 - 106 * z + 11) * hD
  have hq : 32 * (32 * z ^ 5 + 40 * z ^ 4 + 30 * z ^ 3 + 40 * z ^ 2 + 10 * z - 2) ^ 3 -
      675 * (32 * z ^ 5 + 40 * z ^ 4 + 30 * z ^ 3 + 40 * z ^ 2 + 10 * z - 2) ^ 2 +
      2500 * (32 * z ^ 5 + 40 * z ^ 4 + 30 * z ^ 3 + 40 * z ^ 2 + 10 * z - 2) + 12500 = 0 := by
    unfold D at hD
    linear_combination (65536 * z ^ 9 + 147456 * z ^ 8 + 126976 * z ^ 7 + 116736 * z ^ 6 + 79616 * z ^ 5 - 33536 * z ^ 4 -
      43456 * z ^ 3 + 3324 * z ^ 2 + 3064 * z + 284) * hD
  generalize 32 * z ^ 5 + 40 * z ^ 4 + 30 * z ^ 3 + 40 * z ^ 2 + 10 * z - 2 = y at hy hq
  linear_combination 512000 * hq + 6400 * (32 * ((5 * w ^ 2) ^ 2 + 5 * w ^ 2 * y + y ^ 2) - 675 * (5 * w ^ 2 + y) + 2500) * hy

/-- No root of the sextic of `ϖ²` has an inverse that is also a root. -/
theorem no_reciprocal {w v : R} (hv : w * v = 1) (h : 32 * w ^ 6 - 135 * w ^ 4 + 100 * w ^ 2 + 100 = 0)
    (h' : 32 * v ^ 6 - 135 * v ^ 4 + 100 * v ^ 2 + 100 = 0) : (415925524 : R) = 0 := by
  have g : 32 - 135 * w ^ 2 + 100 * w ^ 4 + 100 * w ^ 6 = 0 := by
    have e2 : w ^ 2 * v ^ 2 = 1 := by rw [← mul_pow, hv, one_pow]
    have e4 : w ^ 4 * v ^ 4 = 1 := by rw [← mul_pow, hv, one_pow]
    have e6 : w ^ 6 * v ^ 6 = 1 := by rw [← mul_pow, hv, one_pow]
    linear_combination w ^ 6 * h' - 32 * e6 + 135 * w ^ 2 * e4 - 100 * w ^ 4 * e2
  linear_combination (-847500 * w ^ 4 + 584500 * w ^ 2 + 3348525) * h + (271200 * w ^ 4 - 1602365 * w ^ 2 + 2533532) * g

end ring
end QOU.BraidKnot.ColourRatioBranch
