import BraidKnotOctonion.FlagSpecialUnitary
import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# The big cell of the flag manifold `SU(3)/U(1)²`

The flag of `g` in `SU(3)` is the coset of `g` for the diagonal torus. The first column of `g` and
the complex conjugate of its last column are, up to factors, `P = (1, a, b)` and
`Q = (ac - b, -c, 1)` when `g₀₀ ≠ 0` and `g₂₂ ≠ 0` (`cell`), and `(a, b, c) = coordC g` depends on
the flag only (`coordC_mul`). For real factors `s` and `t` that normalise `P` and `Q`, `cellSect` is
an element of `SU(3)` over `(a, b, c)`; the flag does not depend on the factors (`mk_sect_coordC`).

`injective_sepM`: the projections to the first and to the last column determine the flag.
`exists_den`: each translate of the big cell meets the big cell.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame

/-- The flag manifold. -/
abbrev FlagM : Type := SU 3 ⧸ torusSU3

/-- The vector of three complex coordinates. -/
def ofC (x : C3) : E6 :=
  WithLp.toLp 2 ![(x 0).re, (x 0).im, (x 1).re, (x 1).im, (x 2).re, (x 2).im]

theorem mul_torus (g t : SU 3) (ht : t ∈ torusSU3) (i j : Fin 3) :
    (g * t).1 i j = g.1 i j * t.1 j j ∧ t.1 j j ≠ 0 := by
  have h (k : Fin 3) (hk : k ≠ j) : t.1 k j = 0 := ht k j hk
  constructor
  · have h1 : (g * t).1 i j = ∑ k, g.1 i k * t.1 k j := rfl
    rw [h1, Finset.sum_eq_single j (fun k _ hk => by rw [h k hk, mul_zero])
      fun h => absurd (Finset.mem_univ j) h]
  · intro h0
    have h1 := star_mul_self t j j
    fin_cases j <;> simp_all

theorem inv_mul_mul {a b c : ℂ} (hc : c ≠ 0) : (a * c)⁻¹ * (b * c) = a⁻¹ * b := by
  rw [mul_inv]
  linear_combination a⁻¹ * b * inv_mul_cancel₀ hc

/-- The coordinates of a flag from the first and the last column of a matrix. -/
noncomputable def coordC (g : SU 3) : C3 :=
  ![(g.1 0 0)⁻¹ * g.1 1 0, (g.1 0 0)⁻¹ * g.1 2 0, -((star (g.1 2 2))⁻¹ * star (g.1 1 2))]

theorem coordC_mul (g t : SU 3) (ht : t ∈ torusSU3) : coordC (g * t) = coordC g := by
  have e (i j : Fin 3) := (mul_torus g t ht i j).1
  have z (j : Fin 3) := (mul_torus g t ht 0 j).2
  refine funext3 ?_ ?_ ?_
  · change ((g * t).1 0 0)⁻¹ * (g * t).1 1 0 = (g.1 0 0)⁻¹ * g.1 1 0
    rw [e, e, inv_mul_mul (z 0)]
  · change ((g * t).1 0 0)⁻¹ * (g * t).1 2 0 = (g.1 0 0)⁻¹ * g.1 2 0
    rw [e, e, inv_mul_mul (z 0)]
  · change -((star ((g * t).1 2 2))⁻¹ * star ((g * t).1 1 2)) =
      -((star (g.1 2 2))⁻¹ * star (g.1 1 2))
    rw [e, e, star_mul', star_mul', inv_mul_mul (star_ne_zero.mpr (z 2))]

/-- The set of the matrices of the big cell. -/
def cell : Set (SU 3) := {g | g.1 0 0 ≠ 0 ∧ g.1 2 2 ≠ 0}

theorem mem_cell_mul (g t : SU 3) (ht : t ∈ torusSU3) : g * t ∈ cell ↔ g ∈ cell := by
  have h0 := mul_torus g t ht 0 0
  have h2 := mul_torus g t ht 2 2
  change (g * t).1 0 0 ≠ 0 ∧ (g * t).1 2 2 ≠ 0 ↔ _
  rw [h0.1, h2.1, mul_ne_zero_iff_right h0.2, mul_ne_zero_iff_right h2.2]
  rfl

/-- The coordinates of a flag. -/
noncomputable def coordM : FlagM → E6 :=
  Quotient.lift (fun g => ofC (coordC g)) fun a b h => by
    have h1 : a⁻¹ * b ∈ torusSU3 := QuotientGroup.leftRel_apply.mp h
    change ofC (coordC a) = ofC (coordC b)
    rw [← coordC_mul a _ h1, mul_inv_cancel_left]

/-- The big cell. -/
def cellM : Set FlagM := (fun g : SU 3 => (g : FlagM)) '' cell

theorem mk_mem_cellM (g : SU 3) : (g : FlagM) ∈ cellM ↔ g ∈ cell := by
  refine ⟨fun ⟨a, ha, h⟩ => ?_, fun h => ⟨g, h, rfl⟩⟩
  have h1 := (mem_cell_mul a _ (QuotientGroup.eq.mp h)).mpr ha
  rwa [mul_inv_cancel_left] at h1

/-- The square of the length of `P`. -/
noncomputable def lenP (x : C3) : ℝ := 1 + Complex.normSq (x 0) + Complex.normSq (x 1)

/-- The square of the length of `Q`. -/
noncomputable def lenQ (x : C3) : ℝ :=
  Complex.normSq (x 0 * x 2 - x 1) + Complex.normSq (x 2) + 1

theorem lenP_pos (x : C3) : 0 < lenP x := by
  have := Complex.normSq_nonneg (x 0); have := Complex.normSq_nonneg (x 1)
  rw [lenP]; linarith

theorem lenQ_pos (x : C3) : 0 < lenQ x := by
  have := Complex.normSq_nonneg (x 0 * x 2 - x 1); have := Complex.normSq_nonneg (x 2)
  rw [lenQ]; linarith

theorem lenP_eq (x : C3) : (lenP x : ℂ) = dotProduct (ptP x) (star (ptP x)) := by
  rw [dot3]
  simp only [Pi.star_apply, ptP_0, ptP_1, ptP_2, lenP, Complex.ofReal_add, Complex.ofReal_one,
    ← Complex.mul_conj, star_one, mul_one]
  rfl

theorem lenQ_eq (x : C3) : (lenQ x : ℂ) = dotProduct (ptQ x) (star (ptQ x)) := by
  rw [dot3]
  simp only [Pi.star_apply, ptQ_0, ptQ_1, ptQ_2, lenQ, Complex.ofReal_add, Complex.ofReal_one,
    ← Complex.mul_conj, star_one, mul_one, star_neg, neg_mul_neg]
  rfl

theorem smul_unit (r : ℝ) (w : C3) (a : ℝ) (ha : (a : ℂ) = dotProduct w (star w))
    (h : r * r * a = 1) : dotProduct ((r : ℂ) • w) (star ((r : ℂ) • w)) = 1 := by
  have h1 : star (r : ℂ) = r := Complex.conj_ofReal r
  rw [star_smul, h1, smul_dotProduct, dotProduct_smul, ← ha, smul_eq_mul, smul_eq_mul]
  have h2 := congrArg (Complex.ofReal) h
  rw [Complex.ofReal_mul, Complex.ofReal_mul, Complex.ofReal_one] at h2
  linear_combination h2

/-- The first column. -/
def col0 (g : SU 3) : C3 := fun i => g.1 i 0

/-- The complex conjugate of the last column. -/
def col2 (g : SU 3) : C3 := fun i => star (g.1 i 2)

theorem col0_mul (g h : SU 3) : col0 (g * h) = lin g (col0 h) := rfl

theorem col2_mul (g h : SU 3) : col2 (g * h) = lin' g (col2 h) :=
  star_lin g fun i => h.1 i 2

theorem coordC_of_col {g : SU 3} {s t : ℂ} (hs : s ≠ 0) (ht : t ≠ 0) {p q : C3}
    (h0 : col0 g = s • p) (h2 : col2 g = t • q) :
    coordC g = ![(p 0)⁻¹ * p 1, (p 0)⁻¹ * p 2, -((q 2)⁻¹ * q 1)] := by
  have e0 (i : Fin 3) : g.1 i 0 = p i * s := (congrFun h0 i).trans (mul_comm _ _)
  have e2 (i : Fin 3) : star (g.1 i 2) = q i * t := (congrFun h2 i).trans (mul_comm _ _)
  rw [coordC, e0, e0, e0, e2, e2, inv_mul_mul hs, inv_mul_mul hs, inv_mul_mul ht]

theorem ptP_coordC {g : SU 3} (h : g ∈ cell) : ptP (coordC g) = (g.1 0 0)⁻¹ • col0 g :=
  funext3 (inv_mul_cancel₀ h.1).symm rfl rfl

theorem ptQ_coordC {g : SU 3} (h : g ∈ cell) : ptQ (coordC g) = (star (g.1 2 2))⁻¹ • col2 g := by
  have h2 : star (g.1 2 2) ≠ 0 := star_ne_zero.mpr h.2
  refine funext3 ?_ (neg_neg _) (inv_mul_cancel₀ h2).symm
  have h1 := star_mul_self g 2 0
  rw [if_neg (by decide)] at h1
  change (g.1 0 0)⁻¹ * g.1 1 0 * -((star (g.1 2 2))⁻¹ * star (g.1 1 2)) - (g.1 0 0)⁻¹ * g.1 2 0 =
    (star (g.1 2 2))⁻¹ * star (g.1 0 2)
  linear_combination (-(g.1 0 0)⁻¹ * (star (g.1 2 2))⁻¹) * h1 +
    (star (g.1 2 2))⁻¹ * star (g.1 0 2) * inv_mul_cancel₀ h.1 +
    (g.1 0 0)⁻¹ * g.1 2 0 * inv_mul_cancel₀ h2

theorem lin_inv' (g : SU 3) (x : C3) : lin g⁻¹ (lin g x) = x := by
  rw [← lin_mul, inv_mul_cancel]; simp [lin]

theorem lin'_inv' (g : SU 3) (x : C3) : lin' g⁻¹ (lin' g x) = x := by
  rw [← star_star x, ← star_lin, ← star_lin, lin_inv']

theorem lin_axis (g : SU 3) : lin g ![1, 0, 0] = col0 g := by
  funext i; rw [lin_apply]; simp [col0]

theorem lin'_axis (g : SU 3) : lin' g ![0, 0, 1] = col2 g := by
  funext i; rw [lin'_apply]; simp [col2]

/-- Two elements with proportional first and last columns are over one flag. -/
theorem inv_mul_mem {g h : SU 3} {a b : ℂ} (h0 : col0 h = a • col0 g) (h2 : col2 h = b • col2 g) :
    g⁻¹ * h ∈ torusSU3 := by
  have e0 : col0 (g⁻¹ * h) = a • ![1, 0, 0] := by
    rw [col0_mul, h0, map_smul, ← lin_axis g, lin_inv']
  have e2 : col2 (g⁻¹ * h) = b • ![0, 0, 1] := by
    rw [col2_mul, h2, map_smul, ← lin'_axis g, lin'_inv']
  have z0 (i : Fin 3) (hi : (![1, 0, 0] : C3) i = 0) : (g⁻¹ * h).1 i 0 = 0 := by
    have := congrFun e0 i
    rwa [Pi.smul_apply, hi, smul_zero] at this
  have z2 (i : Fin 3) (hi : (![0, 0, 1] : C3) i = 0) : (g⁻¹ * h).1 i 2 = 0 := by
    have := congrFun e2 i
    rw [Pi.smul_apply, hi, smul_zero] at this
    exact star_eq_zero.mp this
  exact mem_torus_of_col _ (z0 1 rfl) (z0 2 rfl) (z2 0 rfl) (z2 1 rfl)

/-- The element of `SU(3)` over a point of the big cell, for normalising factors `s` and `t`. -/
def cellSect (x : C3) (s t : ℝ) (hs : s * s * lenP x = 1) (ht : t * t * lenQ x = 1) : SU 3 :=
  frame ((s : ℂ) • ptP x) ((t : ℂ) • ptQ x) (smul_unit _ _ _ (lenP_eq x) hs)
    (smul_unit _ _ _ (lenQ_eq x) ht)
    (by rw [smul_dotProduct, dotProduct_smul, dot_ptP_ptQ, smul_zero, smul_zero])

theorem factor_ne {s a : ℝ} (h : s * s * a = 1) : (s : ℂ) ≠ 0 :=
  Complex.ofReal_ne_zero.mpr fun h0 => by rw [h0, zero_mul, zero_mul] at h; exact zero_ne_one h

section Section

variable (x : C3) {s t : ℝ} (hs : s * s * lenP x = 1) (ht : t * t * lenQ x = 1)

theorem cellSect_0 (i : Fin 3) : (cellSect x s t hs ht).1 i 0 = s * ptP x i := rfl

theorem cellSect_2 (i : Fin 3) : (cellSect x s t hs ht).1 i 2 = star ((t : ℂ) * ptQ x i) := rfl

theorem col0_sect : col0 (cellSect x s t hs ht) = (s : ℂ) • ptP x := rfl

theorem col2_sect : col2 (cellSect x s t hs ht) = (t : ℂ) • ptQ x := by
  funext i
  exact star_star _

theorem coordC_mul_sect (g : SU 3) : coordC (g * (cellSect x s t hs ht)) =
    act (lin g) (lin' g) (lin g (ptP x) 0)⁻¹ (lin' g (ptQ x) 2)⁻¹ x :=
  coordC_of_col (factor_ne hs) (factor_ne ht) (by rw [col0_mul, col0_sect x hs ht, map_smul])
    (by rw [col2_mul, col2_sect x hs ht, map_smul])

theorem coordC_sect : coordC (cellSect x s t hs ht) = x := by
  rw [coordC_of_col (factor_ne hs) (factor_ne ht) (col0_sect x hs ht) (col2_sect x hs ht)]
  refine funext3 ?_ ?_ ?_ <;> simp

theorem cellSect_mem : (cellSect x s t hs ht) ∈ cell := by
  constructor
  · rw [cellSect_0, ptP_0, mul_one]; exact factor_ne hs
  · rw [cellSect_2, ptQ_2, mul_one]; exact star_ne_zero.mpr (factor_ne ht)

theorem mul_sect_mem (g : SU 3) :
    g * (cellSect x s t hs ht) ∈ cell ↔ lin g (ptP x) 0 ≠ 0 ∧ lin' g (ptQ x) 2 ≠ 0 := by
  have e0 : (g * (cellSect x s t hs ht)).1 0 0 = (s : ℂ) * lin g (ptP x) 0 := by
    have h := congrFun (col0_mul g (cellSect x s t hs ht)) 0
    rw [col0_sect, map_smul] at h; exact h
  have e2 : star ((g * (cellSect x s t hs ht)).1 2 2) = (t : ℂ) * lin' g (ptQ x) 2 := by
    have h := congrFun (col2_mul g (cellSect x s t hs ht)) 2
    rw [col2_sect, map_smul] at h; exact h
  change _ ≠ 0 ∧ _ ≠ 0 ↔ _
  rw [e0, ← star_ne_zero (x := (g * cellSect x s t hs ht).1 2 2), e2,
    mul_ne_zero_iff_left (factor_ne hs),
    mul_ne_zero_iff_left (factor_ne ht)]

end Section

section Points

variable {s t : ℝ}

theorem mk_sect_coordC {g : SU 3} (h : g ∈ cell) (hs : s * s * lenP (coordC g) = 1)
    (ht : t * t * lenQ (coordC g) = 1) : (cellSect (coordC g) s t hs ht : FlagM) = g := by
  refine (QuotientGroup.eq.mpr (inv_mul_mem (a := (s : ℂ) * (g.1 0 0)⁻¹)
    (b := (t : ℂ) * (star (g.1 2 2))⁻¹) ?_ ?_)).symm
  · rw [col0_sect, ptP_coordC h, smul_smul]
  · rw [col2_sect, ptQ_coordC h, smul_smul]

theorem cellSect_zero_mem (hs : s * s * lenP 0 = 1) (ht : t * t * lenQ 0 = 1) :
    cellSect 0 s t hs ht ∈ torusSU3 := by
  refine mem_torus_of_col _ ?_ ?_ ?_ ?_
  · rw [cellSect_0]; simp
  · rw [cellSect_0]; simp
  · rw [cellSect_2]; simp
  · rw [cellSect_2]; simp

end Points

theorem col_unit (g : SU 3) (j : Fin 3) : ∃ i, g.1 i j ≠ 0 := by
  by_contra h
  push_neg at h
  have h1 := star_mul_self g j j
  rw [h 0, h 1, h 2, if_pos rfl] at h1
  simp at h1

theorem proportional {x y : C3} (hx : ∃ i, x i ≠ 0)
    (h : ∀ i j, x i * star (x j) = y i * star (y j)) : ∃ a : ℂ, x = a • y := by
  obtain ⟨j, hj⟩ := hx
  refine ⟨star (y j) * (star (x j))⁻¹, funext fun i => ?_⟩
  rw [Pi.smul_apply, smul_eq_mul]
  linear_combination (star (x j))⁻¹ * h i j - x i * mul_inv_cancel₀ (star_ne_zero.mpr hj)

/-- Two maps that together separate the flags. -/
noncomputable def sepC (g : SU 3) : (Fin 3 → Fin 3 → ℂ) × (Fin 3 → Fin 3 → ℂ) :=
  (fun i j => col0 g i * star (col0 g j), fun i j => col2 g i * star (col2 g j))

theorem sepC_mul (g t : SU 3) (ht : t ∈ torusSU3) : sepC (g * t) = sepC g := by
  have e (i j : Fin 3) := (mul_torus g t ht i j).1
  have u (j : Fin 3) : t.1 j j * star (t.1 j j) = 1 := by
    have h := star_mul_self t j j
    have z {a : Fin 3} (hab : a ≠ j) : t.1 a j = 0 := ht a j hab
    rw [if_pos rfl] at h
    rw [mul_comm, ← h]
    fin_cases j
    · simp [ht 1 0 (by decide), ht 2 0 (by decide)]
    · simp [ht 0 1 (by decide), ht 2 1 (by decide)]
    · simp [ht 0 2 (by decide), ht 1 2 (by decide)]
  refine Prod.ext (funext fun i => funext fun j => ?_) (funext fun i => funext fun j => ?_)
  · change (g * t).1 i 0 * star ((g * t).1 j 0) = g.1 i 0 * star (g.1 j 0)
    rw [e, e, star_mul']
    linear_combination g.1 i 0 * star (g.1 j 0) * u 0
  · change star ((g * t).1 i 2) * star (star ((g * t).1 j 2)) =
      star (g.1 i 2) * star (star (g.1 j 2))
    rw [e, e, star_mul', star_star, star_star]
    linear_combination star (g.1 i 2) * g.1 j 2 * u 2

/-- The map of the flag manifold that separates the points. -/
noncomputable def sepM : FlagM → (Fin 3 → Fin 3 → ℂ) × (Fin 3 → Fin 3 → ℂ) :=
  Quotient.lift sepC fun a b h => by
    have h1 : a⁻¹ * b ∈ torusSU3 := QuotientGroup.leftRel_apply.mp h
    rw [← sepC_mul a _ h1, mul_inv_cancel_left]

theorem injective_sepM : Function.Injective sepM := by
  rintro ⟨g⟩ ⟨h⟩ e
  have e1 : sepC g = sepC h := e
  obtain ⟨a, ha⟩ := proportional (x := col0 h) (y := col0 g) (col_unit h 0) fun i j =>
    (congrFun (congrFun (congrArg Prod.fst e1) i) j).symm
  obtain ⟨b, hb⟩ := proportional (x := col2 h) (y := col2 g)
    ((col_unit h 2).imp fun i hi => star_ne_zero.mpr hi) fun i j =>
    (congrFun (congrFun (congrArg Prod.snd e1) i) j).symm
  exact QuotientGroup.eq.mpr (inv_mul_mem ha hb)

theorem inv_entry (g : SU 3) (i j : Fin 3) : (g⁻¹).1 i j = star (g.1 j i) := rfl

/-- Each translate of the big cell meets the big cell. -/
theorem exists_den (g : SU 3) : ∃ x : C3, lin g (ptP x) 0 ≠ 0 ∧ lin' g (ptQ x) 2 ≠ 0 := by
  have hab : ∃ a b : ℂ, g.1 0 0 + g.1 0 1 * a + g.1 0 2 * b ≠ 0 := by
    obtain ⟨i, hi⟩ := col_unit g⁻¹ 0
    rw [inv_entry] at hi
    have hi := star_ne_zero.mp hi
    by_cases h0 : g.1 0 0 = 0
    · by_cases h1 : g.1 0 1 = 0
      · refine ⟨0, 1, ?_⟩
        rw [h0, h1, mul_zero, mul_one, zero_add, zero_add]
        fin_cases i
        · exact absurd h0 hi
        · exact absurd h1 hi
        · exact hi
      · exact ⟨1, 0, by rw [h0, mul_one, mul_zero, zero_add, add_zero]; exact h1⟩
    · exact ⟨0, 0, by rw [mul_zero, mul_zero, add_zero, add_zero]; exact h0⟩
  obtain ⟨a, b, h⟩ := hab
  have e0 (c : ℂ) : lin g (ptP ![a, b, c]) 0 = g.1 0 0 + g.1 0 1 * a + g.1 0 2 * b := by
    rw [lin_apply]; simp
  have e2 (c : ℂ) : lin' g (ptQ ![a, b, c]) 2 =
      (star (g.1 2 0) * a - star (g.1 2 1)) * c + (star (g.1 2 2) - star (g.1 2 0) * b) := by
    rw [lin'_apply]; simp; ring
  by_cases ht : star (g.1 2 2) - star (g.1 2 0) * b = 0
  · by_cases hs : star (g.1 2 0) * a - star (g.1 2 1) = 0
    · exfalso
      have h1 := star_mul_self g⁻¹ 2 0
      rw [if_neg (by decide)] at h1
      simp only [inv_entry, star_star] at h1
      have h1 := congrArg star h1
      simp only [star_add, star_mul', star_star, star_zero] at h1
      have h2 : star (g.1 2 0) * (g.1 0 0 + g.1 0 1 * a + g.1 0 2 * b) = 0 := by
        linear_combination h1 + g.1 0 1 * hs - g.1 0 2 * ht
      have h3 := (mul_eq_zero.mp h2).resolve_right h
      rw [h3, zero_mul, zero_sub, neg_eq_zero] at hs
      rw [h3, zero_mul, sub_zero] at ht
      obtain ⟨i, hi⟩ := col_unit g⁻¹ 2
      rw [inv_entry] at hi
      fin_cases i
      · exact hi h3
      · exact hi hs
      · exact hi ht
    · exact ⟨![a, b, 1], by rw [e0]; exact h, by rw [e2, ht, mul_one, add_zero]; exact hs⟩
  · exact ⟨![a, b, 0], by rw [e0]; exact h, by rw [e2, mul_zero, zero_add]; exact ht⟩

theorem cast_normSq (n : ℝ) (α : ℂ) :
    ((n * Complex.normSq α : ℝ) : ℂ) = (n : ℂ) * (α * star α) := by
  rw [Complex.ofReal_mul, ← Complex.mul_conj]; rfl

theorem norm_smul_lin {p : C3} {l α : ℂ} (h : l * α = 1) {n n' : ℝ}
    (hn : (n : ℂ) = dotProduct p (star p))
    (hn' : (n' : ℂ) = dotProduct (l • p) (star (l • p))) : n' * Complex.normSq α = n := by
  have e : (n' : ℂ) = l * (star l * n) := by
    rw [hn', star_smul, smul_dotProduct, dotProduct_smul, ← hn]; rfl
  have h1 : star l * star α = 1 := by rw [← star_mul', h, star_one]
  refine Complex.ofReal_injective ?_
  rw [cast_normSq]
  linear_combination α * star α * e + n * (star l * star α) * h + n * h1

theorem lin_self (g : SU 3) (p : C3) : dotProduct (lin g p) (star (lin g p)) = dotProduct p (star p) := by
  rw [star_lin, dot_lin]

theorem lin'_self (g : SU 3) (p : C3) : dotProduct (lin' g p) (star (lin' g p)) = dotProduct p (star p) := by
  have h : lin' g p = star (lin g (star p)) := by rw [star_lin, star_star]
  rw [h, star_star, dotProduct_comm, lin_self, star_star, dotProduct_comm]

theorem inv_of_mul {a b c : ℝ} (hb : b ≠ 0) (h : a * b = c) : a⁻¹ = c⁻¹ * b := by
  rw [← h, mul_inv, inv_mul_cancel_right₀ hb]

theorem re_factor (c s t : ℂ) :
    (c * s * star (c * t)).re = Complex.normSq c * (s * star t).re := by
  have h : c * s * star (c * t) = (Complex.normSq c : ℂ) * (s * star t) := by
    rw [← Complex.mul_conj, star_mul']
    change _ = c * star c * _
    ring
  rw [h, Complex.re_ofReal_mul]

theorem base_line (X : E6) : (0 : E6) + (0 : ℝ) • X = 0 := by rw [zero_smul, add_zero]

end QOU.Eightfold.ButruilleNK.Flag
