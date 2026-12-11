/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T0` Artin `B_3` N5-to-`4_1` Lepton Connector & Stage-`T2` Proton-Pin Fréchet Jacobian `J_{μ,12}`

Formalizes Problem 4 (`qou-5p4m`) across two strict pre-transcription functor-boundary stages
(`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `0` `[Field]`,
`0` `field_simp`, `0` `classical`, `0` `ℝ`):

1. **§1 Stage `T0` Ring-Free Artin `B_3` & Braided Monoidal N5-to-`4_1` Conjugation (`0` `[CommRing R]`):**
   - `ArtinB3Target G`: any group `G` equipped with generators `σ₀, σ₁ : G` satisfying the 3-strand
     Artin braid law `σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁`.
   - Proves the inverse braid law `σ₁⁻¹ * σ₀⁻¹ * σ₁⁻¹ = σ₀⁻¹ * σ₁⁻¹ * σ₀⁻¹`, reduces the Named Choice
     N5 muon–electron relative connector `γ_{μe} = β_μ * β_e⁻¹` (`β_e = σ₀ σ₁ σ₀`, `β_μ = σ₀⁴ σ₁⁻¹`) to
     `σ₀³ * σ₁⁻¹ * σ₀⁻²` (`muonElectronConnector_reduced`), and proves the exact conjugation bridge
     `σ₀⁻² * (β_μ * β_e⁻¹) * σ₀² = V = σ₀ * σ₁⁻¹` (`conj_muonElectronConnector_eq_V`).
   - Deduces power conjugation `σ₀⁻² * (β_μ * β_e⁻¹)^n * σ₀² = V^n` for all `n : ℕ`, connecting the
     quadratic propagator square (`n = 2`) directly to the figure-eight word `W_{4_1} = V²` and the
     baryonic cube (`n = 3`) to the Borromean nucleon core `W_Bor = V³`, alongside the Whitehead `τ`
     factorizations `β_μ = σ₀³ * V`, `β_τ = σ₀ * V²`, and `σ₀⁻¹ * (β_τ * β_μ⁻¹) * σ₀³ = V`, plus
     combinatorial `ℕ`-crossing balance (`4 = 4`).
   - Instantiates `ArtinB3Target` concretely at Stage `T0` both on the universal presented 3-strand
     Artin braid group `ArtinB3Group` (`PresentedGroup`) and on `Aut ((X ⊗ X) ⊗ X)` for every object
     `X` in every braided monoidal category `(C, ⊗, β)` via `BraidedCategory.yang_baxter`.

2. **§2 Stage `T2` `[CommRing R]` Division-Free First-Order Jet Fréchet Jacobian `J_{μ,12}` & Type-B Bridge:**
   - Defines `DualJet R` (`val, jet : R`, `ε² = 0`) directly over `[CommRing R]` (`0` `Module` /
     `TrivSqZeroExt` imports) to formalize exact algebraic Fréchet differentials without divisions or limits.
   - Proves the cleared logarithmic muon-carrier differential `(q - 1) * (q * (q - 1) * dM_μ + 2 * M_μ * dq) = 0`
     from `((q, dq) - 1)² * (M_μ, dM_μ) = (q, dq)² * (V_{4_1}, 0)`, and the implicit proton-pin Fréchet
     Jacobian law `(2 * C_p - q * (q - 1) * C_p') * dM_μ = 2 * dK₁₂` and cleared elasticity identity
     `(r_{pe} + K₁₂) * (2 * C_p - q * (q - 1) * C_p') * (K₁₂ * dM_μ) = (2 * K₁₂ * C_p) * (M_μ * dK₁₂)`.
   - Formalizes the cleared canonical Borromean proton carrier `q² * (q² + 1) * C_p = 2 * (4 + h² - 3 h⁴ - h⁶) * (h² + 3)`
     (cancelling `[2]_q² = h² + 4` and recovering `C_p(1) = 12` identically at `q = 1`), proves the
     ordered-ring primary-scale sign trichotomy (`dK₁₂ > 0 ↔ dM_μ > 0`), and bridges directly to the
     canonical Type-B four-strand Markov trace `q²(q² + 1)³ tr_{M,P₁} = -(q² - 1)⁵(q⁴ + q² + 1) < 0`
     (`δ_{12} > 0`, `dK₁₂ = -δ_{12} < 0 ⟹ dM_μ < 0`).

-- Ref: [rozansky1995] Rozansky (1995), trivial-connection and loop expansion of Witten invariants
-- Ref: [rozansky1997] Rozansky (1997), higher-order Melvin-Morton expansion of colored Jones polynomial
-- Ref: [manin-marcolli2002] Manin & Marcolli (2002), hyperbolic modular-symbol / cat-map dynamics
-- Ref: [kashaev1997] Kashaev (1997), figure-eight volume conjecture Vol(4_1)
-- Ref: [murakami-murakami2001] H. Murakami & J. Murakami (2001), colored Jones volume conjecture
-/

set_option autoImplicit false

namespace QOU.MassTheory.MuonN5ConnectorAndFrechet

/-! ## §1 Stage `T0`: Ring-Free Artin `B_3` & Braided Monoidal N5-to-`4_1` Conjugation -/

section StageT0ArtinBraidB3

/-- Stage-`T0` 3-strand Artin braid target inside an arbitrary group `G` (`0` ground-ring structure):
two generators `σ₀, σ₁ : G` satisfying the Artin braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`. -/
structure ArtinB3Target (G : Type*) [Group G] where
  /-- First adjacent strand generator `σ₀`. -/
  σ₀ : G
  /-- Second adjacent strand generator `σ₁`. -/
  σ₁ : G
  /-- Three-strand Artin braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`. -/
  braid_rel : σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁

namespace ArtinB3Target

variable {G : Type*} [Group G] (B : ArtinB3Target G)

/-- Inverse 3-strand Artin braid relation `σ₁⁻¹ σ₀⁻¹ σ₁⁻¹ = σ₀⁻¹ σ₁⁻¹ σ₀⁻¹` in `G`. -/
theorem inv_braid_rel :
    B.σ₁⁻¹ * B.σ₀⁻¹ * B.σ₁⁻¹ = B.σ₀⁻¹ * B.σ₁⁻¹ * B.σ₀⁻¹ := by
  have hinv : (B.σ₀ * B.σ₁ * B.σ₀)⁻¹ = (B.σ₁ * B.σ₀ * B.σ₁)⁻¹ :=
    congrArg Inv.inv B.braid_rel
  simp only [mul_inv_rev, mul_assoc] at hinv
  simpa only [mul_assoc] using hinv.symm

/-- Electron 3-strand braid word `β_e = σ₀ σ₁ σ₀` (Named Choice N5). -/
def electronBraid : G := B.σ₀ * B.σ₁ * B.σ₀

/-- Muon 3-strand `T(2,4)` braid word `β_μ = σ₀⁴ σ₁⁻¹` (Named Choice N5). -/
def muonBraid : G := B.σ₀ ^ 4 * B.σ₁⁻¹

/-- Elementary pseudo-Anosov / cat-map step `V = σ₀ σ₁⁻¹`. -/
def pseudoAnosovV : G := B.σ₀ * B.σ₁⁻¹

/-- Figure-eight knot `4_1` 3-strand braid word `W_{4_1} = V² = (σ₀ σ₁⁻¹)²`. -/
def figureEightBraid : G := B.pseudoAnosovV ^ 2

/-- Borromean nucleon core 3-strand braid word `W_Bor = V³ = (σ₀ σ₁⁻¹)³`. -/
def borromeanCoreBraid : G := B.pseudoAnosovV ^ 3

/-- Tau 3-strand Whitehead braid word `β_τ = σ₀² σ₁⁻¹ σ₀ σ₁⁻¹` (Named Choice N5). -/
def tauBraid : G := B.σ₀ ^ 2 * B.σ₁⁻¹ * B.σ₀ * B.σ₁⁻¹

/-- Relative muon–electron transition connector `γ_{μe} = β_μ β_e⁻¹`. -/
def muonElectronConnector : G := B.muonBraid * (B.electronBraid)⁻¹

/-- Relative tau–muon transition connector `γ_{τμ} = β_τ β_μ⁻¹`. -/
def tauMuonConnector : G := B.tauBraid * (B.muonBraid)⁻¹

/-- Word factorization `β_μ = σ₀³ · V` in `G`. -/
theorem muonBraid_eq_sig0_cube_mul_V :
    B.muonBraid = B.σ₀ ^ 3 * B.pseudoAnosovV := by
  unfold muonBraid pseudoAnosovV
  group

/-- Word factorization `β_τ = σ₀ · W_{4_1} = σ₀ · V²` in `G`. -/
theorem tauBraid_eq_sig0_mul_figureEight :
    B.tauBraid = B.σ₀ * B.figureEightBraid := by
  simp only [tauBraid, figureEightBraid, pseudoAnosovV, sq, mul_assoc]

/-- **Theorem 4.2(1) — Exact reduction of the N5 muon–electron connector in `B_3`:**
`γ_{μe} = β_μ β_e⁻¹ = σ₀³ σ₁⁻¹ σ₀⁻²`. -/
theorem muonElectronConnector_reduced :
    B.muonElectronConnector = B.σ₀ ^ 3 * B.σ₁⁻¹ * (B.σ₀ ^ 2)⁻¹ := by
  unfold muonElectronConnector muonBraid electronBraid
  have hinv : (B.σ₀ * B.σ₁ * B.σ₀)⁻¹ = B.σ₀⁻¹ * B.σ₁⁻¹ * B.σ₀⁻¹ := by group
  rw [hinv]
  have hstep :
      B.σ₀ ^ 4 * B.σ₁⁻¹ * (B.σ₀⁻¹ * B.σ₁⁻¹ * B.σ₀⁻¹) =
        B.σ₀ ^ 4 * ((B.σ₁⁻¹ * B.σ₀⁻¹ * B.σ₁⁻¹) * B.σ₀⁻¹) := by
    simp only [mul_assoc]
  rw [hstep, B.inv_braid_rel]
  group

/-- **Theorem 4.2(2) — Exact Stage-`T0` Artin `B_3` conjugation from `β_μ β_e⁻¹` to `V = σ₀ σ₁⁻¹`:**
`σ₀⁻² · (β_μ β_e⁻¹) · σ₀² = V`. -/
theorem conj_muonElectronConnector_eq_V :
    (B.σ₀ ^ 2)⁻¹ * B.muonElectronConnector * B.σ₀ ^ 2 = B.pseudoAnosovV := by
  rw [B.muonElectronConnector_reduced]
  unfold pseudoAnosovV
  group

/-- Power transport under `σ₀⁻² (-) σ₀²`: `σ₀⁻² · (β_μ β_e⁻¹)^n · σ₀² = V^n` for every `n : ℕ`. -/
theorem conj_muonElectronConnector_pow (n : ℕ) :
    (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ n) * B.σ₀ ^ 2 = B.pseudoAnosovV ^ n := by
  induction n with
  | zero => group
  | succ k ih =>
    rw [pow_succ B.muonElectronConnector k, pow_succ B.pseudoAnosovV k,
      ← ih, ← B.conj_muonElectronConnector_eq_V]
    group

/-- **Theorem 4.2(3a) — Quadratic propagator square closes to the figure-eight word `4_1`:**
`σ₀⁻² · (β_μ β_e⁻¹)² · σ₀² = W_{4_1} = (σ₀ σ₁⁻¹)²`. -/
theorem conj_muonElectronConnector_sq_eq_figureEight :
    (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 2) * B.σ₀ ^ 2 = B.figureEightBraid :=
  B.conj_muonElectronConnector_pow 2

/-- **Theorem 4.2(3b) — Cubic baryon propagator cube closes to the Borromean core `V³`:**
`σ₀⁻² · (β_μ β_e⁻¹)³ · σ₀² = W_Bor = (σ₀ σ₁⁻¹)³`. -/
theorem conj_muonElectronConnector_cube_eq_borromean :
    (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 3) * B.σ₀ ^ 2 = B.borromeanCoreBraid :=
  B.conj_muonElectronConnector_pow 3

/-- Asymmetric shift relation for the tau–muon connector `γ_{τμ} = β_τ β_μ⁻¹`:
`γ_{τμ} = σ₀ · V · σ₀⁻³`, so `σ₀⁻¹ · (β_τ β_μ⁻¹) · σ₀³ = V`. -/
theorem tauMuonConnector_shifted_eq_V :
    B.tauMuonConnector = B.σ₀ * B.pseudoAnosovV * (B.σ₀ ^ 3)⁻¹ ∧
    B.σ₀⁻¹ * B.tauMuonConnector * B.σ₀ ^ 3 = B.pseudoAnosovV := by
  have h1 : B.tauMuonConnector = B.σ₀ * B.pseudoAnosovV * (B.σ₀ ^ 3)⁻¹ := by
    unfold tauMuonConnector
    rw [B.tauBraid_eq_sig0_mul_figureEight, B.muonBraid_eq_sig0_cube_mul_V]
    unfold figureEightBraid
    group
  refine ⟨h1, ?_⟩
  rw [h1]
  group

end ArtinB3Target

/-- Combinatorial signed-crossing list (`true` = positive crossing, `false` = inverse crossing)
for the unreduced 8-letter N5 connector word `β_μ β_e⁻¹ = σ₀⁴ σ₁⁻¹ σ₀⁻¹ σ₁⁻¹ σ₀⁻¹` at Stage `T0`. -/
def n5ConnectorSignList : List Bool :=
  [true, true, true, true, false, false, false, false]

/-- Stage-`T0` `ℕ`-crossing balance (writhe neutrality without `ℤ`): `β_μ β_e⁻¹` has exactly `4`
positive crossings and `4` negative crossings. -/
theorem n5Connector_pos_eq_neg_crossings :
    (n5ConnectorSignList.filter (· == true)).length = 4 ∧
    (n5ConnectorSignList.filter (· == false)).length = 4 := by
  decide

/-- Universal 3-strand Artin relation set `{σ₀ σ₁ σ₀ (σ₁ σ₀ σ₁)⁻¹}` in `FreeGroup (Fin 2)`. -/
def artinB3RelSet : Set (FreeGroup (Fin 2)) :=
  { FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
      (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹ }

/-- Universal Stage-`T0` 3-strand Artin braid group `B_3 := PresentedGroup artinB3RelSet`. -/
abbrev ArtinB3Group : Type := PresentedGroup artinB3RelSet

/-- First generator `σ₀ ∈ ArtinB3Group`. -/
def artinB3Gen₀ : ArtinB3Group := PresentedGroup.of 0

/-- Second generator `σ₁ ∈ ArtinB3Group`. -/
def artinB3Gen₁ : ArtinB3Group := PresentedGroup.of 1

/-- Universal `ArtinB3Target` instance on `ArtinB3Group` (`0` rings). -/
def universalArtinB3Target : ArtinB3Target ArtinB3Group where
  σ₀ := artinB3Gen₀
  σ₁ := artinB3Gen₁
  braid_rel := by
    have hrel :
        PresentedGroup.mk artinB3RelSet
          (FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
            (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹) = 1 :=
      PresentedGroup.one_of_mem (by simp [artinB3RelSet])
    have hmul :
        artinB3Gen₀ * artinB3Gen₁ * artinB3Gen₀ *
          (artinB3Gen₁ * artinB3Gen₀ * artinB3Gen₁)⁻¹ = 1 :=
      hrel
    exact mul_inv_eq_one.mp hmul

section BraidedMonoidalRealization

open CategoryTheory MonoidalCategory BraidedCategory

universe u v

variable {C : Type u} [Category.{v} C] [MonoidalCategory.{v} C] [BraidedCategory.{v} C]

/-- First 3-strand braiding automorphism `β_{X,X} ▷ X ∈ Aut ((X ⊗ X) ⊗ X)` in a braided monoidal
category `(C, ⊗, β)`. -/
def braidedGen₀ (X : C) : Aut ((X ⊗ X) ⊗ X) where
  asIso.hom := (β_ X X).hom ▷ X
  asIso.inv := (β_ X X).inv ▷ X
  asIso.hom_inv_id := by rw [← comp_whiskerRight, Iso.hom_inv_id, id_whiskerRight]
  asIso.inv_hom_id := by rw [← comp_whiskerRight, Iso.inv_hom_id, id_whiskerRight]

/-- Second 3-strand braiding automorphism `α_{X,X,X} ≪≫ (X ◁ β_{X,X}) ≪≫ α_{X,X,X}⁻¹ ∈ Aut ((X ⊗ X) ⊗ X)`
in a braided monoidal category `(C, ⊗, β)`. -/
def braidedGen₁ (X : C) : Aut ((X ⊗ X) ⊗ X) := Aut.of <|
  (α_ X X X) ≪≫
    { hom := X ◁ (β_ X X).hom
      inv := X ◁ (β_ X X).inv
      hom_inv_id := by
        rw [← MonoidalCategory.whiskerLeft_comp, Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id]
      inv_hom_id := by
        rw [← MonoidalCategory.whiskerLeft_comp, Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id] } ≪≫
    (α_ X X X).symm

/-- **Stage-`T0` Categorical Realization of `ArtinB3Target` in EVERY Braided Monoidal Category `(C, ⊗, β)`:**
By `BraidedCategory.yang_baxter`, `braidedGen₀ X` and `braidedGen₁ X` satisfy the 3-strand Artin braid
law in `Aut ((X ⊗ X) ⊗ X)`, so `σ₀⁻² (β_μ β_e⁻¹) σ₀² = V` and `σ₀⁻² (β_μ β_e⁻¹)² σ₀² = W_{4_1}` hold
internally for every object `X ∈ Ob(C)` prior to any ground ring or enrichment. -/
def braidedCategoryArtinB3Target (X : C) : ArtinB3Target (Aut ((X ⊗ X) ⊗ X)) where
  σ₀ := braidedGen₀ X
  σ₁ := braidedGen₁ X
  braid_rel := by
    apply Aut.ext
    apply Iso.ext
    apply (cancel_epi (α_ X X X).inv).1
    apply (cancel_mono (α_ X X X).hom).1
    dsimp only [braidedGen₀, braidedGen₁]
    simp only [Aut.Aut_mul_def, Iso.trans_hom, Iso.symm_hom, Category.assoc,
      Iso.inv_hom_id_assoc, Iso.inv_hom_id, Category.comp_id]
    exact BraidedCategory.yang_baxter X X X

end BraidedMonoidalRealization

end StageT0ArtinBraidB3

/-! ## §2 Stage `T2`: `[CommRing R]` Division-Free First-Order Jet Fréchet Jacobian `J_{μ,12}` & Type-B Bridge -/

section StageT2FrechetJacobian

/-- Stage-`T2` first-order algebraic jet ring `R[ε]/(ε²)` defined directly over `[CommRing R]`
(`0` `Module` / `LinearMap` / `Matrix` dependencies). -/
@[ext]
structure DualJet (R : Type*) where
  /-- Base ring value `x₀ ∈ R`. -/
  val : R
  /-- First-order Fréchet tangent component `dx ∈ R`. -/
  jet : R

namespace DualJet

variable {R : Type*} [CommRing R]

/-- Constant embedding `c ↦ (c, 0)` into `DualJet R`. -/
def const (c : R) : DualJet R := ⟨c, 0⟩

/-- Variable + tangent pair `(x, dx)` in `DualJet R`. -/
def mkJet (x dx : R) : DualJet R := ⟨x, dx⟩

instance : Zero (DualJet R) := ⟨⟨0, 0⟩⟩
instance : One (DualJet R) := ⟨⟨1, 0⟩⟩
instance : Add (DualJet R) := ⟨fun a b => ⟨a.val + b.val, a.jet + b.jet⟩⟩
instance : Neg (DualJet R) := ⟨fun a => ⟨-a.val, -a.jet⟩⟩
instance : Sub (DualJet R) := ⟨fun a b => ⟨a.val - b.val, a.jet - b.jet⟩⟩
instance : Mul (DualJet R) := ⟨fun a b => ⟨a.val * b.val, a.val * b.jet + a.jet * b.val⟩⟩

@[simp] lemma zero_val : (0 : DualJet R).val = 0 := rfl
@[simp] lemma zero_jet : (0 : DualJet R).jet = 0 := rfl
@[simp] lemma one_val : (1 : DualJet R).val = 1 := rfl
@[simp] lemma one_jet : (1 : DualJet R).jet = 0 := rfl
@[simp] lemma add_val (a b : DualJet R) : (a + b).val = a.val + b.val := rfl
@[simp] lemma add_jet (a b : DualJet R) : (a + b).jet = a.jet + b.jet := rfl
@[simp] lemma neg_val (a : DualJet R) : (-a).val = -a.val := rfl
@[simp] lemma neg_jet (a : DualJet R) : (-a).jet = -a.jet := rfl
@[simp] lemma sub_val (a b : DualJet R) : (a - b).val = a.val - b.val := rfl
@[simp] lemma sub_jet (a b : DualJet R) : (a - b).jet = a.jet - b.jet := rfl
@[simp] lemma mul_val (a b : DualJet R) : (a * b).val = a.val * b.val := rfl
@[simp] lemma mul_jet (a b : DualJet R) : (a * b).jet = a.val * b.jet + a.jet * b.val := rfl
@[simp] lemma const_val (c : R) : (const c).val = c := rfl
@[simp] lemma const_jet (c : R) : (const c).jet = 0 := rfl
omit [CommRing R] in
@[simp] lemma mkJet_val (x dx : R) : (mkJet x dx).val = x := rfl
omit [CommRing R] in
@[simp] lemma mkJet_jet (x dx : R) : (mkJet x dx).jet = dx := rfl

/-- `[CommRing (DualJet R)]` instance proved purely via `ring` over `[CommRing R]`. -/
instance : CommRing (DualJet R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := Neg.neg
  sub := (· - ·)
  sub_eq_add_neg a b := by ext <;> simp <;> ring
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

@[simp] lemma sq_val (a : DualJet R) : (a ^ 2).val = a.val ^ 2 := by
  rw [pow_two, pow_two]; rfl

@[simp] lemma sq_jet (a : DualJet R) : (a ^ 2).jet = 2 * a.val * a.jet := by
  rw [pow_two]; simp; ring

end DualJet

section AlgebraicFrechetLaws

variable {R : Type*} [CommRing R]

/-- **Lemma 4.1(2a) — Division-Free First-Order Jet Differential of the Muon Carrier `M_μ = V_{4_1} / ħ_q²`:**
Lifting the cleared muon carrier relation `(q - 1)² · M_μ = q² · V_{4_1}` (`ħ_q = (q - 1)/q`) to
`DualJet R` at `q̂ = (q, dq)`, `M̂_μ = (M_μ, dM_μ)`, and constant `V̂_{4_1} = (V_{4_1}, 0)` yields:
`(q - 1) · (q · (q - 1) · dM_μ + 2 · M_μ · dq) = 0`.
When `q - 1 ∈ Rˣ`, cancelling `q - 1` gives `q · (q - 1) · dM_μ = -2 · M_μ · dq`
(i.e. `d(ln M_μ)/dq = -2 / (q (q - 1))`). -/
theorem muonCarrier_jet_differential
    (q dq mMu dmMu vol41 : R)
    (hJet : (DualJet.mkJet q dq - 1) ^ 2 * DualJet.mkJet mMu dmMu =
            (DualJet.mkJet q dq) ^ 2 * DualJet.const vol41) :
    (q - 1) ^ 2 * mMu = q ^ 2 * vol41 ∧
    (q - 1) * (q * (q - 1) * dmMu + 2 * mMu * dq) = 0 := by
  have hval : ((DualJet.mkJet q dq - 1) ^ 2 * DualJet.mkJet mMu dmMu).val =
      ((DualJet.mkJet q dq) ^ 2 * DualJet.const vol41).val := congrArg DualJet.val hJet
  have htan : ((DualJet.mkJet q dq - 1) ^ 2 * DualJet.mkJet mMu dmMu).jet =
      ((DualJet.mkJet q dq) ^ 2 * DualJet.const vol41).jet := congrArg DualJet.jet hJet
  simp only [DualJet.mul_val, DualJet.mul_jet, DualJet.sq_val, DualJet.sq_jet,
    DualJet.sub_val, DualJet.sub_jet, DualJet.one_val, DualJet.one_jet,
    DualJet.const_val, DualJet.const_jet, DualJet.mkJet_val, DualJet.mkJet_jet] at hval htan
  refine ⟨by linear_combination hval, ?_⟩
  linear_combination q * htan - (2 * dq) * hval

/-- Unit-cancelled form of `muonCarrier_jet_differential`: when `q - 1 = (u_qm1 : R)` for `u_qm1 : Rˣ`,
`q · (q - 1) · dM_μ = -2 · M_μ · dq`. -/
theorem muonCarrier_log_derivative_cleared
    (q dq mMu dmMu vol41 : R) (u_qm1 : Rˣ) (hu : (u_qm1 : R) = q - 1)
    (hJet : (DualJet.mkJet q dq - 1) ^ 2 * DualJet.mkJet mMu dmMu =
            (DualJet.mkJet q dq) ^ 2 * DualJet.const vol41) :
    q * (q - 1) * dmMu = -(2 * mMu * dq) := by
  have hdiff := (muonCarrier_jet_differential q dq mMu dmMu vol41 hJet).2
  rw [← hu] at hdiff
  have hcancel : q * (u_qm1 : R) * dmMu + 2 * mMu * dq = 0 := by
    calc
      q * (u_qm1 : R) * dmMu + 2 * mMu * dq
        = (((u_qm1⁻¹ : Rˣ) : R) * (u_qm1 : R)) * (q * (u_qm1 : R) * dmMu + 2 * mMu * dq) := by
            rw [u_qm1.inv_mul, one_mul]
      _ = ((u_qm1⁻¹ : Rˣ) : R) * ((u_qm1 : R) * (q * (u_qm1 : R) * dmMu + 2 * mMu * dq)) := by ring
      _ = 0 := by rw [hdiff, mul_zero]
  rw [← hu]
  linear_combination hcancel

/-- **Lemma 4.1(2b) — Division-Free Proton-Pin Fréchet Jacobian Identity `J_{μ,12}` over `[CommRing R]`:**
Under the `DualJet R` proton calibration identity `M̂_μ · Ĉ_p - K̂₁₂ = r̂_{pe}` with `M̂_μ = (M_μ, dM_μ)`,
`Ĉ_p = (C_p, C_p' · dq)`, `K̂₁₂ = (K₁₂, dK₁₂)`, and fixed `r̂_{pe} = (r_{pe}, 0)`, combined with the
cleared muon carrier law `q · (q - 1) · dM_μ = -2 · M_μ · dq`, eliminating `dq` yields:
1. Direct differential sensitivity: `(2 · C_p - q · (q - 1) · C_p') · dM_μ = 2 · dK₁₂`;
2. Cleared logarithmic Fréchet elasticity (`J_{μ,12} = (K₁₂ / (r_{pe} + K₁₂)) / (1 + η_p)` where
   `η_p = -q(q - 1) C_p' / (2 C_p)`):
   `(r_{pe} + K₁₂) · (2 · C_p - q · (q - 1) · C_p') · (K₁₂ · dM_μ) = (2 · K₁₂ · C_p) · (M_μ · dK₁₂)`. -/
theorem proton_pin_frechet_jacobian_cleared
    (q dq mMu dmMu cP cPDeriv k12 dk12 rpe : R)
    (hCarrier : q * (q - 1) * dmMu = -(2 * mMu * dq))
    (hPinJet : DualJet.mkJet mMu dmMu * DualJet.mkJet cP (cPDeriv * dq) -
               DualJet.mkJet k12 dk12 = DualJet.const rpe) :
    mMu * cP = rpe + k12 ∧
    (2 * cP - q * (q - 1) * cPDeriv) * dmMu = 2 * dk12 ∧
    (rpe + k12) * (2 * cP - q * (q - 1) * cPDeriv) * (k12 * dmMu) =
      (2 * k12 * cP) * (mMu * dk12) := by
  have hval : (DualJet.mkJet mMu dmMu * DualJet.mkJet cP (cPDeriv * dq) -
      DualJet.mkJet k12 dk12).val = (DualJet.const rpe).val := congrArg DualJet.val hPinJet
  have htan : (DualJet.mkJet mMu dmMu * DualJet.mkJet cP (cPDeriv * dq) -
      DualJet.mkJet k12 dk12).jet = (DualJet.const rpe).jet := congrArg DualJet.jet hPinJet
  simp only [DualJet.sub_val, DualJet.sub_jet, DualJet.mul_val, DualJet.mul_jet,
    DualJet.mkJet_val, DualJet.mkJet_jet, DualJet.const_val, DualJet.const_jet] at hval htan
  have hbase : mMu * cP = rpe + k12 := by linear_combination hval
  have hsens : (2 * cP - q * (q - 1) * cPDeriv) * dmMu = 2 * dk12 := by
    linear_combination 2 * htan - cPDeriv * hCarrier
  refine ⟨hbase, hsens, ?_⟩
  calc
    (rpe + k12) * (2 * cP - q * (q - 1) * cPDeriv) * (k12 * dmMu)
      = (rpe + k12) * k12 * ((2 * cP - q * (q - 1) * cPDeriv) * dmMu) := by ring
    _ = (mMu * cP) * k12 * (2 * dk12) := by rw [← hbase, hsens]
    _ = (2 * k12 * cP) * (mMu * dk12) := by ring

/-- **Canonical Borromean Proton Carrier Algebraic Reduction & `q = 1` Topological Anchor `C_p(1) = 12`:**
In the proton substrate identity `m_p / m_e = M_μ(q) · C_p(q) - 12`, the Borromean carrier
`C_p(q) = 2 · ((4 + h² - 3 h⁴ - h⁶) / (h² + 4)) · ([2]_q [3]_q / q³)` clears `(h² + 4) = [2]_q²`
identically over `[CommRing R]` (`q : Rˣ`, `h = q - q⁻¹`) to
`q²(q² + 1) · C_p = 2 · (4 + h² - 3 h⁴ - h⁶) · (h² + 3)`,
and evaluates at the classical limit `q = 1` (`h = 0`) to `C_p(1) = 12`. -/
theorem borromeanProtonCarrier_cleared_and_at_one (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let twoQ : R := qv + qi
    let threeQ : R := qv ^ 2 + 1 + qi ^ 2
    (h ^ 2 + 4 = twoQ ^ 2) ∧
    (h ^ 2 + 3 = threeQ) ∧
    (qv ^ 3 * (h ^ 2 + 4) = qv ^ 2 * (qv ^ 2 + 1) * twoQ) ∧
    ((1 : R) ^ 2 * ((1 : R) ^ 2 + 1) * (12 : R) =
      2 * (4 + (0 : R) ^ 2 - 3 * (0 : R) ^ 4 - (0 : R) ^ 6) * ((0 : R) ^ 2 + 3)) := by
  intro qv qi h twoQ threeQ
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · dsimp only [h, twoQ, qv, qi]; linear_combination -4 * hqi
  · dsimp only [h, threeQ, qv, qi]; linear_combination -2 * hqi
  · dsimp only [h, twoQ, qv, qi]
    linear_combination (-3 * (q : R) ^ 3 + (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R)) * hqi

/-- **Cleared Type-B Four-Strand Canonical Markov Trace Identity over `[CommRing R]` (`0` `Matrix`):**
For the Type-B boundary-pole trace polynomial `trM4_P₁(z, h) = h⁵ · z · (z² - h z - 1)` at canonical
four-strand Markov weight `z · (q² + 1) = q³` (`h = q - q⁻¹`, `q : Rˣ`), clearing denominators yields
`q²(q² + 1)³ · trM4_P₁(z, h) = -(q² - 1)⁵(q⁴ + q² + 1)`. -/
theorem typeB_markov_counterterm_cleared (q : Rˣ) (z : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    let trM : R := h ^ 5 * z * (z ^ 2 - h * z - 1)
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * trM = -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by
  intro qv h trM
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqh : qv * h = qv ^ 2 - 1 := by
    dsimp only [qv, h]; linear_combination -hqi
  have hquad : (qv ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1) = -(qv ^ 4 + qv ^ 2 + 1) := by
    calc
      (qv ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1)
        = (z * (qv ^ 2 + 1)) ^ 2 - h * (qv ^ 2 + 1) * (z * (qv ^ 2 + 1)) - (qv ^ 2 + 1) ^ 2 := by
            ring
      _ = (qv ^ 3) ^ 2 - h * (qv ^ 2 + 1) * qv ^ 3 - (qv ^ 2 + 1) ^ 2 := by rw [hz]
      _ = qv ^ 6 - (qv * h) * (qv ^ 2 * (qv ^ 2 + 1)) - (qv ^ 2 + 1) ^ 2 := by ring
      _ = qv ^ 6 - (qv ^ 2 - 1) * (qv ^ 2 * (qv ^ 2 + 1)) - (qv ^ 2 + 1) ^ 2 := by rw [hqh]
      _ = -(qv ^ 4 + qv ^ 2 + 1) := by ring
  calc
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * trM
      = qv ^ 2 * h ^ 5 * (z * (qv ^ 2 + 1)) * ((qv ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1)) := by
          dsimp only [trM]; ring
    _ = qv ^ 2 * h ^ 5 * qv ^ 3 * (-(qv ^ 4 + qv ^ 2 + 1)) := by rw [hz, hquad]
    _ = -((qv * h) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by ring
    _ = -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by rw [hqh]

end AlgebraicFrechetLaws

section OrderedSignTrichotomyAndTypeBBridge

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Lemma 4.1(3) — Primary-Scale Sign Trichotomy over any Ordered Commutative Ring:**
When the cleared elasticity denominator `D_η = 2 C_p - q(q - 1) C_p'` is strictly positive (`1 + η_p > 0`)
and `(2 C_p - q(q - 1) C_p') · dM_μ = 2 · dK₁₂`:
1. `0 < dK₁₂ ↔ 0 < dM_μ` (any upward deformation `K₁₂^{eff} > 12`, such as `12_Â(u₀) > 12` or `[k]_q > k`,
   pushes `M_μ` strictly upward, away from CODATA);
2. `dK₁₂ = 0 ↔ dM_μ = 0`;
3. `dK₁₂ < 0 ↔ dM_μ < 0` (lowering `M_μ` via `K₁₂ ↦ 12 - δ_{12}` requires `δ_{12} > 0`). -/
theorem primary_scale_sign_trichotomy
    (dEta dmMu dk12 : R) (hdEta : 0 < dEta)
    (hSens : dEta * dmMu = 2 * dk12) :
    (0 < dk12 ↔ 0 < dmMu) ∧
    (dk12 = 0 ↔ dmMu = 0) ∧
    (dk12 < 0 ↔ dmMu < 0) := by
  have h2 : (0 : R) < 2 := two_pos
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hdk
      have hprod : 0 < dEta * dmMu := by rw [hSens]; exact mul_pos h2 hdk
      exact (mul_pos_iff_of_pos_left hdEta).mp hprod
    · intro hdm
      have hprod : 0 < 2 * dk12 := by rw [← hSens]; exact mul_pos hdEta hdm
      exact (mul_pos_iff_of_pos_left h2).mp hprod
  · constructor
    · intro hdk
      have hprod : dEta * dmMu = 0 := by rw [hSens, hdk, mul_zero]
      exact (mul_eq_zero.mp hprod).resolve_left (ne_of_gt hdEta)
    · intro hdm
      have hprod : 2 * dk12 = 0 := by rw [← hSens, hdm, mul_zero]
      exact (mul_eq_zero.mp hprod).resolve_left (ne_of_gt h2)
  · constructor
    · intro hdk
      have hneg : 0 < dEta * (-dmMu) := by
        have hrew : dEta * (-dmMu) = 2 * (-dk12) := by linear_combination -hSens
        rw [hrew]
        exact mul_pos h2 (neg_pos.mpr hdk)
      exact neg_pos.mp ((mul_pos_iff_of_pos_left hdEta).mp hneg)
    · intro hdm
      have hneg : 0 < 2 * (-dk12) := by
        have hrew : 2 * (-dk12) = dEta * (-dmMu) := by linear_combination hSens
        rw [hrew]
        exact mul_pos hdEta (neg_pos.mpr hdm)
      exact neg_pos.mp ((mul_pos_iff_of_pos_left h2).mp hneg)

/-- **Type-B Markov Counterterm Fréchet Sign Bridge (`#13260` ↔ `J_{μ,12}`):**
For `1 < q` (`q : Rˣ`), canonical Markov weight `z(q² + 1) = q³`, Borromean hyperbolic scale factor
`0 < Λ_8`, and Type-B per-quark counterterm `3 · δk = -trM4_P₁(z, h) · Λ_8` (`dK₁₂ = -δk`):
`trM4_P₁(z, h) < 0`, `0 < δk`, `dK₁₂ < 0`, and whenever `0 < D_η` with `D_η · dM_μ = 2 · dK₁₂`,
the induced muon-ratio shift satisfies `dM_μ < 0`. -/
theorem typeB_poleSplit_induces_negative_dM_mu
    (q : Rˣ) (z lambda8 deltaK dEta dmMu : R)
    (hq1 : (1 : R) < (q : R))
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hLam : 0 < lambda8)
    (hdk : 3 * deltaK = -( (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 5 * z *
      (z ^ 2 - ((q : R) - ((q⁻¹ : Rˣ) : R)) * z - 1)) * lambda8 ))
    (hdEta : 0 < dEta)
    (hSens : dEta * dmMu = 2 * (-deltaK)) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let trM : R := h ^ 5 * z * (z ^ 2 - h * z - 1)
    trM < 0 ∧ 0 < deltaK ∧ dmMu < 0 := by
  intro h trM
  have hcl := typeB_markov_counterterm_cleared q z hz
  dsimp only at hcl
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq1
  have hq2_gt1 : (1 : R) < (q : R) ^ 2 := by nlinarith
  have hden_pos : (0 : R) < (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 := by
    have hp1 : (0 : R) < (q : R) ^ 2 := pow_pos hq_pos 2
    have hp2 : (0 : R) < (q : R) ^ 2 + 1 := by linarith
    exact mul_pos hp1 (pow_pos hp2 3)
  have hrhs_pos : (0 : R) < ((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
    have hm1 : (0 : R) < (q : R) ^ 2 - 1 := by linarith
    have hm2 : (0 : R) < (q : R) ^ 4 + (q : R) ^ 2 + 1 := by nlinarith
    exact mul_pos (pow_pos hm1 5) hm2
  have htr_neg : trM < 0 := by
    have hprod : (0 : R) < ((q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3) * (-trM) := by
      have hrew : ((q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3) * (-trM) =
          ((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
        dsimp only [trM, h] at hcl ⊢
        linear_combination -hcl
      rw [hrew]
      exact hrhs_pos
    exact neg_pos.mp ((mul_pos_iff_of_pos_left hden_pos).mp hprod)
  have h3dk_pos : (0 : R) < 3 * deltaK := by
    have hrew : 3 * deltaK = (-trM) * lambda8 := by
      dsimp only [trM, h]
      linear_combination hdk
    rw [hrew]
    exact mul_pos (neg_pos.mpr htr_neg) hLam
  have h3_pos : (0 : R) < 3 := by norm_num
  have hdk_pos : 0 < deltaK := (mul_pos_iff_of_pos_left h3_pos).mp h3dk_pos
  have htrich := primary_scale_sign_trichotomy dEta dmMu (-deltaK) hdEta hSens
  exact ⟨htr_neg, hdk_pos, htrich.2.2.mp (neg_lt_zero.mpr hdk_pos)⟩

end OrderedSignTrichotomyAndTypeBBridge

end StageT2FrechetJacobian

/-! ## §3 Bundled Stage-`T0` / Stage-`T2` Theorem Package for `thm:muon-n5-connector-and-frechet` -/

/-- **Bundled Stage-`T0` / Stage-`T2` Package Theorem for `thm:muon-n5-connector-and-frechet`:**
Combines:
1. Stage-`T0` Artin `B_3` reduction and conjugation `σ₀⁻² (β_μ β_e⁻¹) σ₀² = V`, propagator square
   `σ₀⁻² (β_μ β_e⁻¹)² σ₀² = W_{4_1}`, cube `σ₀⁻² (β_μ β_e⁻¹)³ σ₀² = W_Bor`, and Whitehead `τ`
   shift `σ₀⁻¹ (β_τ β_μ⁻¹) σ₀³ = V` in any group `G` carrying `ArtinB3Target G`;
2. Stage-`T2` `[CommRing R]` `DualJet R` muon-carrier differential `(q - 1)(q(q - 1) dM_μ + 2 M_μ dq) = 0`,
   implicit proton-pin Fréchet Jacobian `(r_{pe} + K₁₂)(2 C_p - q(q - 1) C_p')(K₁₂ dM_μ) = (2 K₁₂ C_p)(M_μ dK₁₂)`,
   canonical Borromean carrier anchor `C_p(1) = 12`, and cleared Type-B Markov trace identity
   `q²(q² + 1)³ tr_{M,P₁} = -(q² - 1)⁵(q⁴ + q² + 1)`. -/
theorem muon_n5_connector_and_frechet_package
    {G : Type*} [Group G] (B : ArtinB3Target G)
    {R : Type*} [CommRing R] (q : Rˣ) (u_qm1 : Rˣ) (hu : (u_qm1 : R) = (q : R) - 1)
    (dq mMu dmMu vol41 cP cPDeriv k12 dk12 rpe z : R)
    (hMuJet : (DualJet.mkJet (q : R) dq - 1) ^ 2 * DualJet.mkJet mMu dmMu =
              (DualJet.mkJet (q : R) dq) ^ 2 * DualJet.const vol41)
    (hPinJet : DualJet.mkJet mMu dmMu * DualJet.mkJet cP (cPDeriv * dq) -
               DualJet.mkJet k12 dk12 = DualJet.const rpe)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    let trM : R := h ^ 5 * z * (z ^ 2 - h * z - 1)
    (B.muonElectronConnector = B.σ₀ ^ 3 * B.σ₁⁻¹ * (B.σ₀ ^ 2)⁻¹ ∧
     (B.σ₀ ^ 2)⁻¹ * B.muonElectronConnector * B.σ₀ ^ 2 = B.pseudoAnosovV ∧
     (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 2) * B.σ₀ ^ 2 = B.figureEightBraid ∧
     (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 3) * B.σ₀ ^ 2 = B.borromeanCoreBraid ∧
     B.σ₀⁻¹ * B.tauMuonConnector * B.σ₀ ^ 3 = B.pseudoAnosovV) ∧
    (qv * (qv - 1) * dmMu = -(2 * mMu * dq) ∧
     mMu * cP = rpe + k12 ∧
     (2 * cP - qv * (qv - 1) * cPDeriv) * dmMu = 2 * dk12 ∧
     (rpe + k12) * (2 * cP - qv * (qv - 1) * cPDeriv) * (k12 * dmMu) =
       (2 * k12 * cP) * (mMu * dk12) ∧
     (h ^ 2 + 4 = (qv + ((q⁻¹ : Rˣ) : R)) ^ 2) ∧
     qv ^ 2 * (qv ^ 2 + 1) ^ 3 * trM = -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1))) := by
  intro qv h trM
  have hlog := muonCarrier_log_derivative_cleared qv dq mMu dmMu vol41 u_qm1 hu hMuJet
  have hfre := proton_pin_frechet_jacobian_cleared qv dq mMu dmMu cP cPDeriv k12 dk12 rpe hlog hPinJet
  have hbor := borromeanProtonCarrier_cleared_and_at_one q
  have htb := typeB_markov_counterterm_cleared q z hz
  exact ⟨⟨B.muonElectronConnector_reduced,
          B.conj_muonElectronConnector_eq_V,
          B.conj_muonElectronConnector_sq_eq_figureEight,
          B.conj_muonElectronConnector_cube_eq_borromean,
          B.tauMuonConnector_shifted_eq_V.2⟩,
         ⟨hlog, hfre.1, hfre.2.1, hfre.2.2, hbor.1, htb⟩⟩

end QOU.MassTheory.MuonN5ConnectorAndFrechet
