import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Idempotents.Basic
import Mathlib.CategoryTheory.Adjunction.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Linear categories in which every morphism has a generalised inverse

`Regular D` says that for every `f` there is `g` with `f ≫ g ≫ f = f`. This is the form of
semisimplicity that passes to modules over a separable algebra. For a `K`-linear category with
finite-dimensional morphism spaces in which idempotents split:

* `exists_isSum`: every object is a finite direct sum of objects without idempotents;
* `Regular.finrank_end`, `Regular.finrank_not_iso`: Schur's lemma for these objects;
* `Regular.finrank_symm`: `Hom(M, N)` and `Hom(N, M)` have the same dimension.
-/

set_option autoImplicit false

open CategoryTheory Module

namespace CategoryTheory.RegularLinear

universe v u

variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- `M` is the direct sum of the finite family `P`. -/
def IsSum (M : D) {α : Type} [Fintype α] (P : α → D) : Prop :=
  ∃ (i : ∀ a, P a ⟶ M) (p : ∀ a, M ⟶ P a), (∀ a, i a ≫ p a = 𝟙 _) ∧
    (∀ a b, a ≠ b → i a ≫ p b = 0) ∧ ∑ a, p a ≫ i a = 𝟙 M

/-- `M` is nonzero and has no idempotents but `0` and `1`. -/
def Indec (M : D) : Prop := 𝟙 M ≠ 0 ∧ ∀ e : M ⟶ M, e ≫ e = e → e = 0 ∨ e = 𝟙 M

/-- Every morphism has a generalised inverse. -/
def Regular (D : Type u) [Category.{v} D] : Prop :=
  ∀ ⦃X Y : D⦄ (f : X ⟶ Y), ∃ g : Y ⟶ X, f ≫ g ≫ f = f

/-- An additive functor preserves finite direct sums. -/
theorem IsSum.map {D' : Type*} [Category D'] [Preadditive D'] (T : D ⥤ D') [T.Additive] {M : D}
    {α : Type} [Fintype α] {P : α → D} (h : IsSum M P) : IsSum (T.obj M) fun a => T.obj (P a) := by
  obtain ⟨i, p, h1, h2, h3⟩ := h
  refine ⟨fun a => T.map (i a), fun a => T.map (p a), fun a => ?_, fun a b hab => ?_, ?_⟩
  · rw [← T.map_comp, h1, T.map_id]
  · rw [← T.map_comp, h2 a b hab, T.map_zero]
  · simp only [← T.map_comp]
    rw [← T.map_sum, h3, T.map_id]

/-- Between objects without idempotents every nonzero morphism is an isomorphism. -/
theorem Regular.isIso (hD : Regular D) {M N : D} (hM : Indec M) (hN : Indec N) {f : M ⟶ N}
    (hf : f ≠ 0) : IsIso f := by
  obtain ⟨g, hg⟩ := hD f
  have h1 : (f ≫ g) ≫ f ≫ g = f ≫ g := by
    calc (f ≫ g) ≫ f ≫ g = (f ≫ g ≫ f) ≫ g := by simp only [Category.assoc]
      _ = f ≫ g := by rw [hg]
  have h2 : (g ≫ f) ≫ g ≫ f = g ≫ f := by rw [Category.assoc, hg]
  refine ⟨g, ?_, ?_⟩
  · refine (hM.2 _ h1).resolve_left fun h0 => hf ?_
    rw [← hg, ← Category.assoc, h0, Limits.zero_comp]
  · refine (hN.2 _ h2).resolve_left fun h0 => hf ?_
    rw [← hg, h0, Limits.comp_zero]

section Ring

variable (K : Type*) [CommRing K] [Linear K D]

/-- Morphisms into a direct sum are families of morphisms into the summands. -/
theorem IsSum.finrank_to [Nontrivial K] [∀ X Y : D, Module.Free K (X ⟶ Y)]
    [∀ X Y : D, Module.Finite K (X ⟶ Y)] {M : D} {α : Type} [Fintype α] {P : α → D} (h : IsSum M P) (X : D) :
    finrank K (X ⟶ M) = ∑ a, finrank K (X ⟶ P a) := by
  obtain ⟨i, p, h1, h2, h3⟩ := h
  rw [← Module.finrank_pi_fintype]
  refine LinearEquiv.finrank_eq
    { toFun := fun f a => f ≫ p a
      invFun := fun g => ∑ a, g a ≫ i a
      map_add' := fun f g => by funext a; simp
      map_smul' := fun c f => by funext a; simp
      left_inv := fun f => ?_
      right_inv := fun g => ?_ }
  · simp only [Category.assoc]; rw [← Preadditive.comp_sum, h3, Category.comp_id]
  · funext b
    simp only [Preadditive.sum_comp, Category.assoc]
    rw [Finset.sum_eq_single b (fun a _ hab => by rw [h2 a b hab, Limits.comp_zero])
      (fun hb => absurd (Finset.mem_univ b) hb), h1, Category.comp_id]

/-- Morphisms out of a direct sum are families of morphisms out of the summands. -/
theorem IsSum.finrank_from [Nontrivial K] [∀ X Y : D, Module.Free K (X ⟶ Y)]
    [∀ X Y : D, Module.Finite K (X ⟶ Y)] {M : D} {α : Type} [Fintype α] {P : α → D} (h : IsSum M P) (X : D) :
    finrank K (M ⟶ X) = ∑ a, finrank K (P a ⟶ X) := by
  obtain ⟨i, p, h1, h2, h3⟩ := h
  rw [← Module.finrank_pi_fintype]
  refine LinearEquiv.finrank_eq
    { toFun := fun f a => i a ≫ f
      invFun := fun g => ∑ a, p a ≫ g a
      map_add' := fun f g => by funext a; simp
      map_smul' := fun c f => by funext a; simp
      left_inv := fun f => ?_
      right_inv := fun g => ?_ }
  · simp only [← Category.assoc]; rw [← Preadditive.sum_comp, h3, Category.id_comp]
  · funext b
    simp only [Preadditive.comp_sum, ← Category.assoc]
    rw [Finset.sum_eq_single b (fun a _ hab => by rw [h2 b a hab.symm, Limits.zero_comp])
      (fun hb => absurd (Finset.mem_univ b) hb), h1, Category.id_comp]

theorem finrank_congr_right {X Y Z : D} (e : Y ≅ Z) : finrank K (X ⟶ Y) = finrank K (X ⟶ Z) :=
  LinearEquiv.finrank_eq (Linear.homCongr K (Iso.refl X) e)

theorem finrank_congr_left {X Y Z : D} (e : X ≅ Y) : finrank K (X ⟶ Z) = finrank K (Y ⟶ Z) :=
  LinearEquiv.finrank_eq (Linear.homCongr K e (Iso.refl Z))

/-- The adjunction of a linear functor is linear. -/
theorem finrank_adj {T S : D ⥤ D} [S.Additive] [S.Linear K] (adj : T ⊣ S) (M N : D) :
    finrank K (T.obj M ⟶ N) = finrank K (M ⟶ S.obj N) := by
  refine LinearEquiv.finrank_eq
    { adj.homEquiv M N with
      map_add' := fun f g => ?_
      map_smul' := fun c f => ?_ }
  · simp [Adjunction.homEquiv_unit]
  · simp [Adjunction.homEquiv_unit]

end Ring

variable (K : Type*) [Field K] [Linear K D] [∀ X Y : D, FiniteDimensional K (X ⟶ Y)]

include K in
/-- Every object is a finite direct sum of objects without idempotents. -/
theorem exists_isSum [IsIdempotentComplete D] (M : D) :
    ∃ (α : Type) (_ : Fintype α) (P : α → D), IsSum M P ∧ ∀ a, Indec (P a) := by
  induction hn : finrank K (M ⟶ M) using Nat.strong_induction_on generalizing M with
  | h n ih =>
    by_cases h0 : 𝟙 M = 0
    · exact ⟨Empty, inferInstance, Empty.elim, ⟨fun a => a.elim, fun a => a.elim, fun a => a.elim,
        fun a => a.elim, by simp [h0]⟩, fun a => a.elim⟩
    by_cases hM : Indec M
    · exact ⟨Unit, inferInstance, fun _ => M, ⟨fun _ => 𝟙 M, fun _ => 𝟙 M, by simp, by simp,
        by simp⟩, fun _ => hM⟩
    obtain ⟨e, he, he0, he1⟩ : ∃ e : M ⟶ M, e ≫ e = e ∧ e ≠ 0 ∧ e ≠ 𝟙 M := by
      unfold Indec at hM; push_neg at hM; obtain ⟨e, h1, h2, h3⟩ := hM h0; exact ⟨e, h1, h2, h3⟩
    have he' : (𝟙 M - e) ≫ (𝟙 M - e) = 𝟙 M - e := by simp [he]
    obtain ⟨M₁, i₁, p₁, h1, h1'⟩ := IsIdempotentComplete.idempotents_split M e he
    obtain ⟨M₂, i₂, p₂, h2, h2'⟩ := IsIdempotentComplete.idempotents_split M _ he'
    have h12 : i₁ ≫ p₂ = 0 := by
      have : i₁ ≫ p₂ = i₁ ≫ (p₁ ≫ i₁) ≫ (p₂ ≫ i₂) ≫ p₂ := by
        simp only [Category.assoc, h2, Category.comp_id]; rw [← Category.assoc i₁, h1,
          Category.id_comp]
      rw [this, h1', h2']; simp [← Category.assoc e, he]
    have h21 : i₂ ≫ p₁ = 0 := by
      have : i₂ ≫ p₁ = i₂ ≫ (p₂ ≫ i₂) ≫ (p₁ ≫ i₁) ≫ p₁ := by
        simp only [Category.assoc, h1, Category.comp_id]; rw [← Category.assoc i₂, h2,
          Category.id_comp]
      rw [this, h1', h2']; simp [← Category.assoc e, he]
    have hs : IsSum M (fun b : Bool => cond b M₁ M₂) := by
      refine ⟨fun b => match b with | true => i₁ | false => i₂,
        fun b => match b with | true => p₁ | false => p₂, ?_, ?_, ?_⟩
      · rintro (_ | _) <;> assumption
      · rintro (_ | _) (_ | _) hab <;> first | exact absurd rfl hab | assumption
      · simp [h1', h2']
    have hd := hs.finrank_to K M
    have hd1 := hs.finrank_from K M₁
    have hd2 := hs.finrank_from K M₂
    simp only [Fintype.sum_bool, cond_true, cond_false] at hd hd1 hd2
    have pos : ∀ (X : D) (i : X ⟶ M) (p : M ⟶ X), i ≫ p = 𝟙 X → p ≫ i ≠ 0 →
        0 < finrank K (X ⟶ X) := by
      intro X i p hip hpi
      refine finrank_pos_iff_exists_ne_zero.mpr ⟨𝟙 X, fun hX => hpi ?_⟩
      rw [← Category.id_comp i, hX, Limits.zero_comp, Limits.comp_zero]
    have p1 := pos M₁ i₁ p₁ h1 (by rwa [h1'])
    have p2 := pos M₂ i₂ p₂ h2 (by rw [h2']; exact sub_ne_zero.mpr (Ne.symm he1))
    obtain ⟨α₁, _, P₁, ⟨j₁, q₁, a1, a2, a3⟩, b1⟩ := ih _ (by omega) M₁ rfl
    obtain ⟨α₂, _, P₂, ⟨j₂, q₂, c1, c2, c3⟩, b2⟩ := ih _ (by omega) M₂ rfl
    refine ⟨α₁ ⊕ α₂, inferInstance, Sum.elim P₁ P₂, ⟨fun a => match a with
        | .inl a => j₁ a ≫ i₁ | .inr a => j₂ a ≫ i₂, fun a => match a with
        | .inl a => p₁ ≫ q₁ a | .inr a => p₂ ≫ q₂ a, ?_, ?_, ?_⟩, ?_⟩
    · rintro (a | a)
      · change (j₁ a ≫ i₁) ≫ p₁ ≫ q₁ a = _
        rw [Category.assoc, ← Category.assoc i₁, h1, Category.id_comp, a1]; rfl
      · change (j₂ a ≫ i₂) ≫ p₂ ≫ q₂ a = _
        rw [Category.assoc, ← Category.assoc i₂, h2, Category.id_comp, c1]; rfl
    · rintro (a | a) (b | b) hab
      · change (j₁ a ≫ i₁) ≫ p₁ ≫ q₁ b = 0
        rw [Category.assoc, ← Category.assoc i₁, h1, Category.id_comp,
          a2 a b fun h => hab (congrArg _ h)]
      · change (j₁ a ≫ i₁) ≫ p₂ ≫ q₂ b = 0
        rw [Category.assoc, ← Category.assoc i₁, h12, Limits.zero_comp, Limits.comp_zero]
      · change (j₂ a ≫ i₂) ≫ p₁ ≫ q₁ b = 0
        rw [Category.assoc, ← Category.assoc i₂, h21, Limits.zero_comp, Limits.comp_zero]
      · change (j₂ a ≫ i₂) ≫ p₂ ≫ q₂ b = 0
        rw [Category.assoc, ← Category.assoc i₂, h2, Category.id_comp,
          c2 a b fun h => hab (congrArg _ h)]
    · rw [Fintype.sum_sum_type]
      change ∑ a, (p₁ ≫ q₁ a) ≫ j₁ a ≫ i₁ + ∑ a, (p₂ ≫ q₂ a) ≫ j₂ a ≫ i₂ = 𝟙 M
      have r1 : ∑ a, (p₁ ≫ q₁ a) ≫ j₁ a ≫ i₁ = p₁ ≫ (∑ a, q₁ a ≫ j₁ a) ≫ i₁ := by
        simp [Preadditive.sum_comp, Preadditive.comp_sum]
      have r2 : ∑ a, (p₂ ≫ q₂ a) ≫ j₂ a ≫ i₂ = p₂ ≫ (∑ a, q₂ a ≫ j₂ a) ≫ i₂ := by
        simp [Preadditive.sum_comp, Preadditive.comp_sum]
      rw [r1, r2, a3, c3, Category.id_comp, Category.id_comp, h1', h2']; abel
    · rintro (a | a)
      · exact b1 a
      · exact b2 a

variable [IsAlgClosed K]

variable {K} in
/-- **Schur's lemma**: an object without idempotents has only scalar endomorphisms. -/
theorem Regular.finrank_end (hD : Regular D) {M : D} (hM : Indec M) :
    finrank K (M ⟶ M) = 1 :=
  finrank_endomorphism_eq_one K (fun f => ⟨fun hi hf => hM.1 (by
    obtain ⟨g, hg, -⟩ := hi.out
    rw [← hg, hf, Limits.zero_comp]), hD.isIso hM hM⟩)

variable {K} in
theorem Regular.finrank_iso (hD : Regular D) {M N : D} (hM : Indec M) (e : Nonempty (M ≅ N)) :
    finrank K (M ⟶ N) = 1 := by
  obtain ⟨e⟩ := e; rw [← finrank_congr_right K e]; exact hD.finrank_end hM

variable {K} in
omit [IsAlgClosed K] [∀ X Y : D, FiniteDimensional K (X ⟶ Y)] in
theorem Regular.finrank_not_iso (hD : Regular D) {M N : D} (hM : Indec M) (hN : Indec N)
    (e : ¬ Nonempty (M ≅ N)) : finrank K (M ⟶ N) = 0 := by
  have : Subsingleton (M ⟶ N) := subsingleton_of_forall_eq 0 fun f => by
    by_contra hf; have := hD.isIso hM hN hf; exact e ⟨asIso f⟩
  exact finrank_zero_of_subsingleton

/-- Morphism spaces in the two directions have the same dimension. -/
theorem Regular.finrank_symm [IsIdempotentComplete D] (hD : Regular D) (M N : D) :
    finrank K (M ⟶ N) = finrank K (N ⟶ M) := by
  obtain ⟨α, _, P, hP, iP⟩ := exists_isSum K M
  obtain ⟨β, _, Q, hQ, iQ⟩ := exists_isSum K N
  rw [hP.finrank_from K, hP.finrank_to K]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [hQ.finrank_from K, hQ.finrank_to K]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases h : Nonempty (P a ≅ Q b)
  · rw [hD.finrank_iso (iP a) h, hD.finrank_iso (iQ b) (h.map Iso.symm)]
  · rw [hD.finrank_not_iso (iP a) (iQ b) h,
      hD.finrank_not_iso (iQ b) (iP a) fun h' => h (h'.map Iso.symm)]

omit K [Field K] [Linear K D] [∀ X Y : D, FiniteDimensional K (X ⟶ Y)] [IsAlgClosed K]
  [Preadditive D] in
/-- Representatives of the isomorphism classes in a finite family. -/
theorem exists_reps (n : ℕ) (P : Fin n → D) : ∃ (m : ℕ) (r : Fin m → Fin n),
    (∀ i j, Nonempty (P (r i) ≅ P (r j)) → i = j) ∧ ∀ a, ∃ i, Nonempty (P a ≅ P (r i)) := by
  induction n with
  | zero => exact ⟨0, Fin.elim0, fun i => i.elim0, fun a => a.elim0⟩
  | succ n ih =>
    obtain ⟨m, r, h1, h2⟩ := ih fun a => P a.succ
    by_cases h : ∃ i, Nonempty (P 0 ≅ P (r i).succ)
    · refine ⟨m, fun i => (r i).succ, h1, fun a => ?_⟩
      induction a using Fin.cases with
      | zero => exact h
      | succ a => exact h2 a
    · refine ⟨m + 1, Fin.cons 0 fun i => (r i).succ, fun i j => ?_, fun a => ?_⟩
      · induction i using Fin.cases with
        | zero =>
          induction j using Fin.cases with
          | zero => intro _; rfl
          | succ j => intro e; exact absurd ⟨j, by simpa using e⟩ h
        | succ i =>
          induction j using Fin.cases with
          | zero => intro e; exact absurd ⟨i, by simpa using e.map Iso.symm⟩ h
          | succ j => intro e; exact congrArg _ (h1 i j (by simpa using e))
      · induction a using Fin.cases with
        | zero => exact ⟨0, ⟨Iso.refl _⟩⟩
        | succ a => obtain ⟨i, hi⟩ := h2 a; exact ⟨i.succ, by simpa using hi⟩

end CategoryTheory.RegularLinear
