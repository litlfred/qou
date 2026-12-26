import QOU.StandardModel.NeutralChargeExtension

set_option autoImplicit false

/-!
# Volume forms on labelled strands, and charges that differ between generations

Bean `qou-8are`. `NeutralChargeExtension` gives a flavoured quantum observable universe an extra
label. There the strands had label `0`. Here the strands `V` and `W` carry labels `v` and `w`, and the
right-handed neutrino is the unit object with label `c₀`, as for any charge that the Yukawa couplings
and the `SU(2)` anomaly vertex conserve (`conserved_iff`).

## Volume forms

1. `V` keeps its own volume form exactly when `2v = 0`, and `W` keeps its own exactly when `3w = 0`
   (`volumeV_survives_iff`, `volumeW_survives_iff`). With integer labels both must be `0`, so strands
   that carry hypercharge do not have the two volume forms separately.
2. The joint volume form survives exactly when `2v + 3w = 0` (`joint_survives_iff`). With integer
   labels that says `(v, w) = k (3, −2)`, a multiple of hypercharge (`joint_integer_iff`).
3. **The neutrino pair couples to the unit exactly when the joint volume form survives**
   (`pair_iff_joint`). So the Majorana premise is the statement that the joint volume form of N34
   holds for the strands with the labels that they carry. The labels of `B − L` break that form.

## Generations

4. If the nonzero Yukawa entries connect all generations, a conserved charge is the same on each of
   them (`family_universal`), and one neutral determinant makes every neutrino pair neutral
   (`all_pairs_neutral`).
5. Without lepton mixing this fails: `L_e − L_μ` is conserved by diagonal lepton textures, and it
   forbids some neutrino pairs (`eMinusMu_conserved`).

"Allowed" does not mean "nonzero": no coefficient and no scale follows. That the joint form is to be
read on labelled strands is a reading of N34 and is not proved. No measured value enters.
-/

namespace QOU.LabelledStrands

open CategoryTheory MonoidalCategory QOU.NeutralCharge
open QOU.StandardModel.MajoranaPairDeterminant

universe u v

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst QuantumUniverse.braidedInst
  QuantumUniverse.balancedInst QuantumUniverse.fibreMonoidal QuantumUniverse.fibreFaithful
  QuantumUniverse.fibreAdditive QuantumUniverse.fibreLinear QuantumObservableUniverse.rigidInst

/-! ## Volume forms on labelled strands -/

section Volume

variable {R : Type*} [CommRing R] (F : FlavouredQuantumObservableUniverse.{u, v} R)
  {M : Type} [AddCommGroup M]

/-- The strand `V` with label `v`. -/
def strandV (v : M) : Graded F.C M := ⟨F.fundamentalObj, v⟩

/-- The colour strand `W` with label `w`. -/
def strandW (w : M) : Graded F.C M := ⟨F.flavourObj, w⟩

/-- A morphism to the unit survives the labels exactly when the source has label `0`. -/
theorem toUnit_iff {X : Graded F.C M} (f : X.obj ⟶ 𝟙_ F.C) (hf : f ≠ 0) :
    (∃ g : X ⟶ 𝟙_ (Graded F.C M), g ≠ 0) ↔ X.deg = 0 := by
  constructor
  · rintro ⟨g, hg⟩
    exact (labelCharge F.C M).eq_zero (a := X.deg) (X := X) rfl g hg
  · exact fun h => coupling_survives (X := X) f hf h

/-- The volume form of `V`, as a morphism from `V ⊗ V`, is not zero. -/
theorem volumeV_ne_zero (h1 : 𝟙 (𝟙_ F.C) ≠ 0) : F.exteriorSquareProj ≫ F.volumeIso.hom ≠ 0 := by
  haveI := F.exteriorSquare_epi
  intro h0
  haveI : Epi (F.exteriorSquareProj ≫ F.volumeIso.hom) := epi_comp _ _
  exact h1 ((cancel_epi (F.exteriorSquareProj ≫ F.volumeIso.hom)).1 (by simp [h0]))

/-- The volume form of `W`, as a morphism from `(W ⊗ W) ⊗ W`, is not zero. -/
theorem volumeW_ne_zero (h1 : 𝟙 (𝟙_ F.C) ≠ 0) :
    F.exteriorCubeProj ≫ F.flavourVolumeIso.hom ≠ 0 := by
  haveI := F.epi_flavourProj_comp_volume
  intro h0
  exact h1 ((cancel_epi (F.exteriorCubeProj ≫ F.flavourVolumeIso.hom)).1 (by simp [h0]))

/-- The joint volume form `(V ⊗ V) ⊗ ((W ⊗ W) ⊗ W) ⟶ 𝟙`: the product of the two. -/
def jointVolume : (F.fundamentalObj ⊗ F.fundamentalObj) ⊗
    ((F.flavourObj ⊗ F.flavourObj) ⊗ F.flavourObj) ⟶ 𝟙_ F.C :=
  (F.exteriorSquareProj ≫ F.volumeIso.hom) ▷ _ ≫ (λ_ _).hom ≫
    (F.exteriorCubeProj ≫ F.flavourVolumeIso.hom)

/-- **`V` keeps its own volume form exactly when `2v = 0`.** -/
theorem volumeV_survives_iff (h1 : 𝟙 (𝟙_ F.C) ≠ 0) (v : M) :
    (∃ g : strandV F v ⊗ strandV F v ⟶ 𝟙_ (Graded F.C M), g ≠ 0) ↔ (2 : ℤ) • v = 0 := by
  rw [toUnit_iff F (X := strandV F v ⊗ strandV F v) _ (volumeV_ne_zero F h1), two_zsmul]; rfl

/-- **`W` keeps its own volume form exactly when `3w = 0`.** -/
theorem volumeW_survives_iff (h1 : 𝟙 (𝟙_ F.C) ≠ 0) (w : M) :
    (∃ g : (strandW F w ⊗ strandW F w) ⊗ strandW F w ⟶ 𝟙_ (Graded F.C M), g ≠ 0) ↔
      (3 : ℤ) • w = 0 := by
  rw [toUnit_iff F (X := (strandW F w ⊗ strandW F w) ⊗ strandW F w) _ (volumeW_ne_zero F h1)]
  have : ((strandW F w ⊗ strandW F w) ⊗ strandW F w).deg = (3 : ℤ) • w := by
    change w + w + w = _; module
  rw [this]

/-- **The joint volume form survives exactly when the determinant label `2v + 3w` is `0`.** -/
theorem joint_survives_iff (hj : jointVolume F ≠ 0) (v w : M) :
    (∃ g : (strandV F v ⊗ strandV F v) ⊗ ((strandW F w ⊗ strandW F w) ⊗ strandW F w) ⟶
      𝟙_ (Graded F.C M), g ≠ 0) ↔ det v w = 0 := by
  rw [toUnit_iff F
    (X := (strandV F v ⊗ strandV F v) ⊗ ((strandW F w ⊗ strandW F w) ⊗ strandW F w)) _ hj]
  have : ((strandV F v ⊗ strandV F v) ⊗ ((strandW F w ⊗ strandW F w) ⊗ strandW F w)).deg
      = det v w := by
    change v + v + (w + w + w) = _; rw [det]; module
  rw [this]

theorem jointVolume_ne_zero (h1 : 𝟙 (𝟙_ F.C) ≠ 0) : jointVolume F ≠ 0 := by
  haveI := F.exteriorSquare_epi
  haveI hV : Epi (F.exteriorSquareProj ≫ F.volumeIso.hom) := epi_comp _ _
  haveI hW : Epi (F.exteriorCubeProj ≫ F.flavourVolumeIso.hom) := F.epi_flavourProj_comp_volume
  let Y : F.C := (F.flavourObj ⊗ F.flavourObj) ⊗ F.flavourObj
  haveI : (tensorRight Y).PreservesEpimorphisms :=
    Functor.preservesEpimorphisms_of_adjunction (tensorRightAdjunction Y Yᘁ)
  haveI hVY : Epi ((F.exteriorSquareProj ≫ F.volumeIso.hom) ▷ Y) :=
    inferInstanceAs (Epi ((tensorRight Y).map (F.exteriorSquareProj ≫ F.volumeIso.hom)))
  haveI : Epi (jointVolume F) := epi_comp _ _
  intro h0
  exact h1 ((cancel_epi (jointVolume F)).1 (by simp [h0]))

/-- **Integer labels.** -/
theorem joint_integer_iff (v w : ℤ) : det v w = 0 ↔ ∃ k : ℤ, v = 3 * k ∧ w = -2 * k := by
  simp only [det, smul_eq_mul]
  constructor
  · intro h; exact ⟨v + w, by omega, by omega⟩
  · rintro ⟨k, rfl, rfl⟩; ring

/-- **The neutrino pair and the joint volume form stand or fall together.** -/
theorem pair_iff_joint (h1 : 𝟙 (𝟙_ F.C) ≠ 0) {c₀ v w : M} (hc : Conserved (strandGen c₀ v w)) :
    (∃ f : line F.C c₀ ⊗ line F.C c₀ ⟶ 𝟙_ (Graded F.C M), f ≠ 0) ↔
    (∃ g : (strandV F v ⊗ strandV F v) ⊗ ((strandW F w ⊗ strandW F w) ⊗ strandW F w) ⟶
      𝟙_ (Graded F.C M), g ≠ 0) := by
  rw [line_pair_iff h1, joint_survives_iff F (jointVolume_ne_zero F h1)]
  obtain ⟨a, b, c, hd, he⟩ := (conserved_iff _).1 hc
  obtain ⟨rfl, rfl, rfl⟩ := strandGen_injective he
  exact majorana_iff_det hd

end Volume

/-! ## Charges that differ between generations -/

section Families

variable {A : Type*} [AddCommGroup A] {ι : Type*}

/-- Yukawa textures: which entries of the four matrices are not zero. Rows are the doublets. -/
structure Texture (ι : Type*) where
  up : ι → ι → Prop
  down : ι → ι → Prop
  electron : ι → ι → Prop
  neutrino : ι → ι → Prop

/-- A charge on every generation, with one Higgs charge `h`, conserved by the nonzero entries. -/
structure FamilyConserved (T : Texture ι) (g : ι → Gen A) (h : A) : Prop where
  higgs : ∀ i, (g i).h = h
  up : ∀ i j, T.up i j → (g i).q + (g j).u + h = 0
  down : ∀ i j, T.down i j → (g i).q + (g j).d - h = 0
  electron : ∀ i j, T.electron i j → (g i).l + (g j).e - h = 0
  neutrino : ∀ i j, T.neutrino i j → (g i).l + (g j).n + h = 0

/-- Two quark doublets are linked when they couple to a common singlet. -/
def Texture.quarkLink (T : Texture ι) (i j : ι) : Prop :=
  ∃ k, (T.up i k ∧ T.up j k) ∨ (T.down i k ∧ T.down j k)

/-- Two lepton doublets are linked when they couple to a common singlet. -/
def Texture.leptonLink (T : Texture ι) (i j : ι) : Prop :=
  ∃ k, (T.electron i k ∧ T.electron j k) ∨ (T.neutrino i k ∧ T.neutrino j k)

/-- The textures mix all generations: links connect all doublets, and every singlet couples. -/
structure Texture.Mixing (T : Texture ι) : Prop where
  quark : ∀ i j, Relation.EqvGen T.quarkLink i j
  lepton : ∀ i j, Relation.EqvGen T.leptonLink i j
  up : ∀ k, ∃ i, T.up i k
  down : ∀ k, ∃ i, T.down i k
  electron : ∀ k, ∃ i, T.electron i k
  neutrino : ∀ k, ∃ i, T.neutrino i k

omit [AddCommGroup A] in
/-- A function constant along `r` is constant along the equivalence that `r` generates. -/
theorem eq_of_eqvGen {r : ι → ι → Prop} {f : ι → A} (h : ∀ i j, r i j → f i = f j) {i j : ι}
    (hij : Relation.EqvGen r i j) : f i = f j := by
  induction hij with
  | rel _ _ h' => exact h _ _ h'
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- **With mixing, a conserved charge is the same on every generation.** -/
theorem family_universal {T : Texture ι} (hT : T.Mixing) {g : ι → Gen A} {h : A}
    (hg : FamilyConserved T g h) (i j : ι) : g i = g j := by
  have cancel : ∀ {a b c d : A}, a + c + d = 0 → b + c + d = 0 → a = b := fun h1 h2 =>
    add_right_cancel (add_right_cancel (h1.trans h2.symm))
  have cancel' : ∀ {a b c d : A}, c + a + d = 0 → c + b + d = 0 → a = b := fun h1 h2 =>
    add_left_cancel (add_right_cancel (h1.trans h2.symm))
  have hq : ∀ i j, (g i).q = (g j).q := fun i j => eq_of_eqvGen (f := fun i => (g i).q)
    (fun a b ⟨k, hk⟩ => by
      rcases hk with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact cancel (hg.up a k h1) (hg.up b k h2)
      · have e1 := hg.down a k h1; have e2 := hg.down b k h2
        rw [sub_eq_add_neg] at e1 e2; exact cancel e1 e2) (hT.quark i j)
  have hl : ∀ i j, (g i).l = (g j).l := fun i j => eq_of_eqvGen (f := fun i => (g i).l)
    (fun a b ⟨k, hk⟩ => by
      rcases hk with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have e1 := hg.electron a k h1; have e2 := hg.electron b k h2
        rw [sub_eq_add_neg] at e1 e2; exact cancel e1 e2
      · exact cancel (hg.neutrino a k h1) (hg.neutrino b k h2)) (hT.lepton i j)
  obtain ⟨a, ha⟩ := hT.up i; obtain ⟨b, hb⟩ := hT.up j
  obtain ⟨a', ha'⟩ := hT.down i; obtain ⟨b', hb'⟩ := hT.down j
  obtain ⟨a₂, ha₂⟩ := hT.electron i; obtain ⟨b₂, hb₂⟩ := hT.electron j
  obtain ⟨a₃, ha₃⟩ := hT.neutrino i; obtain ⟨b₃, hb₃⟩ := hT.neutrino j
  ext
  · exact hq i j
  · have e1 := hg.up a i ha; rw [hq a b] at e1; exact cancel' e1 (hg.up b j hb)
  · have e1 := hg.down a' i ha'; have e2 := hg.down b' j hb'
    rw [hq a' b', sub_eq_add_neg] at e1; rw [sub_eq_add_neg] at e2; exact cancel' e1 e2
  · exact hl i j
  · have e1 := hg.electron a₂ i ha₂; have e2 := hg.electron b₂ j hb₂
    rw [hl a₂ b₂, sub_eq_add_neg] at e1; rw [sub_eq_add_neg] at e2; exact cancel' e1 e2
  · have e1 := hg.neutrino a₃ i ha₃; rw [hl a₃ b₃] at e1; exact cancel' e1 (hg.neutrino b₃ j hb₃)
  · rw [hg.higgs i, hg.higgs j]

/-- **With mixing and one neutral determinant, every neutrino pair is neutral.** The `SU(2)` anomaly
vertex involves all generations, so it gives `3 q + l = 0` only up to the number of generations. -/
theorem all_pairs_neutral {T : Texture ι} (hT : T.Mixing) {g : ι → Gen A} {h : A}
    (hg : FamilyConserved T g h) {c₀ v w : A} (i₀ : ι) (hs : g i₀ = strandGen c₀ v w)
    (hc : (2 : ℤ) • c₀ + det v w = 0) (hd : det v w = 0) (i j : ι) : (g i).n + (g j).n = 0 := by
  rw [family_universal hT hg i i₀, family_universal hT hg j i₀, hs, ← two_zsmul]
  exact (majorana_iff_det hc).2 hd

/-- Textures with no zero entry mix, so the hypothesis of `family_universal` can be met. -/
theorem mixing_of_full : (⟨fun _ _ => True, fun _ _ => True, fun _ _ => True, fun _ _ => True⟩ :
    Texture (Fin 3)).Mixing :=
  ⟨fun _ _ => .rel _ _ ⟨0, .inl ⟨trivial, trivial⟩⟩, fun _ _ => .rel _ _ ⟨0, .inl ⟨trivial, trivial⟩⟩,
    fun _ => ⟨0, trivial⟩, fun _ => ⟨0, trivial⟩, fun _ => ⟨0, trivial⟩, fun _ => ⟨0, trivial⟩⟩

/-- The charge `L_e − L_μ` on three generations. -/
def eMinusMu (i : Fin 3) : Gen ℤ :=
  let s : ℤ := if i = 0 then 1 else if i = 1 then -1 else 0
  ⟨0, 0, 0, s, -s, -s, 0⟩

/-- **Without lepton mixing the charge may differ.** With diagonal lepton textures, `L_e − L_μ` is
conserved, forbids the pair of the first neutrino with itself, and allows its pair with the second. -/
theorem eMinusMu_conserved (up down : Fin 3 → Fin 3 → Prop) :
    FamilyConserved ⟨up, down, Eq, Eq⟩ eMinusMu 0 ∧
      (eMinusMu 0).n + (eMinusMu 0).n ≠ 0 ∧ (eMinusMu 0).n + (eMinusMu 1).n = 0 := by
  refine ⟨⟨fun _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl, ?_, ?_⟩, by decide, by decide⟩
  · rintro i _ rfl; simp [eMinusMu]
  · rintro i _ rfl; simp [eMinusMu]

end Families

end QOU.LabelledStrands
