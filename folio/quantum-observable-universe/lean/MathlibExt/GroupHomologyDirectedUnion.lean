import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality

/-!
# Group homology of a directed union of subgroups

Let `G` be the union of a directed family of subgroups `S i`, and let `A` be any representation
of `G` over any commutative ring.  A chain on `G` involves finitely many group elements, so it is
already a chain on one of the `S i`.  Hence `H_n(G; A)` is the colimit of the `H_n(S i; A)`, in
the following explicit form.

* `groupHomology.exists_corestrict_eq`: every class of `H_n(G; A)` comes from some `S i`.
* `groupHomology.exists_corestrict_eq_zero`: a class of `H_n(S i; A)` that vanishes in
  `H_n(G; A)` already vanishes in `H_n(S j; A)` for some `S j` containing `S i`.
* `groupHomology.exists_corestrict_eq_corestrict`: two classes that agree in `H_n(G; A)` agree in
  some `H_n(S j; A)`.
-/

open CategoryTheory

namespace groupHomology

universe u

variable {k G : Type u} [CommRing k] [Group G]

section General

variable {H K : Type u} [Group H] [Group K]

/-- Corestriction `H_n(H; A) → H_n(G; A)` along a homomorphism `f : H → G`, for a representation
`A` of `G`. -/
noncomputable def corestrict (f : H →* G) (A : Rep k G) (n : ℕ) :
    groupHomology ((Action.res _ f).obj A) n →ₗ[k] groupHomology A n :=
  (groupHomology.map f (𝟙 ((Action.res _ f).obj A)) n).hom

theorem corestrict_corestrict (f : H →* G) (g : K →* H) (A : Rep k G) (n : ℕ)
    (x : groupHomology ((Action.res _ (f.comp g)).obj A) n) :
    corestrict f A n (corestrict g ((Action.res _ f).obj A) n x) = corestrict (f.comp g) A n x :=
  (congrArg (fun φ => φ.hom x) (groupHomology.map_comp (A := (Action.res _ (f.comp g)).obj A)
    (B := (Action.res _ f).obj A) (C := A) g f (𝟙 _) (𝟙 _) n)).symm

/-- A cycle has zero class exactly when it is a boundary. -/
theorem π_eq_zero_iff_exists (A : Rep k G) (n : ℕ) (z : cycles A n) :
    π A n z = 0 ↔ ∃ w : (inhomogeneousChains A).X (n + 1),
      (inhomogeneousChains A).d (n + 1) n w = iCycles A n z := by
  have h := ShortComplex.exact_of_g_is_cokernel
    (ShortComplex.mk _ _ ((inhomogeneousChains A).toCycles_comp_homologyπ (n + 1) n))
    ((inhomogeneousChains A).homologyIsCokernel (n + 1) n (ChainComplex.prev ℕ n))
  rw [ShortComplex.moduleCat_exact_iff] at h
  have hi (w : (inhomogeneousChains A).X (n + 1)) :
      iCycles A n (toCycles A (n + 1) n w) = (inhomogeneousChains A).d (n + 1) n w :=
    congrArg (fun φ => φ.hom w) ((inhomogeneousChains A).toCycles_i (n + 1) n)
  constructor
  · intro hz
    obtain ⟨w, hw⟩ := h z hz
    exact ⟨w, (hi w).symm.trans (congrArg (iCycles A n) hw)⟩
  · rintro ⟨w, hw⟩
    obtain rfl : toCycles A (n + 1) n w = z :=
      (ModuleCat.mono_iff_injective (iCycles A n)).1 inferInstance ((hi w).trans hw)
    exact congrArg (fun φ => φ.hom w)
      ((inhomogeneousChains A).toCycles_comp_homologyπ (n + 1) n)

/-- Every chain with entries in the image of an injective homomorphism `f` comes from `H`. -/
theorem exists_chainsMap_eq (f : H →* G) (A : Rep k G) (n : ℕ)
    (x : (Fin n → G) →₀ A) (hx : ∀ g ∈ x.support, ∀ j, g j ∈ f.range) :
    ∃ y, (chainsMap f (𝟙 ((Action.res _ f).obj A))).f n y = x := by
  suffices h : x.sum Finsupp.single ∈
      LinearMap.range ((chainsMap f (𝟙 ((Action.res _ f).obj A))).f n).hom by
    rwa [Finsupp.sum_single] at h
  refine Submodule.sum_mem _ fun g hg => ?_
  choose h hh using hx g hg
  refine ⟨Finsupp.single h (x g),
    (chainsMap_f_single f (𝟙 ((Action.res _ f).obj A)) n h (x g)).trans ?_⟩
  exact congrArg (Finsupp.single · (x g)) (funext hh)

theorem corestrict_π (f : H →* G) (A : Rep k G) (n : ℕ)
    (z : cycles ((Action.res _ f).obj A) n) :
    corestrict f A n (π _ n z) = π A n (cyclesMap f (𝟙 ((Action.res _ f).obj A)) n z) :=
  π_map_apply f (𝟙 ((Action.res _ f).obj A)) n z

theorem iCycles_cyclesMap (f : H →* G) (A : Rep k G) (n : ℕ)
    (z : cycles ((Action.res _ f).obj A) n) :
    iCycles A n (cyclesMap f (𝟙 ((Action.res _ f).obj A)) n z) =
      (chainsMap f (𝟙 ((Action.res _ f).obj A))).f n (iCycles _ n z) :=
  congrArg (fun φ => φ.hom z) (HomologicalComplex.cyclesMap_i (chainsMap f (𝟙 _)) n)

theorem d_chainsMap (f : H →* G) (A : Rep k G) (m n : ℕ)
    (w : (inhomogeneousChains ((Action.res _ f).obj A)).X m) :
    (inhomogeneousChains A).d m n ((chainsMap f (𝟙 ((Action.res _ f).obj A))).f m w) =
      (chainsMap f (𝟙 ((Action.res _ f).obj A))).f n ((inhomogeneousChains _).d m n w) :=
  congrArg (fun φ => φ.hom w) ((chainsMap f (𝟙 ((Action.res _ f).obj A))).comm m n)

theorem chainsMap_f_injective {f : H →* G} (hf : Function.Injective f) (A : Rep k G) (n : ℕ) :
    Function.Injective ((chainsMap f (𝟙 ((Action.res _ f).obj A))).f n) :=
  (ModuleCat.mono_iff_injective _).1 (chainsMap_f_map_mono f (𝟙 ((Action.res _ f).obj A)) hf n)

theorem iCycles_injective (A : Rep k G) (n : ℕ) : Function.Injective (iCycles A n) :=
  (ModuleCat.mono_iff_injective _).1 inferInstance

/-- A chain on `H` whose image in `G` is a cycle is a cycle, when `f` is injective. -/
theorem exists_cyclesMap_eq {f : H →* G} (hf : Function.Injective f) (A : Rep k G) (n : ℕ)
    (z : cycles A n) (y : (inhomogeneousChains ((Action.res _ f).obj A)).X n)
    (hy : (chainsMap f (𝟙 ((Action.res _ f).obj A))).f n y = iCycles A n z) :
    ∃ z', cyclesMap f (𝟙 ((Action.res _ f).obj A)) n z' = z := by
  have hd : (inhomogeneousChains ((Action.res _ f).obj A)).d n ((ComplexShape.down ℕ).next n) y
      = 0 := by
    refine chainsMap_f_injective hf A _ ?_
    rw [← d_chainsMap, hy, map_zero]
    exact congrArg (fun φ : cycles A n ⟶ _ => φ.hom z) ((inhomogeneousChains A).iCycles_d n _)
  refine ⟨cyclesMk n _ rfl y hd, iCycles_injective A n ?_⟩
  rw [iCycles_cyclesMap, iCycles_mk, hy]

end General

section Union

variable {ι : Type*} {S : ι → Subgroup G}

/-- A finite set of tuples in a directed union lies in one of the subgroups. -/
theorem exists_forall_mem [Nonempty ι] (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤) {n : ℕ}
    (s : Finset (Fin n → G)) : ∃ i, ∀ g ∈ s, ∀ j, g j ∈ S i := by
  have h1 (g : G) : ∃ i, g ∈ S i := by
    rw [← Subgroup.mem_iSup_of_directed hS, hG]; trivial
  choose c hc using h1
  obtain ⟨i, hi⟩ := hS.finite_le fun p : s × Fin n => c (p.1.1 p.2)
  exact ⟨i, fun g hg j => hi (⟨g, hg⟩, j) (hc _)⟩

/-- **Surjectivity.** Every class in the homology of a directed union of subgroups comes from one
of them. -/
theorem exists_corestrict_eq [Nonempty ι] (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤)
    (A : Rep k G) (n : ℕ) (x : groupHomology A n) :
    ∃ i, ∃ y, corestrict (S i).subtype A n y = x := by
  induction x using groupHomology_induction_on with
  | h z =>
    obtain ⟨i, hi⟩ := exists_forall_mem hS hG (Finsupp.support (iCycles A n z))
    obtain ⟨y, hy⟩ := exists_chainsMap_eq (S i).subtype A n (iCycles A n z)
      fun g hg j => by simpa using hi g hg j
    obtain ⟨z', rfl⟩ := exists_cyclesMap_eq (S i).subtype_injective A n z y hy
    exact ⟨i, π _ n z', corestrict_π _ A n z'⟩

/-- **Injectivity.** A class of `S i` that dies in the homology of the directed union dies in the
homology of some `S j` containing `S i`. -/
theorem exists_corestrict_eq_zero (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤)
    (A : Rep k G) (n : ℕ) {i : ι}
    (x : groupHomology ((Action.res _ (S i).subtype).obj A) n)
    (hx : corestrict (S i).subtype A n x = 0) :
    ∃ j, ∃ h : S i ≤ S j,
      corestrict (Subgroup.inclusion h) ((Action.res _ (S j).subtype).obj A) n x = 0 := by
  induction x using groupHomology_induction_on with
  | h z =>
    rw [corestrict_π, π_eq_zero_iff_exists] at hx
    obtain ⟨w, hw⟩ := hx
    have : Nonempty ι := ⟨i⟩
    obtain ⟨l, hl⟩ := exists_forall_mem hS hG (Finsupp.support w)
    obtain ⟨j, hij, hlj⟩ := hS i l
    refine ⟨j, hij, ?_⟩
    obtain ⟨w', rfl⟩ := exists_chainsMap_eq (S j).subtype A (n + 1) w
      fun g hg m => by simpa using hlj (hl g hg m)
    refine (corestrict_π (Subgroup.inclusion hij) ((Action.res _ (S j).subtype).obj A) n z).trans ?_
    rw [π_eq_zero_iff_exists]
    refine ⟨w', chainsMap_f_injective (S j).subtype_injective A n ?_⟩
    rw [← d_chainsMap, hw, iCycles_cyclesMap, iCycles_cyclesMap]
    exact congrArg (fun φ => (φ.f n).hom (iCycles _ n z))
      (chainsMap_comp (A := (Action.res _ (S i).subtype).obj A)
        (B := (Action.res _ (S j).subtype).obj A) (C := A)
        (Subgroup.inclusion hij) (S j).subtype (𝟙 _) (𝟙 _))

/-- Two classes of `S i` with the same image in the homology of the directed union agree in the
homology of some `S j` containing `S i`. -/
theorem exists_corestrict_eq_corestrict (hS : Directed (· ≤ ·) S) (hG : ⨆ i, S i = ⊤)
    (A : Rep k G) (n : ℕ) {i : ι}
    (x y : groupHomology ((Action.res _ (S i).subtype).obj A) n)
    (h : corestrict (S i).subtype A n x = corestrict (S i).subtype A n y) :
    ∃ j, ∃ h : S i ≤ S j,
      corestrict (Subgroup.inclusion h) ((Action.res _ (S j).subtype).obj A) n x =
        corestrict (Subgroup.inclusion h) ((Action.res _ (S j).subtype).obj A) n y := by
  obtain ⟨j, hij, e⟩ := exists_corestrict_eq_zero hS hG A n (x - y) (by
    rw [map_sub, h, sub_self])
  exact ⟨j, hij, sub_eq_zero.1 ((map_sub _ x y).symm.trans e)⟩

end Union

end groupHomology
