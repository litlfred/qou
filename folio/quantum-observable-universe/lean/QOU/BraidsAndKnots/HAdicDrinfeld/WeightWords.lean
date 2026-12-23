import QOU.BraidsAndKnots.HAdicDrinfeld.WeightForm
import QOU.BraidsAndKnots.AssociatorLaws.StrandWordsCap

/-!
# Drinfeld's braids for `so(N)` and `sp(N)` as operators on `(k^N)^{⊗n}`

Bean `qou-kzjb`. The crossings and the corrected cups and caps of the h-adic Drinfeld category on the
tensor powers of the vector representation, read from right to left, are the operators `crossOp` and
`a' • capOp`: universal words in the flips and in `cupT d ∘ capT d` (`exists_words`). They satisfy the
Birman–Murakami–Wenzl relations.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`, with `c ^ M = 0`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open CategoryTheory MonoidalCategory
open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow)
open scoped TensorProduct

universe u w

/-- A homomorphism of algebras preserves the Birman–Murakami–Wenzl relations. -/
theorem isBMWRep_map {K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]
    (φ : A →ₐ[K] B) {m : ℕ} {z r r' δ : K} {t e : Fin m → A} (H : IsBMWRep m z r r' δ t e) :
    IsBMWRep m z r r' δ (fun i => φ (t i)) fun i => φ (e i) := by
  constructor
  case skein => exact fun i => by rw [← map_mul, H.skein]; simp
  case te => exact fun i => by rw [← map_mul, H.te, map_smul]
  case et => exact fun i => by rw [← map_mul, H.et, map_smul]
  case ee => exact fun i => by rw [← map_mul, H.ee, map_smul]
  all_goals intro i j h; simp only [← map_mul, ← map_smul]; congr 1
  exacts [H.tt_far i j h, H.te_far i j h, H.et_far i j h, H.ee_far i j h, H.braid i j h, H.eee i j h,
    H.eee' i j h, H.tte i j h, H.tte' i j h, H.ett i j h, H.ett' i j h, H.ete i j h, H.ete' i j h]

/-- Endomorphisms of a module over a `ℚ`-algebra are a `ℚ`-algebra. -/
@[reducible] noncomputable def ratEnd (k W : Type*) [CommRing k] [Algebra ℚ k] [AddCommGroup W]
    [Module k W] : Algebra ℚ (Module.End k W) :=
  Algebra.compHom _ (algebraMap ℚ k)

attribute [local instance 10] ratEnd

section Operators

variable {k V : Type u} [CommRing k] [Algebra ℚ k] [AddCommGroup V] [Module k V]
  (Q : Module.End k (V ⊗[k] V)) (s : ℚ) (c : k) (E Φ : FreeAlgebra ℚ (Fin 2))

/-- An operator on the strands `i`, `i + 1` of `n + 2`, counted from the right. -/
noncomputable def rstrand (n : ℕ) (i : Fin (n + 1)) : Module.End k (TPow k V (n + 2)) :=
  HeckeTemperleyLieb.YangBaxterBraidAction.strand Q n (n - i)

variable (k V) in
/-- The flip on `V ⊗ V`. -/
noncomputable def flip2 : Module.End k (V ⊗[k] V) := (TensorProduct.comm k V V).toLinearMap

/-- Drinfeld's crossing, for the residue `P − s Q`. -/
noncomputable def crossOp (n : ℕ) (i : Fin (n + 1)) : Module.End k (TPow k V (n + 2)) :=
  crossingWord E Φ s (c • 1) (n + 1) (rstrand (flip2 k V) n) (rstrand Q n) i

/-- Drinfeld's cup and cap, up to a scalar, for the residue `P − s Q`. -/
noncomputable def capOp (n : ℕ) (i : Fin (n + 1)) : Module.End k (TPow k V (n + 2)) :=
  deformedAt Φ s (c • 1) (n + 1) (rstrand Q n) (rstrand (flip2 k V) n) (rstrand Q n) i

end Operators

section Words

variable {k : Type u} [CommRing k] [Algebra ℚ k] {s : ℚ} {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}

section Abstract

variable {A : Type w} [Ring A] [Algebra k A] [Algebra ℚ A] [IsScalarTower ℚ k A]
  {D : CasimirData k A} {U : CounitData D} (X : Rep.Plain D U)

/-- `revEnd` as a homomorphism of `ℚ`-algebras. -/
noncomputable def revRat (n : ℕ) : End (strandPow X n) →ₐ[ℚ] Module.End k (TPow k X.V n) :=
  (Rep.revEnd X n).toRingHom.toRatAlgHom

lemma revRat_smul (n : ℕ) (a : k) (x : End (strandPow X n)) :
    revRat X n (a • x) = a • revRat X n x := map_smul (Rep.revEnd X n) a x

lemma revRat_rat (n : ℕ) (a : ℚ) (x : End (strandPow X n)) :
    revRat X n (a • x) = a • revRat X n x := map_smul (revRat X n) a x

lemma revRat_strand (f : X ⊗ X ⟶ X ⊗ X) (n : ℕ) :
    (fun i => revRat X (n + 2) (strand f (n + 1) i)) = rstrand (Rep.flipEnd f) n :=
  funext fun i => Rep.revEnd_strand f n i

lemma flipEnd_braiding : Rep.flipEnd (β_ X X).hom = flip2 k X.V := by
  refine LinearMap.ext fun p => ?_
  rw [Rep.flipEnd, Rep.Plain.braiding_f]
  exact LinearEquiv.apply_symm_apply (TensorProduct.comm k X.V X.V) _

lemma revRat_braiding (n : ℕ) :
    (fun i => revRat X (n + 2) (strand (β_ X X).hom (n + 1) i)) = rstrand (flip2 k X.V) n := by
  rw [revRat_strand, flipEnd_braiding]

lemma revRat_one (n : ℕ) : revRat X n (c • 1) = c • 1 := by rw [revRat_smul, map_one]

variable {X}

set_option smartUnfolding false in
/-- The crossings of the h-adic Drinfeld category on `X^{⊗(n+2)}`, read from right to left, are the
operators `crossOp`. -/
theorem revEnd_crossing [ExactPairing X X] {M : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1)
    (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0)
    (ht : (show X ⊗ X ⟶ X ⊗ X from (Rep.infBraiding U).t X X) =
      (β_ X X).hom - s • capCup X) {Q : Module.End k (X.V ⊗[k] X.V)}
    (hQ : Rep.flipEnd (capCup X) = Q) (n : ℕ) (i : Fin (n + 1)) :
    Rep.revEnd X (n + 2)
      (crossing (C := Deformed (drinfeld hE hΦ (Rep.infBraiding U) hc)) X (n + 1) i) =
        crossOp Q s c E Φ n i := by
  subst hQ
  refine ((congrArg (revRat X (n + 2)) (crossing_deformed hE hΦ (Rep.infBraiding U) hc s
    (capCup X) ht (n + 1) i)).trans (map_crossingWord (revRat X (n + 2)) ..)).trans ?_
  rw [revRat_one, revRat_braiding, revRat_strand]; rfl

set_option smartUnfolding false in
/-- The relations of the deformed category, as relations of operators on `V^{⊗(n+2)}`. -/
theorem words_abstract [ExactPairing X X] {M : ℕ} {δ₀ : k} (h0 : s * s = 1)
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0)
    (hη : η_ X X ≫ (β_ X X).hom = (algebraMap ℚ k s) • η_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ₀ • 𝟙 _) (hu : IsUnit δ₀) (hu' : IsUnit (1 + δ₀))
    (hK : ∀ f : 𝟙_ (Rep.Plain D U) ⟶ 𝟙_ (Rep.Plain D U), ∃ c : k, f = c • 𝟙 _)
    (ht : (show X ⊗ X ⟶ X ⊗ X from (Rep.infBraiding U).t X X) =
      (β_ X X).hom - s • capCup X) {Q : Module.End k (X.V ⊗[k] X.V)}
    (hQ : Rep.flipEnd (capCup X) = Q) :
    ∃ (a a' : k) (r : kˣ) (δ : k), (∀ v : X.V, (a * a') • v = v) ∧
      rstrand Q 1 1 * eval ((c • 1) * (rstrand (flip2 k X.V) 1 0 - s • rstrand Q 1 0))
        ((c • 1) * (rstrand (flip2 k X.V) 1 1 - s • rstrand Q 1 1)) Φ * rstrand Q 1 0 =
          a • (rstrand Q 1 1 * rstrand Q 1 0) ∧
      (r : k) = algebraMap ℚ k s * eval (c * (algebraMap ℚ k s * (1 - δ₀))) 0 E ∧
      δ - δ₀ ∈ multiples k c ∧
      ∀ n, IsBMWRep (n + 1) (eval c 0 E - eval (-c) 0 E) r ((r⁻¹ : kˣ) : k) δ
        (crossOp Q s c E Φ n) fun i => a' • capOp Q s c Φ n i := by
  subst hQ
  have ht1 : (show X ⊗ X ⟶ X ⊗ X from (Rep.infBraiding U).t X X) =
      (1 : k) • ((β_ X X).hom - algebraMap ℚ k s • (ε_ X X ≫ η_ X X)) := by
    refine ht.trans ?_
    rw [one_smul]
    exact congrArg (fun q => (β_ X X).hom - q) (algebraMap_smul k s (capCup X)).symm
  obtain ⟨a, a', ha, h3, hcap⟩ := capCup_deformed hE hΦ (Rep.infBraiding U) hc h0 hη hδ ht
  obtain ⟨r, δ, hr, hδ', hrep⟩ := isBMWRep_dualPairing hE hΦ (Rep.infBraiding U) hc
    (by rw [← map_mul, h0, map_one]) hη hδ hu hu' hK ht1
  have he (n) := revRat_strand X (capCup X) n
  have hb (n) := revRat_braiding X n
  refine ⟨a, a', r, δ, ?_, ?_, ?_, hδ', fun n => ?_⟩
  · exact fun v => LinearMap.congr_fun (congrArg Rep.Hom.f ha) v
  · have h4 := congrArg (revRat X 3) (h3 _ _ rfl rfl)
    simp only [map_mul, map_eval, map_sub, revRat_smul, revRat_rat, map_one] at h4
    rw [← he 1, ← hb 1]
    exact h4
  · rw [hr, one_mul]
  · have := isBMWRep_map (Rep.revEnd X (n + 2)) (hrep (n + 1))
    rw [mul_one] at this
    refine cast ?_ this
    congr 1
    · exact funext fun i => revEnd_crossing hE hΦ hc ht rfl n i
    · funext i
      refine ((congrArg (revRat X (n + 2)) (hcap (n + 1) i)).trans ?_)
      refine (revRat_smul X (n + 2) a' _).trans (congrArg (a' • ·) ?_)
      refine (map_deformedAt (revRat X (n + 2)) ..).trans ?_
      rw [revRat_one, hb, he]; rfl

end Abstract

/-- The cup and cap of the form, read from right to left, are the same. -/
theorem flipEnd_form {V : Type u} {ι : Type*} [AddCommGroup V] [Module k V] [Fintype ι]
    {B : LinearMap.BilinForm k V} {σ κ : k} {e f : ι → V} (H : FormDual B σ e f)
    [Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    (U : CounitData (formData H κ)) :
    letI := Rep.formPairing H U
    Rep.flipEnd (capCup (Rep.formObj H U)) =
      (TensorProduct.lift B).smulRight (cupVector (k := k) e f) := by
  refine TensorProduct.ext' fun (x y : V) => ?_
  have e1 : TensorProduct.comm k V V (cupVector (k := k) e f) = σ • cupVector (k := k) e f := by
    rw [cupVector, map_sum]
    exact H.sum_flip (TensorProduct.mk k V V)
  change TensorProduct.comm k V V (B y x • cupVector (k := k) e f) = B x y • cupVector (k := k) e f
  rw [map_smul, e1, H.symm x y, smul_smul, mul_comm]

/-- The residue of the vector representation of `so(B)`, for the Casimir element scaled by `−1/2`. -/
theorem form_residue {V : Type u} {ι : Type*} [AddCommGroup V] [Module k V] [Fintype ι]
    {B : LinearMap.BilinForm k V} {e f : ι → V} (H : FormDual B (algebraMap ℚ k s) e f)
    [Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    (U : CounitData (formData H (algebraMap ℚ k (-1 / 2)))) :
    letI := Rep.formPairing H U
    letI X := Rep.formObj H U
    (show X ⊗ X ⟶ X ⊗ X from (Rep.infBraiding U).t X X) = (β_ X X).hom - s • capCup X := by
  letI := Rep.formPairing H U
  have hκ : -(2 * algebraMap ℚ k (-1 / 2)) = 1 := by
    rw [← map_ofNat (algebraMap ℚ k) 2, ← map_mul, ← map_neg, ← map_one (algebraMap ℚ k)]
    norm_num
  refine (Rep.infBraiding_form H U).trans ?_
  rw [hκ, one_smul]
  exact congrArg (fun q => (β_ (Rep.formObj H U) (Rep.formObj H U)).hom - q)
    (algebraMap_smul k s (capCup (Rep.formObj H U)))

set_option smartUnfolding false in
/-- `revEnd_crossing` for the vector representation of `so(B)`. -/
theorem revEnd_crossing_form {V : Type u} {ι : Type*} [AddCommGroup V] [Module k V] [Fintype ι]
    {B : LinearMap.BilinForm k V} {e f : ι → V} (H : FormDual B (algebraMap ℚ k s) e f)
    [Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
    (U : CounitData (formData H (algebraMap ℚ k (-1 / 2)))) {M : ℕ}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) (n : ℕ)
    (i : Fin (n + 1)) :
    Rep.revEnd (Rep.formObj H U) (n + 2)
      (crossing (C := Deformed (drinfeld hE hΦ (Rep.infBraiding U) hc)) (Rep.formObj H U) (n + 1) i) =
        crossOp ((TensorProduct.lift B).smulRight (cupVector (k := k) e f)) s c E Φ n i :=
  letI := Rep.formPairing H U
  revEnd_crossing hE hΦ hc (form_residue H U) (flipEnd_form H U) n i

/-- `words_abstract` for the vector representation of `so(B)`. -/
theorem words_form {V : Type u} {ι : Type*} [AddCommGroup V] [Module k V] [Fintype ι]
    {B : LinearMap.BilinForm k V} {e f : ι → V} (H : FormDual B (algebraMap ℚ k s) e f) {δ₀ : k}
    (h0 : s * s = 1) {M : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hc : c ^ M = 0) (hδ : ∑ i, B (e i) (f i) = δ₀) (hu : IsUnit δ₀) (hu' : IsUnit (1 + δ₀))
    {Q : Module.End k (V ⊗[k] V)}
    (hQ : Q = (TensorProduct.lift B).smulRight (cupVector (k := k) e f)) :
    ∃ (a a' : k) (r : kˣ) (δ : k), (∀ v : V, (a * a') • v = v) ∧
      rstrand Q 1 1 * eval ((c • 1) * (rstrand (flip2 k V) 1 0 - s • rstrand Q 1 0))
        ((c • 1) * (rstrand (flip2 k V) 1 1 - s • rstrand Q 1 1)) Φ * rstrand Q 1 0 =
          a • (rstrand Q 1 1 * rstrand Q 1 0) ∧
      (r : k) = algebraMap ℚ k s * eval (c * (algebraMap ℚ k s * (1 - δ₀))) 0 E ∧
      δ - δ₀ ∈ multiples k c ∧
      ∀ n, IsBMWRep (n + 1) (eval c 0 E - eval (-c) 0 E) r ((r⁻¹ : kˣ) : k) δ
        (crossOp Q s c E Φ n) fun i => a' • capOp Q s c Φ n i := by
  subst hδ
  letI : Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B)) :=
    Algebra.compHom _ (algebraMap ℚ k)
  haveI : IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B)) :=
    .of_algebraMap_eq fun _ => rfl
  let κ : k := algebraMap ℚ k (-1 / 2)
  let U : CounitData (formData H κ) := formCounit H κ
  let X := Rep.formObj H U
  letI := Rep.formPairing H U
  have ht : (show X ⊗ X ⟶ X ⊗ X from (Rep.infBraiding U).t X X) =
      (β_ X X).hom - s • capCup X := form_residue H U
  exact words_abstract h0 hE hΦ hc (Rep.formCup_braiding H U) (Rep.formPairing_loop H U) hu hu'
    (Rep.unit_end H U) ht ((flipEnd_form H U).trans hQ.symm)

variable {N : ℕ} {d : Fin N → kˣ} (h0 : s * s = 1) (h1 : ∀ i, (d i : k) * d i = 1)
  (h2 : ∀ i, (d i : k) * d i.rev = algebraMap ℚ k s)

variable (d) in
/-- `cupT d ∘ capT d`. -/
noncomputable def weightQ : Module.End k ((Fin N → k) ⊗[k] (Fin N → k)) :=
  BMWTensor.capCup (cupT d) (capT d)

omit [Algebra ℚ k] in
lemma weightQ_eq : weightQ d = (TensorProduct.lift (weightForm d)).smulRight
    (cupVector (k := k) (fun i : Fin N => (d i : k) • Pi.basisFun k (Fin N) i.rev)
      fun i => Pi.basisFun k (Fin N) i) := by
  rw [cupVector_weight, lift_weightForm]; rfl

include h0 h1 h2 in
/-- **Drinfeld's braids for `so(N)` and `sp(N)` as operators on `(k^N)^{⊗(n+2)}`.** -/
theorem exists_words {M : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hc : c ^ M = 0) (hu : IsUnit (algebraMap ℚ k (s * N)))
    (hu' : IsUnit (1 + algebraMap ℚ k (s * N))) (hN : N ≠ 0) :
    ∃ (a a' : k) (r : kˣ) (δ : k), a * a' = 1 ∧
      rstrand (weightQ d) 1 1 *
        eval ((c • 1) * (rstrand (flip2 k _) 1 0 - s • rstrand (weightQ d) 1 0))
          ((c • 1) * (rstrand (flip2 k _) 1 1 - s • rstrand (weightQ d) 1 1)) Φ *
            rstrand (weightQ d) 1 0 =
          a • (rstrand (weightQ d) 1 1 * rstrand (weightQ d) 1 0) ∧
      (r : k) = algebraMap ℚ k s * eval (c * algebraMap ℚ k (s - N)) 0 E ∧
      δ - algebraMap ℚ k (s * N) ∈ multiples k c ∧
      ∀ n, IsBMWRep (n + 1) (eval c 0 E - eval (-c) 0 E) r ((r⁻¹ : kˣ) : k) δ
        (crossOp (weightQ d) s c E Φ n) fun i => a' • capOp (weightQ d) s c Φ n i := by
  have hs1 : algebraMap ℚ k s * algebraMap ℚ k s = 1 := by rw [← map_mul, h0, map_one]
  obtain ⟨a, a', r, δ, haa, h3, hr, hδ, hrep⟩ := words_form
    (weightDual (s := algebraMap ℚ k s) hs1 h1 h2) h0 hE hΦ hc
    ((weight_loop h2 h1).trans
      (by rw [map_mul, map_natCast] : algebraMap ℚ k s * N = algebraMap ℚ k (s * N))) hu hu'
    weightQ_eq
  refine ⟨a, a', r, δ, ?_, h3, ?_, hδ, hrep⟩
  · have := congrFun (haa (fun _ : Fin N => (1 : k))) ⟨0, Nat.pos_of_ne_zero hN⟩
    simpa using this
  · rw [hr, map_mul, map_sub, map_natCast]
    congr 3
    linear_combination (-(c * N)) * hs1

end Words

end QOU.BraidsAndKnots.HAdicDrinfeld
