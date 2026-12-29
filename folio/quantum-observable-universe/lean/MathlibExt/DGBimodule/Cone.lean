import MathlibExt.DGBimodule.Tensor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cone of a map of complexes

* `cone ρ`: the cone, exact if `ρ` is a quasi-isomorphism.
* `hom_inj`, `hom_surj`: if `P` is a complex of projectives that is zero in large degrees, a quasi-isomorphism `Y → Y'`
  induces a bijection on the cohomology of `Hom (P, Y) → Hom (P, Y')`.
* `tenMap_isQuasiIso`: tensoring with a bounded flat complex preserves quasi-isomorphisms.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T S' T' : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring S']
  [Algebra R S'] [Ring T'] [Algebra R T'] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {𝒮' : G → Submodule R S'} {𝒯' : G → Submodule R T'}

section Cone

variable {X Y : BiCpx 𝒮 𝒯}

/-- The cone of `ρ : X → Y`: in degree `p` it is `X^(p+1) × Y^p`, with `d (x, y) = (-d x, ρ x + d y)`. -/
def cone (ρ : BiCpx.Hom X Y) : BiCpx 𝒮 𝒯 where
  X := X.X × Y.X
  gr i := (X.gr (i.1 + 1, i.2)).prod (Y.gr i)
  internal := by
    refine isInternal_of_proj ?_ (fun i => (proj X.internal (i.1 + 1, i.2)).prodMap (proj Y.internal i))
      (fun i x hx => Prod.ext (proj_same _ hx.1) (proj_same _ hx.2)) fun i j hij x hx =>
        Prod.ext (proj_ne _ (fun e => hij ?_) hx.1) (proj_ne _ hij hx.2)
    · rw [eq_top_iff]
      rintro ⟨x, y⟩ -
      have h : ((x, y) : X.X × Y.X) = (x, 0) + (0, y) := by simp
      rw [h]
      refine add_mem ?_ ?_
      · refine induction X.internal (p := fun x => ((x, 0) : X.X × Y.X) ∈ ⨆ i : ℤ × G, (X.gr (i.1 + 1, i.2)).prod (Y.gr i))
          (zero_mem _) (fun a b ha hb => ?_) (fun i x hx => ?_) x
        · have : ((a + b, 0) : X.X × Y.X) = (a, 0) + (b, 0) := by simp
          simp only [this]; exact add_mem ha hb
        · refine Submodule.mem_iSup_of_mem (i.1 - 1, i.2) ⟨?_, zero_mem _⟩
          change x ∈ X.gr (i.1 - 1 + 1, i.2)
          rw [sub_add_cancel]; exact hx
      · refine induction Y.internal (p := fun y => ((0, y) : X.X × Y.X) ∈ ⨆ i : ℤ × G, (X.gr (i.1 + 1, i.2)).prod (Y.gr i))
          (zero_mem _) (fun a b ha hb => ?_) (fun i y hy => Submodule.mem_iSup_of_mem i ⟨zero_mem _, hy⟩) y
        have : ((0, a + b) : X.X × Y.X) = (0, a) + (0, b) := by simp
        simp only [this]; exact add_mem ha hb
    · rw [Prod.mk.injEq] at e
      exact Prod.ext (add_right_cancel e.1) e.2
  left_mem ha hx := ⟨X.left_mem ha hx.1, Y.left_mem ha hx.2⟩
  right_mem ha hx := ⟨X.right_mem ha hx.1, Y.right_mem ha hx.2⟩
  d := (-(X.d ∘ₗ LinearMap.fst R X.X Y.X)).prod (ρ.f ∘ₗ LinearMap.fst R X.X Y.X + Y.d ∘ₗ LinearMap.snd R X.X Y.X)
  d_left a x := Prod.ext (by
      change -X.d (a • x.1) = a • -X.d x.1; rw [X.d_left, smul_neg]) (by
      change ρ.f (a • x.1) + Y.d (a • x.2) = a • (ρ.f x.1 + Y.d x.2); rw [ρ.left, Y.d_left, smul_add])
  d_right a x := Prod.ext (by
      change -X.d (a • x.1) = a • -X.d x.1; rw [X.d_right, smul_neg]) (by
      change ρ.f (a • x.1) + Y.d (a • x.2) = a • (ρ.f x.1 + Y.d x.2); rw [ρ.right, Y.d_right, smul_add])
  d_mem hx := ⟨neg_mem (X.d_mem hx.1), add_mem (ρ.mem hx.1) (Y.d_mem hx.2)⟩
  d_d x := Prod.ext (by
      change -X.d (-X.d x.1) = 0; rw [map_neg, X.d_d, neg_zero, neg_zero]) (by
      change ρ.f (-X.d x.1) + Y.d (ρ.f x.1 + Y.d x.2) = 0
      rw [map_neg, map_add, Y.d_d, ρ.comm, add_zero, neg_add_cancel])

theorem cone_d (ρ : BiCpx.Hom X Y) (x : X.X) (y : Y.X) : (cone ρ).d (x, y) = (-X.d x, ρ.f x + Y.d y) := rfl

theorem cone_exact {ρ : BiCpx.Hom X Y} (h : ρ.IsQuasiIso) : (cone ρ).Exact := by
  rintro i ⟨x, y⟩ - hz
  have h1 : X.d x = 0 := neg_eq_zero.1 (congrArg Prod.fst hz)
  have h2 : ρ.f x + Y.d y = 0 := congrArg Prod.snd hz
  obtain ⟨w, rfl⟩ := h.inj x h1 ⟨-y, by rw [map_neg]; exact eq_neg_of_add_eq_zero_left h2⟩
  obtain ⟨x', hx', z, hz'⟩ := h.surj (y + ρ.f w) (by rw [map_add, ← ρ.comm, add_comm]; exact h2)
  refine ⟨(-w + x', z), ?_⟩
  rw [cone_d]
  refine Prod.ext ?_ ?_
  · change X.d w = -X.d (-w + x'); rw [map_add, map_neg, hx', add_zero, neg_neg]
  · change y = ρ.f (-w + x') + Y.d z
    rw [map_add, map_neg, add_assoc, ← hz']; abel1

theorem cone_sgn (ρ : BiCpx.Hom X Y) (x : X.X) (y : Y.X) : (cone ρ).sgn (x, y) = (-X.sgn x, Y.sgn y) := by
  refine LinearMap.congr_fun (hom_ext (cone ρ).internal (f := (cone ρ).sgn) (g := (-X.sgn).prodMap Y.sgn) fun i z hz => ?_)
    (x, y)
  rw [BiCpx.sgn_apply (cone ρ) hz]
  refine Prod.ext ?_ ?_
  · change eps (R := R) i.1 • z.1 = -X.sgn z.1
    rw [BiCpx.sgn_apply X hz.1, eps_succ, neg_smul, neg_neg]
  · exact (BiCpx.sgn_apply Y hz.2).symm

end Cone

section Hom

variable {P Y Y' : BiCpx 𝒮 𝒯}

theorem eps_pred (m : ℤ) : (eps (m - 1) : R) = -eps m := by
  have := eps_succ (R := R) (m - 1)
  rw [sub_add_cancel] at this; rw [this, neg_neg]

/-- A cocycle of `Hom (P, Y)` that becomes a coboundary in `Hom (P, Y')` is a coboundary. -/
theorem hom_inj (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hP : Projective P) (hb : P.BoundedAbove) {ρ : BiCpx.Hom Y Y'}
    (hρ : ρ.IsQuasiIso) {m : ℤ} {g : G} {φ : P.X →ₗ[R] Y.X} (h1 : Bilin φ) (h2 : Bideg φ m g)
    (hd : ∀ x, Y.d (φ x) = (eps m : R) • φ (P.d x))
    (h : ∃ ψ : P.X →ₗ[R] Y'.X, Bilin ψ ∧ Bideg ψ (m - 1) g ∧ ∀ x, ρ.f (φ x) = Y'.d (ψ x) + (eps m : R) • ψ (P.d x)) :
    ∃ ψ : P.X →ₗ[R] Y.X, Bilin ψ ∧ Bideg ψ (m - 1) g ∧ ∀ x, φ x = Y.d (ψ x) + (eps m : R) • ψ (P.d x) := by
  obtain ⟨ψ, p1, p2, p3⟩ := h
  let θ : P.X →ₗ[R] (cone ρ).X := φ.prod (-ψ)
  obtain ⟨η, e1, e2, e3⟩ := exists_homotopy (Y := cone ρ) (φ := θ) (m := m - 1) (g := g) hS hT hP hb (cone_exact hρ)
    ⟨fun a x => Prod.ext (h1.left a x) (by change -ψ (a • x) = a • -ψ x; rw [p1.left, smul_neg]),
      fun a x => Prod.ext (h1.right a x) (by change -ψ (a • x) = a • -ψ x; rw [p1.right, smul_neg])⟩
    (fun p k x hx => ⟨by
      have := h2 p k x hx
      rwa [show p + m = p + (m - 1) + 1 by ring] at this, neg_mem (p2 p k x hx)⟩)
    (fun x => by
      change (cone ρ).d (φ x, -ψ x) = _
      rw [cone_d, eps_pred, hd, p3, map_neg]
      refine Prod.ext ?_ ?_
      · change -((eps m : R) • φ (P.d x)) = -(eps m : R) • φ (P.d x); rw [neg_smul]
      · change _ = -(eps m : R) • -ψ (P.d x); rw [smul_neg, neg_smul, neg_neg]; dsimp only; abel1)
  refine ⟨-(LinearMap.fst R Y.X Y'.X ∘ₗ η), ?_, ?_, fun x => ?_⟩
  · exact ⟨fun a x => by
      change -(η (a • x)).1 = a • -(η x).1; rw [e1.left, smul_neg]; rfl, fun a x => by
      change -(η (a • x)).1 = a • -(η x).1; rw [e1.right, smul_neg]; rfl⟩
  · intro p k x hx
    have := (e2 p k x hx).1
    change (η x).1 ∈ Y.gr (p + (m - 1 - 1) + 1, k + g) at this
    rw [show p + (m - 1 - 1) + 1 = p + (m - 1) by ring] at this
    exact neg_mem this
  · have := congrArg Prod.fst (e3 x)
    change φ x = -Y.d (η x).1 + (eps (m - 1) : R) • (η (P.d x)).1 at this
    rw [this, eps_pred]
    change _ = Y.d (-(η x).1) + (eps m : R) • -(η (P.d x)).1
    rw [map_neg, smul_neg, neg_smul]

/-- Every cocycle of `Hom (P, Y')` comes from a cocycle of `Hom (P, Y)`, up to a coboundary. -/
theorem hom_surj (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hP : Projective P) (hb : P.BoundedAbove) {ρ : BiCpx.Hom Y Y'}
    (hρ : ρ.IsQuasiIso) {m : ℤ} {g : G} {φ : P.X →ₗ[R] Y'.X} (h1 : Bilin φ) (h2 : Bideg φ m g)
    (hd : ∀ x, Y'.d (φ x) = (eps m : R) • φ (P.d x)) :
    ∃ φ' : P.X →ₗ[R] Y.X, Bilin φ' ∧ Bideg φ' m g ∧ (∀ x, Y.d (φ' x) = (eps m : R) • φ' (P.d x)) ∧
      ∃ ψ : P.X →ₗ[R] Y'.X, Bilin ψ ∧ Bideg ψ (m - 1) g ∧
        ∀ x, φ x = ρ.f (φ' x) + (Y'.d (ψ x) + (eps m : R) • ψ (P.d x)) := by
  let θ : P.X →ₗ[R] (cone ρ).X := LinearMap.prod 0 φ
  obtain ⟨η, e1, e2, e3⟩ := exists_homotopy (Y := cone ρ) (φ := θ) (m := m) (g := g) hS hT hP hb (cone_exact hρ)
    ⟨fun a x => Prod.ext (smul_zero a).symm (h1.left a x), fun a x => Prod.ext (smul_zero a).symm (h1.right a x)⟩
    (fun p k x hx => ⟨zero_mem _, h2 p k x hx⟩)
    (fun x => by
      change (cone ρ).d (0, φ x) = _
      rw [cone_d, hd, map_zero, map_zero, neg_zero, zero_add]
      exact Prod.ext (smul_zero _).symm rfl)
  have h3 : ∀ x, 0 = -Y.d (η x).1 + (eps m : R) • (η (P.d x)).1 := fun x => congrArg Prod.fst (e3 x)
  have h4 : ∀ x, φ x = ρ.f (η x).1 + Y'.d (η x).2 + (eps m : R) • (η (P.d x)).2 := fun x => congrArg Prod.snd (e3 x)
  refine ⟨LinearMap.fst R Y.X Y'.X ∘ₗ η, ?_, ?_, fun x => ?_, LinearMap.snd R Y.X Y'.X ∘ₗ η, ?_, ?_, fun x => ?_⟩
  · exact ⟨fun a x => congrArg Prod.fst (e1.left a x), fun a x => congrArg Prod.fst (e1.right a x)⟩
  · intro p k x hx
    have := (e2 p k x hx).1
    change (η x).1 ∈ Y.gr (p + (m - 1) + 1, k + g) at this
    rwa [show p + (m - 1) + 1 = p + m by ring] at this
  · exact (neg_add_eq_zero.1 (h3 x).symm)
  · exact ⟨fun a x => congrArg Prod.snd (e1.left a x), fun a x => congrArg Prod.snd (e1.right a x)⟩
  · exact fun p k x hx => (e2 p k x hx).2
  · rw [h4 x, add_assoc]; rfl

end Hom

section TenMap

variable {X Y : BiCpx 𝒮 𝒯'} {F : BiCpx 𝒮' 𝒯}

/-- The map `ρ ⊗ 1`. -/
def tenMap (hS : IsInternal 𝒮) (ρ : BiCpx.Hom X Y) (F : BiCpx 𝒮' 𝒯) : BiCpx.Hom (ten X F hS) (ten Y F hS) where
  f := tmap ρ.f LinearMap.id
  left a z := LinearMap.congr_fun (ten_ext (f := tmap (X' := Y) (Y' := F) ρ.f LinearMap.id ∘ₗ Algebra.lsmul R R (TenX X F) a)
    (g := Algebra.lsmul R R (TenX Y F) a ∘ₗ tmap ρ.f LinearMap.id) fun x y => by
      change tn (ρ.f (a • x)) y = tn (a • ρ.f x) y; rw [ρ.left]) z
  right a z := LinearMap.congr_fun (ten_ext (f := tmap (X' := Y) (Y' := F) ρ.f LinearMap.id ∘ₗ Algebra.lsmul R R (TenX X F) a)
    (g := Algebra.lsmul R R (TenX Y F) a ∘ₗ tmap ρ.f LinearMap.id) fun x y => rfl) z
  mem {k z} hz := tenGr_induction (f := tmap (X' := Y) (Y' := F) ρ.f LinearMap.id)
    (fun i j hij x hx y hy => tn_mem hij (ρ.mem hx) hy) hz
  comm z := LinearMap.congr_fun (ten_ext (f := tmap (X' := Y) (Y' := F) ρ.f LinearMap.id ∘ₗ tenD X F)
    (g := tenD Y F ∘ₗ tmap ρ.f LinearMap.id) fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, tenD_tn, map_add, tmap_tn, tmap_tn, tmap_tn, tenD_tn, ρ.comm]
      congr 2
      refine LinearMap.congr_fun (hom_ext X.internal (f := ρ.f ∘ₗ X.sgn) (g := Y.sgn ∘ₗ ρ.f) fun i x hx => ?_) x
      rw [LinearMap.comp_apply, LinearMap.comp_apply, BiCpx.sgn_apply X hx, BiCpx.sgn_apply Y (ρ.mem hx), map_smul]) z

/-- **Tensoring with a bounded flat complex preserves quasi-isomorphisms.** -/
theorem tenMap_isQuasiIso (hS : IsInternal 𝒮) [Module.Flat R F.X] (hb : F.Bounded) {ρ : BiCpx.Hom X Y}
    (hρ : ρ.IsQuasiIso) : (tenMap hS ρ F).IsQuasiIso := by
  have hex := ten_exact (X := cone ρ) (F := F) hS hb (cone_exact hρ)
  let p1 : TenX (cone ρ) F →ₗ[R] TenX X F := tmap (X := cone ρ) (LinearMap.fst R X.X Y.X) LinearMap.id
  let p2 : TenX (cone ρ) F →ₗ[R] TenX Y F := tmap (X := cone ρ) (LinearMap.snd R X.X Y.X) LinearMap.id
  let i1 : TenX X F →ₗ[R] TenX (cone ρ) F := tmap (X' := cone ρ) (LinearMap.inl R X.X Y.X) LinearMap.id
  let i2 : TenX Y F →ₗ[R] TenX (cone ρ) F := tmap (X' := cone ρ) (LinearMap.inr R X.X Y.X) LinearMap.id
  let r : TenX X F →ₗ[R] TenX Y F := tmap ρ.f LinearMap.id
  have a1 : ∀ z, p1 (tenD _ _ z) = -tenD _ _ (p1 z) := fun z => LinearMap.congr_fun (ten_ext (f := p1 ∘ₗ tenD (cone ρ) F)
    (g := -(tenD X F ∘ₗ p1)) fun x y => by
      obtain ⟨x, x'⟩ := x
      change tn (X := X) (-X.d x) y + tn (X := X) ((cone ρ).sgn (x, x')).1 (F.d y) =
        -(tn (X.d x) y + tn (X.sgn x) (F.d y))
      rw [cone_sgn, neg_tn, neg_tn, neg_add]) z
  have a2 : ∀ z, p2 (tenD _ _ z) = r (p1 z) + tenD _ _ (p2 z) := fun z => LinearMap.congr_fun (ten_ext
    (f := p2 ∘ₗ tenD (cone ρ) F) (g := r ∘ₗ p1 + tenD Y F ∘ₗ p2) fun x y => by
      obtain ⟨x, x'⟩ := x
      change tn (X := Y) (ρ.f x + Y.d x') y + tn (X := Y) ((cone ρ).sgn (x, x')).2 (F.d y) =
        tn (ρ.f x) y + (tn (Y.d x') y + tn (Y.sgn x') (F.d y))
      rw [cone_sgn, add_tn, add_assoc]) z
  have b1 : ∀ z, tenD _ _ (i1 z) = -i1 (tenD _ _ z) + i2 (r z) := fun z => LinearMap.congr_fun (ten_ext
    (f := tenD (cone ρ) F ∘ₗ i1) (g := -(i1 ∘ₗ tenD X F) + i2 ∘ₗ r) fun x y => by
      change tn (X := cone ρ) ((cone ρ).d (x, 0)) y + tn (X := cone ρ) ((cone ρ).sgn (x, 0)) (F.d y) =
        -(tn (X := cone ρ) (X.d x, 0) y + tn (X := cone ρ) (X.sgn x, 0) (F.d y)) + tn (X := cone ρ) (0, ρ.f x) y
      have h1 : (cone ρ).d (x, 0) = -((X.d x, 0) : X.X × Y.X) + ((0, ρ.f x) : X.X × Y.X) := by
        rw [cone_d]; exact Prod.ext (by simp) (by simp)
      have h2 : (cone ρ).sgn (x, 0) = -((X.sgn x, 0) : X.X × Y.X) := by
        rw [cone_sgn]; exact Prod.ext (by simp) (by simp)
      rw [h1, h2]
      refine (congrArg₂ (· + ·) ((add_tn (X := cone ρ) _ _ y).trans (congrArg (· + _) (neg_tn (X := cone ρ) _ y)))
        (neg_tn (X := cone ρ) _ (F.d y))).trans ?_
      rw [neg_add, add_right_comm]) z
  have b2 : ∀ z, tenD _ _ (i2 z) = i2 (tenD _ _ z) := fun z => LinearMap.congr_fun (ten_ext
    (f := tenD (cone ρ) F ∘ₗ i2) (g := i2 ∘ₗ tenD Y F) fun x y => by
      change tn (X := cone ρ) ((cone ρ).d (0, x)) y + tn (X := cone ρ) ((cone ρ).sgn (0, x)) (F.d y) =
        tn (X := cone ρ) (0, Y.d x) y + tn (X := cone ρ) (0, Y.sgn x) (F.d y)
      have h1 : (cone ρ).d (0, x) = ((0, Y.d x) : X.X × Y.X) := by
        rw [cone_d]; exact Prod.ext (by simp) (by simp)
      have h2 : (cone ρ).sgn (0, x) = ((0, Y.sgn x) : X.X × Y.X) := by
        rw [cone_sgn]; exact Prod.ext (by simp) (by simp)
      rw [h1, h2]) z
  have c1 : ∀ z, p1 (i1 z) = z := fun z => LinearMap.congr_fun (ten_ext (f := p1 ∘ₗ i1) (g := LinearMap.id) fun _ _ => rfl) z
  have c2 : ∀ z, p2 (i2 z) = z := fun z => LinearMap.congr_fun (ten_ext (f := p2 ∘ₗ i2) (g := LinearMap.id) fun _ _ => rfl) z
  have c3 : ∀ z, p1 (i2 z) = 0 := fun z => LinearMap.congr_fun (ten_ext (f := p1 ∘ₗ i2) (g := 0) fun _ y => zero_tn y) z
  constructor
  · intro w hw
    obtain ⟨v, hv⟩ := hex.of_cocycle (y := i2 w) ((b2 w).trans ((congrArg i2 hw).trans (map_zero i2)))
    refine ⟨p1 v, ?_, p2 v, (c2 w).symm.trans ((congrArg p2 hv).trans (a2 v))⟩
    have := (c3 w).symm.trans ((congrArg p1 hv).trans (a1 v))
    exact neg_eq_zero.1 this.symm
  · rintro x hx ⟨z, hz⟩
    obtain ⟨v, hv⟩ := hex.of_cocycle (y := i1 x - i2 z) (by
      refine (map_sub (tenD (cone ρ) F) _ _).trans ?_
      rw [b1, b2, show tenD X F x = 0 from hx, map_zero, neg_zero, zero_add, show r x = tenD Y F z from hz, sub_self])
    refine ⟨-p1 v, ?_⟩
    have := (congrArg p1 hv).trans (a1 v)
    rw [map_sub, c1, c3, sub_zero] at this
    exact this.trans (map_neg (tenD X F) _).symm

end TenMap

end MathlibExt.DGBimodule
