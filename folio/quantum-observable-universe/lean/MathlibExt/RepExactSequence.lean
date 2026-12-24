import Mathlib.RepresentationTheory.Homological.GroupHomology.LongExactSequence

/-!
# Group homology of an exact sequence of representations

Let `⋯ → C 2 → C 1 → C 0 → 0` be a complex of representations of `G` that is exact up to a certain
place.  This file compares its exactness with the exactness of the sequences
`⋯ → H_j(G; C 2) → H_j(G; C 1) → H_j(G; C 0)`.  It is the part of the spectral sequence of the
complex that homological stability needs, obtained from long exact sequences alone.

* `groupHomology.surjective_of_exact`: when `H_q(G; C 1) → H_q(G; C 0)` is surjective.
* `groupHomology.exact_of_exact`: when `H_q(G; C 2) → H_q(G; C 1) → H_q(G; C 0)` is exact.
-/

open CategoryTheory Limits

namespace groupHomology

universe u

variable {k G : Type u} [CommRing k] [Group G]

noncomputable section

/-- The map on group homology induced by a map of representations. -/
abbrev hmap {A B : Rep k G} (f : A ⟶ B) (n : ℕ) : groupHomology A n →ₗ[k] groupHomology B n :=
  ((functor k G n).map f).hom

theorem hmap_comp {A B C : Rep k G} (f : A ⟶ B) (g : B ⟶ C) (n : ℕ) (x : groupHomology A n) :
    hmap (f ≫ g) n x = hmap g n (hmap f n x) :=
  congrArg (fun φ => φ.hom x) ((functor k G n).map_comp f g)

theorem hmap_zero {A B : Rep k G} (n : ℕ) (x : groupHomology A n) :
    hmap (0 : A ⟶ B) n x = 0 := by
  have : (functor k G n).map (0 : A ⟶ B) = 0 := by
    change HomologicalComplex.homologyMap (chainsMap (MonoidHom.id G) (0 : A ⟶ B)) n = 0
    rw [chainsMap_zero, HomologicalComplex.homologyMap_zero]
  exact congrArg (fun φ => φ.hom x) this

/-- `H_0` is right exact. -/
theorem hmap_zero_surjective {A B : Rep k G} (f : A ⟶ B) [Epi f] :
    Function.Surjective (hmap f 0) := by
  intro y
  obtain ⟨b, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π B)).1 inferInstance y
  obtain ⟨a, rfl⟩ := (Rep.epi_iff_surjective f).1 inferInstance b
  exact ⟨H0π A a, congrArg (fun φ => φ.hom a) (H0π_comp_map (MonoidHom.id G) f)⟩

/-- For `0 → A → B → D → 0` exact: if `H_j(A) → H_j(B)` is injective, then `H_{j+1}(B) → H_{j+1}(D)`
is surjective. -/
theorem hmap_surjective_of_injective {X : ShortComplex (Rep k G)} (hX : X.ShortExact) (j : ℕ)
    (h : ∀ x, hmap X.f j x = 0 → x = 0) : Function.Surjective (hmap X.g (j + 1)) := by
  intro y
  have h1 : hmap X.f j ((δ hX (j + 1) j rfl).hom y) = 0 :=
    congrArg (fun φ => φ.hom y) (mapShortComplex₁ hX (i := j + 1) (j := j) rfl).zero
  exact (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₃_exact hX (i := j + 1) rfl) y
    (h _ h1)

/-- One step: `p : D → A` and `u : E → D` with `u ≫ p = 0`, where `A` is the kernel in
`0 → A → B → Z → 0`. -/
theorem hmap_surjective_step {X : ShortComplex (Rep k G)} (hX : X.ShortExact) {D E : Rep k G}
    (p : D ⟶ X.X₁) (u : E ⟶ D) (hu : u ≫ p = 0) (j : ℕ) (hp : Function.Surjective (hmap p j))
    (he : ∀ y, hmap (p ≫ X.f) j y = 0 → ∃ w, hmap u j w = y) :
    Function.Surjective (hmap X.g (j + 1)) := by
  refine hmap_surjective_of_injective hX j fun x hx => ?_
  obtain ⟨y, rfl⟩ := hp x
  obtain ⟨w, rfl⟩ := he y (by rw [hmap_comp, hx])
  rw [← hmap_comp, hu, hmap_zero]

variable {C : ℕ → Rep k G} (d : ∀ l, C (l + 1) ⟶ C l)

theorem kernel_lift_zero {A B D : Rep k G} (f : A ⟶ B) (g : B ⟶ D) (w : f ≫ g = 0) :
    kernel.ι f ≫ kernel.lift g f w = 0 := by
  rw [← cancel_mono (kernel.ι g), Category.assoc, kernel.lift_ι, kernel.condition, zero_comp]

/-- If `A → B → D` is exact, then `0 → ker f → A → ker g → 0` is exact. -/
theorem shortExact_kernel {A B D : Rep k G} (f : A ⟶ B) (g : B ⟶ D)
    (hfg : Function.Exact f.hom g.hom) (w : f ≫ g = 0) :
    (ShortComplex.mk (kernel.ι f) (kernel.lift g f w) (kernel_lift_zero f g w)).ShortExact := by
  have hepi : Epi (kernel.lift g f w) := by
    refine (Rep.epi_iff_surjective _).2 fun z => ?_
    have hz : g.hom ((kernel.ι g).hom z) = 0 :=
      congrArg (fun φ : kernel g ⟶ D => φ.hom z) (kernel.condition g)
    obtain ⟨a, ha⟩ := (hfg _).1 hz
    refine ⟨a, (Rep.mono_iff_injective (kernel.ι g)).1 inferInstance ?_⟩
    exact (congrArg (fun φ : A ⟶ B => φ.hom a) (kernel.lift_ι g f w)).trans ha
  have h2 := isKernelOfComp (kernel.ι g) f (kernelIsKernel f) (kernel_lift_zero f g w)
    (kernel.lift_ι g f w)
  have h3 : (ShortComplex.mk (kernel.ι f) (kernel.lift g f w) (kernel_lift_zero f g w)).Exact :=
    ShortComplex.exact_of_f_is_kernel _ h2
  have : Mono (kernel.ι f) := inferInstance
  exact { exact := h3, mono_f := this, epi_g := hepi }

variable {d}

/-- `H_j(C (l + 2)) → H_j(ker (C (l + 1) → C l))` is surjective in a range. -/
theorem surjective_kernel (hd : ∀ l, d (l + 1) ≫ d l = 0) (j : ℕ) : ∀ l,
    (∀ i ≤ j, Function.Exact (d (l + i + 1)).hom (d (l + i)).hom) →
    (∀ i < j, ∀ y, hmap (d (l + i + 2)) (j - 1 - i) y = 0 →
      ∃ w, hmap (d (l + i + 3)) (j - 1 - i) w = y) →
    Function.Surjective (hmap (kernel.lift (d l) (d (l + 1)) (hd l)) j) := by
  induction j with
  | zero =>
    intro l h _
    have : Epi (kernel.lift (d l) (d (l + 1)) (hd l)) :=
      (shortExact_kernel _ _ (h 0 le_rfl) (hd l)).epi_g
    exact hmap_zero_surjective _
  | succ j ih =>
    intro l h he
    refine hmap_surjective_step (shortExact_kernel _ _ (h 0 (Nat.zero_le _)) (hd l))
      (kernel.lift (d (l + 1)) (d (l + 2)) (hd (l + 1))) (d (l + 3)) ?_ j ?_ ?_
    · rw [← cancel_mono (kernel.ι (d (l + 1)))]
      simp [hd (l + 2)]
    · refine ih (l + 1) (fun i hi => ?_) fun i hi => ?_
      · have := h (i + 1) (by omega)
        rwa [show l + (i + 1) = l + 1 + i by omega] at this
      · have := he (i + 1) (by omega)
        rwa [show l + (i + 1) = l + 1 + i by omega, show j + 1 - 1 - (i + 1) = j - 1 - i by omega]
          at this
    · intro y hy
      refine he 0 (Nat.succ_pos _) y ?_
      rwa [show kernel.lift (d (l + 1)) (d (l + 2)) (hd (l + 1)) ≫ kernel.ι (d (l + 1)) =
        d (l + 2) from kernel.lift_ι _ _ _] at hy

/-- **Exactness in the middle.**  If `C` is exact at `C 1, …, C (q + 1)` and `H_j(G; C)` is exact at
`C i` for `i + j = q + 2`, `j < q`, then `H_q(G; C)` is exact at `C 1`. -/
theorem exact_of_exact (hd : ∀ l, d (l + 1) ≫ d l = 0) (h0 : Function.Surjective (d 0).hom) (q : ℕ)
    (h : ∀ i ≤ q, Function.Exact (d (i + 1)).hom (d i).hom)
    (he : ∀ i < q, ∀ y, hmap (d (i + 2)) (q - 1 - i) y = 0 →
      ∃ w, hmap (d (i + 3)) (q - 1 - i) w = y) (y : groupHomology (C 1) q)
    (hy : hmap (d 0) q y = 0) : ∃ w, hmap (d 1) q w = y := by
  have hs := surjective_kernel hd q 0 (fun i hi => (Nat.zero_add i).symm ▸ h i hi) fun i hi => by
    have key : ∀ m, m = i → ∀ y, hmap (d (m + 2)) (q - 1 - i) y = 0 →
        ∃ w, hmap (d (m + 3)) (q - 1 - i) w = y := by rintro _ rfl; exact he _ hi
    exact key _ (Nat.zero_add i)
  have hepi : Epi (d 0) := (Rep.epi_iff_surjective _).2 h0
  have hX : (ShortComplex.mk (kernel.ι (d 0)) (d 0) (kernel.condition _)).ShortExact :=
    ⟨ShortComplex.exact_kernel (d 0)⟩
  obtain ⟨x, hx⟩ := (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₂_exact hX q) y hy
  obtain ⟨w, rfl⟩ := hs x
  refine ⟨w, ?_⟩
  rw [← hx]
  refine Eq.trans ?_ (hmap_comp _ _ _ _)
  rw [kernel.lift_ι]

/-- **Surjectivity at the end.**  If `C` is exact at `C 0, …, C q` and `H_j(G; C)` is exact at `C i`
for `i + j = q + 1`, `j < q`, then `H_q(G; C 1) → H_q(G; C 0)` is surjective. -/
theorem surjective_of_exact (hd : ∀ l, d (l + 1) ≫ d l = 0)
    (h0 : Function.Surjective (d 0).hom) (q : ℕ)
    (h : ∀ i < q, Function.Exact (d (i + 1)).hom (d i).hom)
    (he : ∀ i < q, ∀ y, hmap (d (i + 1)) (q - 1 - i) y = 0 →
      ∃ w, hmap (d (i + 2)) (q - 1 - i) w = y) : Function.Surjective (hmap (d 0) q) := by
  have hepi : Epi (d 0) := (Rep.epi_iff_surjective _).2 h0
  obtain _ | q := q
  · exact hmap_zero_surjective _
  have hX : (ShortComplex.mk (kernel.ι (d 0)) (d 0) (kernel.condition _)).ShortExact :=
    ⟨ShortComplex.exact_kernel (d 0)⟩
  refine hmap_surjective_step hX (kernel.lift (d 0) (d 1) (hd 0)) (d 2) ?_ q ?_ ?_
  · rw [← cancel_mono (kernel.ι (d 0))]
    simp [hd 1]
  · refine surjective_kernel hd q 0 (fun i hi => (Nat.zero_add i).symm ▸ h i (by omega))
      fun i hi => ?_
    have := he (i + 1) (by omega)
    rw [show q + 1 - 1 - (i + 1) = q - 1 - i by omega] at this
    have key : ∀ m, m = i → ∀ y, hmap (d (m + 2)) (q - 1 - i) y = 0 →
        ∃ w, hmap (d (m + 3)) (q - 1 - i) w = y := by rintro _ rfl; exact this
    exact key _ (Nat.zero_add i)
  · intro y hy
    refine he 0 (Nat.succ_pos _) y ?_
    rwa [show kernel.lift (d 0) (d 1) (hd 0) ≫ kernel.ι (d 0) = d 1 from
      kernel.lift_ι _ _ _] at hy

end

end groupHomology
