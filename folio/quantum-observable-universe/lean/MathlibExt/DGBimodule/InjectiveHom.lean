import MathlibExt.DGBimodule.Cone

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Maps into a bounded complex of injectives

`J` is a bounded complex whose terms are injective over `S`. The maps are linear over `S` only.

* `exists_extend`: a map `θ : K → J` that is zero on the cocycles of `K` is `h ∘ d`.
* `exists_homotopy_inj`: a cocycle of `Hom_S (K, J)` is a coboundary if `K` is exact.
* `inj_homotopic`, `extend_cocycle`: a quasi-isomorphism `C → C'` induces a bijection on the cohomology of
  `Hom_S (C', J) → Hom_S (C, J)`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T T₁ : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring T₁]
  [Algebra R T₁] [AddCommGroup G] [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}
  {𝒯₁ : G → Submodule R T₁}

/-- A linear map that is zero on the kernel of a surjection factors through it. -/
theorem exists_factor {S M N P : Type*} [Ring S] [AddCommGroup M] [Module S M] [AddCommGroup N] [Module S N]
    [AddCommGroup P] [Module S P] {f : M →ₗ[S] N} (hf : Function.Surjective f) {g : M →ₗ[S] P}
    (h : ∀ x, f x = 0 → g x = 0) : ∃ g' : N →ₗ[S] P, ∀ x, g' (f x) = g x := by
  refine ⟨(LinearMap.ker f).liftQ g (fun x hx => LinearMap.mem_ker.2 (h x (LinearMap.mem_ker.1 hx))) ∘ₗ
    (f.quotKerEquivOfSurjective hf).symm.toLinearMap, fun x => ?_⟩
  have : (f.quotKerEquivOfSurjective hf).symm (f x) = Submodule.Quotient.mk x := by
    rw [LinearEquiv.symm_apply_eq]; rfl
  rw [LinearMap.comp_apply, LinearEquiv.coe_coe, this]; rfl

/-- `f` is linear over `S` and has cohomological degree `m` and internal degree `g`. -/
structure IsMap (X : BiCpx 𝒮 𝒯₁) (Y : BiCpx 𝒮 𝒯) (f : X.X →ₗ[R] Y.X) (m : ℤ) (g : G) : Prop where
  left : ∀ (a : S) x, f (a • x) = a • f x
  deg : ∀ (p : ℤ) (h : G), ∀ x ∈ X.gr (p, h), f x ∈ Y.gr (p + m, h + g)

namespace IsMap

variable {X : BiCpx 𝒮 𝒯₁} {Y : BiCpx 𝒮 𝒯} {f f' : X.X →ₗ[R] Y.X} {m : ℤ} {g : G}

theorem add (h : IsMap X Y f m g) (h' : IsMap X Y f' m g) : IsMap X Y (f + f') m g :=
  ⟨fun a x => by rw [LinearMap.add_apply, LinearMap.add_apply, h.left, h'.left, smul_add],
    fun p k x hx => add_mem (h.deg p k x hx) (h'.deg p k x hx)⟩
theorem sub (h : IsMap X Y f m g) (h' : IsMap X Y f' m g) : IsMap X Y (f - f') m g :=
  ⟨fun a x => by rw [LinearMap.sub_apply, LinearMap.sub_apply, h.left, h'.left, smul_sub],
    fun p k x hx => sub_mem (h.deg p k x hx) (h'.deg p k x hx)⟩
theorem smul (r : R) (h : IsMap X Y f m g) : IsMap X Y (r • f) m g :=
  ⟨fun a x => by rw [LinearMap.smul_apply, LinearMap.smul_apply, h.left, smul_comm],
    fun p k x hx => Submodule.smul_mem _ r (h.deg p k x hx)⟩
theorem zero (X : BiCpx 𝒮 𝒯₁) (Y : BiCpx 𝒮 𝒯) (m : ℤ) (g : G) : IsMap X Y 0 m g :=
  ⟨fun a _ => (smul_zero a).symm, fun _ _ _ _ => zero_mem _⟩
theorem d (X : BiCpx 𝒮 𝒯₁) : IsMap X X X.d 1 0 := ⟨X.d_left, fun p h x hx => by rw [add_zero]; exact X.d_mem hx⟩
theorem hom {X' : BiCpx 𝒮 𝒯₁} (ρ : BiCpx.Hom X X') : IsMap X X' ρ.f 0 0 :=
  ⟨ρ.left, fun p h x hx => by rw [add_zero, add_zero]; exact ρ.mem hx⟩
theorem comp {T₂ : Type u} [Ring T₂] [Algebra R T₂] {𝒯₂ : G → Submodule R T₂} {Z : BiCpx 𝒮 𝒯₂} {e : Y.X →ₗ[R] Z.X}
    {m' n : ℤ} {g' k : G} (h : IsMap Y Z e m g) (h' : IsMap X Y f m' g') (hn : m' + m = n) (hk : g' + g = k) :
    IsMap X Z (e ∘ₗ f) n k :=
  ⟨fun a x => by rw [LinearMap.comp_apply, LinearMap.comp_apply, h'.left, h.left], fun p l x hx => by
    have := h.deg _ _ _ (h'.deg p l x hx)
    rwa [add_assoc, add_assoc, hn, hk] at this⟩
theorem right_mul {a : T} (ha : a ∈ 𝒯 g) : IsMap Y Y (Algebra.lsmul R R Y.X a) 0 g :=
  ⟨fun b x => (smul_comm b a x).symm, fun p k x hx => by
    rw [add_zero, add_comm]; exact Y.right_mem ha hx⟩

end IsMap

namespace BiCpx

/-- The graded module underlying a complex, with internal degrees moved by `g`. -/
def tot (K : BiCpx 𝒮 𝒯₁) (g : G) : GrMod 𝒮 where
  X := K.X
  gr k := ⨆ p : ℤ, K.gr (p, k - g)
  internal := by
    refine isInternal_of_proj ?_ (fun k => diag K.internal fun i => if i.2 = k - g then 1 else 0)
      (fun k x hx => ?_) fun k l hkl x hx => ?_
    · rw [eq_top_iff, ← K.internal.submodule_iSup_eq_top]
      refine iSup_le fun i => ?_
      refine le_trans ?_ (le_iSup (fun k => ⨆ p : ℤ, K.gr (p, k - g)) (i.2 + g))
      refine le_trans ?_ (le_iSup (fun p : ℤ => K.gr (p, i.2 + g - g)) i.1)
      rw [add_sub_cancel_right]
    · refine Submodule.iSup_induction _ (motive := fun x => diag K.internal (fun i => if i.2 = k - g then 1 else 0) x = x) hx
        (fun p x hx => ?_) (map_zero _) fun x y hx hy => by simp only [map_add, hx, hy]
      simp only [diag_apply K.internal _ hx]
      rw [if_pos trivial, one_smul]
    · refine Submodule.iSup_induction _ (motive := fun x => diag K.internal (fun i => if i.2 = k - g then 1 else 0) x = 0) hx
        (fun p x hx => ?_) (map_zero _) fun x y hx hy => by simp only [map_add, hx, hy, add_zero]
      have : ¬ l - g = k - g := fun e => hkl (sub_left_injective e)
      simp only [diag_apply K.internal _ hx, if_neg this, zero_smul]
  smul_mem {g' h a x} ha hx := by
    refine Submodule.iSup_induction _ (motive := fun x => a • x ∈ ⨆ p : ℤ, K.gr (p, g' + h - g)) hx (fun p x hx => ?_)
      (by simp only [smul_zero]; exact zero_mem _) fun x y hx hy => by simp only [smul_add]; exact add_mem hx hy
    have := K.left_mem ha hx
    rw [← add_sub_assoc] at this
    exact Submodule.mem_iSup_of_mem p this

theorem mem_tot {K : BiCpx 𝒮 𝒯₁} {g k : G} {p : ℤ} {x : K.X} (hx : x ∈ K.gr (p, k)) : x ∈ (K.tot g).gr (k + g) := by
  refine Submodule.mem_iSup_of_mem p ?_
  rw [add_sub_cancel_right]; exact hx

/-- The coboundaries of `K`, with the zero differential. -/
def boundaries (K : BiCpx 𝒮 𝒯₁) : BiCpx 𝒮 𝒯₁ :=
  letI : Module S (LinearMap.range K.d) := subModule _ fun a x hx => by
    obtain ⟨y, rfl⟩ := hx; exact ⟨a • y, K.d_left a y⟩
  letI : Module T₁ (LinearMap.range K.d) := subModule _ fun a x hx => by
    obtain ⟨y, rfl⟩ := hx; exact ⟨a • y, K.d_right a y⟩
  haveI : IsScalarTower R S (LinearMap.range K.d) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : IsScalarTower R T₁ (LinearMap.range K.d) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : SMulCommClass S T₁ (LinearMap.range K.d) := ⟨fun a b x => Subtype.ext (smul_comm a b x.1)⟩
  have hp : ∀ (i : ℤ × G), ∀ x ∈ LinearMap.range K.d, proj K.internal i x ∈ LinearMap.range K.d := by
    rintro i _ ⟨y, rfl⟩; exact ⟨_, (K.proj_d i.1 i.2 y).symm⟩
  { X := LinearMap.range K.d
    gr := fun i => (K.gr i).comap (LinearMap.range K.d).subtype
    internal := by
      refine isInternal_of_proj ?_ (fun i => (proj K.internal i).restrict (hp i))
        (fun i x hx => Subtype.ext (proj_same _ hx)) fun i j hij x hx => Subtype.ext (proj_ne _ hij hx)
      rw [eq_top_iff]
      rintro x -
      obtain ⟨s, hs⟩ := exists_sum K.internal x.1
      have : x = ∑ i ∈ s, (⟨proj K.internal i x.1, hp i _ x.2⟩ : LinearMap.range K.d) := Subtype.ext (by
        rw [AddSubmonoidClass.coe_finset_sum]; exact hs)
      rw [this]
      exact Submodule.sum_mem _ fun i _ => Submodule.mem_iSup_of_mem i (proj_mem K.internal i x.1)
    left_mem := fun ha hx => K.left_mem ha hx
    right_mem := fun ha hx => K.right_mem ha hx
    d := 0
    d_left := fun _ _ => (smul_zero _).symm
    d_right := fun _ _ => (smul_zero _).symm
    d_mem := fun _ => zero_mem _
    d_d := fun _ => rfl }

end BiCpx

variable {J : BiCpx 𝒮 𝒯} {K : BiCpx 𝒮 𝒯₁}

/-- **A map that is zero on the cocycles extends along the differential**, if the terms of the target are injective. -/
theorem exists_extend (hS : IsInternal 𝒮) (hJ : J.InjectiveLeft) {m : ℤ} {g : G} {θ : K.X →ₗ[R] J.X} (h : IsMap K J θ m g)
    (h0 : ∀ x, K.d x = 0 → θ x = 0) : ∃ η : K.X →ₗ[R] J.X, IsMap K J η (m - 1) g ∧ ∀ x, η (K.d x) = θ x := by
  have hc : ∀ (p : ℤ) (x : K.X), K.d x = 0 → K.d (cohProj K p x) = 0 := fun p x hx => by
    have := cohProj_d (p + 1) x
    rw [hx, map_zero, add_sub_cancel_right] at this; exact this.symm
  let D : K.X →ₗ[S] K.boundaries.X :=
    { toFun := fun x => ⟨K.d x, x, rfl⟩
      map_add' := fun x y => Subtype.ext (map_add _ _ _)
      map_smul' := fun a x => Subtype.ext (K.d_left a x) }
  have hD : Function.Surjective D := by rintro ⟨_, x, rfl⟩; exact ⟨x, rfl⟩
  have key : ∀ q : ℤ, ∃ η : K.X →ₗ[S] J.X, (∀ (p : ℤ) (k : G), ∀ x ∈ K.gr (p, k), η x ∈ J.gr (q + m, k + g)) ∧
      ∀ x, η (K.d x) = θ (cohProj K q x) := fun q => by
    obtain ⟨φ, hφ⟩ := exists_factor hD (g := ({ toFun := fun x => θ (cohProj K q x)
                                                map_add' := fun x y => by rw [map_add, map_add]
                                                map_smul' := fun a x => by
                                                  rw [cohProj_left hS, h.left]; rfl } : K.X →ₗ[S] J.X))
      fun x hx => h0 _ (hc q x (congrArg Subtype.val hx))
    obtain ⟨η, h1, h2⟩ := hJ (q + m) (K.boundaries.tot g) (K.tot g)
      ({ toFun := fun x => x.1, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } : K.boundaries.X →ₗ[S] K.X)
      (fun _ _ h => Subtype.ext h)
      (fun k x hx => Submodule.iSup_induction (fun p : ℤ => K.boundaries.gr (p, k - g))
        (motive := fun x => x.1 ∈ (K.tot g).gr k) hx (fun p x hx => Submodule.mem_iSup_of_mem p hx) (zero_mem _)
        fun x y hx hy => add_mem hx hy) φ
      fun k x hx => Submodule.iSup_induction (fun p : ℤ => K.boundaries.gr (p, k - g))
        (motive := fun x => φ x ∈ J.gr (q + m, k)) hx (fun p x hx => by
          obtain ⟨y, hy, e⟩ := BiCpx.exists_homogeneous (X := K) (p := p) (g := k - g) (x := x.1) hx (by
            obtain ⟨y, hy⟩ := x.2; exact ⟨y, hy.symm⟩)
          have : x = D y := Subtype.ext e
          rw [this, hφ]
          change θ (cohProj K q y) ∈ _
          by_cases hq : p - 1 = q
          · subst hq
            rw [cohProj_same hy]
            have := h.deg _ _ _ hy
            rwa [sub_add_cancel] at this
          · rw [cohProj_ne hq hy, map_zero]; exact zero_mem _)
        (by simp only [map_zero]; exact zero_mem _) fun x y hx hy => by simp only [map_add]; exact add_mem hx hy
    exact ⟨η, fun p k x hx => h1 (k + g) x (BiCpx.mem_tot hx), fun x => (h2 (D x)).trans (hφ x)⟩
  choose η h1 h2 using key
  let ξ : K.X →ₗ[R] J.X := glue K.internal fun i => (η (i.1 - 1)).restrictScalars R ∘ₗ (K.gr i).subtype
  have hξ : ∀ (i : ℤ × G), ∀ x ∈ K.gr i, ξ x = η (i.1 - 1) x := fun i x hx => glue_apply K.internal _ hx
  refine ⟨ξ, ⟨fun a x => ?_, fun p k x hx => ?_⟩, fun x => ?_⟩
  · refine LinearMap.congr_fun (hom_ext K.internal (f := ξ ∘ₗ Algebra.lsmul R R K.X a)
      (g := Algebra.lsmul R R J.X a ∘ₗ ξ) fun i x hx => ?_) x
    refine induction hS (p := fun a => ξ (a • x) = a • ξ x) (by simp only [zero_smul, map_zero])
      (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun k a ha => ?_) a
    simp only [hξ _ _ (K.left_mem (p := i.1) ha hx), hξ i x hx, map_smul]
  · rw [hξ _ x hx, show p + (m - 1) = p - 1 + m by ring]; exact h1 _ p k x hx
  · refine LinearMap.congr_fun (hom_ext K.internal (f := ξ ∘ₗ K.d) (g := θ) fun i x hx => ?_) x
    rw [LinearMap.comp_apply, hξ _ _ (K.d_mem (p := i.1) hx), h2]
    refine congrArg θ (cohProj_same (g := i.2) ?_)
    change x ∈ K.gr (i.1 + 1 - 1, i.2)
    rw [add_sub_cancel_right]; exact hx

/-- **Cocycles of `Hom_S (K, J)` are coboundaries**, for `K` exact and `J` a bounded complex of injectives. -/
theorem exists_homotopy_inj (hS : IsInternal 𝒮) (hJ : J.InjectiveLeft) (hb : J.Bounded) (hK : K.Exact) {m : ℤ} {g : G}
    {θ : K.X →ₗ[R] J.X} (h : IsMap K J θ m g) (hd : ∀ x, J.d (θ x) = (eps m : R) • θ (K.d x)) :
    ∃ ψ : K.X →ₗ[R] J.X, IsMap K J ψ (m - 1) g ∧ ∀ x, θ x = J.d (ψ x) + (eps m : R) • ψ (K.d x) := by
  obtain ⟨n, hn⟩ := hb
  have step : ∀ k : ℕ, ∃ ψ : K.X →ₗ[R] J.X, IsMap K J ψ (m - 1) g ∧ ∀ (p : ℤ) (h : G), p + m < -n + k → ∀ x ∈ K.gr (p, h),
      θ x = J.d (ψ x) + (eps m : R) • ψ (K.d x) := by
    intro k
    induction k with
    | zero =>
      refine ⟨0, IsMap.zero _ _ _ _, fun p l hp x hx => ?_⟩
      have := h.deg p l x hx
      rw [hn _ _ (by push_cast at hp; rw [lt_abs]; omega), Submodule.mem_bot] at this
      rw [this]; simp
    | succ k ih =>
      obtain ⟨ψ, g1, g2⟩ := ih
      let e : K.X →ₗ[R] J.X := θ - (J.d ∘ₗ ψ + (eps m : R) • ψ ∘ₗ K.d)
      have he : ∀ x, e x = θ x - (J.d (ψ x) + (eps m : R) • ψ (K.d x)) := fun _ => rfl
      have hem : IsMap K J e m g := h.sub (((IsMap.d J).comp g1 (by ring) (add_zero _)).add
        ((g1.comp (IsMap.d K) (by ring) (zero_add _)).smul _))
      have hed : ∀ x, J.d (e x) = (eps m : R) • e (K.d x) := fun x => by
        rw [he, he, map_sub, map_add, J.d_d, map_smul, hd, K.d_d, map_zero, smul_zero, zero_add, add_zero, smul_sub]
      set q : ℤ := -n + k - m with hq
      have hc : IsMap K K (cohProj K q) 0 0 := ⟨cohProj_left hS q, fun p l x hx => by
        rw [add_zero, add_zero]; exact cohProj_mem hx⟩
      obtain ⟨η, c1, c2⟩ := exists_extend hS hJ (hem.comp hc (zero_add _) (zero_add _)) fun x hx => by
        have hx' : K.d (cohProj K q x) = 0 := by
          have := cohProj_d (q + 1) x
          rw [hx, map_zero, add_sub_cancel_right] at this; exact this.symm
        obtain ⟨y, hy⟩ := hK.of_cocycle hx'
        have h3 : cohProj K q x = K.d (cohProj K (q - 1) y) := by
          rw [← cohProj_d, ← hy, cohProj_cohProj, if_pos rfl]
        have h4 : ∀ y, e (cohProj K (q - 1) y) = 0 := fun y =>
          LinearMap.congr_fun (hom_ext K.internal (f := e ∘ₗ cohProj K (q - 1)) (g := 0) fun i y hy => by
            rw [LinearMap.comp_apply, LinearMap.zero_apply]
            by_cases hi : i.1 = q - 1
            · rw [cohProj_same (g := i.2) (by rw [← hi]; exact hy), he, ← g2 i.1 i.2 (by omega) y hy, sub_self]
            · rw [cohProj_ne hi (g := i.2) hy, map_zero]) y
        rw [LinearMap.comp_apply, h3, ← eps_sq (R := R) m (e _), ← hed, h4, map_zero, smul_zero]
      have hc' : IsMap K K (cohProj K (q + 1)) 0 0 := ⟨cohProj_left hS _, fun p l x hx => by
        rw [add_zero, add_zero]; exact cohProj_mem hx⟩
      refine ⟨ψ + (eps m : R) • η ∘ₗ cohProj K (q + 1), g1.add ((c1.comp hc' (zero_add _) (zero_add _)).smul _),
        fun p l hp x hx => ?_⟩
      change θ x = J.d (ψ x + (eps m : R) • η (cohProj K (q + 1) x)) + (eps m : R) • (ψ (K.d x) +
        (eps m : R) • η (cohProj K (q + 1) (K.d x)))
      push_cast at hp
      rw [cohProj_ne (p := q + 1) (q := p) (by omega) hx, map_zero, smul_zero, add_zero]
      by_cases hpq : p = q
      · subst hpq
        rw [cohProj_same (K.d_mem hx), c2, LinearMap.comp_apply, cohProj_same hx, smul_add, eps_sq, he]; abel
      · rw [cohProj_ne (p := q + 1) (q := p + 1) (by omega) (K.d_mem hx), map_zero, smul_zero, add_zero]
        exact g2 p l (by omega) x hx
  obtain ⟨ψ, h1, h2⟩ := step (2 * n + 1).toNat
  refine ⟨ψ, h1, fun x => LinearMap.congr_fun (hom_ext K.internal (f := θ) (g := J.d ∘ₗ ψ + (eps m : R) • ψ ∘ₗ K.d)
    fun i x hx => ?_) x⟩
  change θ x = J.d (ψ x) + (eps m : R) • ψ (K.d x)
  by_cases hi : i.1 + m < -n + (2 * n + 1).toNat
  · exact h2 i.1 i.2 hi x hx
  · have hz : ∀ (q : ℤ) (l : G) (y : J.X), n < q → y ∈ J.gr (q, l) → y = 0 := fun q l y hq hy => by
      rw [hn q l (lt_of_lt_of_le hq (le_abs_self q)), Submodule.mem_bot] at hy; exact hy
    rw [hz _ _ _ (by omega) (h.deg i.1 i.2 x hx), hz (i.1 + (m - 1) + 1) _ _ (by omega) (J.d_mem (h1.deg i.1 i.2 x hx)),
      hz (i.1 + 1 + (m - 1)) _ _ (by omega) (h1.deg _ _ _ (K.d_mem hx)), smul_zero, add_zero]

section QuasiIso

variable {C C' : BiCpx 𝒮 𝒯₁} {ρ : BiCpx.Hom C C'}

/-- A cocycle of `Hom_S (C', J)` that becomes a coboundary on `C` is a coboundary. -/
theorem inj_homotopic (hS : IsInternal 𝒮) (hJ : J.InjectiveLeft) (hb : J.Bounded) (hρ : ρ.IsQuasiIso) {m : ℤ} {g : G}
    {φ : C'.X →ₗ[R] J.X} (h : IsMap C' J φ m g) (hd : ∀ x, J.d (φ x) = (eps m : R) • φ (C'.d x))
    {χ : C.X →ₗ[R] J.X} (h1 : IsMap C J χ (m - 1) g) (h2 : ∀ x, φ (ρ.f x) = J.d (χ x) + (eps m : R) • χ (C.d x)) :
    ∃ ψ : C'.X →ₗ[R] J.X, IsMap C' J ψ (m - 1) g ∧ ∀ x, φ x = J.d (ψ x) + (eps m : R) • ψ (C'.d x) := by
  let θ : (cone ρ).X →ₗ[R] J.X := φ ∘ₗ LinearMap.snd R C.X C'.X + (eps m : R) • χ ∘ₗ LinearMap.fst R C.X C'.X
  have hθ : ∀ x y, θ (x, y) = φ y + (eps m : R) • χ x := fun _ _ => rfl
  obtain ⟨ψ, a1, a2⟩ := exists_homotopy_inj (K := cone ρ) (θ := θ) (m := m) (g := g) hS hJ hb (cone_exact hρ)
    ⟨by rintro a ⟨x, y⟩
        change φ (a • y) + (eps m : R) • χ (a • x) = a • (φ y + (eps m : R) • χ x)
        rw [h.left, h1.left, smul_add, smul_comm a], by
      rintro p k ⟨x, y⟩ hx
      have := h1.deg (p + 1) k x hx.1
      rw [show p + 1 + (m - 1) = p + m by ring] at this
      exact add_mem (h.deg p k y hx.2) (Submodule.smul_mem _ _ this)⟩
    (by
      rintro ⟨x, y⟩
      rw [cone_d, hθ, hθ, map_add, map_smul, hd, map_add, h2, map_neg, smul_neg, smul_add, smul_add, smul_neg,
        smul_add (eps m : R) (J.d _), eps_sq]
      abel)
  refine ⟨ψ ∘ₗ LinearMap.inr R C.X C'.X, ⟨fun a y => ?_, fun p k y hy => a1.deg p k _ ⟨zero_mem _, hy⟩⟩, fun y => ?_⟩
  · have := a1.left a ((0, y) : C.X × C'.X)
    rw [show (a • ((0, y) : C.X × C'.X) : (cone ρ).X) = ((0, a • y) : C.X × C'.X) from Prod.ext (smul_zero a) rfl] at this
    exact this
  · have := a2 ((0, y) : C.X × C'.X)
    rw [hθ, cone_d, map_zero, map_zero, map_zero, smul_zero, add_zero, neg_zero, zero_add] at this
    exact this

/-- Every cocycle of `Hom_S (C, J)` is the restriction of a cocycle of `Hom_S (C', J)`, up to a coboundary. -/
theorem extend_cocycle (hS : IsInternal 𝒮) (hJ : J.InjectiveLeft) (hb : J.Bounded) (hρ : ρ.IsQuasiIso) {m : ℤ} {g : G}
    {φ : C.X →ₗ[R] J.X} (h : IsMap C J φ m g) (hd : ∀ x, J.d (φ x) = (eps m : R) • φ (C.d x)) :
    ∃ φ' : C'.X →ₗ[R] J.X, IsMap C' J φ' m g ∧ (∀ x, J.d (φ' x) = (eps m : R) • φ' (C'.d x)) ∧
      ∃ χ : C.X →ₗ[R] J.X, IsMap C J χ (m - 1) g ∧
        ∀ x, φ x = φ' (ρ.f x) + (J.d (χ x) + (eps m : R) • χ (C.d x)) := by
  let θ : (cone ρ).X →ₗ[R] J.X := φ ∘ₗ LinearMap.fst R C.X C'.X
  have hθ : ∀ x y, θ (x, y) = φ x := fun _ _ => rfl
  obtain ⟨ψ, a1, a2⟩ := exists_homotopy_inj (K := cone ρ) (θ := θ) (m := m + 1) (g := g) hS hJ hb (cone_exact hρ)
    ⟨by rintro a ⟨x, y⟩; exact h.left a x, by
      rintro p k ⟨x, y⟩ hx
      have := h.deg (p + 1) k x hx.1
      rwa [show p + 1 + m = p + (m + 1) by ring] at this⟩
    (by
      rintro ⟨x, y⟩
      rw [cone_d, hθ, hθ, hd, map_neg, eps_succ, smul_neg, neg_smul, neg_neg])
  rw [add_sub_cancel_right] at a1
  have a3 : ∀ x y, φ x = J.d (ψ ((x, y) : C.X × C'.X)) - (eps m : R) • ψ ((-C.d x, ρ.f x + C'.d y) : C.X × C'.X) :=
    fun x y => by
      have := a2 ((x, y) : C.X × C'.X)
      rwa [hθ, cone_d, eps_succ, neg_smul, ← sub_eq_add_neg] at this
  have b1 : IsMap C' J (ψ ∘ₗ LinearMap.inr R C.X C'.X) m g := ⟨fun a y => by
    have := a1.left a ((0, y) : C.X × C'.X)
    rw [show (a • ((0, y) : C.X × C'.X) : (cone ρ).X) = ((0, a • y) : C.X × C'.X) from Prod.ext (smul_zero a) rfl] at this
    exact this, fun p k y hy => a1.deg p k _ ⟨zero_mem _, hy⟩⟩
  have b2 : IsMap C J (ψ ∘ₗ LinearMap.inl R C.X C'.X) (m - 1) g := ⟨fun a y => by
    have := a1.left a ((y, 0) : C.X × C'.X)
    rw [show (a • ((y, 0) : C.X × C'.X) : (cone ρ).X) = ((a • y, 0) : C.X × C'.X) from Prod.ext rfl (smul_zero a)] at this
    exact this, fun p k y hy => by
      have := a1.deg (p - 1) k ((y, 0) : C.X × C'.X) ⟨by
        change y ∈ C.gr (p - 1 + 1, k)
        rw [sub_add_cancel]; exact hy, zero_mem _⟩
      rwa [show p - 1 + m = p + (m - 1) by ring] at this⟩
  refine ⟨-(eps m : R) • (ψ ∘ₗ LinearMap.inr R C.X C'.X), b1.smul _, fun y => ?_, ψ ∘ₗ LinearMap.inl R C.X C'.X, b2,
    fun x => ?_⟩
  · have := a3 0 y
    rw [map_zero, map_zero, map_zero, neg_zero, zero_add, eq_comm, sub_eq_zero] at this
    change J.d (-(eps m : R) • ψ ((0, y) : C.X × C'.X)) = (eps m : R) • -(eps m : R) • ψ ((0, C'.d y) : C.X × C'.X)
    rw [map_smul, this, smul_comm]
  · have := a3 x 0
    rw [map_zero, add_zero, show ((-C.d x, ρ.f x) : C.X × C'.X) = -((C.d x, 0) : C.X × C'.X) + ((0, ρ.f x) : C.X × C'.X) by
      ext <;> simp] at this
    rw [this]
    have e : ψ (-((C.d x, 0) : C.X × C'.X) + ((0, ρ.f x) : C.X × C'.X)) =
      -ψ ((C.d x, 0) : C.X × C'.X) + ψ ((0, ρ.f x) : C.X × C'.X) := (map_add ψ _ _).trans (congrArg (· + _) (map_neg ψ _))
    rw [e]
    change _ = -(eps m : R) • ψ ((0, ρ.f x) : C.X × C'.X) + (J.d (ψ ((x, 0) : C.X × C'.X)) +
      (eps m : R) • ψ ((C.d x, 0) : C.X × C'.X))
    rw [smul_add, smul_neg, neg_smul]; abel

end QuasiIso

end MathlibExt.DGBimodule
