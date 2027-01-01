import MathlibExt.NoetherAxioms

/-!
# A fundamental strand of a full subcategory

`G : B ⥤ C` is a monoidal functor between linear monoidal categories with crossings and time, and `F` is a fibre functor
on `C`. If `G` is full, faithful and linear, and keeps the crossing and the time of `Y`, then a fundamental strand `Y` of `B`
with the fibre functor `G ⋙ F` is a fundamental strand `G Y` of `C` (`FundamentalStrand.transport`): each of the axioms
N0, N1, N2, W2 and W3 is carried along `G`.

* `powIso`: `G (Y^{⊗(m+1)})` is `(G Y)^{⊗(m+1)}`.
* `VolumeForm.transport`: the volume form of `G Y`.
* `noetherAxioms_transport`, `hiddenFree_transport`, `antisymmetric_transport`: N0 and N2, N1, W2.
-/

set_option autoImplicit false

universe w v u v₀ u₀

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint Module Functor.LaxMonoidal Functor.OplaxMonoidal
open Functor.Monoidal RegularRank

variable {B : Type u₀} [Category.{v₀} B] [MonoidalCategory B] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (G : B ⥤ C) [G.Monoidal]

section Zigzag

variable {X Y : B}

/-- A state, carried along `G`. -/
def mapState (c : 𝟙_ B ⟶ X ⊗ Y) : 𝟙_ C ⟶ G.obj X ⊗ G.obj Y := ε G ≫ G.map c ≫ δ G X Y

/-- A closing map, carried along `G`. -/
def mapClosing (e : Y ⊗ X ⟶ 𝟙_ B) : G.obj Y ⊗ G.obj X ⟶ 𝟙_ C := μ G Y X ≫ G.map e ≫ η G

theorem map_zigzag_left (c : 𝟙_ B ⟶ X ⊗ Y) (e : Y ⊗ X ⟶ 𝟙_ B) :
    (λ_ (G.obj X)).inv ≫ mapState G c ▷ G.obj X ≫ (α_ _ _ _).hom ≫ G.obj X ◁ mapClosing G e ≫ (ρ_ (G.obj X)).hom =
      G.map ((λ_ X).inv ≫ c ▷ X ≫ (α_ X Y X).hom ≫ X ◁ e ≫ (ρ_ X).hom) := by
  simp [mapState, mapClosing]

theorem map_zigzag_right (c : 𝟙_ B ⟶ X ⊗ Y) (e : Y ⊗ X ⟶ 𝟙_ B) :
    (ρ_ (G.obj Y)).inv ≫ G.obj Y ◁ mapState G c ≫ (α_ _ _ _).inv ≫ mapClosing G e ▷ G.obj Y ≫ (λ_ (G.obj Y)).hom =
      G.map ((ρ_ Y).inv ≫ Y ◁ c ≫ (α_ Y X Y).inv ≫ e ▷ Y ≫ (λ_ Y).hom) := by
  simp [mapState, mapClosing]

/-- **Snake identities are carried along `G`.** -/
theorem snakes_map {e : Y ⊗ Y ⟶ 𝟙_ B} {c : 𝟙_ B ⟶ Y ⊗ Y} (h : Snakes e c) :
    Snakes (Y := G.obj Y) (mapClosing G e) (mapState G c) :=
  ⟨(map_zigzag_left G c e).trans ((congrArg G.map h.1).trans (G.map_id Y)),
    (map_zigzag_right G c e).trans ((congrArg G.map h.2).trans (G.map_id Y))⟩

/-- If `G` is full and faithful, every pairing of `G Y` with itself comes from one of `Y`. -/
theorem snakes_preimage [G.Full] [G.Faithful] {e : G.obj Y ⊗ G.obj Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ G.obj Y ⊗ G.obj Y}
    (h : Snakes e c) : ∃ (e' : Y ⊗ Y ⟶ 𝟙_ B) (c' : 𝟙_ B ⟶ Y ⊗ Y), Snakes e' c' ∧ mapClosing G e' = e ∧
      mapState G c' = c := by
  obtain ⟨e', he⟩ := G.map_surjective (δ G Y Y ≫ e ≫ ε G)
  obtain ⟨c', hc⟩ := G.map_surjective (η G ≫ c ≫ μ G Y Y)
  have h1 : mapClosing G e' = e := by simp [mapClosing, he]
  have h2 : mapState G c' = c := by simp [mapState, hc]
  refine ⟨e', c', ⟨G.map_injective ?_, G.map_injective ?_⟩, h1, h2⟩
  · rw [← map_zigzag_left, h1, h2, h.1, G.map_id]
  · rw [← map_zigzag_right, h1, h2, h.2, G.map_id]

/-- **A dual of `X` is carried to a dual of `G X`.** -/
@[reducible] def mapPairing (X Y : B) [ExactPairing X Y] : ExactPairing (G.obj X) (G.obj Y) where
  coevaluation' := mapState G (η_ X Y)
  evaluation' := mapClosing G (ε_ X Y)
  coevaluation_evaluation' := by
    have h := map_zigzag_right G (η_ X Y) (ε_ X Y)
    rw [ExactPairing.coevaluation_evaluation_assoc] at h
    simp only [Iso.inv_hom_id_assoc, Iso.inv_hom_id, G.map_id] at h
    rw [← cancel_epi (ρ_ (G.obj Y)).inv, ← cancel_mono (λ_ (G.obj Y)).hom]
    simpa using h
  evaluation_coevaluation' := by
    have h := map_zigzag_left G (η_ X Y) (ε_ X Y)
    rw [ExactPairing.evaluation_coevaluation_assoc] at h
    simp only [Iso.inv_hom_id_assoc, Iso.inv_hom_id, G.map_id] at h
    rw [← cancel_epi (λ_ (G.obj X)).inv, ← cancel_mono (ρ_ (G.obj X)).hom]
    simpa using h

end Zigzag

/-! ### N1 -/

/-- **N1 is carried along `G`.** -/
theorem hiddenFree_transport [Preadditive B] [Preadditive C] [G.Additive] [G.Full] [G.Faithful] {Y : B}
    (h : HiddenFree Y) : HiddenFree (G.obj Y) := by
  obtain ⟨D, p, h1, h2⟩ := h
  refine ⟨G.obj D, mapPairing G D Y, fun s hs => ?_, fun hm => h2 ?_⟩
  · obtain ⟨s', hs'⟩ := G.map_surjective (η G ≫ s ≫ μ G Y D)
    have e1 : s = mapState G s' := by simp [mapState, hs']
    have hs : s ≫ mapClosing G (ε_ D Y) = 0 := hs
    have e2 : s' ≫ ε_ D Y = 0 := G.map_injective (by
      rw [e1] at hs
      have h3 : ε G ≫ G.map (s' ≫ ε_ D Y) ≫ η G = 0 := by simpa [mapState, mapClosing] using hs
      have h4 := congrArg (fun z => η G ≫ z ≫ ε G) h3
      simpa using h4)
    rw [e1, h1 s' e2]
    simp [mapState]
  · have h3 : G.map (ε_ D Y) = δ G Y D ≫ mapClosing G (ε_ D Y) ≫ ε G := by simp [mapClosing]
    have hm : Mono (mapClosing G (ε_ D Y)) := hm
    have : Mono (G.map (ε_ D Y)) := h3 ▸ inferInstance
    exact G.mono_of_mono_map this

/-! ### The volume form -/

/-- `G (Y^{⊗(m+1)})` is `(G Y)^{⊗(m+1)}`. -/
def powIso (Y : B) : ∀ m, G.obj (pow Y m) ≅ pow (G.obj Y) m
  | 0 => Iso.refl _
  | m + 1 => (μIso G (pow Y m) Y).symm ≪≫ whiskerRightIso (powIso Y m) (G.obj Y)

theorem powIso_succ_hom (Y : B) (m : ℕ) :
    (powIso G Y (m + 1)).hom = δ G (pow Y m) Y ≫ (powIso G Y m).hom ▷ G.obj Y := rfl

theorem powIso_one_hom (Y : B) : (powIso G Y 1).hom = δ G Y Y :=
  (powIso_succ_hom G Y 0).trans ((congrArg (δ G Y Y ≫ ·) (id_whiskerRight _ _)).trans (Category.comp_id _))

theorem powIso_one_inv (Y : B) : (powIso G Y 1).inv = μ G Y Y :=
  (congrArg (· ≫ μ G Y Y) (id_whiskerRight _ _)).trans (Category.id_comp _)

theorem mapClosing_comp {Y T : B} (π : Y ⊗ Y ⟶ T) (v : T ≅ 𝟙_ B) :
    mapClosing G (π ≫ v.hom) = (μ G Y Y ≫ G.map π) ≫ (G.mapIso v ≪≫ (εIso G).symm).hom := by
  simp [mapClosing]

/-- **The volume form of `G Y`.** -/
def _root_.MathlibExt.VolumeForm.transport {Y : B} (S : VolumeForm Y) (hS : Epi (G.map S.topProj)) :
    VolumeForm (G.obj Y) where
  index := S.index
  topPower := G.obj S.topPower
  topProj := (powIso G Y (S.index + 1)).inv ≫ G.map S.topProj
  topProj_epi := inferInstance
  volumeIso := G.mapIso S.volumeIso ≪≫ (εIso G).symm
  coform := ε G ≫ G.map S.coform ≫ (powIso G Y (S.index + 1)).hom
  snakes := by
    obtain ⟨i, L, π, hπ, v, c, hs⟩ := S
    cases i with
    | succ i => trivial
    | zero =>
      refine (congrArg₂ (Snakes (Y := G.obj Y)) ?_ ?_).mp (snakes_map G hs)
      · exact (mapClosing_comp G π v).trans
          (congrArg (fun z => (z ≫ G.map π) ≫ (G.mapIso v ≪≫ (εIso G).symm).hom) (powIso_one_inv G Y).symm)
      · exact congrArg (fun z => ε G ≫ G.map c ≫ z) (powIso_one_hom G Y).symm

/-! ### N0 and N2 -/

section Fibre

variable {R : Type w} [CommRing R] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

theorem map_step {P Y : B} {P' : C} (p : G.obj P ⟶ P') : F.map (δ G P Y ≫ p ▷ G.obj Y) ≫ δ F P' (G.obj Y) =
    δ (G ⋙ F) P Y ≫ F.map p ▷ F.obj (G.obj Y) := by
  rw [F.map_comp, Category.assoc, Functor.OplaxMonoidal.comp_δ, Category.assoc, δ_natural_left]

/-- The coefficients for `G ⋙ F` and for `F` are the same. -/
theorem coeffRev_powIso {κ : Type w} [CommRing κ] [Algebra R κ] {X : Type*} (Y : B)
    (φ : X → (F.obj (G.obj Y) →ₗ[R] κ)) : ∀ (m : ℕ) (w : List X) (z : (G ⋙ F).obj (pow Y m)),
      coeffRev F (G.obj Y) φ m w ((F.map (powIso G Y m).hom).hom z) = coeffRev (G ⋙ F) Y φ m w z
  | 0, [], _ => rfl
  | 0, [_], z => congrArg (φ _) (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (F.map_id (G.obj Y))) z)
  | 0, _ :: _ :: _, _ => rfl
  | _ + 1, [], _ => rfl
  | m + 1, a :: w, z => by
    have h := map_step G F (Y := Y) (powIso G Y m).hom
    have h1 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h) z
    have key : ∀ t : F.obj (G.obj (pow Y m)) ⊗[R] F.obj (G.obj Y),
        TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (coeffRev F (G.obj Y) φ m w) (φ a))
          (TensorProduct.map (F.map (powIso G Y m).hom).hom .id t) =
        TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (coeffRev (G ⋙ F) Y φ m w) (φ a)) t := fun t => by
      induction t with
      | add x y hx hy => simp only [map_add, hx, hy]
      | tmul x y => exact congrArg (· * φ a y) (coeffRev_powIso Y φ m w x)
    exact (congrArg (TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (coeffRev F (G.obj Y) φ m w) (φ a))) h1).trans (key _)

theorem transcribed_powIso {Y : B} {m : ℕ} (ω : 𝟙_ B ⟶ pow Y m) :
    transcribed F (G.obj Y) (ε G ≫ G.map ω ≫ (powIso G Y m).hom) =
      (F.map (powIso G Y m).hom).hom (transcribed (G ⋙ F) Y ω) := by
  have h : ε F ≫ F.map (ε G ≫ G.map ω ≫ (powIso G Y m).hom) =
      (ε (G ⋙ F) ≫ (G ⋙ F).map ω) ≫ F.map (powIso G Y m).hom := by
    simp [Functor.LaxMonoidal.comp_ε]
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h) (1 : R)

theorem coefficients_transport {Y : B} {κ : Type w} [CommRing κ] [Algebra R κ] {X : Type*}
    (b : Basis X κ (κ ⊗[R] F.obj (G.obj Y))) {m : ℕ} (ω : 𝟙_ B ⟶ pow Y m) :
    coefficients F (G.obj Y) b (ε G ≫ G.map ω ≫ (powIso G Y m).hom) = coefficients (G ⋙ F) Y b ω :=
  funext fun w => (congrArg (coeffRev F (G.obj Y) (coordinates F (G.obj Y) b) m w.reverse)
    (transcribed_powIso G F ω)).trans (coeffRev_powIso G F Y _ m w.reverse _)

/-- **N0 and N2 are carried along `G`.** -/
theorem noetherAxioms_transport [G.Full] [G.Faithful] {Y : B} {S : VolumeForm Y} (hS : Epi (G.map S.topProj))
    (h : NoetherAxioms (G ⋙ F) S) : NoetherAxioms F (S.transport G hS) := fun p => by
  obtain ⟨n, b, h⟩ := h p
  have e := coefficients_transport G F b S.coform
  refine ⟨n, b, ?_, fun e c hs => ?_, ?_⟩
  · exact (congrArg (fun f => (formChain f S.degree).Continuum) e).mpr h.continuum
  · obtain ⟨e', c', hs', -, rfl⟩ := snakes_preimage G hs
    have e2 : mapState G c' = ε G ≫ G.map c' ≫ (powIso G Y 1).hom :=
      congrArg (fun z => ε G ≫ G.map c' ≫ z) (powIso_one_hom G Y).symm
    have e3 := (congrArg (coefficients F (G.obj Y) (m := 1) b) e2).trans (coefficients_transport G F (m := 1) b c')
    exact (congrArg (fun f => (formChain f 2).Continuum) e3).mpr (h.continuum_pairing e' c' hs')
  · exact (congrArg (fun f => (formChain f S.degree).Exact S.degree) e).mpr h.exact

end Fibre

/-! ### W2 -/

section Crossing

variable [BraidedCategory B] [BraidedCategory C]

theorem crossing_step {Y P : B} {P' : C} (p : G.obj P ⟶ P')
    (hβ : G.map (β_ Y Y).hom = δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom ≫ μ G Y Y) :
    (δ G (P ⊗ Y) Y ≫ (δ G P Y ≫ p ▷ G.obj Y) ▷ G.obj Y) ≫
      (α_ P' (G.obj Y) (G.obj Y)).hom ≫ P' ◁ (β_ (G.obj Y) (G.obj Y)).hom ≫ (α_ P' (G.obj Y) (G.obj Y)).inv =
    G.map ((α_ P Y Y).hom ≫ P ◁ (β_ Y Y).hom ≫ (α_ P Y Y).inv) ≫
      δ G (P ⊗ Y) Y ≫ (δ G P Y ≫ p ▷ G.obj Y) ▷ G.obj Y := by
  have h1 : δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom = G.map (β_ Y Y).hom ≫ δ G Y Y := by simp [hβ]
  have h2 : G.map (α_ P Y Y).inv ≫ δ G (P ⊗ Y) Y ≫ δ G P Y ▷ G.obj Y =
      δ G P (Y ⊗ Y) ≫ G.obj P ◁ δ G Y Y ≫ (α_ _ _ _).inv := by
    rw [← cancel_epi (G.map (α_ P Y Y).hom), ← G.map_comp_assoc, Iso.hom_inv_id, G.map_id, Category.id_comp,
      ← Functor.OplaxMonoidal.associativity_assoc, Iso.hom_inv_id, Category.comp_id]
  calc _ = (δ G (P ⊗ Y) Y ≫ δ G P Y ▷ G.obj Y ≫ (α_ _ _ _).hom) ≫ G.obj P ◁ (β_ (G.obj Y) (G.obj Y)).hom ≫
        p ▷ (G.obj Y ⊗ G.obj Y) ≫ (α_ _ _ _).inv := by
        rw [comp_whiskerRight]
        simp only [Category.assoc, associator_naturality_left_assoc, whisker_exchange_assoc]
    _ = G.map (α_ P Y Y).hom ≫ δ G P (Y ⊗ Y) ≫ G.obj P ◁ (δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom) ≫
        p ▷ (G.obj Y ⊗ G.obj Y) ≫ (α_ _ _ _).inv := by
        rw [Functor.OplaxMonoidal.associativity]
        simp only [Category.assoc, MonoidalCategory.whiskerLeft_comp]
    _ = G.map (α_ P Y Y).hom ≫ G.map (P ◁ (β_ Y Y).hom) ≫ (δ G P (Y ⊗ Y) ≫ G.obj P ◁ δ G Y Y ≫ (α_ _ _ _).inv) ≫
        (p ▷ G.obj Y) ▷ G.obj Y := by
        rw [h1, MonoidalCategory.whiskerLeft_comp]
        simp only [Category.assoc, δ_natural_right_assoc, associator_inv_naturality_left]
    _ = _ := by
        rw [← h2, comp_whiskerRight]
        simp only [Category.assoc, G.map_comp]

omit [BraidedCategory B] [BraidedCategory C] in
theorem crossing_step_right {Y P : B} {P' : C} (p : G.obj P ⟶ P') (g : P' ⟶ P') (g' : P ⟶ P)
    (e : p ≫ g = G.map g' ≫ p) : (δ G P Y ≫ p ▷ G.obj Y) ≫ g ▷ G.obj Y = G.map (g' ▷ Y) ≫ δ G P Y ≫ p ▷ G.obj Y := by
  rw [Category.assoc, ← comp_whiskerRight, e, comp_whiskerRight, δ_natural_left_assoc]

/-- The crossings of `G Y` are those of `Y`. -/
theorem crossings_transport {Y : B} (hβ : G.map (β_ Y Y).hom = δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom ≫ μ G Y Y) :
    ∀ m, ∀ g ∈ crossings (G.obj Y) m, ∃ g' ∈ crossings Y m, (powIso G Y m).hom ≫ g = G.map g' ≫ (powIso G Y m).hom
  | 0, _, hg => nomatch hg
  | 1, g, hg => by
    obtain rfl := List.mem_singleton.1 hg
    refine ⟨_, List.mem_singleton.2 rfl, ?_⟩
    have h : δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom = G.map (β_ Y Y).hom ≫ δ G Y Y := by simp [hβ]
    exact (congrArg (· ≫ (β_ (G.obj Y) (G.obj Y)).hom) (powIso_one_hom G Y)).trans
      (h.trans (congrArg (G.map (β_ Y Y).hom ≫ ·) (powIso_one_hom G Y).symm))
  | m + 2, g, hg => by
    rcases List.mem_cons.1 hg with rfl | hg
    · refine ⟨_, List.mem_cons_self, ?_⟩
      exact crossing_step G (powIso G Y m).hom hβ
    · obtain ⟨g₀, hg₀, rfl⟩ := List.mem_map.1 hg
      obtain ⟨g', hg', e⟩ := crossings_transport hβ (m + 1) g₀ hg₀
      refine ⟨g' ▷ Y, List.mem_cons_of_mem _ (List.mem_map_of_mem hg'), ?_⟩
      exact crossing_step_right G (powIso G Y (m + 1)).hom g₀ g' e

variable [BalancedCategory B] [BalancedCategory C] {R : Type w} [CommRing R] [Preadditive B] [Linear R B] [Preadditive C]
  [Linear R C] [G.Additive] [G.Linear R]

omit [MonoidalCategory B] [MonoidalCategory C] [G.Monoidal] [BraidedCategory B] [BraidedCategory C] [BalancedCategory B]
  [BalancedCategory C] [G.Additive] in
theorem crossing_value {P T : B} {P' : C} (i : G.obj P ≅ P') (π : P ⟶ T) (g : P' ⟶ P') (g' : P ⟶ P)
    (e : i.hom ≫ g = G.map g' ≫ i.hom) {c : R} (h : g' ≫ π = c • π) :
    g ≫ i.inv ≫ G.map π = c • (i.inv ≫ G.map π) := by
  have e1 : g ≫ i.inv = i.inv ≫ G.map g' := by rw [Iso.comp_inv_eq, Category.assoc, ← e, Iso.inv_hom_id_assoc]
  rw [← Category.assoc, e1, Category.assoc, ← G.map_comp, h, G.map_smul, Linear.comp_smul]

/-- **W2 is carried along `G`.** -/
theorem antisymmetric_transport [G.Full] [G.Faithful] {Y : B}
    (hβ : G.map (β_ Y Y).hom = δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom ≫ μ G Y Y)
    (hθ : G.map (BalancedCategory.twist Y) = BalancedCategory.twist (G.obj Y))
    {S : VolumeForm Y} (hS : Epi (G.map S.topProj)) {s : Rˣ} {c : R} (h : Antisymmetric S s c) :
    Antisymmetric (S.transport G hS) s c where
  turn := by rw [← hθ, h.turn, G.map_smul, G.map_id]
  crossing g hg := by
    obtain ⟨g', hg', e⟩ := crossings_transport G hβ _ g hg
    exact crossing_value G (powIso G Y (S.index + 1)) S.topProj g g' e (h.crossing g' hg')
  normalised := h.normalised
  regular hi f hf := by
    obtain ⟨f', hf'⟩ := G.map_surjective (η G ≫ f ≫ ε G)
    have e1 : f = ε G ≫ G.map f' ≫ η G := by simp [hf']
    have e2 : G.map ((1 - c) • f') = 0 := by
      rw [G.map_smul, hf', ← Linear.comp_smul, ← Linear.smul_comp, hf, Limits.zero_comp, Limits.comp_zero]
    rw [e1, h.regular hi f' (G.map_injective (e2.trans (G.map_zero _ _).symm)), G.map_zero, Limits.zero_comp, Limits.comp_zero]

/-- **A fundamental strand of `B` is a fundamental strand of `C`**, for a full, faithful and linear monoidal functor `G`
that keeps the crossing and the time of `Y`. -/
def FundamentalStrand.transport [G.Full] [G.Faithful] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : B}
    (hβ : G.map (β_ Y Y).hom = δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom ≫ μ G Y Y)
    (hθ : G.map (BalancedCategory.twist Y) = BalancedCategory.twist (G.obj Y))
    (S : FundamentalStrand (𝟭 B) (G ⋙ F) Y) (hS : Epi (G.map S.form.topProj)) :
    FundamentalStrand (𝟭 C) F (G.obj Y) where
  form := S.form.transport G hS
  turn := S.turn
  crossing := S.crossing
  noether := noetherAxioms_transport G F hS S.noether
  hidden := hiddenFree_transport G S.hidden
  antisymmetric := antisymmetric_transport G hβ hθ hS S.antisymmetric
  chirality h := S.chirality (by
    have e : G.map ((β_ Y Y).hom ≫ (β_ Y Y).hom) =
        δ G Y Y ≫ ((β_ (G.obj Y) (G.obj Y)).hom ≫ (β_ (G.obj Y) (G.obj Y)).hom) ≫ μ G Y Y := by simp [hβ]
    have h : F.map ((β_ (G.obj Y) (G.obj Y)).hom ≫ (β_ (G.obj Y) (G.obj Y)).hom) = 𝟙 _ := h
    change F.map (G.map ((β_ Y Y).hom ≫ (β_ Y Y).hom)) = 𝟙 _
    rw [e, F.map_comp, F.map_comp, h]
    erw [Category.id_comp]
    rw [← F.map_comp, δ_μ, F.map_id])

end Crossing

end MathlibExt.Noether
