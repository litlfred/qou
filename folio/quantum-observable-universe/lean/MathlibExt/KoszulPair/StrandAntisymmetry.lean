import MathlibExt.KoszulPair.NoPairingStrand

/-!
# The crossings on a power of a quantum strand, and the volume form

Let the braiding of `Y`, seen through a monoidal functor `F`, be the crossing of quantum `SU(k)` in a basis `x`.

* `wordVec`: the vector of `F (Y^{⊗(m+1)})` of a word, read backwards; `wordVec_span`: these vectors span.
* `crossings_wordVec`: a crossing of neighbours acts on two neighbouring letters of a word by the matrix `crossing`.
* `crossings_volume`: if the volume form `Y^{⊗k} ⟶ 𝟙` has the values of the quantum form on words, up to a scalar,
  then on the fibres every crossing multiplies it by `-(r q⁻¹)`. If `F` is faithful and linear this holds for the
  strand (`crossing_topProj`), which is the clause `crossing` of antisymmetry (W2).
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint Module RegularRank KoszulPair

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C} {k : ℕ} (x : Basis (Fin k) R (F.obj Y))

/-- The vector of a word, the last letter first. -/
noncomputable def wordVec : ∀ m, List (Fin k) → F.obj (pow Y m)
  | 0, [a] => x a
  | 0, _ => 0
  | _ + 1, [] => 0
  | m + 1, a :: l => (Functor.LaxMonoidal.μ F (pow Y m) Y).hom (wordVec m l ⊗ₜ[R] x a)

theorem wordVec_span (m : ℕ) : Submodule.span R {z | ∃ l : List (Fin k), l.length = m + 1 ∧ z = wordVec F x m l} = ⊤ := by
  induction m with
  | zero =>
    exact eq_top_iff.2 ((le_of_eq x.span_eq.symm).trans
      (Submodule.span_mono (by rintro _ ⟨a, rfl⟩; exact ⟨[a], rfl, rfl⟩)))
  | succ m ih =>
    rw [eq_top_iff]
    rintro z -
    have hz : (Functor.LaxMonoidal.μ F (pow Y m) Y).hom ((Functor.OplaxMonoidal.δ F (pow Y m) Y).hom z) = z :=
      LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.Monoidal.δ_μ F (pow Y m) Y)) z
    rw [← hz]
    generalize (Functor.OplaxMonoidal.δ F (pow Y m) Y).hom z = t
    change F.obj (pow Y m) ⊗[R] F.obj Y at t
    induction t using TensorProduct.inductionOn with
    | add s t hs ht => rw [map_add]; exact Submodule.add_mem _ hs ht
    | tmul s y =>
      have hs : s ∈ Submodule.span R {z | ∃ l : List (Fin k), l.length = m + 1 ∧ z = wordVec F x m l} := ih ▸ trivial
      have hy : y ∈ Submodule.span R (Set.range x) := x.span_eq ▸ trivial
      induction hs using Submodule.span_induction with
      | mem s hs =>
        obtain ⟨l, hl, rfl⟩ := hs
        induction hy using Submodule.span_induction with
        | mem y hy => obtain ⟨a, rfl⟩ := hy; exact Submodule.subset_span ⟨a :: l, by simp [hl], rfl⟩
        | zero => rw [tmul_zero, map_zero]; exact Submodule.zero_mem _
        | add y y' _ _ h h' => rw [tmul_add, map_add]; exact Submodule.add_mem _ h h'
        | smul c y _ h => rw [tmul_smul, map_smul]; exact Submodule.smul_mem _ _ h
      | zero => rw [zero_tmul, map_zero]; exact Submodule.zero_mem _
      | add y y' _ _ h h' => rw [add_tmul, map_add]; exact Submodule.add_mem _ h h'
      | smul c y _ h => rw [← smul_tmul', map_smul]; exact Submodule.smul_mem _ _ h

variable [BraidedCategory C] {q r : Rˣ}

theorem map_crossing (Y : C) : Functor.LaxMonoidal.μ F Y Y ≫ F.map (β_ Y Y).hom =
    fibreCrossing F Y ≫ Functor.LaxMonoidal.μ F Y Y := by
  simp only [fibreCrossing, Category.assoc, Functor.Monoidal.δ_μ, Category.comp_id]

theorem map_last_crossing (P Y : C) : Functor.LaxMonoidal.μ F P Y ▷ F.obj Y ≫ Functor.LaxMonoidal.μ F (P ⊗ Y) Y ≫
    F.map ((α_ P Y Y).hom ≫ P ◁ (β_ Y Y).hom ≫ (α_ P Y Y).inv) =
      (α_ _ _ _).hom ≫ F.obj P ◁ fibreCrossing F Y ≫ (α_ _ _ _).inv ≫ Functor.LaxMonoidal.μ F P Y ▷ F.obj Y ≫
        Functor.LaxMonoidal.μ F (P ⊗ Y) Y := by
  simp only [F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_associator,
    Functor.Monoidal.map_associator_inv, fibreCrossing, MonoidalCategory.whiskerLeft_comp, Category.assoc,
    Functor.Monoidal.μ_δ_assoc, Functor.Monoidal.whiskerRight_μ_δ_assoc]

/-- **A crossing of neighbours on a word** acts on two neighbouring letters. -/
theorem crossings_wordVec
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b)) :
    ∀ (m : ℕ) (g : pow Y m ⟶ pow Y m), g ∈ crossings Y m → ∀ l : List (Fin k), l.length = m + 1 →
      ∃ (u u' : List (Fin k)) (i j : Fin k), l = u ++ j :: i :: u' ∧ (F.map g).hom (wordVec F x m l) =
        ∑ a, ∑ b, (crossing q r i j a b : R) • wordVec F x m (u ++ b :: a :: u')
  | 0, g, hg, _, _ => absurd hg (by simp [crossings])
  | 1, g, hg, l, hl => by
    obtain rfl : g = (β_ Y Y).hom := List.mem_singleton.1 hg
    obtain ⟨j, i, rfl⟩ := List.length_eq_two.1 hl
    refine ⟨[], [], i, j, rfl, ?_⟩
    have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (map_crossing F Y)) (x i ⊗ₜ[R] x j)
    refine h.trans ((congrArg (Functor.LaxMonoidal.μ F Y Y).hom (hB i j)).trans ?_)
    simp only [map_sum, map_smul]; rfl
  | m + 2, g, hg, l, hl => by
    rcases List.mem_cons.1 hg with rfl | hg
    · obtain ⟨j, l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
      obtain ⟨i, l, rfl⟩ := List.exists_cons_of_length_eq_add_one (by simpa using hl : l.length = m + 1 + 1)
      refine ⟨[], l, i, j, rfl, ?_⟩
      have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (map_last_crossing F (pow Y m) Y))
        ((wordVec F x m l ⊗ₜ[R] x i) ⊗ₜ[R] x j)
      refine h.trans ?_
      have h1 : (F.obj (pow Y m) ◁ fibreCrossing F Y).hom (wordVec F x m l ⊗ₜ[R] (x i ⊗ₜ[R] x j)) =
          ∑ a, ∑ b, (crossing q r i j a b : R) • (wordVec F x m l ⊗ₜ[R] (x a ⊗ₜ[R] x b)) := by
        refine (congrArg (wordVec F x m l ⊗ₜ[R] ·) (hB i j)).trans ?_
        simp only [tmul_sum, tmul_smul]
      refine (congrArg (fun z => (Functor.LaxMonoidal.μ F (pow Y m ⊗ Y) Y).hom
        ((Functor.LaxMonoidal.μ F (pow Y m) Y ▷ F.obj Y).hom ((α_ (F.obj (pow Y m)) (F.obj Y) (F.obj Y)).inv.hom z))) h1).trans ?_
      simp only [map_sum, map_smul]; rfl
    · obtain ⟨g', hg', rfl⟩ := List.mem_map.1 hg
      obtain ⟨j', l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
      obtain ⟨u, u', i, j, rfl, h⟩ := crossings_wordVec hB (m + 1) g' hg' l (by simpa using hl)
      refine ⟨j' :: u, u', i, j, rfl, ?_⟩
      have h1 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.LaxMonoidal.μ_natural_left F g' Y))
        (wordVec F x (m + 1) (u ++ j :: i :: u') ⊗ₜ[R] x j')
      refine h1.symm.trans ((congrArg (fun z => (Functor.LaxMonoidal.μ F (pow Y (m + 1)) Y).hom (z ⊗ₜ[R] x j')) h).trans ?_)
      simp only [sum_tmul, ← smul_tmul', map_sum, map_smul]; rfl

/-- **Antisymmetry on the fibres.** -/
theorem crossings_volume
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    {m : ℕ} {N : Type*} [AddCommGroup N] [Module R N] (f : F.obj (pow Y m) →ₗ[R] N) (n : N)
    (hf : ∀ l : List (Fin k), l.length = m + 1 → f (wordVec F x m l) = quantumForm (fun _ _ => q) l.reverse • n)
    {g : pow Y m ⟶ pow Y m} (hg : g ∈ crossings Y m) :
    f ∘ₗ (F.map g).hom = (-(r * (q⁻¹ : Rˣ)) : R) • f := by
  refine LinearMap.ext_on (wordVec_span F x m) ?_
  rintro _ ⟨l, hl, rfl⟩
  obtain ⟨u, u', i, j, rfl, h⟩ := crossings_wordVec F x hB m g hg l hl
  have hl' : ∀ a b, (u ++ b :: a :: u').length = m + 1 := fun a b => by simpa using hl
  rw [LinearMap.comp_apply, h, LinearMap.smul_apply, hf _ hl]
  simp only [map_sum, map_smul, hf _ (hl' _ _), smul_smul, ← Finset.sum_smul]
  congr 1
  have e : ∀ a b : Fin k, (u ++ b :: a :: u').reverse = u'.reverse ++ a :: b :: u.reverse := fun a b => by simp
  simp only [e]
  exact quantumForm_crossing q r _ _ i j

/-- **The crossing on the volume form (W2)**: for a faithful linear `F`, every crossing of neighbours multiplies the
quotient onto the top exterior power by `-(r q⁻¹)`. -/
theorem crossing_topProj [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] [F.Faithful]
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (S : VolumeForm Y) (n : F.obj S.topPower)
    (hf : ∀ l : List (Fin k), l.length = S.index + 1 + 1 →
      (F.map S.topProj).hom (wordVec F x _ l) = quantumForm (fun _ _ => q) l.reverse • n) :
    ∀ g ∈ crossings Y (S.index + 1), g ≫ S.topProj = (-(r * (q⁻¹ : Rˣ)) : R) • S.topProj := fun g hg =>
  F.map_injective (by
    rw [F.map_comp, F.map_smul]
    exact ModuleCat.hom_ext (crossings_volume F x hB (F.map S.topProj).hom n hf hg))

end MathlibExt.Noether
