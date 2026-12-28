import HeckeTemperleyLieb.KirillovOstrikTypeD
import HeckeTemperleyLieb.TLGluedTypeD

/-!
# The algebra of type `D` at level `k`, every item

`type_d_algebra_level_k_every_item` puts into one statement: the consequences of the level `k` fusion rules over a field, the algebra
`1 ⊕ L k`, the criterion for the braiding, the construction `1 ⊕ g` over a commutative ring, and the case of the Temperley–Lieb
category for `4 ∣ k`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module MonObj Limits
open CategoryTheory.RegularLinear CategoryTheory.SeparableAlgebra

namespace HeckeTemperleyLieb.KirillovOstrik

open QOU.HeckeTemperleyLieb QOU.HeckeTemperleyLieb.TLGluedBraided QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor _root_.MathlibExt _root_.MathlibExt.RibbonTrace

universe v u v' u' w

/-- The multiplication of an algebra on `1 ⊕ g` is `φ` on `g ⊗ g` and is given by the unit constraints on the other summands. -/
def IsPairingMul {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] {g : C} (b : BinaryBicone (𝟙_ C) g)
    (φ : g ⊗ g ⟶ 𝟙_ C) (_ : MonObj b.pt) : Prop :=
  η[b.pt] = b.inl ∧ b.inl ▷ b.pt ≫ μ[b.pt] = (λ_ b.pt).hom ∧ b.pt ◁ b.inl ≫ μ[b.pt] = (ρ_ b.pt).hom ∧
    g ◁ b.inr ≫ b.inr ▷ b.pt ≫ μ[b.pt] = φ ≫ b.inl

section

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C] {g : C}
  {b : BinaryBicone (𝟙_ C) g}

theorem isPairingMul (φ : g ⊗ g ⟶ 𝟙_ C) (hb : b.IsBilimit) (ha : OrderTwo.Assoc φ) :
    IsPairingMul b φ (OrderTwo.algebra φ hb ha) :=
  ⟨rfl, OrderTwo.inl_mul φ, OrderTwo.mul_inl φ hb, OrderTwo.inr_mul_inr φ⟩

omit [MonoidalPreadditive C] in
/-- `dim Hom(1, 1 ⊕ g)` is the sum of the dimensions. -/
theorem finrank_bicone {K : Type*} [CommRing K] (hK : IsField K) [Linear K C] [hfd : ∀ X Y : C, Module.Finite K (X ⟶ Y)]
    (hb : b.IsBilimit) (X : C) :
    finrank K (X ⟶ b.pt) = finrank K (X ⟶ 𝟙_ C) + finrank K (X ⟶ g) := by
  letI := hK.toField
  haveI : ∀ X Y : C, FiniteDimensional K (X ⟶ Y) := hfd
  have hs : IsSum b.pt (fun c : Bool => cond c (𝟙_ C) g) := by
    refine ⟨Bool.rec b.inr b.inl, Bool.rec b.snd b.fst, ?_, ?_, ?_⟩
    · rintro (_ | _) <;> simp
    · rintro (_ | _) (_ | _) h <;> simp at h ⊢
    · rw [Fintype.sum_bool]; exact IsBilimit.binary_total hb
  rw [hs.finrank_to K, Fintype.sum_bool]; rfl

end

/-- **Every item of `prop:type-d-algebra-level-k`.** First, over a field `K` with `2 ≠ 0`, for a braided `K`-linear category with
finite-dimensional morphism spaces in which every morphism has a generalised inverse, and objects `L 0 ≅ 1, …, L k` with the fusion
rules of level `k ≥ 1` and `dim Hom(1, L j) = δ_{j0}`: (1) `dim Hom(L i, L j) = δ_{ij}`, the `L i` have no idempotents but `0` and `1`,
and the evaluation of `L k` is an isomorphism; (2) if `L k` braids trivially with itself, every direct sum `1 ⊕ L k` is a commutative
separable algebra with the multiplication given by the evaluation, and `dim Hom(1, A) = 1`; (3) `L k` braids trivially with itself if a
pairing and a copairing have loop `1` and the partial trace of the braiding is the identity. Second, over a commutative ring in which
`2` is invertible, for an isomorphism `φ : g ⊗ g ⟶ 1`: if `g` braids trivially with itself, `φ` is associative and `1 ⊕ g` is a
commutative separable algebra; if `φ` is associative, `1 ⊕ g` is a separable algebra, and it is commutative exactly when `g` braids
trivially with itself. Third, in the Temperley–Lieb category at level `k`, `4 ∣ k`, over a commutative ring, the twist of `V_k` is the
scalar `ι^(k²) A^(k(k+2)) = 1`, and `V_0 ⊕ V_k` exists and is a commutative separable algebra. The category is built from a Markov tower
`T`; `TLSpinChainMarkovTrace.spinMarkovTower` is one for every invertible `q` with `δ = q + q⁻¹`. -/
theorem type_d_algebra_level_k_every_item :
    (∀ {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C] {K : Type w} [CommRing K] [Linear K C]
      [MonoidalLinear K C] [∀ X Y : C, Module.Finite K (X ⟶ Y)] [BraidedCategory C] {L : ℕ → C} {k : ℕ}, IsField K → 1 ≤ k →
      ∀ hL : LevelRules L k, Regular C → (2 : K) ≠ 0 → (∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0) →
      ((∀ i ≤ k, ∀ j ≤ k, finrank K (L i ⟶ L j) = if i = j then 1 else 0) ∧ (∀ i ≤ k, Indec (L i)) ∧
        (letI := hL.dual k le_rfl; IsIso (ε_ (L k) (L k)))) ∧
      ((β_ (L k) (L k)).hom = 𝟙 _ → ∀ b : BinaryBicone (𝟙_ C) (L k), b.IsBilimit →
        ∃ hA : MonObj b.pt, (letI := hL.dual k le_rfl; IsPairingMul b (ε_ (L k) (L k)) hA) ∧ IsCommMonObj b.pt ∧ Separable b.pt ∧
          finrank K (𝟙_ C ⟶ b.pt) = 1) ∧
      ∀ (e : 𝟙_ C ⟶ L k ⊗ L k) (e' : L k ⊗ L k ⟶ 𝟙_ C), e ≫ e' = 𝟙 _ →
        (ρ_ (L k)).inv ≫ L k ◁ e ≫ (α_ _ _ _).inv ≫ (β_ (L k) (L k)).hom ▷ L k ≫ (α_ _ _ _).hom ≫ L k ◁ e' ≫ (ρ_ (L k)).hom = 𝟙 _ →
        (β_ (L k) (L k)).hom = 𝟙 _) ∧
    (∀ {R : Type w} [CommRing R], IsUnit (2 : R) → ∀ {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
      [MonoidalPreadditive C] [Linear R C] [MonoidalLinear R C] [BraidedCategory C] {g : C} (φ : g ⊗ g ⟶ 𝟙_ C), IsIso φ →
      ∀ b : BinaryBicone (𝟙_ C) g, b.IsBilimit →
      ((β_ g g).hom = 𝟙 _ → ∃ hA : MonObj b.pt, IsPairingMul b φ hA ∧ IsCommMonObj b.pt ∧ Separable b.pt) ∧
      (φ ▷ g ≫ (λ_ g).hom = (α_ g g g).hom ≫ g ◁ φ ≫ (ρ_ g).hom →
        ∃ hA : MonObj b.pt, IsPairingMul b φ hA ∧ Separable b.pt ∧ (IsCommMonObj b.pt ↔ (β_ g g).hom = 𝟙 _))) ∧
    ∀ {K : Type w} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
      {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1), 1 ≤ k → qint δ (k + 2) = 0 →
      (-A ^ 2) ^ (k + 2) = -1 → IsUnit (2 * ((k : K) + 2)) → 4 ∣ k →
      letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      (letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
       BalancedCategory.twist (obj T hε hU k (by omega)) = (ι ^ (k * k) * A ^ (k * (k + 2))) • 𝟙 (obj T hε hU k (by omega))) ∧
      ι ^ (k * k) * A ^ (k * (k + 2)) = 1 ∧
      ∃ (B : TLMonObj T hε) (_ : MonObj B), IsCommMonObj B ∧ Separable B ∧
        IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B fun l => if l = 0 ∨ l = Fin.last k then 1 else 0 := by
  refine ⟨?_, ?_, ?_⟩
  · intro C _ _ _ _ K _ _ _ hfd _ L k hK hk hL hC h2 h1
    letI := hK.toField
    haveI : ∀ X Y : C, FiniteDimensional K (X ⟶ Y) := hfd
    have hh := hL.finrank_hom K hk h1
    refine ⟨⟨hh, fun i hi => indec_of_finrank K (by rw [hh i hi i hi, if_pos rfl]), isIso_evaluation K hk hL hC h1⟩, fun hβ b hb => ?_,
      fun e e' => braiding_eq_id K hk hL h1 e e'⟩
    letI := hL.dual k le_rfl
    haveI := isIso_evaluation K hk hL hC h1
    letI := invertibleOfNonzero h2
    have ha := OrderTwo.assoc_of_braiding (ε_ (L k) (L k)) hβ
    refine ⟨OrderTwo.algebra _ hb ha, isPairingMul _ hb ha, OrderTwo.isCommMonObj _ hb ha (by rw [hβ, Category.id_comp]),
      OrderTwo.separable _ K hb ha, ?_⟩
    rw [finrank_bicone hK hb, h1 k le_rfl, if_neg (by omega), ← finrank_congr_right K hL.unit, h1 0 (Nat.zero_le k), if_pos rfl]
  · intro R _ h2 C _ _ _ _ _ _ _ g φ hφ b hb
    letI := h2.invertible
    refine ⟨fun hβ => ?_, fun ha => ⟨OrderTwo.algebra φ hb ha, isPairingMul φ hb ha, OrderTwo.separable φ R hb ha,
      OrderTwo.isCommMonObj_iff φ hb ha⟩⟩
    have ha := OrderTwo.assoc_of_braiding φ hβ
    exact ⟨OrderTwo.algebra φ hb ha, isPairingMul φ hb ha, OrderTwo.isCommMonObj φ hb ha (by rw [hβ, Category.id_comp]),
      OrderTwo.separable φ R hb ha⟩
  · intro K _ δ ε T hε k hU A ι hA hδ hι h1 h0 hz hℓ hk
    exact ⟨twist_obj hA hδ hι hU k le_rfl, twist_last hι hz hk, typeD_obj hU hA hδ hι h1 h0 hz hℓ hk⟩

end HeckeTemperleyLieb.KirillovOstrik
