import MathlibExt.DualQuasiBialgebra.ComoduleCategory
import MathlibExt.DualQuasiBialgebra.NoAntipode
import MathlibExt.TwistedGroupAlgebra.CayleyDicksonAlgebra
import MathlibExt.TwistedGroupAlgebra.InternalEnd

/-!
# Propositions 2.2, 2.5, 4.1, 6.2, 6.5, 7.2 and Corollary 6.6 of Albuquerque and Majid

Each of these results says that some object carries a structure. The structures are constructed in the
files imported here. This file states each result in full, as the existence of the structure together
with the formulas that the paper gives for it. The base is any commutative ring `R`.

The paper calls the quotients in Propositions 6.2 and 6.5 dual quasi-Hopf algebras. In general they have
no antipode (`isEmpty_quasiAntipode_comm`, `isEmpty_quasiAntipode_reduced`), so the statements here are
about dual quasi-bialgebras. In Corollary 6.6 there is an antipode if `G` is a group
(`groupAntipode`).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions* (arXiv:math/9802116).
-/

set_option autoImplicit false

universe u w

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-! ### Twisting -/

section Twist

variable {R H A : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]
  [AddCommGroup A] [Module R A] {Q : DualQuasiBialgebra R H}

/-- The twisted product in terms of sums `∑ᵢ aᵢ ⊗ hᵢ` and `∑ⱼ bⱼ ⊗ kⱼ` for the coactions. -/
theorem ComoduleQuasialgebra.twistMul_eq_sum (𝒜 : ComoduleQuasialgebra Q A)
    (F : (Functional R (H ⊗[R] H))ˣ) {κ κ' : Type*} (s : Finset κ) (s' : Finset κ') {a b : A}
    (a₀ : κ → A) (a₁ : κ → H) (b₀ : κ' → A) (b₁ : κ' → H)
    (ha : 𝒜.coaction.ρ a = ∑ i ∈ s, a₀ i ⊗ₜ a₁ i) (hb : 𝒜.coaction.ρ b = ∑ j ∈ s', b₀ j ⊗ₜ b₁ j) :
    𝒜.twistMul F (a ⊗ₜ b) =
      ∑ i ∈ s, ∑ j ∈ s', F.1 (a₁ i ⊗ₜ b₁ j) • 𝒜.mul (a₀ i ⊗ₜ b₀ j) := by
  rw [ComoduleQuasialgebra.twistMul, LinearMap.comp_apply, Coaction.act_apply, Coaction.tensor_ρ_tmul,
    ha, hb]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  change 𝒜.mul (F.1 (a₁ i ⊗ₜ b₁ j) • (a₀ i ⊗ₜ[R] b₀ j)) = _
  exact map_smul 𝒜.mul _ _

/-- **Albuquerque–Majid, Proposition 2.2.** Let `A` be an `H`-comodule quasialgebra and `F` a
2-cochain on `H`. Then `A` with the product `a ·_F b = a₀ b₀ F(a₁, b₁)`, and with the same coaction and
unit, is a comodule quasialgebra over the twist `H_F`.

Cited result: arxiv-math-9802116v1#proposition:2.2 -/
theorem exists_twist (𝒜 : ComoduleQuasialgebra Q A) (F : (Functional R (H ⊗[R] H))ˣ)
    (hF₁ : ∀ a, F.1 (Q.one ⊗ₜ a) = counit (R := R) a)
    (hF₂ : ∀ a, F.1 (a ⊗ₜ Q.one) = counit (R := R) a) :
    ∃ 𝒜' : ComoduleQuasialgebra (Q.twist F hF₁ hF₂) A,
      𝒜'.coaction = 𝒜.coaction ∧ 𝒜'.one = 𝒜.one ∧
      ∀ (a b : A) (m n : ℕ) (a₀ : Fin m → A) (a₁ : Fin m → H) (b₀ : Fin n → A) (b₁ : Fin n → H),
        𝒜.coaction.ρ a = ∑ i, a₀ i ⊗ₜ a₁ i → 𝒜.coaction.ρ b = ∑ j, b₀ j ⊗ₜ b₁ j →
          𝒜'.mul (a ⊗ₜ b) = ∑ i, ∑ j, F.1 (a₁ i ⊗ₜ b₁ j) • 𝒜.mul (a₀ i ⊗ₜ b₀ j) :=
  ⟨𝒜.twist F hF₁ hF₂, rfl, rfl, fun _ _ _ _ a₀ a₁ b₀ b₁ ha hb =>
    𝒜.twistMul_eq_sum F _ _ a₀ a₁ b₀ b₁ ha hb⟩

end Twist

/-! ### The symmetric category of graded modules -/

/-- **Albuquerque–Majid, Proposition 2.5.** Let `G` be a commutative monoid and `F` a 2-cochain on `G`.
The category of `G`-graded modules, that is of comodules over `(R[G], ∂F)`, is symmetric, with
`Ψ(v ⊗ w) = F(|v|, |w|) / F(|w|, |v|) w ⊗ v` on homogeneous elements. The algebra `R_F[G]` is
commutative for this braiding: `a b = m(Ψ(a ⊗ b))`.

Cited result: arxiv-math-9802116v1#proposition:2.5 -/
theorem exists_gradedSymmetric {R : Type u} {G : Type u} [CommRing R] [CommMonoid G]
    (F : UnitCochain G R) :
    ∃ (S : SymmetricCategory (Comod (ofGroupCocycle (.ofCochain F))))
      (X : Comod (ofGroupCocycle (.ofCochain F))) (e : X.carrier ≃ₗ[R] TwistedGroupAlgebra F),
      (∀ (V W : Comod (ofGroupCocycle (.ofCochain F))) (x y : G) (v : V.carrier) (w : W.carrier),
        V.coaction.ρ v = v ⊗ₜ δ R x → W.coaction.ρ w = w ⊗ₜ δ R y →
          (S.braiding V W).hom.lin (v ⊗ₜ[R] w) = ((F x y / F y x : Rˣ) : R) • w ⊗ₜ[R] v) ∧
      (∀ x r, X.coaction.ρ (e.symm (.of F x r)) = e.symm (.of F x r) ⊗ₜ δ R x) ∧
      ∀ t : X.carrier ⊗[R] X.carrier,
        LinearMap.mul' R (TwistedGroupAlgebra F) (TensorProduct.map e.toLinearMap e.toLinearMap
          ((S.braiding X X).hom.lin t)) =
        LinearMap.mul' R (TwistedGroupAlgebra F) (TensorProduct.map e.toLinearMap e.toLinearMap t) := by
  let b : Module.Basis G R (TwistedGroupAlgebra F) := .ofRepr (LinearEquiv.refl R (G →₀ R))
  refine ⟨gradedSymmetric F, ⟨TwistedGroupAlgebra F, degreeCoaction b id⟩, LinearEquiv.refl R _,
    fun V W x y v w hv hw => ?_, fun x r => ?_, fun t => ?_⟩
  · refine (braidEquiv_apply V.coaction W.coaction (quasitriangularOfGroup (.ofCochain F)) _).trans ?_
    rw [Coaction.act_apply, Coaction.tensor_ρ_tmul, hv, hw]
    change TensorProduct.comm R _ _ ((units₂ F.braid).1 (δ R x ⊗ₜ δ R y) • (v ⊗ₜ[R] w)) = _
    rw [units₂_δ, map_smul, TensorProduct.comm_tmul]
    rfl
  · have h : TwistedGroupAlgebra.of F x r = r • b x := by
      change _ = r • TwistedGroupAlgebra.of F x 1
      rw [TwistedGroupAlgebra.smul_of, _root_.mul_one]
    change (degreeCoaction b id).ρ (TwistedGroupAlgebra.of F x r) =
      TwistedGroupAlgebra.of F x r ⊗ₜ δ R x
    rw [h, map_smul, ← TensorProduct.smul_tmul']
    exact congrArg (r • ·) (b.constr_basis R _ x)
  · have h : TensorProduct.map (LinearEquiv.refl R (TwistedGroupAlgebra F)).toLinearMap
        (LinearEquiv.refl R (TwistedGroupAlgebra F)).toLinearMap = LinearMap.id :=
      TensorProduct.map_id
    exact (congrArg _ (LinearMap.congr_fun h _)).trans
      ((twisted_braided_comm F t).trans (congrArg _ (LinearMap.congr_fun h t)).symm)

/-! ### The comeasuring algebra and its quotients -/

section Words

variable {R ι G : Type*} [CommRing R] [DecidableEq ι]

/-- `δ^{i₁}_{p₁} ⋯ δ^{iₙ}_{pₙ}` for the word `t^{i₁}_{p₁} ⋯ t^{iₙ}_{pₙ}`. -/
def kronecker (R : Type*) [CommRing R] : Word (ι × ι) →* R :=
  Word.eval fun x => if x.1 = x.2 then 1 else 0

@[simp] theorem kronecker_gen (i j : ι) :
    kronecker R (Word.gen (i, j)) = if i = j then 1 else 0 := rfl

variable [Monoid G] [Fintype ι]

theorem toGroup_word (deg : ι → G) (F : Set (Free R (ι × ι))) [Presented.Coideal F]
    (hF : ∀ x ∈ F, toGroup₀ R deg x = 0) (w : Word (ι × ι)) :
    toGroup deg F hF (Presented.word F w) = kronecker R w • δ R (lDeg deg w) := by
  have h : IsAlg (toGroup deg F hF).toLinearMap := isAlg_toGroup deg F hF
  change (toGroup deg F hF).toLinearMap _ = _
  induction w using Word.induction with
  | one => rw [Presented.word_one, h.map_one, map_one, map_one, one_smul]; rfl
  | gen x =>
    obtain ⟨i, j⟩ := x
    refine (toGroup_gen deg F hF i j).trans ?_
    rw [kronecker_gen]
    split_ifs
    · rw [one_smul]; rfl
    · rw [zero_smul]
  | mul u v hu hv =>
    rw [Presented.word_mul, h.map_mul, hu, hv, map_mul, map_mul, smul_mul_smul_comm]
    exact congrArg _ (groupMul_δ _ _)

omit [DecidableEq ι] [Fintype ι] in
/-- A larger set of relations gives a quotient. -/
theorem exists_quotient (φ : UnitCocycle₃ G R) (deg : ι → G) (E E' : Set (Free R (ι × ι)))
    (h : E ⊆ E') : ∃ p : QuasiPresented φ deg E →ₗ[R] QuasiPresented φ deg E',
      IsAlg p ∧ Function.Surjective p ∧ ∀ x, p (Presented.gen _ x) = Presented.gen _ x := by
  have h' : ∀ x ∈ assocRel φ deg ∪ E, Presented.mk (assocRel φ deg ∪ E') x = 0 := fun x hx =>
    Presented.relation (Set.union_subset_union_right _ h hx)
  refine ⟨Presented.desc _ Presented.isAlg_mk h', Presented.isAlg_desc _ _ _, fun y => ?_,
    fun x => rfl⟩
  obtain ⟨y, rfl⟩ := Presented.mk_surjective y
  exact ⟨Presented.mk _ y, rfl⟩

end Words

section Comm

variable {R ι G : Type*} [CommRing R] [CommMonoid G] [Fintype ι] [DecidableEq ι]
  {φ : UnitCocycle₃ G R} {deg : ι → G}

/-- The dual quasitriangular structure of any quotient that is quasi-commutative. -/
theorem exists_quasitriangular (χ : QuasiBicharacter φ) (E : Set (Free R (ι × ι)))
    [Admissible φ deg E] (hE : commRel deg χ.toFun ⊆ E) :
    ∃ T : Quasitriangular (quasiPresented φ deg E), ∀ v w : Word (ι × ι),
      T.r.1 (Presented.word _ v ⊗ₜ Presented.word _ w) =
        kronecker R v * kronecker R w * χ.toFun (lDeg deg v) (lDeg deg w) := by
  refine ⟨quasitriangular deg χ E hE, fun v w => ?_⟩
  have h := toGroup_word deg _ (toGroup₀_rel φ deg E)
  change (units₂ χ.toFun).1 (toGroup deg _ (toGroup₀_rel φ deg E) (Presented.word _ v) ⊗ₜ
    toGroup deg _ (toGroup₀_rel φ deg E) (Presented.word _ w)) = _
  rw [h, h, TensorProduct.smul_tmul_smul]
  refine (map_smul (units₂ χ.toFun).1.lin _ _).trans ?_
  exact congrArg (_ * ·) (units₂_δ _ _ _)

/-- **Albuquerque–Majid, Proposition 6.2.** Let `𝓡` be a quasi-bicharacter on `G`. The comeasuring dual
quasi-bialgebra `M₁(A)`, for structure constants `c`, has the quotient `M₁(𝓡, A)` by the relations of
quasi-commutativity `𝓡(|a|', |b|') b a = 𝓡(|a|, |b|) a b`. This quotient is dual quasitriangular, with
`𝓡(t^{i₁}_{p₁} ⋯, t^{j₁}_{q₁} ⋯) = δ^{i₁}_{p₁} ⋯ δ^{j₁}_{q₁} ⋯ 𝓡(|i₁| ⋯, |j₁| ⋯)`.
It has no antipode in general, see `isEmpty_quasiAntipode_comm`.

Cited result: arxiv-math-9802116v1#proposition:6.2 -/
theorem exists_quasitriangular_comeasuring (χ : QuasiBicharacter φ) (c : ι → ι → ι → R)
    [Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] :
    (∃ p : QuasiPresented φ deg (comeasureRel c) →ₗ[R]
        QuasiPresented φ deg (comeasureRel c ∪ commRel deg χ.toFun),
      IsAlg p ∧ Function.Surjective p ∧ ∀ x, p (Presented.gen _ x) = Presented.gen _ x) ∧
    (∀ v w : Word (ι × ι), (χ.toFun (rDeg deg v) (rDeg deg w) : R) •
        (Presented.word (assocRel φ deg ∪ (comeasureRel c ∪ commRel deg χ.toFun)) w *
          Presented.word _ v) =
      (χ.toFun (lDeg deg v) (lDeg deg w) : R) • (Presented.word _ v * Presented.word _ w)) ∧
    ∃ T : Quasitriangular (quasiPresented φ deg (comeasureRel c ∪ commRel deg χ.toFun)),
      ∀ v w : Word (ι × ι), T.r.1 (Presented.word _ v ⊗ₜ Presented.word _ w) =
        kronecker R v * kronecker R w * χ.toFun (lDeg deg v) (lDeg deg w) :=
  ⟨exists_quotient φ deg _ _ Set.subset_union_left,
    comm_relation deg χ.toFun (Set.subset_union_right.trans Set.subset_union_right),
    exists_quasitriangular χ _ Set.subset_union_right⟩

end Comm

section Reduced

variable {R ι A G : Type*} [CommRing R] [Fintype ι] [DecidableEq ι] [NonAssocRing A] [Module R A]
  [SMulCommClass R A A] [IsScalarTower R A A] {deg : ι → G}

/-- The relations, the coproduct and the coaction of the reduced comeasuring algebra, for every set `E`
of further relations. -/
theorem reduced_comodule [Monoid G] {φ : UnitCocycle₃ G R} {𝒜 : G → Submodule R A}
    (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) {o : ι}
    (ho : b o = 1) (E : Set (Free R (ι × ι))) [Admissible φ deg E]
    (hc : comeasureRel (structureConst b) ⊆ E) (hu : unitRel R o ⊆ E) :
    let t : ι × ι → QuasiPresented φ deg E := Presented.gen _
    let c := structureConst b
    let I := Finset.univ.erase o
    (t (o, o) = 1 ∧ ∀ i, i ≠ o → t (i, o) = 0 ∧ t (o, i) = 0) ∧
    (∀ i j k, i ≠ o → j ≠ o → k ≠ o →
      ∑ a ∈ I, c i j a • t (k, a) = ∑ a ∈ I, ∑ a' ∈ I, c a a' k • (t (a, i) * t (a', j))) ∧
    (∀ i j, i ≠ o → j ≠ o →
      c i j o • (1 : QuasiPresented φ deg E) =
        ∑ a ∈ I, ∑ a' ∈ I, c a a' o • (t (a, i) * t (a', j))) ∧
    (∀ i j, i ≠ o → comul (R := R) (t (i, j)) = ∑ a ∈ I, t (i, a) ⊗ₜ t (a, j)) ∧
    ∃ 𝒞 : ComoduleQuasialgebra (quasiPresented φ deg E) A,
      𝒞.mul = LinearMap.mul' R A ∧ 𝒞.one = 1 ∧ 𝒞.coaction.ρ (b o) = b o ⊗ₜ 1 ∧
      ∀ i, i ≠ o → 𝒞.coaction.ρ (b i) = ∑ a ∈ I, b a ⊗ₜ t (a, i) := by
  intro t c I
  have hc' : comeasureRel (structureConst b) ⊆ assocRel φ deg ∪ E := hc.trans Set.subset_union_right
  have hu' : unitRel R o ⊆ assocRel φ deg ∪ E := hu.trans Set.subset_union_right
  refine ⟨⟨unit_relation hu', fun i hi => ⟨unit_relation_left hu' hi, unit_relation_right hu' hi⟩⟩,
    fun i j k hi hj hk => reduced_relation hc' hu' hi hj hk,
    fun i j hi hj => (reduced_form hc' hu' i j).trans (reduced_sum hu' _ hi hj),
    fun i j hi => ?_, comeasuringComodule h𝒜 b hb ho E hc hu, rfl, rfl, ?_, fun i hi => ?_⟩
  · refine (Presented.comul_gen _ i j).trans ?_
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ o), unit_relation_left hu' hi,
      TensorProduct.zero_tmul, zero_add]
  · rw [ho]
    exact comeasuringCoaction_one b _ ho hu'
  · refine (corep_basis b _ i).trans ?_
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ o), unit_relation_right hu' hi,
      TensorProduct.tmul_zero, zero_add]

/-- **Albuquerque–Majid, Proposition 6.5.** Let `A` be a graded quasialgebra with a finite homogeneous
basis that contains the unit `e₀ = 1`. The quotient `M₀(A)` of `M₁(A)` by `t⁰₀ = 1` and `tⁱ₀ = t⁰ᵢ = 0` is
a dual quasi-bialgebra with the relations `cᵢⱼᵃ tᵏₐ = cₐᵦᵏ tᵃᵢ tᵇⱼ` and `cᵢⱼ⁰ = cₐᵦ⁰ tᵃᵢ tᵇⱼ` and the
coproduct `Δ tⁱⱼ = tⁱₐ ⊗ tᵃⱼ`, with all indices different from `0`. It coacts on `A`, and `A` is a
comodule quasialgebra. So the bilinear form `cᵢⱼ⁰` is preserved. In general there is no antipode, see
`isEmpty_quasiAntipode_reduced`.

Cited result: arxiv-math-9802116v1#proposition:6.5 -/
theorem reduced_comeasuring [Monoid G] {φ : UnitCocycle₃ G R} {𝒜 : G → Submodule R A}
    (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) {o : ι}
    (ho : b o = 1) [Fact (∀ i j k, deg i * deg j ≠ deg k → structureConst b i j k = 0)]
    [Fact (deg o = 1)] :
    let E : Set (Free R (ι × ι)) := comeasureRel (structureConst b) ∪ unitRel R o
    let t : ι × ι → QuasiPresented φ deg E := Presented.gen _
    let c := structureConst b
    let I := Finset.univ.erase o
    (∃ p : QuasiPresented φ deg (comeasureRel (structureConst b)) →ₗ[R] QuasiPresented φ deg E,
      IsAlg p ∧ Function.Surjective p ∧ ∀ x, p (Presented.gen _ x) = Presented.gen _ x) ∧
    (t (o, o) = 1 ∧ ∀ i, i ≠ o → t (i, o) = 0 ∧ t (o, i) = 0) ∧
    (∀ i j k, i ≠ o → j ≠ o → k ≠ o →
      ∑ a ∈ I, c i j a • t (k, a) = ∑ a ∈ I, ∑ a' ∈ I, c a a' k • (t (a, i) * t (a', j))) ∧
    (∀ i j, i ≠ o → j ≠ o →
      c i j o • (1 : QuasiPresented φ deg E) =
        ∑ a ∈ I, ∑ a' ∈ I, c a a' o • (t (a, i) * t (a', j))) ∧
    (∀ i j, i ≠ o → comul (R := R) (t (i, j)) = ∑ a ∈ I, t (i, a) ⊗ₜ t (a, j)) ∧
    ∃ 𝒞 : ComoduleQuasialgebra (quasiPresented φ deg E) A,
      𝒞.mul = LinearMap.mul' R A ∧ 𝒞.one = 1 ∧ 𝒞.coaction.ρ (b o) = b o ⊗ₜ 1 ∧
      ∀ i, i ≠ o → 𝒞.coaction.ρ (b i) = ∑ a ∈ I, b a ⊗ₜ t (a, i) :=
  ⟨exists_quotient φ deg _ _ Set.subset_union_left,
    reduced_comodule h𝒜 b hb ho _ Set.subset_union_left Set.subset_union_right⟩

omit [SMulCommClass R A A] [IsScalarTower R A A] in
/-- **Albuquerque–Majid, Proposition 6.5, for `M₀(𝓡, A)`.** The quotient of `M₁(𝓡, A)` by `t⁰₀ = 1` and
`tⁱ₀ = t⁰ᵢ = 0` is dual quasitriangular with the same formula for `𝓡`, and it preserves the bilinear form.

Cited result: arxiv-math-9802116v1#proposition:6.5 -/
theorem reduced_comeasuring_comm [CommMonoid G] {φ : UnitCocycle₃ G R} (χ : QuasiBicharacter φ)
    (b : Module.Basis ι R A) {o : ι}
    [Fact (∀ i j k, deg i * deg j ≠ deg k → structureConst b i j k = 0)] [Fact (deg o = 1)] :
    let E : Set (Free R (ι × ι)) :=
      comeasureRel (structureConst b) ∪ commRel deg χ.toFun ∪ unitRel R o
    let t : ι × ι → QuasiPresented φ deg E := Presented.gen _
    let I := Finset.univ.erase o
    (∀ i j, i ≠ o → j ≠ o → structureConst b i j o • (1 : QuasiPresented φ deg E) =
      ∑ a ∈ I, ∑ a' ∈ I, structureConst b a a' o • (t (a, i) * t (a', j))) ∧
    ∃ T : Quasitriangular (quasiPresented φ deg E), ∀ v w : Word (ι × ι),
      T.r.1 (Presented.word _ v ⊗ₜ Presented.word _ w) =
        kronecker R v * kronecker R w * χ.toFun (lDeg deg v) (lDeg deg w) := by
  intro E t I
  have hc : comeasureRel (structureConst b) ⊆ assocRel φ deg ∪ E :=
    (Set.subset_union_left.trans Set.subset_union_left).trans Set.subset_union_right
  have hu : unitRel R o ⊆ assocRel φ deg ∪ E := Set.subset_union_right.trans Set.subset_union_right
  exact ⟨fun i j hi hj => (reduced_form hc hu i j).trans (reduced_sum hu _ hi hj),
    exists_quasitriangular χ E (Set.subset_union_right.trans Set.subset_union_left)⟩

end Reduced

/-! ### The group algebra as the diagonal quotient -/

section Group

variable {R G : Type*} [CommRing R] [Group G]

theorem cocycle_inv (φ : UnitCocycle₃ G R) (g : G) : φ g g⁻¹ g * φ g⁻¹ g g⁻¹ = 1 := by
  have p := φ.pentagon g g⁻¹ g g⁻¹
  rw [inv_mul_cancel, mul_inv_cancel, φ.one_left, φ.one_mid, φ.one_right, _root_.mul_one,
    _root_.mul_one] at p
  rwa [mul_comm] at p

/-- `g ↦ g⁻¹` on `R[G]`. -/
noncomputable def groupInv (R G : Type*) [CommRing R] [Group G] :
    MonoidAlgebra R G →ₗ[R] MonoidAlgebra R G := Finsupp.linearCombination R fun g => δ R g⁻¹

theorem groupInv_δ (g : G) : groupInv R G (δ R g) = δ R g⁻¹ := linearCombination_δ _ g

/-- `g ↦ φ(g, g⁻¹, g)⁻¹`. -/
noncomputable def groupBeta (φ : UnitCocycle₃ G R) : MonoidAlgebra R G →ₗ[R] R :=
  Finsupp.linearCombination R fun g => (((φ g g⁻¹ g)⁻¹ : Rˣ) : R)

theorem groupBeta_δ (φ : UnitCocycle₃ G R) (g : G) :
    groupBeta φ (δ R g) = (((φ g g⁻¹ g)⁻¹ : Rˣ) : R) := linearCombination_δ _ g

/-- The antipode of `(R[G], φ)`: `S g = g⁻¹`, `α = ε` and `β(g) = φ(g, g⁻¹, g)⁻¹`. -/
noncomputable def groupAntipode (φ : UnitCocycle₃ G R) : QuasiAntipode (ofGroupCocycle φ) where
  S := groupInv R G
  α := counit
  β := groupBeta φ
  left := by
    refine LinearMap.congr_fun (f := (groupMul R G).toLinearMap ∘ₗ TensorProduct.map
      (groupInv R G) ((TensorProduct.lid R _).toLinearMap ∘ₗ
        TensorProduct.map counit LinearMap.id ∘ₗ comul) ∘ₗ comul)
      (g := LinearMap.toSpanSingleton R _ (δ R 1) ∘ₗ counit) (δ_ext fun g => ?_)
    simp only [LinearMap.comp_apply, (groupLike_δ (R := R) g).1, TensorProduct.map_tmul,
      (groupLike_δ (R := R) g).2, LinearEquiv.coe_coe, TensorProduct.lid_tmul, one_smul,
      LinearMap.id_apply, groupInv_δ, LinearMap.toSpanSingleton_apply]
    exact (groupMul_δ _ _).trans (by rw [inv_mul_cancel])
  right := by
    refine LinearMap.congr_fun (f := (groupMul R G).toLinearMap ∘ₗ TensorProduct.map
      LinearMap.id ((TensorProduct.lid R _).toLinearMap ∘ₗ TensorProduct.map
        (groupBeta φ) (groupInv R G) ∘ₗ comul) ∘ₗ comul)
      (g := LinearMap.toSpanSingleton R _ (δ R 1) ∘ₗ groupBeta φ) (δ_ext fun g => ?_)
    simp only [LinearMap.comp_apply, (groupLike_δ (R := R) g).1, TensorProduct.map_tmul,
      LinearEquiv.coe_coe, TensorProduct.lid_tmul, LinearMap.id_apply, groupInv_δ,
      LinearMap.toSpanSingleton_apply, TensorProduct.tmul_smul, map_smul]
    exact congrArg _ ((groupMul_δ _ _).trans (by rw [mul_inv_cancel]))
  unit := by
    refine LinearMap.congr_fun (f := (units₃ φ).1.lin ∘ₗ antipodeMap (groupInv R G) counit
      (groupBeta φ) ∘ₗ comul₅ R _) (g := counit) (δ_ext fun g => ?_)
    simp only [comul₅, antipodeMap, LinearMap.comp_apply, (groupLike_δ (R := R) g).1,
      TensorProduct.map_tmul, (groupLike_δ (R := R) g).2, LinearEquiv.coe_coe,
      TensorProduct.lid_tmul, one_smul, LinearMap.id_apply, groupInv_δ, groupBeta_δ,
      TensorProduct.tmul_smul, map_smul]
    exact (congrArg _ (units₃_δ φ g g⁻¹ g)).trans (Units.inv_mul _)

/-- The second identity `φ⁻¹(S a₁, a₃, S a₅) α(a₂) β(a₄) = ε(a)` for the antipode of `(R[G], φ)`, on the
basis `G`. -/
theorem groupAntipode_unit' (φ : UnitCocycle₃ G R) (g : G) :
    (ofGroupCocycle φ).φ⁻¹.1 ((groupAntipode φ).S (δ R g) ⊗ₜ (δ R g ⊗ₜ (groupAntipode φ).S (δ R g))) *
      (groupAntipode φ).α (δ R g) * (groupAntipode φ).β (δ R g) = counit (R := R) (δ R g) := by
  have hS : (groupAntipode φ).S (δ R g) = δ R g⁻¹ := groupInv_δ g
  have hβ : (groupAntipode φ).β (δ R g) = (((φ g g⁻¹ g)⁻¹ : Rˣ) : R) := groupBeta_δ φ g
  have hα : (groupAntipode φ).α (δ R g) = 1 := (groupLike_δ g).2
  have hφ : (ofGroupCocycle φ).φ⁻¹.1 (δ R g⁻¹ ⊗ₜ (δ R g ⊗ₜ δ R g⁻¹)) =
      (((φ g⁻¹ g g⁻¹)⁻¹ : Rˣ) : R) := functional₃_δ _ _ _ _
  rw [hS, hβ, hα, hφ, (groupLike_δ g).2, _root_.mul_one, ← Units.val_mul, ← mul_inv, mul_comm,
    cocycle_inv, inv_one, Units.val_one]

variable [Fintype G] [DecidableEq G]

/-- **Albuquerque–Majid, Corollary 6.6.** Let `F` be a cochain on a finite group `G`, and take the basis
`G` of `A = R_F[G]`. The quotient `M_{D0}` of the comeasuring algebra of `A` by `tˣ_y = 0` for `x ≠ y` and
`t¹₁ = 1` is `(R[G], φ)` with `φ = ∂F`, as a dual quasi-Hopf algebra: `tˣₓ ↦ x` is an isomorphism of
algebras and of coalgebras that carries one 3-cocycle to the other, and `(R[G], φ)` has an antipode.

Cited result: arxiv-math-9802116v1#corollary:6.6 -/
theorem diagonal_reduced_comeasuring (F : UnitCochain G R)
    (b : Module.Basis G R (TwistedGroupAlgebra F)) (hb : ∀ x, b x = .of F x 1) :
    let φ : UnitCocycle₃ G R := .ofCochain F
    ∃ (_ : Admissible φ id (comeasureRel (structureConst b) ∪ (diagRel R G ∪ unitRel R 1)))
      (e : QuasiPresented φ id (comeasureRel (structureConst b) ∪ (diagRel R G ∪ unitRel R 1)) ≃ₗ[R]
        MonoidAlgebra R G),
      (∀ x y, e (Presented.gen _ (x, y)) = if x = y then δ R x else 0) ∧
      IsAlg e.toLinearMap ∧
      (∀ a, comul (R := R) (e a) = TensorProduct.map e.toLinearMap e.toLinearMap (comul a)) ∧
      (∀ a, counit (R := R) (e a) = counit (R := R) a) ∧
      (∀ x y z, (quasiPresented φ id _).φ.1 (x ⊗ₜ (y ⊗ₜ z)) =
        (ofGroupCocycle φ).φ.1 (e x ⊗ₜ (e y ⊗ₜ e z))) ∧
      Nonempty (QuasiAntipode (ofGroupCocycle φ)) := by
  intro φ
  have hc : structureConst b = monomialConst fun x y => F x y := by
    funext x y z
    have h : b x * b y = (F x y : R) • b (x * y) := by
      rw [hb, hb, hb, TwistedGroupAlgebra.of_mul_of, TwistedGroupAlgebra.smul_of]
      simp
    rw [structureConst, h, map_smul, Pi.smul_apply, b.equivFun_self, monomialConst, smul_eq_mul,
      mul_ite, _root_.mul_one, mul_zero]
  rw [hc]
  let e := diagonalReducedEquiv φ fun x y => F x y
  have h := toGroup₀_rel φ (id : G → G)
    (comeasureRel (monomialConst fun x y => F x y) ∪ (diagRel R G ∪ unitRel R 1))
  let T := toGroup id _ h
  refine ⟨inferInstance, e, toGroup_gen id _ h, isAlg_toGroup id _ h, fun a => ?_, fun a => ?_,
    fun _ _ _ => rfl, ⟨groupAntipode φ⟩⟩
  · exact (CoalgHomClass.map_comp_comul_apply T a).symm
  · exact CoalgHomClass.counit_comp_apply T a

end Group

end DualQuasiBialgebra

/-! ### The Cayley–Dickson process -/

namespace TwistedGroupAlgebra

open UnitCochain

/-- **Albuquerque–Majid, Proposition 4.1.** Let `F` be a cochain on a commutative monoid `G`, let
`s : G → Rˣ` with `s(1) = 1`, and let `α` be a unit. The doubled cochain `F̄` on `G × ℤ/2` has the four
values below, and `R_F̄[G × ℤ/2]` is the Cayley–Dickson algebra of `R_F[G]` for `σ(x) = s(x) x` and `α`:
`x ↦ (x, 0)` and `νx ↦ (0, x)` is an isomorphism of `R`-algebras, and it carries `x ↦ s̄(x) x` to the
Cayley–Dickson conjugation. The hypothesis of the paper that `σ` is a strong involution is not needed.

Cited result: arxiv-math-9802116v1#proposition:4.1 -/
theorem exists_cayleyDickson_equiv {G R : Type*} [CommRing R] [CommMonoid G] (F : UnitCochain G R)
    (s : G → Rˣ) (hs : s 1 = 1) (α : Rˣ) :
    ∃ (D : UnitCochain (G × C2) R)
      (e : TwistedGroupAlgebra D ≃+* CayleyDickson (diag F fun x => (s x : R)) (α : R)),
      (∀ x y, D (x, 1) (y, 1) = F x y ∧ D (x, 1) (y, nu) = s x * F x y ∧
        D (x, nu) (y, 1) = F y x ∧ D (x, nu) (y, nu) = α * s x * F y x) ∧
      (∀ x r, e (of D (x, 1) r) = (of F x r, 0) ∧ e (of D (x, nu) r) = (0, of F x r)) ∧
      (∀ (r : R) a, e (r • a) = r • e a) ∧
      ∀ a, e (diag D (fun z => (doubleSign s z : R)) a) = CayleyDickson.conj _ _ (e a) :=
  ⟨F.double s hs α, twistedDoubleEquiv F s hs α, fun _ _ => ⟨double_one_one _ _ _ _ _ _,
    double_one_nu _ _ _ _ _ _, double_nu_one _ _ _ _ _ _, double_nu_nu _ _ _ _ _ _⟩,
    fun x r => ⟨toCayleyDickson_one F s hs α x r, toCayleyDickson_nu F s hs α x r⟩,
    twistedDoubleEquiv_smul F s hs α, twistedDoubleEquiv_diag F s hs α⟩

end TwistedGroupAlgebra

/-! ### The endomorphism algebra of a rigid object -/

namespace CategoryTheory.ExactPairing

open MonObj

/-- **Albuquerque–Majid, Proposition 7.2**, in any monoidal category. If `V` is rigid with dual `V*`,
then `End(V) = V ⊗ V*` is an algebra with the product
`(id ⊗ (ev ⊗ id)) ∘ (id ⊗ Φ⁻¹) ∘ Φ` and the unit `coev`. For every algebra `A` the formulas
`ρ = (▷ ⊗ id) ∘ Φ⁻¹ ∘ (id ⊗ coev)` and `▷ = (id ⊗ ev) ∘ Φ ∘ (ρ ⊗ id)` are inverse bijections between the
actions `▷` of `A` on `V` and the algebra maps `ρ : A ⟶ End(V)`. The formula of the paper on homogeneous
elements is `QuasiMatrix.mul_apply`, and the correspondence there is `QuasiMatrix.equivRep`.

Cited result: arxiv-math-9802116v1#proposition:7.2 -/
theorem exists_endAlgebra {C : Type u} [Category.{w} C] [MonoidalCategory C] (V V' : C)
    [ExactPairing V V'] :
    ∃ M : MonObj (V ⊗ V'),
      M.one = η_ V V' ∧
      M.mul = (α_ V V' (V ⊗ V')).hom ≫ V ◁ (α_ V' V V').inv ≫ V ◁ ε_ V V' ▷ V' ≫ V ◁ (λ_ V').hom ∧
      ∀ (A : C) [MonObj A],
        (∀ a : A ⊗ V ⟶ V, η[A] ▷ V ≫ a = (λ_ V).hom → μ[A] ▷ V ≫ a = (α_ A A V).hom ≫ A ◁ a ≫ a →
          ∃ ρ : A ⟶ V ⊗ V', ρ = (ρ_ A).inv ≫ A ◁ η_ V V' ≫ (α_ A V V').inv ≫ a ▷ V' ∧
            η[A] ≫ ρ = M.one ∧ μ[A] ≫ ρ = (ρ ⊗ₘ ρ) ≫ M.mul ∧
            ρ ▷ V ≫ (α_ V V' V).hom ≫ V ◁ ε_ V V' ≫ (ρ_ V).hom = a) ∧
        ∀ ρ : A ⟶ V ⊗ V', η[A] ≫ ρ = M.one → μ[A] ≫ ρ = (ρ ⊗ₘ ρ) ≫ M.mul →
          ∃ a : A ⊗ V ⟶ V, a = ρ ▷ V ≫ (α_ V V' V).hom ≫ V ◁ ε_ V V' ≫ (ρ_ V).hom ∧
            η[A] ▷ V ≫ a = (λ_ V).hom ∧ μ[A] ▷ V ≫ a = (α_ A A V).hom ≫ A ◁ a ≫ a ∧
            (ρ_ A).inv ≫ A ◁ η_ V V' ≫ (α_ A V V').inv ≫ a ▷ V' = ρ := by
  refine ⟨endMonObj V V', rfl, rfl, fun A _ => ⟨fun a h1 h2 => ?_, fun ρ h1 h2 => ?_⟩⟩
  · let r : Rep A V V' := Act.toRep ⟨a, h1, h2⟩
    exact ⟨r.hom, rfl, r.one_hom, r.mul_hom,
      congrArg Act.act ((actEquivRep (X := V) (Y := V') (A := A)).left_inv ⟨a, h1, h2⟩)⟩
  · let a : Act A V := Rep.toAct (Y := V') ⟨ρ, h1, h2⟩
    exact ⟨a.act, rfl, a.one_act, a.mul_act,
      congrArg Rep.hom ((actEquivRep (X := V) (Y := V') (A := A)).right_inv ⟨ρ, h1, h2⟩)⟩

end CategoryTheory.ExactPairing
