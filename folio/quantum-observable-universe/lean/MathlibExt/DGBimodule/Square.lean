import MathlibExt.DGBimodule.Regular

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The complex `F ⊗ F` and its two bimodule structures

* `sq F`: the complex `F ⊗ F` over `R`, with the inner action `a (x ⊗ y) b = x b ⊗ a y`.
* `outerL`, `outerR`: the outer action `a (x ⊗ y) b = a x ⊗ y b`, which commutes with the inner action.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

/-! ### The complex `F ⊗ F` and the maps into it -/

section Sq

variable (F : Bi 𝓛)

/-- The module `F ⊗ F` over `R`. -/
def SqX : Type u := F.X ⊗[R] F.X

instance : AddCommGroup (SqX F) := inferInstanceAs (AddCommGroup (F.X ⊗[R] F.X))
instance : Module R (SqX F) := inferInstanceAs (Module R (F.X ⊗[R] F.X))

/-- Left multiplication on the second factor. -/
def innerL : L →ₐ[R] Module.End R (F.X ⊗[R] F.X) where
  toFun a := (Algebra.lsmul R R F.X a).lTensor F.X
  map_one' := by rw [map_one]; exact LinearMap.lTensor_id _ _
  map_mul' a b := by rw [map_mul]; exact LinearMap.lTensor_comp _ _ _
  map_zero' := by rw [map_zero]; exact LinearMap.lTensor_zero _
  map_add' a b := by rw [map_add]; exact LinearMap.lTensor_add _ _ _
  commutes' r := TensorProduct.ext' fun x y => by
    change x ⊗ₜ[R] (algebraMap R L r • y) = r • (x ⊗ₜ[R] y)
    rw [algebraMap_smul, TensorProduct.tmul_smul]

/-- Right multiplication on the first factor. -/
def innerR : Lᵐᵒᵖ →ₐ[R] Module.End R (F.X ⊗[R] F.X) where
  toFun a := (Algebra.lsmul R R F.X a).rTensor F.X
  map_one' := by rw [map_one]; exact LinearMap.rTensor_id _ _
  map_mul' a b := by rw [map_mul]; exact LinearMap.rTensor_comp _ _ _
  map_zero' := by rw [map_zero]; exact LinearMap.rTensor_zero _
  map_add' a b := by rw [map_add]; exact LinearMap.rTensor_add _ _ _
  commutes' r := TensorProduct.ext' fun x y => by
    change (algebraMap R Lᵐᵒᵖ r • x) ⊗ₜ[R] y = r • (x ⊗ₜ[R] y)
    rw [algebraMap_smul, TensorProduct.smul_tmul']

instance : Module L (SqX F) := Module.compHom (F.X ⊗[R] F.X) (innerL F).toRingHom
instance : Module Lᵐᵒᵖ (SqX F) := Module.compHom (F.X ⊗[R] F.X) (innerR F).toRingHom

/-- The element `x ⊗ y`. -/
def tm (x y : F.X) : SqX F := x ⊗ₜ[R] y

variable {F}

theorem smul_tm (a : L) (x y : F.X) : a • tm F x y = tm F x (a • y) := rfl
theorem op_smul_tm (b : Lᵐᵒᵖ) (x y : F.X) : b • tm F x y = tm F (b • x) y := rfl

theorem sq_induction {p : SqX F → Prop} (h0 : p 0) (ht : ∀ x y, p (tm F x y)) (ha : ∀ z w, p z → p w → p (z + w))
    (z : SqX F) : p z := TensorProduct.induction_on z h0 ht ha

instance : IsScalarTower R L (SqX F) := ⟨fun r a z => by
  change innerL F (r • a) z = r • innerL F a z; rw [map_smul]; rfl⟩
instance : IsScalarTower R Lᵐᵒᵖ (SqX F) := ⟨fun r a z => by
  change innerR F (r • a) z = r • innerR F a z; rw [map_smul]; rfl⟩
instance : SMulCommClass L Lᵐᵒᵖ (SqX F) := ⟨fun a b z => by
  refine sq_induction (p := fun z => a • b • z = b • a • z) (by simp only [smul_zero]) (fun x y => rfl)
    (fun z w hz hw => ?_) z
  simp only [smul_add, hz, hw]⟩

variable (F) in
/-- Outer left action: left multiplication on the first factor. -/
def outerL (a : L) : SqX F →ₗ[R] SqX F := (Algebra.lsmul R R F.X a).rTensor F.X
variable (F) in
/-- Outer right action: right multiplication on the second factor. -/
def outerR (b : Lᵐᵒᵖ) : SqX F →ₗ[R] SqX F := (Algebra.lsmul R R F.X b).lTensor F.X

@[simp] theorem outerL_tm (a : L) (x y : F.X) : outerL F a (tm F x y) = tm F (a • x) y := rfl
@[simp] theorem outerR_tm (b : Lᵐᵒᵖ) (x y : F.X) : outerR F b (tm F x y) = tm F x (b • y) := rfl

variable (F) in
/-- The differential `d (x ⊗ y) = d x ⊗ y + (-1)^p x ⊗ d y`, for `x` of degree `p`. -/
def sqD : SqX F →ₗ[R] SqX F := F.d.rTensor F.X + TensorProduct.map F.sgn F.d

theorem sqD_tm (x y : F.X) : sqD F (tm F x y) = tm F (F.d x) y + tm F (F.sgn x) (F.d y) := rfl

theorem sq_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : SqX F →ₗ[R] N}
    (h : ∀ x y, f (tm F x y) = g (tm F x y)) (z : SqX F) : f z = g z :=
  LinearMap.congr_fun (TensorProduct.ext' (g := (f : F.X ⊗[R] F.X →ₗ[R] N)) (h := g) h) z

theorem tm_add (x y z : F.X) : tm F x (y + z) = tm F x y + tm F x z := TensorProduct.tmul_add x y z
theorem add_tm (x y z : F.X) : tm F (x + y) z = tm F x z + tm F y z := TensorProduct.add_tmul x y z
theorem neg_tm (x z : F.X) : tm F (-x) z = -tm F x z := TensorProduct.neg_tmul x z
theorem tm_zero (x : F.X) : tm F x 0 = 0 := TensorProduct.tmul_zero _ x
theorem zero_tm (x : F.X) : tm F 0 x = 0 := TensorProduct.zero_tmul _ x

variable (F) in
/-- **The complex `F ⊗ F` over `R`, with the inner action** `a (x ⊗ y) b = x b ⊗ a y`. -/
def sq (hL : IsInternal 𝓛) : Bi 𝓛 where
  X := SqX F
  gr := tensorGr F.gr F.gr
  internal := tensor_internal F.internal F.internal
  left_mem {p g h a z} ha hz := by
    refine Submodule.span_induction (p := fun z _ => a • (show SqX F from z) ∈ tensorGr F.gr F.gr (p, g + h)) ?_
      (by simp only [smul_zero]; exact zero_mem _) (fun x y _ _ hx hy => by simp only [smul_add]; exact add_mem hx hy)
      (fun r x _ hx => by simp only [smul_comm a r]; exact Submodule.smul_mem _ r hx) hz
    rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩
    refine tmul_mem (a := i) (b := (j.1, g + j.2)) ?_ hx (F.left_mem ha hy)
    rw [Prod.ext_iff] at hij
    exact Prod.ext hij.1 ((add_left_comm _ _ _).trans (congrArg (g + ·) hij.2))
  right_mem {p g h a z} ha hz := by
    refine Submodule.span_induction (p := fun z _ => a • (show SqX F from z) ∈ tensorGr F.gr F.gr (p, g + h)) ?_
      (by simp only [smul_zero]; exact zero_mem _) (fun x y _ _ hx hy => by simp only [smul_add]; exact add_mem hx hy)
      (fun r x _ hx => by simp only [smul_comm a r]; exact Submodule.smul_mem _ r hx) hz
    rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩
    refine tmul_mem (a := (i.1, g + i.2)) (b := j) ?_ (F.right_mem ha hx) hy
    rw [Prod.ext_iff] at hij
    exact Prod.ext hij.1 ((add_assoc _ _ _).trans (congrArg (g + ·) hij.2))
  d := sqD F
  d_left a z := sq_ext (f := sqD F ∘ₗ Algebra.lsmul R R (SqX F) a) (g := Algebra.lsmul R R (SqX F) a ∘ₗ sqD F)
    (fun x y => by
      change sqD F (a • tm F x y) = a • sqD F (tm F x y)
      rw [smul_tm, sqD_tm, sqD_tm, smul_add, smul_tm, smul_tm, F.d_left]) z
  d_right a z := sq_ext (f := sqD F ∘ₗ Algebra.lsmul R R (SqX F) a) (g := Algebra.lsmul R R (SqX F) a ∘ₗ sqD F)
    (fun x y => by
      change sqD F (a • tm F x y) = a • sqD F (tm F x y)
      rw [op_smul_tm, sqD_tm, sqD_tm, smul_add, op_smul_tm, op_smul_tm, F.d_right,
        F.sgn_right (opGr_internal hL)]) z
  d_mem {p g z} hz := by
    refine Submodule.span_induction (p := fun z _ => sqD F z ∈ tensorGr F.gr F.gr (p + 1, g)) ?_
      (by simp only [map_zero]; exact zero_mem _) (fun x y _ _ hx hy => by simp only [map_add]; exact add_mem hx hy)
      (fun r x _ hx => by (try simp only [map_smul]); exact Submodule.smul_mem _ r hx) hz
    rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩
    rw [Prod.ext_iff] at hij
    refine add_mem (tmul_mem (a := (i.1 + 1, i.2)) (b := j) ?_ (F.d_mem hx) hy)
      (tmul_mem (a := i) (b := (j.1 + 1, j.2)) ?_ (F.sgn_mem hx) (F.d_mem hy))
    · exact Prod.ext ((add_right_comm _ _ _).trans (congrArg (· + 1) hij.1)) hij.2
    · exact Prod.ext ((add_assoc _ _ _).symm.trans (congrArg (· + 1) hij.1)) hij.2
  d_d z := sq_ext (f := sqD F ∘ₗ sqD F) (g := 0) (fun x y => by
    rw [LinearMap.comp_apply, sqD_tm, map_add, sqD_tm, sqD_tm, F.d_d, F.d_d, F.sgn_d, zero_tm, tm_zero, neg_tm]
    simp) z

/-- The maps `P → F ⊗ F` that are linear for the outer action. -/
def OuterLinear (P F : Bi 𝓛) (φ : P.X →ₗ[R] SqX F) : Prop :=
  (∀ (a : L) (x : P.X), φ (a • x) = outerL F a (φ x)) ∧ ∀ (b : Lᵐᵒᵖ) (x : P.X), φ (b • x) = outerR F b (φ x)

theorem outerL_inner (a c : L) (z : SqX F) : outerL F a (c • z) = c • outerL F a z :=
  sq_ext (f := outerL F a ∘ₗ Algebra.lsmul R R (SqX F) c) (g := Algebra.lsmul R R (SqX F) c ∘ₗ outerL F a)
    (fun _ _ => rfl) z
theorem outerR_inner (a : Lᵐᵒᵖ) (c : L) (z : SqX F) : outerR F a (c • z) = c • outerR F a z :=
  sq_ext (f := outerR F a ∘ₗ Algebra.lsmul R R (SqX F) c) (g := Algebra.lsmul R R (SqX F) c ∘ₗ outerR F a)
    (fun x y => congrArg (tm F x) (smul_comm c a y).symm) z
theorem outerL_inner' (a : L) (c : Lᵐᵒᵖ) (z : SqX F) : outerL F a (c • z) = c • outerL F a z :=
  sq_ext (f := outerL F a ∘ₗ Algebra.lsmul R R (SqX F) c) (g := Algebra.lsmul R R (SqX F) c ∘ₗ outerL F a)
    (fun x y => by
      change tm F (a • c • x) y = tm F (c • a • x) y
      rw [smul_comm]) z
theorem outerR_inner' (a c : Lᵐᵒᵖ) (z : SqX F) : outerR F a (c • z) = c • outerR F a z :=
  sq_ext (f := outerR F a ∘ₗ Algebra.lsmul R R (SqX F) c) (g := Algebra.lsmul R R (SqX F) c ∘ₗ outerR F a)
    (fun _ _ => rfl) z

theorem outerL_sqD (hL : IsInternal 𝓛) (a : L) (z : SqX F) : outerL F a (sqD F z) = sqD F (outerL F a z) :=
  sq_ext (f := outerL F a ∘ₗ sqD F) (g := sqD F ∘ₗ outerL F a) (fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, sqD_tm, outerL_tm, map_add, outerL_tm, outerL_tm, sqD_tm, F.d_left,
      F.sgn_left hL]) z
theorem outerR_sqD (a : Lᵐᵒᵖ) (z : SqX F) : outerR F a (sqD F z) = sqD F (outerR F a z) :=
  sq_ext (f := outerR F a ∘ₗ sqD F) (g := sqD F ∘ₗ outerR F a) (fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, sqD_tm, outerR_tm, map_add, outerR_tm, outerR_tm, sqD_tm,
      F.d_right]) z

theorem outerL_zero : outerL F (0 : L) = 0 := LinearMap.ext <| sq_ext (g := 0) fun x y => by
  rw [outerL_tm, zero_smul, zero_tm, LinearMap.zero_apply]

theorem outerR_zero : outerR F (0 : Lᵐᵒᵖ) = 0 := LinearMap.ext <| sq_ext (g := 0) fun x y => by
  rw [outerR_tm, zero_smul, tm_zero, LinearMap.zero_apply]

theorem outerL_add (a b : L) : outerL F (a + b) = outerL F a + outerL F b := LinearMap.ext <| sq_ext fun x y => by
  rw [LinearMap.add_apply, outerL_tm, outerL_tm, outerL_tm, add_smul, add_tm]

theorem outerR_add (a b : Lᵐᵒᵖ) : outerR F (a + b) = outerR F a + outerR F b := LinearMap.ext <| sq_ext fun x y => by
  rw [LinearMap.add_apply, outerR_tm, outerR_tm, outerR_tm, add_smul, tm_add]

variable (F) in
/-- The grading of `F ⊗ F`. -/
def sqGr (i : ℤ × G) : Submodule R (SqX F) := tensorGr F.gr F.gr i

variable (F) in
theorem sqGr_internal : IsInternal (sqGr F) := tensor_internal F.internal F.internal

variable (F) in
/-- The sign of `F ⊗ F`. -/
def sqSgn : SqX F →ₗ[R] SqX F := diag (sqGr_internal F) fun i => eps i.1

theorem sqSgn_apply {i : ℤ × G} {z : SqX F} (hz : z ∈ sqGr F i) : sqSgn F z = eps (R := R) i.1 • z := diag_apply _ _ hz

theorem sqSgn_eq (hL : IsInternal 𝓛) (z : SqX F) : (sq F hL).sgn z = sqSgn F z := rfl

theorem sqSgn_mem {i : ℤ × G} {z : SqX F} (hz : z ∈ sqGr F i) : sqSgn F z ∈ sqGr F i := by
  rw [sqSgn_apply hz]; exact Submodule.smul_mem _ _ hz

theorem sqD_mem (hL : IsInternal 𝓛) {p : ℤ} {g : G} {z : SqX F} (hz : z ∈ sqGr F (p, g)) : sqD F z ∈ sqGr F (p + 1, g) :=
  (sq F hL).d_mem hz

theorem sqD_sqD (hL : IsInternal 𝓛) (z : SqX F) : sqD F (sqD F z) = 0 := (sq F hL).d_d z
theorem sqSgn_sqD (hL : IsInternal 𝓛) (z : SqX F) : sqSgn F (sqD F z) = -sqD F (sqSgn F z) := (sq F hL).sgn_d z
theorem sqSgn_left (hL : IsInternal 𝓛) (a : L) (z : SqX F) : sqSgn F (a • z) = a • sqSgn F z := (sq F hL).sgn_left hL a z
theorem sqSgn_right (hL : IsInternal 𝓛) (a : Lᵐᵒᵖ) (z : SqX F) : sqSgn F (a • z) = a • sqSgn F z :=
  (sq F hL).sgn_right (opGr_internal hL) a z

theorem outerL_mem {g h : G} {p : ℤ} {a : L} (ha : a ∈ 𝓛 g) {z : SqX F}
    (hz : z ∈ sqGr F (p, h)) : outerL F a z ∈ sqGr F (p, g + h) := by
  refine Submodule.span_induction (p := fun z _ => outerL F a z ∈ tensorGr F.gr F.gr (p, g + h)) ?_
    (by simp only [map_zero]; exact zero_mem _) (fun x y _ _ hx hy => by simp only [map_add]; exact add_mem hx hy)
    (fun r x _ hx => by (try simp only [map_smul]); exact Submodule.smul_mem _ r hx) hz
  rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩
  refine tmul_mem (a := (i.1, g + i.2)) (b := j) ?_ (F.left_mem ha hx) hy
  rw [Prod.ext_iff] at hij
  exact Prod.ext hij.1 ((add_assoc _ _ _).trans (congrArg (g + ·) hij.2))

theorem outerR_mem {g h : G} {p : ℤ} {a : Lᵐᵒᵖ} (ha : a ∈ opGr 𝓛 g) {z : SqX F}
    (hz : z ∈ sqGr F (p, h)) : outerR F a z ∈ sqGr F (p, g + h) := by
  refine Submodule.span_induction (p := fun z _ => outerR F a z ∈ tensorGr F.gr F.gr (p, g + h)) ?_
    (by simp only [map_zero]; exact zero_mem _) (fun x y _ _ hx hy => by simp only [map_add]; exact add_mem hx hy)
    (fun r x _ hx => by (try simp only [map_smul]); exact Submodule.smul_mem _ r hx) hz
  rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩
  refine tmul_mem (a := i) (b := (j.1, g + j.2)) ?_ hx (F.right_mem ha hy)
  rw [Prod.ext_iff] at hij
  exact Prod.ext hij.1 ((add_left_comm _ _ _).trans (congrArg (g + ·) hij.2))

theorem outerL_sgn (hL : IsInternal 𝓛) (a : L) (z : SqX F) :
    outerL F a (sqSgn F z) = sqSgn F (outerL F a z) := by
  refine induction hL (p := fun a => outerL F a (sqSgn F z) = sqSgn F (outerL F a z)) ?_ ?_ ?_ a
  · have : outerL F (0 : L) = 0 := outerL_zero
    simp only [this, LinearMap.zero_apply, map_zero]
  · intro a b ha hb
    have : outerL F (a + b) = outerL F a + outerL F b := outerL_add a b
    simp only [this, LinearMap.add_apply, map_add, ha, hb]
  · intro g a ha
    refine LinearMap.congr_fun (hom_ext (sqGr_internal F) (f := outerL F a ∘ₗ sqSgn F)
      (g := sqSgn F ∘ₗ outerL F a) fun i x hx => ?_) z
    rw [LinearMap.comp_apply, LinearMap.comp_apply, sqSgn_apply hx,
      sqSgn_apply (outerL_mem ha (p := i.1) (h := i.2) hx), map_smul]

theorem outerR_sgn (hL : IsInternal 𝓛) (a : Lᵐᵒᵖ) (z : SqX F) :
    outerR F a (sqSgn F z) = sqSgn F (outerR F a z) := by
  have key := induction (R := R) (M := Lᵐᵒᵖ) (gr := opGr 𝓛) (opGr_internal hL)
    (p := fun a => outerR F a (sqSgn F z) = sqSgn F (outerR F a z))
  refine key ?_ ?_ ?_ a
  · have : outerR F (0 : Lᵐᵒᵖ) = 0 := outerR_zero
    simp only [this, LinearMap.zero_apply, map_zero]
  · intro a b ha hb
    have : outerR F (a + b) = outerR F a + outerR F b := outerR_add a b
    simp only [this, LinearMap.add_apply, map_add, ha, hb]
  · intro g a ha
    refine LinearMap.congr_fun (hom_ext (sqGr_internal F) (f := outerR F a ∘ₗ sqSgn F)
      (g := sqSgn F ∘ₗ outerR F a) fun i x hx => ?_) z
    rw [LinearMap.comp_apply, LinearMap.comp_apply, sqSgn_apply hx,
      sqSgn_apply (outerR_mem ha (p := i.1) (h := i.2) hx), map_smul]

end Sq

end MathlibExt.DGBimodule
