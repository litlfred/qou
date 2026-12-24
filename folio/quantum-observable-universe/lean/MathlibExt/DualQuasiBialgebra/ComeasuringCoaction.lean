import MathlibExt.DualQuasiBialgebra.ComeasuringQuotients
import MathlibExt.DualQuasiBialgebra.ComoduleAlgebra
import MathlibExt.TwistedGroupAlgebra.QuasiMatrix

/-!
# The coaction of the comeasuring dual quasi-bialgebra

Let `A` be a graded quasialgebra with a finite homogeneous basis `eᵢ` and structure constants
`cᵢⱼᵏ`. The map `eᵢ ↦ ∑ₐ eₐ ⊗ tₐᵢ` is a coaction, and it is multiplicative exactly when the `tᵢⱼ`
satisfy the comeasuring relations (Proposition 6.3 and the remark after it). If `e₀ = 1`, then `A` is
a comodule quasialgebra over the reduced quotient (Proposition 6.5).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 6
(arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Corep

variable {R ι A B : Type*} [CommRing R] [Fintype ι] [NonAssocRing A] [Module R A]
  [NonAssocRing B] [Module R B]

/-- The structure constants of an algebra in a basis. -/
noncomputable def structureConst (b : Module.Basis ι R A) (i j k : ι) : R := b.equivFun (b i * b j) k

theorem mul_eq_sum (b : Module.Basis ι R A) (i j : ι) :
    b i * b j = ∑ k, structureConst b i j k • b k := (b.sum_equivFun _).symm

/-- `eᵢ ↦ ∑ₐ eₐ ⊗ sₐᵢ`. -/
noncomputable def corep (b : Module.Basis ι R A) (s : ι × ι → B) : A →ₗ[R] A ⊗[R] B :=
  b.constr R fun i => ∑ a, b a ⊗ₜ s (a, i)

@[simp] theorem corep_basis (b : Module.Basis ι R A) (s : ι × ι → B) (i : ι) :
    corep b s (b i) = ∑ a, b a ⊗ₜ s (a, i) := b.constr_basis R _ i

theorem sum_tmul_inj (b : Module.Basis ι R A) {f g : ι → B}
    (h : ∑ k, b k ⊗ₜ[R] f k = ∑ k, b k ⊗ₜ[R] g k) (k : ι) : f k = g k := by
  have e : ∀ f : ι → B, TensorProduct.lid R B (TensorProduct.map (b.coord k) LinearMap.id
      (∑ k, b k ⊗ₜ[R] f k)) = f k := fun f => by
    rw [map_sum, map_sum, Finset.sum_eq_single k]
    · simp
    · intro j _ hj
      simp [Finsupp.single_eq_of_ne hj.symm]
    · exact fun h => absurd (Finset.mem_univ k) h
  rw [← e f, h, e g]

variable [SMulCommClass R A A] [IsScalarTower R A A] [SMulCommClass R B B] [IsScalarTower R B B]

/-- The comeasuring relations are the least relations that make `eᵢ ↦ ∑ₐ eₐ ⊗ sₐᵢ` multiplicative. -/
theorem corep_mul_iff (b : Module.Basis ι R A) (s : ι × ι → B) :
    (∀ x y, corep b s (x * y) = corep b s x * corep b s y) ↔
      ∀ i j k, ∑ a, structureConst b i j a • s (k, a) =
        ∑ a, ∑ a', structureConst b a a' k • (s (a, i) * s (a', j)) := by
  have h1 : ∀ i j, corep b s (b i * b j) =
      ∑ k, b k ⊗ₜ[R] ∑ a, structureConst b i j a • s (k, a) := fun i j => by
    rw [mul_eq_sum, map_sum]
    simp only [map_smul, corep_basis, Finset.smul_sum, TensorProduct.tmul_sum,
      TensorProduct.tmul_smul]
    exact Finset.sum_comm
  have h2 : ∀ i j, corep b s (b i) * corep b s (b j) =
      ∑ k, b k ⊗ₜ[R] ∑ a, ∑ a', structureConst b a a' k • (s (a, i) * s (a', j)) := fun i j => by
    simp only [corep_basis, Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul, mul_eq_sum b,
      TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul]
    rw [Finset.sum_comm]
    refine (Finset.sum_congr rfl fun a _ => Finset.sum_comm).trans ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_comm
  constructor
  · intro h i j k
    exact sum_tmul_inj b ((h1 i j).symm.trans ((h _ _).trans (h2 i j))) k
  · intro h
    have e : corep b s ∘ₗ LinearMap.mul' R A = LinearMap.mul' R (A ⊗[R] B) ∘ₗ
        TensorProduct.map (corep b s) (corep b s) := by
      refine (b.tensorProduct b).ext fun p => ?_
      rw [Module.Basis.tensorProduct_apply]
      change corep b s (b p.1 * b p.2) = corep b s (b p.1) * corep b s (b p.2)
      rw [h1, h2]
      simp only [h]
    exact fun x y => LinearMap.congr_fun e (x ⊗ₜ y)

end Corep

section Coaction

variable {R ι A : Type*} [CommRing R] [Fintype ι] [DecidableEq ι] [NonAssocRing A] [Module R A]
  (b : Module.Basis ι R A) (F : Set (Free R (ι × ι))) [Presented.Coideal F]

/-- The coaction `eᵢ ↦ ∑ₐ eₐ ⊗ tₐᵢ`. -/
noncomputable def comeasuringCoaction : Coaction R (Presented F) A where
  ρ := corep b (Presented.gen F)
  coassoc v := by
    refine LinearMap.congr_fun (f := (TensorProduct.assoc R A _ _).toLinearMap ∘ₗ
      TensorProduct.map (corep b (Presented.gen F)) LinearMap.id ∘ₗ corep b (Presented.gen F))
      (g := TensorProduct.map LinearMap.id comul ∘ₗ corep b (Presented.gen F))
      (b.ext fun i => ?_) v
    simp only [LinearMap.comp_apply, corep_basis, map_sum, TensorProduct.map_tmul, LinearMap.id_apply,
      Presented.comul_gen, TensorProduct.sum_tmul, TensorProduct.tmul_sum, LinearEquiv.coe_coe,
      TensorProduct.assoc_tmul]
    exact Finset.sum_comm
  rid_counit v := by
    refine LinearMap.congr_fun (f := (TensorProduct.rid R A).toLinearMap ∘ₗ
      TensorProduct.map LinearMap.id counit ∘ₗ corep b (Presented.gen F)) (g := LinearMap.id)
      (b.ext fun i => ?_) v
    simp [Presented.counit_gen]

/-- **Albuquerque–Majid, Proposition 6.3**: the coaction is an algebra map.

Cited result: arxiv-math-9802116v1#proposition:6.3 -/
theorem comeasuringCoaction_mul [SMulCommClass R A A] [IsScalarTower R A A]
    (h : comeasureRel (structureConst b) ⊆ F) (x y : A) :
    (comeasuringCoaction b F).ρ (x * y) =
      (comeasuringCoaction b F).ρ x * (comeasuringCoaction b F).ρ y :=
  (corep_mul_iff b _).2 (comeasure_relation h) x y

/-- The coaction preserves the unit once `t₀₀ = 1` and `tᵢ₀ = 0`. -/
theorem comeasuringCoaction_one {o : ι} (ho : b o = 1) (h : unitRel R o ⊆ F) :
    (comeasuringCoaction b F).ρ 1 = 1 ⊗ₜ 1 := by
  rw [← ho]
  refine (corep_basis b _ o).trans ?_
  rw [Finset.sum_eq_single o (fun a _ ha => by rw [unit_relation_left h ha, TensorProduct.tmul_zero])
    (fun h => absurd (Finset.mem_univ o) h), unit_relation h]

end Coaction

/-- The coaction of the monoid algebra `R[G]` given by degrees in a basis. -/
noncomputable def degreeCoaction {R ι A G : Type*} [CommRing R] [AddCommGroup A] [Module R A]
    [Monoid G] (b : Module.Basis ι R A) (deg : ι → G) : Coaction R (MonoidAlgebra R G) A where
  ρ := b.constr R fun i => b i ⊗ₜ δ R (deg i)
  coassoc v := by
    refine LinearMap.congr_fun (f := (TensorProduct.assoc R A _ _).toLinearMap ∘ₗ
      TensorProduct.map (b.constr R fun i => b i ⊗ₜ[R] δ R (deg i)) LinearMap.id ∘ₗ
        b.constr R fun i => b i ⊗ₜ[R] δ R (deg i))
      (g := TensorProduct.map LinearMap.id comul ∘ₗ b.constr R fun i => b i ⊗ₜ[R] δ R (deg i))
      (b.ext fun i => ?_) v
    simp only [LinearMap.comp_apply, Module.Basis.constr_basis, TensorProduct.map_tmul,
      LinearMap.id_apply, (groupLike_δ (R := R) (deg i)).1, LinearEquiv.coe_coe,
      TensorProduct.assoc_tmul]
  rid_counit v := by
    refine LinearMap.congr_fun (f := (TensorProduct.rid R A).toLinearMap ∘ₗ
      TensorProduct.map LinearMap.id counit ∘ₗ b.constr R fun i => b i ⊗ₜ[R] δ R (deg i))
      (g := LinearMap.id) (b.ext fun i => ?_) v
    simp only [LinearMap.comp_apply, Module.Basis.constr_basis, TensorProduct.map_tmul,
      LinearMap.id_apply, (groupLike_δ (R := R) (deg i)).2, LinearEquiv.coe_coe,
      TensorProduct.rid_tmul, one_smul]

section Quasi

variable {R ι A G : Type*} [CommRing R] [Fintype ι] [DecidableEq ι] [NonAssocRing A] [Module R A]
  [Monoid G] {φ : UnitCocycle₃ G R} {𝒜 : G → Submodule R A} {deg : ι → G}

omit [DecidableEq ι] in
/-- The structure constants in a homogeneous basis vanish unless the degrees match. -/
theorem structureConst_eq_zero [DecidableEq G] (h𝒜 : IsGradedQuasialgebra φ 𝒜)
    (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) :
    Fact (∀ i j k, deg i * deg j ≠ deg k → structureConst b i j k = 0) :=
  ⟨fun i j _ h => h𝒜.coord_eq_zero b hb (h𝒜.mul_mem (hb i) (hb j)) h.symm⟩

theorem covariant_toGroup (b : Module.Basis ι R A) (F : Set (Free R (ι × ι))) [Presented.Coideal F]
    (hF : ∀ x ∈ F, toGroup₀ R deg x = 0) :
    (comeasuringCoaction b F).Covariant (degreeCoaction b deg) LinearMap.id (toGroup deg F hF) := by
  refine LinearMap.congr_fun (f := (degreeCoaction b deg).ρ) (g := TensorProduct.map LinearMap.id
    (toGroup deg F hF).toLinearMap ∘ₗ corep b (Presented.gen F)) (b.ext fun i => ?_)
  refine (b.constr_basis R _ i).trans ?_
  rw [LinearMap.comp_apply, corep_basis, map_sum, Finset.sum_eq_single i]
  · exact congrArg (b i ⊗ₜ[R] ·) ((toGroup_gen deg F hF i i).trans (if_pos rfl)).symm
  · intro a _ ha
    refine (congrArg (b a ⊗ₜ[R] ·) ((toGroup_gen deg F hF a i).trans (if_neg ha))).trans ?_
    exact TensorProduct.tmul_zero _ _
  · exact fun h => absurd (Finset.mem_univ i) h

/-- `φ(a₁, b₁, c₁)` acts on basis elements by the scalar `φ(|a|, |b|, |c|)`. -/
theorem act_φ_basis (b : Module.Basis ι R A) (F : Set (Free R (ι × ι))) [Presented.Coideal F]
    (hF : ∀ x ∈ F, toGroup₀ R deg x = 0) (u : Functional R (MonoidAlgebra R G ⊗[R]
      (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G))) (i j k : ι) :
    ((comeasuringCoaction b F).tensor ((comeasuringCoaction b F).tensor
      (comeasuringCoaction b F))).act (pull (cube (toGroup deg F hF)) u) (b i ⊗ₜ (b j ⊗ₜ b k)) =
      u (δ R (deg i) ⊗ₜ (δ R (deg j) ⊗ₜ δ R (deg k))) • (b i ⊗ₜ (b j ⊗ₜ b k)) := by
  have h := covariant_toGroup b F hF
  have h1 := (h.tensor (h.tensor h)).map_act u (b i ⊗ₜ (b j ⊗ₜ b k))
  rw [TensorProduct.map_id, TensorProduct.map_id, LinearMap.id_apply, LinearMap.id_apply] at h1
  refine h1.trans ?_
  have hi : ∀ i, (degreeCoaction b deg).ρ (b i) = b i ⊗ₜ δ R (deg i) := fun i => b.constr_basis R _ i
  rw [Coaction.act_apply, Coaction.tensor_ρ_tmul, Coaction.tensor_ρ_tmul, hi, hi, hi]
  rfl

/-- **Albuquerque–Majid, Proposition 6.5**: an algebra with a homogeneous basis that contains the unit
is a comodule quasialgebra over the reduced comeasuring dual quasi-bialgebra.

Cited result: arxiv-math-9802116v1#proposition:6.5 -/
noncomputable def comeasuringComodule [SMulCommClass R A A] [IsScalarTower R A A]
    (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) {o : ι}
    (ho : b o = 1) (E : Set (Free R (ι × ι))) [Admissible φ deg E]
    (hc : comeasureRel (structureConst b) ⊆ E) (hu : unitRel R o ⊆ E) :
    ComoduleQuasialgebra (quasiPresented φ deg E) A where
  coaction := comeasuringCoaction b (assocRel φ deg ∪ E)
  mul := LinearMap.mul' R A
  one := 1
  one_mul := _root_.one_mul
  mul_one := _root_.mul_one
  quasi_assoc x y z := by
    let ρ := comeasuringCoaction b (assocRel φ deg ∪ E)
    let Φ := (ρ.tensor (ρ.tensor ρ)).act (quasiPresented φ deg E).φ.1
    refine LinearMap.congr_fun (f := LinearMap.mul' R A ∘ₗ TensorProduct.map (LinearMap.mul' R A)
        LinearMap.id ∘ₗ (TensorProduct.assoc R A A A).symm.toLinearMap)
      (g := LinearMap.mul' R A ∘ₗ TensorProduct.map LinearMap.id (LinearMap.mul' R A) ∘ₗ Φ)
      ((b.tensorProduct (b.tensorProduct b)).ext fun p => ?_) (x ⊗ₜ (y ⊗ₜ z))
    obtain ⟨i, j, k⟩ := p
    rw [Module.Basis.tensorProduct_apply, Module.Basis.tensorProduct_apply]
    have h1 : Φ (b i ⊗ₜ (b j ⊗ₜ b k)) = (φ (deg i) (deg j) (deg k) : R) • (b i ⊗ₜ (b j ⊗ₜ b k)) :=
      (act_φ_basis b _ (toGroup₀_rel φ deg E) (units₃ φ).1 i j k).trans (by rw [units₃_δ])
    change b i * b j * b k = _
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, map_smul, map_smul, h𝒜.assoc (hb i) (hb j)
      (hb k)]
    rfl
  coaction_mul t := by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y =>
      refine (comeasuringCoaction_mul b _ (hc.trans Set.subset_union_right) x y).trans ?_
      rw [Coaction.tensor_ρ_tmul]
      generalize (comeasuringCoaction b (assocRel φ deg ∪ E)).ρ x = s
      generalize (comeasuringCoaction b (assocRel φ deg ∪ E)).ρ y = t
      induction s with
      | zero => simp
      | add s s' h h' => simp only [add_mul, TensorProduct.add_tmul, map_add, h, h']
      | tmul a c =>
        induction t with
        | zero => simp
        | add s s' h h' => simp only [mul_add, TensorProduct.tmul_add, map_add, h, h']
        | tmul a' c' => exact Algebra.TensorProduct.tmul_mul_tmul a a' c c'
  coaction_one := comeasuringCoaction_one b _ ho (hu.trans Set.subset_union_right)

end Quasi

/-! ### The monoid algebra as the diagonal reduced quotient -/

section Diagonal

variable {R G : Type*} [CommRing R] [Monoid G] [Fintype G] [DecidableEq G] (φ : UnitCocycle₃ G R)
  (u : G → G → Rˣ)

/-- The structure constants of `x · y = u(x, y) xy`. -/
def monomialConst (x y z : G) : R := if x * y = z then (u x y : R) else 0

instance : Fact (∀ x y z : G, id x * id y ≠ id z → monomialConst u x y z = 0) :=
  ⟨fun _ _ _ h => if_neg h⟩

instance : Fact (id (1 : G) = 1) := ⟨rfl⟩

variable {u} {E : Set (Free R (G × G))} [Admissible φ id E]

omit [Admissible φ id E] in
theorem monomial_gen_mul (hc : comeasureRel (monomialConst u) ⊆ assocRel φ id ∪ E)
    (hd : ∀ x y : G, x ≠ y → Presented.gen (assocRel φ id ∪ E) (x, y) = 0) (x y : G) :
    Presented.gen (assocRel φ id ∪ E) (x * y, x * y) =
      Presented.gen (assocRel φ id ∪ E) (x, x) * Presented.gen (assocRel φ id ∪ E) (y, y) := by
  have h1 := comeasure_relation hc x y (x * y)
  rw [Finset.sum_eq_single (x * y) (fun a _ ha => by rw [hd _ _ (Ne.symm ha), smul_zero])
      (fun h => absurd (Finset.mem_univ _) h),
    Finset.sum_eq_single x (fun a _ ha => Finset.sum_eq_zero fun b _ => by
      rw [hd _ _ ha, zero_mul, smul_zero]) (fun h => absurd (Finset.mem_univ _) h),
    Finset.sum_eq_single y (fun b _ hb => by rw [hd _ _ hb, mul_zero, smul_zero])
      (fun h => absurd (Finset.mem_univ _) h), monomialConst, if_pos rfl] at h1
  exact ((u x y).isUnit.smul_left_cancel).1 h1

/-- **Albuquerque–Majid, the corollary after Proposition 6.5**, for a finite monoid `G` and any product
`x · y = u(x, y) xy` with `u(x, y)` invertible: if the comeasuring relations and `t₁₁ = 1` hold and the
off-diagonal generators vanish, then `tₓₓ ↦ x` is an isomorphism onto `R[G]`.

Cited result: arxiv-math-9802116v1#corollary:6.6 -/
noncomputable def diagonalEquiv (hc : comeasureRel (monomialConst u) ⊆ assocRel φ id ∪ E)
    (hu : unitRel R (1 : G) ⊆ assocRel φ id ∪ E)
    (hd : ∀ x y : G, x ≠ y → Presented.gen (assocRel φ id ∪ E) (x, y) = 0) :
    QuasiPresented φ id E ≃ₗ[R] MonoidAlgebra R G :=
  let g : MonoidAlgebra R G →ₗ[R] QuasiPresented φ id E :=
    Finsupp.linearCombination R fun x => Presented.gen (assocRel φ id ∪ E) (x, x)
  have hg : ∀ x, g (δ R x) = Presented.gen (assocRel φ id ∪ E) (x, x) := fun x =>
    linearCombination_δ _ x
  have hg' : IsAlg g := ⟨(hg 1).trans (unit_relation hu), fun a b => by
    refine LinearMap.congr_fun (f := g ∘ₗ LinearMap.mul' R (MonoidAlgebra R G))
      (g := LinearMap.mul' R (QuasiPresented φ id E) ∘ₗ TensorProduct.map g g)
      (δ_ext_right fun x => δ_ext fun y => ?_) (a ⊗ₜ b)
    change g (groupMul R G (δ R x ⊗ₜ δ R y)) = g (δ R x) * g (δ R y)
    rw [groupMul_δ, hg, hg, hg, monomial_gen_mul φ hc hd]⟩
  let f := (toGroup id _ (toGroup₀_rel φ (id : G → G) E)).toLinearMap
  LinearEquiv.ofLinear f g
    (δ_ext fun x => by
      rw [LinearMap.comp_apply, hg]
      exact (toGroup_gen _ _ _ x x).trans (if_pos rfl))
    (Presented.alg_ext (hg'.comp (isAlg_toGroup id _ (toGroup₀_rel φ (id : G → G) E))) IsAlg.id
      fun p => by
        obtain ⟨x, y⟩ := p
        change g (toGroup id _ _ (Presented.gen _ (x, y))) = Presented.gen _ (x, y)
        rw [toGroup_gen]
        split_ifs with h
        · subst h; exact hg x
        · rw [map_zero, hd x y h])

/-- The isomorphism with `R[G]` is the map of coalgebras and of algebras that is given by degrees. -/
theorem diagonalEquiv_apply (hc : comeasureRel (monomialConst u) ⊆ assocRel φ id ∪ E)
    (hu : unitRel R (1 : G) ⊆ assocRel φ id ∪ E)
    (hd : ∀ x y : G, x ≠ y → Presented.gen (assocRel φ id ∪ E) (x, y) = 0)
    (a : QuasiPresented φ id E) :
    diagonalEquiv φ hc hu hd a = toGroup id _ (toGroup₀_rel φ (id : G → G) E) a := rfl

/-- The 3-cocycle of the quotient is that of `(R[G], φ)`. -/
theorem quasiPresented_φ : (quasiPresented φ id E).φ =
    pullUnits (cube (toGroup id _ (toGroup₀_rel φ (id : G → G) E))) (ofGroupCocycle φ).φ := rfl

/-- The diagonal reduced quotient for the product `x · y = u(x, y) xy` is `(R[G], φ)`. -/
noncomputable def diagonalReducedEquiv (φ : UnitCocycle₃ G R) (u : G → G → Rˣ) :
    QuasiPresented φ id (comeasureRel (monomialConst u) ∪ (diagRel R G ∪ unitRel R 1)) ≃ₗ[R]
      MonoidAlgebra R G :=
  diagonalEquiv φ (u := u) (Set.subset_union_left.trans Set.subset_union_right)
    ((Set.subset_union_right.trans Set.subset_union_right).trans Set.subset_union_right)
    fun _ _ h => diag_relation
      ((Set.subset_union_left.trans Set.subset_union_right).trans Set.subset_union_right) h

/-- If `G` has at most two elements, then the reduced quotient is already diagonal, and it is
`(R[G], φ)`. For the group with two elements and `u(ν, ν) = -1` this is the statement for `k[i]` in
Example 6.7. -/
noncomputable def reducedEquivOfTwo (φ : UnitCocycle₃ G R) (u : G → G → Rˣ)
    (h2 : ∀ x y : G, x ≠ y → x = 1 ∨ y = 1) :
    QuasiPresented φ id (comeasureRel (monomialConst u) ∪ unitRel R 1) ≃ₗ[R] MonoidAlgebra R G :=
  diagonalEquiv φ (u := u) (Set.subset_union_left.trans Set.subset_union_right)
    (Set.subset_union_right.trans Set.subset_union_right) fun x y h => by
      have hu : unitRel R (1 : G) ⊆
          assocRel φ id ∪ (comeasureRel (monomialConst u) ∪ unitRel R 1) :=
        Set.subset_union_right.trans Set.subset_union_right
      rcases h2 x y h with rfl | rfl
      · exact unit_relation_right hu h.symm
      · exact unit_relation_left hu h

end Diagonal

section Associative

variable {R ι G B : Type*} [CommRing R] [Monoid G] [Ring B] [Algebra R B] (φ : UnitCocycle₃ G R)
  (deg : ι → G) (F : Set (Free R (ι × ι)))

/-- An algebra map to an associative algebra kills `(φ(|a|', |b|', |c|') - φ(|a|, |b|, |c|)) a b c`. So
a quotient that is associative, such as a coordinate ring, only sees the words for which the two
values of `φ` agree. -/
theorem associative_quotient (hq : WordsQuasiAssoc φ deg F) {f : Presented F →ₗ[R] B} (hf : IsAlg f)
    (a b c : Word (ι × ι)) :
    ((φ (rDeg deg a) (rDeg deg b) (rDeg deg c) : R) - φ (lDeg deg a) (lDeg deg b) (lDeg deg c)) •
      (f (Presented.word F a) * f (Presented.word F b) * f (Presented.word F c)) = 0 := by
  have h := congrArg f (hq a b c)
  rw [map_smul, map_smul, hf.map_mul, hf.map_mul, hf.map_mul, hf.map_mul, ← mul_assoc] at h
  rw [sub_smul, sub_eq_zero]
  exact h.symm

end Associative

end DualQuasiBialgebra
