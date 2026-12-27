import MathlibExt.DGBimodule.Central
import MathlibExt.DGBimodule.Compare

/-!
# The complex of maps into `F ⊗ F`

* `homOuter_qiso`: the complex `homOuter P F` does not depend on the resolution `P`, up to isomorphism in the derived
  category.
* `kills_outp_innp`: let `X` be a rigid dualizing complex and `z` a central element of degree one. On the cohomology of
  `homOuter P F`, the action of `z` from the outside on both factors is equal to the action from the inside on both factors.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

section Hom

variable {P P' F : Bi 𝓛} (hL : IsInternal 𝓛)

theorem mem_homGr {m : ℤ} {k : G} {φ : P.X →ₗ[R] SqX F} :
    φ ∈ homGr P F (m, k) ↔ Bilin (X := P) (Y := ten F F hL) φ ∧ Bideg (X := P) (Y := ten F F hL) φ m k :=
  ⟨fun h => ⟨⟨h.1.1, h.1.2⟩, fun p l x hx => h.2 (p, l) x hx⟩, fun h => ⟨⟨h.1.left, h.1.right⟩, fun j x hx => h.2 j.1 j.2 x hx⟩⟩

/-- The element of the complex given by a homogeneous map. -/
def homMk (hL : IsInternal 𝓛) {i : ℤ × G} (φ : P.X →ₗ[R] SqX F) (h : φ ∈ homGr P F i) : (homOuter P F hL).X :=
  ⟨φ, Submodule.mem_iSup_of_mem i h⟩

theorem homMk_mem {i : ℤ × G} {φ : P.X →ₗ[R] SqX F} (h : φ ∈ homGr P F i) : homMk hL φ h ∈ (homOuter P F hL).gr i := h

/-- The map underlying an element of the complex. -/
def homVal {hL : IsInternal 𝓛} (φ : (homOuter P F hL).X) : P.X →ₗ[R] TenX F F := φ.1

theorem hom_d_eq {m : ℤ} {k : G} {φ : (homOuter P F hL).X} (h : φ ∈ (homOuter P F hL).gr (m, k)) (x : P.X) :
    homVal ((homOuter P F hL).d φ) x = tenD F F (homVal φ x) - (eps m : R) • homVal φ (P.d x) :=
  LinearMap.congr_fun (homD_deg (φ := φ.1) (m := m) (k := k) h.2) x

theorem hom_cocycle {m : ℤ} {k : G} {φ : (homOuter P F hL).X} (h : φ ∈ (homOuter P F hL).gr (m, k)) :
    (homOuter P F hL).d φ = 0 ↔ ∀ x, tenD F F (homVal φ x) = (eps m : R) • homVal φ (P.d x) := by
  constructor
  · intro h0 x
    have := hom_d_eq hL h x
    rw [h0] at this
    exact (sub_eq_zero.1 this.symm)
  · intro h0
    exact Subtype.ext (LinearMap.ext fun x => (hom_d_eq hL h x).trans (sub_eq_zero.2 (h0 x)))

theorem hom_coboundary {m : ℤ} {k : G} {φ : (homOuter P F hL).X} (h : φ ∈ (homOuter P F hL).gr (m, k)) :
    (∃ w, φ = (homOuter P F hL).d w) ↔ ∃ ψ : P.X →ₗ[R] TenX F F, Bilin (X := P) (Y := ten F F hL) ψ ∧
      Bideg (X := P) (Y := ten F F hL) ψ (m - 1) k ∧ ∀ x, homVal φ x = tenD F F (ψ x) + (eps m : R) • ψ (P.d x) := by
  constructor
  · intro hw
    obtain ⟨w, hw', rfl⟩ := BiCpx.exists_homogeneous h hw
    obtain ⟨a, b⟩ := (mem_homGr hL).1 hw'
    refine ⟨w.1, a, b, fun x => ?_⟩
    have := hom_d_eq hL hw' x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this
  · rintro ⟨ψ, a, b, c⟩
    have hψ := (mem_homGr hL).2 ⟨a, b⟩
    refine ⟨homMk hL ψ hψ, Subtype.ext (LinearMap.ext fun x => (c x).trans ?_)⟩
    have := hom_d_eq hL (homMk_mem hL hψ) x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this.symm

/-- Composition with a map of resolutions. -/
def homPre (F : Bi 𝓛) (f : BiCpx.Hom P' P) : BiCpx.Hom (homOuter P F hL) (homOuter P' F hL) where
  f := (LinearMap.lcomp R (SqX F) f.f).restrict fun φ hφ => by
    refine Submodule.iSup_induction (homGr P F) (motive := fun φ => φ ∘ₗ f.f ∈ ⨆ i, homGr P' F i) hφ (fun i φ h => ?_)
      (by simp only [LinearMap.zero_comp]; exact zero_mem _) fun φ ψ h h' => by
        simp only [LinearMap.add_comp]; exact add_mem h h'
    refine Submodule.mem_iSup_of_mem i ⟨⟨fun a x => ?_, fun a x => ?_⟩, fun j x hx => h.2 j _ (f.mem hx)⟩
    · rw [LinearMap.comp_apply, f.left, h.1.1]; rfl
    · rw [LinearMap.comp_apply, f.right, h.1.2]; rfl
  left a φ := rfl
  right a φ := rfl
  mem {i φ} h := ⟨⟨fun a x => (congrArg φ.1 (f.left a x)).trans (h.1.1 a _), fun a x =>
    (congrArg φ.1 (f.right a x)).trans (h.1.2 a _)⟩, fun j x hx => h.2 j _ (f.mem hx)⟩
  comm φ := Subtype.ext (LinearMap.ext fun x => by
    have h : ∀ x, f.f (P'.sgn x) = P.sgn (f.f x) := fun x => LinearMap.congr_fun (hom_ext P'.internal (f := f.f ∘ₗ P'.sgn)
      (g := P.sgn ∘ₗ f.f) fun i x hx => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, P'.sgn_apply hx, map_smul, P.sgn_apply (f.mem hx)]) x
    change sqD F (φ.1 (f.f x)) - sqSgn F (φ.1 (P.sgn (P.d (f.f x)))) = sqD F (φ.1 (f.f x)) - sqSgn F (φ.1 (f.f (P'.sgn (P'.d x))))
    rw [h, f.comm])

/-- A map that is homotopic to the identity acts as the identity on the cohomology. -/
theorem homPre_homotopy {η : P.X →ₗ[R] P.X} {f : BiCpx.Hom P P} (h1 : Bilin (X := P) (Y := P) η)
    (h2 : Bideg (X := P) (Y := P) η (-1) 0) (h : ∀ x, f.f x - x = P.d (η x) + η (P.d x)) {i : ℤ × G}
    {φ : (homOuter P F hL).X} (hφ : φ ∈ (homOuter P F hL).gr i) (hd : (homOuter P F hL).d φ = 0) :
    ∃ w, (homPre hL F f).f φ - φ = (homOuter P F hL).d w := by
  obtain ⟨m, k⟩ := i
  obtain ⟨a, b⟩ := (mem_homGr hL).1 hφ
  have hc := (hom_cocycle hL hφ).1 hd
  refine (hom_coboundary hL (sub_mem ((homPre hL F f).mem hφ) hφ)).2 ⟨(eps m : R) • homVal φ ∘ₗ η, (Bilin.comp (Z := ten F F hL) a h1).smul _,
    (Bideg.comp (Z := ten F F hL) b h2 (by ring) (zero_add _)).smul _, fun x => ?_⟩
  change homVal φ (f.f x) - homVal φ x = tenD F F ((eps m : R) • homVal φ (η x)) + (eps m : R) • (eps m : R) • homVal φ (η (P.d x))
  rw [map_smul, hc, eps_sq, eps_sq]
  exact (map_sub (homVal φ) _ _).symm.trans ((congrArg (homVal φ) (h x)).trans (map_add (homVal φ) _ _))

/-- A map between projective resolutions of `L`. -/
theorem exists_hom_resolution (hg : IsGradedAlg 𝓛) (hP' : IsBimoduleResolution hg P')
    {ρ : BiCpx.Hom P (reg hg)} (hρ : ρ.IsQuasiIso) (ρ' : BiCpx.Hom P' (reg hg)) :
    ∃ (f : BiCpx.Hom P' P) (ψ : P'.X →ₗ[R] (reg hg).X), Bilin (X := P') (Y := reg hg) ψ ∧
      Bideg (X := P') (Y := reg hg) ψ (-1) 0 ∧ ∀ x, ρ'.f x = ρ.f (f.f x) + ψ (P'.d x) := by
  obtain ⟨f, a1, a2, a3, ψ, b1, b2, b3⟩ := hom_surj (P := P') (Y := P) (Y' := reg hg) (m := 0) (g := 0) (φ := ρ'.f)
    hg.internal (opGr_internal hg.internal) hP'.projective.projective ⟨0, hP'.nonpos⟩ hρ (bilin_hom ρ')
    (fun p k x hx => by rw [add_zero, add_zero]; exact ρ'.mem hx) (fun x => by rw [eps_zero, one_smul, ρ'.comm])
  refine ⟨⟨f, a1.left, a1.right, fun {i x} hx => by
    have := a2 i.1 i.2 x hx; rwa [add_zero, add_zero] at this, fun x => by rw [a3, eps_zero, one_smul]⟩, ψ, b1, by
    rwa [zero_sub] at b2, fun x => (b3 x).trans ?_⟩
  have e : (reg hg).d (ψ x) + (eps 0 : R) • ψ (P'.d x) = ψ (P'.d x) := by
    rw [eps_zero, one_smul]; exact zero_add _
  exact congrArg (ρ.f (f x) + ·) e

/-- A map of a projective resolution that is compatible with the map to `L`, up to homotopy, is homotopic to the identity. -/
theorem exists_homotopy_id (hg : IsGradedAlg 𝓛) (hP : IsBimoduleResolution hg P) {ρ : BiCpx.Hom P (reg hg)}
    (hρ : ρ.IsQuasiIso) (u : BiCpx.Hom P P) {ψ : P.X →ₗ[R] (reg hg).X} (h1 : Bilin (X := P) (Y := reg hg) ψ)
    (h2 : Bideg (X := P) (Y := reg hg) ψ (-1) 0) (h : ∀ x, ρ.f (u.f x) - ρ.f x = ψ (P.d x)) :
    ∃ η : P.X →ₗ[R] P.X, Bilin (X := P) (Y := P) η ∧ Bideg (X := P) (Y := P) η (-1) 0 ∧
      ∀ x, u.f x - x = P.d (η x) + η (P.d x) := by
  obtain ⟨η, a1, a2, a3⟩ := hom_inj (P := P) (Y := P) (Y' := reg hg) (m := 0) (g := 0) (φ := u.f - LinearMap.id)
    hg.internal (opGr_internal hg.internal) hP.projective.projective ⟨0, hP.nonpos⟩ hρ
    ((bilin_hom u).sub ⟨fun _ _ => rfl, fun _ _ => rfl⟩)
    (fun p k x hx => by rw [add_zero, add_zero]; exact sub_mem (u.mem hx) hx)
    (fun x => by
      rw [eps_zero, one_smul, LinearMap.sub_apply, LinearMap.sub_apply, map_sub, u.comm]; rfl)
    ⟨ψ, h1, by rwa [zero_sub], fun x => by
      rw [LinearMap.sub_apply, map_sub, eps_zero, one_smul]
      exact (h x).trans (zero_add _).symm⟩
  exact ⟨η, a1, by rwa [zero_sub] at a2, fun x => by have := a3 x; rwa [eps_zero, one_smul] at this⟩

/-- **The complex of maps does not depend on the resolution.** -/
theorem homOuter_qiso (hg : IsGradedAlg 𝓛) (hP : IsBimoduleResolution hg P) (hP' : IsBimoduleResolution hg P') (F : Bi 𝓛) :
    BiCpx.QIso (homOuter P F hg.internal) (homOuter P' F hg.internal) := by
  obtain ⟨ρ, hρ⟩ := hP.exists_hom
  obtain ⟨ρ', hρ'⟩ := hP'.exists_hom
  obtain ⟨f, ψ, a1, a2, a3⟩ := exists_hom_resolution hg hP' hρ ρ'
  obtain ⟨h, χ, b1, b2, b3⟩ := exists_hom_resolution hg hP hρ' ρ
  have key : ∀ {P P' : Bi 𝓛} (_ : IsBimoduleResolution hg P) {ρ : BiCpx.Hom P (reg hg)} (_ : ρ.IsQuasiIso)
      {ρ' : BiCpx.Hom P' (reg hg)} {f : BiCpx.Hom P' P} {h : BiCpx.Hom P P'} {ψ : P'.X →ₗ[R] (reg hg).X}
      {χ : P.X →ₗ[R] (reg hg).X}, Bilin (X := P') (Y := reg hg) ψ → Bideg (X := P') (Y := reg hg) ψ (-1) 0 →
      (∀ x, ρ'.f x = ρ.f (f.f x) + ψ (P'.d x)) → Bilin (X := P) (Y := reg hg) χ → Bideg (X := P) (Y := reg hg) χ (-1) 0 →
      (∀ x, ρ.f x = ρ'.f (h.f x) + χ (P.d x)) → ∃ η : P.X →ₗ[R] P.X, Bilin (X := P) (Y := P) η ∧
        Bideg (X := P) (Y := P) η (-1) 0 ∧ ∀ x, (f.comp h).f x - x = P.d (η x) + η (P.d x) := by
    intro P P' hP ρ hρ ρ' f h ψ χ a1 a2 a3 b1 b2 b3
    refine exists_homotopy_id hg hP hρ (f.comp h) (ψ := (-1 : R) • (ψ ∘ₗ h.f + χ))
      (((a1.comp (bilin_hom h)).add b1).smul _) (Bideg.smul _ (Bideg.add (fun p k x hx => a2 p k _ (h.mem hx)) b2))
      fun x => ?_
    have e1 : ρ.f (f.f (h.f x)) = ρ'.f (h.f x) - ψ (P'.d (h.f x)) := eq_sub_of_add_eq (a3 _).symm
    change ρ.f (f.f (h.f x)) - ρ.f x = (-1 : R) • (ψ (h.f (P.d x)) + χ (P.d x))
    rw [e1, b3 x, h.comm, neg_one_smul]; abel
  obtain ⟨η, c1, c2, c3⟩ := key hP hρ a1 a2 a3 b1 b2 b3
  obtain ⟨η', d1, d2, d3⟩ := key hP' hρ' b1 b2 b3 a1 a2 a3
  have hL := hg.internal
  refine .of_quasiIso (homPre hL F f) (BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i φ hφ hd hz => ?_)
  · obtain ⟨w, hw⟩ := homPre_homotopy hL (f := h.comp f) d1 d2 d3 hφ hd
    refine ⟨(homPre hL F h).f φ, by rw [← (homPre hL F h).comm, hd, map_zero], -w, ?_⟩
    rw [map_neg, ← hw]
    change φ = (homPre hL F f).f ((homPre hL F h).f φ) + -((homPre hL F f).f ((homPre hL F h).f φ) - φ)
    abel
  · obtain ⟨w, hw⟩ := homPre_homotopy hL (f := f.comp h) c1 c2 c3 hφ hd
    obtain ⟨z, hz⟩ := hz
    refine ⟨(homPre hL F h).f z - w, ?_⟩
    rw [map_sub, ← (homPre hL F h).comm, ← hz, ← hw]
    change φ = (homPre hL F h).f ((homPre hL F f).f φ) - ((homPre hL F h).f ((homPre hL F f).f φ) - φ)
    abel

end Hom

section Same

variable {P F X : Bi 𝓛} {S T : Type u} [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : G → Submodule R S}
  {𝒯 : G → Submodule R T}

theorem Kills.add {Q Y : BiCpx 𝒮 𝒯} {v w : Y.X →ₗ[R] Y.X} {g : G} (hv : Kills Q Y v g) (hw : Kills Q Y w g) :
    Kills Q Y (v + w) g := fun m k φ h1 h2 h3 => by
  obtain ⟨ψ, a1, a2, a3⟩ := hv m k φ h1 h2 h3
  obtain ⟨χ, b1, b2, b3⟩ := hw m k φ h1 h2 h3
  refine ⟨ψ + χ, a1.add b1, a2.add b2, fun x => ?_⟩
  rw [LinearMap.add_apply, a3, b3, LinearMap.add_apply, LinearMap.add_apply, map_add, smul_add]; abel

theorem Kills.neg {Q Y : BiCpx 𝒮 𝒯} {v : Y.X →ₗ[R] Y.X} {g : G} (hv : Kills Q Y v g) : Kills Q Y (-v) g :=
  fun m k φ h1 h2 h3 => by
    obtain ⟨ψ, a1, a2, a3⟩ := hv m k φ h1 h2 h3
    refine ⟨(-1 : R) • ψ, a1.smul _, a2.smul _, fun x => ?_⟩
    rw [LinearMap.neg_apply, a3, LinearMap.smul_apply, LinearMap.smul_apply, neg_one_smul, neg_one_smul, map_neg, smul_neg]
    abel

theorem Kills.comp {Q Y : BiCpx 𝒮 𝒯} {v w : Y.X →ₗ[R] Y.X} {g g' : G} (hv : Kills Q Y v g) (hw : IsOp Y w g') :
    Kills Q Y (v ∘ₗ w) (g' + g) := fun m k φ h1 h2 h3 => by
  have := hv m (k + g') (w ∘ₗ φ) (hw.bilin.comp h1) (hw.deg.comp h2 (add_zero _) rfl) fun x => by
    rw [LinearMap.comp_apply, hw.comm, h3, map_smul]; rfl
  rwa [add_assoc] at this

/-- Equality of two inner actions on the cohomology of the complex of maps, in terms of maps. -/
theorem kills_of_same (hL : IsInternal 𝓛) {a : L} {b : Lᵐᵒᵖ} {g : G} (ha : a ∈ 𝓛 g) (hb : b ∈ opGr 𝓛 g)
    (h : Same (homOuter P F hL) a b) : Kills P (ten F F hL) (tmap (X' := F) (Y' := F) LinearMap.id (Algebra.lsmul R R F.X a) -
      tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X b) LinearMap.id) g := fun m k φ h1 h2 h3 => by
  have hφ := (mem_homGr hL).2 ⟨h1, h2⟩
  have h4 := homMk_mem hL hφ
  have h5 := diff_mem (X := homOuter P F hL) ha hb h4
  obtain ⟨ψ, a1, a2, a3⟩ := (hom_coboundary hL h5).1 (h _ ((hom_cocycle hL h4).2 h3))
  refine ⟨ψ, a1, by rw [add_comm k g]; exact a2, fun x => ?_⟩
  exact (a3 x)

variable (F) in
/-- **Outer and inner actions agree.** Let `X` be a rigid dualizing complex, `F` a bounded flat complex isomorphic to `X`,
`P` a projective resolution of `L`, and `X` isomorphic to `homOuter P F`. If `z` is central, then `z ⊗ z` from the outside and
from the inside are equal on the cohomology of `homOuter P F`. -/
theorem kills_outer_inner (hg : IsGradedAlg 𝓛) (hX : X.IsDualizing) (hFb : F.Bounded) [Module.Flat R F.X]
    (hFX : BiCpx.QIso F X) (hP : IsBimoduleResolution hg P) (hXP : BiCpx.QIso X (homOuter P F hg.internal)) {z : L} {g : G}
    (hz : z ∈ 𝓛 g) (hzc : ∀ a : L, z * a = a * z) :
    Kills P (ten F F hg.internal) (tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X z) (Algebra.lsmul R R F.X (op z)) -
      tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X (op z)) (Algebra.lsmul R R F.X z)) (g + g) := by
  have hs : Same X z (op z) := same_of_rigid hg ⟨hX, F, hFb, inferInstance, hFX, P, hP, hXP⟩ hz hzc
  obtain ⟨-, -, I, hI, hl, -⟩ := hX
  have hz' : op z ∈ opGr 𝓛 g := hz
  have hL := hg.internal
  have hL' := opGr_internal hL
  obtain ⟨b, hb, ψ, a1, a2, a3⟩ := exists_right hl hz hzc
  have s1 : Same X z b := (Same.iff hI.qiso z b).2 fun y hy => ⟨ψ y, by rw [a3, hy, map_zero, add_zero]⟩
  have hPp := hP.projective.projective
  have hPb : P.BoundedAbove := ⟨0, hP.nonpos⟩
  let A : TenX F F →ₗ[R] TenX F F := tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X z) LinearMap.id
  let O : TenX F F →ₗ[R] TenX F F := tmap (X' := F) (Y' := F) LinearMap.id (Algebra.lsmul R R F.X (op z))
  let I : TenX F F →ₗ[R] TenX F F := tmap (X' := F) (Y' := F) LinearMap.id (Algebra.lsmul R R F.X z)
  let J : TenX F F →ₗ[R] TenX F F := tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X (op z)) LinearMap.id
  let B : TenX F F →ₗ[R] TenX F F := tmap (X' := F) (Y' := F) (Algebra.lsmul R R F.X b) LinearMap.id
  have k1 : Kills P (ten F F hL) (A - B) g := by
    have := kills_left (F := F) hL hL' hPp hPb hFb hz hzc hb a1 a2 a3 (hFX.trans hI.qiso)
    have e : A - B = tmap (X' := F) (Y' := F) (diff F z b) LinearMap.id :=
      ten_ext fun x y => (TensorProduct.sub_tmul (z • x) (b • x) y).symm
    rw [e]; exact this
  have k2 : Kills P (ten F F hL) (I - B) g := kills_of_same hL hz hb ((Same.iff hXP z b).1 s1)
  have k3 : Kills P (ten F F hL) (I - J) g := kills_of_same hL hz hz' ((Same.iff hXP z (op z)).1 hs)
  have k4 : Kills P (ten F F hL) (A - O) g := by
    obtain ⟨η, c1, c2, c3⟩ := exists_homotopy_resolution hg hP hz hzc
    intro m k φ h1 h2 h3
    refine ⟨(eps m : R) • φ ∘ₗ η, (h1.comp c1).smul _, (h2.comp c2 (by ring) (add_comm _ _)).smul _, fun x => ?_⟩
    have e1 : (A - O) (φ x) = φ (diff P z (op z) x) := by
      rw [diff_apply, map_sub, h1.left, h1.right]; rfl
    refine e1.trans ?_
    rw [c3, map_add, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, LinearMap.comp_apply, LinearMap.comp_apply, h3,
      eps_sq, eps_sq]
  have oA : IsOp (ten F F hL) A g := by
    have := isOp_diff (X := F) (F := F) hL hz (zero_mem (opGr 𝓛 g)) hzc
    have e : A = tmap (X' := F) (Y' := F) (diff F z 0) LinearMap.id := ten_ext fun x y =>
      congrArg (tn · y) (by rw [diff_apply, zero_smul, sub_zero]; rfl)
    rw [e]; exact this
  have oJ : IsOp (ten F F hL) J g := by
    have := isOp_diff (X := F) (F := F) hL (zero_mem (𝓛 g)) (neg_mem hz') (fun a => by rw [zero_mul, mul_zero])
    have e : J = tmap (X' := F) (Y' := F) (diff F 0 (-op z)) LinearMap.id := ten_ext fun x y =>
      congrArg (tn · y) (by rw [diff_apply, zero_smul, neg_smul, zero_sub, neg_neg]; rfl)
    rw [e]; exact this
  have key := (((k4.comp oA).neg).add (((k1.add k2.neg).add k3).comp oA)).add ((k1.add k2.neg).comp oJ)
  refine (congrArg (fun w => Kills P (ten F F hL) w (g + g)) (ten_ext fun x y => ?_)).mp key
  have e1 : A (J (tn x y)) = J (A (tn x y)) := congrArg (tn · y) (smul_comm z (op z) x)
  change -(A (A (tn x y)) - O (A (tn x y))) + ((A (A (tn x y)) - B (A (tn x y))) + -(I (A (tn x y)) - B (A (tn x y))) +
    (I (A (tn x y)) - J (A (tn x y)))) + ((A (J (tn x y)) - B (J (tn x y))) + -(I (J (tn x y)) - B (J (tn x y)))) =
      O (A (tn x y)) - I (J (tn x y))
  rw [e1]; abel

end Same

end MathlibExt.DGBimodule
