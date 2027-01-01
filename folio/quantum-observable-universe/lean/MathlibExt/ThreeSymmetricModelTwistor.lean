import MathlibExt.ThreeSymmetricModels
import Mathlib.Algebra.Quaternion

/-!
# The model with isotropy `𝔲(1) ⊕ 𝔰𝔬(3)`

The Lie algebra `𝔰𝔭(2)` of skew quaternionic `2 × 2` arrays, with the conjugation by `diag(ω, 1)`,
where `ω = (-1 + s i) / 2` and `s² = 3`. The fixed subalgebra has dimension 4 and the complement `𝔪`
has dimension 6. The metric is `-Re tr(x y)`. This is the complex projective space `ℂP³` as a
twistor space (`TwistorModel.pair`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace MathlibExt.ThreeSymmetric.TwistorModel

open Module Quaternion MulOpposite

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

theorem quat_neg_mul_neg (a b : ℍ[ℝ]) : -a * -b = a * b := neg_mul_neg a b

theorem quat_smul_mul (c : ℝ) (a b : ℍ[ℝ]) : c • a * b = c • (a * b) := by
  ext <;> simp <;> ring

theorem quat_mul_smul (c : ℝ) (a b : ℍ[ℝ]) : a * c • b = c • (a * b) := by
  ext <;> simp <;> ring

theorem quat_three_smul {y : ℍ[ℝ]} (h : (3 : ℝ) • y = 0) : y = 0 := by
  have h1 : (3 : ℝ)⁻¹ • (3 : ℝ) • y = y := inv_smul_smul₀ three_ne_zero y
  rw [← h1, h]
  ext <;> simp

/-- The quaternionic `2 × 2` arrays, with the product of rows and columns. -/
def Arr : Type := Fin 2 → Fin 2 → ℍ[ℝ]

namespace Arr

instance : AddCommGroup Arr := inferInstanceAs (AddCommGroup (Fin 2 → Fin 2 → ℍ[ℝ]))

noncomputable instance : Module ℝ Arr := inferInstanceAs (Module ℝ (Fin 2 → Fin 2 → ℍ[ℝ]))

@[ext] theorem ext {x y : Arr} (h : ∀ i j, x i j = y i j) : x = y :=
  funext fun i => funext fun j => h i j

noncomputable instance : Mul Arr := ⟨fun x y i j => x i 0 * y 0 j + x i 1 * y 1 j⟩

instance : One Arr := ⟨fun i j => if i = j then 1 else 0⟩

theorem mul_apply (x y : Arr) (i j : Fin 2) :
    (x * y) i j = x i 0 * y 0 j + x i 1 * y 1 j := rfl

theorem one_apply (i j : Fin 2) : (1 : Arr) i j = if i = j then 1 else 0 := rfl

theorem add_apply (x y : Arr) (i j : Fin 2) : (x + y) i j = x i j + y i j := rfl

theorem sub_apply (x y : Arr) (i j : Fin 2) : (x - y) i j = x i j - y i j := rfl

theorem zero_apply (i j : Fin 2) : (0 : Arr) i j = 0 := rfl

theorem smul_apply (c : ℝ) (x : Arr) (i j : Fin 2) : (c • x) i j = c • x i j := rfl

noncomputable instance : Ring Arr where
  __ := (inferInstance : AddCommGroup Arr)
  left_distrib x y z := ext fun i j => by simp only [mul_apply, add_apply, mul_add]; abel
  right_distrib x y z := ext fun i j => by simp only [mul_apply, add_apply, add_mul]; abel
  zero_mul x := ext fun i j => by simp only [mul_apply, zero_apply, zero_mul, add_zero]
  mul_zero x := ext fun i j => by simp only [mul_apply, zero_apply, mul_zero, add_zero]
  mul_assoc x y z := ext fun i j => by
    simp only [mul_apply, mul_add, add_mul, mul_assoc]; abel
  one_mul x := ext fun i j => by
    fin_cases i <;> simp [mul_apply, one_apply]
  mul_one x := ext fun i j => by
    fin_cases j <;> simp [mul_apply, one_apply]

noncomputable instance : Algebra ℝ Arr := Algebra.ofModule
  (fun c x y => ext fun i j => by
    simp only [mul_apply, smul_apply, quat_smul_mul, smul_add])
  (fun c x y => ext fun i j => by
    simp only [mul_apply, smul_apply, quat_mul_smul, smul_add])

end Arr

/-- The Lie algebra `𝔰𝔭(2)`: the skew quaternionic `2 × 2` arrays. -/
def Sp2 : LieSubalgebra ℝ Arr where
  carrier := {x | ∀ i j, star (x j i) = -x i j}
  add_mem' {x y} hx hy i j := by
    simp only [Arr.add_apply, star_add, hx i j, hy i j, neg_add]
  zero_mem' i j := by simp only [Arr.zero_apply, star_zero, neg_zero]
  smul_mem' c x hx i j := by
    simp only [Arr.smul_apply, Quaternion.star_smul, hx i j, smul_neg]
  lie_mem' {x y} hx hy i j := by
    have hx' : ∀ i j, star (x j i) = -x i j := hx
    have hy' : ∀ i j, star (y j i) = -y i j := hy
    simp only [Ring.lie_def, Arr.sub_apply, Arr.mul_apply, star_sub, star_add, star_mul, hx', hy',
      quat_neg_mul_neg]
    abel

theorem mem_sp2 {x : Arr} : x ∈ Sp2 ↔ ∀ i j, star (x j i) = -x i j := Iff.rfl

/-- The imaginary quaternion with the given parts. -/
def im (a : Fin 3 → ℝ) : ℍ[ℝ] := ⟨0, a 0, a 1, a 2⟩

theorem star_im (a : Fin 3 → ℝ) : star (im a) = -im a := by
  ext <;> simp [im]

/-- An element of `𝔰𝔭(2)` from its coefficients. -/
theorem exists_sp2 (a b : Fin 3 → ℝ) (y : ℍ[ℝ]) :
    ∃ x : Sp2, x.1 0 0 = im a ∧ x.1 1 1 = im b ∧ x.1 0 1 = y := by
  refine ⟨⟨(![![im a, y], ![-star y, im b]] : Fin 2 → Fin 2 → ℍ[ℝ]), fun i j => ?_⟩, rfl, rfl, rfl⟩
  fin_cases i <;> fin_cases j
  · exact star_im a
  · change star (-star y) = -y
    rw [star_neg, star_star]
  · exact (neg_neg _).symm
  · exact star_im b

/-- The three parts of an imaginary quaternion. -/
def parts : ℍ[ℝ] →ₗ[ℝ] Fin 3 → ℝ where
  toFun z := ![z.imI, z.imJ, z.imK]
  map_add' x y := funext fun i => by fin_cases i <;> simp
  map_smul' c x := funext fun i => by fin_cases i <;> simp

theorem parts_im (a : Fin 3 → ℝ) : parts (im a) = a := funext fun i => by
  fin_cases i <;> rfl

theorem eq_im (x : Sp2) (i : Fin 2) : x.1 i i = im (parts (x.1 i i)) := by
  have h := congrArg QuaternionAlgebra.re (x.2 i i)
  ext
  · rw [Quaternion.re_star, Quaternion.re_neg] at h
    change (x.1 i i).re = 0
    linarith
  all_goals rfl

theorem ext_sp2 {x y : Sp2} (h0 : x.1 0 0 = y.1 0 0) (h1 : x.1 1 1 = y.1 1 1)
    (h01 : x.1 0 1 = y.1 0 1) : x = y := by
  refine Subtype.ext (Arr.ext fun i j => ?_)
  fin_cases i <;> fin_cases j
  · exact h0
  · exact h01
  · change x.1 1 0 = y.1 1 0
    rw [← neg_neg (x.1 1 0), ← x.2, h01, y.2, neg_neg]
  · exact h1

/-- The coefficients of an element of `𝔰𝔭(2)`. -/
def coords : Sp2 →ₗ[ℝ] (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℍ[ℝ] where
  toFun x := (parts (x.1 0 0), parts (x.1 1 1), x.1 0 1)
  map_add' x y := by
    change (parts (x.1 0 0 + y.1 0 0), parts (x.1 1 1 + y.1 1 1), x.1 0 1 + y.1 0 1) = _
    rw [map_add, map_add]; rfl
  map_smul' c x := by
    change (parts (c • x.1 0 0), parts (c • x.1 1 1), c • x.1 0 1) = _
    rw [map_smul, map_smul]; rfl

theorem coords_apply (x : Sp2) :
    coords x = (parts (x.1 0 0), parts (x.1 1 1), x.1 0 1) := rfl

theorem coords_bijective : Function.Bijective coords := by
  refine ⟨(injective_iff_map_eq_zero _).mpr fun x hx => ?_, fun p => ?_⟩
  · have h0 : parts (x.1 0 0) = 0 := congrArg Prod.fst hx
    have h1 : parts (x.1 1 1) = 0 := congrArg (fun p => p.2.1) hx
    have h2 : x.1 0 1 = 0 := congrArg (fun p => p.2.2) hx
    have hz : im 0 = 0 := rfl
    refine ext_sp2 ?_ ?_ ?_
    · rw [eq_im, h0, hz]; rfl
    · rw [eq_im, h1, hz]; rfl
    · rw [h2]; rfl
  · obtain ⟨x, h0, h1, h2⟩ := exists_sp2 p.1 p.2.1 p.2.2
    exact ⟨x, by rw [coords_apply, h0, h1, h2, parts_im, parts_im]⟩

theorem finrank_sp2 : finrank ℝ Sp2 = 10 := by
  rw [(LinearEquiv.ofBijective _ coords_bijective).finrank_eq, finrank_prod, finrank_prod,
    finrank_fin_fun, Quaternion.finrank_eq_four]

/-! ### The automorphism -/

/-- The primitive cube root of unity `(-1 + s i) / 2`. -/
noncomputable def root (s : ℝ) : ℍ[ℝ] := ⟨-1 / 2, s / 2, 0, 0⟩

variable {s : ℝ} (hs : s * s = 3)

include hs in
theorem root_mul_star : root s * star (root s) = 1 := by
  ext <;> simp [root] <;> linarith

include hs in
theorem star_mul_root : star (root s) * root s = 1 := by
  ext <;> simp [root] <;> linarith

/-- The unit `diag(ω, 1)`. -/
noncomputable def unit : Arrˣ where
  val := (![![root s, 0], ![0, 1]] : Fin 2 → Fin 2 → ℍ[ℝ])
  inv := (![![star (root s), 0], ![0, 1]] : Fin 2 → Fin 2 → ℍ[ℝ])
  val_inv := Arr.ext fun i j => by
    refine (Arr.mul_apply _ _ i j).trans (Eq.trans ?_ (Arr.one_apply i j).symm)
    fin_cases i <;> fin_cases j <;> simp [root_mul_star hs]
  inv_val := Arr.ext fun i j => by
    refine (Arr.mul_apply _ _ i j).trans (Eq.trans ?_ (Arr.one_apply i j).symm)
    fin_cases i <;> fin_cases j <;> simp [star_mul_root hs]

theorem conj_unit (x : Arr) : conj ℝ (unit hs) x =
    (![![root s * x 0 0 * star (root s), root s * x 0 1], ![x 1 0 * star (root s), x 1 1]] :
      Fin 2 → Fin 2 → ℍ[ℝ]) := Arr.ext fun i j => by
  have h1 : (unit hs).val = (![![root s, 0], ![0, 1]] : Fin 2 → Fin 2 → ℍ[ℝ]) := rfl
  have h2 : ((unit hs)⁻¹).val = (![![star (root s), 0], ![0, 1]] : Fin 2 → Fin 2 → ℍ[ℝ]) := rfl
  rw [conj_apply, Arr.mul_apply, Arr.mul_apply, Arr.mul_apply, h1, h2]
  fin_cases i <;> fin_cases j <;> simp

/-- The conjugation by `diag(ω, 1)` on `𝔰𝔭(2)`. -/
noncomputable def shift : Sp2 →ₗ⁅ℝ⁆ Sp2 where
  toFun x := ⟨conj ℝ (unit hs) x.1, fun i j => by
    rw [conj_unit]
    fin_cases i <;> fin_cases j
    · change star (root s * x.1 0 0 * star (root s)) = -(root s * x.1 0 0 * star (root s))
      rw [star_mul, star_mul, star_star, x.2, mul_assoc]; ext <;> simp <;> ring
    · change star (x.1 1 0 * star (root s)) = -(root s * x.1 0 1)
      rw [star_mul, star_star, x.2]; ext <;> simp <;> ring
    · change star (root s * x.1 0 1) = -(x.1 1 0 * star (root s))
      rw [star_mul, x.2]; ext <;> simp <;> ring
    · exact x.2 1 1⟩
  map_add' x y := Subtype.ext (map_add _ x.1 y.1)
  map_smul' c x := Subtype.ext (map_smul _ c x.1)
  map_lie' {x y} := Subtype.ext (LieHom.map_lie _ x.1 y.1)

theorem shift_zero (x : Sp2) : (shift hs x).1 0 0 = root s * x.1 0 0 * star (root s) :=
  congrFun (congrFun (conj_unit hs x.1) 0) 0

theorem shift_off (x : Sp2) : (shift hs x).1 0 1 = root s * x.1 0 1 :=
  congrFun (congrFun (conj_unit hs x.1) 0) 1

theorem shift_one (x : Sp2) : (shift hs x).1 1 1 = x.1 1 1 :=
  congrFun (congrFun (conj_unit hs x.1) 1) 1

/-- The conjugation by `ω` turns the plane of `j` and `k` by the angle `240°`. -/
theorem root_conj (a : Fin 3 → ℝ) : root s * im a * star (root s) =
    im ![(1 + s * s) / 4 * a 0, (1 - s * s) / 4 * a 1 + s / 2 * a 2,
      (1 - s * s) / 4 * a 2 - s / 2 * a 1] := by
  ext <;> simp [root, im] <;> ring

/-- On the parts of the coefficients the automorphism is explicit. -/
theorem parts_shift (x : Sp2) : parts ((shift hs x).1 0 0) =
    ![parts (x.1 0 0) 0, -1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2,
      -1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1] := by
  rw [shift_zero, eq_im x 0, root_conj, parts_im, parts_im, hs]
  norm_num

theorem ext_parts {x y : Sp2} (h0 : parts (x.1 0 0) = parts (y.1 0 0))
    (h1 : x.1 1 1 = y.1 1 1) (h01 : x.1 0 1 = y.1 0 1) : x = y :=
  ext_sp2 (by rw [eq_im x, eq_im y, h0]) h1 h01

include hs in
theorem root_root (y : ℍ[ℝ]) : root s * (root s * y) + root s * y + y = 0 := by
  ext <;> simp [root]
  · linear_combination -(y.re / 4) * hs
  · linear_combination -(y.imI / 4) * hs
  · linear_combination -(y.imJ / 4) * hs
  · linear_combination -(y.imK / 4) * hs

include hs in
theorem root_eq {y : ℍ[ℝ]} (h : root s * y = y) : y = 0 := by
  have h1 := root_root hs y
  rw [h, h] at h1
  have h2 : (3 : ℝ) • y = 0 := by rw [← h1]; module
  exact quat_three_smul h2

theorem shift_cube (x : Sp2) : shift hs (shift hs (shift hs x)) = x := by
  refine ext_parts (funext fun i => ?_) (by rw [shift_one, shift_one, shift_one]) ?_
  · rw [parts_shift, parts_shift, parts_shift]
    fin_cases i
    · rfl
    · change -1 / 2 * (-1 / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2) +
          s / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1)) +
        s / 2 * (-1 / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1) -
          s / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2)) = parts (x.1 0 0) 1
      linear_combination (3 / 8 * parts (x.1 0 0) 1 - s / 8 * parts (x.1 0 0) 2) * hs
    · change -1 / 2 * (-1 / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1) -
          s / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2)) -
        s / 2 * (-1 / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2) +
          s / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1)) = parts (x.1 0 0) 2
      linear_combination (3 / 8 * parts (x.1 0 0) 2 + s / 8 * parts (x.1 0 0) 1) * hs
  · rw [shift_off, shift_off, shift_off]
    have h1 := congrArg (root s * ·) (root_root hs (x.1 0 1))
    have h2 := root_root hs (x.1 0 1)
    simp only [mul_add, mul_zero] at h1
    linear_combination (norm := abel) h1 - h2

theorem mem_fixed_shift {x : Sp2} : x ∈ fixed (shift hs) ↔
    parts (x.1 0 0) 1 = 0 ∧ parts (x.1 0 0) 2 = 0 ∧ x.1 0 1 = 0 := by
  rw [mem_fixed]
  constructor
  · intro h
    have h0 := parts_shift hs x
    have h1 := shift_off hs x
    rw [h] at h0 h1
    have a1 : parts (x.1 0 0) 1 = -1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2 :=
      congrFun h0 1
    have a2 : parts (x.1 0 0) 2 = -1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1 :=
      congrFun h0 2
    refine ⟨?_, ?_, root_eq hs h1.symm⟩
    · linear_combination 1 / 2 * a1 + s / 6 * a2 - parts (x.1 0 0) 1 / 12 * hs
    · linear_combination 1 / 2 * a2 - s / 6 * a1 - parts (x.1 0 0) 2 / 12 * hs
  · rintro ⟨h1, h2, h3⟩
    refine ext_parts (funext fun i => ?_) (shift_one hs x) ?_
    · rw [parts_shift, h1, h2]
      fin_cases i
      · rfl
      · exact (by rw [h1]; ring : -1 / 2 * (0 : ℝ) + s / 2 * 0 = parts (x.1 0 0) 1)
      · exact (by rw [h2]; ring : -1 / 2 * (0 : ℝ) - s / 2 * 0 = parts (x.1 0 0) 2)
    · rw [shift_off, h3, mul_zero]

theorem mem_compl_shift {x : Sp2} :
    x ∈ compl (shift hs) ↔ parts (x.1 0 0) 0 = 0 ∧ x.1 1 1 = 0 := by
  rw [mem_compl]
  have h0 : parts ((shift hs (shift hs x) + shift hs x + x).1 0 0) =
      ![3 * parts (x.1 0 0) 0, 0, 0] := by
    change parts ((shift hs (shift hs x)).1 0 0 + (shift hs x).1 0 0 + x.1 0 0) = _
    rw [map_add, map_add, parts_shift, parts_shift]
    refine funext fun i => ?_
    fin_cases i
    · change parts (x.1 0 0) 0 + parts (x.1 0 0) 0 + parts (x.1 0 0) 0 = 3 * parts (x.1 0 0) 0
      ring
    · change -1 / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2) +
          s / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1) +
        (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2) + parts (x.1 0 0) 1 = 0
      linear_combination -(parts (x.1 0 0) 1 / 4) * hs
    · change -1 / 2 * (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1) -
          s / 2 * (-1 / 2 * parts (x.1 0 0) 1 + s / 2 * parts (x.1 0 0) 2) +
        (-1 / 2 * parts (x.1 0 0) 2 - s / 2 * parts (x.1 0 0) 1) + parts (x.1 0 0) 2 = 0
      linear_combination -(parts (x.1 0 0) 2 / 4) * hs
  have h1 : (shift hs (shift hs x) + shift hs x + x).1 1 1 = (3 : ℝ) • x.1 1 1 := by
    change (shift hs (shift hs x)).1 1 1 + (shift hs x).1 1 1 + x.1 1 1 = _
    rw [shift_one, shift_one]; module
  have h2 : (shift hs (shift hs x) + shift hs x + x).1 0 1 = 0 := by
    change (shift hs (shift hs x)).1 0 1 + (shift hs x).1 0 1 + x.1 0 1 = _
    rw [shift_off, shift_off, root_root hs]
  constructor
  · intro h
    rw [h] at h0 h1
    have a0 : parts (0 : ℍ[ℝ]) 0 = 3 * parts (x.1 0 0) 0 := congrFun h0 0
    rw [map_zero] at a0
    exact ⟨(mul_eq_zero.mp a0.symm).resolve_left three_ne_zero,
      quat_three_smul h1.symm⟩
  · rintro ⟨h3, h4⟩
    refine ext_parts ?_ ?_ h2
    · rw [h0, h3]
      change _ = parts 0
      rw [map_zero, mul_zero]
      exact funext fun i => by fin_cases i <;> rfl
    · rw [h1, h4]
      change (3 : ℝ) • (0 : ℍ[ℝ]) = 0
      ext <;> simp

/-! ### The metric -/

theorem re_mul_comm (a b : ℍ[ℝ]) : (a * b).re = (b * a).re := by
  simp only [Quaternion.re_mul]; ring

/-- The real part of the trace. -/
def trace (x : Arr) : ℝ := (x 0 0).re + (x 1 1).re

theorem trace_mul_comm (x y : Arr) : trace (x * y) = trace (y * x) := by
  simp only [trace, Arr.mul_apply, Quaternion.re_add, re_mul_comm (y _ _)]; ring

theorem trace_add (x y : Arr) : trace (x + y) = trace x + trace y := by
  simp only [trace, Arr.add_apply, Quaternion.re_add]; ring

theorem trace_sub (x y : Arr) : trace (x - y) = trace x - trace y := by
  simp only [trace, Arr.sub_apply, Quaternion.re_sub]; ring

theorem trace_smul (c : ℝ) (x : Arr) : trace (c • x) = c * trace x := by
  simp only [trace, Arr.smul_apply, Quaternion.re_smul, smul_eq_mul]; ring

/-- The form `-Re tr(x y)`. -/
noncomputable def form : LinearMap.BilinForm ℝ Sp2 :=
  LinearMap.mk₂ ℝ (fun x y => -trace (x.1 * y.1))
    (fun x x' y => by
      change -trace ((x.1 + x'.1) * y.1) = _
      rw [add_mul, trace_add, neg_add])
    (fun c x y => by
      change -trace (c • x.1 * y.1) = _
      rw [smul_mul_assoc, trace_smul, smul_eq_mul, mul_neg])
    (fun x y y' => by
      change -trace (x.1 * (y.1 + y'.1)) = _
      rw [mul_add, trace_add, neg_add])
    fun c x y => by
      change -trace (x.1 * c • y.1) = _
      rw [mul_smul_comm, trace_smul, smul_eq_mul, mul_neg]

theorem form_apply (x y : Sp2) : form x y = -trace (x.1 * y.1) := rfl

theorem form_self (x : Sp2) :
    form x x = normSq (x.1 0 0) + 2 * normSq (x.1 0 1) + normSq (x.1 1 1) := by
  have h : ∀ i j, (x.1 i j * x.1 j i).re = -normSq (x.1 i j) := fun i j => by
    rw [← neg_neg (x.1 j i), ← x.2, mul_neg, Quaternion.self_mul_star]; simp
  rw [form_apply, trace, Arr.mul_apply, Arr.mul_apply, Quaternion.re_add, Quaternion.re_add,
    re_mul_comm (x.1 1 0), h, h, h]
  ring

theorem form_pos {x : Sp2} (hx : x ≠ 0) : 0 < form x x := by
  rw [form_self]
  have h0 := Quaternion.normSq_nonneg (a := x.1 0 0)
  have h1 := Quaternion.normSq_nonneg (a := x.1 0 1)
  have h2 := Quaternion.normSq_nonneg (a := x.1 1 1)
  by_contra! h
  refine hx (ext_sp2 (Quaternion.normSq_eq_zero.mp ?_) (Quaternion.normSq_eq_zero.mp ?_)
    (Quaternion.normSq_eq_zero.mp ?_)) <;> linarith

theorem form_shift (x y : Sp2) : form (shift hs x) (shift hs y) = form x y := by
  rw [form_apply, form_apply]
  change -trace (conj ℝ (unit hs) x.1 * conj ℝ (unit hs) y.1) = _
  rw [conj_apply, conj_apply, trace_mul_comm]
  simp only [mul_assoc, Units.inv_mul_cancel_left]
  rw [trace_mul_comm]
  simp only [mul_assoc, Units.inv_mul, mul_one]
  rw [trace_mul_comm]

theorem form_lie (x y z : Sp2) : form ⁅x, y⁆ z = -form y ⁅x, z⁆ := by
  rw [form_apply, form_apply]
  change -trace ((x.1 * y.1 - y.1 * x.1) * z.1) = - -trace (y.1 * (x.1 * z.1 - z.1 * x.1))
  rw [sub_mul, mul_sub, trace_sub, trace_sub, mul_assoc, trace_mul_comm x.1, mul_assoc, mul_assoc]
  ring

/-! ### The pair -/

/-- The coefficients of an element of the isotropy algebra. -/
noncomputable def fixedShift : fixed (shift hs) →ₗ[ℝ] ℝ × (Fin 3 → ℝ) where
  toFun x := (parts (x.1.1 0 0) 0, parts (x.1.1 1 1))
  map_add' x y := by
    change (parts (x.1.1 0 0 + y.1.1 0 0) 0, parts (x.1.1 1 1 + y.1.1 1 1)) = _
    rw [map_add, map_add]; rfl
  map_smul' c x := by
    change (parts (c • x.1.1 0 0) 0, parts (c • x.1.1 1 1)) = _
    rw [map_smul, map_smul]; rfl

theorem finrank_fixed : finrank ℝ (fixed (shift hs)) = 4 := by
  have hb : Function.Bijective (fixedShift hs) := by
    refine ⟨(injective_iff_map_eq_zero _).mpr fun x hx => ?_, fun p => ?_⟩
    · have h0 : parts (x.1.1 0 0) 0 = 0 := congrArg Prod.fst hx
      have h1 : parts (x.1.1 1 1) = 0 := congrArg Prod.snd hx
      obtain ⟨h2, h3, h4⟩ := (mem_fixed_shift hs).mp x.2
      refine Subtype.ext (ext_parts ?_ ?_ h4)
      · change _ = parts 0
        rw [map_zero]
        exact funext fun i => by fin_cases i; exacts [h0, h2, h3]
      · rw [eq_im, h1]; rfl
    · obtain ⟨x, h0, h1, h2⟩ := exists_sp2 ![p.1, 0, 0] p.2 0
      refine ⟨⟨x, (mem_fixed_shift hs).mpr ?_⟩, Prod.ext ?_ ?_⟩
      · rw [h0, parts_im]; exact ⟨rfl, rfl, h2⟩
      · change parts (x.1 0 0) 0 = p.1
        rw [h0, parts_im]; rfl
      · change parts (x.1 1 1) = p.2
        rw [h1, parts_im]
  rw [(LinearEquiv.ofBijective _ hb).finrank_eq, finrank_prod, finrank_self, finrank_fin_fun]

variable [Invertible (3 : ℝ)] [Invertible (2 : ℝ)]

/-- **The complex projective space `ℂP³ = Sp(2)/U(1)Sp(1)`** as a nearly Kähler pair. -/
theorem pair :
    IsNearlyKahlerPair (form.restrict (compl (shift hs)))
        (s⁻¹ • twice (shiftCompl (shift_cube hs)))
        (⅟(2 : ℝ) • bracket (shift_cube hs)) (compl (shift hs)).subtype (proj (shift_cube hs)) ∧
      finrank ℝ (LinearMap.ker (proj (shift_cube hs))) = 4 ∧
      finrank ℝ (compl (shift hs)) = 6 := by
  have h4 : finrank ℝ (LinearMap.ker (proj (shift_cube hs))) = 4 := by
    rw [ker_proj]; exact finrank_fixed hs
  have : FiniteDimensional ℝ Sp2 := FiniteDimensional.of_finrank_pos (by
    rw [finrank_sp2]; norm_num)
  have h10 := finrank_ker_proj_add (shift_cube hs)
  rw [h4, finrank_sp2] at h10
  refine ⟨isNearlyKahlerPair_of_invariantForm (shift_cube hs) hs (form_shift hs)
    (fun x y => by rw [form_apply, form_apply, trace_mul_comm]) form_lie
    (fun x _ hx => form_pos hx) (fun a ha h => ?_) ?_, h4, by omega⟩
  · -- `a = diag(p, q)` acts on the coefficient `y` by `p y - y q`
    obtain ⟨h1, h2, h3⟩ := (mem_fixed_shift hs).mp ha
    have key : ∀ y : ℍ[ℝ], a.1 0 0 * y = y * a.1 1 1 := fun y => by
      obtain ⟨x, k0, k1, k2⟩ := exists_sp2 0 0 y
      have hx : x ∈ compl (shift hs) := (mem_compl_shift hs).mpr
        ⟨by rw [k0, parts_im]; rfl, k1⟩
      have k3 : (a.1 * x.1 - x.1 * a.1) 0 1 = 0 :=
        congrFun (congrFun (congrArg Subtype.val (h x hx)) 0) 1
      have k0' : x.1 0 0 = 0 := k0
      have k1' : x.1 1 1 = 0 := k1
      rw [Arr.sub_apply, Arr.mul_apply, Arr.mul_apply, k0', k1', k2, h3, mul_zero,
        add_zero, zero_add, sub_eq_zero] at k3
      exact k3
    have hpq := key 1
    rw [mul_one, one_mul] at hpq
    have hj := key ⟨0, 0, 1, 0⟩
    rw [← hpq, eq_im a 0] at hj
    have hk := congrArg QuaternionAlgebra.imK hj
    have h0 : parts (a.1 0 0) 0 = 0 := by
      simp [im] at hk
      linarith
    have ha0 : a.1 0 0 = 0 := by
      rw [eq_im, show parts (a.1 0 0) = 0 from
        funext fun i => by fin_cases i; exacts [h0, h1, h2]]
      rfl
    exact ext_sp2 ha0 (hpq.symm.trans ha0) h3
  · obtain ⟨x, h0, h1, h01⟩ := exists_sp2 ![0, 1, 0] 0 0
    obtain ⟨y, h0', h1', h01'⟩ := exists_sp2 0 0 1
    refine ⟨⟨x, (mem_compl_shift hs).mpr ⟨by rw [h0, parts_im]; rfl, h1⟩⟩,
      ⟨y, (mem_compl_shift hs).mpr ⟨by rw [h0', parts_im]; rfl, h1'⟩⟩, fun h => ?_⟩
    rw [bracket_apply, proj_eq_zero_iff, mem_fixed_shift] at h
    have h3 : (x.1 * y.1 - y.1 * x.1) 0 1 = 0 := h.2.2
    have h1a : x.1 1 1 = 0 := h1
    have h1b : y.1 1 1 = 0 := h1'
    rw [Arr.sub_apply, Arr.mul_apply, Arr.mul_apply, h0, h01, h01', h1a, h1b, mul_one, mul_zero,
      mul_zero, mul_zero, add_zero, add_zero, sub_zero] at h3
    have := congrArg QuaternionAlgebra.imJ h3
    simp [im] at this

end MathlibExt.ThreeSymmetric.TwistorModel
