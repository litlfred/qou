import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleHexagon
import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelFive
import QOU.MassTheory.BraidedStrands
import BraidKnotOctonion.MassTraceMarkov
import HeckeTemperleyLieb.BraidGroup
import Mathlib.Algebra.RingQuot
import Mathlib.CategoryTheory.Endomorphism

set_option autoImplicit false

/-!
# Algebraic `h`-Adic `sl₂` Drinfeld–Kohno Braid Representation, Hecke Quadratic, and Mass-Trace Identity

Bean `qou-5ufw` (epic `qou-dk7p`, Goal #1 multiplicative-integral / Markov mass trace without
continuous KZ ODEs).

Everything in this module is pure algebra over `[CommRing k] [Algebra ℚ k]` and
`TruncQ N = ℚ[X]/(X^N)` (`0` `ℝ`/`ℂ`, `0` ODEs, `0` duals/`Coev`, `0 sorry`):

1. **Categorical `h`-Adic Braid Group Action (`§1`–`§2`):**
   - `tensorPowLeft`, `genAut`, and `hadicBraidRep : BraidGroup m →* Aut (tensorPowLeft P X m)`
     constructed directly from `Rep.braided P` (`ModuleHexagon.lean`) and the categorical coherence
     theorems `strand_braid` / `strand_far` (`QOU.Mass.BraidedStrands`), using zero duals and zero
     coevaluation.
   - `strand_hecke_quad_alg`, propagating any two-strand quadratic `(g - q • 1)(g + q⁻¹ • 1) = 0`
     to all `m` Artin generators on `m + 1` strands over `[CommRing k]`.

2. **Algebraic `U(sl₂)` Split-Casimir Datum & Hecke Quadratic (`§3`):**
   - Constructs `Usl2 k` via `RingQuot`, instantiates `sl2CasimirData k : CasimirData k (Usl2 k)`
     with split Casimir `t = e ⊗ f + f ⊗ e + (1/2) h ⊗ h`, `sl2CounitData k`, and the fundamental
     module `sl2FundRep k` on `V = Fin 2 → k`, proving `ρ_{V⊗V}(t) = P - (1/2) id`.
   - Proves `hadicKZBraidGen_hecke_quad`: for `E = expHalfTrunc M` and `c ^ M = 0`, the rescaled
     generator `g = s_M • (genAut P (sl2FundRep k) m j).hom.f` (`s_M = expTrunc M (c/4)`,
     `q_M = expTrunc M (c/2)`, `q_M⁻¹ = expTrunc M (-c/2)`) satisfies
     `(g - q_M • 1) * (g + q_M⁻¹ • 1) = 0`.

3. **Nilpotent Hochschild Averaging Intertwiner & Mass-Trace Theorem over `TruncQ N` (`§4`–`§6`):**
   - Identifies `(tensorPowLeft P (sl2FundRep k) m).V ≃ₗ[k] ((Fin (m + 1) → Fin 2) → k)`, proves
     Hamming-weight conservation of `hadicKZBraidMat` from Cartan `sl2H`-equivariance in `Rep`,
     proves finiteness of the symmetric Coxeter quotient `SymQuot m` of `BraidGroup m` by `σ_j² = 1`,
     and lifts the `h = 0` symmetric-group coincidence (`rCheck 1 1 = flip`) to an invertible
     Hamming-weight-preserving intertwiner over `TruncQ N = ℚ[X]/(X^N)` by inductive Hochschild
     1-cocycle averaging over `SymQuot m`.
   - Proves `hadic_braidTrace_eq_kz_and_hol` at general `N`, and instantiates it unconditionally
     for all `N ≤ 5` (`hadic_braidTrace_eq_kz_and_hol_level_le_five`) via `ExplicitLevelFive.assocU4_five`.

## References

- Ref: [drinfeld1990] V. G. Drinfeld, *Quasi-Hopf algebras*, Leningrad Math. J. 1 (1990), 1419–1457.
- Ref: [kohno1987] T. Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*,
  Ann. Inst. Fourier 37 (1987), 139–160.
- Ref: [barnatan1995] D. Bar-Natan, *On the Vassiliev knot invariants*, Topology 34 (1995), 423–472.
- Ref: [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer (1995).
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open scoped TensorProduct BigOperators
open CategoryTheory MonoidalCategory
open QOU.BraidsAndKnots.RationalAssociator
open QOU.MathlibExt.Braid
open QOU.Mass.BraidedStrands

/-! ## §1. Categorical Braid Group Action `hadicBraidRep` from `Rep.braided P` -/

section CategoricalBraidRep

section GeneralMonoidal

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- `strand` of an isomorphism `e : V ⊗ V ≅ V ⊗ V` composed with `strand` of `e.inv` is `𝟙`. -/
theorem strand_hom_comp_inv (V : C) (e : V ⊗ V ≅ V ⊗ V) :
    ∀ (n i : ℕ), strand V e.hom n i ≫ strand V e.inv n i = 𝟙 (tpow V n)
  | 0, _ => Category.id_comp _
  | 1, _ => Category.id_comp _
  | n + 2, i => by
    by_cases hi : i = n
    · subst hi
      simp only [strand, ↓reduceIte, lastPair, Category.assoc, Iso.inv_hom_id_assoc]
      rw [← MonoidalCategory.whiskerLeft_comp_assoc, e.hom_inv_id,
        MonoidalCategory.whiskerLeft_id, Category.id_comp, Iso.hom_inv_id]
    · simp only [strand, hi, ↓reduceIte, ← comp_whiskerRight,
        strand_hom_comp_inv V e (n + 1) i, MonoidalCategory.id_whiskerRight]
      rfl

/-- Local 2-strand isomorphism `e : V ⊗ V ≅ V ⊗ V` embedded at strands `i, i + 1` of `tpow V n`
    as an object automorphism in `Aut (tpow V n)` (zero duals, zero coevaluation). -/
def strandIso (V : C) (e : V ⊗ V ≅ V ⊗ V) (n i : ℕ) : Aut (tpow V n) where
  hom := strand V e.hom n i
  inv := strand V e.inv n i
  hom_inv_id := strand_hom_comp_inv V e n i
  inv_hom_id := strand_hom_comp_inv V e.symm n i

@[simp]
theorem strandIso_hom (V : C) (e : V ⊗ V ≅ V ⊗ V) (n i : ℕ) :
    (strandIso V e n i).hom = strand V e.hom n i := rfl

@[simp]
theorem strandIso_inv (V : C) (e : V ⊗ V ≅ V ⊗ V) (n i : ℕ) :
    (strandIso V e n i).inv = strand V e.inv n i := rfl

omit [MonoidalCategory C] in
private theorem aut_comm_rel_of_hom {Z : C} {a b : Aut Z}
    (h : a.hom ≫ b.hom = b.hom ≫ a.hom) :
    a * b * a⁻¹ * b⁻¹ = 1 := by
  have hab : a * b = b * a := by
    ext
    simp only [Aut.Aut_mul_def, Iso.trans_hom]
    exact h.symm
  rw [hab]
  group

omit [MonoidalCategory C] in
private theorem aut_braid_rel_of_hom {Z : C} {a b : Aut Z}
    (h : a.hom ≫ b.hom ≫ a.hom = b.hom ≫ a.hom ≫ b.hom) :
    a * b * a * (b * a * b)⁻¹ = 1 := by
  have haba : a * b * a = b * a * b := by
    ext
    simp only [Aut.Aut_mul_def, Iso.trans_hom]
    exact h
  rw [haba, mul_inv_cancel]

end GeneralMonoidal

private theorem presentedGroup_eq_of_mul_inv_mem {α : Type*} {rels : Set (FreeGroup α)}
    {u v : FreeGroup α} (h : u * v⁻¹ ∈ rels) :
    (QuotientGroup.mk u : PresentedGroup rels) = QuotientGroup.mk v := by
  apply eq_of_mul_inv_eq_one
  rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, QuotientGroup.eq_one_iff]
  exact Subgroup.subset_normalClosure h

theorem braidGroup_induction {m : ℕ} {P : BraidGroup m → Prop}
    (h1 : P 1)
    (hgen : ∀ j : Fin m, P (σ j))
    (hinv : ∀ j : Fin m, P (σ j)⁻¹)
    (hmul : ∀ x y : BraidGroup m, P x → P y → P (x * y)) :
    ∀ β : BraidGroup m, P β := by
  intro β
  obtain ⟨w, rfl⟩ : ∃ w : FreeGroup (Fin m), (QuotientGroup.mk w : BraidGroup m) = β :=
    QuotientGroup.mk_surjective β
  induction w using FreeGroup.induction_on with
  | C1 => exact h1
  | of j => exact hgen j
  | inv_of j _ =>
    change P ((QuotientGroup.mk (FreeGroup.of j) : BraidGroup m))⁻¹
    exact hinv j
  | mul u v hu hv =>
    change P ((QuotientGroup.mk u : BraidGroup m) * (QuotientGroup.mk v : BraidGroup m))
    exact hmul _ _ hu hv

universe u w

variable {k : Type u} {A : Type w} [CommRing k] [Algebra ℚ k] [Ring A] [Algebra k A]
  [Algebra ℚ A] [IsScalarTower ℚ k A] {D : CasimirData k A}

/-- Left-associated `(m + 1)`-strand tensor power `((𝟙 ⊗ X) ⊗ ⋯) ⊗ X` in `Rep.monoidal P.toAssocData`. -/
noncomputable def tensorPowLeft (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) :
    Rep.{u, w, u} D :=
  letI := Rep.monoidal P.toAssocData
  tpow X (m + 1)

/-- Elementary `i`-th braid-generator automorphism on `tensorPowLeft P X m` (`i : Fin m`)
    induced by `Rep.braided P`, using zero duals and zero `Coev`. -/
noncomputable def genAut (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) (i : Fin m) :
    Aut (tensorPowLeft P X m) :=
  letI := Rep.monoidal P.toAssocData
  letI := Rep.braided P
  strandIso X (β_ X X) (m + 1) (i : ℕ)

theorem genAut_eq (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) (i : Fin m) :
    genAut P X m i =
      (letI := Rep.monoidal P.toAssocData
       letI := Rep.braided P
       strandIso X (β_ X X) (m + 1) (i : ℕ)) := rfl

theorem genAut_relators (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) :
    ∀ r ∈ braidRelators m, (FreeGroup.lift (genAut P X m)) r = 1 := by
  letI := Rep.monoidal P.toAssocData
  letI := Rep.braided P
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    exact aut_comm_rel_of_hom (strand_far (β_ X X).hom (m + 1) i j hij (by omega))
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    exact aut_braid_rel_of_hom (braid_relation X (m + 1) i (by omega))

/-- **Algebraic `h`-adic Drinfeld–Kohno braid group representation**
    `BraidGroup m →* Aut (tensorPowLeft P X m)` built from `Rep.braided P` alone. -/
noncomputable def hadicBraidRep (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) :
    BraidGroup m →* Aut (tensorPowLeft P X m) :=
  PresentedGroup.toGroup (genAut_relators P X m)

@[simp]
theorem hadicBraidRep_σ (P : Rep.BraidData D) (X : Rep.{u, w, u} D) (m : ℕ) (i : Fin m) :
    hadicBraidRep P X m (σ i) = genAut P X m i :=
  PresentedGroup.toGroup.of _

end CategoricalBraidRep

/-! ## §2. `k`-Linear Endomorphism Bridge & `[CommRing k]` Quadratic Propagation -/

section RepLinearBridge

universe u w v

variable {k : Type u} {A : Type w} [CommRing k] [Algebra ℚ k] [Ring A] [Algebra k A]
  [Algebra ℚ A] [IsScalarTower ℚ k A] {D : CasimirData k A}

/-- Covariant group homomorphism `Aut X →* (Module.End k X.V)ˣ`
    (`(a * b : Aut X).hom.f = (b.hom ≫ a.hom).f = a.hom.f ∘ₗ b.hom.f`). -/
def repAutToEndUnits (X : Rep.{u, w, v} D) : Aut X →* (Module.End k X.V)ˣ where
  toFun u :=
    { val := u.hom.f
      inv := u.inv.f
      val_inv := congrArg Rep.Hom.f u.inv_hom_id
      inv_val := congrArg Rep.Hom.f u.hom_inv_id }
  map_one' := Units.ext rfl
  map_mul' _ _ := Units.ext rfl

/-- Left-whiskered `k`-algebra map `f ↦ id ⊗ f` on module endomorphisms. -/
noncomputable def lTensorEndAlgHom (M N : Type v) [AddCommGroup M] [Module k M]
    [AddCommGroup N] [Module k N] :
    Module.End k N →ₐ[k] Module.End k (M ⊗[k] N) where
  toFun f := TensorProduct.map LinearMap.id f
  map_one' := TensorProduct.map_id
  map_mul' f g := by
    change TensorProduct.map LinearMap.id (f ∘ₗ g) =
      (TensorProduct.map LinearMap.id f) ∘ₗ (TensorProduct.map LinearMap.id g)
    rw [← TensorProduct.map_comp, LinearMap.id_comp]
  map_zero' := TensorProduct.map_zero_right _
  map_add' f g := TensorProduct.map_add_right _ f g
  commutes' r := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
      TensorProduct.map_smul_right]
    exact congrArg (r • ·) TensorProduct.map_id

/-- Right-whiskered `k`-algebra map `f ↦ f ⊗ id` on module endomorphisms. -/
noncomputable def rTensorEndAlgHom (M N : Type v) [AddCommGroup M] [Module k M]
    [AddCommGroup N] [Module k N] :
    Module.End k M →ₐ[k] Module.End k (M ⊗[k] N) where
  toFun f := TensorProduct.map f LinearMap.id
  map_one' := TensorProduct.map_id
  map_mul' f g := by
    change TensorProduct.map (f ∘ₗ g) LinearMap.id =
      (TensorProduct.map f LinearMap.id) ∘ₗ (TensorProduct.map g LinearMap.id)
    rw [← TensorProduct.map_comp, LinearMap.id_comp]
  map_zero' := TensorProduct.map_zero_left _
  map_add' f g := TensorProduct.map_add_left f g _
  commutes' r := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
      TensorProduct.map_smul_left]
    exact congrArg (r • ·) TensorProduct.map_id

/-- Conjugation `g ↦ u⁻¹ * g * u` as a `k`-algebra endomorphism. -/
def conjByIsoEndAlgHom {X Y : Rep.{u, w, v} D} (e : X ≅ Y) :
    Module.End k Y.V →ₐ[k] Module.End k X.V where
  toFun g := e.inv.f ∘ₗ g ∘ₗ e.hom.f
  map_one' := by
    change e.inv.f ∘ₗ LinearMap.id ∘ₗ e.hom.f = LinearMap.id
    rw [LinearMap.id_comp]
    exact congrArg Rep.Hom.f e.hom_inv_id
  map_mul' g₁ g₂ := by
    have hmid : e.hom.f ∘ₗ e.inv.f = LinearMap.id := congrArg Rep.Hom.f e.inv_hom_id
    ext x
    simp only [Module.End.mul_apply, LinearMap.comp_apply]
    have hx := LinearMap.congr_fun hmid (g₂ (e.hom.f x))
    simpa only [LinearMap.comp_apply, LinearMap.id_apply] using congrArg (e.inv.f ∘ g₁) hx.symm
  map_zero' := by simp
  map_add' g₁ g₂ := by
    change e.inv.f ∘ₗ (g₁ + g₂) ∘ₗ e.hom.f = _
    simp only [LinearMap.add_comp, LinearMap.comp_add]
  commutes' r := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    change e.inv.f ∘ₗ (r • LinearMap.id) ∘ₗ e.hom.f = r • LinearMap.id
    rw [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.id_comp]
    exact congrArg (r • ·) (congrArg Rep.Hom.f e.hom_inv_id)

omit [Algebra ℚ k] [Algebra ℚ A] in
theorem eqToIso_conj_hom_f {X Y : Rep.{u, w, v} D} (h : X = Y) (u : X ≅ X) :
    (eqToIso h.symm ≪≫ u ≪≫ eqToIso h).hom.f =
      conjByIsoEndAlgHom (eqToIso h.symm) u.hom.f := by
  subst h
  rfl

omit [Algebra ℚ k] in
private theorem algHom_preserves_factored_quad {E₁ E₂ : Type*} [Ring E₁] [Algebra k E₁]
    [Ring E₂] [Algebra k E₂] (Φ : E₁ →ₐ[k] E₂) {q qi : k} {g : E₁}
    (hg : (g - q • 1) * (g + qi • 1) = 0) :
    (Φ g - q • 1) * (Φ g + qi • 1) = 0 := by
  have h1 : Φ (q • 1) = q • 1 := by rw [map_smul, map_one]
  have h2 : Φ (qi • 1) = qi • 1 := by rw [map_smul, map_one]
  calc (Φ g - q • 1) * (Φ g + qi • 1)
      = Φ ((g - q • 1) * (g + qi • 1)) := by rw [map_mul, map_sub, map_add, h1, h2]
    _ = 0 := by rw [hg, map_zero]

/-- Over any `[CommRing k]`, if `s • φ.f` satisfies `(g - q • 1)(g + qi • 1) = 0` on `X ⊗ X`,
    then `s • (strand X φ n i).f` satisfies the same quadratic on `tpow X n` for every `i + 1 < n`. -/
theorem strand_hecke_quad_alg (P : AssocData D) (X : Rep.{u, w, u} D)
    (φ : (letI := Rep.monoidal P; X ⊗ X ⟶ X ⊗ X)) (s q qi : k)
    (hquad : (s • φ.f - q • 1) * (s • φ.f + qi • 1) = 0) :
    ∀ (n i : ℕ), i + 1 < n →
      letI := Rep.monoidal P
      let gi : Module.End k (tpow X n).V := s • (strand X φ n i).f
      (gi - q • 1) * (gi + qi • 1) = 0 := by
  letI := Rep.monoidal P
  intro n
  induction n with
  | zero => intro _ hi; exact absurd hi (by omega)
  | succ n ih =>
    cases n with
    | zero => intro _ hi; exact absurd hi (by omega)
    | succ n =>
      intro i hi gi
      by_cases hin : i = n
      · subst hin
        have hgi : gi = conjByIsoEndAlgHom (α_ (tpow X i) X X)
            (lTensorEndAlgHom (tpow X i).V (X ⊗ X).V (s • φ.f)) := by
          dsimp only [gi]
          rw [strand_last]
          dsimp only [lastPair, conjByIsoEndAlgHom, lTensorEndAlgHom, AlgHom.coe_mk,
            RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
          change s • ((α_ (tpow X i) X X).inv.f ∘ₗ
            TensorProduct.map LinearMap.id φ.f ∘ₗ (α_ (tpow X i) X X).hom.f) = _
          rw [TensorProduct.map_smul_right, LinearMap.smul_comp, LinearMap.comp_smul]
        rw [hgi]
        exact algHom_preserves_factored_quad _
          (algHom_preserves_factored_quad _ hquad)
      · have hgi : gi = rTensorEndAlgHom (tpow X (n + 1)).V X.V
            (s • (strand X φ (n + 1) i).f) := by
          dsimp [gi]
          rw [strand_of_ne φ hin]
          change s • TensorProduct.map (strand X φ (n + 1) i).f LinearMap.id = _
          rw [rTensorEndAlgHom]
          exact (TensorProduct.map_smul_left _ _ _).symm
        rw [hgi]
        exact algHom_preserves_factored_quad _ (ih i (by omega))

end RepLinearBridge

/-! ## §3. Algebraic `U(sl₂)` Split-Casimir Datum & `hadicKZBraidGen_hecke_quad` -/

section Sl2CasimirAndHecke

/-- Three-generator free `k`-algebra presenting `U(sl₂)` (`0 = E`, `1 = F`, `2 = H`). -/
abbrev F3 (k : Type*) [CommRing k] : Type _ := FreeAlgebra k (Fin 3)

noncomputable def sl2Gen0 (k : Type*) [CommRing k] : F3 k := FreeAlgebra.ι k 0
noncomputable def sl2Gen1 (k : Type*) [CommRing k] : F3 k := FreeAlgebra.ι k 1
noncomputable def sl2Gen2 (k : Type*) [CommRing k] : F3 k := FreeAlgebra.ι k 2

/-- Defining Lie bracket relations of `U(sl₂)` over any `[CommRing k]`:
    `[H, E] = 2E`, `[H, F] = -2F`, `[E, F] = H`. -/
inductive Sl2Rel (k : Type*) [CommRing k] : F3 k → F3 k → Prop
  | he : Sl2Rel k (sl2Gen2 k * sl2Gen0 k - sl2Gen0 k * sl2Gen2 k) ((2 : k) • sl2Gen0 k)
  | hf : Sl2Rel k (sl2Gen2 k * sl2Gen1 k - sl2Gen1 k * sl2Gen2 k) (-(2 : k) • sl2Gen1 k)
  | ef : Sl2Rel k (sl2Gen0 k * sl2Gen1 k - sl2Gen1 k * sl2Gen0 k) (sl2Gen2 k)

/-- Universal enveloping algebra `U(sl₂)` over `[CommRing k]`, constructed via `RingQuot`. -/
abbrev Usl2 (k : Type*) [CommRing k] : Type _ := RingQuot (Sl2Rel k)

instance instScalarTowerRatUsl2 (k : Type*) [CommRing k] [Algebra ℚ k] :
    IsScalarTower ℚ k (Usl2 k) :=
  ⟨fun q r x => by
    rw [Algebra.smul_def, Algebra.smul_def, Algebra.smul_def, Algebra.smul_def,
      map_mul, mul_assoc]
    rfl⟩

/-- Rational scalar cast `q ↦ algebraMap ℚ k q` into any `ℚ`-algebra `k`. -/
abbrev qK (k : Type*) [CommRing k] [Algebra ℚ k] (q : ℚ) : k :=
  algebraMap ℚ k q

private theorem qK_half_add_half (k : Type*) [CommRing k] [Algebra ℚ k] :
    qK k (1 / 2) + qK k (1 / 2) = 1 := by
  change algebraMap ℚ k (1 / 2) + algebraMap ℚ k (1 / 2) = 1
  rw [← map_add]
  norm_num

private theorem qK_half_mul_two (k : Type*) [CommRing k] [Algebra ℚ k] :
    qK k (1 / 2) * (2 : k) = 1 := by
  change algebraMap ℚ k (1 / 2) * (2 : k) = 1
  rw [← map_ofNat (algebraMap ℚ k) 2, ← map_mul]
  norm_num

/-- Canonical quotient map `F3 k →ₐ[k] Usl2 k`. -/
noncomputable def mkUsl2 (k : Type*) [CommRing k] : F3 k →ₐ[k] Usl2 k :=
  RingQuot.mkAlgHom k (Sl2Rel k)

/-- Raising generator `E ∈ Usl2 k`. -/
noncomputable def sl2E (k : Type*) [CommRing k] : Usl2 k := mkUsl2 k (sl2Gen0 k)
/-- Lowering generator `F ∈ Usl2 k`. -/
noncomputable def sl2F (k : Type*) [CommRing k] : Usl2 k := mkUsl2 k (sl2Gen1 k)
/-- Cartan generator `H ∈ Usl2 k`. -/
noncomputable def sl2H (k : Type*) [CommRing k] : Usl2 k := mkUsl2 k (sl2Gen2 k)

theorem sl2_he {k : Type*} [CommRing k] :
    sl2H k * sl2E k - sl2E k * sl2H k = (2 : k) • sl2E k := by
  have h := RingQuot.mkAlgHom_rel k (Sl2Rel.he (k := k))
  simpa only [mkUsl2, sl2E, sl2H, map_sub, map_mul, map_smul] using h

theorem sl2_hf {k : Type*} [CommRing k] :
    sl2H k * sl2F k - sl2F k * sl2H k = -(2 : k) • sl2F k := by
  have h := RingQuot.mkAlgHom_rel k (Sl2Rel.hf (k := k))
  simpa only [mkUsl2, sl2F, sl2H, map_sub, map_mul, map_neg, map_smul] using h

theorem sl2_ef {k : Type*} [CommRing k] :
    sl2E k * sl2F k - sl2F k * sl2E k = sl2H k := by
  have h := RingQuot.mkAlgHom_rel k (Sl2Rel.ef (k := k))
  simpa only [mkUsl2, sl2E, sl2F, sl2H, map_sub, map_mul] using h

/-- Structural induction principle on `Usl2 k`. -/
theorem usl2_induction {k : Type*} [CommRing k] {P : Usl2 k → Prop}
    (hC : ∀ r : k, P (algebraMap k (Usl2 k) r))
    (hE : P (sl2E k)) (hF : P (sl2F k)) (hH : P (sl2H k))
    (hadd : ∀ x y, P x → P y → P (x + y))
    (hmul : ∀ x y, P x → P y → P (x * y)) :
    ∀ a : Usl2 k, P a := by
  intro a
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective k (Sl2Rel k) a
  induction x using FreeAlgebra.induction with
  | grade0 r => simpa [mkUsl2] using hC r
  | grade1 i =>
    fin_cases i
    · exact hE
    · exact hF
    · exact hH
  | add x y hx hy => rw [map_add]; exact hadd _ _ hx hy
  | mul x y hx hy => rw [map_mul]; exact hmul _ _ hx hy

/-- Two `k`-algebra homomorphisms out of `Usl2 k` coincide iff they agree on `sl2E, sl2F, sl2H`. -/
theorem usl2_algHom_ext_apply {k B : Type*} [CommRing k] [Semiring B] [Algebra k B]
    (φ ψ : Usl2 k →ₐ[k] B)
    (hE : φ (sl2E k) = ψ (sl2E k))
    (hF : φ (sl2F k) = ψ (sl2F k))
    (hH : φ (sl2H k) = ψ (sl2H k)) (a : Usl2 k) : φ a = ψ a := by
  refine usl2_induction (P := fun a => φ a = ψ a)
    (fun r => by dsimp only; rw [AlgHom.commutes, AlgHom.commutes]) hE hF hH
    (fun x y hx hy => by dsimp only at hx hy ⊢; rw [map_add, map_add, hx, hy])
    (fun x y hx hy => by dsimp only at hx hy ⊢; rw [map_mul, map_mul, hx, hy]) a

private theorem prim_comm_eq {k B : Type*} [CommRing k] [Ring B] [Algebra k B] (x y : B) :
    (x ⊗ₜ[k] (1 : B) + 1 ⊗ₜ[k] x) * (y ⊗ₜ[k] 1 + 1 ⊗ₜ[k] y) -
      (y ⊗ₜ[k] 1 + 1 ⊗ₜ[k] y) * (x ⊗ₜ[k] 1 + 1 ⊗ₜ[k] x) =
    (x * y - y * x) ⊗ₜ[k] 1 + 1 ⊗ₜ[k] (x * y - y * x) := by
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul,
    TensorProduct.sub_tmul, TensorProduct.tmul_sub]
  abel

private noncomputable def sl2PrimGen (k : Type*) [CommRing k] :
    Fin 3 → Usl2 k ⊗[k] Usl2 k
  | 0 => sl2E k ⊗ₜ 1 + 1 ⊗ₜ sl2E k
  | 1 => sl2F k ⊗ₜ 1 + 1 ⊗ₜ sl2F k
  | 2 => sl2H k ⊗ₜ 1 + 1 ⊗ₜ sl2H k

/-- Primitive coproduct `Δ : Usl2 k →ₐ[k] Usl2 k ⊗[k] Usl2 k` (`Δ x = x ⊗ 1 + 1 ⊗ x` on `E, F, H`). -/
noncomputable def sl2Comul (k : Type*) [CommRing k] :
    Usl2 k →ₐ[k] Usl2 k ⊗[k] Usl2 k :=
  RingQuot.liftAlgHom k
    ⟨FreeAlgebra.lift k (sl2PrimGen k), by
      intro x y hrel
      cases hrel with
      | he =>
        simp only [sl2Gen0, sl2Gen2, map_sub, map_mul, map_smul, FreeAlgebra.lift_ι_apply,
          sl2PrimGen]
        rw [prim_comm_eq, sl2_he, smul_add, TensorProduct.smul_tmul', TensorProduct.tmul_smul]
      | hf =>
        simp only [sl2Gen1, sl2Gen2, map_sub, map_mul, map_smul, FreeAlgebra.lift_ι_apply,
          sl2PrimGen]
        rw [prim_comm_eq, sl2_hf, smul_add, TensorProduct.smul_tmul', TensorProduct.tmul_smul]
      | ef =>
        simp only [sl2Gen0, sl2Gen1, sl2Gen2, map_sub, map_mul, FreeAlgebra.lift_ι_apply,
          sl2PrimGen]
        rw [prim_comm_eq, sl2_ef]⟩

@[simp]
theorem sl2Comul_E (k : Type*) [CommRing k] :
    sl2Comul k (sl2E k) = sl2E k ⊗ₜ 1 + 1 ⊗ₜ sl2E k := by
  simp [sl2Comul, sl2E, mkUsl2, sl2Gen0, sl2PrimGen]

@[simp]
theorem sl2Comul_F (k : Type*) [CommRing k] :
    sl2Comul k (sl2F k) = sl2F k ⊗ₜ 1 + 1 ⊗ₜ sl2F k := by
  simp [sl2Comul, sl2F, mkUsl2, sl2Gen1, sl2PrimGen]

@[simp]
theorem sl2Comul_H (k : Type*) [CommRing k] :
    sl2Comul k (sl2H k) = sl2H k ⊗ₜ 1 + 1 ⊗ₜ sl2H k := by
  simp [sl2Comul, sl2H, mkUsl2, sl2Gen2, sl2PrimGen]

/-- Counit `ε : Usl2 k →ₐ[k] k` (`ε(E) = ε(F) = ε(H) = 0`). -/
noncomputable def sl2Counit (k : Type*) [CommRing k] : Usl2 k →ₐ[k] k :=
  RingQuot.liftAlgHom k
    ⟨FreeAlgebra.lift k (fun _ => (0 : k)), by
      intro x y hrel
      cases hrel <;> simp [sl2Gen0, sl2Gen1, sl2Gen2]⟩

@[simp] theorem sl2Counit_E (k : Type*) [CommRing k] : sl2Counit k (sl2E k) = 0 := by
  simp [sl2Counit, sl2E, mkUsl2, sl2Gen0]
@[simp] theorem sl2Counit_F (k : Type*) [CommRing k] : sl2Counit k (sl2F k) = 0 := by
  simp [sl2Counit, sl2F, mkUsl2, sl2Gen1]
@[simp] theorem sl2Counit_H (k : Type*) [CommRing k] : sl2Counit k (sl2H k) = 0 := by
  simp [sl2Counit, sl2H, mkUsl2, sl2Gen2]

/-- Symmetric split Casimir `t = E ⊗ F + F ⊗ E + (1/2) (H ⊗ H) ∈ Usl2 k ⊗[k] Usl2 k`. -/
noncomputable def sl2CasimirTensor (k : Type*) [CommRing k] [Algebra ℚ k] :
    Usl2 k ⊗[k] Usl2 k :=
  sl2E k ⊗ₜ sl2F k + sl2F k ⊗ₜ sl2E k + qK k (1 / 2) • (sl2H k ⊗ₜ sl2H k)

private theorem two_mul_qK_half (k : Type*) [CommRing k] [Algebra ℚ k] :
    (2 : k) * qK k (1 / 2) = 1 := by
  rw [mul_comm]
  exact qK_half_mul_two k

private theorem sl2_he_pbw {k : Type*} [CommRing k] :
    sl2H k * sl2E k = sl2E k * sl2H k + (2 : k) • sl2E k :=
  eq_add_of_sub_eq' sl2_he

private theorem algHom_map_smul {R A B : Type*} [CommSemiring R] [Semiring A] [Algebra R A]
    [Semiring B] [Algebra R B] (φ : A →ₐ[R] B) (r : R) (x : A) :
    φ (r • x) = r • φ x := by
  rw [Algebra.smul_def, map_mul, AlgHom.commutes, ← Algebra.smul_def]

private theorem algHom_map_one {R A B : Type*} [CommSemiring R] [Semiring A] [Algebra R A]
    [Semiring B] [Algebra R B] (φ : A →ₐ[R] B) :
    φ 1 = 1 :=
  map_one φ

private theorem algHom_map_add {R A B : Type*} [CommSemiring R] [Semiring A] [Algebra R A]
    [Semiring B] [Algebra R B] (φ : A →ₐ[R] B) (x y : A) :
    φ (x + y) = φ x + φ y :=
  map_add φ x y

private theorem sl2_fh_pbw {k : Type*} [CommRing k] :
    sl2F k * sl2H k = sl2H k * sl2F k + (2 : k) • sl2F k := by
  have hrel : mkUsl2 k (sl2Gen2 k * sl2Gen1 k - sl2Gen1 k * sl2Gen2 k) =
      mkUsl2 k (-(2 : k) • sl2Gen1 k) :=
    RingQuot.mkAlgHom_rel k (Sl2Rel.hf (k := k))
  have hadd : mkUsl2 k (sl2Gen2 k * sl2Gen1 k - sl2Gen1 k * sl2Gen2 k) +
      mkUsl2 k ((2 : k) • sl2Gen1 k) =
      mkUsl2 k (-(2 : k) • sl2Gen1 k) + mkUsl2 k ((2 : k) • sl2Gen1 k) :=
    congrArg (· + mkUsl2 k ((2 : k) • sl2Gen1 k)) hrel
  rw [← map_add (mkUsl2 k) (-(2 : k) • sl2Gen1 k), ← add_smul, neg_add_cancel, zero_smul,
    map_zero, map_sub, map_mul, map_mul, map_smul] at hadd
  change sl2H k * sl2F k - sl2F k * sl2H k + (2 : k) • sl2F k = 0 at hadd
  refine eq_add_of_sub_eq' ?_
  rw [← sub_eq_zero, ← neg_eq_zero]
  convert hadd using 1
  abel

private theorem sl2_fe_pbw {k : Type*} [CommRing k] :
    sl2F k * sl2E k = sl2E k * sl2F k - sl2H k := by
  rw [← sl2_ef]; abel

/-- **Algebraic `U(sl₂)` `CasimirData`** over any commutative `ℚ`-algebra `k`. -/
noncomputable def sl2CasimirData (k : Type*) [CommRing k] [Algebra ℚ k] :
    CasimirData k (Usl2 k) where
  Δ := sl2Comul k
  t := sl2CasimirTensor k
  cocomm := fun a => by
    simpa only [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] using
      usl2_algHom_ext_apply
        ((Algebra.TensorProduct.comm k (Usl2 k) (Usl2 k)).toAlgHom.comp (sl2Comul k))
        (sl2Comul k)
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, add_comm])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, add_comm])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, add_comm]) a
  invariant := by
    refine usl2_induction
      (fun r => by
        rw [AlgHom.commutes]
        exact (Algebra.commutes r (sl2CasimirTensor k)).symm)
      ?_ ?_ ?_
      (fun x y hx hy => by rw [map_add]; exact hx.add_right hy)
      (fun x y hx hy => by rw [map_mul]; exact hx.mul_right hy)
    · show sl2CasimirTensor k * sl2Comul k (sl2E k) = sl2Comul k (sl2E k) * sl2CasimirTensor k
      simp only [sl2CasimirTensor, sl2Comul_E, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
        Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, sl2_he_pbw, sl2_fe_pbw,
        TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.sub_tmul,
        TensorProduct.tmul_sub, TensorProduct.smul_tmul', TensorProduct.tmul_smul,
        smul_add, smul_smul, qK_half_mul_two, two_mul_qK_half, one_smul]
      abel
    · show sl2CasimirTensor k * sl2Comul k (sl2F k) = sl2Comul k (sl2F k) * sl2CasimirTensor k
      have hhf : sl2H k * sl2F k = sl2F k * sl2H k - (2 : k) • sl2F k := by
        rw [sl2_fh_pbw]; abel
      have hef : sl2E k * sl2F k = sl2F k * sl2E k + sl2H k := eq_add_of_sub_eq' sl2_ef
      simp only [sl2CasimirTensor, sl2Comul_F, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
        Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, hhf, hef,
        TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.sub_tmul,
        TensorProduct.tmul_sub, TensorProduct.smul_tmul', TensorProduct.tmul_smul,
        smul_sub, smul_smul, qK_half_mul_two, two_mul_qK_half, one_smul]
      abel
    · show sl2CasimirTensor k * sl2Comul k (sl2H k) = sl2Comul k (sl2H k) * sl2CasimirTensor k
      have heh : sl2E k * sl2H k = sl2H k * sl2E k - (2 : k) • sl2E k := by
        rw [sl2_he_pbw]; abel
      simp only [sl2CasimirTensor, sl2Comul_H, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
        Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, sl2_fh_pbw, heh,
        TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.sub_tmul,
        TensorProduct.tmul_sub, TensorProduct.smul_tmul', TensorProduct.tmul_smul]
      abel
  symm := by
    simp only [sl2CasimirTensor, map_add, map_smul, Algebra.TensorProduct.comm_tmul]
    abel
  split_left := by
    simp only [sl2CasimirTensor, map_add, map_smul, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, sl2Comul_E, sl2Comul_F, sl2Comul_H, TensorProduct.add_tmul,
      QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg13,
      QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg23,
      Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.includeLeft_apply, smul_add]
    abel
  split_right := by
    simp only [sl2CasimirTensor, map_add, map_smul, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, sl2Comul_E, sl2Comul_F, sl2Comul_H, TensorProduct.tmul_add,
      TensorProduct.add_tmul, TensorProduct.smul_tmul',
      Algebra.TensorProduct.assoc_symm_tmul,
      QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg12,
      QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg13,
      Algebra.TensorProduct.includeLeft_apply]
    abel

/-- **Counit data** for `sl2CasimirData k`. -/
noncomputable def sl2CounitData (k : Type*) [CommRing k] [Algebra ℚ k] :
    CounitData (sl2CasimirData k) where
  ε := sl2Counit k
  coassoc := fun a => by
    dsimp only [sl2CasimirData]
    simpa only [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] using
      usl2_algHom_ext_apply
        ((Algebra.TensorProduct.assoc k k (Usl2 k) (Usl2 k) (Usl2 k)).symm.toAlgHom.comp
          ((Algebra.TensorProduct.map (AlgHom.id k (Usl2 k)) (sl2Comul k)).comp (sl2Comul k)))
        ((Algebra.TensorProduct.map (sl2Comul k) (AlgHom.id k (Usl2 k))).comp (sl2Comul k))
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, sl2Comul_E,
          Algebra.TensorProduct.one_def, Algebra.TensorProduct.assoc_symm_tmul,
          TensorProduct.tmul_add, TensorProduct.add_tmul, add_assoc])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, sl2Comul_F,
          Algebra.TensorProduct.one_def, Algebra.TensorProduct.assoc_symm_tmul,
          TensorProduct.tmul_add, TensorProduct.add_tmul, add_assoc])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, sl2Comul_H,
          Algebra.TensorProduct.one_def, Algebra.TensorProduct.assoc_symm_tmul,
          TensorProduct.tmul_add, TensorProduct.add_tmul, add_assoc])
        a
  counit_left := fun a => by
    dsimp only [sl2CasimirData]
    simpa only [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, AlgHom.id_apply] using
      usl2_algHom_ext_apply
        ((Algebra.TensorProduct.lid k (Usl2 k)).toAlgHom.comp
          ((Algebra.TensorProduct.map (sl2Counit k) (AlgHom.id k (Usl2 k))).comp (sl2Comul k)))
        (AlgHom.id k (Usl2 k))
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe]) a
  counit_right := fun a => by
    dsimp only [sl2CasimirData]
    simpa only [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, AlgHom.id_apply] using
      usl2_algHom_ext_apply
        ((Algebra.TensorProduct.rid k k (Usl2 k)).toAlgHom.comp
          ((Algebra.TensorProduct.map (AlgHom.id k (Usl2 k)) (sl2Counit k)).comp (sl2Comul k)))
        (AlgHom.id k (Usl2 k))
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe])
        (by simp [AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe]) a
  ε_t_left := by
    rw [show (sl2CasimirData k).t = sl2CasimirTensor k from rfl, sl2CasimirTensor,
      map_add, map_add,
      algHom_map_smul (Algebra.TensorProduct.map (sl2Counit k) (AlgHom.id k (Usl2 k)))]
    simp
  ε_t_right := by
    rw [show (sl2CasimirData k).t = sl2CasimirTensor k from rfl, sl2CasimirTensor,
      map_add, map_add,
      algHom_map_smul (Algebra.TensorProduct.map (AlgHom.id k (Usl2 k)) (sl2Counit k))]
    simp

/-- Fundamental `2 × 2` matrices of `E, F, H` over `[CommRing k]`. -/
def matSl2E (k : Type*) [CommRing k] : Matrix (Fin 2) (Fin 2) k :=
  Matrix.of fun | 0, 1 => 1 | _, _ => 0

def matSl2F (k : Type*) [CommRing k] : Matrix (Fin 2) (Fin 2) k :=
  Matrix.of fun | 1, 0 => 1 | _, _ => 0

def matSl2H (k : Type*) [CommRing k] : Matrix (Fin 2) (Fin 2) k :=
  Matrix.of fun | 0, 0 => 1 | 1, 1 => -1 | _, _ => 0

private noncomputable def sl2FundGen (k : Type*) [CommRing k] :
    Fin 3 → Module.End k (Fin 2 → k)
  | 0 => Matrix.toLin' (matSl2E k)
  | 1 => Matrix.toLin' (matSl2F k)
  | 2 => Matrix.toLin' (matSl2H k)

/-- Action `Usl2 k →ₐ[k] Module.End k (Fin 2 → k)` on the fundamental 2D module `V = Fin 2 → k`. -/
noncomputable def sl2FundAction (k : Type*) [CommRing k] :
    Usl2 k →ₐ[k] Module.End k (Fin 2 → k) :=
  RingQuot.liftAlgHom k
    ⟨FreeAlgebra.lift k (sl2FundGen k), by
      intro x y hrel
      cases hrel with
      | he =>
        simp only [sl2Gen0, sl2Gen2, map_sub, map_mul, map_smul, FreeAlgebra.lift_ι_apply,
          sl2FundGen]
        apply sub_eq_of_eq_add'
        rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← Matrix.toLin'_mul,
          ← Matrix.toLin'_mul, ← (Matrix.toLin').map_smul, ← (Matrix.toLin').map_add]
        congr 1
        ext i j; fin_cases i <;> fin_cases j <;>
          (simp [matSl2E, matSl2H, Matrix.mul_apply, Fin.sum_univ_two]; try ring)
      | hf =>
        simp only [sl2Gen1, sl2Gen2, map_sub, map_mul, map_smul, FreeAlgebra.lift_ι_apply,
          sl2FundGen]
        apply sub_eq_of_eq_add'
        rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← Matrix.toLin'_mul,
          ← Matrix.toLin'_mul, ← (Matrix.toLin').map_smul, ← (Matrix.toLin').map_add]
        congr 1
        ext i j; fin_cases i <;> fin_cases j <;>
          (simp [matSl2F, matSl2H, Matrix.mul_apply, Fin.sum_univ_two]; try ring)
      | ef =>
        simp only [sl2Gen0, sl2Gen1, sl2Gen2, map_sub, map_mul, FreeAlgebra.lift_ι_apply,
          sl2FundGen]
        apply sub_eq_of_eq_add'
        rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← Matrix.toLin'_mul,
          ← Matrix.toLin'_mul, ← (Matrix.toLin').map_add]
        congr 1
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [matSl2E, matSl2F, matSl2H, Matrix.mul_apply, Fin.sum_univ_two]⟩

/-- **Fundamental 2D representation `V = Fin 2 → k`** in `Rep (sl2CasimirData k)`. -/
@[reducible] noncomputable def sl2FundRep (k : Type*) [CommRing k] [Algebra ℚ k] :
    Rep (sl2CasimirData k) where
  V := Fin 2 → k
  ρ := sl2FundAction k

@[simp]
theorem sl2FundRep_ρ_E (k : Type*) [CommRing k] [Algebra ℚ k] :
    (sl2FundRep k).ρ (sl2E k) = Matrix.toLin' (matSl2E k) := by
  simp [sl2FundRep, sl2FundAction, sl2E, mkUsl2, sl2Gen0, sl2FundGen]

@[simp]
theorem sl2FundRep_ρ_F (k : Type*) [CommRing k] [Algebra ℚ k] :
    (sl2FundRep k).ρ (sl2F k) = Matrix.toLin' (matSl2F k) := by
  simp [sl2FundRep, sl2FundAction, sl2F, mkUsl2, sl2Gen1, sl2FundGen]

@[simp]
theorem sl2FundRep_ρ_H (k : Type*) [CommRing k] [Algebra ℚ k] :
    (sl2FundRep k).ρ (sl2H k) = Matrix.toLin' (matSl2H k) := by
  simp [sl2FundRep, sl2FundAction, sl2H, mkUsl2, sl2Gen2, sl2FundGen]

/-- Two-site coordinate isomorphism `(Fin 2 → k) ⊗[k] (Fin 2 → k) ≃ₗ[k] (Fin 2 × Fin 2 → k)`. -/
noncomputable def pairCoordEquiv (k : Type*) [CommRing k] :
    ((Fin 2 → k) ⊗[k] (Fin 2 → k)) ≃ₗ[k] (Fin 2 × Fin 2 → k) :=
  LinearEquiv.ofLinear
    (TensorProduct.lift (LinearMap.mk₂ k (fun u v p => u p.1 * v p.2)
      (fun u₁ u₂ v => by ext p; simp [add_mul])
      (fun r u v => by ext p; simp [mul_assoc])
      (fun u v₁ v₂ => by ext p; simp [mul_add])
      (fun r u v => by ext p; simp [mul_left_comm])))
    { toFun := fun g =>
        (fun i => g (i, 0)) ⊗ₜ[k] (Pi.single (0 : Fin 2) (1 : k) : Fin 2 → k) +
          (fun i => g (i, 1)) ⊗ₜ[k] (Pi.single (1 : Fin 2) (1 : k) : Fin 2 → k)
      map_add' := fun g₁ g₂ => by
        have h0 : (fun i => (g₁ + g₂) (i, 0)) = (fun i => g₁ (i, 0)) + (fun i => g₂ (i, 0)) := rfl
        have h1 : (fun i => (g₁ + g₂) (i, 1)) = (fun i => g₁ (i, 1)) + (fun i => g₂ (i, 1)) := rfl
        rw [h0, h1, TensorProduct.add_tmul, TensorProduct.add_tmul]
        abel
      map_smul' := fun r g => by
        have h0 : (fun i => (r • g) (i, 0)) = r • (fun i => g (i, 0)) := rfl
        have h1 : (fun i => (r • g) (i, 1)) = r • (fun i => g (i, 1)) := rfl
        rw [h0, h1, ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul', RingHom.id_apply,
          smul_add] }
    (by
      refine LinearMap.ext fun g => funext fun ⟨i, j⟩ => ?_
      fin_cases j <;> simp [Pi.single_apply])
    (TensorProduct.ext' fun u v => by
      simp only [LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk,
        TensorProduct.lift.tmul, LinearMap.mk₂_apply, LinearMap.id_apply]
      have hu0 : (fun i => u i * v 0) = v 0 • u := by ext i; simp [mul_comm]
      have hu1 : (fun i => u i * v 1) = v 1 • u := by ext i; simp [mul_comm]
      have hv : v 0 • (Pi.single (0 : Fin 2) (1 : k) : Fin 2 → k) +
          v 1 • (Pi.single (1 : Fin 2) (1 : k) : Fin 2 → k) = v := by
        ext j; fin_cases j <;> simp
      rw [hu0, hu1, TensorProduct.smul_tmul, TensorProduct.smul_tmul, ← TensorProduct.tmul_add, hv])

@[simp]
private theorem pairCoordEquiv_tmul (k : Type*) [CommRing k] (u v : Fin 2 → k) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (u ⊗ₜ[k] v) p = u p.1 * v p.2 := rfl

private theorem pairCoordEquiv_zero (k : Type*) [CommRing k] (p : Fin 2 × Fin 2) :
    pairCoordEquiv k 0 p = 0 := by
  change (pairCoordEquiv k).toLinearMap 0 p = 0
  rw [LinearMap.map_zero]; rfl

private theorem pairCoordEquiv_add (k : Type*) [CommRing k]
    (x y : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (x + y) p = pairCoordEquiv k x p + pairCoordEquiv k y p :=
  congrFun ((pairCoordEquiv k).map_add x y) p

private theorem pairCoordEquiv_neg (k : Type*) [CommRing k]
    (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (-x) p = -pairCoordEquiv k x p := by
  have h : pairCoordEquiv k (-x + x) p = 0 := by rw [neg_add_cancel, pairCoordEquiv_zero]
  rw [pairCoordEquiv_add] at h
  exact eq_neg_of_add_eq_zero_left h

private theorem pairCoordEquiv_sub (k : Type*) [CommRing k]
    (x y : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (x - y) p = pairCoordEquiv k x p - pairCoordEquiv k y p := by
  rw [sub_eq_add_neg, pairCoordEquiv_add, pairCoordEquiv_neg, ← sub_eq_add_neg]

private theorem pairCoordEquiv_smul (k : Type*) [CommRing k] (r : k)
    (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (r • x) p = r * pairCoordEquiv k x p :=
  congrFun ((pairCoordEquiv k).map_smul r x) p

/-- Tensor-flip linear endomorphism `u ⊗ v ↦ v ⊗ u` on `V ⊗[k] V`. -/
noncomputable def flipEndV (k : Type*) [CommRing k] :
    Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k)) :=
  (TensorProduct.comm k (Fin 2 → k) (Fin 2 → k)).toLinearMap

theorem flipEndV_sq (k : Type*) [CommRing k] :
    flipEndV k * flipEndV k = 1 :=
  TensorProduct.ext' fun _ _ => rfl

@[simp]
private theorem pairCoordEquiv_flip (k : Type*) [CommRing k]
    (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (flipEndV k x) p = pairCoordEquiv k x (p.2, p.1) := by
  induction x using TensorProduct.induction_on with
  | zero => rw [(flipEndV k).map_zero, pairCoordEquiv_zero, pairCoordEquiv_zero]
  | tmul u v => exact mul_comm _ _
  | add x y hx hy =>
    rw [(flipEndV k).map_add, pairCoordEquiv_add, pairCoordEquiv_add, hx, hy]

/-- Symmetric projector `P₊ = (1/2)(1 + P)` on `V ⊗[k] V`. -/
noncomputable def projSymV (k : Type*) [CommRing k] [Algebra ℚ k] :
    Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k)) :=
  qK k (1 / 2) • (1 + flipEndV k)

/-- Antisymmetric projector `P₋ = 1 - P₊ = (1/2)(1 - P)` on `V ⊗[k] V`. -/
noncomputable def projAltV (k : Type*) [CommRing k] [Algebra ℚ k] :
    Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k)) :=
  qK k (1 / 2) • (1 + (-flipEndV k))

private theorem pairCoordEquiv_projSym (k : Type*) [CommRing k] [Algebra ℚ k]
    (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (projSymV k x) p =
      qK k (1 / 2) * (pairCoordEquiv k x p + pairCoordEquiv k x (p.2, p.1)) := by
  rw [projSymV, LinearMap.smul_apply, LinearMap.add_apply, Module.End.one_apply,
    pairCoordEquiv_smul, pairCoordEquiv_add, pairCoordEquiv_flip]

private theorem pairCoordEquiv_projAlt (k : Type*) [CommRing k] [Algebra ℚ k]
    (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2) :
    pairCoordEquiv k (projAltV k x) p =
      qK k (1 / 2) * (pairCoordEquiv k x p - pairCoordEquiv k x (p.2, p.1)) := by
  rw [projAltV, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.neg_apply,
    Module.End.one_apply, pairCoordEquiv_smul, pairCoordEquiv_add, pairCoordEquiv_neg,
    pairCoordEquiv_flip, ← sub_eq_add_neg]

private theorem endV2_ext {k : Type*} [CommRing k]
    {f g : Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))}
    (h : ∀ (x : (Fin 2 → k) ⊗[k] (Fin 2 → k)) (p : Fin 2 × Fin 2),
      pairCoordEquiv k (f x) p = pairCoordEquiv k (g x) p) : f = g :=
  LinearMap.ext fun x => (pairCoordEquiv k).injective (funext (h x))

theorem projSymV_add_projAltV (k : Type*) [CommRing k] [Algebra ℚ k] :
    projSymV k + projAltV k = 1 := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [LinearMap.add_apply, Module.End.one_apply, pairCoordEquiv_add,
    pairCoordEquiv_projSym, pairCoordEquiv_projAlt]
  linear_combination (pairCoordEquiv k x (i, j)) * qK_half_mul_two k

theorem flipEndV_eq_sub_proj (k : Type*) [CommRing k] [Algebra ℚ k] :
    flipEndV k = projSymV k - projAltV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [LinearMap.sub_apply, pairCoordEquiv_sub,
    pairCoordEquiv_projSym, pairCoordEquiv_projAlt, pairCoordEquiv_flip]
  linear_combination -(pairCoordEquiv k x (j, i)) * qK_half_mul_two k

theorem flipEndV_mul_projSymV (k : Type*) [CommRing k] [Algebra ℚ k] :
    flipEndV k * projSymV k = projSymV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  simp only [Module.End.mul_apply, pairCoordEquiv_flip, pairCoordEquiv_projSym]
  ring

theorem flipEndV_mul_projAltV (k : Type*) [CommRing k] [Algebra ℚ k] :
    flipEndV k * projAltV k = -projAltV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [Module.End.mul_apply, LinearMap.neg_apply, pairCoordEquiv_neg,
    pairCoordEquiv_flip, pairCoordEquiv_projAlt, pairCoordEquiv_projAlt]
  ring

theorem flipEndV_mul_projAltV_smul (k : Type*) [CommRing k] [Algebra ℚ k] :
    flipEndV k * projAltV k = (-1 : k) • projAltV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [Module.End.mul_apply, LinearMap.smul_apply, pairCoordEquiv_smul,
    pairCoordEquiv_flip, pairCoordEquiv_projAlt, pairCoordEquiv_projAlt]
  ring

theorem projSymV_sq (k : Type*) [CommRing k] [Algebra ℚ k] :
    projSymV k * projSymV k = projSymV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  simp only [Module.End.mul_apply, pairCoordEquiv_projSym]
  linear_combination qK k (1 / 2) * (pairCoordEquiv k x (i, j) + pairCoordEquiv k x (j, i)) *
    qK_half_mul_two k

theorem projAltV_sq (k : Type*) [CommRing k] [Algebra ℚ k] :
    projAltV k * projAltV k = projAltV k := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  simp only [Module.End.mul_apply, pairCoordEquiv_projAlt]
  linear_combination qK k (1 / 2) * (pairCoordEquiv k x (i, j) - pairCoordEquiv k x (j, i)) *
    qK_half_mul_two k

theorem projSymV_mul_projAltV (k : Type*) [CommRing k] [Algebra ℚ k] :
    projSymV k * projAltV k = 0 := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [Module.End.mul_apply, LinearMap.zero_apply, pairCoordEquiv_zero,
    pairCoordEquiv_projSym, pairCoordEquiv_projAlt, pairCoordEquiv_projAlt]
  ring

theorem projAltV_mul_projSymV (k : Type*) [CommRing k] [Algebra ℚ k] :
    projAltV k * projSymV k = 0 := by
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [Module.End.mul_apply, LinearMap.zero_apply, pairCoordEquiv_zero,
    pairCoordEquiv_projAlt, pairCoordEquiv_projSym, pairCoordEquiv_projSym]
  ring

/-- **Split-Casimir Swap Identity on `V ⊗[k] V`:**
    `ρ_{V⊗V}(t) = P - (1/2) id = (1/2) P₊ - (3/2) P₋`. -/
theorem sl2_pairAction_casimir (k : Type*) [CommRing k] [Algebra ℚ k] :
    Rep.pairAction (sl2FundRep k) (sl2FundRep k) (sl2CasimirData k).t =
      flipEndV k + (-qK k (1 / 2)) • 1 := by
  refine TensorProduct.ext' fun u v => (pairCoordEquiv k).injective ?_
  ext ⟨i, j⟩
  let Φ := Rep.pairAction (sl2FundRep k) (sl2FundRep k)
  change pairCoordEquiv k (Φ (sl2CasimirTensor k) (u ⊗ₜ[k] v)) (i, j) =
    pairCoordEquiv k ((flipEndV k + (-qK k (1 / 2)) • 1) (u ⊗ₜ[k] v)) (i, j)
  rw [sl2CasimirTensor, map_add, map_add, algHom_map_smul Φ,
    LinearMap.add_apply, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    pairCoordEquiv_add, pairCoordEquiv_add, pairCoordEquiv_smul,
    pairCoordEquiv_add, pairCoordEquiv_smul, pairCoordEquiv_flip]
  dsimp only [Φ]
  rw [Rep.pairAction_tmul, Rep.pairAction_tmul, Rep.pairAction_tmul,
    sl2FundRep_ρ_E, sl2FundRep_ρ_F, sl2FundRep_ρ_H,
    TensorProduct.map_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
    pairCoordEquiv_tmul, pairCoordEquiv_tmul, pairCoordEquiv_tmul, pairCoordEquiv_tmul]
  simp only [Matrix.toLin'_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
    matSl2E, matSl2F, matSl2H, Matrix.of_apply]
  fin_cases i <;> fin_cases j <;> simp [-one_div]
  · linear_combination (u 0 * v 0) * qK_half_mul_two k
  · linear_combination (u 1 * v 1) * qK_half_mul_two k

theorem sl2_pairAction_casimir_proj (k : Type*) [CommRing k] [Algebra ℚ k] :
    Rep.pairAction (sl2FundRep k) (sl2FundRep k) (sl2CasimirData k).t =
      qK k (1 / 2) • projSymV k + qK k (-3 / 2) • projAltV k := by
  rw [sl2_pairAction_casimir]
  refine endV2_ext fun x ⟨i, j⟩ => ?_
  rw [LinearMap.add_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    LinearMap.smul_apply, Module.End.one_apply, pairCoordEquiv_add, pairCoordEquiv_add,
    pairCoordEquiv_smul, pairCoordEquiv_smul, pairCoordEquiv_smul,
    pairCoordEquiv_flip, pairCoordEquiv_projSym, pairCoordEquiv_projAlt]
  have hq32 : qK k (-3 / 2) = -(3 * qK k (1 / 2)) := by
    rw [← map_ofNat (algebraMap ℚ k) 3]
    change algebraMap ℚ k (-3 / 2) = -(algebraMap ℚ k 3 * algebraMap ℚ k (1 / 2))
    rw [← map_mul, ← map_neg]; norm_num
  rw [hq32]
  linear_combination
    (-(pairCoordEquiv k x (j, i)) * (1 + qK k (1 / 2) * 2) +
      (pairCoordEquiv k x (i, j)) * qK k (1 / 2)) * qK_half_mul_two k

private theorem pow_orthog_proj (k : Type*) [CommRing k] [Algebra ℚ k] (a b : k) :
    ∀ r : ℕ, (a • projSymV k + b • projAltV k) ^ r = a ^ r • projSymV k + b ^ r • projAltV k
  | 0 => by simp [projSymV_add_projAltV]
  | r + 1 => by
    rw [pow_succ, pow_orthog_proj k a b r]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, projSymV_sq, projAltV_sq,
      projSymV_mul_projAltV, projAltV_mul_projSymV, smul_zero, add_zero, zero_add,
      smul_smul, ← pow_succ']

/-- Degree-`M` truncated exponential `∑_{r < M} x^r / r!` over any `[CommRing k] [Algebra ℚ k]`. -/
noncomputable def expTrunc (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (x : k) : k :=
  ∑ r ∈ Finset.range M, ((r.factorial : ℚ)⁻¹) • x ^ r

@[simp]
theorem expTrunc_zero_arg {M : ℕ} (hM : 1 ≤ M) {k : Type*} [CommRing k] [Algebra ℚ k] :
    expTrunc M (0 : k) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  rw [expTrunc, Finset.sum_range_succ', Finset.sum_eq_zero (fun i _ => by simp [pow_succ])]
  simp

/-- **Truncated Exponential Addition Law Modulo `c ^ M = 0`:**
    for any `c : k` with `c ^ M = 0` and any `a, b : ℚ`,
    `expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c)`. -/
theorem expTrunc_mul_of_pow_eq_zero {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) (a b : ℚ) :
    expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c) := by
  by_cases hM0 : M = 0
  · subst hM0
    rw [pow_zero] at hc
    haveI : Subsingleton k := subsingleton_of_zero_eq_one hc.symm
    exact Subsingleton.elim _ _
  have hpow_smul : ∀ (q : ℚ) (r : ℕ), (q • c) ^ r = (q ^ r) • c ^ r := by
    intro q r
    induction r with
    | zero => simp
    | succ r ih =>
      rw [pow_succ, pow_succ, pow_succ, ih, smul_mul_smul_comm]
  have hpow_ind : ∀ i j : ℕ,
      c ^ (i + j) = ∑ s ∈ Finset.range M, if i + j = s then c ^ s else 0 := by
    intro i j
    by_cases hij : i + j < M
    · symm
      rw [Finset.sum_eq_single (i + j)
        (fun s _ hs => if_neg hs.symm)
        (fun hmem => absurd (Finset.mem_range.mpr hij) hmem)]
      simp
    · have hge : M ≤ i + j := Nat.le_of_not_lt hij
      have hcz : c ^ (i + j) = 0 := by
        obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hge
        rw [hd, pow_add, hc, zero_mul]
      rw [hcz, Finset.sum_eq_zero]
      intro s hs
      have hlt : s < M := Finset.mem_range.mp hs
      exact if_neg (by omega)
  unfold expTrunc
  simp_rw [hpow_smul, smul_smul]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum, smul_mul_smul_comm, ← pow_add, hpow_ind, Finset.smul_sum]
  conv_lhs =>
    arg 2; ext i
    rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s hs => ?_
  have hsM : s < M := Finset.mem_range.mp hs
  have houter :
      (∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M,
          ((i.factorial : ℚ)⁻¹ * a ^ i * ((j.factorial : ℚ)⁻¹ * b ^ j)) •
            (if i + j = s then c ^ s else 0)) =
        ∑ i ∈ Finset.range (s + 1),
          ((i.factorial : ℚ)⁻¹ * a ^ i * (((s - i).factorial : ℚ)⁻¹ * b ^ (s - i))) • c ^ s := by
    rw [← Finset.sum_subset (Finset.range_mono (by omega : s + 1 ≤ M))]
    · refine Finset.sum_congr rfl fun i hi => ?_
      have his : i ≤ s := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [Finset.sum_eq_single (s - i)]
      · simp [Nat.add_sub_of_le his]
      · intro j _ hjs
        rw [if_neg (by omega), smul_zero]
      · intro hmem
        exact absurd (Finset.mem_range.mpr (by omega)) hmem
    · intro i _ hni
      have hgt : s < i := by simp only [Finset.mem_range, not_lt] at hni; omega
      exact Finset.sum_eq_zero fun j _ => by rw [if_neg (by omega), smul_zero]
  rw [houter, ← Finset.sum_smul]
  congr 1
  rw [add_pow, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have his : i ≤ s := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  have hcho : (s.choose i : ℚ) * (i.factorial : ℚ) * ((s - i).factorial : ℚ) =
      (s.factorial : ℚ) := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial his
  have hfi : (i.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hfsi : ((s - i).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hfs : (s.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hchoose_eq : (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ) =
      (i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹ := by
    have h1 : (s.factorial : ℚ)⁻¹ * ((s.choose i : ℚ) * i.factorial * (s - i).factorial) = 1 := by
      rw [hcho, inv_mul_cancel₀ hfs]
    calc (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ)
        = (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ) *
            ((i.factorial : ℚ) * (i.factorial : ℚ)⁻¹) *
            (((s - i).factorial : ℚ) * ((s - i).factorial : ℚ)⁻¹) := by
          rw [mul_inv_cancel₀ hfi, mul_inv_cancel₀ hfsi, mul_one, mul_one]
      _ = ((s.factorial : ℚ)⁻¹ * ((s.choose i : ℚ) * i.factorial * (s - i).factorial)) *
            ((i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹) := by ring
      _ = (i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹ := by rw [h1, one_mul]
  calc (i.factorial : ℚ)⁻¹ * a ^ i * (((s - i).factorial : ℚ)⁻¹ * b ^ (s - i))
      = ((i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹) * (a ^ i * b ^ (s - i)) := by ring
    _ = ((s.factorial : ℚ)⁻¹ * (s.choose i : ℚ)) * (a ^ i * b ^ (s - i)) := by rw [hchoose_eq]
    _ = (s.factorial : ℚ)⁻¹ * (a ^ i * b ^ (s - i) * (s.choose i : ℚ)) := by ring

/-- Framing / rescaling unit `s_M(c) = expTrunc M (c / 4)`. -/
noncomputable def sHAdic (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (c : k) : k :=
  expTrunc M ((1 / 4 : ℚ) • c)

/-- Algebraic `h`-adic Hecke parameter `q_M(c) = expTrunc M (c / 2)`. -/
noncomputable def qHAdic (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (c : k) : k :=
  expTrunc M ((1 / 2 : ℚ) • c)

/-- Explicit inverse `q_M(c)⁻¹ = expTrunc M (-c / 2)`. -/
noncomputable def qiHAdic (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (c : k) : k :=
  expTrunc M ((-1 / 2 : ℚ) • c)

theorem qHAdic_mul_qiHAdic {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) :
    qHAdic M c * qiHAdic M c = 1 := by
  by_cases hM0 : M = 0
  · subst hM0; rw [pow_zero] at hc
    haveI : Subsingleton k := subsingleton_of_zero_eq_one hc.symm
    exact Subsingleton.elim _ _
  · rw [qHAdic, qiHAdic, expTrunc_mul_of_pow_eq_zero hc]
    norm_num [expTrunc_zero_arg (Nat.pos_of_ne_zero hM0)]

/-- `sHAdic M c` packaged as a unit in `kˣ` when `c ^ M = 0`. -/
noncomputable def sHAdicUnit {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) : kˣ where
  val := sHAdic M c
  inv := expTrunc M ((-1 / 4 : ℚ) • c)
  val_inv := by
    by_cases hM0 : M = 0
    · subst hM0; rw [pow_zero] at hc
      haveI : Subsingleton k := subsingleton_of_zero_eq_one hc.symm
      exact Subsingleton.elim _ _
    · rw [sHAdic, expTrunc_mul_of_pow_eq_zero hc]
      norm_num [expTrunc_zero_arg (Nat.pos_of_ne_zero hM0)]
  inv_val := by
    by_cases hM0 : M = 0
    · subst hM0; rw [pow_zero] at hc
      haveI : Subsingleton k := subsingleton_of_zero_eq_one hc.symm
      exact Subsingleton.elim _ _
    · rw [sHAdic, expTrunc_mul_of_pow_eq_zero hc]
      norm_num [expTrunc_zero_arg (Nat.pos_of_ne_zero hM0)]

@[simp]
theorem sHAdicUnit_val {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) :
    ((sHAdicUnit hc : kˣ) : k) = sHAdic M c := rfl

theorem sHAdicUnit_zpow_one_val {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) :
    (((sHAdicUnit hc) ^ (1 : ℤ) : kˣ) : k) = sHAdic M c := by
  rw [zpow_one, sHAdicUnit_val]

/-- Action of `rMatrix (expHalfTrunc M) c` on `V ⊗[k] V` splits into `Sym²V` and `Λ²V`. -/
theorem sl2_pairAction_rMatrix_expHalfTrunc (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k]
    (c : k) :
    (Rep.pairAction (sl2FundRep k) (sl2FundRep k)
        ((sl2CasimirData k).rMatrix (expHalfTrunc M) c) :
        Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) =
      expTrunc M ((1 / 4 : ℚ) • c) • projSymV k +
        expTrunc M ((-3 / 4 : ℚ) • c) • projAltV k := by
  let Φ := Rep.pairAction (sl2FundRep k) (sl2FundRep k)
  have heval : (sl2CasimirData k).rMatrix (expHalfTrunc M) c =
      ∑ r ∈ Finset.range M, qK k (((2 ^ r * r.factorial : ℕ) : ℚ)⁻¹) • (c • (sl2CasimirData k).t) ^ r := by
    have h1 : (sl2CasimirData k).rMatrix (expHalfTrunc M) c =
        ∑ r ∈ Finset.range M, ((2 ^ r * r.factorial : ℕ) : ℚ)⁻¹ • (c • (sl2CasimirData k).t) ^ r := by
      simp [CasimirData.rMatrix, expHalfTrunc, map_sum, map_smul, map_pow, eval_X]
    rw [h1]
    exact Finset.sum_congr rfl fun r _ => (algebra_compatible_smul k _ _).symm
  have hscale : ∀ (q : ℚ) (r : ℕ),
      qK k (((2 ^ r * r.factorial : ℕ) : ℚ)⁻¹) * ((q • c) ^ r) =
        ((r.factorial : ℚ)⁻¹) • (((q / 2) • c) ^ r) := by
    intro q r
    have hp : ∀ (u : ℚ), (u • c) ^ r = (u ^ r) • c ^ r := by
      intro u; induction r with
      | zero => simp
      | succ r ih => rw [pow_succ, pow_succ, pow_succ, ih, smul_mul_smul_comm]
    rw [hp q, hp (q / 2), ← Algebra.smul_def, smul_smul, smul_smul]
    congr 1
    push_cast
    rw [div_pow, mul_inv_rev]
    ring
  have hterm : ∀ r : ℕ,
      (Φ (qK k (((2 ^ r * r.factorial : ℕ) : ℚ)⁻¹) • (c • (sl2CasimirData k).t) ^ r) :
          Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) =
        (((r.factorial : ℚ)⁻¹) • (((1 / 4 : ℚ) • c) ^ r)) • projSymV k +
          (((r.factorial : ℚ)⁻¹) • (((-3 / 4 : ℚ) • c) ^ r)) • projAltV k := by
    intro r
    rw [algHom_map_smul Φ, map_pow, algHom_map_smul Φ]
    have h1 : (c • Φ (sl2CasimirData k).t : Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) =
        ((1 / 2 : ℚ) • c) • projSymV k + ((-3 / 2 : ℚ) • c) • projAltV k := by
      change c • (Rep.pairAction (sl2FundRep k) (sl2FundRep k) (sl2CasimirData k).t :
          Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) = _
      rw [sl2_pairAction_casimir_proj, smul_add, smul_smul, smul_smul]
      have hs1 : c * qK k (1 / 2) = (1 / 2 : ℚ) • c := by
        rw [Algebra.smul_def, mul_comm]
      have hs2 : c * qK k (-3 / 2) = (-3 / 2 : ℚ) • c := by
        rw [Algebra.smul_def, mul_comm]
      rw [hs1, hs2]
    change qK k (((2 ^ r * r.factorial : ℕ) : ℚ)⁻¹) •
        (c • Φ (sl2CasimirData k).t : Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) ^ r = _
    rw [h1, pow_orthog_proj, smul_add, smul_smul, smul_smul,
      hscale (1 / 2 : ℚ) r, hscale (-3 / 2 : ℚ) r,
      show ((1 / 2 : ℚ) / 2) = 1 / 4 by norm_num,
      show ((-3 / 2 : ℚ) / 2) = -3 / 4 by norm_num]
  change (Φ ((sl2CasimirData k).rMatrix (expHalfTrunc M) c) :
      Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k))) = _
  rw [heval, map_sum]
  refine (Finset.sum_congr rfl fun r _ => hterm r).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.sum_smul, ← Finset.sum_smul, ← expTrunc, ← expTrunc]

/-- **Spectral Decomposition of the Rescaled Two-Strand `h`-Adic `sl₂` Braiding:**
    `s_M(c) • β_{V,V} = q_M(c) • P₊ + (-q_M(c)⁻¹) • P₋` modulo `c ^ M = 0`. -/
theorem sl2_braiding_eigen_decomp {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) :
    sHAdic M c • (Rep.braidingHom (expHalfTrunc M) c (sl2FundRep k) (sl2FundRep k)).f =
      qHAdic M c • projSymV k + (-qiHAdic M c) • projAltV k := by
  change sHAdic M c • (flipEndV k *
      Rep.pairAction (sl2FundRep k) (sl2FundRep k)
        ((sl2CasimirData k).rMatrix (expHalfTrunc M) c)) = _
  rw [sl2_pairAction_rMatrix_expHalfTrunc, mul_add, mul_smul_comm, mul_smul_comm,
    flipEndV_mul_projSymV, flipEndV_mul_projAltV_smul, smul_add,
    smul_smul, smul_smul, smul_smul, mul_neg_one,
    sHAdic, expTrunc_mul_of_pow_eq_zero hc, expTrunc_mul_of_pow_eq_zero hc,
    qHAdic, qiHAdic]
  congr 2
  · rw [show ((1 / 4 : ℚ) + 1 / 4) = 1 / 2 by norm_num]
  · congr 1
    rw [show ((1 / 4 : ℚ) + -3 / 4) = -1 / 2 by norm_num]

/-- Two-strand Hecke quadratic `(g₀ - q_M • 1)(g₀ + q_M⁻¹ • 1) = 0` on `V ⊗[k] V` mod `c ^ M = 0`. -/
theorem sl2_braiding_twoStrand_hecke_quad {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) :
    let g0 := sHAdic M c • (Rep.braidingHom (expHalfTrunc M) c (sl2FundRep k) (sl2FundRep k)).f
    (g0 - qHAdic M c • 1) * (g0 + qiHAdic M c • 1) = 0 := by
  intro g0
  have hg0 : g0 = qHAdic M c • projSymV k + (-qiHAdic M c) • projAltV k :=
    sl2_braiding_eigen_decomp hc
  have hL : g0 - qHAdic M c • 1 = (-(qHAdic M c + qiHAdic M c)) • projAltV k := by
    apply sub_eq_of_eq_add
    rw [hg0, ← projSymV_add_projAltV k, smul_add]
    calc qHAdic M c • projSymV k + (-qiHAdic M c) • projAltV k
        = (-(qHAdic M c + qiHAdic M c) + qHAdic M c) • projAltV k +
            qHAdic M c • projSymV k := by
          rw [show -(qHAdic M c + qiHAdic M c) + qHAdic M c = -qiHAdic M c by ring, add_comm]
      _ = (-(qHAdic M c + qiHAdic M c)) • projAltV k +
            (qHAdic M c • projSymV k + qHAdic M c • projAltV k) := by
          rw [add_smul]; abel
  have hR : g0 + qiHAdic M c • 1 = (qHAdic M c + qiHAdic M c) • projSymV k := by
    rw [hg0, ← projSymV_add_projAltV k, smul_add, add_smul]
    have hzero : (-qiHAdic M c) • projAltV k + qiHAdic M c • projAltV k = 0 := by
      rw [← add_smul, neg_add_cancel, zero_smul]
    calc qHAdic M c • projSymV k + (-qiHAdic M c) • projAltV k +
          (qiHAdic M c • projSymV k + qiHAdic M c • projAltV k)
        = (qHAdic M c • projSymV k + qiHAdic M c • projSymV k) +
            ((-qiHAdic M c) • projAltV k + qiHAdic M c • projAltV k) := by abel
      _ = qHAdic M c • projSymV k + qiHAdic M c • projSymV k := by rw [hzero, add_zero]
  rw [hL, hR, smul_mul_smul_comm, projAltV_mul_projSymV, smul_zero]

/-- **All-Strand `h`-Adic `sl₂` KZ Braid Generator Hecke Quadratic (`(g - q_M)(g + q_M⁻¹) = 0`):**
    for any `P : Rep.BraidData (sl2CasimirData k)` with `P.E = expHalfTrunc M` and `P.c ^ M = 0`,
    every rescaled Artin generator `g = s_M(P.c) • (genAut P (sl2FundRep k) m j).hom.f` on
    `tensorPowLeft P (sl2FundRep k) m` satisfies `(g - q_M • 1) * (g + q_M⁻¹ • 1) = 0`. -/
theorem hadicKZBraidGen_hecke_quad {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) {M : ℕ}
    (hE : P.E = expHalfTrunc M) (hcM : P.c ^ M = 0) (m : ℕ) (j : Fin m) :
    let g : Module.End k (tensorPowLeft P (sl2FundRep k) m).V :=
      sHAdic M P.c • (genAut P (sl2FundRep k) m j).hom.f
    (g - qHAdic M P.c • 1) * (g + qiHAdic M P.c • 1) = 0 := by
  letI := Rep.monoidal P.toAssocData
  letI := Rep.braided P
  have hβ : (β_ (sl2FundRep k) (sl2FundRep k)).hom =
      Rep.braidingHom (expHalfTrunc M) P.c (sl2FundRep k) (sl2FundRep k) := by
    change Rep.braidingHom P.E P.c (sl2FundRep k) (sl2FundRep k) = _
    rw [hE]
  have htwo : (sHAdic M P.c • (β_ (sl2FundRep k) (sl2FundRep k)).hom.f - qHAdic M P.c • 1) *
      (sHAdic M P.c • (β_ (sl2FundRep k) (sl2FundRep k)).hom.f + qiHAdic M P.c • 1) = 0 := by
    rw [hβ]
    exact sl2_braiding_twoStrand_hecke_quad hcM
  exact strand_hecke_quad_alg P.toAssocData (sl2FundRep k)
    (β_ (sl2FundRep k) (sl2FundRep k)).hom
    (sHAdic M P.c) (qHAdic M P.c) (qiHAdic M P.c) htwo (m + 1) (j : ℕ) (by omega)

end Sl2CasimirAndHecke

/-! ## §4. Coordinate Isomorphism, Matrix Representation, Cartan Hamming-Weight Conservation,
    and `c = 0` Permutation Limit -/

section CoordAndHammingWeight

private theorem fin2_eq_zero_or_one (x : Fin 2) : x = 0 ∨ x = 1 := by
  fin_cases x <;> simp

/-- Underlying `n`-strand object tower `((k ⊗ V) ⊗ ⋯) ⊗ V` of `sl2FundRep k`,
    definitionally equal to `tpow (sl2FundRep k) n` whenever `P.U = sl2CounitData k`. -/
noncomputable def tpowSl2Obj (k : Type) [CommRing k] [Algebra ℚ k] :
    ℕ → Rep.{0, 0, 0} (sl2CasimirData k)
  | 0 => Rep.unit (sl2CounitData k)
  | n + 1 => Rep.tensorObj (tpowSl2Obj k n) (sl2FundRep k)

theorem tpow_eq_tpowSl2Obj {k : Type} [CommRing k] [Algebra ℚ k]
    (P : AssocData (sl2CasimirData k)) (hU : P.U = sl2CounitData k) :
    ∀ n : ℕ, (@tpow _ _ (Rep.monoidal P) (sl2FundRep k) n) = tpowSl2Obj k n
  | 0 => by
    change Rep.unit P.U = Rep.unit (sl2CounitData k)
    rw [hU]
  | n + 1 => by
    change Rep.tensorObj (@tpow _ _ (Rep.monoidal P) (sl2FundRep k) n) (sl2FundRep k) =
      Rep.tensorObj (tpowSl2Obj k n) (sl2FundRep k)
    rw [tpow_eq_tpowSl2Obj P hU n]

/-- Inductive coordinate isomorphism `(tpowSl2Obj k n).V ≃ₗ[k] ((Fin n → Fin 2) → k)`. -/
noncomputable def coordEquiv (k : Type) [CommRing k] [Algebra ℚ k] :
    ∀ n : ℕ, (tpowSl2Obj k n).V ≃ₗ[k] ((Fin n → Fin 2) → k)
  | 0 =>
    { toFun := fun (r : k) _ => r
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      invFun := fun g => g Fin.elim0
      left_inv := fun _ => rfl
      right_inv := fun g => by
        ext a
        exact congrArg g (Subsingleton.elim Fin.elim0 a) }
  | n + 1 =>
    let fwd : ((tpowSl2Obj k n).V ⊗[k] (Fin 2 → k)) →ₗ[k] ((Fin (n + 1) → Fin 2) → k) :=
      TensorProduct.lift (LinearMap.mk₂ k
        (fun (w : (tpowSl2Obj k n).V) (v : Fin 2 → k) (a : Fin (n + 1) → Fin 2) =>
          (coordEquiv k n w) (Fin.init a) * v (a (Fin.last n)))
        (fun w₁ w₂ v => by ext a; simp [add_mul])
        (fun r w v => by ext a; simp [mul_assoc])
        (fun w v₁ v₂ => by ext a; simp [mul_add])
        (fun r w v => by ext a; simp [mul_left_comm]))
    have hfwd : ∀ (w : (tpowSl2Obj k n).V) (v : Fin 2 → k) (a : Fin (n + 1) → Fin 2),
        fwd (w ⊗ₜ[k] v) a = (coordEquiv k n w) (Fin.init a) * v (a (Fin.last n)) :=
      fun _ _ _ => rfl
    LinearEquiv.ofLinear fwd
      { toFun := fun g =>
          (coordEquiv k n).symm (fun a₀ => g (Fin.snoc a₀ 0)) ⊗ₜ[k]
              (Pi.single (0 : Fin 2) (1 : k) : Fin 2 → k) +
            (coordEquiv k n).symm (fun a₀ => g (Fin.snoc a₀ 1)) ⊗ₜ[k]
              (Pi.single (1 : Fin 2) (1 : k) : Fin 2 → k)
        map_add' := fun g₁ g₂ => by
          have ha0 : (fun a₀ => (g₁ + g₂) (Fin.snoc a₀ 0)) =
              (fun a₀ => g₁ (Fin.snoc a₀ 0)) + (fun a₀ => g₂ (Fin.snoc a₀ 0)) := rfl
          have ha1 : (fun a₀ => (g₁ + g₂) (Fin.snoc a₀ 1)) =
              (fun a₀ => g₁ (Fin.snoc a₀ 1)) + (fun a₀ => g₂ (Fin.snoc a₀ 1)) := rfl
          rw [ha0, ha1, map_add, map_add, TensorProduct.add_tmul, TensorProduct.add_tmul]
          abel
        map_smul' := fun r g => by
          have ha0 : (fun a₀ => (r • g) (Fin.snoc a₀ 0)) = r • (fun a₀ => g (Fin.snoc a₀ 0)) := rfl
          have ha1 : (fun a₀ => (r • g) (Fin.snoc a₀ 1)) = r • (fun a₀ => g (Fin.snoc a₀ 1)) := rfl
          rw [ha0, ha1, map_smul, map_smul, ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul',
            RingHom.id_apply, smul_add] }
      (by
        refine LinearMap.ext fun g => funext fun a => ?_
        change fwd ((coordEquiv k n).symm (fun a₀ => g (Fin.snoc a₀ 0)) ⊗ₜ[k]
            (Pi.single (0 : Fin 2) (1 : k) : Fin 2 → k) +
          (coordEquiv k n).symm (fun a₀ => g (Fin.snoc a₀ 1)) ⊗ₜ[k]
            (Pi.single (1 : Fin 2) (1 : k) : Fin 2 → k)) a = g a
        rw [fwd.map_add, Pi.add_apply, hfwd, hfwd,
          LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
        rcases fin2_eq_zero_or_one (a (Fin.last n)) with h0 | h1
        · rw [h0, Pi.single_eq_same, Pi.single_eq_of_ne (by decide : (0 : Fin 2) ≠ 1),
            mul_one, mul_zero, add_zero, ← h0, Fin.snoc_init_self]
        · rw [h1, Pi.single_eq_of_ne (by decide : (1 : Fin 2) ≠ 0), Pi.single_eq_same,
            mul_zero, mul_one, zero_add, ← h1, Fin.snoc_init_self])
      (TensorProduct.ext' fun (w : (tpowSl2Obj k n).V) (v : Fin 2 → k) => by
        simp only [fwd, LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk,
          TensorProduct.lift.tmul, LinearMap.mk₂_apply, Fin.init_snoc, Fin.snoc_last]
        have hw0 : (fun a₀ => coordEquiv k n w a₀ * v 0) = v 0 • coordEquiv k n w := by
          ext a₀; simp [mul_comm]
        have hw1 : (fun a₀ => coordEquiv k n w a₀ * v 1) = v 1 • coordEquiv k n w := by
          ext a₀; simp [mul_comm]
        have hv : v 0 • (Pi.single (0 : Fin 2) (1 : k) : Fin 2 → k) +
            v 1 • (Pi.single (1 : Fin 2) (1 : k) : Fin 2 → k) = v := by
          ext j; fin_cases j <;> simp
        rw [hw0, hw1, map_smul, map_smul, LinearEquiv.symm_apply_apply,
          TensorProduct.smul_tmul, TensorProduct.smul_tmul, ← TensorProduct.tmul_add, hv]
        rfl)

/-- Standard monomial basis tensor `1 ⊗ e_{a_0} ⊗ ⋯ ⊗ e_{a_{n-1}}` in `(tpowSl2Obj k n).V`. -/
noncomputable def stdTvec (k : Type) [CommRing k] [Algebra ℚ k] :
    ∀ {n : ℕ}, (Fin n → Fin 2) → (tpowSl2Obj k n).V
  | 0, _ => (1 : k)
  | _ + 1, a =>
    stdTvec k (Fin.init a) ⊗ₜ[k] (Pi.single (a (Fin.last _)) (1 : k) : Fin 2 → k)

theorem coordEquiv_stdTvec (k : Type) [CommRing k] [Algebra ℚ k] :
    ∀ {n : ℕ} (a : Fin n → Fin 2),
      coordEquiv k n (stdTvec k a) = (Pi.single a (1 : k) : (Fin n → Fin 2) → k)
  | 0, a => by
    ext b
    rw [Subsingleton.elim b a, Pi.single_eq_same]
    rfl
  | n + 1, a => by
    ext b
    change coordEquiv k n (stdTvec k (Fin.init a)) (Fin.init b) *
        (Pi.single (a (Fin.last n)) (1 : k) : Fin 2 → k) (b (Fin.last n)) =
      (Pi.single a (1 : k) : (Fin (n + 1) → Fin 2) → k) b
    rw [coordEquiv_stdTvec k (Fin.init a)]
    by_cases h1 : Fin.init b = Fin.init a
    · by_cases h2 : b (Fin.last n) = a (Fin.last n)
      · have hba : b = a := by
          rw [← Fin.snoc_init_self b, ← Fin.snoc_init_self a, h1, h2]
        subst hba; simp
      · have hba : b ≠ a := fun h => h2 (congrArg (· (Fin.last n)) h)
        simp [h2, hba]
    · have hba : b ≠ a := fun h => h1 (congrArg Fin.init h)
      simp [h1, hba]

theorem symm_coordEquiv_single (k : Type) [CommRing k] [Algebra ℚ k] {n : ℕ}
    (a : Fin n → Fin 2) :
    (coordEquiv k n).symm (Pi.single a (1 : k) : (Fin n → Fin 2) → k) = stdTvec k a := by
  rw [← coordEquiv_stdTvec k a, LinearEquiv.symm_apply_apply]

private theorem ite_eq_pi_single (k : Type*) [CommRing k] {ι : Type*} [DecidableEq ι] (j : ι) :
    (fun j' : ι => if j' = j then (1 : k) else 0) = (Pi.single j (1 : k) : ι → k) := by
  ext j'; simp [Pi.single_apply]

/-- `k`-algebra isomorphism from `Module.End k (tpowSl2Obj k n).V` to `2^n × 2^n` matrices. -/
noncomputable def endToMat (k : Type) [CommRing k] [Algebra ℚ k] (n : ℕ) :
    Module.End k (tpowSl2Obj k n).V ≃ₐ[k] Matrix (Fin n → Fin 2) (Fin n → Fin 2) k :=
  { toFun := fun f =>
      LinearMap.toMatrix' ((coordEquiv k n).toLinearMap ∘ₗ f ∘ₗ (coordEquiv k n).symm.toLinearMap)
    invFun := fun M =>
      (coordEquiv k n).symm.toLinearMap ∘ₗ Matrix.toLin' M ∘ₗ (coordEquiv k n).toLinearMap
    left_inv := fun f => by
      dsimp only
      rw [Matrix.toLin'_toMatrix']
      ext x
      simp
    right_inv := fun M => by
      dsimp only
      have h : (coordEquiv k n).toLinearMap ∘ₗ
          ((coordEquiv k n).symm.toLinearMap ∘ₗ Matrix.toLin' M ∘ₗ (coordEquiv k n).toLinearMap) ∘ₗ
          (coordEquiv k n).symm.toLinearMap = Matrix.toLin' M := by
        ext v; simp
      rw [h, LinearMap.toMatrix'_toLin']
    map_mul' := fun f g => by
      rw [← LinearMap.toMatrix'_mul]
      congr 1
      ext v
      simp
    map_add' := fun f g => by
      rw [LinearMap.add_comp, LinearMap.comp_add, map_add]
    commutes' := fun r => by
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
      change LinearMap.toMatrix'
        ((coordEquiv k n).toLinearMap ∘ₗ (r • LinearMap.id) ∘ₗ (coordEquiv k n).symm.toLinearMap) =
        r • 1
      rw [LinearMap.smul_comp, LinearMap.comp_smul, map_smul]
      congr 1
      have h : (coordEquiv k n).toLinearMap ∘ₗ LinearMap.id ∘ₗ
          (coordEquiv k n).symm.toLinearMap = LinearMap.id := by
        ext v; simp
      rw [h, LinearMap.toMatrix'_id] }

/-- Hamming weight `|{i | a i = 1}|` of a basis state `a : Fin n → Fin 2`. -/
def hammingWt {n : ℕ} (a : Fin n → Fin 2) : ℕ :=
  (Finset.univ.filter fun i => a i = 1).card

/-- Integer Cartan weight `∑_i (1 - 2 a_i) = n - 2 · hammingWt(a)`. -/
def cartanWt {n : ℕ} (a : Fin n → Fin 2) : ℤ :=
  ∑ i : Fin n, if a i = 0 then 1 else -1

theorem cartanWt_eq_sub_two_hammingWt {n : ℕ} (a : Fin n → Fin 2) :
    cartanWt a = (n : ℤ) - 2 * (hammingWt a : ℤ) := by
  unfold cartanWt hammingWt
  have hterm : ∀ i : Fin n,
      (if a i = 0 then (1 : ℤ) else -1) = 1 - 2 * (if a i = 1 then 1 else 0) := by
    intro i; rcases fin2_eq_zero_or_one (a i) with h | h <;> simp [h]
  simp_rw [hterm, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_one, ← Finset.mul_sum, Finset.sum_boole]

/-- A matrix `M` preserves Hamming weight if `M a b ≠ 0 → hammingWt a = hammingWt b`. -/
def PreservesHammingWt {R : Type*} [Zero R] {n : ℕ}
    (M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R) : Prop :=
  ∀ a b : Fin n → Fin 2, M a b ≠ 0 → hammingWt a = hammingWt b

theorem preservesHammingWt_one {R : Type*} [Semiring R] {n : ℕ} :
    PreservesHammingWt (1 : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R) := by
  intro a b hne
  by_cases hab : a = b
  · rw [hab]
  · exact absurd (Matrix.one_apply_ne hab) hne

theorem preservesHammingWt_add {R : Type*} [AddGroup R] {n : ℕ}
    {M N : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R}
    (hM : PreservesHammingWt M) (hN : PreservesHammingWt N) :
    PreservesHammingWt (M + N) := by
  intro a b hne
  by_cases hm : M a b = 0
  · rw [Matrix.add_apply, hm, zero_add] at hne
    exact hN a b hne
  · exact hM a b hm

theorem preservesHammingWt_sub {R : Type*} [AddGroup R] {n : ℕ}
    {M N : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R}
    (hM : PreservesHammingWt M) (hN : PreservesHammingWt N) :
    PreservesHammingWt (M - N) := by
  intro a b hne
  by_cases hm : M a b = 0
  · rw [Matrix.sub_apply, hm, zero_sub, neg_ne_zero] at hne
    exact hN a b hne
  · exact hM a b hm

theorem preservesHammingWt_smul {S R : Type*} [Zero R] [SMulZeroClass S R] {n : ℕ}
    (s : S) {M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R} (hM : PreservesHammingWt M) :
    PreservesHammingWt (s • M) := by
  intro a b hne
  apply hM a b
  intro hm
  rw [Matrix.smul_apply, hm, smul_zero] at hne
  exact hne rfl

theorem preservesHammingWt_mul {R : Type*} [Semiring R] {n : ℕ}
    {M N : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R}
    (hM : PreservesHammingWt M) (hN : PreservesHammingWt N) :
    PreservesHammingWt (M * N) := by
  intro a b hne
  rw [Matrix.mul_apply] at hne
  obtain ⟨c, _, hc⟩ := Finset.exists_ne_zero_of_sum_ne_zero hne
  exact (hM a c (left_ne_zero_of_mul hc)).trans (hN c b (right_ne_zero_of_mul hc))

theorem preservesHammingWt_sum {R ι : Type*} [AddCommGroup R] {n : ℕ}
    (s : Finset ι) (f : ι → Matrix (Fin n → Fin 2) (Fin n → Fin 2) R)
    (hf : ∀ i ∈ s, PreservesHammingWt (f i)) :
    PreservesHammingWt (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => intro _ _ h; exact absurd rfl h
  | insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact preservesHammingWt_add (hf i (Finset.mem_insert_self i s))
      (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

/-- Total site weight `∏ i, w (a i)` depends only on `hammingWt a` (`w(0)^{n - wt} · w(1)^{wt}`). -/
theorem prod_siteWeight_eq_of_hammingWt_eq {R : Type*} [CommRing R] {n : ℕ}
    (w : Fin 2 → R) {a b : Fin n → Fin 2} (hwt : hammingWt a = hammingWt b) :
    (∏ i : Fin n, w (a i)) = ∏ i : Fin n, w (b i) := by
  have hformula : ∀ c : Fin n → Fin 2,
      (∏ i : Fin n, w (c i)) = w 1 ^ hammingWt c * w 0 ^ (n - hammingWt c) := by
    intro c
    have hsplit := (Finset.prod_filter_mul_prod_filter_not Finset.univ
      (fun i : Fin n => c i = 1) (fun i => w (c i))).symm
    rw [hsplit]
    have h1 : (∏ x ∈ Finset.univ.filter (fun i : Fin n => c i = 1), w (c x)) =
        w 1 ^ hammingWt c := by
      have hc1 : ∀ x ∈ Finset.univ.filter (fun i : Fin n => c i = 1), w (c x) = w 1 :=
        fun x hx => by rw [(Finset.mem_filter.mp hx).2]
      rw [Finset.prod_congr rfl hc1, Finset.prod_const, hammingWt]
    have h0 : (∏ x ∈ Finset.univ.filter (fun i : Fin n => ¬c i = 1), w (c x)) =
        w 0 ^ (n - hammingWt c) := by
      have hc0 : ∀ x ∈ Finset.univ.filter (fun i : Fin n => ¬c i = 1), w (c x) = w 0 := by
        intro x hx
        have hne := (Finset.mem_filter.mp hx).2
        rcases fin2_eq_zero_or_one (c x) with hz | ho
        · rw [hz]
        · exact absurd ho hne
      have hcard : (Finset.univ.filter (fun i : Fin n => ¬c i = 1)).card = n - hammingWt c := by
        have htot := Finset.filter_card_add_filter_neg_card_eq_card
          (s := (Finset.univ : Finset (Fin n))) (fun i : Fin n => c i = 1)
        rw [Finset.card_univ, Fintype.card_fin] at htot
        unfold hammingWt
        omega
      rw [Finset.prod_congr rfl hc0, Finset.prod_const, hcard]
    rw [h1, h0]
  rw [hformula a, hformula b, hwt]

/-- **Every Hamming-weight-preserving matrix commutes with `siteWeight w` for EVERY `w : Fin 2 → R`.** -/
theorem comm_siteWeight_of_preservesHammingWt {R : Type*} [CommRing R] {n : ℕ}
    {M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R} (hM : PreservesHammingWt M)
    (w : Fin 2 → R) :
    M * QOU.IwahoriHecke.QuantumTrace.siteWeight w =
      QOU.IwahoriHecke.QuantumTrace.siteWeight w * M := by
  ext a b
  rw [QOU.IwahoriHecke.QuantumTrace.siteWeight, Matrix.mul_diagonal, Matrix.diagonal_mul]
  by_cases h0 : M a b = 0
  · rw [h0, zero_mul, mul_zero]
  · rw [prod_siteWeight_eq_of_hammingWt_eq w (hM a b h0), mul_comm]

/-- Cartan generator `sl2H k` acts diagonally on `stdTvec k a` with eigenvalue `cartanWt a`. -/
theorem tpowSl2Obj_ρ_H_stdTvec (k : Type) [CommRing k] [Algebra ℚ k] :
    ∀ {n : ℕ} (a : Fin n → Fin 2),
      (tpowSl2Obj k n).ρ (sl2H k) (stdTvec k a) = (cartanWt a) • stdTvec k a
  | 0, a => by
    change (Rep.unit (sl2CounitData k)).ρ (sl2H k) (1 : k) = (cartanWt a) • (1 : k)
    rw [Rep.unit_ρ_apply]
    simp [sl2CounitData, cartanWt]
  | n + 1, a => by
    change (Rep.tensorObj (tpowSl2Obj k n) (sl2FundRep k)).ρ (sl2H k)
        (stdTvec k (Fin.init a) ⊗ₜ[k] (Pi.single (a (Fin.last n)) (1 : k) : Fin 2 → k)) = _
    rw [Rep.tensorObj_ρ]
    change Rep.pairAction (tpowSl2Obj k n) (sl2FundRep k) (sl2Comul k (sl2H k))
        (stdTvec k (Fin.init a) ⊗ₜ[k] (Pi.single (a (Fin.last n)) (1 : k) : Fin 2 → k)) = _
    rw [sl2Comul_H, map_add, Rep.pairAction_tmul, Rep.pairAction_tmul, map_one, map_one,
      LinearMap.add_apply, TensorProduct.map_tmul, TensorProduct.map_tmul,
      Module.End.one_apply, Module.End.one_apply, tpowSl2Obj_ρ_H_stdTvec k (Fin.init a),
      sl2FundRep_ρ_H]
    have hlast : Matrix.toLin' (matSl2H k) (Pi.single (a (Fin.last n)) (1 : k) : Fin 2 → k) =
        (if a (Fin.last n) = 0 then (1 : ℤ) else -1) •
          (Pi.single (a (Fin.last n)) (1 : k) : Fin 2 → k) := by
      rcases fin2_eq_zero_or_one (a (Fin.last n)) with h0 | h1
      · rw [h0]
        ext i; fin_cases i <;>
          simp [matSl2H, Matrix.toLin'_apply, Matrix.mulVec, dotProduct, Pi.single_apply]
      · rw [h1]
        ext i; fin_cases i <;>
          simp [matSl2H, Matrix.toLin'_apply, Matrix.mulVec, dotProduct, Pi.single_apply]
    rw [hlast, ← Int.cast_smul_eq_zsmul k, ← Int.cast_smul_eq_zsmul k,
      TensorProduct.smul_tmul, ← TensorProduct.tmul_add, ← add_smul,
      TensorProduct.tmul_smul, ← Int.cast_add, Int.cast_smul_eq_zsmul k]
    congr 1
    unfold cartanWt
    rw [Fin.sum_univ_castSucc]
    rfl

/-- **Every `Usl2 k`-equivariant linear endomorphism on `tpowSl2Obj k n` preserves Hamming weight!** -/
theorem preservesHammingWt_of_comm_sl2H {k : Type} [CommRing k] [Algebra ℚ k] {n : ℕ}
    (f : Module.End k (tpowSl2Obj k n).V)
    (hf : f ∘ₗ (tpowSl2Obj k n).ρ (sl2H k) = (tpowSl2Obj k n).ρ (sl2H k) ∘ₗ f) :
    PreservesHammingWt (endToMat k n f) := by
  intro a b hne
  by_contra hwt
  have hH : endToMat k n ((tpowSl2Obj k n).ρ (sl2H k)) =
      Matrix.diagonal (fun c : Fin n → Fin 2 => ((cartanWt c : ℤ) : k)) := by
    ext i j
    simp only [endToMat, AlgEquiv.coe_mk, Equiv.coe_fn_mk, LinearMap.toMatrix'_apply,
      LinearMap.comp_apply, LinearEquiv.coe_coe, ite_eq_pi_single, symm_coordEquiv_single,
      tpowSl2Obj_ρ_H_stdTvec, map_zsmul, coordEquiv_stdTvec, Pi.smul_apply, zsmul_eq_mul,
      Matrix.diagonal_apply]
    by_cases hij : j = i
    · subst hij; simp
    · have hji : i ≠ j := Ne.symm hij
      simp [hji]
  have hcomm : endToMat k n f * endToMat k n ((tpowSl2Obj k n).ρ (sl2H k)) =
      endToMat k n ((tpowSl2Obj k n).ρ (sl2H k)) * endToMat k n f := by
    rw [← map_mul, ← map_mul]
    exact congrArg (endToMat k n) hf
  rw [hH] at hcomm
  have hentry := congrArg (fun M => M a b) hcomm
  dsimp only at hentry
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul] at hentry
  have hdiff : qK k ((cartanWt a - cartanWt b : ℤ) : ℚ) * endToMat k n f a b = 0 := by
    have hcast : qK k ((cartanWt a - cartanWt b : ℤ) : ℚ) =
        ((cartanWt a : ℤ) : k) - ((cartanWt b : ℤ) : k) := by
      simp [qK]
    rw [hcast]
    linear_combination -hentry
  have hqne : ((cartanWt a - cartanWt b : ℤ) : ℚ) ≠ 0 := by
    rw [cartanWt_eq_sub_two_hammingWt a, cartanWt_eq_sub_two_hammingWt b]
    exact_mod_cast (show (n : ℤ) - 2 * (hammingWt a : ℤ) - ((n : ℤ) - 2 * (hammingWt b : ℤ)) ≠ 0
      by omega)
  have hzero : endToMat k n f a b = 0 := by
    calc endToMat k n f a b
        = (1 : ℚ) • endToMat k n f a b := (one_smul ℚ _).symm
      _ = (((cartanWt a - cartanWt b : ℤ) : ℚ)⁻¹ * ((cartanWt a - cartanWt b : ℤ) : ℚ)) •
            endToMat k n f a b := by rw [inv_mul_cancel₀ hqne]
      _ = ((cartanWt a - cartanWt b : ℤ) : ℚ)⁻¹ •
            (qK k ((cartanWt a - cartanWt b : ℤ) : ℚ) * endToMat k n f a b) := by
          rw [mul_smul, Algebra.smul_def ((cartanWt a - cartanWt b : ℤ) : ℚ)]
      _ = 0 := by rw [hdiff, smul_zero]
  exact hne hzero

/-- Transported `(m + 1)`-strand matrix unit of an automorphism in `Aut (tensorPowLeft P (sl2FundRep k) m)`
    when `P.U = sl2CounitData k`. -/
noncomputable def repAutToSl2MatUnits {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k) (m : ℕ) :
    Aut (tensorPowLeft P (sl2FundRep k) m) →*
      (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ :=
  let heq : tensorPowLeft P (sl2FundRep k) m = tpowSl2Obj k (m + 1) :=
    tpow_eq_tpowSl2Obj P.toAssocData hU (m + 1)
  (Units.map (endToMat k (m + 1)).toMonoidHom).comp
    ((repAutToEndUnits (tpowSl2Obj k (m + 1))).comp
      { toFun := fun u => eqToIso heq.symm ≪≫ u ≪≫ eqToIso heq
        map_one' := by
          refine Iso.ext ?_
          change eqToHom heq.symm ≫ 𝟙 _ ≫ eqToHom heq = 𝟙 _
          simp
        map_mul' := fun u v => by refine Iso.ext ?_; simp [Aut.Aut_mul_def] })

/-- Writhe-rescaled `h`-adic `sl₂` KZ matrix braid representation
    `BraidGroup m →* (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ`,
    multiplying each positive crossing by `s_M(P.c)`. -/
noncomputable def hadicKZBraidUnits {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hcM : P.c ^ M = 0) (m : ℕ) :
    BraidGroup m →* (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ where
  toFun β :=
    Units.map (Algebra.ofId k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)).toMonoidHom
      ((sHAdicUnit hcM) ^ Multiplicative.toAdd (exponentSum m β)) *
      repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β)
  map_one' := by simp
  map_mul' β₁ β₂ := by
    ext1
    simp only [map_mul, toAdd_mul, zpow_add, Units.val_mul, Units.coe_map, MonoidHom.coe_coe,
      RingHom.toMonoidHom_eq_coe, RingHom.coe_coe, AlgHom.toRingHom_eq_coe,
      Algebra.ofId_apply]
    have hcomm := Algebra.commutes
      (((sHAdicUnit hcM) ^ Multiplicative.toAdd (exponentSum m β₂) : kˣ) : k)
      ((repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β₁) :
        (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
    calc (algebraMap k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
              ↑(sHAdicUnit hcM ^ Multiplicative.toAdd (exponentSum m β₁)) *
            algebraMap k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
              ↑(sHAdicUnit hcM ^ Multiplicative.toAdd (exponentSum m β₂))) *
          (((repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β₁) :
              (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ) :
              Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k) *
            ((repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β₂) :
              (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ) :
              Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k))
        = algebraMap k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
            ↑(sHAdicUnit hcM ^ Multiplicative.toAdd (exponentSum m β₁)) *
          (algebraMap k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
              ↑(sHAdicUnit hcM ^ Multiplicative.toAdd (exponentSum m β₂)) *
            ((repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β₁) :
              (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ) :
              Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)) *
          ((repAutToSl2MatUnits P hU m (hadicBraidRep P (sl2FundRep k) m β₂) :
            (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)ˣ) :
            Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k) := by
            simp only [mul_assoc]
      _ = _ := by rw [hcomm]; simp only [mul_assoc]

/-- Underlying matrix of `hadicKZBraidUnits` on `BraidGroup m`. -/
noncomputable def hadicKZBraidMat {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hcM : P.c ^ M = 0) (m : ℕ) (β : BraidGroup m) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k :=
  (hadicKZBraidUnits P hU hcM m β : (Matrix _ _ k)ˣ)

theorem hadicKZBraidMat_eq {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hcM : P.c ^ M = 0) (m : ℕ) (β : BraidGroup m) :
    hadicKZBraidMat P hU hcM m β =
      (((sHAdicUnit hcM) ^ Multiplicative.toAdd (exponentSum m β) : kˣ) : k) •
        endToMat k (m + 1)
          ((eqToIso (tpow_eq_tpowSl2Obj P.toAssocData hU (m + 1)).symm ≪≫
            hadicBraidRep P (sl2FundRep k) m β ≪≫
            eqToIso (tpow_eq_tpowSl2Obj P.toAssocData hU (m + 1))).hom.f) := by
  change algebraMap k (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k)
      (((sHAdicUnit hcM) ^ Multiplicative.toAdd (exponentSum m β) : kˣ) : k) * _ = _
  rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  rfl

/-- **Every `hadicKZBraidMat` preserves Hamming weight** (by `sl2H` Cartan equivariance in `Rep`). -/
theorem preservesHammingWt_hadicKZBraidMat {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hcM : P.c ^ M = 0) (m : ℕ) (β : BraidGroup m) :
    PreservesHammingWt (hadicKZBraidMat P hU hcM m β) := by
  rw [hadicKZBraidMat_eq]
  refine preservesHammingWt_smul _ ?_
  set heq := tpow_eq_tpowSl2Obj P.toAssocData hU (m + 1)
  let φ : tpowSl2Obj k (m + 1) ⟶ tpowSl2Obj k (m + 1) :=
    (eqToIso heq.symm ≪≫ hadicBraidRep P (sl2FundRep k) m β ≪≫ eqToIso heq).hom
  exact preservesHammingWt_of_comm_sl2H φ.f (φ.comm (sl2H k))

/-- Matrix version of `hadicKZBraidGen_hecke_quad` on `hadicKZBraidMat P hU hcM m (σ j)`. -/
theorem hadicKZBraidMat_σ_hecke_quad {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hE : P.E = expHalfTrunc M) (hcM : P.c ^ M = 0) (m : ℕ) (j : Fin m) :
    let G := hadicKZBraidMat P hU hcM m (σ j)
    (G - qHAdic M P.c • 1) * (G + qiHAdic M P.c • 1) = 0 := by
  intro G
  let heq := tpow_eq_tpowSl2Obj P.toAssocData hU (m + 1)
  have hG : G = endToMat k (m + 1)
      (conjByIsoEndAlgHom (eqToIso heq.symm)
        (sHAdic M P.c • (genAut P (sl2FundRep k) m j).hom.f)) := by
    unfold G
    rw [hadicKZBraidMat_eq, exponentSum_σ, toAdd_ofAdd, sHAdicUnit_zpow_one_val,
      hadicBraidRep_σ, eqToIso_conj_hom_f heq (genAut P (sl2FundRep k) m j),
      ← map_smul (endToMat k (m + 1)),
      ← algHom_map_smul (conjByIsoEndAlgHom (eqToIso heq.symm))]
  rw [hG]
  exact algHom_preserves_factored_quad (endToMat k (m + 1)).toAlgHom
    (algHom_preserves_factored_quad (conjByIsoEndAlgHom (eqToIso heq.symm))
      (hadicKZBraidGen_hecke_quad P hE hcM m j))

/-! ### `c = 0` Swap Limit: `eval (c • x) (c • y) p = ε(p) + c • z` -/

private theorem eval_smul_eq_const_add_smul {k B : Type*} [CommRing k] [Algebra ℚ k]
    [Ring B] [Algebra k B] [Algebra ℚ B] [IsScalarTower ℚ k B]
    (c : k) (x y : B) (p : FreeAlgebra ℚ (Fin 2)) :
    ∃ z : B, eval (c • x) (c • y) p =
      algebraMap ℚ B (FreeAlgebra.algebraMapInv p) + c • z := by
  induction p using FreeAlgebra.induction with
  | grade0 r =>
    refine ⟨0, ?_⟩
    simp [FreeAlgebra.algebraMapInv]
  | grade1 i =>
    fin_cases i
    · exact ⟨x, by simp [FreeAlgebra.algebraMapInv]⟩
    · exact ⟨y, by simp [FreeAlgebra.algebraMapInv]⟩
  | add p₁ p₂ ih₁ ih₂ =>
    obtain ⟨z₁, hz₁⟩ := ih₁
    obtain ⟨z₂, hz₂⟩ := ih₂
    refine ⟨z₁ + z₂, ?_⟩
    rw [map_add, map_add, map_add, hz₁, hz₂, smul_add]
    abel
  | mul p₁ p₂ ih₁ ih₂ =>
    obtain ⟨z₁, hz₁⟩ := ih₁
    obtain ⟨z₂, hz₂⟩ := ih₂
    set r₁ : B := algebraMap ℚ B (FreeAlgebra.algebraMapInv p₁)
    set r₂ : B := algebraMap ℚ B (FreeAlgebra.algebraMapInv p₂)
    refine ⟨r₁ * z₂ + z₁ * r₂ + c • (z₁ * z₂), ?_⟩
    rw [map_mul, map_mul, map_mul, hz₁, hz₂]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add]
    abel

/-- Adjacent site-swap permutation matrix on `Fin n → Fin 2` (`a ↦ a ∘ swap i j`). -/
def adjSwapMat (R : Type*) [CommRing R] {m : ℕ} (j : Fin m) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R :=
  Matrix.of fun a b => if a = b ∘ Equiv.swap j.castSucc j.succ then 1 else 0

theorem adjSwapMat_eq_strandBraid_one (R : Type*) [CommRing R] {m : ℕ} (j : Fin m) :
    adjSwapMat R j = QOU.IwahoriHecke.TensorEmbed.strandBraid (1 : R) (1 : R) j := by
  ext a b
  rw [adjSwapMat, Matrix.of_apply, QOU.IwahoriHecke.TensorEmbed.strandBraid,
    QOU.IwahoriHecke.TensorEmbed.braidAt, QOU.IwahoriHecke.TensorEmbed.embedPair_apply,
    QOU.IwahoriHecke.RMatrix.rCheck_one, QOU.IwahoriHecke.RMatrix.flip, Matrix.of_apply]
  have hiff : (a = b ∘ Equiv.swap j.castSucc j.succ) ↔
      ((∀ k, k ≠ j.castSucc → k ≠ j.succ → a k = b k) ∧
        (a j.castSucc, a j.succ) = (b j.succ, b j.castSucc)) := by
    constructor
    · rintro rfl
      refine ⟨fun k hk1 hk2 => ?_, ?_⟩
      · simp [Equiv.swap_apply_of_ne_of_ne hk1 hk2]
      · simp [Equiv.swap_apply_left, Equiv.swap_apply_right]
    · rintro ⟨hoff, hp⟩
      funext k
      by_cases hk1 : k = j.castSucc
      · subst hk1; simpa [Equiv.swap_apply_left] using congrArg Prod.fst hp
      · by_cases hk2 : k = j.succ
        · subst hk2; simpa [Equiv.swap_apply_right] using congrArg Prod.snd hp
        · simp [Equiv.swap_apply_of_ne_of_ne hk1 hk2, hoff k hk1 hk2]
  by_cases hoff : ∀ k, k ≠ j.castSucc → k ≠ j.succ → a k = b k
  · rw [if_pos hoff]
    by_cases hp : (a j.castSucc, a j.succ) = (b j.succ, b j.castSucc)
    · rw [if_pos (hiff.mpr ⟨hoff, hp⟩), if_pos hp]
    · rw [if_neg (fun h => hp (hiff.mp h).2), if_neg hp]
  · rw [if_neg hoff, if_neg (fun h => hoff (hiff.mp h).1)]

theorem adjSwapMat_mul_self (R : Type*) [CommRing R] {m : ℕ} (j : Fin m) :
    adjSwapMat R j * adjSwapMat R j = 1 := by
  ext a b
  simp only [adjSwapMat, Matrix.mul_apply, Matrix.of_apply, Matrix.one_apply]
  rw [Fintype.sum_eq_single (b ∘ Equiv.swap j.castSucc j.succ)]
  · simp only [↓reduceIte, mul_one]
    have hinv : (b ∘ Equiv.swap j.castSucc j.succ) ∘ Equiv.swap j.castSucc j.succ = b := by
      funext x; simp
    rw [hinv]
  · intro c hc
    rw [if_neg hc, mul_zero]

theorem preservesHammingWt_adjSwapMat (R : Type*) [CommRing R] {m : ℕ} (j : Fin m) :
    PreservesHammingWt (adjSwapMat R j) := by
  intro a b hne
  simp only [adjSwapMat, Matrix.of_apply] at hne
  by_cases h : a = b ∘ Equiv.swap j.castSucc j.succ
  · subst h
    unfold hammingWt
    refine Finset.card_bij (fun i _ => Equiv.swap j.castSucc j.succ i)
      (fun i hi => by simpa using hi)
      (fun i₁ _ i₂ _ heq => (Equiv.swap j.castSucc j.succ).injective heq)
      (fun i hi => ⟨Equiv.swap j.castSucc j.succ i, ?_, by simp⟩)
    simpa using hi
  · exact absurd (if_neg h) hne

/-- Pure linear strand flip on `tpowSl2Obj k n` (`c = 0` model of `strand`). -/
noncomputable def pureStrandFlip (k : Type) [CommRing k] [Algebra ℚ k] :
    (n i : ℕ) → Module.End k (tpowSl2Obj k n).V
  | 0, _ => LinearMap.id
  | 1, _ => LinearMap.id
  | n + 2, i =>
    if i = n then
      (TensorProduct.assoc k (tpowSl2Obj k n).V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (flipEndV k) ∘ₗ
        (TensorProduct.assoc k (tpowSl2Obj k n).V (Fin 2 → k) (Fin 2 → k)).toLinearMap
    else
      TensorProduct.map (pureStrandFlip k (n + 1) i) LinearMap.id

theorem pureStrandFlip_last (k : Type) [CommRing k] [Algebra ℚ k] (n : ℕ) :
    pureStrandFlip k (n + 2) n =
      (TensorProduct.assoc k (tpowSl2Obj k n).V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (flipEndV k) ∘ₗ
        (TensorProduct.assoc k (tpowSl2Obj k n).V (Fin 2 → k) (Fin 2 → k)).toLinearMap := by
  simp [pureStrandFlip]

theorem pureStrandFlip_of_ne (k : Type) [CommRing k] [Algebra ℚ k] (n i : ℕ) (h : i ≠ n) :
    pureStrandFlip k (n + 2) i =
      TensorProduct.map (pureStrandFlip k (n + 1) i) LinearMap.id := by
  simp [pureStrandFlip, h]

theorem pureStrandFlip_stdTvec (k : Type) [CommRing k] [Algebra ℚ k] :
    ∀ (m : ℕ) (j : Fin m) (a : Fin (m + 1) → Fin 2),
      pureStrandFlip k (m + 1) (j : ℕ) (stdTvec k a) =
        stdTvec k (a ∘ Equiv.swap j.castSucc j.succ)
  | 0, j, _ => Fin.elim0 j
  | m + 1, j, a => by
    by_cases hj : (j : ℕ) = m
    · simp only [pureStrandFlip, hj, ↓reduceIte]
      change (TensorProduct.assoc k (tpowSl2Obj k m).V (Fin 2 → k) (Fin 2 → k)).symm
          (TensorProduct.map LinearMap.id (flipEndV k)
            (TensorProduct.assoc k (tpowSl2Obj k m).V (Fin 2 → k) (Fin 2 → k)
              ((stdTvec k (Fin.init (Fin.init a)) ⊗ₜ[k]
                Pi.single (Fin.init a (Fin.last m)) 1) ⊗ₜ[k]
                Pi.single (a (Fin.last (m + 1))) 1))) = _
      simp only [TensorProduct.assoc_tmul, TensorProduct.map_tmul, LinearMap.id_apply,
        flipEndV, LinearEquiv.coe_coe, TensorProduct.comm_tmul, TensorProduct.assoc_symm_tmul]
      set b := a ∘ Equiv.swap j.castSucc j.succ
      change (stdTvec k (Fin.init (Fin.init a)) ⊗ₜ[k] Pi.single (a (Fin.last (m + 1))) 1) ⊗ₜ[k]
          Pi.single (Fin.init a (Fin.last m)) 1 =
        (stdTvec k (Fin.init (Fin.init b)) ⊗ₜ[k] Pi.single (Fin.init b (Fin.last m)) 1) ⊗ₜ[k]
          Pi.single (b (Fin.last (m + 1))) 1
      have hinit2 : Fin.init (Fin.init a) = Fin.init (Fin.init b) := by
        ext x
        simp only [Fin.init, b, Function.comp_apply]
        have hx1 : x.castSucc.castSucc ≠ j.castSucc := by simp [Fin.ext_iff, hj]; omega
        have hx2 : x.castSucc.castSucc ≠ j.succ := by simp [Fin.ext_iff, hj]; omega
        rw [Equiv.swap_apply_of_ne_of_ne hx1 hx2]
      have h1 : a (Fin.last (m + 1)) = Fin.init b (Fin.last m) := by
        have hjl : j.succ = Fin.last (m + 1) := by ext; simp [hj]
        have hjm : (Fin.last m).castSucc = j.castSucc := by ext; simp [hj]
        simp only [Fin.init, b, Function.comp_apply, hjm, Equiv.swap_apply_left, hjl]
      have h2 : Fin.init a (Fin.last m) = b (Fin.last (m + 1)) := by
        have hjl : Fin.last (m + 1) = j.succ := by ext; simp [hj]
        have hjm : (Fin.last m).castSucc = j.castSucc := by ext; simp [hj]
        simp only [Fin.init, b, Function.comp_apply, hjl, Equiv.swap_apply_right, hjm]
      rw [hinit2, h1, h2]
    · simp only [pureStrandFlip, hj, ↓reduceIte]
      have hjlt : (j : ℕ) < m := by omega
      let j' : Fin m := ⟨j, hjlt⟩
      change TensorProduct.map (pureStrandFlip k (m + 1) (j' : ℕ)) LinearMap.id
          (stdTvec k (Fin.init a) ⊗ₜ[k] Pi.single (a (Fin.last (m + 1))) 1) = _
      rw [TensorProduct.map_tmul, LinearMap.id_apply, pureStrandFlip_stdTvec k m j' (Fin.init a)]
      set b := a ∘ Equiv.swap j.castSucc j.succ
      change stdTvec k (Fin.init a ∘ Equiv.swap j'.castSucc j'.succ) ⊗ₜ[k]
          Pi.single (a (Fin.last (m + 1))) 1 =
        stdTvec k (Fin.init b) ⊗ₜ[k] Pi.single (b (Fin.last (m + 1))) 1
      have hinit : Fin.init a ∘ Equiv.swap j'.castSucc j'.succ = Fin.init b := by
        ext x
        simp only [Fin.init, b, Function.comp_apply]
        by_cases hx1 : x = j'.castSucc
        · subst hx1
          have h1 : j'.castSucc.castSucc = j.castSucc := by ext; simp [j']
          have h2 : j'.succ.castSucc = j.succ := by ext; simp [j']
          rw [Equiv.swap_apply_left, h1, Equiv.swap_apply_left, h2]
        · by_cases hx2 : x = j'.succ
          · subst hx2
            have h1 : j'.succ.castSucc = j.succ := by ext; simp [j']
            have h2 : j'.castSucc.castSucc = j.castSucc := by ext; simp [j']
            rw [Equiv.swap_apply_right, h1, Equiv.swap_apply_right, h2]
          · have hx1' : x.castSucc ≠ j.castSucc := by
              intro hc; apply hx1; ext; simpa [j'] using congrArg Fin.val hc
            have hx2' : x.castSucc ≠ j.succ := by
              intro hc; apply hx2; ext; simpa [j'] using congrArg Fin.val hc
            rw [Equiv.swap_apply_of_ne_of_ne hx1 hx2, Equiv.swap_apply_of_ne_of_ne hx1' hx2']
      have hlast : a (Fin.last (m + 1)) = b (Fin.last (m + 1)) := by
        simp only [b, Function.comp_apply]
        have h1 : Fin.last (m + 1) ≠ j.castSucc := by simp [Fin.ext_iff]; omega
        have h2 : Fin.last (m + 1) ≠ j.succ := by simp [Fin.ext_iff]; omega
        rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
      rw [hinit, hlast]

theorem endToMat_pureStrandFlip (k : Type) [CommRing k] [Algebra ℚ k] (m : ℕ) (j : Fin m) :
    endToMat k (m + 1) (pureStrandFlip k (m + 1) (j : ℕ)) = adjSwapMat k j := by
  ext a b
  simp only [endToMat, AlgEquiv.coe_mk, Equiv.coe_fn_mk, LinearMap.toMatrix'_apply,
    LinearMap.comp_apply, LinearEquiv.coe_coe, ite_eq_pi_single, symm_coordEquiv_single,
    pureStrandFlip_stdTvec, coordEquiv_stdTvec, adjSwapMat, Matrix.of_apply]
  by_cases h : a = b ∘ Equiv.swap j.castSucc j.succ
  · subst h
    rw [Pi.single_eq_same, if_pos rfl]
  · rw [Pi.single_eq_of_ne h, if_neg h]

private theorem comp3_perturb {k M₁ M₂ M₃ M₄ : Type*} [CommRing k]
    [AddCommGroup M₁] [Module k M₁] [AddCommGroup M₂] [Module k M₂]
    [AddCommGroup M₃] [Module k M₃] [AddCommGroup M₄] [Module k M₄]
    (c : k) (f₀ f₁ : M₃ →ₗ[k] M₄) (g₀ g₁ : M₂ →ₗ[k] M₃) (h₀ h₁ : M₁ →ₗ[k] M₂) :
    (f₀ + c • f₁) ∘ₗ (g₀ + c • g₁) ∘ₗ (h₀ + c • h₁) =
      (f₀ ∘ₗ g₀ ∘ₗ h₀) +
        c • (f₀ ∘ₗ g₀ ∘ₗ h₁ + f₀ ∘ₗ g₁ ∘ₗ h₀ + c • (f₀ ∘ₗ g₁ ∘ₗ h₁) +
          f₁ ∘ₗ (g₀ + c • g₁) ∘ₗ (h₀ + c • h₁)) := by
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp,
    LinearMap.comp_smul, smul_add]
  abel

private theorem map_id_perturb {k M₁ M₂ : Type*} [CommRing k]
    [AddCommGroup M₁] [Module k M₁] [AddCommGroup M₂] [Module k M₂]
    (c : k) (f₀ f₁ : M₁ →ₗ[k] M₁) :
    TensorProduct.map (f₀ + c • f₁) (LinearMap.id : M₂ →ₗ[k] M₂) =
      TensorProduct.map f₀ LinearMap.id + c • TensorProduct.map f₁ LinearMap.id := by
  rw [TensorProduct.map_add_left, TensorProduct.map_smul_left]

private theorem sHAdic_eq_one_add_smul {k : Type*} [CommRing k] [Algebra ℚ k]
    {M : ℕ} (hM1 : 1 ≤ M) (c : k) :
    ∃ zs : k, sHAdic M c = 1 + c • zs := by
  obtain ⟨M', rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
  rw [sHAdic, expTrunc, Finset.sum_range_succ']
  refine ⟨∑ i ∈ Finset.range M',
      (((i + 1).factorial : ℚ)⁻¹ * (1 / 4 : ℚ) ^ (i + 1)) • c ^ i, ?_⟩
  simp only [Nat.factorial_zero, Nat.cast_one, inv_one, pow_zero, one_smul, add_comm (1 : k)]
  congr 1
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hp : ∀ r : ℕ, ((1 / 4 : ℚ) • c) ^ r = ((1 / 4 : ℚ) ^ r) • c ^ r := by
    intro r; induction r with
    | zero => simp
    | succ r ih => rw [pow_succ, pow_succ, pow_succ, ih, smul_mul_smul_comm]
  rw [hp (i + 1), smul_smul, pow_succ', smul_eq_mul, Algebra.smul_def, Algebra.smul_def]
  ring

private theorem strand_sl2_eq_pureStrandFlip_add_smul {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k) (n i : ℕ) :
    letI := Rep.monoidal P.toAssocData
    letI := Rep.braided P
    ∃ zn : Module.End k (tpowSl2Obj k n).V,
      (eqToIso (tpow_eq_tpowSl2Obj P.toAssocData hU n).symm ≪≫
        strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) n i ≪≫
        eqToIso (tpow_eq_tpowSl2Obj P.toAssocData hU n)).hom.f =
        pureStrandFlip k n i + P.c • zn := by
  letI := Rep.monoidal P.toAssocData
  letI := Rep.braided P
  let htpow : ∀ n : ℕ, (@tpow _ _ (Rep.monoidal P.toAssocData) (sl2FundRep k) n) = tpowSl2Obj k n :=
    fun n => tpow_eq_tpowSl2Obj P.toAssocData hU n
  have hβ : ∃ zb : Module.End k ((Fin 2 → k) ⊗[k] (Fin 2 → k)),
      (β_ (sl2FundRep k) (sl2FundRep k)).hom.f = flipEndV k + P.c • zb := by
    obtain ⟨zr, hzr⟩ := eval_smul_eq_const_add_smul P.c (sl2CasimirData k).t 0 P.E
    rw [smul_zero, P.hE, map_one] at hzr
    refine ⟨flipEndV k * Rep.pairAction (sl2FundRep k) (sl2FundRep k) zr, ?_⟩
    change flipEndV k * Rep.pairAction (sl2FundRep k) (sl2FundRep k)
      ((sl2CasimirData k).rMatrix P.E P.c) = _
    dsimp only [CasimirData.rMatrix]
    rw [hzr,
      algHom_map_add (Rep.pairAction (sl2FundRep k) (sl2FundRep k)),
      algHom_map_one (Rep.pairAction (sl2FundRep k) (sl2FundRep k)),
      algHom_map_smul (Rep.pairAction (sl2FundRep k) (sl2FundRep k)),
      mul_add, mul_one, mul_smul_comm]
  have hα_hom : ∀ W : Rep.{0, 0, 0} (sl2CasimirData k),
      ∃ za : (W.V ⊗[k] (Fin 2 → k)) ⊗[k] (Fin 2 → k) →ₗ[k] W.V ⊗[k] ((Fin 2 → k) ⊗[k] (Fin 2 → k)),
        (α_ W (sl2FundRep k) (sl2FundRep k)).hom.f =
          (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).toLinearMap + P.c • za := by
    intro W
    obtain ⟨zφ, hzφ⟩ := eval_smul_eq_const_add_smul P.c
      (QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg12 (sl2CasimirData k).t)
      (QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg23 (sl2CasimirData k).t) P.Φ
    rw [P.assoc.const, map_one] at hzφ
    refine ⟨(TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).toLinearMap ∘ₗ
        Rep.action3 W (sl2FundRep k) (sl2FundRep k) zφ, ?_⟩
    change (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).toLinearMap ∘ₗ
        Rep.action3 W (sl2FundRep k) (sl2FundRep k)
          ((sl2CasimirData k).assoc3 P.c P.hc P.Φ) = _
    rw [CasimirData.assoc3_eq, hzφ,
      algHom_map_add (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      algHom_map_one (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      algHom_map_smul (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      LinearMap.comp_add, LinearMap.comp_smul]
    rfl
  have hα_inv : ∀ W : Rep.{0, 0, 0} (sl2CasimirData k),
      ∃ za : W.V ⊗[k] ((Fin 2 → k) ⊗[k] (Fin 2 → k)) →ₗ[k] (W.V ⊗[k] (Fin 2 → k)) ⊗[k] (Fin 2 → k),
        (α_ W (sl2FundRep k) (sl2FundRep k)).inv.f =
          (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap + P.c • za := by
    intro W
    obtain ⟨zφ, hzφ⟩ := eval_smul_eq_const_add_smul P.c
      (QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg23 (sl2CasimirData k).t)
      (QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon.leg12 (sl2CasimirData k).t) P.Φ
    rw [P.assoc.const, map_one] at hzφ
    refine ⟨Rep.action3 W (sl2FundRep k) (sl2FundRep k) zφ ∘ₗ
        (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap, ?_⟩
    change Rep.action3 W (sl2FundRep k) (sl2FundRep k)
        ((sl2CasimirData k).assoc3Inv P.c P.hc P.Φ) ∘ₗ
        (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap = _
    rw [CasimirData.assoc3Inv_eq, hzφ,
      algHom_map_add (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      algHom_map_one (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      algHom_map_smul (Rep.action3 W (sl2FundRep k) (sl2FundRep k)),
      LinearMap.add_comp, LinearMap.smul_comp]
    rfl
  induction n generalizing i with
  | zero =>
    refine ⟨0, ?_⟩
    rw [eqToIso_conj_hom_f (htpow 0)
      (strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) 0 i)]
    have h0f : (strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) 0 i).hom.f = 1 := rfl
    rw [h0f, algHom_map_one, smul_zero, add_zero]
    rfl
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, ?_⟩
      rw [eqToIso_conj_hom_f (htpow 1)
        (strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) 1 i)]
      have h1f : (strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) 1 i).hom.f = 1 := rfl
      rw [h1f, algHom_map_one, smul_zero, add_zero]
      rfl
    | succ n =>
      by_cases hin : i = n
      · subst hin
        obtain ⟨zb, hzb⟩ := hβ
        have hgen : ∀ (W : Rep.{0, 0, 0} (sl2CasimirData k)) (hW : tpow (sl2FundRep k) i = W),
            ∃ zn : Module.End k ((W.V ⊗[k] (Fin 2 → k)) ⊗[k] (Fin 2 → k)),
              (eqToIso (congrArg (fun X => Rep.tensorObj (Rep.tensorObj X (sl2FundRep k)) (sl2FundRep k)) hW).symm ≪≫
                strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) (i + 2) i ≪≫
                eqToIso (congrArg (fun X => Rep.tensorObj (Rep.tensorObj X (sl2FundRep k)) (sl2FundRep k)) hW)).hom.f =
                ((TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap ∘ₗ
                  TensorProduct.map LinearMap.id (flipEndV k) ∘ₗ
                  (TensorProduct.assoc k W.V (Fin 2 → k) (Fin 2 → k)).toLinearMap) + P.c • zn := by
          intro W hW
          subst hW
          obtain ⟨za1', hza1'⟩ := hα_hom (tpow (sl2FundRep k) i)
          obtain ⟨za2', hza2'⟩ := hα_inv (tpow (sl2FundRep k) i)
          set A0 := (TensorProduct.assoc k (tpow (sl2FundRep k) i).V (Fin 2 → k) (Fin 2 → k)).toLinearMap
          set Ainv0 := (TensorProduct.assoc k (tpow (sl2FundRep k) i).V (Fin 2 → k) (Fin 2 → k)).symm.toLinearMap
          set B0 := TensorProduct.map (LinearMap.id : Module.End k (tpow (sl2FundRep k) i).V) (flipEndV k)
          set B1 := TensorProduct.map (LinearMap.id : Module.End k (tpow (sl2FundRep k) i).V) zb
          have hmid : TensorProduct.map (LinearMap.id : Module.End k (tpow (sl2FundRep k) i).V)
              (β_ (sl2FundRep k) (sl2FundRep k)).hom.f = B0 + P.c • B1 := by
            rw [hzb, TensorProduct.map_add_right, TensorProduct.map_smul_right]
          refine ⟨Ainv0 ∘ₗ B0 ∘ₗ za1' + Ainv0 ∘ₗ B1 ∘ₗ A0 + P.c • (Ainv0 ∘ₗ B1 ∘ₗ za1') +
              za2' ∘ₗ (B0 + P.c • B1) ∘ₗ (A0 + P.c • za1'), ?_⟩
          simp only [eqToIso_refl, Iso.refl_trans, Iso.trans_refl, strandIso_hom, strand_last, lastPair]
          change (α_ (tpow (sl2FundRep k) i) (sl2FundRep k) (sl2FundRep k)).inv.f ∘ₗ
              TensorProduct.map LinearMap.id (β_ (sl2FundRep k) (sl2FundRep k)).hom.f ∘ₗ
              (α_ (tpow (sl2FundRep k) i) (sl2FundRep k) (sl2FundRep k)).hom.f = _
          rw [hza1', hza2', hmid]
          exact comp3_perturb P.c Ainv0 za2' B0 B1 A0 za1'
        obtain ⟨zn, hzn⟩ := hgen (tpowSl2Obj k i) (htpow i)
        refine ⟨zn, ?_⟩
        rw [pureStrandFlip_last k i, ← hzn]
      · obtain ⟨zn1, hzn1⟩ := ih i
        have hgen : ∀ (W : Rep.{0, 0, 0} (sl2CasimirData k)) (hW : tpow (sl2FundRep k) (n + 1) = W)
            (f0 : Module.End k W.V) (zn' : Module.End k W.V),
            (eqToIso hW.symm ≪≫
              strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) (n + 1) i ≪≫
              eqToIso hW).hom.f = f0 + P.c • zn' →
            (eqToIso (congrArg (fun X => Rep.tensorObj X (sl2FundRep k)) hW).symm ≪≫
              strandIso (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)) (n + 2) i ≪≫
              eqToIso (congrArg (fun X => Rep.tensorObj X (sl2FundRep k)) hW)).hom.f =
              TensorProduct.map f0 LinearMap.id + P.c • TensorProduct.map zn' LinearMap.id := by
          intro W hW f0 zn' hf0
          subst hW
          simp only [eqToIso_refl, Iso.refl_trans, Iso.trans_refl, strandIso_hom] at hf0 ⊢
          rw [strand_of_ne _ hin]
          change TensorProduct.map (strand (sl2FundRep k) (β_ (sl2FundRep k) (sl2FundRep k)).hom (n + 1) i).f
              LinearMap.id = _
          rw [hf0]
          exact map_id_perturb P.c f0 zn'
        have hstep := hgen (tpowSl2Obj k (n + 1)) (htpow (n + 1)) (pureStrandFlip k (n + 1) i) zn1 hzn1
        refine ⟨TensorProduct.map zn1 LinearMap.id, ?_⟩
        rw [pureStrandFlip_of_ne k n i hin, ← hstep]

/-- Modulo `P.c`, `hadicKZBraidMat P hU hcM m (σ j)` equals `adjSwapMat k j + P.c • Z`. -/
theorem hadicKZBraidMat_σ_eq_adjSwap_add_smul {k : Type} [CommRing k] [Algebra ℚ k]
    (P : Rep.BraidData (sl2CasimirData k)) (hU : P.U = sl2CounitData k)
    {M : ℕ} (hM1 : 1 ≤ M) (hcM : P.c ^ M = 0) (m : ℕ) (j : Fin m) :
    ∃ Z : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) k,
      hadicKZBraidMat P hU hcM m (σ j) = adjSwapMat k j + P.c • Z := by
  obtain ⟨zs, hzs⟩ := sHAdic_eq_one_add_smul hM1 P.c
  obtain ⟨zn, hzn⟩ := strand_sl2_eq_pureStrandFlip_add_smul P hU (m + 1) (j : ℕ)
  rw [hadicKZBraidMat_eq, exponentSum_σ, toAdd_ofAdd, sHAdicUnit_zpow_one_val,
    hadicBraidRep_σ, genAut_eq, hzn,
    map_add (endToMat k (m + 1)) _ _,
    map_smul (endToMat k (m + 1)) _ _, endToMat_pureStrandFlip, hzs]
  refine ⟨endToMat k (m + 1) zn + zs • adjSwapMat k j + P.c • (zs • endToMat k (m + 1) zn), ?_⟩
  ext a b
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

end CoordAndHammingWeight

/-! ## §5. Finite Symmetric Coxeter Quotient `SymQuot m`, Nilpotent Hochschild Averaging
    over `TruncQ N = ℚ[X]/(X^N)`, & `hadic_braidTrace_eq_kz_and_hol` -/

section TruncQAndHochschildIntertwiner

/-- `2^n × 2^n` matrix algebra on `(Fin n → Fin 2)` over `R`. -/
abbrev MatFin2 (R : Type*) (n : ℕ) : Type _ :=
  Matrix (Fin n → Fin 2) (Fin n → Fin 2) R

/-- Truncated polynomial `ℚ`-algebra `TruncQ N = ℚ[X] / (X^N)` (defined as an opaque ring type
    rather than `abbrev` so typeclass synthesis never unfolds `Submodule.Quotient`). -/
def TruncQ (N : ℕ) : Type :=
  Polynomial ℚ ⧸ Ideal.span ({Polynomial.X ^ N} : Set (Polynomial ℚ))

noncomputable instance instCommRingTruncQ (N : ℕ) : CommRing (TruncQ N) :=
  Ideal.Quotient.commRing _

noncomputable instance instAlgebraRatTruncQ (N : ℕ) : Algebra ℚ (TruncQ N) :=
  Ideal.Quotient.algebra ℚ

/-- Canonical `ℚ`-algebra quotient map `Polynomial ℚ →ₐ[ℚ] TruncQ N`. -/
noncomputable def mkTruncQ (N : ℕ) : Polynomial ℚ →ₐ[ℚ] TruncQ N :=
  Ideal.Quotient.mkₐ ℚ (Ideal.span ({Polynomial.X ^ N} : Set (Polynomial ℚ)))

private theorem mkTruncQ_surjective (N : ℕ) : Function.Surjective (mkTruncQ N) :=
  Ideal.Quotient.mk_surjective

private theorem mkTruncQ_eq_zero_iff (N : ℕ) (p : Polynomial ℚ) :
    mkTruncQ N p = 0 ↔ p ∈ Ideal.span ({Polynomial.X ^ N} : Set (Polynomial ℚ)) :=
  Ideal.Quotient.eq_zero_iff_mem

/-- Canonical nilpotent parameter `h = X mod X^N` in `TruncQ N`. -/
noncomputable def hTrunc (N : ℕ) : TruncQ N :=
  mkTruncQ N Polynomial.X

theorem hTrunc_pow_eq_zero (N : ℕ) : hTrunc N ^ N = 0 := by
  rw [hTrunc, ← map_pow, mkTruncQ_eq_zero_iff]
  exact Ideal.subset_span (Set.mem_singleton _)

private theorem rat_smul_hTrunc_pow (N : ℕ) (a : ℚ) (s : ℕ) :
    (a • hTrunc N) ^ s = (a ^ s) • hTrunc N ^ s := by
  rw [Algebra.smul_def, mul_pow, ← map_pow, ← Algebra.smul_def]

/-- `k`-th rational coefficient functional `TruncQ N →ₗ[ℚ] ℚ` (`0` for `k ≥ N`). -/
noncomputable def coeffTrunc (N k : ℕ) : TruncQ N →ₗ[ℚ] ℚ :=
  if hk : k < N then
    Submodule.liftQ ((Ideal.span ({Polynomial.X ^ N} : Set (Polynomial ℚ))).restrictScalars ℚ)
      (Polynomial.lcoeff ℚ k)
      (by
        intro p hp
        change p ∈ Ideal.span ({Polynomial.X ^ N} : Set (Polynomial ℚ)) at hp
        rw [Ideal.mem_span_singleton] at hp
        obtain ⟨q, rfl⟩ := hp
        rw [LinearMap.mem_ker, Polynomial.lcoeff_apply, mul_comm,
          Polynomial.coeff_mul_X_pow', if_neg (by omega)])
  else 0

theorem coeffTrunc_mk_of_lt {N k : ℕ} (hk : k < N) (p : Polynomial ℚ) :
    coeffTrunc N k (mkTruncQ N p) = p.coeff k := by
  rw [coeffTrunc, dif_pos hk]
  exact Submodule.liftQ_apply _ _ p

theorem coeffTrunc_of_ge {N k : ℕ} (hk : N ≤ k) (x : TruncQ N) :
    coeffTrunc N k x = 0 := by
  have hnot : ¬ k < N := by omega
  simp [coeffTrunc, hnot]

theorem coeffTrunc_algebraMap_zero {N : ℕ} (hN : 1 ≤ N) (r : ℚ) :
    coeffTrunc N 0 (algebraMap ℚ (TruncQ N) r) = r := by
  have hmk : algebraMap ℚ (TruncQ N) r = mkTruncQ N (Polynomial.C r) :=
    (AlgHom.commutes (mkTruncQ N) r).symm
  rw [hmk, coeffTrunc_mk_of_lt (by omega : 0 < N), Polynomial.coeff_C_zero]

theorem coeffTrunc_one_zero {N : ℕ} (hN : 1 ≤ N) :
    coeffTrunc N 0 (1 : TruncQ N) = 1 := by
  simpa only [map_one] using coeffTrunc_algebraMap_zero hN 1

theorem coeffTrunc_algebraMap_pos {N k : ℕ} (hk0 : 0 < k) (r : ℚ) :
    coeffTrunc N k (algebraMap ℚ (TruncQ N) r) = 0 := by
  by_cases hk : k < N
  · have hmk : algebraMap ℚ (TruncQ N) r = mkTruncQ N (Polynomial.C r) :=
      (AlgHom.commutes (mkTruncQ N) r).symm
    rw [hmk, coeffTrunc_mk_of_lt hk, Polynomial.coeff_C_ne_zero (by omega)]
  · exact coeffTrunc_of_ge (Nat.le_of_not_lt hk) _

theorem coeffTrunc_hTrunc_pow {N k r : ℕ} (hk : k < N) :
    coeffTrunc N k (hTrunc N ^ r) = if k = r then 1 else 0 := by
  rw [hTrunc, ← map_pow, coeffTrunc_mk_of_lt hk, Polynomial.coeff_X_pow]

/-- Canonical expansion `x = ∑_{k < N} coeffTrunc N k x • h^k` in `TruncQ N`. -/
theorem truncQ_eq_sum_coeff {N : ℕ} (x : TruncQ N) :
    x = ∑ k ∈ Finset.range N, coeffTrunc N k x • hTrunc N ^ k := by
  obtain ⟨p, rfl⟩ := mkTruncQ_surjective N x
  set M := max N (p.natDegree + 1)
  have hp : p = ∑ k ∈ Finset.range M, Polynomial.C (p.coeff k) * Polynomial.X ^ k := by
    conv_lhs => rw [Polynomial.as_sum_range' p M (Nat.lt_of_succ_le (le_max_right N (p.natDegree + 1)))]
    refine Finset.sum_congr rfl fun k _ => by simp [Polynomial.C_mul_X_pow_eq_monomial]
  conv_lhs => rw [hp]
  rw [map_sum]
  have hsub : Finset.range N ⊆ Finset.range M := Finset.range_mono (le_max_left N _)
  rw [← Finset.sum_subset hsub]
  · refine Finset.sum_congr rfl fun k hk => ?_
    have hkN : k < N := Finset.mem_range.mp hk
    have hmkC : mkTruncQ N (Polynomial.C (p.coeff k)) = algebraMap ℚ (TruncQ N) (p.coeff k) :=
      AlgHom.commutes (mkTruncQ N) (p.coeff k)
    rw [map_mul, map_pow, coeffTrunc_mk_of_lt hkN, hmkC, ← Algebra.smul_def]
    rfl
  · intro k _ hnk
    have hge : N ≤ k := by simp only [Finset.mem_range, not_lt] at hnk; omega
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hge
    rw [map_mul, map_pow]
    change mkTruncQ N (Polynomial.C (p.coeff (N + d))) * hTrunc N ^ (N + d) = 0
    rw [pow_add, hTrunc_pow_eq_zero, zero_mul, mul_zero]

theorem truncQ_ext {N : ℕ} {x y : TruncQ N}
    (h : ∀ k < N, coeffTrunc N k x = coeffTrunc N k y) : x = y := by
  rw [truncQ_eq_sum_coeff x, truncQ_eq_sum_coeff y]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [h k (Finset.mem_range.mp hk)]

/-- Cauchy product rule for `coeffTrunc N k (x * y)` when `k < N`. -/
theorem coeffTrunc_mul {N k : ℕ} (hk : k < N) (x y : TruncQ N) :
    coeffTrunc N k (x * y) =
      ∑ i ∈ Finset.range (k + 1), coeffTrunc N i x * coeffTrunc N (k - i) y := by
  obtain ⟨p, rfl⟩ := mkTruncQ_surjective N x
  obtain ⟨q, rfl⟩ := mkTruncQ_surjective N y
  rw [← map_mul, coeffTrunc_mk_of_lt hk, Polynomial.coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  rw [coeffTrunc_mk_of_lt (by omega : i < N), coeffTrunc_mk_of_lt (by omega : k - i < N)]

/-- Degree-`0` augmentation `TruncQ N →+* ℚ` (`N ≥ 1`), sending `h ↦ 0`. -/
noncomputable def augRingHom {N : ℕ} (hN : 1 ≤ N) : TruncQ N →+* ℚ where
  toFun := coeffTrunc N 0
  map_one' := by simpa using coeffTrunc_algebraMap_zero hN 1
  map_mul' x y := by
    rw [coeffTrunc_mul (by omega : 0 < N) x y, Finset.sum_range_one]
  map_zero' := map_zero _
  map_add' := map_add _

/-- Entrywise `k`-th rational coefficient matrix of `M : Matrix ι ι (TruncQ N)`. -/
noncomputable def matCoeff (N k : ℕ) {n : ℕ} :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N) →ₗ[ℚ]
      Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℚ where
  toFun M := Matrix.of fun a b => coeffTrunc N k (M a b)
  map_add' M₁ M₂ := by ext a b; simp [map_add]
  map_smul' r M := by ext a b; simp [map_smul]

@[simp]
theorem matCoeff_apply (N k : ℕ) {n : ℕ}
    (M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)) (a b : Fin n → Fin 2) :
    matCoeff N k M a b = coeffTrunc N k (M a b) := rfl

theorem preservesHammingWt_matCoeff (N k : ℕ) {n : ℕ}
    {M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)} (hM : PreservesHammingWt M) :
    PreservesHammingWt (matCoeff N k M) := by
  intro a b hne
  apply hM a b
  intro h0
  rw [matCoeff_apply, h0, map_zero] at hne
  exact hne rfl

theorem matCoeff_mul {N k : ℕ} (hk : k < N) {n : ℕ}
    (A B : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)) :
    matCoeff N k (A * B) =
      ∑ i ∈ Finset.range (k + 1), matCoeff N i A * matCoeff N (k - i) B := by
  ext a b
  simp only [matCoeff_apply, Matrix.mul_apply, map_sum, coeffTrunc_mul hk, Matrix.sum_apply]
  rw [Finset.sum_comm]

/-- Degree-`0` matrix ring homomorphism `Mat(TruncQ N) →+* Mat(ℚ)` (`N ≥ 1`). -/
noncomputable def matAugRingHom {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N) →+*
      Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℚ :=
  RingHom.mapMatrix (augRingHom hN)

theorem matAugRingHom_eq_matCoeff_zero {N : ℕ} (hN : 1 ≤ N) {n : ℕ}
    (M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)) :
    matAugRingHom hN n M = matCoeff N 0 M := by
  ext a b; rfl

/-- Embed a rational matrix into `Mat(TruncQ N)`. -/
noncomputable def matOfRat (N : ℕ) {n : ℕ} :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℚ →+*
      Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N) :=
  RingHom.mapMatrix (algebraMap ℚ (TruncQ N))

theorem preservesHammingWt_matOfRat (N : ℕ) {n : ℕ}
    {B : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℚ} (hB : PreservesHammingWt B) :
    PreservesHammingWt (matOfRat N B) := by
  intro a b hne
  apply hB a b
  intro h0
  change algebraMap ℚ (TruncQ N) (B a b) ≠ 0 at hne
  rw [h0, map_zero] at hne
  exact hne rfl

/-- Matrix congruence modulo `h^r` inside `Mat(TruncQ N)`. -/
def MatCongrMod (N r : ℕ) {n : ℕ}
    (A B : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)) : Prop :=
  ∀ k < r, matCoeff N k A = matCoeff N k B

theorem matCongrMod_refl (N r : ℕ) {n : ℕ}
    (A : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)) :
    MatCongrMod N r A A := fun _ _ => rfl

theorem matCongrMod_symm {N r : ℕ} {n : ℕ}
    {A B : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)}
    (h : MatCongrMod N r A B) : MatCongrMod N r B A :=
  fun k hk => (h k hk).symm

theorem matCongrMod_trans {N r : ℕ} {n : ℕ}
    {A B C : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)}
    (h1 : MatCongrMod N r A B) (h2 : MatCongrMod N r B C) :
    MatCongrMod N r A C :=
  fun k hk => (h1 k hk).trans (h2 k hk)

theorem eq_of_matCongrMod_self {N : ℕ} {n : ℕ}
    {A B : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)}
    (h : MatCongrMod N N A B) : A = B := by
  ext a b
  exact truncQ_ext fun k hk => congrArg (fun M => M a b) (h k hk)

theorem matCongrMod_mul {N r : ℕ} (hr : r ≤ N) {n : ℕ}
    {A₁ B₁ A₂ B₂ : Matrix (Fin n → Fin 2) (Fin n → Fin 2) (TruncQ N)}
    (h1 : MatCongrMod N r A₁ B₁) (h2 : MatCongrMod N r A₂ B₂) :
    MatCongrMod N r (A₁ * A₂) (B₁ * B₂) := by
  intro k hk
  have hkN : k < N := lt_of_lt_of_le hk hr
  rw [matCoeff_mul hkN, matCoeff_mul hkN]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  rw [h1 i (by omega), h2 (k - i) (by omega)]

theorem matCoeff_zero_one {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    matCoeff N 0 (1 : MatFin2 (TruncQ N) n) = 1 := by
  rw [← matAugRingHom_eq_matCoeff_zero hN, map_one]

theorem matCongrMod_units_inv {N r : ℕ} (hr : r ≤ N) {n : ℕ}
    {u v : (MatFin2 (TruncQ N) n)ˣ}
    (h : MatCongrMod N r (u : MatFin2 (TruncQ N) n) (v : MatFin2 (TruncQ N) n)) :
    MatCongrMod N r ((u⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n)
      ((v⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) := by
  have hprod : MatCongrMod N r
      (((u⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) *
        (v : MatFin2 (TruncQ N) n)) 1 := by
    have h1 := matCongrMod_mul hr
      (matCongrMod_refl N r ((u⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n)) h
    rw [Units.inv_mul] at h1
    exact matCongrMod_symm h1
  have hres := matCongrMod_mul hr hprod
    (matCongrMod_refl N r ((v⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n))
  simpa [mul_assoc, Units.mul_inv] using hres

/-- **First Non-Vanishing Degree Derivation Formula:**
    if `1 ≤ r < N`, `A₁ ≡ B₁ mod h^r`, and `A₂ ≡ B₂ mod h^r`, then
    `matCoeff N r (A₁ A₂ - B₁ B₂) = matCoeff N 0 B₁ * matCoeff N r (A₂ - B₂) + matCoeff N r (A₁ - B₁) * matCoeff N 0 B₂`. -/
theorem matCoeff_mul_sub_of_congrMod {N r : ℕ} (hr1 : 1 ≤ r) (hrN : r < N) {n : ℕ}
    {A₁ B₁ A₂ B₂ : MatFin2 (TruncQ N) n}
    (h1 : MatCongrMod N r A₁ B₁) (h2 : MatCongrMod N r A₂ B₂) :
    matCoeff N r (A₁ * A₂ - B₁ * B₂) =
      matCoeff N 0 B₁ * matCoeff N r (A₂ - B₂) +
        matCoeff N r (A₁ - B₁) * matCoeff N 0 B₂ := by
  rw [map_sub, matCoeff_mul hrN, matCoeff_mul hrN, ← Finset.sum_sub_distrib]
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have hmid : ∑ i ∈ Finset.range r',
      (matCoeff N (i + 1) A₁ * matCoeff N (r' + 1 - (i + 1)) A₂ -
        matCoeff N (i + 1) B₁ * matCoeff N (r' + 1 - (i + 1)) B₂) = 0 := by
    refine Finset.sum_eq_zero fun i hi => ?_
    have hir : i < r' := Finset.mem_range.mp hi
    rw [h1 (i + 1) (by omega), h2 (r' + 1 - (i + 1)) (by omega), sub_self]
  rw [hmid, zero_add]
  simp only [Nat.sub_zero, Nat.sub_self, h1 0 (by omega), h2 0 (by omega), map_sub,
    Matrix.mul_sub, Matrix.sub_mul]

private theorem mat_smul_pow {R : Type*} [CommRing R] {n : ℕ} (c : R) (M : MatFin2 R n) (t : ℕ) :
    (c • M) ^ t = (c ^ t) • (M ^ t) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ, ih, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← pow_succ, ← pow_succ]

/-- General unipotent matrix unit `1 + X` over any `[CommRing R]` when `(-X) ^ N = 0`. -/
def unipMatUnit {R : Type*} [CommRing R] {N n : ℕ}
    (X : MatFin2 R n) (hX : (-X) ^ N = 0) : (MatFin2 R n)ˣ where
  val := 1 + X
  inv := ∑ t ∈ Finset.range N, (-X) ^ t
  val_inv := by
    have hgeom : ∀ K : ℕ, (1 - (-X)) * (∑ t ∈ Finset.range K, (-X) ^ t) = 1 - (-X) ^ K := by
      intro K
      induction K with
      | zero => simp
      | succ m ihm =>
        rw [Finset.sum_range_succ, mul_add, ihm, sub_mul, one_mul, ← pow_succ']
        abel
    have hN := hgeom N
    rwa [sub_neg_eq_add, hX, sub_zero] at hN
  inv_val := by
    have hgeom : ∀ K : ℕ, (∑ t ∈ Finset.range K, (-X) ^ t) * (1 - (-X)) = 1 - (-X) ^ K := by
      intro K
      induction K with
      | zero => simp
      | succ m ihm =>
        rw [Finset.sum_range_succ, add_mul, ihm, mul_sub, mul_one, ← pow_succ]
        abel
    have hN := hgeom N
    rwa [sub_neg_eq_add, hX, sub_zero] at hN

private theorem neg_hTrunc_smul_pow_eq_zero {N r : ℕ} (hr1 : 1 ≤ r) {n : ℕ}
    (B : MatFin2 ℚ n) :
    (-((hTrunc N ^ r) • matOfRat N B)) ^ N = 0 := by
  by_cases hN0 : N = 0
  · subst hN0
    have h10 : (1 : TruncQ 0) = 0 := by simpa using hTrunc_pow_eq_zero 0
    haveI : Subsingleton (TruncQ 0) := subsingleton_of_zero_eq_one h10.symm
    ext a b
    exact Subsingleton.elim _ _
  · have hr0 : r ≠ 0 := by omega
    have hpow0 : (-(hTrunc N ^ r)) ^ N = 0 := by
      have h1 : -(hTrunc N ^ r) = (-1 : TruncQ N) * hTrunc N ^ r := by ring
      rw [h1, mul_pow, ← pow_mul, mul_comm r N, pow_mul,
        hTrunc_pow_eq_zero, zero_pow hr0, mul_zero]
    rw [← neg_smul, mat_smul_pow, hpow0, zero_smul]

/-- Unipotent nilpotent perturbation `1 + h^r • B` as a matrix unit over `TruncQ N` (`1 ≤ r`). -/
noncomputable def unipUnit {N r : ℕ} (hr1 : 1 ≤ r) {n : ℕ}
    (B : MatFin2 ℚ n) : (MatFin2 (TruncQ N) n)ˣ :=
  unipMatUnit ((hTrunc N ^ r) • matOfRat N B) (neg_hTrunc_smul_pow_eq_zero hr1 B)

@[simp]
theorem unipUnit_val {N r : ℕ} (hr1 : 1 ≤ r) {n : ℕ} (B : MatFin2 ℚ n) :
    ((unipUnit hr1 B : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) =
      1 + (hTrunc N ^ r) • matOfRat N B := rfl

theorem unipUnit_inv_val {N r : ℕ} (hr1 : 1 ≤ r) {n : ℕ} (B : MatFin2 ℚ n) :
    (((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) =
      ∑ t ∈ Finset.range N, (-((hTrunc N ^ r) • matOfRat N B)) ^ t := rfl

theorem preservesHammingWt_unipUnit {N r : ℕ} (hr1 : 1 ≤ r) {n : ℕ}
    {B : MatFin2 ℚ n} (hB : PreservesHammingWt B) :
    PreservesHammingWt ((unipUnit hr1 B : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) ∧
      PreservesHammingWt (((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) := by
  rw [unipUnit_val, unipUnit_inv_val]
  have hX : PreservesHammingWt ((hTrunc N ^ r) • matOfRat N B) :=
    preservesHammingWt_smul _ (preservesHammingWt_matOfRat N hB)
  have h0wt : PreservesHammingWt (0 : MatFin2 (TruncQ N) n) :=
    fun _ _ h => absurd rfl h
  have hpow : ∀ t : ℕ, PreservesHammingWt ((-((hTrunc N ^ r) • matOfRat N B)) ^ t) := by
    intro t; induction t with
    | zero => exact preservesHammingWt_one
    | succ t ih =>
      rw [pow_succ]
      have hnegX : PreservesHammingWt (-((hTrunc N ^ r) • matOfRat N B)) := by
        simpa only [zero_sub] using preservesHammingWt_sub h0wt hX
      exact preservesHammingWt_mul ih hnegX
  exact ⟨preservesHammingWt_add preservesHammingWt_one hX,
    preservesHammingWt_sum _ _ fun t _ => hpow t⟩

theorem coeffTrunc_hTrunc_pow_smul_algebraMap {N k s : ℕ} (hk : k < N) (q : ℚ) :
    coeffTrunc N k ((hTrunc N ^ s) * algebraMap ℚ (TruncQ N) q) =
      if k = s then q else 0 := by
  have hsmul : (hTrunc N ^ s) * algebraMap ℚ (TruncQ N) q = q • (hTrunc N ^ s) := by
    rw [mul_comm, ← Algebra.smul_def]
  rw [hsmul, LinearMap.map_smul, coeffTrunc_hTrunc_pow hk, smul_eq_mul]
  by_cases h : k = s <;> simp [h]

theorem unipUnit_congr_and_coeff {N r : ℕ} (hr1 : 1 ≤ r) (hrN : r < N) {n : ℕ}
    (B : MatFin2 ℚ n) :
    MatCongrMod N r ((unipUnit hr1 B : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) 1 ∧
    MatCongrMod N r (((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) 1 ∧
    matCoeff N r (((unipUnit hr1 B : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) - 1) = B ∧
    matCoeff N r ((((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) - 1) = -B := by
  have hval := unipUnit_val (N := N) hr1 B
  have hc1 : MatCongrMod N r (1 + (hTrunc N ^ r) • matOfRat N B) 1 := by
    intro k hk
    ext a b
    simp only [matCoeff_apply, Matrix.add_apply, Matrix.smul_apply, map_add, smul_eq_mul,
      matOfRat, RingHom.mapMatrix_apply, Matrix.map_apply,
      coeffTrunc_hTrunc_pow_smul_algebraMap (lt_of_lt_of_le hk hrN.le),
      if_neg (by omega : k ≠ r), add_zero]
  have hc_inv : MatCongrMod N r
      (((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) 1 := by
    have := matCongrMod_units_inv hrN.le
      (u := unipUnit hr1 B) (v := (1 : (MatFin2 (TruncQ N) n)ˣ)) (by rwa [hval])
    simpa using this
  have hcr : matCoeff N r ((1 + (hTrunc N ^ r) • matOfRat N B) - 1) = B := by
    rw [add_sub_cancel_left]
    ext a b
    simp only [matCoeff_apply, Matrix.smul_apply, smul_eq_mul, matOfRat,
      RingHom.mapMatrix_apply, Matrix.map_apply,
      coeffTrunc_hTrunc_pow_smul_algebraMap hrN, ↓reduceIte]
  have hcr_inv : matCoeff N r
      ((((unipUnit hr1 B)⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) - 1) = -B := by
    set u := unipUnit hr1 B
    have hc_u : MatCongrMod N r (u : MatFin2 (TruncQ N) n) 1 := by
      change MatCongrMod N r ((unipUnit hr1 B : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) 1
      rwa [hval]
    have hprod : (u : MatFin2 (TruncQ N) n) *
        ((u⁻¹ : (MatFin2 (TruncQ N) n)ˣ) : MatFin2 (TruncQ N) n) - 1 * 1 = 0 := by
      rw [Units.mul_inv, one_mul, sub_self]
    have hder := matCoeff_mul_sub_of_congrMod hr1 hrN hc_u hc_inv
    rw [hprod, map_zero] at hder
    have h10 := matCoeff_zero_one (by omega : 1 ≤ N) n
    rw [h10, one_mul, mul_one, hval, hcr] at hder
    exact eq_neg_of_add_eq_zero_left hder.symm
  exact ⟨by rwa [hval], hc_inv, by rwa [hval], hcr_inv⟩

/-! ### Finite Symmetric Coxeter Quotient `SymQuot m` of `BraidGroup m` by `σ_j² = 1` -/

/-- Normal closure of `{σ_j² | j : Fin m}` inside `BraidGroup m`. -/
def sqNormalSubgroup (m : ℕ) : Subgroup (BraidGroup m) :=
  Subgroup.normalClosure (Set.range fun j : Fin m => (σ j) ^ 2)

instance instNormalSqSubgroup (m : ℕ) : (sqNormalSubgroup m).Normal :=
  Subgroup.normalClosure_normal

/-- Symmetric Coxeter quotient `SymQuot m = BraidGroup m / ⟨⟨σ_j²⟩⟩`. -/
abbrev SymQuot (m : ℕ) : Type := BraidGroup m ⧸ sqNormalSubgroup m

/-- `j`-th Coxeter involution generator in `SymQuot m`. -/
def symGen {m : ℕ} (j : Fin m) : SymQuot m :=
  QuotientGroup.mk (σ j)

theorem symGen_mul_self {m : ℕ} (j : Fin m) :
    symGen j * symGen j = 1 := by
  change QuotientGroup.mk (σ j * σ j) = 1
  rw [← sq, QuotientGroup.eq_one_iff]
  exact Subgroup.subset_normalClosure ⟨j, rfl⟩

theorem symGen_inv {m : ℕ} (j : Fin m) :
    (symGen j)⁻¹ = symGen j :=
  inv_eq_of_mul_eq_one_right (symGen_mul_self j)

theorem symGen_comm_of_far {m : ℕ} (i j : Fin m) (h : (i : ℕ) + 2 ≤ (j : ℕ)) :
    symGen i * symGen j = symGen j * symGen i := by
  have hmem : (FreeGroup.of i * FreeGroup.of j) * (FreeGroup.of j * FreeGroup.of i)⁻¹ ∈
      braidRelators m := by
    refine Or.inl ⟨i, j, h, ?_⟩
    rw [mul_inv_rev]
    simp only [mul_assoc]
  have hb : σ i * σ j = σ j * σ i := by
    simpa only [σ, PresentedGroup.of, QuotientGroup.mk_mul] using
      (presentedGroup_eq_of_mul_inv_mem hmem :
        (QuotientGroup.mk (FreeGroup.of i * FreeGroup.of j) : BraidGroup m) =
          QuotientGroup.mk (FreeGroup.of j * FreeGroup.of i))
  change QuotientGroup.mk (σ i * σ j) = QuotientGroup.mk (σ j * σ i)
  rw [hb]

theorem symGen_braid_adj {m : ℕ} (i : Fin m) (h : (i : ℕ) + 1 < m) :
    symGen i * symGen ⟨(i : ℕ) + 1, h⟩ * symGen i =
      symGen ⟨(i : ℕ) + 1, h⟩ * symGen i * symGen ⟨(i : ℕ) + 1, h⟩ := by
  have hmem : (FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i) *
      (FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩)⁻¹ ∈
      braidRelators m := Or.inr ⟨i, h, rfl⟩
  have hb : σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i =
      σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩ := by
    simpa only [σ, PresentedGroup.of, QuotientGroup.mk_mul] using
      (presentedGroup_eq_of_mul_inv_mem hmem :
        (QuotientGroup.mk (FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i) :
          BraidGroup m) =
          QuotientGroup.mk
            (FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩))
  change QuotientGroup.mk (σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i) =
    QuotientGroup.mk (σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩)
  rw [hb]

/-- Lift `BraidGroup m →* SymQuot (m + 1)` sending `σ j ↦ symGen j.castSucc`. -/
def symInclLift (m : ℕ) : BraidGroup m →* SymQuot (m + 1) :=
  PresentedGroup.toGroup (f := fun j : Fin m => symGen j.castSucc) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [symGen_comm_of_far i.castSucc j.castSucc (by simpa using hij)]
      group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have h' : (i.castSucc : ℕ) + 1 < m + 1 := by simp
      have heq : (⟨(i : ℕ) + 1, h⟩ : Fin m).castSucc = ⟨(i.castSucc : ℕ) + 1, h'⟩ := by
        ext; simp
      rw [heq, symGen_braid_adj i.castSucc h', mul_inv_cancel])

@[simp]
theorem symInclLift_σ {m : ℕ} (j : Fin m) :
    symInclLift m (σ j) = symGen j.castSucc := by
  unfold symInclLift σ
  exact PresentedGroup.toGroup.of _

/-- Canonical group homomorphism `SymQuot m →* SymQuot (m + 1)` (`j ↦ j.castSucc`). -/
def symIncl (m : ℕ) : SymQuot m →* SymQuot (m + 1) :=
  QuotientGroup.lift (sqNormalSubgroup m) (symInclLift m) (by
    intro x hx
    refine Subgroup.normalClosure_le_normal ?_ hx
    rintro _ ⟨j, rfl⟩
    dsimp only
    rw [SetLike.mem_coe, MonoidHom.mem_ker, map_pow, symInclLift_σ, sq, symGen_mul_self])

@[simp]
theorem symIncl_symGen {m : ℕ} (j : Fin m) :
    symIncl m (symGen j) = symGen j.castSucc := by
  simp [symIncl, symGen]

/-- Descending suffix `t_{a+ℓ-1} ⋯ t_{a+1} t_a` in `SymQuot N`. -/
def downProd (N a : ℕ) : ℕ → SymQuot N
  | 0 => 1
  | ℓ + 1 =>
    downProd N (a + 1) ℓ * (if h : a < N then symGen ⟨a, h⟩ else 1)

private theorem downProd_comm_lt {N : ℕ} :
    ∀ (ℓ a j : ℕ) (hj : j < N), j + 2 ≤ a → a + ℓ ≤ N →
      downProd N a ℓ * symGen ⟨j, hj⟩ = symGen ⟨j, hj⟩ * downProd N a ℓ
  | 0, _, _, _, _, _ => by simp [downProd]
  | ℓ + 1, a, j, hj, hja, haN => by
    have ha : a < N := by omega
    simp only [downProd, ha, ↓reduceDIte]
    rw [mul_assoc, (symGen_comm_of_far ⟨j, hj⟩ ⟨a, ha⟩ hja).symm, ← mul_assoc,
      downProd_comm_lt ℓ (a + 1) j hj (by omega) (by omega), mul_assoc]

private theorem downProd_mul_pred {N : ℕ} (ℓ a j : ℕ) (hj : j < N)
    (hja : j + 1 = a) (haN : a + ℓ ≤ N) :
    downProd N a ℓ * symGen ⟨j, hj⟩ = downProd N j (ℓ + 1) := by
  subst hja
  simp [downProd, hj]

private theorem downProd_mul_eq {N : ℕ} (ℓ a : ℕ) (haN : a + (ℓ + 1) ≤ N) :
    downProd N a (ℓ + 1) * symGen ⟨a, by omega⟩ = downProd N (a + 1) ℓ := by
  have ha : a < N := by omega
  simp only [downProd, ha, ↓reduceDIte, mul_assoc, symGen_mul_self, mul_one]

private theorem downProd_mul_gt {N : ℕ} :
    ∀ (ℓ a j : ℕ) (hj : j < N), a + ℓ ≤ N → a < j → j < a + ℓ →
      downProd N a ℓ * symGen ⟨j, hj⟩ = symGen ⟨j - 1, by omega⟩ * downProd N a ℓ
  | 0, _, _, _, _, haj, hja => absurd (lt_trans haj hja) (lt_irrefl _)
  | 1, a, j, _, _, haj, hja => absurd hja (by omega)
  | ℓ + 2, a, j, hj, haN, haj, hja => by
    have ha : a < N := by omega
    have ha1 : a + 1 < N := by omega
    by_cases hj1 : j = a + 1
    · subst hj1
      have hsub : a + 1 - 1 = a := by omega
      simp only [downProd, ha, ha1, ↓reduceDIte, hsub]
      calc (downProd N (a + 2) ℓ * symGen ⟨a + 1, ha1⟩ * symGen ⟨a, ha⟩) * symGen ⟨a + 1, ha1⟩
          = downProd N (a + 2) ℓ * (symGen ⟨a + 1, ha1⟩ * symGen ⟨a, ha⟩ * symGen ⟨a + 1, ha1⟩) := by
            simp only [mul_assoc]
        _ = downProd N (a + 2) ℓ * (symGen ⟨a, ha⟩ * symGen ⟨a + 1, ha1⟩ * symGen ⟨a, ha⟩) := by
            rw [(symGen_braid_adj ⟨a, ha⟩ ha1).symm]
        _ = (downProd N (a + 2) ℓ * symGen ⟨a, ha⟩) * symGen ⟨a + 1, ha1⟩ * symGen ⟨a, ha⟩ := by
            simp only [mul_assoc]
        _ = symGen ⟨a, ha⟩ * (downProd N (a + 2) ℓ * symGen ⟨a + 1, ha1⟩ * symGen ⟨a, ha⟩) := by
            rw [downProd_comm_lt ℓ (a + 2) a ha (by omega) (by omega)]
            simp only [mul_assoc]
    · have haj2 : a + 2 ≤ j := by omega
      simp only [downProd, ha, ↓reduceDIte]
      calc (downProd N (a + 1) (ℓ + 1) * symGen ⟨a, ha⟩) * symGen ⟨j, hj⟩
          = downProd N (a + 1) (ℓ + 1) * (symGen ⟨a, ha⟩ * symGen ⟨j, hj⟩) := by rw [mul_assoc]
        _ = (downProd N (a + 1) (ℓ + 1) * symGen ⟨j, hj⟩) * symGen ⟨a, ha⟩ := by
            rw [symGen_comm_of_far ⟨a, ha⟩ ⟨j, hj⟩ haj2, ← mul_assoc]
        _ = symGen ⟨j - 1, by omega⟩ * (downProd N (a + 1) (ℓ + 1) * symGen ⟨a, ha⟩) := by
            rw [downProd_mul_gt (ℓ + 1) (a + 1) j hj (by omega) (by omega) (by omega), mul_assoc]

private theorem symQuot_closure_symGen (m : ℕ) :
    Subgroup.closure (Set.range (symGen (m := m))) = ⊤ := by
  rw [eq_top_iff]
  intro x _
  obtain ⟨b, rfl⟩ := QuotientGroup.mk_surjective x
  refine braidGroup_induction (P := fun b => QuotientGroup.mk b ∈ Subgroup.closure (Set.range (symGen (m := m))))
    (by dsimp only; rw [QuotientGroup.mk_one]; exact one_mem _)
    (fun i => Subgroup.subset_closure ⟨i, rfl⟩)
    (fun i => by
      dsimp only
      rw [QuotientGroup.mk_inv]
      change (symGen i)⁻¹ ∈ _
      rw [symGen_inv]
      exact Subgroup.subset_closure ⟨i, rfl⟩)
    (fun u v hu hv => by dsimp only at hu hv ⊢; rw [QuotientGroup.mk_mul]; exact mul_mem hu hv) b

/-- **Every symmetric Coxeter quotient `SymQuot m` is finite** (at most `(m + 1)!` elements). -/
theorem finite_symQuot : ∀ m : ℕ, Finite (SymQuot m)
  | 0 => by
    have h1 : ∀ x : SymQuot 0, x = 1 := fun x => by
      have htop : x ∈ (⊤ : Subgroup (SymQuot 0)) := trivial
      rw [← symQuot_closure_symGen 0] at htop
      have hemp : Set.range (symGen (m := 0)) = ∅ := by ext y; simp
      rw [hemp, Subgroup.closure_empty] at htop
      exact htop
    haveI : Subsingleton (SymQuot 0) := ⟨fun x y => (h1 x).trans (h1 y).symm⟩
    exact Finite.of_subsingleton
  | m + 1 => by
    haveI : Finite (SymQuot m) := finite_symQuot m
    let S : Set (SymQuot (m + 1)) :=
      Set.image2 (fun (h : SymQuot m) (ℓ : Fin (m + 2)) =>
        symIncl m h * downProd (m + 1) (m + 1 - ℓ.val) ℓ.val) Set.univ Set.univ
    have hSfin : S.Finite := Set.Finite.image2 _ Set.finite_univ Set.finite_univ
    have h1S : (1 : SymQuot (m + 1)) ∈ S :=
      ⟨1, trivial, 0, trivial, by simp [downProd]⟩
    have hmul_gen : ∀ x ∈ S, ∀ j : Fin (m + 1), x * symGen j ∈ S := by
      rintro _ ⟨h, -, ⟨ℓ, hℓ⟩, -, rfl⟩ ⟨j, hj⟩
      set a := m + 1 - ℓ
      have haℓ : a + ℓ = m + 1 := Nat.sub_add_cancel (by omega)
      rw [mul_assoc]
      by_cases hℓ0 : ℓ = 0
      · subst hℓ0
        simp only [downProd, one_mul]
        by_cases hjm : j < m
        · refine ⟨h * symGen ⟨j, hjm⟩, trivial, ⟨0, by omega⟩, trivial, ?_⟩
          simp [downProd, map_mul, symIncl_symGen]
        · have hjeq : j = m := by omega
          subst j
          refine ⟨h, trivial, ⟨1, by omega⟩, trivial, ?_⟩
          simp [downProd, hj]
      · obtain ⟨ℓ', rfl⟩ : ∃ ℓ', ℓ = ℓ' + 1 := ⟨ℓ - 1, by omega⟩
        by_cases hja2 : j + 2 ≤ a
        · have hjm : j < m := by omega
          rw [downProd_comm_lt (ℓ' + 1) a j hj hja2 (by omega), ← mul_assoc]
          refine ⟨h * symGen ⟨j, hjm⟩, trivial, ⟨ℓ' + 1, hℓ⟩, trivial, ?_⟩
          simp [map_mul, symIncl_symGen, a]
        · by_cases hja1 : j + 1 = a
          · rw [downProd_mul_pred (ℓ' + 1) a j hj hja1 (by omega)]
            have hℓ2 : ℓ' + 2 < m + 2 := by omega
            have hsub : m + 1 - (ℓ' + 2) = j := by omega
            exact ⟨h, trivial, ⟨ℓ' + 2, hℓ2⟩, trivial, by simp [hsub]⟩
          · by_cases hja0 : j = a
            · have hjeq : (⟨j, hj⟩ : Fin (m + 1)) = ⟨a, by omega⟩ := Fin.ext hja0
              rw [hjeq, downProd_mul_eq ℓ' a (by omega)]
              have hsub : m + 1 - ℓ' = a + 1 := by omega
              exact ⟨h, trivial, ⟨ℓ', by omega⟩, trivial, by simp [hsub]⟩
            · have haj : a < j := by omega
              have hjm1 : j - 1 < m := by omega
              rw [downProd_mul_gt (ℓ' + 1) a j hj (by omega) haj (by omega), ← mul_assoc]
              refine ⟨h * symGen ⟨j - 1, hjm1⟩, trivial, ⟨ℓ' + 1, hℓ⟩, trivial, ?_⟩
              simp [map_mul, symIncl_symGen, a]
    -- Show every element of `SymQuot (m + 1)` lies in `S` via the left-stabilizer subgroup `{g | S * g ⊆ S}`:
    let stab : Subgroup (SymQuot (m + 1)) :=
      { carrier := {g | ∀ x ∈ S, x * g ∈ S ∧ x * g⁻¹ ∈ S}
        one_mem' := fun x hx => by simp [hx]
        mul_mem' := fun {g₁ g₂} hg₁ hg₂ x hx => by
          refine ⟨?_, ?_⟩
          · rw [← mul_assoc]; exact (hg₂ _ (hg₁ x hx).1).1
          · rw [mul_inv_rev, ← mul_assoc]; exact (hg₁ _ (hg₂ x hx).2).2
        inv_mem' := fun {g} hg x hx => ⟨by simpa using (hg x hx).2, by simpa using (hg x hx).1⟩ }
    have hgen_stab : Set.range (symGen (m := m + 1)) ⊆ stab := by
      rintro _ ⟨j, rfl⟩ x hx
      rw [symGen_inv]
      exact ⟨hmul_gen x hx j, hmul_gen x hx j⟩
    have htop_stab : (⊤ : Subgroup (SymQuot (m + 1))) ≤ stab := by
      rw [← symQuot_closure_symGen (m + 1)]
      exact (Subgroup.closure_le stab).mpr hgen_stab
    have huniv : S = Set.univ := Set.eq_univ_of_forall fun g => by
      have hg := (htop_stab (trivial : g ∈ ⊤) 1 h1S).1
      simpa using hg
    rw [← Set.finite_univ_iff, ← huniv]
    exact hSfin

/-! ### Semidirect 1-Cocycle Averaging & Nilpotent Intertwiner Induction -/

/-- Semidirect product `Mat(ℚ) ⋊ GL(ℚ)` for 1-cocycles `g ↦ (c(g), u(g))`. -/
@[ext]
structure SemidirectMat (n : ℕ) where
  c : MatFin2 ℚ n
  u : (MatFin2 ℚ n)ˣ

instance instOneSemidirectMat (n : ℕ) : One (SemidirectMat n) := ⟨⟨0, 1⟩⟩

instance instMulSemidirectMat (n : ℕ) : Mul (SemidirectMat n) :=
  ⟨fun x y =>
    ⟨x.c + (x.u : MatFin2 ℚ n) * y.c * ((x.u⁻¹ : (MatFin2 ℚ n)ˣ) : MatFin2 ℚ n),
      x.u * y.u⟩⟩

instance instInvSemidirectMat (n : ℕ) : Inv (SemidirectMat n) :=
  ⟨fun x =>
    ⟨-(((x.u⁻¹ : (MatFin2 ℚ n)ˣ) : MatFin2 ℚ n) * x.c * (x.u : MatFin2 ℚ n)), x.u⁻¹⟩⟩

@[simp] theorem semidirectMat_one_c (n : ℕ) : (1 : SemidirectMat n).c = 0 := rfl
@[simp] theorem semidirectMat_one_u (n : ℕ) : (1 : SemidirectMat n).u = 1 := rfl
@[simp] theorem semidirectMat_mul_c {n : ℕ} (x y : SemidirectMat n) :
    (x * y).c =
      x.c + (x.u : MatFin2 ℚ n) * y.c * ((x.u⁻¹ : (MatFin2 ℚ n)ˣ) : MatFin2 ℚ n) := rfl
@[simp] theorem semidirectMat_mul_u {n : ℕ} (x y : SemidirectMat n) :
    (x * y).u = x.u * y.u := rfl
@[simp] theorem semidirectMat_inv_c {n : ℕ} (x : SemidirectMat n) :
    (x⁻¹).c = -(((x.u⁻¹ : (MatFin2 ℚ n)ˣ) : MatFin2 ℚ n) * x.c * (x.u : MatFin2 ℚ n)) := rfl
@[simp] theorem semidirectMat_inv_u {n : ℕ} (x : SemidirectMat n) :
    (x⁻¹).u = x.u⁻¹ := rfl

instance instGroupSemidirectMat (n : ℕ) : Group (SemidirectMat n) where
  mul_assoc x y z := by
    ext1
    · simp only [semidirectMat_mul_c, semidirectMat_mul_u, mul_inv_rev, Units.val_mul,
        Matrix.mul_add, Matrix.add_mul, mul_assoc, add_assoc]
    · exact mul_assoc x.u y.u z.u
  one_mul x := by
    ext1 <;> simp
  mul_one x := by
    ext1 <;> simp
  inv_mul_cancel x := by
    ext1
    · simp only [semidirectMat_mul_c, semidirectMat_inv_c, semidirectMat_inv_u,
        semidirectMat_one_c, inv_inv]
      abel
    · exact inv_mul_cancel x.u

private theorem mat_hecke_quad_expand {R : Type*} [CommRing R] {n : ℕ}
    (q qi : R) (G : MatFin2 R n) :
    (G - q • 1) * (G + qi • 1) = G * G - (q - qi) • G - (q * qi) • 1 := by
  rw [sub_mul, mul_add, mul_add, mul_smul_comm, smul_mul_assoc, smul_mul_smul_comm,
    mul_one, one_mul, mul_one, sub_smul]
  abel

/-- One inductive nilpotent-averaging step (`r → r + 1` for `1 ≤ r < N`):
    given two `BraidGroup m` matrix representations over `TruncQ N` that preserve Hamming weight,
    satisfy the same Hecke quadratic `(G - q)(G + qi) = 0` with `coeff_0(q - qi) = 0`, reduce at
    `h = 0` to `adjSwapMat ℚ j`, and agree modulo `h^r`, there is a Hamming-weight-preserving
    unit `U` conjugating `θ₁` into agreement with `θ₂` modulo `h^(r + 1)`. -/
theorem exists_hamming_intertwiner_step {N r m : ℕ} (hr1 : 1 ≤ r) (hrN : r < N)
    {q qi : TruncQ N} (hq0 : coeffTrunc N 0 (q - qi) = 0)
    (θ₁ θ₂ : BraidGroup m →* (MatFin2 (TruncQ N) (m + 1))ˣ)
    (hwt₁ : ∀ β, PreservesHammingWt (θ₁ β : MatFin2 (TruncQ N) (m + 1)))
    (hwt₂ : ∀ β, PreservesHammingWt (θ₂ β : MatFin2 (TruncQ N) (m + 1)))
    (hquad₁ : ∀ j : Fin m,
      ((θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)) - q • 1) *
        ((θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)) + qi • 1) = 0)
    (hquad₂ : ∀ j : Fin m,
      ((θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) - q • 1) *
        ((θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) + qi • 1) = 0)
    (hzero₂ : ∀ j : Fin m, matCoeff N 0 (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) = adjSwapMat ℚ j)
    (hcongr : ∀ β : BraidGroup m,
      MatCongrMod N r (θ₁ β : MatFin2 (TruncQ N) (m + 1)) (θ₂ β : MatFin2 (TruncQ N) (m + 1))) :
    ∃ U : (MatFin2 (TruncQ N) (m + 1))ˣ,
      PreservesHammingWt (U : MatFin2 (TruncQ N) (m + 1)) ∧
      PreservesHammingWt ((U⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) ∧
      ∀ β : BraidGroup m,
        MatCongrMod N (r + 1)
          ((U : MatFin2 (TruncQ N) (m + 1)) * (θ₁ β : MatFin2 (TruncQ N) (m + 1)) *
            ((U⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)))
          (θ₂ β : MatFin2 (TruncQ N) (m + 1)) := by
  have hN1 : 1 ≤ N := by omega
  let θ₀ : BraidGroup m →* (MatFin2 ℚ (m + 1))ˣ :=
    (Units.map (matAugRingHom hN1 (m + 1)).toMonoidHom).comp θ₂
  have hθ₀_val : ∀ β, (θ₀ β : MatFin2 ℚ (m + 1)) =
      matCoeff N 0 (θ₂ β : MatFin2 (TruncQ N) (m + 1)) :=
    fun β => matAugRingHom_eq_matCoeff_zero hN1 _
  have hθ₀_inv_val : ∀ β, (((θ₀ β)⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)) =
      matCoeff N 0 (((θ₂ β)⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) := by
    intro β
    rw [← map_inv θ₀, ← map_inv θ₂]
    exact hθ₀_val β⁻¹
  have hθ₀_σ : ∀ j : Fin m, (θ₀ (σ j) : MatFin2 ℚ (m + 1)) = adjSwapMat ℚ j :=
    fun j => (hθ₀_val (σ j)).trans (hzero₂ j)
  have hθ₀_sq : ∀ j : Fin m, θ₀ ((σ j) ^ 2) = 1 := by
    intro j
    ext1
    rw [map_pow, sq, Units.val_mul, hθ₀_σ j, adjSwapMat_mul_self]
    rfl
  let D : BraidGroup m → MatFin2 ℚ (m + 1) :=
    fun β => matCoeff N r ((θ₁ β : MatFin2 (TruncQ N) (m + 1)) - (θ₂ β : MatFin2 (TruncQ N) (m + 1)))
  let sdMap : BraidGroup m →* SemidirectMat (m + 1) :=
    { toFun := fun β => ⟨D β * (((θ₀ β)⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)), θ₀ β⟩
      map_one' := by
        ext1
        · simp [D]
        · exact map_one θ₀
      map_mul' := fun β₁ β₂ => by
        ext1
        · simp only [semidirectMat_mul_c]
          have hder := matCoeff_mul_sub_of_congrMod hr1 hrN (hcongr β₁) (hcongr β₂)
          have hDmul : D (β₁ * β₂) = (θ₀ β₁ : MatFin2 ℚ (m + 1)) * D β₂ +
              D β₁ * (θ₀ β₂ : MatFin2 ℚ (m + 1)) := by
            simp only [D, map_mul, Units.val_mul]
            rw [hder, hθ₀_val β₁, hθ₀_val β₂]
          rw [hDmul, map_mul, mul_inv_rev, Units.val_mul, Matrix.add_mul]
          simp only [Matrix.mul_assoc]
          rw [Units.mul_inv_cancel_left]
          abel
        · exact map_mul θ₀ β₁ β₂ }
  -- Show `D ((σ j)^2) = 0` from the shared Hecke quadratic `(G - q)(G + qi) = 0`:
  have hD_sq : ∀ j : Fin m, D ((σ j) ^ 2) = 0 := by
    intro j
    have hsq_eq : ∀ G : MatFin2 (TruncQ N) (m + 1),
        (G - q • 1) * (G + qi • 1) = 0 →
        G * G = (q - qi) • G + (q * qi) • 1 := by
      intro G hqG
      rw [mat_hecke_quad_expand] at hqG
      exact eq_add_of_sub_eq' (eq_of_sub_eq_zero hqG)
    have hdiff_sq : ((θ₁ ((σ j) ^ 2) : MatFin2 (TruncQ N) (m + 1)) -
        (θ₂ ((σ j) ^ 2) : MatFin2 (TruncQ N) (m + 1))) =
        (q - qi) • ((θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)) -
          (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1))) := by
      rw [sq, map_mul, map_mul, Units.val_mul, Units.val_mul,
        hsq_eq _ (hquad₁ j), hsq_eq _ (hquad₂ j), smul_sub]
      abel
    ext a b
    change coeffTrunc N r (((θ₁ ((σ j) ^ 2) : MatFin2 (TruncQ N) (m + 1)) -
      (θ₂ ((σ j) ^ 2) : MatFin2 (TruncQ N) (m + 1))) a b) = 0
    rw [hdiff_sq, Matrix.smul_apply, smul_eq_mul, coeffTrunc_mul hrN]
    refine Finset.sum_eq_zero fun i hi => ?_
    by_cases hi0 : i = 0
    · subst hi0; rw [hq0, zero_mul]
    · have hik : r - i < r := by
        have := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        omega
      have hc := congrArg (fun M => M a b) (hcongr (σ j) (r - i) hik)
      simp only [matCoeff_apply] at hc
      rw [Matrix.sub_apply, map_sub (coeffTrunc N (r - i)), hc, sub_self, mul_zero]
  have hker : sqNormalSubgroup m ≤ sdMap.ker := by
    refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨j, rfl⟩
    dsimp only
    rw [SetLike.mem_coe, MonoidHom.mem_ker]
    ext1
    · change D ((σ j) ^ 2) * _ = 0
      rw [hD_sq j, zero_mul]
    · exact hθ₀_sq j
  let sdBar : SymQuot m →* SemidirectMat (m + 1) :=
    QuotientGroup.lift (sqNormalSubgroup m) sdMap hker
  haveI : Finite (SymQuot m) := finite_symQuot m
  letI : Fintype (SymQuot m) := Fintype.ofFinite (SymQuot m)
  have hcard_ne : (Fintype.card (SymQuot m) : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  let B : MatFin2 ℚ (m + 1) :=
    -((Fintype.card (SymQuot m) : ℚ)⁻¹) • ∑ x : SymQuot m, (sdBar x).c
  have hwt_sdBar : ∀ x : SymQuot m, PreservesHammingWt (sdBar x).c := by
    intro x
    obtain ⟨β, rfl⟩ := QuotientGroup.mk_surjective x
    change PreservesHammingWt (D β * (((θ₀ β)⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)))
    refine preservesHammingWt_mul ?_ ?_
    · exact preservesHammingWt_matCoeff N r (preservesHammingWt_sub (hwt₁ β) (hwt₂ β))
    · rw [hθ₀_inv_val β, ← map_inv θ₂]
      exact preservesHammingWt_matCoeff N 0 (hwt₂ β⁻¹)
  have hwtB : PreservesHammingWt B :=
    preservesHammingWt_smul _ (preservesHammingWt_sum _ _ fun x _ => hwt_sdBar x)
  have hcobound : ∀ g : SymQuot m,
      ((sdBar g).u : MatFin2 ℚ (m + 1)) * B *
          (((sdBar g).u⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)) - B =
        (sdBar g).c := by
    intro g
    have hmul_c : ∀ x : SymQuot m,
        ((sdBar g).u : MatFin2 ℚ (m + 1)) * (sdBar x).c *
            (((sdBar g).u⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)) =
          (sdBar (g * x)).c - (sdBar g).c := by
      intro x
      have hm := congrArg SemidirectMat.c (sdBar.map_mul g x)
      change (sdBar (g * x)).c = (sdBar g).c + _ at hm
      exact eq_sub_of_add_eq' hm.symm
    have hsum_eq : (∑ x : SymQuot m, (sdBar (g * x)).c) = ∑ x : SymQuot m, (sdBar x).c :=
      Fintype.sum_equiv (Equiv.mulLeft g) _ _ fun _ => rfl
    have hnsmul : ∀ (k : ℕ) (M : MatFin2 ℚ (m + 1)), k • M = (k : ℚ) • M :=
      fun k M => by ext a b; simp
    dsimp only [B]
    rw [Matrix.mul_smul, Matrix.smul_mul, ← smul_sub, Finset.mul_sum, Finset.sum_mul]
    simp_rw [hmul_c]
    rw [Finset.sum_sub_distrib, hsum_eq, sub_right_comm, sub_self, zero_sub,
      Finset.sum_const, Finset.card_univ, hnsmul, smul_neg, neg_smul, neg_neg,
      smul_smul, inv_mul_cancel₀ hcard_ne, one_smul]
  let U := unipUnit (N := N) hr1 B
  obtain ⟨hwtU, hwtUinv⟩ := preservesHammingWt_unipUnit (N := N) hr1 hwtB
  obtain ⟨hcU, hcUinv, hrU, hrUinv⟩ := unipUnit_congr_and_coeff hr1 hrN B
  refine ⟨U, hwtU, hwtUinv, ?_⟩
  -- Prove congruence modulo `r + 1` on generators `σ j`, hence on all of `BraidGroup m`:
  let θ₁' : BraidGroup m →* (MatFin2 (TruncQ N) (m + 1))ˣ :=
    (MulAut.conj U).toMonoidHom.comp θ₁
  have hgen_r1 : ∀ j : Fin m,
      MatCongrMod N (r + 1) (θ₁' (σ j) : MatFin2 (TruncQ N) (m + 1))
        (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) := by
    intro j k hk
    have hlt_or_eq : k < r ∨ k = r := by omega
    rcases hlt_or_eq with hkr | hkeq
    · have hc_all : MatCongrMod N r (θ₁' (σ j) : MatFin2 (TruncQ N) (m + 1))
          (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) := by
        have h1 := matCongrMod_mul hrN.le hcU (hcongr (σ j))
        have h2 := matCongrMod_mul hrN.le h1 hcUinv
        simpa [θ₁', MulAut.conj_apply] using h2
      exact hc_all k hkr
    · -- Degree `k = r`:
      subst k
      have hsub0 : matCoeff N r ((θ₁' (σ j) : MatFin2 (TruncQ N) (m + 1)) -
          (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1))) = 0 := by
        have hleft_c : MatCongrMod N r
            ((U : MatFin2 (TruncQ N) (m + 1)) * (θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)))
            (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) := by
          simpa using matCongrMod_mul hrN.le hcU (hcongr (σ j))
        have hstep1 := matCoeff_mul_sub_of_congrMod hr1 hrN hcU (hcongr (σ j))
        have h10 := matCoeff_zero_one hN1 (m + 1)
        simp only [one_mul, h10, hrU, ← hθ₀_val (σ j)] at hstep1
        have hstep2 := matCoeff_mul_sub_of_congrMod hr1 hrN hleft_c hcUinv
        simp only [mul_one, h10, hrUinv, ← hθ₀_val (σ j)] at hstep2
        rw [hstep1] at hstep2
        have hval_conj : (θ₁' (σ j) : MatFin2 (TruncQ N) (m + 1)) =
            (U : MatFin2 (TruncQ N) (m + 1)) * (θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)) *
              ((U⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) := rfl
        rw [hval_conj]
        have hcob_j := hcobound (symGen j)
        change (θ₀ (σ j) : MatFin2 ℚ (m + 1)) * B *
            (((θ₀ (σ j))⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)) - B =
            D (σ j) * (((θ₀ (σ j))⁻¹ : (MatFin2 ℚ (m + 1))ˣ) : MatFin2 ℚ (m + 1)) at hcob_j
        have hcob_mul := congrArg (· * (θ₀ (σ j) : MatFin2 ℚ (m + 1))) hcob_j
        simp only [Matrix.sub_mul, mul_assoc, Units.inv_mul, mul_one] at hcob_mul
        have hcancel : (θ₀ (σ j) : MatFin2 ℚ (m + 1)) * (-B) +
            (D (σ j) + B * (θ₀ (σ j) : MatFin2 ℚ (m + 1))) = 0 := by
          rw [mul_neg, ← hcob_mul]
          abel
        exact hstep2.trans hcancel
      exact eq_of_sub_eq_zero (by rwa [← map_sub])
  -- Extend `MatCongrMod N (r + 1)` from generators `σ j` to all `β : BraidGroup m`:
  have hr1_le : r + 1 ≤ N := hrN
  refine braidGroup_induction
    (by
      change MatCongrMod N (r + 1)
        (θ₁' 1 : MatFin2 (TruncQ N) (m + 1)) (θ₂ 1 : MatFin2 (TruncQ N) (m + 1))
      simp only [map_one, Units.val_one]
      exact matCongrMod_refl _ _ _)
    hgen_r1
    (fun j => by
      change MatCongrMod N (r + 1)
        (θ₁' (σ j)⁻¹ : MatFin2 (TruncQ N) (m + 1)) (θ₂ (σ j)⁻¹ : MatFin2 (TruncQ N) (m + 1))
      rw [map_inv, map_inv]
      exact matCongrMod_units_inv hr1_le (hgen_r1 j))
    (fun u v ih₁ ih₂ => by
      change MatCongrMod N (r + 1)
        (θ₁' (u * v) : MatFin2 (TruncQ N) (m + 1)) (θ₂ (u * v) : MatFin2 (TruncQ N) (m + 1))
      simp only [map_mul, Units.val_mul]
      exact matCongrMod_mul hr1_le ih₁ ih₂)

/-! ### Bridging `BraidGroup m` with `BraidGroupN m` & `MassTraceMarkov.hol` -/

/-- Canonical homomorphism `BraidGroup m →* BraidGroupN m` identifying the two Artin presentations. -/
noncomputable def toBraidGroupN (m : ℕ) :
    BraidGroup m →* QOU.IwahoriHecke.BraidGroup.BraidGroupN m :=
  PresentedGroup.toGroup
    (f := QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m))
    (by
      rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
      · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
        have hne : i ≠ j := by intro hc; subst hc; omega
        have hnadj : ¬ ((i : ℕ) + 1 = (j : ℕ) ∨ (j : ℕ) + 1 = (i : ℕ)) := by omega
        have hcox_ij : QOU.IwahoriHecke.TensorEmbed.coxA m i j = 2 := by
          simp [QOU.IwahoriHecke.TensorEmbed.coxA, hne, hnadj]
        have hcox_ji : QOU.IwahoriHecke.TensorEmbed.coxA m j i = 2 := by
          rw [QOU.IwahoriHecke.TensorEmbed.coxA_symm]; exact hcox_ij
        have hrel : (FreeGroup.of i * FreeGroup.of j) * (FreeGroup.of j * FreeGroup.of i)⁻¹ ∈
            QOU.IwahoriHecke.BraidGroup.artinRels (QOU.IwahoriHecke.TensorEmbed.coxA m) :=
          ⟨i, j, by simp [hcox_ij, hcox_ji]⟩
        have hcomm : QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) i *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j =
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) i := by
          simpa only [QOU.IwahoriHecke.BraidGroup.braidGen, PresentedGroup.of,
            QuotientGroup.mk_mul] using presentedGroup_eq_of_mul_inv_mem hrel
        rw [hcomm]; group
      · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
        let j : Fin m := ⟨(i : ℕ) + 1, h⟩
        have hne : i ≠ j := by simp [j, Fin.ext_iff]
        have hadj : (i : ℕ) + 1 = (j : ℕ) ∨ (j : ℕ) + 1 = (i : ℕ) := Or.inl rfl
        have hcox_ij : QOU.IwahoriHecke.TensorEmbed.coxA m i j = 3 := by
          simp [QOU.IwahoriHecke.TensorEmbed.coxA, hne, hadj]
        have hcox_ji : QOU.IwahoriHecke.TensorEmbed.coxA m j i = 3 := by
          rw [QOU.IwahoriHecke.TensorEmbed.coxA_symm]; exact hcox_ij
        have hrel : QOU.MathlibExt.IwahoriHecke.altProd (FreeGroup.of i) (FreeGroup.of j) 3 *
            (QOU.MathlibExt.IwahoriHecke.altProd (FreeGroup.of j) (FreeGroup.of i) 3)⁻¹ ∈
            QOU.IwahoriHecke.BraidGroup.artinRels (QOU.IwahoriHecke.TensorEmbed.coxA m) :=
          ⟨i, j, by simp [hcox_ij, hcox_ji]⟩
        have heq : QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) i *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) i =
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) i *
            QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j := by
          simpa only [QOU.MathlibExt.IwahoriHecke.altProd_three,
            QOU.IwahoriHecke.BraidGroup.braidGen, PresentedGroup.of,
            QuotientGroup.mk_mul, ← mul_assoc] using presentedGroup_eq_of_mul_inv_mem hrel
        rw [heq, mul_inv_cancel])

@[simp]
theorem toBraidGroupN_σ (m : ℕ) (j : Fin m) :
    toBraidGroupN m (σ j) =
      QOU.IwahoriHecke.BraidGroup.braidGen (QOU.IwahoriHecke.TensorEmbed.coxA m) j := by
  unfold toBraidGroupN σ
  exact PresentedGroup.toGroup.of _

/-- Signed braid word in `BraidGroup m`, matching `MassTraceMarkov.wordBraid`. -/
def wordToBraid {m : ℕ} (ℓs : List (Fin m × Bool)) : BraidGroup m :=
  (ℓs.map fun ℓ => if ℓ.2 then σ ℓ.1 else (σ ℓ.1)⁻¹).prod

theorem toBraidGroupN_wordToBraid {m : ℕ} (ℓs : List (Fin m × Bool)) :
    toBraidGroupN m (wordToBraid ℓs) = QOU.Torsion.MassTraceMarkov.wordBraid ℓs := by
  induction ℓs with
  | nil => simp [wordToBraid, QOU.Torsion.MassTraceMarkov.wordBraid]
  | cons ℓ ℓs ih =>
    have hL : wordToBraid (ℓ :: ℓs) =
        (if ℓ.2 then σ ℓ.1 else (σ ℓ.1)⁻¹) * wordToBraid ℓs := by
      simp [wordToBraid]
    have hR : QOU.Torsion.MassTraceMarkov.wordBraid (ℓ :: ℓs) =
        QOU.Torsion.MassTraceMarkov.letterBraid ℓ *
          QOU.Torsion.MassTraceMarkov.wordBraid ℓs := by
      simp [QOU.Torsion.MassTraceMarkov.wordBraid]
    rw [hL, hR, map_mul, ih]
    congr 1
    rcases ℓ with ⟨j, _ | _⟩
    · simp [QOU.Torsion.MassTraceMarkov.letterBraid]
    · simp [QOU.Torsion.MassTraceMarkov.letterBraid]

/-- Jimbo `R`-matrix representation `BraidGroup m →* (Mat_{2^{m+1}}(R))ˣ` over `[CommRing R]`. -/
noncomputable def jimboBraidUnits {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (m : ℕ) :
    BraidGroup m →* (MatFin2 R (m + 1))ˣ :=
  (Units.map (QOU.IwahoriHecke.TensorEmbed.heckeActionN q qi hqi).toMonoidHom).comp
    ((QOU.IwahoriHecke.BraidGroup.heckeRep (QOU.IwahoriHecke.TensorEmbed.coxA m)
      hqi QOU.IwahoriHecke.TensorEmbed.coxA_symm).comp (toBraidGroupN m))

theorem jimboBraidUnits_wordToBraid {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    {m : ℕ} (ℓs : List (Fin m × Bool)) :
    ((jimboBraidUnits q qi hqi m (wordToBraid ℓs) : (MatFin2 R (m + 1))ˣ) : MatFin2 R (m + 1)) =
      QOU.Torsion.MassTraceMarkov.hol q qi ℓs := by
  simp only [jimboBraidUnits, MonoidHom.comp_apply, Units.coe_map, toBraidGroupN_wordToBraid]
  exact QOU.Torsion.MassTraceMarkov.heckeActionN_wordBraid q qi hqi ℓs

@[simp]
theorem jimboBraidUnits_σ {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    (m : ℕ) (j : Fin m) :
    ((jimboBraidUnits q qi hqi m (σ j) : (MatFin2 R (m + 1))ˣ) : MatFin2 R (m + 1)) =
      QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j := by
  have hw : wordToBraid [(j, true)] = σ j := by simp [wordToBraid]
  rw [← hw, jimboBraidUnits_wordToBraid]
  simp [QOU.Torsion.MassTraceMarkov.hol, QOU.Torsion.MassTraceMarkov.transport]

theorem preservesHammingWt_jimboBraidUnits {R : Type*} [CommRing R] (q qi : R)
    (hqi : q * qi = 1) (m : ℕ) (β : BraidGroup m) :
    PreservesHammingWt ((jimboBraidUnits q qi hqi m β : (MatFin2 R (m + 1))ˣ) :
      MatFin2 R (m + 1)) := by
  have hgen : ∀ j : Fin m,
      PreservesHammingWt (QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j) ∧
      PreservesHammingWt
        (((jimboBraidUnits q qi hqi m (σ j))⁻¹ : (MatFin2 R (m + 1))ˣ) : MatFin2 R (m + 1)) := by
    intro j
    have hsb : PreservesHammingWt (QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j) := by
      intro a b hne
      rw [QOU.IwahoriHecke.TensorEmbed.strandBraid, QOU.IwahoriHecke.TensorEmbed.braidAt,
        QOU.IwahoriHecke.TensorEmbed.embedPair_apply] at hne
      by_cases hoff : ∀ k, k ≠ j.castSucc → k ≠ j.succ → a k = b k
      · rw [if_pos hoff] at hne
        by_cases hdiag : (a j.castSucc, a j.succ) = (b j.castSucc, b j.succ)
        · have hab : a = b := by
            funext k
            by_cases hk1 : k = j.castSucc
            · subst hk1; exact congrArg Prod.fst hdiag
            · by_cases hk2 : k = j.succ
              · subst hk2; exact congrArg Prod.snd hdiag
              · exact hoff k hk1 hk2
          rw [hab]
        · by_cases hswap : (a j.castSucc, a j.succ) = (b j.succ, b j.castSucc)
          · have hab : a = b ∘ Equiv.swap j.castSucc j.succ := by
              funext k
              by_cases hk1 : k = j.castSucc
              · subst hk1; simpa [Equiv.swap_apply_left] using congrArg Prod.fst hswap
              · by_cases hk2 : k = j.succ
                · subst hk2; simpa [Equiv.swap_apply_right] using congrArg Prod.snd hswap
                · simp [Equiv.swap_apply_of_ne_of_ne hk1 hk2, hoff k hk1 hk2]
            exact preservesHammingWt_adjSwapMat ℤ j a b (by simp [adjSwapMat, hab])
          · rw [QOU.IwahoriHecke.RMatrix.rCheck_apply, if_neg hdiag, if_neg hswap] at hne
            exact absurd rfl hne
      · rw [if_neg hoff] at hne; exact absurd rfl hne
    have hinv_eq : (((jimboBraidUnits q qi hqi m (σ j))⁻¹ : (MatFin2 R (m + 1))ˣ) :
        MatFin2 R (m + 1)) =
        QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j - (q - qi) • 1 := by
      have hne : j.castSucc ≠ j.succ := by simp [Fin.ext_iff]
      have hquad := (QOU.IwahoriHecke.TensorEmbed.isHeckeGenerator_braidAt (R := R) q qi hne hqi).eq
      rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] at hquad
      have hmul1 : QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j *
          (QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j - (q - qi) • 1) = 1 := by
        rw [mul_sub, mul_smul_comm, mul_one, QOU.IwahoriHecke.TensorEmbed.strandBraid, hquad]
        abel
      calc (((jimboBraidUnits q qi hqi m (σ j))⁻¹ : (MatFin2 R (m + 1))ˣ) : MatFin2 R (m + 1))
          = ↑(jimboBraidUnits q qi hqi m (σ j))⁻¹ *
              (QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j *
                (QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j - (q - qi) • 1)) := by
            rw [hmul1, mul_one]
        _ = _ := by rw [← mul_assoc, ← jimboBraidUnits_σ q qi hqi m j, Units.inv_mul, one_mul]
    exact ⟨hsb, hinv_eq ▸ preservesHammingWt_sub hsb (preservesHammingWt_smul _ preservesHammingWt_one)⟩
  refine braidGroup_induction
    (P := fun b => PreservesHammingWt ((jimboBraidUnits q qi hqi m b : (MatFin2 R (m + 1))ˣ) :
      MatFin2 R (m + 1)))
    (by dsimp only; rw [map_one, Units.val_one]; exact preservesHammingWt_one)
    (fun j => by dsimp only; rw [jimboBraidUnits_σ]; exact (hgen j).1)
    (fun j => by dsimp only; rw [map_inv]; exact (hgen j).2)
    (fun u v ih₁ ih₂ => by
      dsimp only at ih₁ ih₂ ⊢; rw [map_mul, Units.val_mul]; exact preservesHammingWt_mul ih₁ ih₂)
    β

/-- **Full Nilpotent Intertwiner Theorem over `TruncQ N`:**
    there exists a Hamming-weight-preserving matrix unit `W` intertwining `hadicKZBraidMat` and
    `jimboBraidUnits` on every element of `BraidGroup m`. -/
theorem exists_hadic_kz_jimbo_intertwiner {N M : ℕ} (hNM : N ≤ M)
    (P : Rep.BraidData (sl2CasimirData (TruncQ N)))
    (hU : P.U = sl2CounitData (TruncQ N))
    (hc : P.c = hTrunc N)
    (hE : P.E = expHalfTrunc M) (m : ℕ) :
    let hcM : P.c ^ M = 0 := by
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hNM
      rw [hc, pow_add, hTrunc_pow_eq_zero, zero_mul]
    let q := qHAdic M P.c
    let qi := qiHAdic M P.c
    ∃ W : (MatFin2 (TruncQ N) (m + 1))ˣ,
      PreservesHammingWt (W : MatFin2 (TruncQ N) (m + 1)) ∧
      ∀ β : BraidGroup m,
        (W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m β =
          ((jimboBraidUnits q qi (qHAdic_mul_qiHAdic hcM) m β :
            (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) *
            (W : MatFin2 (TruncQ N) (m + 1)) := by
  intro hcM q qi
  by_cases hN0 : N = 0
  · subst hN0
    have h10 : (1 : TruncQ 0) = 0 := by simpa using hTrunc_pow_eq_zero 0
    haveI : Subsingleton (TruncQ 0) := subsingleton_of_zero_eq_one h10.symm
    exact ⟨1, preservesHammingWt_one, fun _ => Subsingleton.elim _ _⟩
  have hN1 : 1 ≤ N := Nat.pos_of_ne_zero hN0
  have hM1 : 1 ≤ M := le_trans hN1 hNM
  set hq : q * qi = 1 := qHAdic_mul_qiHAdic hcM
  let θ₁ := hadicKZBraidUnits P hU hcM m
  let θ₂ := jimboBraidUnits q qi hq m
  -- Check `coeffTrunc N 0 q = 1` and `coeffTrunc N 0 qi = 1`:
  have hq_c0 : coeffTrunc N 0 q = 1 ∧ coeffTrunc N 0 qi = 1 := by
    obtain ⟨M', rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
    have haux : ∀ a : ℚ, coeffTrunc N 0 (expTrunc (M' + 1) (a • P.c)) = 1 := by
      intro a
      rw [expTrunc, Finset.sum_range_succ', map_add, map_sum]
      simp only [Nat.factorial_zero, Nat.cast_one, inv_one, pow_zero, one_smul, hc]
      have h1 : coeffTrunc N 0 (1 : TruncQ N) = 1 := by
        simpa using coeffTrunc_algebraMap_zero hN1 1
      have hrest : ∑ i ∈ Finset.range M',
          coeffTrunc N 0 ((((i + 1).factorial : ℚ)⁻¹) • ((a • hTrunc N) ^ (i + 1))) = 0 := by
        refine Finset.sum_eq_zero fun i _ => ?_
        rw [rat_smul_hTrunc_pow N a (i + 1), smul_smul, LinearMap.map_smul,
          coeffTrunc_hTrunc_pow (by omega : 0 < N), if_neg (by omega), smul_zero]
      rw [hrest, zero_add, h1]
    exact ⟨haux (1 / 2), haux (-1 / 2)⟩
  have hq_diff0 : coeffTrunc N 0 (q - qi) = 0 := by
    rw [map_sub, hq_c0.1, hq_c0.2, sub_self]
  have hzero₂ : ∀ j : Fin m,
      matCoeff N 0 (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) = adjSwapMat ℚ j := by
    intro j
    rw [← matAugRingHom_eq_matCoeff_zero hN1, jimboBraidUnits_σ]
    have hq_aug : augRingHom hN1 q = 1 := hq_c0.1
    have hqi_aug : augRingHom hN1 qi = 1 := hq_c0.2
    ext a b
    simp only [matAugRingHom, RingHom.mapMatrix_apply, Matrix.map_apply,
      QOU.IwahoriHecke.TensorEmbed.strandBraid, QOU.IwahoriHecke.TensorEmbed.braidAt,
      QOU.IwahoriHecke.TensorEmbed.embedPair_apply, adjSwapMat_eq_strandBraid_one ℚ j]
    by_cases hoff : ∀ k, k ≠ j.castSucc → k ≠ j.succ → a k = b k
    · simp only [if_pos hoff, QOU.IwahoriHecke.RMatrix.rCheck_apply]
      by_cases hd : (a j.castSucc, a j.succ) = (b j.castSucc, b j.succ)
      · rw [if_pos hd]; split_ifs <;> simp [hq_aug, hqi_aug]
      · rw [if_neg hd]; split_ifs <;> simp
    · simp [if_neg hoff]
  have hzero₁ : ∀ j : Fin m,
      matCoeff N 0 (θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1)) = adjSwapMat ℚ j := by
    intro j
    obtain ⟨Z, hZ⟩ := hadicKZBraidMat_σ_eq_adjSwap_add_smul P hU hM1 hcM m j
    change matCoeff N 0 (hadicKZBraidMat P hU hcM m (σ j)) = _
    rw [hZ, hc, map_add]
    have hZ0 : matCoeff N 0 (hTrunc N • Z) = 0 := by
      ext a b
      change coeffTrunc N 0 (hTrunc N * Z a b) = 0
      rw [coeffTrunc_mul (by omega : 0 < N), Finset.sum_range_one]
      have hh0 : coeffTrunc N 0 (hTrunc N) = 0 := by
        simpa using coeffTrunc_hTrunc_pow (N := N) (k := 0) (r := 1) (by omega)
      rw [hh0, zero_mul]
    rw [hZ0, add_zero]
    ext a b
    simp only [matCoeff_apply, adjSwapMat, Matrix.of_apply]
    by_cases hab : a = b ∘ Equiv.swap j.castSucc j.succ
    · rw [if_pos hab, if_pos hab, coeffTrunc_one_zero hN1]
    · rw [if_neg hab, if_neg hab, map_zero]
  -- Base congruence `r = 1` on all `β : BraidGroup m`:
  have hbase : ∀ β : BraidGroup m,
      MatCongrMod N 1 (θ₁ β : MatFin2 (TruncQ N) (m + 1)) (θ₂ β : MatFin2 (TruncQ N) (m + 1)) := by
    have hgen1 : ∀ j : Fin m,
        MatCongrMod N 1 (θ₁ (σ j) : MatFin2 (TruncQ N) (m + 1))
          (θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) := by
      intro j k hk
      have hk0 : k = 0 := by omega
      subst hk0
      rw [hzero₁ j, hzero₂ j]
    refine braidGroup_induction
      (by simp only [map_one, Units.val_one]; exact matCongrMod_refl _ _ _)
      hgen1
      (fun j => by rw [map_inv, map_inv]; exact matCongrMod_units_inv hN1 (hgen1 j))
      (fun u v ih₁ ih₂ => by
        simp only [map_mul, Units.val_mul]; exact matCongrMod_mul hN1 ih₁ ih₂)
  -- Induct `r` from `1` to `N`:
  have hind : ∀ r : ℕ, 1 ≤ r → r ≤ N →
      ∃ W : (MatFin2 (TruncQ N) (m + 1))ˣ,
        PreservesHammingWt (W : MatFin2 (TruncQ N) (m + 1)) ∧
        PreservesHammingWt ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) ∧
        ∀ β : BraidGroup m,
          MatCongrMod N r
            ((W : MatFin2 (TruncQ N) (m + 1)) * (θ₁ β : MatFin2 (TruncQ N) (m + 1)) *
              ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)))
            (θ₂ β : MatFin2 (TruncQ N) (m + 1)) := by
    intro r hr1 hrle
    induction r, hr1 using Nat.le_induction with
    | base =>
      exact ⟨1, preservesHammingWt_one, preservesHammingWt_one, fun β => by simpa using hbase β⟩
    | succ r hr1 ih =>
      obtain ⟨W, hwtW, hwtWinv, hcongrW⟩ := ih (by omega)
      let θ₁W : BraidGroup m →* (MatFin2 (TruncQ N) (m + 1))ˣ :=
        (MulAut.conj W).toMonoidHom.comp θ₁
      have hquad₁W : ∀ j : Fin m,
          ((θ₁W (σ j) : MatFin2 (TruncQ N) (m + 1)) - q • 1) *
            ((θ₁W (σ j) : MatFin2 (TruncQ N) (m + 1)) + qi • 1) = 0 := by
        intro j
        have hq0 := hadicKZBraidMat_σ_hecke_quad P hU hE hcM m j
        have hs1 : (W : MatFin2 (TruncQ N) (m + 1)) * (q • 1) *
            ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) = q • 1 := by
          rw [mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv]
        have hs2 : (W : MatFin2 (TruncQ N) (m + 1)) * (qi • 1) *
            ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) = qi • 1 := by
          rw [mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv]
        have hsubW : (W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m (σ j) * ↑W⁻¹ -
            q • 1 =
            ↑W * (hadicKZBraidMat P hU hcM m (σ j) - q • 1) * ↑W⁻¹ := by
          rw [Matrix.mul_sub, Matrix.sub_mul, hs1]
        have haddW : (W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m (σ j) * ↑W⁻¹ +
            qi • 1 =
            ↑W * (hadicKZBraidMat P hU hcM m (σ j) + qi • 1) * ↑W⁻¹ := by
          rw [Matrix.mul_add, Matrix.add_mul, hs2]
        change ((W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m (σ j) * ↑W⁻¹ - q • 1) *
            ((W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m (σ j) * ↑W⁻¹ + qi • 1) = 0
        rw [hsubW, haddW]
        calc ↑W * (hadicKZBraidMat P hU hcM m (σ j) - q • 1) * ↑W⁻¹ *
              (↑W * (hadicKZBraidMat P hU hcM m (σ j) + qi • 1) * ↑W⁻¹)
            = ↑W * ((hadicKZBraidMat P hU hcM m (σ j) - q • 1) *
                (hadicKZBraidMat P hU hcM m (σ j) + qi • 1)) * ↑W⁻¹ := by
              simp only [mul_assoc, Units.inv_mul_cancel_left]
          _ = 0 := by rw [hq0, mul_zero, zero_mul]
      have hquad₂ : ∀ j : Fin m,
          ((θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) - q • 1) *
            ((θ₂ (σ j) : MatFin2 (TruncQ N) (m + 1)) + qi • 1) = 0 := by
        intro j
        rw [jimboBraidUnits_σ]
        have hne : j.castSucc ≠ j.succ := by simp [Fin.ext_iff]
        have hquad := (QOU.IwahoriHecke.TensorEmbed.isHeckeGenerator_braidAt (R := TruncQ N) q qi hne hq).eq
        rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
          ← QOU.IwahoriHecke.TensorEmbed.strandBraid] at hquad
        set S := QOU.IwahoriHecke.TensorEmbed.strandBraid q qi j
        rw [mat_hecke_quad_expand, hquad, hq, one_smul]
        abel
      obtain ⟨U, hwtU, hwtUinv, hcongrU⟩ := exists_hamming_intertwiner_step hr1 hrle hq_diff0
        θ₁W θ₂
        (fun β => preservesHammingWt_mul
          (preservesHammingWt_mul hwtW (preservesHammingWt_hadicKZBraidMat P hU hcM m β)) hwtWinv)
        (fun β => preservesHammingWt_jimboBraidUnits q qi hq m β)
        hquad₁W hquad₂ hzero₂ hcongrW
      refine ⟨U * W, preservesHammingWt_mul hwtU hwtW,
        by rw [mul_inv_rev]; exact preservesHammingWt_mul hwtWinv hwtUinv, fun β => ?_⟩
      simpa [θ₁W, MulAut.conj_apply, mul_inv_rev, mul_assoc] using hcongrU β
  obtain ⟨W, hwtW, _, hWN⟩ := hind N hN1 le_rfl
  refine ⟨W, hwtW, fun β => ?_⟩
  have heq := eq_of_matCongrMod_self (hWN β)
  change (W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m β *
      ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) =
      ((jimboBraidUnits q qi hq m β : (MatFin2 (TruncQ N) (m + 1))ˣ) :
        MatFin2 (TruncQ N) (m + 1)) at heq
  calc (W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m β
      = ((W : MatFin2 (TruncQ N) (m + 1)) * hadicKZBraidMat P hU hcM m β *
          ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1))) *
          (W : MatFin2 (TruncQ N) (m + 1)) := by
        simp only [mul_assoc, Units.inv_mul, mul_one]
    _ = ((jimboBraidUnits q qi hq m β : (MatFin2 (TruncQ N) (m + 1))ˣ) :
          MatFin2 (TruncQ N) (m + 1)) * (W : MatFin2 (TruncQ N) (m + 1)) := by
        rw [heq]

/-- **Main Algebraic `h`-Adic Mass-Trace Theorem (`hadic_braidTrace_eq_kz_and_hol`):**
    over `TruncQ N = ℚ[X]/(X^N)` (`0` `ℝ`/`ℂ`, `0` ODEs), for every `BraidData` on `sl2CasimirData`
    with `P.U = sl2CounitData`, `P.c = hTrunc N`, and `P.E = expHalfTrunc M` (`N ≤ M`), the
    normalised Markov `braidTrace` of any braid word `ℓs` equals **both** the site-weighted trace
    of the `h`-adic Drinfeld–Kohno representation `hadicKZBraidMat` **and** the site-weighted trace
    of the discrete multiplicative integral `MassTraceMarkov.hol`. -/
theorem hadic_braidTrace_eq_kz_and_hol {N M : ℕ} (hNM : N ≤ M)
    (P : Rep.BraidData (sl2CasimirData (TruncQ N)))
    (hU : P.U = sl2CounitData (TruncQ N))
    (hc : P.c = hTrunc N)
    (hE : P.E = expHalfTrunc M)
    {m : ℕ} (w : Fin 2 → TruncQ N) (wi : TruncQ N) (ℓs : List (Fin m × Bool)) :
    let hcM : P.c ^ M = 0 := by
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hNM
      rw [hc, pow_add, hTrunc_pow_eq_zero, zero_mul]
    let q := qHAdic M P.c
    let qi := qiHAdic M P.c
    let hq : q * qi = 1 := qHAdic_mul_qiHAdic hcM
    QOU.IwahoriHecke.BraidGroup.braidTrace q qi hq w wi
        (QOU.Torsion.MassTraceMarkov.wordBraid ℓs) =
      wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          hadicKZBraidMat P hU hcM m (wordToBraid ℓs)) ∧
    wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          hadicKZBraidMat P hU hcM m (wordToBraid ℓs)) =
      wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          QOU.Torsion.MassTraceMarkov.hol q qi ℓs) := by
  intro hcM q qi hq
  obtain ⟨W, hwtW, hinter⟩ := exists_hadic_kz_jimbo_intertwiner hNM P hU hc hE m
  have hcommK : (W : MatFin2 (TruncQ N) (m + 1)) * QOU.IwahoriHecke.QuantumTrace.siteWeight w =
      QOU.IwahoriHecke.QuantumTrace.siteWeight w * (W : MatFin2 (TruncQ N) (m + 1)) :=
    comm_siteWeight_of_preservesHammingWt hwtW w
  have hw_inter := hinter (wordToBraid ℓs)
  rw [jimboBraidUnits_wordToBraid q qi hq ℓs] at hw_inter
  have htr_eq : Matrix.trace
      (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
        hadicKZBraidMat P hU hcM m (wordToBraid ℓs)) =
      Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          QOU.Torsion.MassTraceMarkov.hol q qi ℓs) := by
    have hconj : QOU.IwahoriHecke.QuantumTrace.siteWeight w *
        hadicKZBraidMat P hU hcM m (wordToBraid ℓs) =
        ((W⁻¹ : (MatFin2 (TruncQ N) (m + 1))ˣ) : MatFin2 (TruncQ N) (m + 1)) *
          (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            QOU.Torsion.MassTraceMarkov.hol q qi ℓs) *
          (W : MatFin2 (TruncQ N) (m + 1)) := by
      calc QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            hadicKZBraidMat P hU hcM m (wordToBraid ℓs)
          = (↑W⁻¹ * ↑W) * QOU.IwahoriHecke.QuantumTrace.siteWeight w *
              hadicKZBraidMat P hU hcM m (wordToBraid ℓs) := by
            rw [Units.inv_mul, one_mul]
        _ = ↑W⁻¹ * (↑W * QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
              hadicKZBraidMat P hU hcM m (wordToBraid ℓs) := by
            simp only [mul_assoc]
        _ = ↑W⁻¹ * QOU.IwahoriHecke.QuantumTrace.siteWeight w *
              (↑W * hadicKZBraidMat P hU hcM m (wordToBraid ℓs)) := by
            rw [hcommK]; simp only [mul_assoc]
        _ = ↑W⁻¹ * (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
              QOU.Torsion.MassTraceMarkov.hol q qi ℓs) * ↑W := by
            rw [hw_inter]; simp only [mul_assoc]
    rw [hconj, Matrix.trace_mul_cycle, Units.mul_inv, one_mul]
  refine ⟨?_, congrArg (wi ^ (m + 1) * ·) htr_eq⟩
  rw [QOU.Torsion.MassTraceMarkov.braidTrace_wordBraid q qi hq w wi ℓs, htr_eq]

end TruncQAndHochschildIntertwiner

/-! ## §6. Unconditional Instantiation at `N ≤ 5` via `ExplicitLevelFive` -/

section UnconditionalLevelFive

/-- Unconditional `Rep.BraidData` over `TruncQ N` for every `N ≤ 5`, built from the rational
    level-5 associator `phi5Poly` (`ExplicitLevelFive.assocU4_five`, `0` analytic inputs). -/
noncomputable def sl2BraidDataLeFive (N : ℕ) (hN : N ≤ 5) :
    Rep.BraidData (sl2CasimirData (TruncQ N)) where
  N := 5
  c := hTrunc N
  hc := by
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hN
    rw [hd, pow_add, hTrunc_pow_eq_zero, zero_mul]
  U := sl2CounitData (TruncQ N)
  E := expHalfTrunc 5
  hE := algebraMapInv_expHalfTrunc (by norm_num)
  Φ := phi5Poly
  assoc := assocU4_five

theorem qHAdic_five_eq_N_of_le {N : ℕ} (hN : N ≤ 5) :
    qHAdic 5 (hTrunc N) = qHAdic N (hTrunc N) ∧
      qiHAdic 5 (hTrunc N) = qiHAdic N (hTrunc N) := by
  have htrunc : ∀ a : ℚ, expTrunc 5 (a • hTrunc N) = expTrunc N (a • hTrunc N) := by
    intro a
    unfold expTrunc
    rw [← Finset.sum_subset (Finset.range_mono hN)]
    intro r _ hnr
    have hge : N ≤ r := by simp only [Finset.mem_range, not_lt] at hnr; omega
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hge
    rw [rat_smul_hTrunc_pow N a (N + d), pow_add (hTrunc N) N d,
      hTrunc_pow_eq_zero, zero_mul, smul_zero, smul_zero]
  exact ⟨htrunc (1 / 2), htrunc (-1 / 2)⟩

/-- **Unconditional `h`-Adic Mass-Trace Identity for All `N ≤ 5` (`0` Hypotheses, `0` ODEs):**
    over `TruncQ N = ℚ[X]/(X^N)` for every `N ≤ 5`, the normalised Markov `braidTrace` at
    `q_N = expTrunc N (h/2)`, `q_N⁻¹ = expTrunc N (-h/2)` equals both the `h`-adic Drinfeld–Kohno
    representation trace driven by `phi5Poly` and the discrete multiplicative-integral trace
    `MassTraceMarkov.hol`. -/
theorem hadic_braidTrace_eq_kz_and_hol_level_le_five (N : ℕ) (hN : N ≤ 5)
    {m : ℕ} (w : Fin 2 → TruncQ N) (wi : TruncQ N) (ℓs : List (Fin m × Bool)) :
    let P := sl2BraidDataLeFive N hN
    let q := qHAdic N (hTrunc N)
    let qi := qiHAdic N (hTrunc N)
    let hq : q * qi = 1 := qHAdic_mul_qiHAdic (hTrunc_pow_eq_zero N)
    QOU.IwahoriHecke.BraidGroup.braidTrace q qi hq w wi
        (QOU.Torsion.MassTraceMarkov.wordBraid ℓs) =
      wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          hadicKZBraidMat P rfl P.hc m (wordToBraid ℓs)) ∧
    wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          hadicKZBraidMat P rfl P.hc m (wordToBraid ℓs)) =
      wi ^ (m + 1) * Matrix.trace
        (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
          QOU.Torsion.MassTraceMarkov.hol q qi ℓs) := by
  intro P q qi hq
  have key := hadic_braidTrace_eq_kz_and_hol hN P rfl rfl rfl w wi ℓs
  obtain ⟨hq5, hqi5⟩ := qHAdic_five_eq_N_of_le hN
  simpa only [P, q, qi, sl2BraidDataLeFive, hq5, hqi5] using key

end UnconditionalLevelFive

end QOU.BraidsAndKnots.HAdicDrinfeld
