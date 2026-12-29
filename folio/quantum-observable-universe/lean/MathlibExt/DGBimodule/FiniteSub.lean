import MathlibExt.DGBimodule.OneSided

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A finitely generated subcomplex with the same cohomology

`exists_finite_subcomplex`: a bounded complex of graded modules over a noetherian graded ring with finitely generated
cohomology has a finitely generated graded subcomplex whose inclusion is a quasi-isomorphism.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {X : BiCpx 𝒮 𝒯}

/-- The homogeneous parts of finitely many elements: finitely many elements that span the given ones. -/
theorem exists_parts (X : BiCpx 𝒮 𝒯) (E : Finset X.X) : ∃ E' : Finset X.X,
    (∀ c ∈ E', ∃ x ∈ E, ∃ i, c = proj X.internal i x) ∧ ∀ x ∈ E, x ∈ Submodule.span S (E' : Set X.X) := by
  choose s hs using exists_sum X.internal
  obtain ⟨E', hE'⟩ := exists_finset_image₂ E s fun x i => proj X.internal i x
  refine ⟨E', fun c hc => ?_, fun x hx => ?_⟩
  · obtain ⟨x, hx, i, -, rfl⟩ := (hE' c).1 hc
    exact ⟨x, hx, i, rfl⟩
  · rw [hs x]
    exact Submodule.sum_mem _ fun i hi => Submodule.subset_span ((hE' _).2 ⟨x, hx, i, hi, rfl⟩)

/-- The span of homogeneous elements contains the homogeneous parts of its elements. -/
theorem span_proj (hS : IsInternal 𝒮) {E : Set X.X} (hE : ∀ c ∈ E, ∃ i, c ∈ X.gr i) {x : X.X}
    (hx : x ∈ Submodule.span S E) : ∀ i, proj X.internal i x ∈ Submodule.span S E := by
  refine Submodule.span_induction (p := fun x _ => ∀ i, proj X.internal i x ∈ Submodule.span S E) ?_ ?_ ?_ ?_ hx
  · intro c hc i
    obtain ⟨j, hj⟩ := hE c hc
    by_cases h : j = i
    · subst h; rw [proj_same _ hj]; exact Submodule.subset_span hc
    · rw [proj_ne _ h hj]; exact zero_mem _
  · intro i; rw [map_zero]; exact zero_mem _
  · intro x y _ _ hx hy i; rw [map_add]; exact add_mem (hx i) (hy i)
  · intro a x _ hx
    refine induction hS (p := fun a => ∀ i, proj X.internal i (a • x) ∈ Submodule.span S E) ?_ ?_ ?_ a
    · intro i; rw [zero_smul, map_zero]; exact zero_mem _
    · intro a b ha hb i; rw [add_smul, map_add]; exact add_mem (ha i) (hb i)
    · intro g a ha i
      have := proj_smul X ha i.1 (i.2 - g) x
      rw [add_sub_cancel] at this
      rw [show i = (i.1, i.2) from rfl, this]
      exact Submodule.smul_mem _ a (hx _)

/-- A finitely generated graded subcomplex that contains representatives of all cohomology classes, and in which a
homogeneous coboundary of degree at least `q` is the differential of an element. -/
structure SubOK (X : BiCpx 𝒮 𝒯) (K : Submodule S X.X) (q : ℤ) : Prop where
  fg : K.FG
  proj_mem : ∀ x ∈ K, ∀ i, proj X.internal i x ∈ K
  d_mem : ∀ x ∈ K, X.d x ∈ K
  rep : ∀ z, X.d z = 0 → ∃ y ∈ K, X.d y = 0 ∧ ∃ w, z = y + X.d w
  bound : ∀ (p : ℤ) (g : G), q ≤ p → ∀ x ∈ K, x ∈ X.gr (p, g) → (∃ w, x = X.d w) → ∃ w ∈ K, x = X.d w

theorem exists_subOK (hS : IsInternal 𝒮) [IsNoetherianRing S] {n : ℤ} (hn : ∀ (p : ℤ) (g : G), n < |p| → X.gr (p, g) = ⊥)
    (hX : X.FGLeft) (k : ℕ) : ∃ K : Submodule S X.X, SubOK X K (n + 1 - k) := by
  induction k with
  | zero =>
    obtain ⟨E, h1, h2⟩ := hX
    obtain ⟨E', a1, a2⟩ := exists_parts X E
    have hE' : ∀ c ∈ E', ∃ i, c ∈ X.gr i := fun c hc => by
      obtain ⟨x, -, i, rfl⟩ := a1 c hc; exact ⟨i, proj_mem _ _ _⟩
    have hd : ∀ x ∈ Submodule.span S (E' : Set X.X), X.d x = 0 := fun x hx => by
      let dS : X.X →ₗ[S] X.X := { toFun := X.d, map_add' := map_add X.d, map_smul' := X.d_left }
      suffices H : Submodule.span S _ ≤ LinearMap.ker dS from H hx
      refine Submodule.span_le.2 fun c hc => LinearMap.mem_ker.2 ?_
      obtain ⟨x, hx, i, rfl⟩ := a1 c hc
      exact BiCpx.proj_cocycle (h1 x hx) i
    refine ⟨Submodule.span S (E' : Set X.X), ⟨E', rfl⟩, fun x hx => span_proj hS hE' hx, fun x hx => by
      rw [hd x hx]; exact zero_mem _, fun z hz => ?_, fun p g hp x _ hx _ => ⟨0, zero_mem _, ?_⟩⟩
    · obtain ⟨y, hy, w, hw⟩ := h2 z hz
      have hy' := Submodule.span_le.2 (show (E : Set X.X) ⊆ _ from fun x hx => a2 x hx) hy
      exact ⟨y, hy', hd y hy', w, hw⟩
    · rw [hn p g (by push_cast at hp; rw [lt_abs]; omega), Submodule.mem_bot] at hx
      rw [hx, map_zero]
  | succ k ih =>
    obtain ⟨K, hK⟩ := ih
    set q : ℤ := n + 1 - (k + 1 : ℕ) with hq
    let dS : X.X →ₗ[S] X.X := { toFun := X.d, map_add' := map_add X.d, map_smul' := X.d_left }
    let cS : X.X →ₗ[S] X.X := { toFun := cohProj X q, map_add' := map_add _, map_smul' := cohProj_left hS q }
    let U : Submodule S X.X := K ⊓ LinearMap.range dS ⊓ LinearMap.ker (cS - LinearMap.id)
    haveI : IsNoetherian S K := isNoetherian_of_fg_of_noetherian K hK.fg
    obtain ⟨E, hE⟩ : U.FG := isNoetherian_submodule.1 this _ (inf_le_left.trans inf_le_left)
    have hEU : ∀ x ∈ E, x ∈ U := fun x hx => by rw [← hE]; exact Submodule.subset_span hx
    choose! w hw using fun x (hx : x ∈ E) => (hEU x hx).1.2
    have hw : ∀ x ∈ E, X.d (cohProj X (q - 1) (w x)) = x := fun x hx => by
      rw [← cohProj_d]
      have h1 : X.d (w x) = x := hw x hx
      have h2 : cohProj X q x - x = 0 := (hEU x hx).2
      rw [h1]; exact sub_eq_zero.1 h2
    obtain ⟨E₁, hE₁⟩ := exists_finset_image (fun x => cohProj X (q - 1) (w x)) E
    obtain ⟨W, a1, a2⟩ := exists_parts X E₁
    have hpc : ∀ (i : ℤ × G) (x : X.X), i.1 ≠ q - 1 → proj X.internal i (cohProj X (q - 1) x) = 0 := fun i x hi => by
      refine LinearMap.congr_fun (hom_ext X.internal (f := proj X.internal i ∘ₗ cohProj X (q - 1)) (g := 0) fun j y hy => ?_) x
      rw [LinearMap.comp_apply, LinearMap.zero_apply]
      by_cases hj : j.1 = q - 1
      · rw [cohProj_same (g := j.2) (by rw [← hj]; exact hy)]
        exact proj_ne _ (fun e => hi (by rw [← e]; exact hj)) hy
      · rw [cohProj_ne hj (g := j.2) hy, map_zero]
    have hWgr : ∀ c ∈ W, ∃ i, c ∈ X.gr i := fun c hc => by
      obtain ⟨x, -, i, rfl⟩ := a1 c hc; exact ⟨i, proj_mem _ _ _⟩
    have hWd : ∀ c ∈ W, X.d c ∈ K := fun c hc => by
      obtain ⟨x, hx, i, rfl⟩ := a1 c hc
      obtain ⟨x, hxE, rfl⟩ := hE₁.subset (Finset.mem_coe.2 hx)
      have := X.proj_d (i.1 + 1) i.2 (cohProj X (q - 1) (w x))
      rw [add_sub_cancel_right, hw x hxE] at this
      rw [show i = (i.1, i.2) from rfl, ← this]
      exact hK.proj_mem _ (hEU x hxE).1.1 _
    have hWp : ∀ v ∈ Submodule.span S (W : Set X.X), ∀ p, p ≠ q - 1 → cohProj X p v = 0 := fun v hv p hp => by
      let cp : X.X →ₗ[S] X.X := { toFun := cohProj X p, map_add' := map_add _, map_smul' := cohProj_left hS p }
      suffices H : Submodule.span S _ ≤ LinearMap.ker cp from H hv
      refine Submodule.span_le.2 fun c hc => LinearMap.mem_ker.2 ?_
      obtain ⟨x, hx, i, rfl⟩ := a1 c hc
      obtain ⟨x, hxE, rfl⟩ := hE₁.subset (Finset.mem_coe.2 hx)
      by_cases hi : i.1 = q - 1
      · exact cohProj_ne (g := i.2) (by rw [hi]; exact Ne.symm hp) (proj_mem X.internal i _)
      · rw [hpc i _ hi, map_zero]
    refine ⟨K ⊔ Submodule.span S (W : Set X.X), hK.fg.sup ⟨W, rfl⟩, fun x hx i => ?_, fun x hx => ?_, fun z hz => ?_,
      fun p g hp x hx hxg hxd => ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
      rw [map_add]
      exact Submodule.add_mem_sup (hK.proj_mem a ha i) (span_proj hS hWgr hb i)
    · refine Submodule.mem_sup_left ?_
      have : K ⊔ Submodule.span S (W : Set X.X) ≤ K.comap dS := sup_le hK.d_mem (Submodule.span_le.2 hWd)
      exact this hx
    · obtain ⟨y, hy, h1, h2⟩ := hK.rep z hz
      exact ⟨y, Submodule.mem_sup_left hy, h1, h2⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
      have hxK : a + b ∈ K := by
        have h1 : cohProj X p (a + b) = a + b := cohProj_same hxg
        rw [map_add, hWp b hb p (by omega), add_zero] at h1
        have h2 : proj X.internal (p, g) (a + b) = a + b := proj_same _ hxg
        rw [← h1] at h2 ⊢
        have h3 : proj X.internal (p, g) (cohProj X p a) = proj X.internal (p, g) a := by
          refine LinearMap.congr_fun (hom_ext X.internal (f := proj X.internal (p, g) ∘ₗ cohProj X p)
            (g := proj X.internal (p, g)) fun j y hy => ?_) a
          rw [LinearMap.comp_apply]
          by_cases hj : j.1 = p
          · rw [cohProj_same (g := j.2) (by rw [← hj]; exact hy)]
          · rw [cohProj_ne hj (g := j.2) hy, map_zero, proj_ne _ (fun e => hj (by rw [e])) hy]
        rw [← h2, h3]; exact hK.proj_mem a ha _
      by_cases hpq : p = q
      · subst hpq
        have hU : a + b ∈ U := ⟨⟨hxK, by obtain ⟨w, hw⟩ := hxd; exact ⟨w, hw.symm⟩⟩, by
          exact LinearMap.mem_ker.2 (sub_eq_zero.2 (cohProj_same hxg))⟩
        rw [← hE] at hU
        have : Submodule.span S (E : Set X.X) ≤ (K ⊔ Submodule.span S (W : Set X.X)).map dS :=
          Submodule.span_le.2 fun x hx => ⟨_, Submodule.mem_sup_right (a2 _ (Finset.mem_coe.1 (hE₁.superset (Set.mem_image_of_mem _ hx)))), hw x hx⟩
        obtain ⟨v, hv, e⟩ := this hU
        exact ⟨v, hv, e.symm⟩
      · obtain ⟨w, hw, e⟩ := hK.bound p g (by push_cast at hq; omega) _ hxK hxg hxd
        exact ⟨w, Submodule.mem_sup_left hw, e⟩

end MathlibExt.DGBimodule

namespace MathlibExt.DGBimodule

universe u

variable {R S T A : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {s : S} {πS : S →ₐ[R] A}

/-- **A finitely generated subcomplex with the same cohomology.** -/
theorem exists_finite_subcomplex (hS : IsPointOne 𝒮 s πS) [IsNoetherianRing S] {X : BiCpx 𝒮 𝒯} (hb : X.Bounded)
    (hX : X.FGLeft) : ∃ C : BiCpx 𝒮 (gr₁ R), Module.Finite S C.X ∧
      (∀ c : C.X, t₁ R • c = s • c) ∧ ∃ ι : BiCpx.Hom C (X.viaS hS), ι.IsQuasiIso := by
  obtain ⟨n, hn⟩ := hb
  obtain ⟨K, hK⟩ := exists_subOK hS.graded.internal hn hX (2 * n + 1).toNat
  let gr : ℤ × ℤ → Submodule R K := fun i => (X.gr i).comap (K.subtype.restrictScalars R)
  have hint : IsInternal gr := by
    refine isInternal_of_proj ?_ (fun g => (proj X.internal g).restrict (p := K.restrictScalars R)
      (q := K.restrictScalars R) fun x hx => hK.proj_mem x hx g)
      (fun g x hx => Subtype.ext (proj_same _ hx)) fun g g' hg x hx => Subtype.ext (proj_ne _ hg hx)
    rw [eq_top_iff]
    rintro x -
    obtain ⟨σ, hσ⟩ := exists_sum X.internal x.1
    have : x = ∑ i ∈ σ, (⟨proj X.internal i x.1, hK.proj_mem _ x.2 i⟩ : K) := Subtype.ext (by
      rw [AddSubmonoidClass.coe_finset_sum]; exact hσ)
    rw [this]
    exact Submodule.sum_mem _ fun i _ => Submodule.mem_iSup_of_mem i (proj_mem X.internal i x.1)
  let C : BiCpx 𝒮 (gr₁ R) := mkS hS K gr hint (fun ha hx => X.left_mem ha hx)
    (X.d.restrict (p := K.restrictScalars R) (q := K.restrictScalars R) hK.d_mem)
    (fun a x => Subtype.ext (X.d_left a x.1)) (fun hx => X.d_mem hx) fun x => Subtype.ext (X.d_d x.1)
  let ι : BiCpx.Hom C (X.viaS hS) :=
    { f := K.subtype.restrictScalars R, left := fun _ _ => rfl, right := fun _ _ => rfl, mem := fun h => h
      comm := fun _ => rfl }
  refine ⟨C, Module.Finite.iff_fg.2 hK.fg, fun c => by
    change aev s (t₁ R) • (show K from c) = _
    rw [aev_t], ι, BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy hd => ?_)
    fun i x hx hd hz => ?_⟩
  · obtain ⟨y', h1, h2, w, hw⟩ := hK.rep y hd
    exact ⟨⟨y', h1⟩, Subtype.ext h2, w, hw⟩
  · by_cases hi : -n ≤ i.1
    · obtain ⟨w, h1, h2⟩ := hK.bound i.1 i.2 (by omega) x.1 x.2 hx hz
      exact ⟨⟨w, h1⟩, Subtype.ext h2⟩
    · have hx : x.1 ∈ X.gr (i.1, i.2) := hx
      rw [hn i.1 i.2 (by rw [lt_abs]; omega), Submodule.mem_bot] at hx
      exact ⟨0, by rw [map_zero]; exact Subtype.ext hx⟩

end MathlibExt.DGBimodule
