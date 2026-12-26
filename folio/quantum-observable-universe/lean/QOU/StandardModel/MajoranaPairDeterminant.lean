/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Core.FlavouredQuantumObservableUniverse
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Majorana or Dirac: the neutrino pair carries the inverse charge of the five-strand determinant

Bean `qou-8are`. Matter is the even part of the exterior algebra on five strands, two of type `V`
and three of colour type (called `W` here; the paper takes `W*`, which only changes the sign of
`w`). The right-handed neutrino `ν^c` is the state with no strands. It may have a Majorana mass
when the pair `ν^c ν^c` carries no conserved charge, and it is a Dirac particle when some conserved
charge (lepton number, or `B - L`) forbids that pair.

A charge takes values in any abelian group `A`, and is taken equal on all generations.

## Results

1. **Conserved charges are strand charges** (`conserved_iff`). A charge on
   `Q, u^c, d^c, L, e^c, ν^c, H` is conserved by the four Yukawa couplings and by the `SU(2)`
   anomaly vertex exactly when a state `S` carries `c₀ + ∑_{i ∈ S} yᵢ`, where a `V` strand carries
   `v`, a colour strand carries `w`, the state with no strands carries `c₀`, and
   `2c₀ + (2v + 3w) = 0`. The numbers `c₀, v, w` are unique (`strandGen_injective`).
2. **The neutrino pair is the inverse determinant** (`majorana_pair`): `2 n = -(2v + 3w)`.
   So a Majorana mass is allowed exactly when the determinant of the five strands is neutral
   (`majorana_iff_det`).
3. **The fork is one statement** (`majorana_tfae`). If `A` has no 2-torsion, these agree: the pair
   `ν^c ν^c` is neutral; the determinant is neutral; the state with no strands is neutral, so that
   charge adds over strands; the charge is a multiple of hypercharge.
4. **The Standard Model couplings do not decide it** (`dirac_not_excluded`). `B - L` is conserved,
   has no anomaly, and gives the pair a nonzero charge. Every conserved charge is anomaly free
   (`anomalies_vanish`), so anomalies do not decide it either.
5. **A joint volume form decides it** (`majorana_of_volume_form`). If the charge is a grading of a
   monoidal category in which `(V ⊗ V) ⊗ ((W ⊗ W) ⊗ W)` has a nonzero morphism to `𝟙`, then the
   determinant is neutral and the Majorana pair is allowed. Every flavoured quantum observable
   universe with `id_𝟙 ≠ 0` satisfies this, since there `2v = 0` and `3w = 0` separately
   (`two_mul_charge_V`, `three_mul_charge_W`).
6. **Complement is charge conjugation for every conserved charge** (`strandCharge_compl`):
   `S` and its complement carry opposite charges, `B - L` included. So the full state is the
   antiparticle of `ν^c`, and the two agree in charge exactly when the determinant is neutral.

In result 5 the couplings' other conserved charge, `B - L`, is not a grading
(`threeBL_not_grading`). That only gradings restrict mass terms is a premise, not a theorem.
Result 5 says that the mass term is allowed, not that its coefficient is nonzero. Ring-first; no
measured value enters.

## Literature

Babu and Mohapatra (Phys. Rev. Lett. 63 (1989) 938; Phys. Rev. D 41 (1990) 271) relate a Majorana
neutrino to the uniqueness of hypercharge among anomaly-free charges; that is the equivalence of the
first and last clauses of result 3. Baez and Huerta (Bull. AMS 47 (2010) 483) for the exterior
algebra of one generation. The determinant clause and result 5 are the additions here.
-/

universe u v

namespace QOU.StandardModel.MajoranaPairDeterminant

section Charges

variable {A : Type*} [AddCommGroup A]

/-- A charge on one generation of left-handed fields, a singlet `n = ν^c`, and the Higgs doublet. -/
@[ext] structure Gen (A : Type*) where
  q : A
  u : A
  d : A
  l : A
  e : A
  n : A
  h : A

/-- The charge is conserved by the Yukawa couplings of `u, d, e, ν` and by the `SU(2)` anomaly
vertex `QQQL`. -/
structure Conserved (g : Gen A) : Prop where
  up : g.q + g.u + g.h = 0
  down : g.q + g.d - g.h = 0
  electron : g.l + g.e - g.h = 0
  neutrino : g.l + g.n + g.h = 0
  sphaleron : (3 : ℤ) • g.q + g.l = 0

/-- The charge of a state in `Λ^even`: `c₀` for the state with no strands, `v` for each `V` strand
and `w` for each colour strand. The Higgs doublet is one `V` strand. -/
def strandGen (c₀ v w : A) : Gen A where
  q := c₀ + v + w
  u := c₀ + (2 : ℤ) • w
  d := c₀ + (2 : ℤ) • v + (2 : ℤ) • w
  l := c₀ + v + (3 : ℤ) • w
  e := c₀ + (2 : ℤ) • v
  n := c₀
  h := v

/-- The charge of the determinant of the five strands. -/
def det (v w : A) : A := (2 : ℤ) • v + (3 : ℤ) • w

theorem strandGen_injective {c₀ v w c₀' v' w' : A}
    (h : strandGen c₀ v w = strandGen c₀' v' w') : c₀ = c₀' ∧ v = v' ∧ w = w' := by
  have hn : c₀ = c₀' := congrArg Gen.n h
  have hv : v = v' := congrArg Gen.h h
  have hq : c₀ + v + w = c₀' + v' + w' := congrArg Gen.q h
  subst hn hv
  exact ⟨rfl, rfl, add_left_cancel hq⟩

theorem conserved_strandGen {c₀ v w : A} (hd : (2 : ℤ) • c₀ + det v w = 0) :
    Conserved (strandGen c₀ v w) := by
  unfold det at hd
  constructor <;> simp only [strandGen]
  · rw [← hd]; module
  · rw [← hd]; module
  · rw [← hd]; module
  · rw [← hd]; module
  · have : (2 : ℤ) • ((2 : ℤ) • c₀ + ((2 : ℤ) • v + (3 : ℤ) • w)) = 0 := by rw [hd, smul_zero]
    rw [← this]; module

/-- **Conserved charges are strand charges.** -/
theorem conserved_iff (g : Gen A) :
    Conserved g ↔ ∃ c₀ v w : A, (2 : ℤ) • c₀ + det v w = 0 ∧ g = strandGen c₀ v w := by
  constructor
  · intro ⟨h1, h2, h3, h4, h5⟩
    have hl : g.l = -((3 : ℤ) • g.q) := (neg_eq_of_add_eq_zero_right h5).symm
    have hh : g.h = (3 : ℤ) • g.q - g.n := by
      rw [hl] at h4; rw [← sub_eq_zero, ← h4]; module
    have hu : g.u = g.n - (4 : ℤ) • g.q := by
      rw [hh] at h1; rw [← sub_eq_zero, ← h1]; module
    have hd : g.d = (2 : ℤ) • g.q - g.n := by
      rw [hh] at h2; rw [← sub_eq_zero, ← h2]; module
    have he : g.e = (6 : ℤ) • g.q - g.n := by
      rw [hh, hl] at h3; rw [← sub_eq_zero, ← h3]; module
    refine ⟨g.n, g.h, -((2 : ℤ) • g.q), ?_, ?_⟩
    · rw [det, hh]; module
    · ext <;> simp only [strandGen]
      · rw [hh]; module
      · rw [hu]; module
      · rw [hd, hh]; module
      · rw [hl, hh]; module
      · rw [he, hh]; module
  · rintro ⟨c₀, v, w, hd, rfl⟩
    exact conserved_strandGen hd

/-- **The neutrino pair carries the inverse charge of the determinant.** -/
theorem majorana_pair {c₀ v w : A} (hd : (2 : ℤ) • c₀ + det v w = 0) :
    (2 : ℤ) • (strandGen c₀ v w).n = -det v w :=
  eq_neg_of_add_eq_zero_left hd

/-- **A Majorana mass is allowed exactly when the determinant is neutral.** -/
theorem majorana_iff_det {c₀ v w : A} (hd : (2 : ℤ) • c₀ + det v w = 0) :
    (2 : ℤ) • (strandGen c₀ v w).n = 0 ↔ det v w = 0 := by
  rw [majorana_pair hd, neg_eq_zero]

/-- Hypercharge in units of the quark doublet: `(1, -4, 2, -3, 6, 0)` and `3` on the Higgs. -/
def hypercharge (y : A) : Gen A where
  q := y
  u := -((4 : ℤ) • y)
  d := (2 : ℤ) • y
  l := -((3 : ℤ) • y)
  e := (6 : ℤ) • y
  n := 0
  h := (3 : ℤ) • y

/-- **The fork is one statement.** -/
theorem majorana_tfae (h2 : ∀ a : A, (2 : ℤ) • a = 0 → a = 0) {c₀ v w : A}
    (hd : (2 : ℤ) • c₀ + det v w = 0) :
    List.TFAE [(2 : ℤ) • (strandGen c₀ v w).n = 0, det v w = 0, c₀ = 0,
      ∃ y : A, strandGen c₀ v w = hypercharge y] := by
  tfae_have 1 ↔ 2 := majorana_iff_det hd
  tfae_have 1 → 3 := fun h => h2 _ h
  tfae_have 3 → 4 := by
    intro h0
    obtain ⟨h1, h3, h4, h5, h6⟩ := conserved_strandGen hd
    subst h0
    refine ⟨v + w, ?_⟩
    have hdet : (2 : ℤ) • v + (3 : ℤ) • w = 0 := by simpa [det] using hd
    ext <;> simp only [strandGen, hypercharge]
    · module
    · have : (2 : ℤ) • ((2 : ℤ) • v + (3 : ℤ) • w) = 0 := by rw [hdet, smul_zero]
      exact sub_eq_zero.1 (Eq.trans (by module) this)
    · module
    · have : (2 : ℤ) • ((2 : ℤ) • v + (3 : ℤ) • w) = 0 := by rw [hdet, smul_zero]
      exact sub_eq_zero.1 (Eq.trans (by module) this)
    · have : (-2 : ℤ) • ((2 : ℤ) • v + (3 : ℤ) • w) = 0 := by rw [hdet, smul_zero]
      exact sub_eq_zero.1 (Eq.trans (by module) this)
    · have : (-1 : ℤ) • ((2 : ℤ) • v + (3 : ℤ) • w) = 0 := by rw [hdet, smul_zero]
      exact sub_eq_zero.1 (Eq.trans (by module) this)
  tfae_have 4 → 1 := by
    rintro ⟨y, hy⟩
    rw [hy]; simp [hypercharge]
  tfae_finish

/-! ## States as subsets of the five strands -/

/-- The charge of a state `S`: strands `0, 1` are of type `V`, strands `2, 3, 4` of colour type. -/
def strandCharge (c₀ v w : A) (S : Finset (Fin 5)) : A :=
  c₀ + ∑ i ∈ S, (![v, v, w, w, w] : Fin 5 → A) i

/-- **Complement negates every conserved charge.** -/
theorem strandCharge_compl {c₀ v w : A} (hd : (2 : ℤ) • c₀ + det v w = 0) (S : Finset (Fin 5)) :
    strandCharge c₀ v w Sᶜ = -strandCharge c₀ v w S := by
  have hs := Finset.sum_compl_add_sum S (![v, v, w, w, w] : Fin 5 → A)
  rw [eq_neg_iff_add_eq_zero, strandCharge, strandCharge, add_add_add_comm, hs, ← hd, det]
  simp [Fin.sum_univ_five]
  module

/-- The state with no strands and the full state agree in charge exactly when the determinant is
neutral. -/
theorem strandCharge_univ_eq_empty (c₀ v w : A) :
    strandCharge c₀ v w Finset.univ = strandCharge c₀ v w ∅ ↔ det v w = 0 := by
  have : ∑ i, (![v, v, w, w, w] : Fin 5 → A) i = det v w := by
    simp [Fin.sum_univ_five, det]; module
  simp [strandCharge, this]

end Charges

/-! ## The couplings and anomalies do not decide -/

/-- **Every conserved charge is anomaly free**: the `SU(3)`, gravitational and cubic sums vanish. -/
theorem anomalies_vanish {R : Type*} [CommRing R] {g : Gen R} (hg : Conserved g) :
    2 * g.q + g.u + g.d = 0 ∧
    6 * g.q + 3 * g.u + 3 * g.d + 2 * g.l + g.e + g.n = 0 ∧
    6 * g.q ^ 3 + 3 * g.u ^ 3 + 3 * g.d ^ 3 + 2 * g.l ^ 3 + g.e ^ 3 + g.n ^ 3 = 0 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hg
  have hl : g.l = -3 * g.q := by
    have : 3 * g.q + g.l = 0 := by simpa using h5
    linear_combination this
  have hh : g.h = 3 * g.q - g.n := by linear_combination h4 - hl
  have hu : g.u = g.n - 4 * g.q := by linear_combination h1 - hh
  have hd : g.d = 2 * g.q - g.n := by linear_combination h2 + hh
  have he : g.e = 6 * g.q - g.n := by linear_combination h3 + hh - hl
  rw [hl, hu, hd, he]
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- `3 (B - L)`. -/
def threeBL : Gen ℤ := ⟨1, -1, -1, -3, 3, 3, 0⟩

/-- **The couplings leave the Dirac branch open**: `B - L` is conserved and charges the pair. -/
theorem dirac_not_excluded : Conserved threeBL ∧ (2 : ℤ) • threeBL.n ≠ 0 ∧
    threeBL = strandGen 3 0 (-2) :=
  ⟨by constructor <;> decide, by decide, rfl⟩

/-- Over `ZMod 2` a charge can be nonzero on `ν^c` and still allow the pair: lepton parity. -/
theorem lepton_parity_survives : ∃ g : Gen (ZMod 2), Conserved g ∧ g.n ≠ 0 ∧ (2 : ℤ) • g.n = 0 :=
  ⟨⟨1, 1, 1, 1, 1, 1, 0⟩, by constructor <;> decide, by decide, by decide⟩

/-! ## A volume form decides -/

section Category

open CategoryTheory MonoidalCategory

/-- A conserved additive charge on a monoidal category: some objects carry a definite charge, the
unit carries `0`, charges add under `⊗`, and a nonzero morphism joins only equal charges. -/
structure Charge (C : Type u) [Category.{v} C] [Limits.HasZeroMorphisms C] [MonoidalCategory C]
    (A : Type*) [AddCommGroup A] where
  carries : A → C → Prop
  unit : carries 0 (𝟙_ C)
  tensor : ∀ {a b : A} {X Y : C}, carries a X → carries b Y → carries (a + b) (X ⊗ Y)
  hom : ∀ {a b : A} {X Y : C} (f : X ⟶ Y), carries a X → carries b Y → f ≠ 0 → a = b

variable {C : Type u} [Category.{v} C] [Limits.HasZeroMorphisms C] [MonoidalCategory C]
  {A : Type*} [AddCommGroup A]

/-- An object with a nonzero morphism to `𝟙` carries no charge; in particular `𝟙` itself. -/
theorem Charge.eq_zero (Q : Charge C A) {a : A} {X : C} (ha : Q.carries a X) (f : X ⟶ 𝟙_ C)
    (hf : f ≠ 0) : a = 0 :=
  Q.hom f ha Q.unit hf

/-- **A joint volume form makes the determinant neutral.** -/
theorem det_eq_zero_of_volume_form (Q : Charge C A) {V W : C} {v w : A}
    (hV : Q.carries v V) (hW : Q.carries w W)
    (f : (V ⊗ V) ⊗ ((W ⊗ W) ⊗ W) ⟶ 𝟙_ C) (hf : f ≠ 0) : det v w = 0 := by
  have h := Q.eq_zero (Q.tensor (Q.tensor hV hV) (Q.tensor (Q.tensor hW hW) hW)) f hf
  rw [det, ← h]; module

/-- **With a joint volume form the Majorana pair is allowed.** -/
theorem majorana_of_volume_form (Q : Charge C A) {V W : C} {g : Gen A} {c₀ v w : A}
    (hd : (2 : ℤ) • c₀ + det v w = 0) (hg : g = strandGen c₀ v w)
    (hV : Q.carries v V) (hW : Q.carries w W)
    (f : (V ⊗ V) ⊗ ((W ⊗ W) ⊗ W) ⟶ 𝟙_ C) (hf : f ≠ 0) : (2 : ℤ) • g.n = 0 := by
  rw [hg]; exact (majorana_iff_det hd).2 (det_eq_zero_of_volume_form Q hV hW f hf)

/-- **`B - L` is not a grading** of a category with a joint volume form: no integer charge carries
`0` on `V` and `-2` on the colour strand, the strand values of `threeBL`. -/
theorem threeBL_not_grading (Q : Charge C ℤ) {V W : C}
    (f : (V ⊗ V) ⊗ ((W ⊗ W) ⊗ W) ⟶ 𝟙_ C) (hf : f ≠ 0) :
    ¬ (Q.carries 0 V ∧ Q.carries (-2) W) := by
  rintro ⟨hV, hW⟩
  exact absurd (det_eq_zero_of_volume_form Q hV hW f hf) (by decide)

end Category

section Flavoured

open CategoryTheory MonoidalCategory

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst

variable {R : Type*} [CommRing R] (F : FlavouredQuantumObservableUniverse.{u, v} R)
  {A : Type*} [AddCommGroup A]

/-- In a flavoured quantum observable universe every charge of `V` is killed by `2`. -/
theorem two_mul_charge_V (h1 : 𝟙 (𝟙_ F.C) ≠ 0) (Q : Charge F.C A) {v : A}
    (hV : Q.carries v F.fundamentalObj) : (2 : ℤ) • v = 0 := by
  haveI := F.exteriorSquare_epi
  have hne : F.exteriorSquareProj ≫ F.volumeIso.hom ≠ 0 := by
    intro h0
    haveI : Epi (F.exteriorSquareProj ≫ F.volumeIso.hom) := epi_comp _ _
    exact h1 ((cancel_epi (F.exteriorSquareProj ≫ F.volumeIso.hom)).1 (by simp [h0]))
  have h := Q.eq_zero (Q.tensor hV hV) _ hne
  rw [← h]; module

/-- In a flavoured quantum observable universe every charge of `W` is killed by `3`. -/
theorem three_mul_charge_W (h1 : 𝟙 (𝟙_ F.C) ≠ 0) (Q : Charge F.C A) {w : A}
    (hW : Q.carries w F.flavourObj) : (3 : ℤ) • w = 0 := by
  have hne : F.exteriorCubeProj ≫ F.flavourVolumeIso.hom ≠ 0 := by
    intro h0
    haveI := F.epi_flavourProj_comp_volume
    exact h1 ((cancel_epi (F.exteriorCubeProj ≫ F.flavourVolumeIso.hom)).1 (by simp [h0]))
  have h := Q.eq_zero (Q.tensor (Q.tensor hW hW) hW) _ hne
  rw [← h]; module

/-- **In a flavoured quantum observable universe the Majorana pair is allowed** by every conserved
charge that is a grading of its category. -/
theorem majorana_of_flavoured (h1 : 𝟙 (𝟙_ F.C) ≠ 0) (Q : Charge F.C A) {c₀ v w : A}
    (hd : (2 : ℤ) • c₀ + det v w = 0)
    (hV : Q.carries v F.fundamentalObj) (hW : Q.carries w F.flavourObj) :
    (2 : ℤ) • (strandGen c₀ v w).n = 0 := by
  rw [majorana_iff_det hd, det, two_mul_charge_V F h1 Q hV, three_mul_charge_W F h1 Q hW, add_zero]

end Flavoured

end QOU.StandardModel.MajoranaPairDeterminant
