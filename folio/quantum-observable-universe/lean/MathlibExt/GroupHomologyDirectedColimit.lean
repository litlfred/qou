import MathlibExt.GroupHomologyDirectedUnion

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Group homology of a directed colimit of groups

Let `G` be the colimit of a directed system of groups `F i`; the maps need not be injective.

* `groupHomology.exists_corestrict_eq_of_colimit`: for any representation `A` of `G` over any
  commutative ring, every class of `H_n(G; A)` comes from some `H_n(F i; A)`.
* `groupHomology.isZero_of_colimit`: if every stage has a later stage on which `H_n` with trivial
  coefficients dies, then `H_n` of the colimit vanishes.
* `groupHomology.corestrict_one_eq_zero`: a homomorphism with values in the commutator subgroup
  is zero on `H_1` with trivial coefficients.

The case of a directed union of subgroups is in `MathlibExt.GroupHomologyDirectedUnion`.
-/

open CategoryTheory Finsupp

universe u

namespace groupHomology

variable {k G : Type u} [CommRing k] [Group G]

/-- `corestrict` for a homomorphism that factors. -/
theorem corestrict_of_comp_eq {H K : Type u} [Group H] [Group K] {κ' : H →* G} {κ : K →* G}
    {g : H →* K} (e : κ.comp g = κ') (V : Type u) [AddCommGroup V] [Module k V] (n : ℕ)
    (x : groupHomology (Rep.trivial k H V) n) :
    corestrict κ' (Rep.trivial k G V) n x =
      corestrict κ (Rep.trivial k G V) n (corestrict g (Rep.trivial k K V) n x) := by
  subst e
  exact (corestrict_corestrict κ g (Rep.trivial k G V) n x).symm

variable {ι : Type*} [Preorder ι] [IsDirected ι (· ≤ ·)]
  {F : ι → Type u} [∀ i, Group (F i)] {f : ∀ i j, i ≤ j → F i →* F j} {κ : ∀ i, F i →* G}

/-- A chain that dies in the colimit dies at a finite stage. -/
theorem exists_lmapDomain_eq_zero (A : Type*) [AddCommGroup A] [Module k A]
    (hf : ∀ i j l (hij : i ≤ j) (hjl : j ≤ l) (x : F i),
      f j l hjl (f i j hij x) = f i l (hij.trans hjl) x)
    (hinj : ∀ i (x y : F i), κ i x = κ i y → ∃ j, ∃ h : i ≤ j, f i j h x = f i j h y)
    (m : ℕ) (i : ι) (w : (Fin m → F i) →₀ A) (hw : lmapDomain A k (κ i ∘ ·) w = 0) :
    ∃ j, ∃ h : i ≤ j, lmapDomain A k (f i j h ∘ ·) w = 0 := by
  haveI : Nonempty ι := ⟨i⟩
  have h1 : ∀ p q : Fin m → F i, ∃ j, ∃ h : i ≤ j,
      κ i ∘ p = κ i ∘ q → f i j h ∘ p = f i j h ∘ q := by
    intro p q
    by_cases e : κ i ∘ p = κ i ∘ q
    · choose j hj hj' using fun t => hinj i (p t) (q t) (congrFun e t)
      obtain ⟨l, hl⟩ := (directed_id (α := ι) (r := (· ≤ ·))).finite_le
        (fun t : Option (Fin m) => t.elim i j)
      refine ⟨l, hl none, fun _ => funext fun t => ?_⟩
      have := congrArg (f (j t) l (hl (some t))) (hj' t)
      rwa [hf, hf] at this
    · exact ⟨i, le_rfl, fun h => (e h).elim⟩
  choose j hj hj' using h1
  obtain ⟨l, hl⟩ := (directed_id (α := ι) (r := (· ≤ ·))).finite_le
    (fun t : Option (w.support × w.support) => t.elim i fun p => j p.1 p.2)
  have hil : i ≤ l := hl none
  have key : ∀ p ∈ w.support, ∀ q ∈ w.support, κ i ∘ p = κ i ∘ q →
      f i l hil ∘ p = f i l hil ∘ q := by
    intro p hp q hq e
    have := congrArg (f (j p q) l (hl (some (⟨p, hp⟩, ⟨q, hq⟩))) ∘ ·) (hj' p q e)
    funext t
    have := congrFun this t
    simp only [Function.comp_apply, hf] at this
    exact this
  let s : (Fin m → G) → (Fin m → F l) :=
    Function.extend (fun p : w.support => κ i ∘ p.1) (fun p => f i l hil ∘ p.1) 1
  have hs : ∀ p ∈ w.support, (f i l hil ∘ p) = s (κ i ∘ p) := fun p hp =>
    (Function.FactorsThrough.extend_apply (f := fun p : w.support => κ i ∘ p.1)
      (fun p q e => key p.1 p.2 q.1 q.2 e) 1 ⟨p, hp⟩).symm
  refine ⟨l, hil, ?_⟩
  change mapDomain _ w = 0
  rw [mapDomain_congr (g := s ∘ (κ i ∘ ·)) hs, mapDomain_comp]
  exact (congrArg (mapDomain s) hw).trans mapDomain_zero

/-- The chain map of a homomorphism, as a map of finitely supported functions. -/
theorem chainsMap_eq_lmapDomain {H : Type u} [Group H] (g : H →* G) (A : Rep k G) (n : ℕ)
    (y : (Fin n → H) →₀ A) :
    (chainsMap g (𝟙 ((Rep.res g A)))).f n y = lmapDomain A k (g ∘ ·) y := by
  induction y using Finsupp.induction_linear with
  | zero => exact (map_zero _).trans (map_zero _).symm
  | add x y hx hy => exact (map_add _ _ _).trans ((congrArg₂ _ hx hy).trans (map_add _ _ _).symm)
  | single p a =>
    exact (chainsMap_f_single g (𝟙 ((Rep.res g A))) n p a).trans (mapDomain_single).symm

/-- If a chain `y` on `H` becomes a cycle on `K`, its class there maps to the class of the image. -/
theorem exists_corestrict_eq_of_push {H K : Type u} [Group H] [Group K] {κ' : H →* G} {κ : K →* G}
    {g : H →* K} (e : κ.comp g = κ') (A : Rep k G) (n : ℕ) (z : cycles A n)
    (y : (Fin n → H) →₀ A) (hy : lmapDomain A k (κ' ∘ ·) y = iCycles A n z)
    (hd : lmapDomain A k (g ∘ ·) ((inhomogeneousChains ((Rep.res κ' A))).d n
      ((ComplexShape.down ℕ).next n) y) = 0) :
    ∃ x, corestrict κ A n x = π A n z := by
  subst e
  have hd' : (inhomogeneousChains ((Rep.res κ A))).d n ((ComplexShape.down ℕ).next n)
      (lmapDomain A k (g ∘ ·) y) = 0 := by
    have := d_chainsMap g ((Rep.res κ A)) n ((ComplexShape.down ℕ).next n) y
    rw [chainsMap_eq_lmapDomain, chainsMap_eq_lmapDomain] at this
    exact this.trans hd
  refine ⟨π _ n (cyclesMk n _ rfl (lmapDomain A k (g ∘ ·) y) hd'), ?_⟩
  rw [corestrict_π]
  refine congrArg _ (iCycles_injective A n ?_)
  rw [iCycles_cyclesMap, iCycles_mk, chainsMap_eq_lmapDomain, ← hy]
  exact (mapDomain_comp (v := y) (f := fun p : Fin n → H => g ∘ p)
    (g := fun p : Fin n → K => κ ∘ p)).symm

/-- Every class in the homology of a directed colimit comes from one of the stages. -/
theorem exists_corestrict_eq_of_colimit [Nonempty ι] (A : Rep k G)
    (hf : ∀ i j l (hij : i ≤ j) (hjl : j ≤ l) (x : F i),
      f j l hjl (f i j hij x) = f i l (hij.trans hjl) x)
    (hκ : ∀ i j h, (κ j).comp (f i j h) = κ i)
    (hsurj : ∀ g, ∃ i, ∃ x, κ i x = g)
    (hinj : ∀ i (x y : F i), κ i x = κ i y → ∃ j, ∃ h : i ≤ j, f i j h x = f i j h y)
    (n : ℕ) (x : groupHomology A n) : ∃ i, ∃ y, corestrict (κ i) A n y = x := by
  induction x using groupHomology_induction_on with
  | h z =>
    choose c a ha using hsurj
    obtain ⟨i, hi⟩ := (directed_id (α := ι) (r := (· ≤ ·))).finite_le
      (fun t : (Finsupp.support (iCycles A n z)) × Fin n => c (t.1.1 t.2))
    obtain ⟨y, hy⟩ := exists_chainsMap_eq (κ i) A n (iCycles A n z) fun g hg t =>
      ⟨f _ i (hi (⟨g, hg⟩, t)) (a (g t)),
        (DFunLike.congr_fun (hκ _ i (hi (⟨g, hg⟩, t))) (a (g t))).trans (ha _)⟩
    have hy' := (chainsMap_eq_lmapDomain (κ i) A n y).symm.trans hy
    obtain ⟨j, hij, h0⟩ := exists_lmapDomain_eq_zero (k := k) (κ := κ) A hf hinj _ i
      ((inhomogeneousChains ((Rep.res (κ i) A))).d n ((ComplexShape.down ℕ).next n) y) (by
        have := d_chainsMap (κ i) A n ((ComplexShape.down ℕ).next n) y
        rw [hy, chainsMap_eq_lmapDomain] at this
        refine this.symm.trans ?_
        exact congrArg (fun φ : cycles A n ⟶ _ => φ.hom z)
          ((inhomogeneousChains A).iCycles_d n _))
    exact ⟨j, exists_corestrict_eq_of_push (hκ i j hij) A n z y hy' h0⟩

/-- If every stage of the system has a later stage on which its homology with trivial coefficients
dies, then the homology of the colimit vanishes. -/
theorem isZero_of_colimit [Nonempty ι]
    (hf : ∀ i j l (hij : i ≤ j) (hjl : j ≤ l) (x : F i),
      f j l hjl (f i j hij x) = f i l (hij.trans hjl) x)
    (hκ : ∀ i j h, (κ j).comp (f i j h) = κ i)
    (hsurj : ∀ g, ∃ i, ∃ x, κ i x = g)
    (hinj : ∀ i (x y : F i), κ i x = κ i y → ∃ j, ∃ h : i ≤ j, f i j h x = f i j h y)
    (V : Type u) [AddCommGroup V] [Module k V] (n : ℕ)
    (h0 : ∀ i, ∃ j, ∃ h : i ≤ j, corestrict (f i j h) (Rep.trivial k (F j) V) n = 0) :
    Limits.IsZero (groupHomology (Rep.trivial k G V) n) := by
  rw [ModuleCat.isZero_iff_subsingleton]
  refine subsingleton_of_forall_eq 0 fun x => ?_
  obtain ⟨i, y, rfl⟩ := exists_corestrict_eq_of_colimit (Rep.trivial k G V) hf hκ hsurj hinj n x
  obtain ⟨j, hij, hj⟩ := h0 i
  refine (corestrict_of_comp_eq (hκ i j hij) V n y).trans ?_
  rw [hj, LinearMap.zero_apply, map_zero]

/-- A homomorphism with values in the commutator subgroup is zero on `H_1` with trivial
coefficients. -/
theorem corestrict_one_eq_zero {H : Type u} [Group H] (g : H →* G)
    (hg : ∀ x, g x ∈ commutator G) (V : Type u) [AddCommGroup V] [Module k V] :
    corestrict g (Rep.trivial k G V) 1 = 0 := by
  refine LinearMap.ext fun x => ?_
  induction x using H1_induction_on with
  | h x =>
    obtain ⟨y, rfl⟩ : ∃ y, x = (cycles₁IsoOfIsTrivial (Rep.trivial k H V)).inv y := ⟨x.1, rfl⟩
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y z hy hz => rw [map_add, map_add, map_add, hy, hz]; simp
    | single h a =>
      have e : corestrict g (Rep.trivial k G V) 1 (H1π (Rep.trivial k H V)
          ((cycles₁IsoOfIsTrivial (Rep.trivial k H V)).inv (single h a))) =
          H1π (Rep.trivial k G V) ((cycles₁IsoOfIsTrivial (Rep.trivial k G V)).inv
            (single (g h) a)) := by
        have h := H1π_comp_map_apply (A := Rep.trivial k H V) (B := Rep.trivial k G V) g
          (𝟙 (Rep.trivial k H V)) ((cycles₁IsoOfIsTrivial (Rep.trivial k H V)).inv (single h a))
        refine h.trans (congrArg (H1π (Rep.trivial k G V)) (Subtype.ext ?_))
        refine (coe_mapCycles₁ (A := Rep.trivial k H V) (B := Rep.trivial k G V) g _ _).trans ?_
        simp [cycles₁IsoOfIsTrivial]
      refine e.trans ?_
      have e1 : Abelianization.of (g h) = 1 := (QuotientGroup.eq_one_iff (g h)).2 (hg h)
      rw [← mkH1OfIsTrivial_apply, e1]
      exact (congrFun (congrArg DFunLike.coe (map_zero (mkH1OfIsTrivial (Rep.trivial k G V)))) a)

end groupHomology
