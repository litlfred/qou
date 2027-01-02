import MathlibExt.DGBimodule.Central
import MathlibExt.DGBimodule.InjectiveHom

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The complex of left linear maps between two complexes of bimodules

* `homLeft C Y`: the complex `Hom_L (C, Y)` of left linear maps, with the bimodule structure `(a ψ b) c = (ψ (c a)) b`.
* `homLeftPre`, `homLeftPost`: composition with a map of complexes.
* `homLeftPre_isQuasiIso`: if `Y` is a bounded complex with injective terms, a quasi-isomorphism `C → C'` induces a
  quasi-isomorphism `Hom_L (C', Y) → Hom_L (C, Y)`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

/-- The module of `R`-linear maps from `C` to `Y`. -/
def HLX (C Y : Bi 𝓛) : Type u := C.X →ₗ[R] Y.X

variable (C Y : Bi 𝓛)

instance : AddCommGroup (HLX C Y) := inferInstanceAs (AddCommGroup (C.X →ₗ[R] Y.X))
instance : Module R (HLX C Y) := inferInstanceAs (Module R (C.X →ₗ[R] Y.X))

/-- Right multiplication on the source. -/
def hlL : L →ₐ[R] Module.End R (C.X →ₗ[R] Y.X) where
  toFun a := LinearMap.lcomp R Y.X (Algebra.lsmul R R C.X (op a))
  map_one' := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (one_smul Lᵐᵒᵖ c)
  map_mul' a b := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (by
    change op (a * b) • c = op b • op a • c
    rw [smul_smul]; rfl)
  map_zero' := LinearMap.ext fun ψ => LinearMap.ext fun c => (congrArg ψ (zero_smul Lᵐᵒᵖ c)).trans (map_zero ψ)
  map_add' a b := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (add_smul (op a) (op b) c)).trans (map_add ψ _ _)
  commutes' r := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (algebraMap_smul Lᵐᵒᵖ r c)).trans (map_smul ψ r c)

instance : Module L (HLX C Y) := Module.compHom (C.X →ₗ[R] Y.X) (hlL C Y).toRingHom
instance : Module Lᵐᵒᵖ (HLX C Y) := inferInstanceAs (Module Lᵐᵒᵖ (C.X →ₗ[R] Y.X))
instance : IsScalarTower R L (HLX C Y) := ⟨fun r a ψ => by
  change hlL C Y (r • a) ψ = r • hlL C Y a ψ; rw [map_smul]; rfl⟩
instance : IsScalarTower R Lᵐᵒᵖ (HLX C Y) := inferInstanceAs (IsScalarTower R Lᵐᵒᵖ (C.X →ₗ[R] Y.X))
instance : SMulCommClass L Lᵐᵒᵖ (HLX C Y) := ⟨fun _ _ _ => rfl⟩

/-- The differential `ψ ↦ d ψ - (-1)^m ψ d` on maps of cohomological degree `m`. -/
def hlD : (C.X →ₗ[R] Y.X) →ₗ[R] C.X →ₗ[R] Y.X where
  toFun ψ := Y.d ∘ₗ ψ - Y.sgn ∘ₗ ψ ∘ₗ C.sgn ∘ₗ C.d
  map_add' φ ψ := by rw [LinearMap.comp_add, LinearMap.add_comp, LinearMap.comp_add]; abel
  map_smul' r φ := by
    rw [LinearMap.comp_smul, LinearMap.smul_comp, LinearMap.comp_smul, RingHom.id_apply, smul_sub]

variable {C Y}

theorem hlD_apply (ψ : C.X →ₗ[R] Y.X) (x : C.X) : hlD C Y ψ x = Y.d (ψ x) - Y.sgn (ψ (C.sgn (C.d x))) := rfl

theorem hlD_deg {m : ℤ} {k : G} {ψ : C.X →ₗ[R] Y.X} (h : Bideg (X := C) (Y := Y) ψ m k) (x : C.X) :
    hlD C Y ψ x = Y.d (ψ x) - (eps m : R) • ψ (C.d x) := by
  refine LinearMap.congr_fun (hom_ext C.internal (f := hlD C Y ψ) (g := Y.d ∘ₗ ψ - (eps m : R) • ψ ∘ₗ C.d)
    fun i x hx => ?_) x
  have h1 := C.d_mem (p := i.1) (g := i.2) hx
  have h2 := h _ _ _ h1
  change Y.d (ψ x) - Y.sgn (ψ (C.sgn (C.d x))) = Y.d (ψ x) - (eps m : R) • ψ (C.d x)
  rw [C.sgn_apply h1, map_smul, map_smul, Y.sgn_apply h2, smul_smul,
    show (eps (R := R) (i.1 + 1) * eps (i.1 + 1 + m) : R) = eps m by rw [eps_add (i.1 + 1) m, ← mul_assoc, eps_mul_self, one_mul]]

theorem hlD_hlD (ψ : C.X →ₗ[R] Y.X) : hlD C Y (hlD C Y ψ) = 0 := LinearMap.ext fun x => by
  have h : C.d (C.sgn (C.d x)) = 0 := by rw [← neg_eq_zero, ← C.sgn_d, C.d_d, map_zero]
  rw [hlD_apply, hlD_apply, hlD_apply, map_sub, map_sub, Y.d_d, Y.sgn_d, h, map_zero, map_zero, map_zero, map_zero]
  simp

variable (C Y)

/-- The left linear maps of degree `i`. -/
def hlGr (i : ℤ × G) : Submodule R (HLX C Y) where
  carrier := {ψ | (∀ (a : L) (x : C.X), (show C.X →ₗ[R] Y.X from ψ) (a • x) = a • (show C.X →ₗ[R] Y.X from ψ) x) ∧
    Bideg (X := C) (Y := Y) ψ i.1 i.2}
  add_mem' {φ ψ} hφ hψ := ⟨fun a x => by
    change (show C.X →ₗ[R] Y.X from φ) (a • x) + (show C.X →ₗ[R] Y.X from ψ) (a • x) = a • (_ + _)
    rw [hφ.1, hψ.1, smul_add], Bideg.add hφ.2 hψ.2⟩
  zero_mem' := ⟨fun a _ => (smul_zero a).symm, Bideg.zero _ _⟩
  smul_mem' r φ hφ := ⟨fun a x => by
    change r • (show C.X →ₗ[R] Y.X from φ) (a • x) = a • r • (show C.X →ₗ[R] Y.X from φ) x
    rw [hφ.1, smul_comm], Bideg.smul r hφ.2⟩

/-- **The complex `Hom_L (C, Y)` of left linear maps**, with `(a ψ b) c = (ψ (c a)) b`. -/
def homLeft (hL : IsInternal 𝓛) : Bi 𝓛 :=
  ofFamily (V := HLX C Y) hL (opGr_internal hL) (hlGr C Y) (homPart C.internal Y.internal)
    (fun _ _ hφ => homPart_same _ _ fun j x hx => hφ.2 j.1 j.2 x hx)
    (fun _ _ hij _ hφ => homPart_ne _ _ hij fun j x hx => hφ.2 j.1 j.2 x hx)
    (fun {p g h a φ} ha hφ => ⟨fun c x => (congrArg _ (smul_comm c (op a) x).symm).trans (hφ.1 c _), fun q l x hx => by
        have := hφ.2 _ _ _ (C.right_mem (b := op a) ha hx)
        rwa [show g + l + h = l + (g + h) by abel] at this⟩)
    (fun {p g h a φ} ha hφ => ⟨fun c x => (congrArg (a • ·) (hφ.1 c x)).trans (smul_comm c a _).symm, fun q l x hx => by
        have := Y.right_mem ha (hφ.2 _ _ _ hx)
        rwa [show g + (l + h) = l + (g + h) by abel] at this⟩)
    (hlD C Y)
    (fun a φ => LinearMap.ext fun x => by
      change Y.d ((show C.X →ₗ[R] Y.X from φ) (op a • x)) - Y.sgn ((show C.X →ₗ[R] Y.X from φ) (op a • C.sgn (C.d x))) =
        Y.d ((show C.X →ₗ[R] Y.X from φ) (op a • x)) - Y.sgn ((show C.X →ₗ[R] Y.X from φ) (C.sgn (C.d (op a • x))))
      rw [C.d_right, C.sgn_right (opGr_internal hL)])
    (fun a φ => LinearMap.ext fun x => by
      change Y.d (a • (show C.X →ₗ[R] Y.X from φ) x) - Y.sgn (a • (show C.X →ₗ[R] Y.X from φ) (C.sgn (C.d x))) =
        a • (Y.d ((show C.X →ₗ[R] Y.X from φ) x) - Y.sgn ((show C.X →ₗ[R] Y.X from φ) (C.sgn (C.d x))))
      rw [Y.d_right, Y.sgn_right (opGr_internal hL), smul_sub])
    (fun {p g φ} hφ => ⟨fun a x => by
        have h1 := hφ.1
        change Y.d ((show C.X →ₗ[R] Y.X from φ) (a • x)) - Y.sgn ((show C.X →ₗ[R] Y.X from φ) (C.sgn (C.d (a • x)))) =
          a • (Y.d ((show C.X →ₗ[R] Y.X from φ) x) - Y.sgn ((show C.X →ₗ[R] Y.X from φ) (C.sgn (C.d x))))
        rw [C.d_left, C.sgn_left hL, h1, h1, Y.d_left, Y.sgn_left hL, smul_sub], fun q l x hx => by
        refine (hlD_deg hφ.2 x).symm ▸ ?_
        have h1 := Y.d_mem (hφ.2 _ _ _ hx)
        have h2 := hφ.2 _ _ _ (C.d_mem hx)
        rw [show q + p + 1 = q + (p + 1) by ring] at h1
        rw [show q + 1 + p = q + (p + 1) by ring] at h2
        exact sub_mem h1 (Submodule.smul_mem _ _ h2)⟩)
    fun φ => hlD_hlD _

variable {C Y} (hL : IsInternal 𝓛)

/-- The element of the complex given by a homogeneous map. -/
def hlMk {i : ℤ × G} (φ : C.X →ₗ[R] Y.X) (h : φ ∈ hlGr C Y i) : (homLeft C Y hL).X := ⟨φ, Submodule.mem_iSup_of_mem i h⟩

theorem hlMk_mem {i : ℤ × G} {φ : C.X →ₗ[R] Y.X} (h : φ ∈ hlGr C Y i) : hlMk hL φ h ∈ (homLeft C Y hL).gr i := h

variable {hL} in
/-- The map underlying an element of the complex. -/
def hlVal (φ : (homLeft C Y hL).X) : C.X →ₗ[R] Y.X := φ.1

theorem hlVal_mk {i : ℤ × G} {φ : C.X →ₗ[R] Y.X} (h : φ ∈ hlGr C Y i) : hlVal (hlMk hL φ h) = φ := rfl

theorem hl_isMap {m : ℤ} {k : G} {φ : (homLeft C Y hL).X} (h : φ ∈ (homLeft C Y hL).gr (m, k)) : IsMap C Y (hlVal φ) m k :=
  ⟨h.1, h.2⟩

theorem mem_hlGr {m : ℤ} {k : G} {φ : C.X →ₗ[R] Y.X} (h : IsMap C Y φ m k) : φ ∈ hlGr C Y (m, k) := ⟨h.left, h.deg⟩

theorem hl_cocycle {m : ℤ} {k : G} {φ : (homLeft C Y hL).X} (h : φ ∈ (homLeft C Y hL).gr (m, k)) :
    (homLeft C Y hL).d φ = 0 ↔ ∀ x, Y.d (hlVal φ x) = (eps m : R) • hlVal φ (C.d x) := by
  constructor
  · intro h0 x
    have := hlD_deg (hl_isMap hL h).deg x
    rw [show hlD C Y (hlVal φ) = 0 from congrArg Subtype.val h0] at this
    exact sub_eq_zero.1 this.symm
  · intro h0
    exact Subtype.ext (LinearMap.ext fun x => (hlD_deg (hl_isMap hL h).deg x).trans (sub_eq_zero.2 (h0 x)))

theorem hl_coboundary {m : ℤ} {k : G} {φ : (homLeft C Y hL).X} (h : φ ∈ (homLeft C Y hL).gr (m, k)) :
    (∃ w, φ = (homLeft C Y hL).d w) ↔ ∃ ψ : C.X →ₗ[R] Y.X, IsMap C Y ψ (m - 1) k ∧
      ∀ x, hlVal φ x = Y.d (ψ x) + (eps m : R) • ψ (C.d x) := by
  constructor
  · intro hw
    obtain ⟨w, hw', rfl⟩ := BiCpx.exists_homogeneous h hw
    refine ⟨hlVal w, hl_isMap hL hw', fun x => ?_⟩
    have := hlD_deg (hl_isMap hL hw').deg x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this
  · rintro ⟨ψ, a, c⟩
    refine ⟨hlMk hL ψ (mem_hlGr a), Subtype.ext (LinearMap.ext fun x => (c x).trans ?_)⟩
    have := hlD_deg a.deg x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this.symm

theorem hom_sgn {S T : Type u} [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}
    {X X' : BiCpx 𝒮 𝒯} (f : BiCpx.Hom X X') (x : X.X) : f.f (X.sgn x) = X'.sgn (f.f x) :=
  LinearMap.congr_fun (hom_ext X.internal (f := f.f ∘ₗ X.sgn) (g := X'.sgn ∘ₗ f.f) fun i x hx => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, X.sgn_apply hx, map_smul, X'.sgn_apply (f.mem hx)]) x

/-- Composition with a map of the first complex. -/
def homLeftPre {C' : Bi 𝓛} (Y : Bi 𝓛) (f : BiCpx.Hom C C') : BiCpx.Hom (homLeft C' Y hL) (homLeft C Y hL) where
  f := (show HLX C' Y →ₗ[R] HLX C Y from LinearMap.lcomp R Y.X f.f).restrict fun φ hφ => by
    refine Submodule.iSup_induction (hlGr C' Y) (motive := fun φ => (LinearMap.lcomp R Y.X f.f φ : HLX C Y) ∈ ⨆ i, hlGr C Y i)
      hφ (fun i φ h => ?_) (by simp only [map_zero]; exact zero_mem _) fun φ ψ h h' => by
        simp only [map_add]; exact add_mem h h'
    exact Submodule.mem_iSup_of_mem i ⟨fun a x => (congrArg _ (f.left a x)).trans (h.1 a _), fun p l x hx => h.2 _ _ _ (f.mem hx)⟩
  left a φ := Subtype.ext (LinearMap.ext fun x => congrArg (hlVal φ) (f.right (op a) x).symm)
  right a φ := rfl
  mem {i φ} h := ⟨fun a x => (congrArg _ (f.left a x)).trans (h.1 a _), fun p l x hx => h.2 _ _ _ (f.mem hx)⟩
  comm φ := Subtype.ext (LinearMap.ext fun x => by
    change Y.d (hlVal φ (f.f x)) - Y.sgn (hlVal φ (C'.sgn (C'.d (f.f x)))) =
      Y.d (hlVal φ (f.f x)) - Y.sgn (hlVal φ (f.f (C.sgn (C.d x))))
    rw [hom_sgn, f.comm])

/-- Composition with a map of the second complex. -/
def homLeftPost {Y' : Bi 𝓛} (C : Bi 𝓛) (f : BiCpx.Hom Y Y') : BiCpx.Hom (homLeft C Y hL) (homLeft C Y' hL) where
  f := (show HLX C Y →ₗ[R] HLX C Y' from LinearMap.llcomp R C.X Y.X Y'.X f.f).restrict fun φ hφ => by
    refine Submodule.iSup_induction (hlGr C Y)
      (motive := fun φ => (LinearMap.llcomp R C.X Y.X Y'.X f.f φ : HLX C Y') ∈ ⨆ i, hlGr C Y' i)
      hφ (fun i φ h => ?_) (by simp only [map_zero]; exact zero_mem _) fun φ ψ h h' => by
        simp only [map_add]; exact add_mem h h'
    exact Submodule.mem_iSup_of_mem i ⟨fun a x => (congrArg f.f (h.1 a x)).trans (f.left a _), fun p l x hx => f.mem (h.2 _ _ _ hx)⟩
  left a φ := rfl
  right a φ := Subtype.ext (LinearMap.ext fun x => f.right a _)
  mem {i φ} h := ⟨fun a x => (congrArg f.f (h.1 a x)).trans (f.left a _), fun p l x hx => f.mem (h.2 _ _ _ hx)⟩
  comm φ := Subtype.ext (LinearMap.ext fun x => by
    change f.f (Y.d (hlVal φ x) - Y.sgn (hlVal φ (C.sgn (C.d x)))) =
      Y'.d (f.f (hlVal φ x)) - Y'.sgn (f.f (hlVal φ (C.sgn (C.d x))))
    rw [map_sub, hom_sgn, f.comm])

/-- **Left linear maps into a bounded complex of injectives** turn quasi-isomorphisms into quasi-isomorphisms. -/
theorem homLeftPre_isQuasiIso {C' : Bi 𝓛} (hJ : Y.InjectiveLeft) (hb : Y.Bounded) {f : BiCpx.Hom C C'} (hf : f.IsQuasiIso) :
    (homLeftPre hL Y f).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i φ hφ hd hz => ?_
  · obtain ⟨φ', a1, a2, χ, a3, a4⟩ := extend_cocycle hL hJ hb hf (hl_isMap (m := i.1) (k := i.2) hL hφ)
      ((hl_cocycle (m := i.1) (k := i.2) hL hφ).1 hd)
    have h1 := hlMk_mem hL (mem_hlGr a1)
    have h2 := (homLeftPre hL Y f).mem h1
    refine ⟨hlMk hL φ' (mem_hlGr a1), (hl_cocycle hL h1).2 a2, ?_⟩
    obtain ⟨w, hw⟩ := (hl_coboundary (m := i.1) (k := i.2) hL (sub_mem hφ h2)).2 ⟨χ, a3, fun x => sub_eq_of_eq_add' (a4 x)⟩
    exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨χ, a1, a2⟩ := (hl_coboundary (m := i.1) (k := i.2) hL ((homLeftPre hL Y f).mem hφ)).1 hz
    exact (hl_coboundary (m := i.1) (k := i.2) hL hφ).2 (inj_homotopic hL hJ hb hf (hl_isMap (m := i.1) (k := i.2) hL hφ)
      ((hl_cocycle (m := i.1) (k := i.2) hL hφ).1 hd) a1 a2)

end MathlibExt.DGBimodule
