import BraidKnotOctonion.Topology.OneLoop.GluingDeterminant

/-!
# The determinant of the 1-loop invariant under the 2–3 move

Two tetrahedra with the shape parameters `z` and `y` have a common face. The 2–3 move replaces them by three
tetrahedra around a new edge, the axis (Dimofte–Garoufalidis, arXiv 1202.6268, §3; Garoufalidis–Yoon,
arXiv 2411.03801).

* `TwoThree t w`: the shape parameters `t` before and `w` after the move, with `w l = z_l y_{-l}`;
* `twoPattern`, `threePattern`: the gluing patterns, for any integers at the six outer and the three polar edges;
* `pull`: the derivative of the logarithms of `w`, bordered by the equation of the axis, and its determinant
  `det_pull`;
* `exists_oneLoopDet_twoThree`: the determinants before and after the move differ by this factor and a sign.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A : Type*} [CommRing A]

/-- The corner of the tetrahedron `i` that faces the axis edge `l`. The two tetrahedra lie on
different sides of their common face, so the second one runs through its corners in the other direction. -/
def idx (i : Fin 2) (l : Fin 3) : Fin 3 := if i = 0 then l else -l

/-- **The shape parameters of a 2–3 move.** -/
structure TwoThree (t : Fin 2 → Fin 3 → Aˣ) (w : Fin 3 → Fin 3 → Aˣ) : Prop where
  small : ∀ i, IsShape (t i)
  large : ∀ l, IsShape (w l)
  axis : ∀ l, w l 0 = t 0 l * t 1 (-l)

namespace TwoThree

variable {t : Fin 2 → Fin 3 → Aˣ} {w : Fin 3 → Fin 3 → Aˣ}

/-- The last of the numbers `ζ`, without a division. -/
theorem zeta_two_eq {s : Fin 3 → Aˣ} (hs : IsShape s) : (zeta s 2 : A) = -(↑(s 0)⁻¹ * s 1) := by
  have h0 : (s 0 : A) * ↑(s 0)⁻¹ = 1 := Units.mul_inv _
  have h1 : (s 1 : A) * (1 - s 0) = 1 := by rw [← hs.one]; exact Units.mul_inv _
  have h2 := hs.zeta_two
  linear_combination (-(↑(s 0)⁻¹ * s 1 : A)) * h2 - (zeta s 2 : A) * h1 -
    (zeta s 2 : A) * (1 - s 0) * s 1 * h0

/-- The relations between the shape parameters, in terms of `a = z`, `b = y`, `c = (1 - z)⁻¹`,
`d = (1 - y)⁻¹` and `u = (1 - y z)⁻¹`. -/
theorem relations (h : TwoThree t w) : ∃ a b a1 b1 c d u : A,
    (a = t 0 0 ∧ b = t 1 0 ∧ a1 = ↑(t 0 0)⁻¹ ∧ b1 = ↑(t 1 0)⁻¹ ∧ c = t 0 1 ∧ d = t 1 1 ∧ u = w 0 1) ∧
    (a * a1 - 1 = 0 ∧ b * b1 - 1 = 0 ∧ a * c - c + 1 = 0 ∧ b * d - d + 1 = 0 ∧ a * b * u - u + 1 = 0) ∧
    ((w 0 0 : A) = a * b ∧ (w 1 0 : A) = c * (1 - b1) ∧ (w 2 0 : A) = (1 - a1) * d) ∧
    ((w 1 1 : A) = b * (1 - a) * u ∧ (w 2 1 : A) = a * (1 - b) * u) := by
  have ha : (t 0 0 : A) * ↑(t 0 0)⁻¹ = 1 := Units.mul_inv _
  have hb : (t 1 0 : A) * ↑(t 1 0)⁻¹ = 1 := Units.mul_inv _
  have inv1 : ∀ {s : Fin 3 → Aˣ}, IsShape s → (s 1 : A) * (1 - s 0) = 1 := fun hs => by
    rw [← hs.one]; exact Units.mul_inv _
  have hc := inv1 (h.small 0)
  have hd := inv1 (h.small 1)
  have w0 : (w 0 0 : A) = t 0 0 * t 1 0 := by rw [h.axis 0, Units.val_mul]; rfl
  have w1 : (w 1 0 : A) = t 0 1 * (1 - ↑(t 1 0)⁻¹) := by
    rw [h.axis 1, Units.val_mul, ← (h.small 1).two]; rfl
  have w2 : (w 2 0 : A) = (1 - ↑(t 0 0)⁻¹) * t 1 1 := by
    rw [h.axis 2, Units.val_mul, ← (h.small 0).two]; rfl
  have hu := inv1 (h.large 0)
  have hu1 := inv1 (h.large 1)
  have hu2 := inv1 (h.large 2)
  rw [w0] at hu
  rw [w1] at hu1
  rw [w2] at hu2
  refine ⟨_, _, _, _, _, _, _, ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨sub_eq_zero.2 ha, sub_eq_zero.2 hb, by linear_combination -hc, by linear_combination -hd,
      by linear_combination -hu⟩, ⟨w0, w1, w2⟩, ?_, ?_⟩
  · generalize (t 0 0 : A) = a, (t 1 0 : A) = b, (↑(t 1 0)⁻¹ : A) = b1, (t 0 1 : A) = c,
      (w 0 1 : A) = u, (w 1 1 : A) = u1 at *
    have key : b * (1 - a) * u * (1 - c * (1 - b1)) = 1 := by
      linear_combination (-a * c * u + c * u) * hb - (b * u - u) * hc + hu
    linear_combination (-u1) * key + b * (1 - a) * u * hu1
  · generalize (t 0 0 : A) = a, (t 1 0 : A) = b, (↑(t 0 0)⁻¹ : A) = a1, (t 1 1 : A) = d,
      (w 0 1 : A) = u, (w 2 1 : A) = u1 at *
    have key : a * (1 - b) * u * (1 - (1 - a1) * d) = 1 := by
      linear_combination (-b * d * u + d * u) * ha - (a * u - u) * hd + hu
    linear_combination (-u1) * key + a * (1 - b) * u * hu2

/-- The derivative of the shape parameter of `Δ_l`, in the parameter of the tetrahedron `j`. -/
def slope (t : Fin 2 → Fin 3 → Aˣ) (w : Fin 3 → Fin 3 → Aˣ) (j : Fin 2) (l : Fin 3) : A :=
  w l 0 * zeta (t j) (idx j l)

/-- At an axis edge the logarithmic derivatives agree. -/
theorem zeta_slope (j : Fin 2) (l : Fin 3) :
    (zeta (w l) 0 : A) * slope t w j l = zeta (t j) (idx j l) := by
  rw [slope, ← mul_assoc, zeta, if_pos rfl, Units.inv_mul, one_mul]

/-- **At a polar edge the logarithmic derivatives agree.** The angle `k` of the tetrahedron `i` is
divided into two angles, of the tetrahedra `k + 1` and `k + 2`. -/
theorem polar_slope (h : TwoThree t w) (i j : Fin 2) (k : Fin 3) :
    (zeta (w (k + 1)) (if i = 0 then 2 else 1) : A) * slope t w j (k + 1) +
      zeta (w (k + 2)) (if i = 0 then 1 else 2) * slope t w j (k + 2) =
    if i = j then (zeta (t i) (idx i k) : A) else 0 := by
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  have z0 : ∀ s : Fin 3 → Aˣ, zeta s 0 = (s 0)⁻¹ := fun s => by simp [zeta]
  have z2w : ∀ l, (zeta (w l) 2 : A) * w l 0 = -w l 1 := fun l => by
    have h0 : (↑(w l 0)⁻¹ : A) * w l 0 = 1 := Units.inv_mul _
    rw [zeta_two_eq (h.large l)]; linear_combination (-(w l 1 : A)) * h0
  have e2 : ∀ l x, (zeta (w l) 2 : A) * (w l 0 * x) = -w l 1 * x := fun l x => by
    rw [← mul_assoc, z2w]
  have y2 := zeta_two_eq (h.small 0)
  have y2' := zeta_two_eq (h.small 1)
  obtain ⟨a, b, a1, b1, c, d, u, ⟨ea, eb, ea1, eb1, ec, ed, eu⟩, ⟨ha, hb, hc, hd, hu⟩,
    ⟨w0, w1, w2⟩, ⟨u1, u2⟩⟩ := h.relations
  rw [← ea1, ← ec] at y2
  rw [← eb1, ← ed] at y2'
  have hac : a1 * c - c - a1 = 0 := by linear_combination c * ha - a1 * hc
  have hbd : b1 * d - d - b1 = 0 := by linear_combination d * hb - b1 * hd
  have hau : a1 * u - u * b - a1 = 0 := by linear_combination b * u * ha - a1 * hu
  have hbu : b1 * u - u * a - b1 = 0 := by linear_combination a * u * hb - b1 * hu
  have hcu : c * u * b - c * u + c - u * b = 0 := by linear_combination c * hu - u * b * hc
  have hdu : d * u * a - d * u + d - u * a = 0 := by linear_combination d * hu - u * a * hd
  have hcd : c * d - u * c - d * u + u = 0 := by
    linear_combination c * hdu - (d * u - u) * hc
  have n1 : (-1 : Fin 3) = 2 := rfl
  have n2 : (-2 : Fin 3) = 1 := rfl
  fin_cases i <;> fin_cases j <;> fin_cases k
  all_goals
    simp only [slope, idx, Fin.zero_eta, Fin.mk_one, Fin.isValue, if_true, one_ne_zero, if_false,
      zero_ne_one, Fin.reduceFinMk, Fin.reduceAdd, n1, n2, neg_zero, e2, z1, z0, y2, y2', zero_add]
    simp only [← ea, ← eb, ← ea1, ← eb1, ← ec, ← ed, ← eu, w0, w1, w2, u1, u2]
  · linear_combination (-a1*b*c*d*u + a1*c*d*u + b*c*d*u - c*d*u) * ha + (b*u) * hc + (-a1*c*u + c*u) * hd +
      (u) * hac + (1) * hau
  · linear_combination (-b*c*u + b*u + c*u) * ha + (-1) * hcu
  · linear_combination (a*c^2*u - c^2*u) * hb + (-b*c*u + c*u) * hc + (1) * hac + (-1) * hau + (1) * hcu
  · linear_combination (b*d^2*u - d^2*u) * ha + (-a*d*u + d*u) * hb + (-a*d*u + d*u) * hd
  · linear_combination (a*u) * hb + (a*u) * hd
  · linear_combination (-a*b1*c*d*u + a*c*d*u + b1*c*d*u - c*d*u) * hb + (-b1*d*u + d*u) * hc + (u) * hbd
  · linear_combination (-b*c*u + c*u) * ha + (a*c^2*u - c^2*u) * hb + (-b*c*u + c*u) * hc
  · linear_combination (-a1*b*c*d*u + a1*c*d*u + b*c*d*u - c*d*u) * ha + (-a1*c*u + c*u) * hd + (u) * hac
  · linear_combination (b*u) * ha + (b*u) * hc
  · linear_combination (-a*b1*c*d*u + a*c*d*u + b1*c*d*u - c*d*u) * hb + (-b1*d*u + d*u) * hc + (a*u) * hd +
      (u) * hbd + (1) * hbu
  · linear_combination (b*d^2*u - d^2*u) * ha + (-a*d*u + d*u) * hd + (1) * hbd + (-1) * hbu + (1) * hdu
  · linear_combination (-a*d*u + a*u + d*u) * hb + (-1) * hdu

/-- The three logarithmic derivatives of a tetrahedron have the sum zero. -/
theorem sum_zeta {s : Fin 3 → Aˣ} (hs : IsShape s) : ∑ q, (zeta s q : A) = 0 := by
  have h0 : (s 0 : A) * ↑(s 0)⁻¹ = 1 := Units.mul_inv _
  have h1 : (s 1 : A) * (1 - s 0) = 1 := by rw [← hs.one]; exact Units.mul_inv _
  rw [Fin.sum_univ_three, zeta_two_eq hs]
  simp only [zeta, if_true, one_ne_zero, if_false]
  linear_combination (s 1 : A) * h0 * (-1) - (↑(s 0)⁻¹ : A) * h1

/-- The change of variables: the first new variable moves only the shape parameter of `Δ₀`, the other
two are the shape parameters of the two tetrahedra. -/
def change (t : Fin 2 → Fin 3 → Aˣ) (w : Fin 3 → Fin 3 → Aˣ) (l c : Fin 3) : A :=
  Fin.cases (if l = 0 then (w 0 0 : A) else 0) (fun j => slope t w j l) c

/-- **The determinant of the change of variables.** -/
theorem famDet_change (h : TwoThree t w) :
    famDet (change t w) = (-((w 0 1)⁻¹ * (w 0 0)⁻¹ * (t 0 1 * t 1 1)) : Aˣ) := by
  have hw0 : (↑(w 0 0)⁻¹ : A) = ↑(t 0 0)⁻¹ * ↑(t 1 0)⁻¹ := by
    rw [h.axis 0, mul_inv, Units.val_mul]; rfl
  have hu : (↑(w 0 1)⁻¹ : A) = 1 - w 0 0 := (h.large 0).one
  have y2 := zeta_two_eq (h.small 0)
  have y2' := zeta_two_eq (h.small 1)
  obtain ⟨a, b, a1, b1, c, d, u, ⟨ea, eb, ea1, eb1, ec, ed, -⟩, ⟨ha, hb, hc, hd, -⟩,
    ⟨w0, w1, w2⟩, -⟩ := h.relations
  have n1 : (-1 : Fin 3) = 2 := rfl
  have n2 : (-2 : Fin 3) = 1 := rfl
  have c0 : ∀ l, change t w l 0 = if l = 0 then (w 0 0 : A) else 0 := fun _ => rfl
  have c1 : ∀ l, change t w l 1 = slope t w 0 l := fun _ => rfl
  have c2 : ∀ l, change t w l 2 = slope t w 1 l := fun _ => rfl
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  have hac : a1 * c - c - a1 = 0 := by linear_combination c * ha - a1 * hc
  have hbd : b1 * d - d - b1 = 0 := by linear_combination d * hb - b1 * hd
  rw [famDet_three]
  simp only [c0, c1, c2, slope, idx, if_true, one_ne_zero, if_false, n1, n2, y2, y2', z1,
    Units.val_neg, Units.val_mul, hu, hw0, Fin.reduceEq, ← ea, ← eb, ← ea1, ← eb1, ← ec, ← ed, w0, w1, w2]
  linear_combination (-a1 * b * b1 ^ 2 * c ^ 2 * d ^ 2 + a1 * b * b1 * c ^ 2 * d ^ 2 +
      b * b1 ^ 2 * c ^ 2 * d ^ 2 - b * b1 * c * d - b * c ^ 2 * d ^ 2) * ha +
    (-a * c ^ 2 * d ^ 2 - a1 * b1 * c ^ 2 * d ^ 2 + a1 * c ^ 2 * d ^ 2 + b1 * c ^ 2 * d ^ 2 - c * d) * hb +
    (b * c * d ^ 2 - c * d ^ 2) * hc + (-c * d) * hd +
    (-b1 * c * d ^ 2 - b1 * d ^ 2 + b1 * d + c * d ^ 2 + d ^ 2) * hac + (-a1 * d - c * d) * hbd

/-- The pull-back of a row along the change of variables. -/
def pull {K : Type*} (t : Fin 2 → Fin 3 → Aˣ) (w : Fin 3 → Fin 3 → Aˣ) :
    (K ⊕ Fin 3 → A) →ₗ[A] K ⊕ Fin 3 → A where
  toFun r := Sum.elim (fun k => r (.inl k)) fun c => ∑ l, r (.inr l) * change t w l c
  map_add' r r' := by
    ext (k | c)
    · rfl
    · simp [add_mul, sum_add_distrib]
  map_smul' a r := by
    ext (k | c)
    · rfl
    · simp [mul_sum, mul_assoc]

theorem det_pull {K : Type*} [Fintype K] [DecidableEq K] :
    LinearMap.det (pull (K := K) t w) = famDet (change t w) := by
  rw [← famDet_single]
  let b : K ⊕ Fin 3 → Fin 2 := Sum.elim (fun _ => 0) fun _ => 1
  rw [famDet_triangular_fintype _ b, Fin.prod_univ_two,
    blockDet_equiv _ b 0 Sum.inl Sum.inl_injective (by rintro (_ | j) <;> simp [b]),
    blockDet_equiv _ b 1 Sum.inr Sum.inr_injective (by rintro (_ | j) <;> simp [b])]
  · have e0 : (fun j i : K => pull (K := K) t w (Pi.single (Sum.inl j) 1) (Sum.inl i)) =
        fun j => Pi.single j 1 := by
      ext j i; simp [pull, Pi.single_apply]
    have e1 : (fun j i : Fin 3 => pull (K := K) t w (Pi.single (Sum.inr j) 1) (Sum.inr i)) =
        change t w := by
      ext j i; simp [pull, Pi.single_apply]
    rw [e0, e1, famDet_one, one_mul]
  · rintro (i | i) (j | j) hij <;> simp_all [b, pull, Pi.single_apply]

end TwoThree

section Patterns

variable {E K : Type*} (N : E → K → Fin 3 → ℤ) (m : E → Fin 3 → ℤ) (p : E → Fin 2 → Fin 3 → ℤ)

/-- **The gluing pattern with two tetrahedra.** The bipyramid has three equatorial edges, which `e`
meets `m e l` times, and three edges at each apex `i`, which `e` meets `p e i l` times. The
tetrahedron `i` has the angle `idx i l` at the equatorial edge `l` and at the opposite edge at the apex. -/
def twoPattern (e : E) : K ⊕ Fin 2 → Fin 3 → ℤ :=
  Sum.elim (N e) fun i q => m e (idx i q) + p e i (idx i q)

/-- **The gluing pattern with three tetrahedra around the axis.** The equation `none` is the one of the axis. -/
def threePattern : Option E → K ⊕ Fin 3 → Fin 3 → ℤ
  | none => Sum.elim (fun _ _ => 0) fun _ q => if q = 0 then 1 else 0
  | some e => Sum.elim (N e) fun l q => if q = 0 then m e l else
      if q = 1 then p e 0 (l + 1) + p e 1 (l + 2) else p e 0 (l + 2) + p e 1 (l + 1)

/-- The shape parameters of the family `K` and of the tetrahedra of the bipyramid. -/
abbrev withShapes {n : ℕ} (s : K → Fin 3 → Aˣ) (t : Fin n → Fin 3 → Aˣ) : K ⊕ Fin n → Fin 3 → Aˣ :=
  Sum.elim s t

variable {t : Fin 2 → Fin 3 → Aˣ} {w : Fin 3 → Fin 3 → Aˣ} (s : K → Fin 3 → Aˣ)

/-- **The rows of the two patterns correspond** under the change of variables. -/
theorem pull_row_some (h : TwoThree t w) (e : E) (i : Fin 2) :
    TwoThree.pull t w (gluingRow (withShapes s w) (threePattern N m p (some e))) (.inr i.succ) =
      gluingRow (withShapes s t) (twoPattern N m p e) (.inr i) := by
  have hz := TwoThree.zeta_slope (t := t) (w := w) i
  have h0 := fun k => h.polar_slope 0 i k
  have h1 := fun k => h.polar_slope 1 i k
  change ∑ l, gluingRow (withShapes s w) (threePattern N m p (some e)) (.inr l) * TwoThree.slope t w i l = _
  simp only [gluingRow, threePattern, twoPattern, withShapes, Sum.elim_inr, Fin.sum_univ_three]
  have a0 := hz 0
  have a1 := hz 1
  have a2 := hz 2
  have b0 := h0 0
  have b1 := h0 1
  have b2 := h0 2
  have c0 := h1 0
  have c1 := h1 1
  have c2 := h1 2
  have n1 : (-1 : Fin 3) = 2 := rfl
  have n2 : (-2 : Fin 3) = 1 := rfl
  fin_cases i <;>
  · simp only [idx, Fin.zero_eta, Fin.mk_one, Fin.isValue, if_true, one_ne_zero, if_false, zero_ne_one,
      Fin.reduceAdd, Fin.reduceEq, n1, n2, neg_zero, zero_add, Int.cast_add] at *
    linear_combination (m e 0 : A) * a0 + (m e 1 : A) * a1 + (m e 2 : A) * a2 + (p e 0 0 : A) * b0 +
      (p e 0 1 : A) * b1 + (p e 0 2 : A) * b2 + (p e 1 0 : A) * c0 + (p e 1 1 : A) * c1 + (p e 1 2 : A) * c2

theorem pull_row_axis (h : TwoThree t w) (i : Fin 2) :
    TwoThree.pull t w (gluingRow (withShapes s w) (threePattern N m p none)) (.inr i.succ) = 0 := by
  have hz := TwoThree.zeta_slope (t := t) (w := w) i
  have hs := TwoThree.sum_zeta (h.small i)
  change ∑ l, gluingRow (withShapes s w) (threePattern N m p none) (.inr l) * TwoThree.slope t w i l = _
  rw [Fin.sum_univ_three] at hs ⊢
  have a0 := hz 0
  have a1 := hz 1
  have a2 := hz 2
  have n1 : (-1 : Fin 3) = 2 := rfl
  have n2 : (-2 : Fin 3) = 1 := rfl
  simp only [gluingRow, threePattern, withShapes, Sum.elim_inr, Fin.sum_univ_three, if_true, one_ne_zero,
    if_false, Fin.reduceEq, Int.cast_one, Int.cast_zero, one_mul, zero_mul, add_zero, a0, a1, a2]
  fin_cases i <;> simp only [idx, Fin.zero_eta, Fin.mk_one, Fin.isValue, if_true, one_ne_zero, if_false,
    n1, n2, neg_zero] at *
  · exact hs
  · linear_combination hs

theorem pull_row_axis_zero :
    TwoThree.pull t w (gluingRow (withShapes s w) (threePattern N m p none)) (.inr 0) = 1 := by
  change ∑ l, gluingRow (withShapes s w) (threePattern N m p none) (.inr l) *
    (if l = 0 then (w 0 0 : A) else 0) = 1
  simp [gluingRow, threePattern, withShapes, zeta, Fin.sum_univ_three]

/-- The new variables: the one of `Δ₀`, the tetrahedra of `K`, and the two tetrahedra of the bipyramid. -/
def newIndex : Option (K ⊕ Fin 2) ≃ K ⊕ Fin 3 where
  toFun
    | none => .inr 0
    | some (.inl k) => .inl k
    | some (.inr i) => .inr i.succ
  invFun
    | .inl k => some (.inl k)
    | .inr l => Fin.cases none (fun i => some (.inr i)) l
  left_inv := by rintro (_ | k | i) <;> simp
  right_inv := by
    rintro (k | l)
    · rfl
    · refine Fin.cases ?_ (fun i => ?_) l <;> simp

/-- **The determinants before and after a 2–3 move.** -/
theorem exists_oneLoopDet_twoThree [Fintype K] [DecidableEq K] (h : TwoThree t w)
    (σ : K ⊕ Fin 2 ≃ E) (τ : K ⊕ Fin 3 ≃ Option E) :
    ∃ ε : ℤˣ, (-((w 0 1)⁻¹ * (w 0 0)⁻¹ * (t 0 1 * t 1 1)) : Aˣ) *
        oneLoopDet (withShapes s w) (threePattern N m p) τ =
      ((ε : ℤ) : A) * oneLoopDet (withShapes s t) (twoPattern N m p) σ := by
  rw [oneLoopDet, ← h.famDet_change, ← TwoThree.det_pull (K := K), ← famDet_map]
  refine exists_famDet_border (fun e => gluingRow (withShapes s t) (twoPattern N m p e))
    (fun e => TwoThree.pull t w (gluingRow (withShapes s w) (threePattern N m p e))) σ τ newIndex
    (pull_row_axis_zero N m p s) ?_ ?_
  · rintro (k | i)
    · change gluingRow (withShapes s w) (threePattern N m p none) (.inl k) = 0
      simp [gluingRow, threePattern]
    · exact pull_row_axis N m p s h i
  · rintro e (k | i)
    · rfl
    · exact pull_row_some N m p s h e i

end Patterns

end OneLoopTorsion
