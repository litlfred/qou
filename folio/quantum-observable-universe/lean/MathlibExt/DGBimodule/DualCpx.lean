import MathlibExt.DGBimodule.HomAll
import MathlibExt.DGBimodule.Square

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The graded dual of a complex

* `dualCpx F`: the complex `F^*` of linear forms on `F` that vanish outside finitely many degrees, with
  `(a n b) x = n (b x a)` and `d n = n ∘ d` up to the sign that makes evaluation a map of complexes.
* `evTen`: the map `F ⊗ F → Hom_R (F^*, F)` with `x ⊗ y ↦ (n ↦ n(y) x)`, linear for the outer action.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

/-- The linear forms on `F`. -/
def DX (F : Bi 𝓛) : Type u := F.X →ₗ[R] R

variable (F : Bi 𝓛)

instance : AddCommGroup (DX F) := inferInstanceAs (AddCommGroup (F.X →ₗ[R] R))
instance : Module R (DX F) := inferInstanceAs (Module R (F.X →ₗ[R] R))

/-- Right multiplication on `F`. -/
def dxL : L →ₐ[R] Module.End R (F.X →ₗ[R] R) where
  toFun a := LinearMap.lcomp R R (Algebra.lsmul R R F.X (op a))
  map_one' := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (one_smul Lᵐᵒᵖ c)
  map_mul' a b := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (by
    change op (a * b) • c = op b • op a • c
    rw [smul_smul]; rfl)
  map_zero' := LinearMap.ext fun ψ => LinearMap.ext fun c => (congrArg ψ (zero_smul Lᵐᵒᵖ c)).trans (map_zero ψ)
  map_add' a b := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (add_smul (op a) (op b) c)).trans (map_add ψ _ _)
  commutes' r := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (algebraMap_smul Lᵐᵒᵖ r c)).trans (map_smul ψ r c)

/-- Left multiplication on `F`. -/
def dxR : Lᵐᵒᵖ →ₐ[R] Module.End R (F.X →ₗ[R] R) where
  toFun b := LinearMap.lcomp R R (Algebra.lsmul R R F.X (unop b))
  map_one' := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (one_smul L c)
  map_mul' a b := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (mul_smul (unop b) (unop a) c)
  map_zero' := LinearMap.ext fun ψ => LinearMap.ext fun c => (congrArg ψ (zero_smul L c)).trans (map_zero ψ)
  map_add' a b := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (add_smul (unop a) (unop b) c)).trans (map_add ψ _ _)
  commutes' r := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (algebraMap_smul L r c)).trans (map_smul ψ r c)

instance : Module L (DX F) := Module.compHom (F.X →ₗ[R] R) (dxL F).toRingHom
instance : Module Lᵐᵒᵖ (DX F) := Module.compHom (F.X →ₗ[R] R) (dxR F).toRingHom
instance : IsScalarTower R L (DX F) := ⟨fun r a ψ => by
  change dxL F (r • a) ψ = r • dxL F a ψ; rw [map_smul]; rfl⟩
instance : IsScalarTower R Lᵐᵒᵖ (DX F) := ⟨fun r a ψ => by
  change dxR F (r • a) ψ = r • dxR F a ψ; rw [map_smul]; rfl⟩
instance : SMulCommClass L Lᵐᵒᵖ (DX F) := ⟨fun a b ψ => LinearMap.ext fun c =>
  congrArg (show F.X →ₗ[R] R from ψ) (smul_comm (unop b) (op a) c)⟩

/-- The forms that vanish on all degrees except `-i`. -/
def dxGr (i : ℤ × G) : Submodule R (DX F) where
  carrier := {n | ∀ j, j ≠ -i → ∀ x ∈ F.gr j, (show F.X →ₗ[R] R from n) x = 0}
  add_mem' hn hn' j hj x hx := (congrArg₂ (· + ·) (hn j hj x hx) (hn' j hj x hx)).trans (add_zero _)
  zero_mem' _ _ _ _ := rfl
  smul_mem' r _ hn j hj x hx := (congrArg (r * ·) (hn j hj x hx)).trans (mul_zero r)

/-- **The graded dual** `F^*`. -/
def dualCpx (hL : IsInternal 𝓛) : Bi 𝓛 :=
  ofFamily (V := DX F) hL (opGr_internal hL) (dxGr F) (fun i => LinearMap.lcomp R R (proj F.internal (-i)))
    (fun i n hn => hom_ext F.internal fun j x hx => by
      change (show F.X →ₗ[R] R from n) (proj F.internal (-i) x) = (show F.X →ₗ[R] R from n) x
      by_cases hj : j = -i
      · subst hj; rw [proj_same _ hx]
      · rw [proj_ne _ hj hx, map_zero, hn j hj x hx])
    (fun i j hij n hn => LinearMap.ext fun x =>
      hn _ (fun e => hij (neg_injective e).symm) _ (proj_mem F.internal (-i) x))
    (fun {p g h a n} ha hn j hj x hx => hn (j.1, g + j.2) (fun e => hj (by
        rw [Prod.ext_iff] at e ⊢
        refine ⟨e.1, ?_⟩
        have e2 : g + j.2 = -h := e.2
        change j.2 = -(g + h)
        rw [neg_add, ← e2]; abel)) _ (F.right_mem (b := op a) ha hx))
    (fun {p g h a n} ha hn j hj x hx => hn (j.1, g + j.2) (fun e => hj (by
        rw [Prod.ext_iff] at e ⊢
        refine ⟨e.1, ?_⟩
        have e2 : g + j.2 = -h := e.2
        change j.2 = -(g + h)
        rw [neg_add, ← e2]; abel)) _ (F.left_mem (a := unop a) ha hx))
    (LinearMap.lcomp R R (F.sgn ∘ₗ F.d))
    (fun a n => LinearMap.ext fun x => congrArg (show F.X →ₗ[R] R from n) (by
      change op a • F.sgn (F.d x) = F.sgn (F.d (op a • x))
      rw [F.d_right, F.sgn_right (opGr_internal hL)]))
    (fun a n => LinearMap.ext fun x => congrArg (show F.X →ₗ[R] R from n) (by
      change unop a • F.sgn (F.d x) = F.sgn (F.d (unop a • x))
      rw [F.d_left, F.sgn_left hL]))
    (fun {p g n} hn j hj x hx => hn (j.1 + 1, j.2) (fun e => hj (by
        rw [Prod.ext_iff] at e ⊢
        refine ⟨?_, e.2⟩
        have e1 : j.1 + 1 = -p := e.1
        change j.1 = -(p + 1)
        omega)) _ (F.sgn_mem (F.d_mem (p := j.1) (g := j.2) hx)))
    fun n => LinearMap.ext fun x => by
      change (show F.X →ₗ[R] R from n) (F.sgn (F.d (F.sgn (F.d x)))) = 0
      have h : F.d (F.sgn (F.d x)) = 0 := by rw [← neg_eq_zero, ← F.sgn_d, F.d_d, map_zero]
      rw [h, map_zero, map_zero]

variable {F} {hL : IsInternal 𝓛}

/-- The form underlying an element of `F^*`. -/
def dv : (dualCpx F hL).X →ₗ[R] F.X →ₗ[R] R :=
  (show (⨆ i, dxGr F i : Submodule R (DX F)) →ₗ[R] DX F from Submodule.subtype _)

theorem dv_injective : Function.Injective (dv (F := F) (hL := hL)) := Subtype.val_injective
theorem dv_left (a : L) (n : (dualCpx F hL).X) (x : F.X) : dv (a • n) x = dv n (op a • x) := rfl
theorem dv_right (a : Lᵐᵒᵖ) (n : (dualCpx F hL).X) (x : F.X) : dv (a • n) x = dv n (unop a • x) := rfl
theorem dv_d (n : (dualCpx F hL).X) (x : F.X) : dv ((dualCpx F hL).d n) x = dv n (F.sgn (F.d x)) := rfl
theorem dv_eq_zero {i j : ℤ × G} {n : (dualCpx F hL).X} (hn : n ∈ (dualCpx F hL).gr i) (h : j ≠ -i) {x : F.X}
    (hx : x ∈ F.gr j) : dv n x = 0 := hn j h x hx

/-- The element of `F^*` given by a homogeneous form. -/
def dvMk (hL : IsInternal 𝓛) (i : ℤ × G) (f : F.X →ₗ[R] R) (h : ∀ j, j ≠ -i → ∀ x ∈ F.gr j, f x = 0) : (dualCpx F hL).X :=
  ⟨f, Submodule.mem_iSup_of_mem (p := dxGr F) i h⟩

theorem dvMk_mem (i : ℤ × G) (f : F.X →ₗ[R] R) (h : ∀ j, j ≠ -i → ∀ x ∈ F.gr j, f x = 0) :
    dvMk hL i f h ∈ (dualCpx F hL).gr i := h
theorem dv_mk (i : ℤ × G) (f : F.X →ₗ[R] R) (h : ∀ j, j ≠ -i → ∀ x ∈ F.gr j, f x = 0) : dv (dvMk hL i f h) = f := rfl

/-! ### Evaluation -/

variable (F hL) in
/-- The map `x ⊗ y ↦ (n ↦ n(y) x)`. -/
def evFun : TenX F F →ₗ[R] (dualCpx F hL).X →ₗ[R] F.X :=
  TensorProduct.lift (LinearMap.mk₂ R (fun x y => (LinearMap.toSpanSingleton R F.X x) ∘ₗ (LinearMap.applyₗ y) ∘ₗ dv)
    (fun _ _ _ => LinearMap.ext fun _ => smul_add _ _ _) (fun _ _ _ => LinearMap.ext fun _ => smul_comm _ _ _)
    (fun x y y' => LinearMap.ext fun n => (congrArg (· • x) (map_add (dv n) y y')).trans (add_smul _ _ _))
    fun r x y => LinearMap.ext fun n => (congrArg (· • x) (map_smul (dv n) r y)).trans (smul_assoc _ _ _))

theorem evFun_tn (x y : F.X) (n : (dualCpx F hL).X) : evFun F hL (tn x y) n = dv n y • x := rfl

theorem evFun_bideg {i : ℤ × G} {z : TenX F F} (hz : z ∈ tenGr F F i) :
    Bideg (X := dualCpx F hL) (Y := F) (evFun F hL z) i.1 i.2 := by
  refine tenGr_induction (f := evFun F hL) (K := haGr (dualCpx F hL) F i) (fun a b hab x hx y hy => ?_) hz
  intro p g n hn
  change evFun F hL (tn x y) n ∈ _
  rw [evFun_tn]
  by_cases h : b = -(p, g)
  · have e : (p + i.1, g + i.2) = a := by
      rw [← hab, h]
      exact Prod.ext (by change p + (a.1 + -p) = a.1; ring) (by change g + (a.2 + -g) = a.2; abel)
    rw [e]; exact Submodule.smul_mem _ _ hx
  · rw [dv_eq_zero hn h hy, zero_smul]; exact zero_mem _

theorem evFun_d (z : TenX F F) : evFun F hL (tenD F F z) = hlD (dualCpx F hL) F (evFun F hL z) := by
  refine LinearMap.congr_fun (hom_ext (ten F F hL).internal (f := evFun F hL ∘ₗ tenD F F)
    (g := hlD (dualCpx F hL) F ∘ₗ evFun F hL) fun i z hz => LinearMap.ext fun n => ?_) z
  change evFun F hL (tenD F F z) n = hlD (dualCpx F hL) F (evFun F hL z) n
  rw [hlD_deg (evFun_bideg hz)]
  have h := tenGr_induction (K := (⊥ : Submodule R F.X))
    (f := LinearMap.applyₗ n ∘ₗ evFun F hL ∘ₗ tenD F F - (F.d ∘ₗ LinearMap.applyₗ n ∘ₗ evFun F hL -
      (eps i.1 : R) • LinearMap.applyₗ ((dualCpx F hL).d n) ∘ₗ evFun F hL)) (fun a b hab x hx y hy => ?_) hz
  · exact sub_eq_zero.1 ((Submodule.mem_bot R).1 h)
  · refine (Submodule.mem_bot R).2 (sub_eq_zero.2 ?_)
    change evFun F hL (tenD F F (tn x y)) n = F.d (evFun F hL (tn x y) n) - (eps i.1 : R) • evFun F hL (tn x y) ((dualCpx F hL).d n)
    rw [tenD_tn, map_add, LinearMap.add_apply, evFun_tn, evFun_tn, evFun_tn, evFun_tn, dv_d, map_smul,
      F.sgn_apply (F.d_mem (p := b.1) (g := b.2) hy), F.sgn_apply hx, map_smul, sub_eq_add_neg]
    have e : i.1 = a.1 + b.1 := by rw [← hab]; rfl
    have e2 : (eps i.1 * eps (b.1 + 1) : R) = -eps a.1 := by
      rw [e, eps_succ, eps_add, mul_neg, mul_assoc, eps_mul_self, mul_one]
    have e3 : ∀ c : R, (eps i.1 : R) • ((eps (b.1 + 1) : R) • c) • x = -(c • (eps a.1 : R) • x) := fun c => by
      rw [smul_assoc, smul_smul (eps i.1 : R), e2, neg_smul, smul_comm]
    exact congrArg (dv n y • F.d x + ·) ((neg_eq_iff_eq_neg.2 (e3 _)).symm)

/-- **The map `F ⊗ F → Hom_R (F^*, F)`**, linear for the outer action. -/
def evTen (F : Bi 𝓛) (hL : IsInternal 𝓛) : BiCpx.Hom (ten F F hL) (homAll (dualCpx F hL) F hL) where
  f := (show TenX F F →ₗ[R] HAX (dualCpx F hL) F from evFun F hL).codRestrict _ fun z => by
    refine induction (ten F F hL).internal (p := fun z => (evFun F hL z : HAX (dualCpx F hL) F) ∈
      ⨆ i, haGr (dualCpx F hL) F i) ?_ ?_ (fun i z hz => ?_) z
    · simp only [map_zero]; exact zero_mem _
    · intro x y hx hy; simp only [map_add]; exact add_mem hx hy
    · exact Submodule.mem_iSup_of_mem i (evFun_bideg hz)
  left a z := haVal_injective hL (LinearMap.congr_fun (ten_ext (f := evFun F hL ∘ₗ Algebra.lsmul R R (TenX F F) a)
    (g := (LinearMap.llcomp R _ _ _ (Algebra.lsmul R R F.X a)) ∘ₗ evFun F hL) fun x y => LinearMap.ext fun n =>
      (smul_comm _ _ _)) z)
  right a z := haVal_injective hL (LinearMap.congr_fun (ten_ext (f := evFun F hL ∘ₗ Algebra.lsmul R R (TenX F F) a)
    (g := (LinearMap.lcomp R F.X (Algebra.lsmul R R (dualCpx F hL).X (unop a))) ∘ₗ evFun F hL) fun x y =>
      LinearMap.ext fun n => rfl) z)
  mem hz := evFun_bideg hz
  comm z := haVal_injective hL (evFun_d z)

theorem evTen_tn (x y : F.X) (n : (dualCpx F hL).X) : haVal ((evTen F hL).f (tn x y)) n = dv n y • x := rfl

end MathlibExt.DGBimodule
