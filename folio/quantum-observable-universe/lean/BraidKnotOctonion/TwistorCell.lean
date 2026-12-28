import BraidKnotOctonion.TwistorSymplectic
import BraidKnotOctonion.FlagCell
import Mathlib.LinearAlgebra.Pi

/-!
# The affine cell of the twistor space `Sp(2)/U(1)Sp(1)`

The point of `g` in `Sp(2)` is the coset of `g`. It is the complex line of the first column
`col4 g` in `ℂ⁴`. When the first coordinate of `col4 g` is not zero (`cell`), the point has the
three coordinates `coordC g`. For real factors `s` and `t` that normalise the columns, `cellSect`
is an element of `Sp(2)` over the point with the coordinates `x`.

`injective_sepM`: the projection to the first column determines the point. `exists_den`: each
translate of the affine cell meets the affine cell.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion

open MathlibExt.TwistorFrame

open Flag (C3 ofC inv_mul_mul)

open MathlibExt.FlagFrame (funext3)

/-- The twistor space. -/
def TwistM : Type := Sp2 ⧸ U1Sp1

noncomputable instance : MulAction Sp2 TwistM := inferInstanceAs (MulAction Sp2 (Sp2 ⧸ U1Sp1))

/-- The point of an element of `Sp(2)`. -/
def point (g : Sp2) : TwistM := QuotientGroup.mk g

theorem point_eq {g h : Sp2} : point g = point h ↔ g⁻¹ * h ∈ U1Sp1 := QuotientGroup.eq

theorem smul_point (g h : Sp2) : g • point h = point (g * h) := rfl

theorem exists_point (x : TwistM) : ∃ g, point g = x := QuotientGroup.mk_surjective x

/-- The coordinates of a point from the first column of a matrix. -/
noncomputable def coordC (g : Sp2) : C3 :=
  ![(col4 g 0)⁻¹ * col4 g 1, (col4 g 0)⁻¹ * col4 g 2, (col4 g 0)⁻¹ * col4 g 3]

/-- The matrices of the affine cell. -/
def cell : Set Sp2 := {g | col4 g 0 ≠ 0}

theorem coordC_of_col {g : Sp2} {s : ℂ} (hs : s ≠ 0) {p : C4} (h0 : col4 g = s • p) :
    coordC g = ![(p 0)⁻¹ * p 1, (p 0)⁻¹ * p 2, (p 0)⁻¹ * p 3] := by
  have e (i : Fin 4) : col4 g i = p i * s := (congrFun h0 i).trans (mul_comm _ _)
  rw [coordC, e, e, e, e, inv_mul_mul hs, inv_mul_mul hs, inv_mul_mul hs]

theorem factor_ne {g t : Sp2} (ht : t ∈ U1Sp1) : cz (t.1 0 0) ≠ 0 := fun h => by
  have h1 := (col4_mul_mem g ht).2
  rw [h, zero_mul] at h1
  exact zero_ne_one h1

theorem coordC_mul (g t : Sp2) (ht : t ∈ U1Sp1) : coordC (g * t) = coordC g := by
  rw [coordC_of_col (factor_ne (g := g) ht) (col4_mul_mem g ht).1]; rfl

theorem mem_cell_mul (g t : Sp2) (ht : t ∈ U1Sp1) : g * t ∈ cell ↔ g ∈ cell := by
  change col4 (g * t) 0 ≠ 0 ↔ col4 g 0 ≠ 0
  rw [(col4_mul_mem g ht).1]
  exact mul_ne_zero_iff_left (factor_ne (g := g) ht)

/-- The coordinates of a point. -/
noncomputable def coordM : TwistM → E6 :=
  Quotient.lift (fun g => ofC (coordC g)) fun a b h => by
    have h1 : a⁻¹ * b ∈ U1Sp1 := QuotientGroup.leftRel_apply.mp h
    change ofC (coordC a) = ofC (coordC b)
    rw [← coordC_mul a _ h1, mul_inv_cancel_left]

/-- The affine cell. -/
def cellM : Set TwistM := point '' cell

theorem point_mem_cellM (g : Sp2) : point g ∈ cellM ↔ g ∈ cell := by
  refine ⟨fun ⟨a, ha, h⟩ => ?_, fun h => ⟨g, h, rfl⟩⟩
  have h1 := (mem_cell_mul a _ (point_eq.mp h)).mpr ha
  rwa [mul_inv_cancel_left] at h1

theorem ptZ_coordC {g : Sp2} (h : g ∈ cell) : ptZ (coordC g) = (col4 g 0)⁻¹ • col4 g :=
  funext4 (inv_mul_cancel₀ h).symm rfl rfl rfl

/-! ## The section -/

/-- The square of the length of the first quaternion of `Z`. -/
noncomputable def lenA (x : C3) : ℝ := 1 + Complex.normSq (x 0)

/-- The square of the length of `Z`. -/
noncomputable def lenZ (x : C3) : ℝ := lenA x + (Complex.normSq (x 1) + Complex.normSq (x 2))

theorem lenA_pos (x : C3) : 0 < lenA x := by
  have := Complex.normSq_nonneg (x 0)
  rw [lenA]; linarith

theorem lenZ_pos (x : C3) : 0 < lenZ x := by
  have := lenA_pos x; have := Complex.normSq_nonneg (x 1); have := Complex.normSq_nonneg (x 2)
  rw [lenZ]; linarith

theorem lenZ_eq (x : C3) : (lenZ x : ℂ) = om (ptZ x) (jhat (ptZ x)) := by
  simp [lenZ, lenA, om, jhat, ptZ, Complex.normSq_eq_conj_mul_self]
  ring

/-- The matrix with the columns `(s p, s q)` and `(-t p q̄, t |p|²)`, where `p` and `q` are the
quaternions of `Z`. -/
noncomputable def frameRows (x : C3) (s t : ℝ) : Fin 2 → Fin 2 → ℍ[ℝ] :=
  ![![ofCC s (s * x 0), ofCC (-(t * (star (x 1) + star (x 0) * x 2)))
      (-(t * (x 0 * star (x 1) - x 2)))],
    ![ofCC (s * x 1) (s * x 2), ofCC (t * lenA x) 0]]

theorem mem_iff : ∀ A, A ∈ Sp2 ↔ star A * A = 1 ∧ A * star A = 1 := fun _ => unitary.mem_iff

theorem lenA_cast (x : C3) : (lenA x : ℂ) = 1 + x 0 * star (x 0) := by
  rw [lenA, Complex.ofReal_add, ← Complex.mul_conj, Complex.ofReal_one]; rfl

theorem lenZ_cast (x : C3) :
    (lenZ x : ℂ) = lenA x + (x 1 * star (x 1) + x 2 * star (x 2)) := by
  rw [lenZ, Complex.ofReal_add, Complex.ofReal_add, ← Complex.mul_conj, ← Complex.mul_conj]; rfl

theorem star_cast (r : ℝ) : star (r : ℂ) = r := Complex.conj_ofReal r

theorem frameRows_mem {x : C3} {s t : ℝ} (hs : s * s * lenZ x = 1) (ht : t * t * lenA x = s * s) :
    frameRows x s t ∈ Sp2 := by
  have hs := congrArg Complex.ofReal hs
  have ht := congrArg Complex.ofReal ht
  simp only [Complex.ofReal_mul, Complex.ofReal_one, lenZ_cast, lenA_cast] at hs ht
  refine (mem_iff _).2 ⟨?_, ?_⟩
  · funext i j
    change ∑ k, star (frameRows x s t k i) * frameRows x s t k j = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine cc_ext ?_ ?_ <;>
      simp [frameRows, cz_add, cw_add, cz_mul, cw_mul, cz_star, cw_star, cz_ofCC, cw_ofCC, cz_one,
        cw_one, cz_zero, cw_zero, lenA_cast] <;>
      (try simp only [starRingEnd_apply]) <;>
      first
        | ring1
        | linear_combination hs
        | linear_combination hs +
            ((x 1 * star (x 1) + x 2 * star (x 2)) + (1 + x 0 * star (x 0))) * ht
  · funext i j
    change ∑ k, frameRows x s t i k * star (frameRows x s t j k) = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine cc_ext ?_ ?_ <;>
      simp [frameRows, cz_add, cw_add, cz_mul, cw_mul, cz_star, cw_star, cz_ofCC, cw_ofCC, cz_one,
        cw_one, cz_zero, cw_zero, lenA_cast] <;>
      (try simp only [starRingEnd_apply]) <;>
      first
        | ring1
        | linear_combination hs + (x 1 * star (x 1) + x 2 * star (x 2)) * ht
        | linear_combination hs + (1 + x 0 * star (x 0)) * ht
        | linear_combination (star (x 1) + star (x 0) * x 2) * ht
        | linear_combination (-(star (x 1) + star (x 0) * x 2)) * ht
        | linear_combination (x 0 * star (x 1) - x 2) * ht
        | linear_combination (-(x 0 * star (x 1) - x 2)) * ht
        | linear_combination (x 1 + x 0 * star (x 2)) * ht
        | linear_combination (-(x 1 + x 0 * star (x 2))) * ht

/-- The element of `Sp(2)` over a point of the affine cell. -/
noncomputable def cellSect (x : C3) (s t : ℝ) (hs : s * s * lenZ x = 1)
    (ht : t * t * lenA x = s * s) : Sp2 := ⟨frameRows x s t, frameRows_mem hs ht⟩

section Section

variable (x : C3) {s t : ℝ} (hs : s * s * lenZ x = 1) (ht : t * t * lenA x = s * s)

theorem col4_sect : col4 (cellSect x s t hs ht) = (s : ℂ) • ptZ x := by
  refine funext4 ?_ ?_ ?_ ?_
  · exact (mul_one _).symm
  · exact cw_ofCC _ _
  · exact cz_ofCC _ _
  · exact cw_ofCC _ _

theorem coordC_mul_sect (g : Sp2) : coordC (g * cellSect x s t hs ht) =
    actZ (lin4 g) (lin4 g (ptZ x) 0)⁻¹ x :=
  coordC_of_col (Flag.factor_ne hs) (by rw [col4_mul, col4_sect, map_smul])

theorem coordC_sect : coordC (cellSect x s t hs ht) = x := by
  rw [coordC_of_col (Flag.factor_ne hs) (col4_sect x hs ht)]
  refine funext3 ?_ ?_ ?_ <;> simp [ptZ]

theorem mul_sect_mem (g : Sp2) : g * cellSect x s t hs ht ∈ cell ↔ lin4 g (ptZ x) 0 ≠ 0 := by
  change col4 (g * cellSect x s t hs ht) 0 ≠ 0 ↔ _
  rw [col4_mul, col4_sect, map_smul]
  exact mul_ne_zero_iff_left (Flag.factor_ne hs)

theorem cellSect_mem : cellSect x s t hs ht ∈ cell := by
  change col4 (cellSect x s t hs ht) 0 ≠ 0
  rw [col4_sect]
  exact mul_ne_zero (Flag.factor_ne hs) one_ne_zero

end Section

theorem mk_sect_coordC {s t : ℝ} {g : Sp2} (h : g ∈ cell) (hs : s * s * lenZ (coordC g) = 1)
    (ht : t * t * lenA (coordC g) = s * s) :
    point (cellSect (coordC g) s t hs ht) = point g := by
  refine (point_eq.mpr (inv_mul_mem (a := (s : ℂ) * (col4 g 0)⁻¹) ?_)).symm
  rw [col4_sect, ptZ_coordC h, smul_smul]

theorem cellSect_zero_mem {s t : ℝ} (hs : s * s * lenZ 0 = 1) (ht : t * t * lenA 0 = s * s) :
    cellSect 0 s t hs ht ∈ U1Sp1 := by
  refine mem_of_col (a := s) ?_
  rw [col4_sect]
  refine congrArg _ (funext4 ?_ ?_ ?_ ?_) <;> simp [ptZ]

/-! ## The projection to the first column -/

theorem col4_ne (g : Sp2) : ∃ i, col4 g i ≠ 0 := by
  by_contra h
  push_neg at h
  have h1 := col4_norm g
  rw [om, h 0, h 1, h 2, h 3] at h1
  simp at h1

theorem proportional {x y : C4} (hx : ∃ i, x i ≠ 0)
    (h : ∀ i j, x i * star (x j) = y i * star (y j)) : ∃ a : ℂ, x = a • y := by
  obtain ⟨j, hj⟩ := hx
  refine ⟨star (y j) * (star (x j))⁻¹, funext fun i => ?_⟩
  rw [Pi.smul_apply, smul_eq_mul]
  linear_combination (star (x j))⁻¹ * h i j - x i * mul_inv_cancel₀ (star_ne_zero.mpr hj)

/-- The projection to the line of the first column. -/
def sepC (g : Sp2) : Fin 4 → Fin 4 → ℂ := fun i j => col4 g i * star (col4 g j)

theorem sepC_mul (g t : Sp2) (ht : t ∈ U1Sp1) : sepC (g * t) = sepC g := by
  obtain ⟨h1, h2⟩ := col4_mul_mem g ht
  funext i j
  rw [sepC, h1, sepC]
  simp only [Pi.smul_apply, smul_eq_mul, star_mul']
  linear_combination col4 g i * star (col4 g j) * h2

/-- The map of the twistor space that separates the points. -/
def sepM : TwistM → Fin 4 → Fin 4 → ℂ :=
  Quotient.lift sepC fun a b h => by
    have h1 : a⁻¹ * b ∈ U1Sp1 := QuotientGroup.leftRel_apply.mp h
    rw [← sepC_mul a _ h1, mul_inv_cancel_left]

theorem injective_sepM : Function.Injective sepM := by
  rintro ⟨g⟩ ⟨h⟩ e
  have e1 : sepC g = sepC h := e
  obtain ⟨a, ha⟩ := proportional (x := col4 h) (y := col4 g) (col4_ne h) fun i j =>
    (congrFun (congrFun e1 i) j).symm
  exact point_eq.mpr (inv_mul_mem ha)

/-- Each translate of the affine cell meets the affine cell. -/
theorem exists_den (g : Sp2) : ∃ x : C3, lin4 g (ptZ x) 0 ≠ 0 := by
  by_contra h
  push_neg at h
  have h0 := h 0
  have h1 := h ![1, 0, 0]
  have h2 := h ![0, 1, 0]
  have h3 := h ![0, 0, 1]
  rw [lin4_0] at h0 h1 h2 h3
  simp [ptZ] at h0 h1 h2 h3
  have a := (mem_iff _).1 g.2
  have a1 := congrFun (congrFun a.2 0) 0
  have a2 : g.1 0 0 * star (g.1 0 0) + g.1 0 1 * star (g.1 0 1) = 1 :=
    (Fin.sum_univ_two fun k => g.1 0 k * star (g.1 0 k)).symm.trans a1
  rw [h0, zero_sub, neg_eq_zero, map_eq_zero] at h1
  rw [h0, zero_add] at h2
  rw [h0, zero_add, neg_eq_zero, map_eq_zero] at h3
  have b0 : g.1 0 0 = 0 := cc_ext (h0.trans cz_zero.symm) (h1.trans cw_zero.symm)
  have b1 : g.1 0 1 = 0 := cc_ext (h2.trans cz_zero.symm) (h3.trans cw_zero.symm)
  rw [b0, b1] at a2
  simp at a2

theorem sepM_point (g : Sp2) (i j : Fin 4) : sepM (point g) i j = col4 g i * star (col4 g j) := rfl

theorem sepM_smul (g : Sp2) (x : TwistM) (i j : Fin 4) : sepM (g • x) i j =
    ∑ a, ∑ b, lin4 g (Pi.single a 1) i * star (lin4 g (Pi.single b 1) j) * sepM x a b := by
  obtain ⟨h, rfl⟩ := exists_point x
  have e (i : Fin 4) : lin4 g (col4 h) i = ∑ a, col4 h a * lin4 g (Pi.single a 1) i := by
    rw [LinearMap.pi_apply_eq_sum_univ (lin4 g) (col4 h), Finset.sum_apply]
    refine Finset.sum_congr rfl fun a _ => ?_
    have h1 : (fun b => if a = b then (1 : ℂ) else 0) = Pi.single a 1 := funext fun b => by
      rw [Pi.single_apply]; exact if_congr eq_comm rfl rfl
    rw [h1, Pi.smul_apply, smul_eq_mul]
  rw [smul_point, sepM_point, col4_mul, e, e, star_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [sepM_point, star_mul']
  ring

theorem mem_cellM (x : TwistM) : x ∈ cellM ↔ sepM x 0 0 ≠ 0 := by
  obtain ⟨g, rfl⟩ := exists_point x
  rw [point_mem_cellM, sepM_point]
  exact ⟨fun h => mul_ne_zero h (star_ne_zero.mpr h), fun h => left_ne_zero_of_mul h⟩

theorem coordM_eq (x : TwistM) (hx : x ∈ cellM) : coordM x =
    ofC ![(sepM x 0 0)⁻¹ * sepM x 1 0, (sepM x 0 0)⁻¹ * sepM x 2 0,
      (sepM x 0 0)⁻¹ * sepM x 3 0] := by
  obtain ⟨g, rfl⟩ := exists_point x
  have h : star (col4 g 0) ≠ 0 := star_ne_zero.mpr ((point_mem_cellM g).mp hx)
  simp only [sepM_point, inv_mul_mul h]
  rfl

end QOU.Eightfold.ButruilleNK.Twistor
