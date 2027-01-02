import QOU.StandardModel.Particles.Words

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# `QOU.StandardModel.Particles.Composites` — quarks, mesons and the light nuclei

Quarks are not braid words. A quark is a strand of the Borromean braid `ℬ₃ = (σ₀σ₁⁻¹)³` carrying
two markers (owner ruling 2026-12-03): the strand weight `±1` (flavour within a generation)
and the crossing orientation (matter or antimatter). The generation index of a quark is the
generation of the lepton it descends from in dictionary Table 4. No braid datum in the corpus
carries it: the strange and down quarks have the same weight and differ only in that index
(`strange_down_differ_only_in_generation`).

A meson is a quark strand and an antiquark strand in the colour singlet (`def:categorical-meson`; the
state is `MesonPairState.state`), with the Hopf word `σ₀^{±2}` as its mass word; the word carries no flavour, so the pion and the kaon are the same word with different
strand data. A nucleus of `Z` protons and `N` neutrons is `Z + N` Borromean blocks on `3(Z + N)`
strands. The bond letters between blocks are not part of this construction: the γγ-selected bond
word per nucleus is open (owner card 2026-11-25, "decide after table"), so the word here is the
free (unbonded) nucleus word.

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §2.2.
-/

namespace QOU.StandardModel.Particles

open QOU.BraidKnot QOU.Knot.BraidClosure

/-! ## Quarks -/

/-- **Quark.** A strand of the Borromean braid `ℬ₃` with strand weight `±1`, a generation
index, and a matter marker (`true`: positive crossings, quark; `false`: antiquark). -/
structure Quark where
  /-- Twice the flavour weight of the strand in the module `F` (`def:nuclear-isospin`), the same
  for both handednesses. -/
  weight : ℤ
  weight_unit : weight = 1 ∨ weight = -1
  /-- Generation `0, 1, 2`, from the lepton descent of dictionary Table 4. -/
  generation : Fin 3
  /-- `true` for a quark, `false` for an antiquark. -/
  matter : Bool
  deriving DecidableEq

/-- The up quark: weight `+1`, generation 0. -/
def upQuark : Quark := ⟨1, Or.inl rfl, 0, true⟩
/-- The down quark: weight `−1`, generation 0. -/
def downQuark : Quark := ⟨-1, Or.inr rfl, 0, true⟩
/-- **Strange quark**: weight `−1`, generation 1 (descends from the generation-2 lepton). -/
def strangeQuark : Quark := ⟨-1, Or.inr rfl, 1, true⟩
/-- The charm quark: weight `+1`, generation 1. -/
def charmQuark : Quark := ⟨1, Or.inl rfl, 1, true⟩
/-- The bottom quark: weight `−1`, generation 2. -/
def bottomQuark : Quark := ⟨-1, Or.inr rfl, 2, true⟩
/-- The top quark: weight `+1`, generation 2 (owner card 2026-12-14, "Add all, statuses as
ruled"). The `T_{3,4}` row of dictionary Table 4 stays a force carrier; this declaration records
the quark's strand weight and generation only. -/
def topQuark : Quark := ⟨1, Or.inl rfl, 2, true⟩

/-- The antiquark: reversed crossings, same generation. The field `weight` keeps the weight of
the quark; the weight of the antiquark itself is its negative (`MesonPairState.chargeWeight`). -/
def Quark.anti (x : Quark) : Quark := { x with matter := !x.matter }

theorem Quark.anti_anti (x : Quark) : x.anti.anti = x := by
  cases x; simp [Quark.anti]

/-- The strange and down quarks have the same strand weight and the same crossing orientation;
they differ only in the generation index. -/
theorem strange_down_differ_only_in_generation :
    strangeQuark.weight = downQuark.weight ∧ strangeQuark.matter = downQuark.matter ∧
      strangeQuark ≠ downQuark := by
  decide

/-- A baryon: three quarks on the three strands of `ℬ₃`. -/
abbrev Baryon := Fin 3 → Quark

/-- The proton `ℬ₃(u, u, d)`. -/
def protonContent : Baryon := ![upQuark, upQuark, downQuark]
/-- The neutron `ℬ₃(u, d, d)`. -/
def neutronContent : Baryon := ![upQuark, downQuark, downQuark]

/-- The total strand weight `2I₃` of a baryon. -/
def Baryon.weight (b : Baryon) : ℤ := (b 0).weight + (b 1).weight + (b 2).weight

theorem protonContent_weight : protonContent.weight = 1 := by decide
theorem neutronContent_weight : neutronContent.weight = -1 := by decide

/-- The Borromean closure has three components: `ℬ₃` is a pure braid. -/
theorem components_borromean : components borromeanBraidWord3 = 3 := by
  have h : closurePerm borromeanBraidWord3 = 1 := by decide
  simp [components, h]

/-! ## Mesons -/

/-- **Meson.** The Hopf word `σ₀^{±2}` with a quark on one strand and an antiquark on the other.
`positive = true` is `σ₀²`, `false` is `σ₀⁻²`. -/
structure Meson where
  positive : Bool
  quark : Quark
  antiquark : Quark
  quark_matter : quark.matter = true
  antiquark_anti : antiquark.matter = false

/-- The word of a meson. -/
def Meson.word (m : Meson) : BraidWord 2 := torusWord2 2 m.positive

/-- **Pion** `π⁺ = u d̄` on `σ₀²`. -/
def pionPlus : Meson := ⟨true, upQuark, downQuark.anti, rfl, rfl⟩
/-- `π⁻ = d ū` on `σ₀⁻²`, the antiparticle of `π⁺`. -/
def pionMinus : Meson := ⟨false, downQuark, upQuark.anti, rfl, rfl⟩
/-- **Kaon** `K⁺ = u s̄` on `σ₀²`. -/
def kaonPlus : Meson := ⟨true, upQuark, strangeQuark.anti, rfl, rfl⟩
/-- `K⁻ = s ū` on `σ₀⁻²`. -/
def kaonMinus : Meson := ⟨false, strangeQuark, upQuark.anti, rfl, rfl⟩

theorem pionPlus_word : pionPlus.word = pionPlusWord := rfl
/-- The `π⁻` word is the mirror of the `π⁺` word. The antiparticle is the CP image, the mirror
word with dual strand weights (owner ruling 2026-12-07); `Quark.anti` marks the dual weight. -/
theorem pionMinus_word : pionMinus.word = crossingReversal pionPlus.word := rfl

/-- The kaon and the pion have the same word; they differ in the antiquark's generation. -/
theorem kaon_pion_same_word :
    kaonPlus.word = pionPlus.word ∧ kaonPlus.antiquark ≠ pionPlus.antiquark := by
  refine ⟨rfl, ?_⟩
  decide

/-! ## Light nuclei -/

/-- Shift a crossing of `B_m` up by `k` strands into `B_n`. -/
def shiftCrossing {m n : ℕ} (k : ℕ) (h : m - 1 + k ≤ n - 1) (c : BraidCrossing m) :
    BraidCrossing n :=
  ⟨⟨c.gen.val + k, by have := c.gen.isLt; omega⟩, c.positive⟩

/-- A nucleus of `Z` protons and `N` neutrons. -/
structure Nucleus where
  Z : ℕ
  N : ℕ
  deriving DecidableEq

/-- The mass number `A = Z + N`. -/
def Nucleus.A (X : Nucleus) : ℕ := X.Z + X.N

/-- The baryons of a nucleus, protons first. -/
def Nucleus.baryons (X : Nucleus) : List Baryon :=
  List.replicate X.Z protonContent ++ List.replicate X.N neutronContent

/-- The free nucleus word: one Borromean block on strands `3k, 3k+1, 3k+2` for each nucleon, with
no bond letters. -/
def Nucleus.freeWord (X : Nucleus) : BraidWord (3 * X.A) :=
  (List.finRange X.A).flatMap fun k =>
    borromeanBraidWord3.map (shiftCrossing (3 * k.val) (by have := k.isLt; omega))

/-- The total strand weight of a nucleus. -/
def Nucleus.weight (X : Nucleus) : ℤ := (X.baryons.map Baryon.weight).sum

/-- The total strand weight is `Z − N`, so `I₃ = (Z − N)/2`. -/
theorem Nucleus.weight_eq (X : Nucleus) : X.weight = (X.Z : ℤ) - X.N := by
  simp [Nucleus.weight, Nucleus.baryons, protonContent_weight, neutronContent_weight]
  ring

/-- **Isotopes**: nuclides with the same proton number `Z`. -/
def Nucleus.IsIsotope (X Y : Nucleus) : Prop := X.Z = Y.Z

/-- **Isobars**: nuclides with the same mass number `A`. -/
def Nucleus.IsIsobar (X Y : Nucleus) : Prop := X.A = Y.A

/-- **Isotones**: nuclides with the same neutron number `N`. -/
def Nucleus.IsIsotone (X Y : Nucleus) : Prop := X.N = Y.N

instance (X Y : Nucleus) : Decidable (X.IsIsotope Y) := inferInstanceAs (Decidable (X.Z = Y.Z))
instance (X Y : Nucleus) : Decidable (X.IsIsobar Y) := inferInstanceAs (Decidable (X.A = Y.A))
instance (X Y : Nucleus) : Decidable (X.IsIsotone Y) := inferInstanceAs (Decidable (X.N = Y.N))

/-- A nuclide is fixed by `Z` and `N`: two nuclides that are both isotopes and isotones are equal. -/
theorem Nucleus.eq_of_isotope_of_isotone {X Y : Nucleus} (hZ : X.IsIsotope Y)
    (hN : X.IsIsotone Y) : X = Y := by
  cases X; cases Y; simp_all [Nucleus.IsIsotope, Nucleus.IsIsotone]

/-- Isotopes that are isobars are the same nuclide. -/
theorem Nucleus.eq_of_isotope_of_isobar {X Y : Nucleus} (hZ : X.IsIsotope Y)
    (hA : X.IsIsobar Y) : X = Y := by
  cases X; cases Y
  simp only [Nucleus.IsIsotope, Nucleus.IsIsobar, Nucleus.A] at hZ hA
  simp only [Nucleus.mk.injEq]
  omega

/-- **Deuteron**: one proton, one neutron. -/
def deuteron : Nucleus := ⟨1, 1⟩
/-- **Triton**: one proton, two neutrons. -/
def triton : Nucleus := ⟨1, 2⟩
/-- **Helion**: two protons, one neutron. -/
def helion : Nucleus := ⟨2, 1⟩
/-- **Alpha particle**: two protons, two neutrons. -/
def alphaParticle : Nucleus := ⟨2, 2⟩

set_option backward.isDefEq.respectTransparency false in
/-- The free deuteron word is two Borromean blocks: twelve crossings, writhe 0, six components. -/
theorem deuteron_freeWord :
    deuteron.freeWord.length = 12 ∧ BraidWord.writhe deuteron.freeWord = 0 ∧
      components deuteron.freeWord = 6 := by
  have h : closurePerm deuteron.freeWord = 1 := by decide
  refine ⟨by decide, by decide, ?_⟩
  unfold components
  rw [h]
  simp [deuteron, Nucleus.A, Equiv.Perm.cycleType_one, Equiv.Perm.support_one]

/-- The triton and the helion have the same free word and opposite weights. -/
theorem triton_helion_mirror :
    triton.A = helion.A ∧ triton.weight = -1 ∧ helion.weight = 1 := by
  refine ⟨rfl, ?_, ?_⟩ <;> simp [Nucleus.weight_eq, triton, helion]

/-- Isobars that are isotones are the same nuclide. -/
theorem Nucleus.eq_of_isobar_of_isotone {X Y : Nucleus} (hA : X.IsIsobar Y)
    (hN : X.IsIsotone Y) : X = Y := by
  cases X; cases Y
  simp only [Nucleus.IsIsobar, Nucleus.IsIsotone, Nucleus.A] at hA hN
  simp only [Nucleus.mk.injEq]
  omega

/-- The triton and the helion are isobars and not isotopes. -/
theorem triton_helion_isobar : triton.IsIsobar helion ∧ ¬ triton.IsIsotope helion := by decide

/-- The deuteron and the triton are isotopes (hydrogen). -/
theorem deuteron_triton_isotope : deuteron.IsIsotope triton := by decide

/-- The alpha particle has weight 0. -/
theorem alphaParticle_weight : alphaParticle.weight = 0 := by
  simp [Nucleus.weight_eq, alphaParticle]

end QOU.StandardModel.Particles
