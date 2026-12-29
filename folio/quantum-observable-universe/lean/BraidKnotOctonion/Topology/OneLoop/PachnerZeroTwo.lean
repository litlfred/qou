import BraidKnotOctonion.Topology.OneLoop.PachnerTwoThreeInvariant

/-!
# The 1-loop invariant under the 0–2 move

The 0–2 move opens two faces along a common edge and puts two tetrahedra between them. They meet at a new edge
of degree two, so their shape parameters are inverse to each other, and the common edge becomes two edges
(Garoufalidis–Yoon, arXiv 2411.03801). For any gluing pattern and shape parameters that are units of any
commutative ring:

* `exists_oneLoop_zeroTwo`: the 1-loop invariant is the same, up to the sign, before and after the move;
* `exists_zeroTwo`: the two new tetrahedra exist for every choice of the first one;
* `gluingProd_open`, `gluingProd_closed`: the equations after the move at the shape parameters;
* `IsFlat.restrict`, `exists_extend`: a flattening after the move, with the sum zero at the outer corners,
  restricts to one before the move, and each flattening before the move is such a restriction.

The hypothesis `f (.inr 0) 1 + f (.inr 1) 2 = 0` is about the flattening. It holds for the extensions of
`exists_extend`.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A E K : Type*} [CommRing A]

/-- **The shape parameters of a 0–2 move**: the two new tetrahedra have inverse shape parameters. -/
structure ZeroTwo (w : Fin 2 → Fin 3 → Aˣ) : Prop where
  shape : ∀ i, IsShape (w i)
  axis : w 0 0 * w 1 0 = 1

namespace ZeroTwo

variable {w : Fin 2 → Fin 3 → Aˣ}

theorem units (h : ZeroTwo w) : w 1 0 = (w 0 0)⁻¹ ∧ w 1 1 = -(w 0 0 * w 0 1) := by
  have h1 : w 1 0 = (w 0 0)⁻¹ := (inv_eq_of_mul_eq_one_right h.axis).symm
  refine ⟨h1, ?_⟩
  have e1 := (h.shape 1).one
  have e0 : (w 0 1 : A) * (1 - w 0 0) = 1 := by rw [← (h.shape 0).one]; exact Units.mul_inv _
  have e2 : (w 1 1 : A) * ↑(w 1 1)⁻¹ = 1 := Units.mul_inv _
  have e3 : (w 0 0 : A) * ↑(w 0 0)⁻¹ = 1 := Units.mul_inv _
  rw [e1, h1] at e2
  refine Units.ext ?_
  rw [Units.val_neg, Units.val_mul]
  linear_combination (-(w 1 1 : A)) * e0 - (w 0 0 * w 0 1 : A) * e2 - (w 0 1 * w 1 1 : A) * e3

/-- At an outer edge the angles of the two tetrahedra cancel. -/
theorem outer (h : ZeroTwo w) : w 0 1 * w 1 2 = 1 ∧ w 0 2 * w 1 1 = 1 := by
  obtain ⟨h0, h1⟩ := h.units
  have e0 := shape_two (h.shape 0)
  have e1 := shape_two (h.shape 1)
  rw [e0, e1, h0, h1]
  constructor <;> simp [mul_comm, mul_left_comm]

end ZeroTwo

/-- **The two new tetrahedra exist** for every choice of the first one. -/
theorem exists_zeroTwo {s : Fin 3 → Aˣ} (hs : IsShape s) : ∃ w, ZeroTwo w ∧ w 0 = s := by
  have h1 : (s 1 : A) * (1 - s 0) = 1 := by rw [← hs.one]; exact Units.mul_inv _
  have h0 : (s 0 : A) * ↑(s 0)⁻¹ = 1 := Units.mul_inv _
  obtain ⟨r, hr, r0, -⟩ := exists_shape (s 0)⁻¹ (-(s 0 * s 1)) (by
    rw [Units.val_neg, Units.val_mul]
    linear_combination h1 + (s 1 : A) * h0)
  refine ⟨![s, r], ⟨fun i => ?_, ?_⟩, rfl⟩
  · fin_cases i
    exacts [hs, hr]
  · change s 0 * r 0 = 1
    rw [r0, mul_inv_cancel]

section Patterns

variable (N : E → K → Fin 3 → ℤ) (P Q : K → Fin 3 → ℤ) (x y : Option (Option E) → ℤ)

/-- **The pattern before the move.** The equation `none` is the one of the edge that the move divides. -/
def closedPattern : Option E → K → Fin 3 → ℤ
  | none => P + Q
  | some e => N e

/-- **The pattern after the move.** The equation `none` is the one of the new edge of degree two; `some none`
and `some (some none)` are the ones of the two halves of the divided edge. The equation `some o` meets the outer
edges of the two new tetrahedra `x o` and `y o` times. -/
def openPattern : Option (Option (Option E)) → K ⊕ Fin 2 → Fin 3 → ℤ
  | none => Sum.elim (fun _ _ => 0) fun _ q => if q = 0 then 1 else 0
  | some none => Sum.elim P fun i q =>
      if q = 0 then (if i = 0 then 1 else 0) else if (i = 0 ↔ q = 1) then x none else y none
  | some (some none) => Sum.elim Q fun i q =>
      if q = 0 then (if i = 0 then 0 else 1) else if (i = 0 ↔ q = 1) then x (some none) else y (some none)
  | some (some (some e)) => Sum.elim (N e) fun i q =>
      if q = 0 then 0 else if (i = 0 ↔ q = 1) then x (some (some e)) else y (some (some e))

variable {w : Fin 2 → Fin 3 → Aˣ} (s : K → Fin 3 → Aˣ)

/-- The two new variables: `w 1`, and the common variation that keeps `w 0 * w 1 = 1`. -/
def fold (w : Fin 2 → Fin 3 → Aˣ) (l c : Fin 2) : A :=
  if c = 0 then (if l = 0 then 0 else w 1 0) else if l = 0 then w 0 0 else -w 1 0

/-- The pull-back of a row along the change of variables. -/
def foldPull (w : Fin 2 → Fin 3 → Aˣ) : (K ⊕ Fin 2 → A) →ₗ[A] K ⊕ Fin 2 → A where
  toFun r := Sum.elim (fun k => r (.inl k)) fun c => ∑ l, r (.inr l) * fold w l c
  map_add' r r' := by
    ext (k | c)
    · rfl
    · simp [add_mul, sum_add_distrib]
  map_smul' a r := by
    ext (k | c)
    · rfl
    · simp [mul_sum, mul_assoc, mul_add]

theorem det_foldPull [Fintype K] [DecidableEq K] (h : ZeroTwo w) :
    LinearMap.det (foldPull (K := K) w) = -1 := by
  rw [← famDet_single]
  let b : K ⊕ Fin 2 → Fin 2 := Sum.elim (fun _ => 0) fun _ => 1
  rw [famDet_triangular_fintype _ b, Fin.prod_univ_two,
    blockDet_equiv _ b 0 Sum.inl Sum.inl_injective (by rintro (_ | j) <;> simp [b]),
    blockDet_equiv _ b 1 Sum.inr Sum.inr_injective (by rintro (_ | j) <;> simp [b])]
  · have e0 : (fun j i : K => foldPull (K := K) w (Pi.single (Sum.inl j) 1) (Sum.inl i)) =
        fun j => Pi.single j 1 := by
      ext j i; simp [foldPull, Pi.single_apply]
    have e1 : (fun j i : Fin 2 => foldPull (K := K) w (Pi.single (Sum.inr j) 1) (Sum.inr i)) = fold w := by
      ext j i; fin_cases j <;> simp [foldPull, Pi.single_apply]
    have hx : (w 0 0 : A) * w 1 0 = 1 := by rw [← Units.val_mul, h.axis, Units.val_one]
    rw [e0, e1, famDet_one, one_mul, famDet_two]
    simp only [fold, if_true, one_ne_zero, if_false]
    linear_combination -hx
  · rintro (i | i) (j | j) hij <;> simp_all [b, foldPull, Pi.single_apply]

/-- The new variables: the variation of `w 1`, the common variation, and the tetrahedra of `K`. -/
def foldIndex : Option (Option K) ≃ K ⊕ Fin 2 where
  toFun
    | none => .inr 0
    | some none => .inr 1
    | some (some k) => .inl k
  invFun
    | .inl k => some (some k)
    | .inr l => if l = 0 then none else some none
  left_inv := by rintro (_ | _ | k) <;> simp
  right_inv := by
    rintro (k | l)
    · rfl
    · fin_cases l <;> simp

/-- The rows of the open pattern, in the common variation. -/
theorem foldPull_row (h : ZeroTwo w) (o : Option (Option (Option E))) :
    foldPull w (gluingRow (withShapes s w) (openPattern N P Q x y o)) (.inr 1) =
      match o with
      | some none => 1
      | some (some none) => -1
      | _ => 0 := by
  obtain ⟨h0, h1⟩ := h.units
  have z0 : ∀ s : Fin 3 → Aˣ, zeta s 0 = (s 0)⁻¹ := fun s => by simp [zeta]
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  have a0 : (↑(w 0 0)⁻¹ : A) * w 0 0 = 1 := Units.inv_mul _
  change ∑ l, gluingRow (withShapes s w) (openPattern N P Q x y o) (.inr l) *
    (if l = 0 then (w 0 0 : A) else -w 1 0) = _
  rcases o with _ | _ | _ | e <;>
    simp only [gluingRow, openPattern, withShapes, Sum.elim_inr, Fin.sum_univ_two, Fin.sum_univ_three,
      if_true, one_ne_zero, zero_ne_one, if_false, Fin.reduceEq, and_true, and_false, true_and, false_and,
      iff_true, iff_false, true_iff, false_iff, not_true, not_false_iff, Int.cast_zero, Int.cast_one,
      zeta_two_unit (h.shape _), z0, z1, h0, h1, inv_inv, Units.val_neg, Units.val_mul]
  · linear_combination 0 * a0
  · linear_combination (1 - (x none : A) * w 0 1 * w 0 0) * a0
  · linear_combination (-1 - (x (some none) : A) * w 0 1 * w 0 0) * a0
  · linear_combination (-(x (some (some e)) : A) * w 0 1 * w 0 0) * a0

theorem foldPull_axis (h : ZeroTwo w) :
    foldPull w (gluingRow (withShapes s w) (openPattern N P Q x y none)) (.inr 0) = 1 := by
  change ∑ l, gluingRow (withShapes s w) (openPattern N P Q x y none) (.inr l) *
    (if l = 0 then 0 else (w 1 0 : A)) = 1
  simp [gluingRow, openPattern, zeta, Fin.sum_univ_three]

/-- **The determinants before and after a 0–2 move** agree up to the sign. -/
theorem exists_oneLoopDet_zeroTwo [Fintype K] [DecidableEq K] (h : ZeroTwo w) (σ : K ≃ Option E)
    (τ : K ⊕ Fin 2 ≃ Option (Option (Option E))) :
    ∃ ε : ℤˣ, oneLoopDet (withShapes s w) (openPattern N P Q x y) τ =
      ((ε : ℤ) : A) * oneLoopDet s (closedPattern N P Q) σ := by
  -- The rows of the open pattern without the axis, and without the variation of `w 1`.
  let R₁ : Option (Option E) → Option K → A := fun o j =>
    foldPull w (gluingRow (withShapes s w) (openPattern N P Q x y (some o))) (foldIndex (some j))
  obtain ⟨ε₁, h1⟩ := exists_famDet_border R₁
    (fun o => foldPull w (gluingRow (withShapes s w) (openPattern N P Q x y o))) σ.optionCongr τ foldIndex
    (foldPull_axis N P Q x y s h) (by
      rintro (_ | k)
      · exact foldPull_row N P Q x y s h none
      · change gluingRow (withShapes s w) (openPattern N P Q x y none) (.inl k) = 0
        simp [gluingRow, openPattern]) fun _ _ => rfl
  obtain ⟨ε₂, h2⟩ := exists_famDet_elim (fun o => gluingRow s (closedPattern N P Q o)) R₁ σ σ.optionCongr
    (Equiv.refl _) (fun o => o.elim (-1) fun _ => 0) (foldPull_row N P Q x y s h (some none)) (by
      rintro (_ | e)
      · exact foldPull_row N P Q x y s h (some (some none))
      · exact foldPull_row N P Q x y s h (some (some (some e)))) (by
      rintro (_ | e) k
      · change gluingRow (withShapes s w) (openPattern N P Q x y (some (some none))) (.inl k) -
          (-1) * gluingRow (withShapes s w) (openPattern N P Q x y (some none)) (.inl k) = _
        simp only [gluingRow, openPattern, closedPattern, Sum.elim_inl, Pi.add_apply, Int.cast_add, add_mul,
          sum_add_distrib]
        ring
      · change gluingRow (withShapes s w) (openPattern N P Q x y (some (some (some e)))) (.inl k) - 0 * _ = _
        rw [zero_mul, sub_zero]
        rfl)
  rw [famDet_map, det_foldPull h] at h1
  refine ⟨-(ε₁ * ε₂), ?_⟩
  rw [oneLoopDet, oneLoopDet]
  push_cast
  linear_combination -h1 - (ε₁ : ℤ) * h2

/-- **The equations of the open pattern** at the shape parameters: the one of the new edge holds, the halves
of the divided edge have the new factors `w 0` and `w 1`, and the others do not change. -/
theorem gluingProd_open [Fintype K] (h : ZeroTwo w) (o : Option (Option (Option E))) :
    gluingProd (withShapes s w) (openPattern N P Q x y o) =
      match o with
      | none => 1
      | some none => gluingProd s P * w 0 0
      | some (some none) => gluingProd s Q * w 1 0
      | some (some (some e)) => gluingProd s (N e) := by
  obtain ⟨h1, h2⟩ := h.outer
  have hx := h.axis
  rcases o with _ | _ | _ | e <;>
    simp only [gluingProd, openPattern, withShapes, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr,
      Fin.prod_univ_two, Fin.prod_univ_three, if_true, one_ne_zero, zero_ne_one, if_false, Fin.reduceEq,
      and_true, and_false, true_and, false_and, iff_true, iff_false, true_iff, false_iff, not_true,
      not_false_iff, zpow_zero, zpow_one, prod_const_one, one_mul, mul_one, hx]
  all_goals
    have e1 : w 1 2 = (w 0 1)⁻¹ := (inv_eq_of_mul_eq_one_right h1).symm
    have e2 : w 1 1 = (w 0 2)⁻¹ := (inv_eq_of_mul_eq_one_right h2).symm
    rw [e1, e2, inv_zpow, inv_zpow]
    apply Additive.ofMul.injective
    simp only [ofMul_mul, ofMul_inv]
    abel

/-- The equation of the undivided edge is the product of the ones of its halves. -/
theorem gluingProd_closed [Fintype K] :
    gluingProd s (closedPattern N P Q none) = gluingProd s P * gluingProd s Q := by
  simp only [gluingProd, closedPattern, Pi.add_apply, zpow_add, prod_mul_distrib]

variable [Fintype K]

/-- **A flattening of the open pattern** with the sum zero at the outer corners restricts to one of the closed
pattern. -/
theorem IsFlat.restrict {c : E → ℤ} {f : K ⊕ Fin 2 → Fin 3 → ℤ}
    (h : IsFlat (openPattern N P Q x y) (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) f)
    (h0 : f (.inr 0) 1 + f (.inr 1) 2 = 0) :
    IsFlat (closedPattern N P Q) (fun o => o.elim 2 c) fun k => f (.inl k) := by
  have t0 := h.tet (.inr 0)
  have t1 := h.tet (.inr 1)
  have a := h.sum none
  have b := h.sum (some none)
  have d := h.sum (some (some none))
  simp only [gluingSum, openPattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, Fin.sum_univ_two,
    if_true, one_ne_zero, zero_ne_one, if_false, Fin.reduceEq, and_true, and_false,
    true_and, false_and, iff_true, iff_false, true_iff, false_iff, not_true, not_false_iff, zero_mul, one_mul,
    add_zero, zero_add, sum_const_zero, Option.elim,
    Fin.sum_univ_three (M := ℤ)] at a b d
  refine ⟨fun k => h.tet (.inl k), ?_⟩
  rintro (_ | e)
  · have hs : gluingSum (closedPattern N P Q none) (fun k => f (.inl k)) =
        gluingSum P (fun k => f (.inl k)) + gluingSum Q fun k => f (.inl k) := by
      simp only [gluingSum, closedPattern, Pi.add_apply, add_mul, sum_add_distrib]
    change _ = 2
    rw [hs]
    simp only [gluingSum, Fin.sum_univ_three (M := ℤ)]
    linear_combination b + d - a - (x none + x (some none)) * h0 -
      (y none + y (some none)) * (t0 + t1 - a - h0)
  · have he := h.sum (some (some (some e)))
    simp only [gluingSum, openPattern, closedPattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
      Fin.sum_univ_two, Fin.sum_univ_three, if_true, one_ne_zero, zero_ne_one, if_false, Fin.reduceEq,
      iff_true, iff_false, true_iff, false_iff, not_true, not_false_iff, zero_mul, zero_add, Option.elim]
      at he ⊢
    linear_combination he - x (some (some e)) * h0 - y (some (some e)) * (t0 + t1 - a - h0)

/-- **Every flattening of the closed pattern extends** to one of the open pattern. -/
theorem exists_extend {c : E → ℤ} {g : K → Fin 3 → ℤ}
    (h : IsFlat (closedPattern N P Q) (fun o => o.elim 2 c) g) :
    ∃ f, IsFlat (openPattern N P Q x y) (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) f ∧
      f (.inr 0) 1 + f (.inr 1) 2 = 0 ∧ (fun k => f (.inl k)) = g := by
  have hs : gluingSum P g + gluingSum Q g = 2 := by
    refine Eq.trans ?_ (h.sum none)
    simp only [gluingSum, closedPattern, Pi.add_apply, add_mul, sum_add_distrib]
  let f : K ⊕ Fin 2 → Fin 3 → ℤ := Sum.elim g fun i q =>
    if i = 0 then (if q = 0 then 2 - gluingSum P g else if q = 1 then 0 else gluingSum P g - 1)
    else if q = 0 then 2 - gluingSum Q g else if q = 1 then gluingSum Q g - 1 else 0
  refine ⟨f, ⟨?_, ?_⟩, ?_, rfl⟩
  · rintro (k | i)
    · exact h.tet k
    · fin_cases i <;> simp [f] <;> ring
  · rintro (_ | _ | _ | e)
    · change _ = 2
      have : gluingSum (openPattern N P Q x y none) f = f (.inr 0) 0 + f (.inr 1) 0 := by
        simp [gluingSum, openPattern, Fin.sum_univ_three]
      rw [this]
      simp only [f, Sum.elim_inr, if_true, one_ne_zero, if_false]
      linarith
    · change _ = 2
      have : gluingSum (openPattern N P Q x y (some none)) f = gluingSum P g + f (.inr 0) 0 +
          y none * (f (.inr 0) 2 + f (.inr 1) 1) := by
        simp [gluingSum, openPattern, f, Fin.sum_univ_three]
        ring
      rw [this]
      simp only [f, Sum.elim_inr, if_true, one_ne_zero, if_false, Fin.reduceEq]
      linear_combination y none * hs
    · change _ = 2
      have : gluingSum (openPattern N P Q x y (some (some none))) f = gluingSum Q g + f (.inr 1) 0 +
          y (some none) * (f (.inr 0) 2 + f (.inr 1) 1) := by
        simp [gluingSum, openPattern, f, Fin.sum_univ_three]
        ring
      rw [this]
      simp only [f, Sum.elim_inr, if_true, one_ne_zero, if_false, Fin.reduceEq]
      linear_combination y (some none) * hs
    · change _ = c e
      have : gluingSum (openPattern N P Q x y (some (some (some e)))) f = gluingSum (N e) g +
          (y (some (some e)) * f (.inr 0) 2 + y (some (some e)) * f (.inr 1) 1) := by
        simp [gluingSum, openPattern, f, Fin.sum_univ_three]
      rw [this, show gluingSum (N e) g = c e from h.sum (some e)]
      simp only [f, Sum.elim_inr, if_true, one_ne_zero, if_false, Fin.reduceEq]
      linear_combination y (some (some e)) * hs
  · simp [f]

/-- The product of powers in the 0–2 move, in a commutative group. -/
theorem fold_aux {G : Type*} [AddCommGroup G] (a u : G) (f g : Fin 3 → ℤ) (hf : f 0 + (f 1 + f 2) = 1)
    (hg : g 0 + (g 1 + g 2) = 1) (h : f 0 + g 0 = 2) (h0 : f 1 + g 2 = 0) :
    (f 0 • -a + f 1 • u + f 2 • (-a + u)) + (g 0 • a + g 1 • (a + u) + g 2 • (a + (a + u))) = 0 := by
  have e1 : g 2 = -f 1 := by linarith
  have e2 : g 0 = 2 - f 0 := by linarith
  have e3 : g 1 = f 0 + f 1 - 1 := by linarith
  have e4 : f 2 = 1 - f 0 - f 1 := by linarith
  rw [e1, e2, e3, e4]
  module

/-- **The products `∏ ζ^f` before and after a 0–2 move**, up to the sign. -/
theorem signEq_zetaPow_zeroTwo (h : ZeroTwo w) {c : E → ℤ} {f : K ⊕ Fin 2 → Fin 3 → ℤ}
    (hf : IsFlat (openPattern N P Q x y) (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) f)
    (h0 : f (.inr 0) 1 + f (.inr 1) 2 = 0) :
    SignEq (zetaPow (withShapes s w) f) (zetaPow s fun k => f (.inl k)) := by
  have a := hf.sum none
  simp only [gluingSum, openPattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, Fin.sum_univ_two,
    Fin.sum_univ_three, if_true, one_ne_zero, if_false, Fin.reduceEq, zero_mul, one_mul, add_zero, zero_add,
    sum_const_zero, Option.elim] at a
  have aux := fold_aux (G := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)))
    (.ofMul (QuotientGroup.mk (w 0 0))) (.ofMul (QuotientGroup.mk (w 0 1))) (f (.inr 0)) (f (.inr 1))
    (hf.tet (.inr 0)) (hf.tet (.inr 1)) a h0
  obtain ⟨u0, u1⟩ := h.units
  have z0 : ∀ s : Fin 3 → Aˣ, zeta s 0 = (s 0)⁻¹ := fun s => by simp [zeta]
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  rw [signEq_iff]
  simp only [zetaPow, withShapes, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr]
  rw [QuotientGroup.mk_mul]
  refine (congrArg (_ * ·) ?_).trans (mul_one _)
  simp only [Fin.prod_univ_three, Fin.prod_univ_two, z0, z1, zeta_two_unit (h.shape _), u0, u1, inv_inv,
    mul_neg, neg_neg, QuotientGroup.mk_mul, QuotientGroup.mk_zpow, mk_neg, QuotientGroup.mk_inv]
  exact aux

/-- **The 1-loop invariant does not change under a 0–2 move.** The determinant divided by `∏ ζ^f` is the same,
up to the sign, before and after the move. It is written without division. -/
theorem exists_oneLoop_zeroTwo [DecidableEq K] (h : ZeroTwo w) {c : E → ℤ} {f : K ⊕ Fin 2 → Fin 3 → ℤ}
    (hf : IsFlat (openPattern N P Q x y) (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) f)
    (h0 : f (.inr 0) 1 + f (.inr 1) 2 = 0) (σ : K ≃ Option E)
    (τ : K ⊕ Fin 2 ≃ Option (Option (Option E))) :
    ∃ ε : ℤˣ, oneLoopDet (withShapes s w) (openPattern N P Q x y) τ * zetaPow s (fun k => f (.inl k)) =
      ((ε : ℤ) : A) * oneLoopDet s (closedPattern N P Q) σ * zetaPow (withShapes s w) f := by
  obtain ⟨ε, h1⟩ := exists_oneLoopDet_zeroTwo N P Q x y s h σ τ
  obtain ⟨δ, h2⟩ := signEq_zetaPow_zeroTwo N P Q x y s h hf h0
  have hd : ((δ : ℤ) : A) * ((δ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
  refine ⟨ε * δ, ?_⟩
  rw [h1, h2]
  push_cast
  linear_combination (-(ε : ℤ) * oneLoopDet s (closedPattern N P Q) σ *
    (zetaPow s fun k => f (.inl k) : Aˣ)) * hd

end Patterns

end OneLoopTorsion
