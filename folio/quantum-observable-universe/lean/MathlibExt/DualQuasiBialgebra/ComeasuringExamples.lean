import MathlibExt.DualQuasiBialgebra.ComeasuringCoaction
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Polynomial.Basis

/-!
# Comeasuring bialgebras of quadratic algebras and of the quaternions

* `quadratic_relations`: the eight relations of the comeasuring algebra of `R[e]`, `e² = α`
  (Example 6.7 for `α = -1`, and the group algebra of `ℤ/2` for `α = 1`).
* `trig_relations`: its quotient with matrix `(c, αs; s, c)` has the relations `c² + αs² = c`,
  `cs + sc = s`; for `α = -1` this is the trigonometric bialgebra.
* `Trig.existsUnique_lift`: if `α = ε²` and `2`, `ε` are units, the quotient is the free algebra on
  two idempotents `c ± εs`; `Trig.linearIndependent_alt`: it has infinite rank.
* `quaternion_relations`: the relations for the quaternions in terms of dot and cross products
  (Proposition 6.8).
* `quaternion_anticomm`: with a quasi-bicharacter that is `-1` on distinct nontrivial degrees, entries
  of one column anticommute, so the quasi-commutative quotient is not the commutative one. The printed
  Proposition 6.8 says that the generators commute there; `exists_rotation` shows that the commutative
  quotient does not satisfy the relation `2 t₂₁ t₃₁ = 0` that holds in the quasi-commutative one.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 6
(arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-! ### Quadratic algebras -/

section Quadratic

variable {R : Type*} [CommRing R]

/-- The structure constants of the algebra with basis `1`, `e` and `e² = α`. -/
def quadraticConst (α : R) (i j k : Fin 2) : R :=
  if i + j = k then (if i = 1 ∧ j = 1 then α else 1) else 0

/-- **Example 6.7**: the relations of the comeasuring algebra of `R[e]`, `e² = α`, for the matrix
`(a, b; c, d)`. The paper has `α = -1`. -/
theorem quadratic_relations {B : Type*} [NonAssocRing B] [Module R B] (α : R) (s : Fin 2 × Fin 2 → B) :
    (∀ i j k, ∑ a, quadraticConst α i j a • s (k, a) =
        ∑ a, ∑ b, quadraticConst α a b k • (s (a, i) * s (b, j))) ↔
      let a := s (0, 0); let b := s (0, 1); let c := s (1, 0); let d := s (1, 1)
      a = a * a + α • (c * c) ∧ α • a = b * b + α • (d * d) ∧ c = a * c + c * a ∧
        α • c = b * d + d * b ∧ b = a * b + α • (c * d) ∧ b = b * a + α • (d * c) ∧
          d = a * d + c * b ∧ d = b * c + d * a := by
  simp only [Fin.forall_fin_two, Fin.sum_univ_two, quadraticConst]
  simp
  tauto

/-- The relations `t₀₀ = t₁₁`, `t₀₁ = α t₁₀`. -/
def trigRel (α : R) : Set (Free R (Fin 2 × Fin 2)) :=
  {δ R (Word.gen (0, 0)) - δ R (Word.gen (1, 1)),
    δ R (Word.gen (0, 1)) - α • δ R (Word.gen (1, 0))}

theorem trig_relation {α : R} {F : Set (Free R (Fin 2 × Fin 2))} (h : trigRel α ⊆ F) :
    Presented.gen F (0, 0) = Presented.gen F (1, 1) ∧
      Presented.gen F (0, 1) = α • Presented.gen F (1, 0) := by
  have h1 := Presented.relation (h (Or.inl rfl))
  have h2 := Presented.relation (h (Or.inr rfl))
  rw [map_sub, sub_eq_zero] at h1 h2
  exact ⟨h1, h2.trans (map_smul _ _ _)⟩

/-- **Example 6.7**: for the matrix `(c, αs; s, c)` the eight relations reduce to two. -/
theorem trig_relations {B : Type*} [NonAssocRing B] [Module R B] [SMulCommClass R B B]
    [IsScalarTower R B B] (α : R) (s : Fin 2 × Fin 2 → B) (h0 : s (0, 0) = s (1, 1))
    (h1 : s (0, 1) = α • s (1, 0)) :
    (∀ i j k, ∑ a, quadraticConst α i j a • s (k, a) =
        ∑ a, ∑ b, quadraticConst α a b k • (s (a, i) * s (b, j))) ↔
      s (1, 1) * s (1, 1) + α • (s (1, 0) * s (1, 0)) = s (1, 1) ∧
        s (1, 1) * s (1, 0) + s (1, 0) * s (1, 1) = s (1, 0) := by
  rw [quadratic_relations]
  simp only [h0, h1, smul_mul_assoc, mul_smul_comm, ← smul_add]
  constructor
  · rintro ⟨h, -, h', -⟩
    exact ⟨h.symm, h'.symm⟩
  · rintro ⟨h, h'⟩
    refine ⟨h.symm, ?_, h'.symm, ?_, ?_, ?_, h.symm, ?_⟩
    · rw [add_comm, h]
    · rw [add_comm, h']
    · rw [h']
    · rw [add_comm, h']
    · rw [add_comm, h]

/-- The trivial 3-cocycle on the trivial monoid. -/
def trivialCocycle (R : Type*) [CommRing R] : UnitCocycle₃ Unit R := .ofCochain
  { toFun := fun _ _ => 1, one_left' := fun _ => rfl, one_right' := fun _ => rfl }

/-- The degree in the trivial monoid. -/
def noDeg {ι : Type*} (_ : ι) : Unit := 1

instance {ι : Type*} (c : ι → ι → ι → R) :
    Fact (∀ i j k, noDeg i * noDeg j ≠ noDeg k → c i j k = 0) := ⟨fun _ _ _ h => absurd rfl h⟩

instance (α : R) : Admissible (trivialCocycle R) noDeg (trigRel α) where
  comul F _ hE x hx := by
    have hg : ∀ i j, Presented.comul₀ F (δ R (Word.gen (i, j))) =
        ∑ a, Presented.gen F (i, a) ⊗ₜ Presented.gen F (a, j) := fun i j => freeLift_δ _ _
    obtain ⟨h0, h1⟩ := trig_relation hE
    rcases hx with rfl | rfl
    · rw [map_sub, hg, hg, sub_eq_zero, Fin.sum_univ_two, Fin.sum_univ_two, h0, h1,
        TensorProduct.smul_tmul, add_comm]
    · rw [map_sub, map_smul, hg, hg, sub_eq_zero, Fin.sum_univ_two, Fin.sum_univ_two, h0, h1,
        TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', ← smul_add, add_comm]
  toGroup x hx := by
    have hg : ∀ i j, toGroup₀ R (noDeg (ι := Fin 2)) (δ R (Word.gen (i, j))) =
        if i = j then δ R (noDeg i) else 0 := fun i j => freeLift_δ _ _
    rcases hx with rfl | rfl
    · rw [map_sub, hg, hg, if_pos rfl, if_pos rfl]
      exact sub_self _
    · rw [map_sub, map_smul, hg, hg, if_neg (by decide), if_neg (by decide), smul_zero, sub_zero]

/-- The relations of the trigonometric bialgebra. -/
abbrev trigE (α : R) : Set (Free R (Fin 2 × Fin 2)) := comeasureRel (quadraticConst α) ∪ trigRel α

/-- The trigonometric bialgebra: the quotient of the comeasuring bialgebra of `R[e]`, `e² = α`, by
`t₀₀ = t₁₁`, `t₀₁ = α t₁₀`. -/
abbrev Trig (α : R) := QuasiPresented (trivialCocycle R) noDeg (trigE α)

namespace Trig

variable (α : R)

/-- `c`. -/
noncomputable def cos : Trig α := Presented.gen _ (1, 1)
/-- `s`. -/
noncomputable def sin : Trig α := Presented.gen _ (1, 0)

theorem rel : Presented.gen (assocRel (trivialCocycle R) noDeg ∪ trigE α) (0, 0) = cos α ∧
    Presented.gen (assocRel (trivialCocycle R) noDeg ∪ trigE α) (0, 1) = α • sin α :=
  trig_relation (Set.subset_union_right.trans Set.subset_union_right)

/-- The trigonometric bialgebra is associative. -/
theorem mul_assoc' (x y z : Trig α) : x * y * z = x * (y * z) := by
  let F := assocRel (trivialCocycle R) (noDeg (ι := Fin 2)) ∪ trigE α
  have e' : LinearMap.mul' R (Presented F) ∘ₗ TensorProduct.map (LinearMap.mul' R (Presented F))
      LinearMap.id ∘ₗ (TensorProduct.assoc R _ _ _).symm.toLinearMap =
      LinearMap.mul' R (Presented F) ∘ₗ TensorProduct.map LinearMap.id
        (LinearMap.mul' R (Presented F)) :=
    Presented.ext_right F fun a => Presented.ext_right F fun b => Presented.linear_ext fun d => by
      have h := wordsQuasiAssoc (trivialCocycle R) noDeg (trigE α) a b d
      exact ((trivialCocycle R _ _ _).isUnit.smul_left_cancel).1 h
  exact LinearMap.congr_fun e' (x ⊗ₜ (y ⊗ₜ z))

/-- `c² + αs² = c` and `cs + sc = s`. -/
theorem cos_sin : cos α * cos α + α • (sin α * sin α) = cos α ∧
    cos α * sin α + sin α * cos α = sin α :=
  (trig_relations α _ (rel α).1 (rel α).2).1
    (comeasure_relation (Set.subset_union_left.trans Set.subset_union_right))

/-- `Δc = c ⊗ c + αs ⊗ s`: the addition rule of the cosine for `α = -1`. -/
theorem comul_cos : comul (R := R) (cos α) = cos α ⊗ₜ cos α + α • (sin α ⊗ₜ[R] sin α) := by
  refine (Presented.comul_gen _ _ _).trans ?_
  rw [Fin.sum_univ_two, (rel α).2, TensorProduct.tmul_smul, add_comm]
  rfl

/-- `Δs = s ⊗ c + c ⊗ s`: the addition rule of the sine. -/
theorem comul_sin : comul (R := R) (sin α) = sin α ⊗ₜ cos α + cos α ⊗ₜ sin α := by
  refine (Presented.comul_gen _ _ _).trans ?_
  rw [Fin.sum_univ_two, (rel α).1]
  rfl

theorem counit_cos : counit (R := R) (cos α) = 1 := (Presented.counit_gen _ _ _).trans (if_pos rfl)
theorem counit_sin : counit (R := R) (sin α) = 0 :=
  (Presented.counit_gen _ _ _).trans (if_neg (by decide))

variable (ε : R)

/-- `g = c + εs`; the other idempotent is given by `-ε`. -/
noncomputable def idem : Trig α := cos α + ε • sin α

/-- `c + εs` is idempotent when `ε² = α`. -/
theorem idem_mul_idem (h : ε * ε = α) : idem α ε * idem α ε = idem α ε := by
  obtain ⟨h1, h2⟩ := cos_sin α
  calc _ = (cos α * cos α + (ε * ε) • (sin α * sin α)) +
        ε • (cos α * sin α + sin α * cos α) := by
        simp only [idem, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
        abel
    _ = _ := by rw [h, h1, h2, idem]

/-- `c + εs` is group-like when `ε² = α`. -/
theorem groupLike_idem (h : ε * ε = α) : GroupLike R (idem α ε) := by
  constructor
  · rw [idem, map_add, map_smul, comul_cos, comul_sin, ← h]
    simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.tmul_smul,
      ← TensorProduct.smul_tmul', smul_smul, smul_add]
    abel
  · rw [idem, map_add, map_smul, counit_cos, counit_sin, smul_zero, add_zero]

/-- If `α = ε²` and `2`, `ε` are units, the trigonometric bialgebra is the free algebra on two
idempotents: idempotents `p`, `q` of an associative algebra are the images of `c + εs`, `c - εs` under
exactly one algebra map. -/
theorem existsUnique_lift {B : Type*} [Ring B] [Algebra R B] (h : ε * ε = α) (h2 : IsUnit (2 : R))
    (hε : IsUnit ε) (p q : B) (hp : p * p = p) (hq : q * q = q) :
    ∃! f : Trig α →ₗ[R] B, IsAlg f ∧ f (idem α ε) = p ∧ f (idem α (-ε)) = q := by
  obtain ⟨t, ht⟩ := h2.exists_left_inv
  obtain ⟨η, hη⟩ := hε.exists_left_inv
  let C : B := t • (p + q)
  let S : B := (t * η) • (p - q)
  let s : Fin 2 × Fin 2 → B := fun x =>
    if x.1 = x.2 then C else if x.1 = 1 then S else α • S
  have hCS : C * C + α • (S * S) = C ∧ C * S + S * C = S := by
    have e1 : α * (t * η * (t * η)) = t * t := by
      calc _ = (η * ε) * (η * ε) * (t * t) := by rw [← h]; ring
        _ = _ := by rw [hη]; ring
    constructor
    · calc C * C + α • (S * S) = (t * t) • ((p + q) * (p + q) + (p - q) * (p - q)) := by
            rw [smul_mul_smul_comm, smul_mul_smul_comm, smul_smul, e1, ← smul_add]
        _ = (t * t) • ((2 : R) • (p + q)) := by
            congr 1
            simp only [add_mul, mul_add, sub_mul, mul_sub, hp, hq, two_smul]
            abel
        _ = C := by rw [smul_smul, mul_assoc, ht, _root_.mul_one]
    · calc C * S + S * C = (t * (t * η)) • ((p + q) * (p - q) + (p - q) * (p + q)) := by
            rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm (t * η) t, ← smul_add]
        _ = (t * (t * η)) • ((2 : R) • (p - q)) := by
            congr 1
            simp only [add_mul, mul_add, sub_mul, mul_sub, hp, hq, two_smul]
            abel
        _ = S := by
            rw [smul_smul]
            congr 1
            calc t * (t * η) * 2 = (t * 2) * (t * η) := by ring
              _ = _ := by rw [ht, _root_.one_mul]
  have hs := (trig_relations α s rfl rfl).2 hCS
  let f₀ : Free R (Fin 2 × Fin 2) →ₗ[R] B := freeLift s
  have hf₀ : IsAlg f₀ := isAlg_freeLift _
  have hg : ∀ x, f₀ (δ R (Word.gen x)) = s x := fun x => freeLift_δ _ _
  have hrel : ∀ x ∈ assocRel (trivialCocycle R) noDeg ∪ trigE α, f₀ x = 0 := by
    rintro x (⟨a, b, d, rfl⟩ | ⟨i, j, k, rfl⟩ | rfl | rfl)
    · have e : f₀ (δ R a * δ R b * δ R d) = f₀ (δ R a * (δ R b * δ R d)) := by
        rw [hf₀.map_mul, hf₀.map_mul, hf₀.map_mul, hf₀.map_mul, mul_assoc]
      rw [map_sub, sub_eq_zero]
      exact (f₀.map_smul _ _).trans ((congrArg _ e).trans (f₀.map_smul _ _).symm)
    · rw [map_sub, sub_eq_zero]
      simp only [map_sum, map_smul, hf₀.map_mul, hg]
      exact hs i j k
    · rw [map_sub, hg, hg]
      exact sub_self _
    · rw [map_sub, map_smul, hg, hg]
      exact sub_self _
  have hsum : ∀ e : R, C + e • S = (t * (1 + e * η)) • p + (t * (1 - e * η)) • q := fun e => by
    simp only [C, S, smul_add, smul_sub, smul_smul]
    rw [show t * (1 + e * η) = t + e * (t * η) by ring,
      show t * (1 - e * η) = t - e * (t * η) by ring, add_smul, sub_smul]
    abel
  let f := Presented.desc f₀ hf₀ hrel
  have hc : f (cos α) = C := hg (1, 1)
  have hs' : f (sin α) = S := hg (1, 0)
  refine ⟨f, ⟨Presented.isAlg_desc _ _ _, ?_, ?_⟩, fun f' hf' => ?_⟩
  · rw [idem, map_add, map_smul, hc, hs', hsum, mul_comm ε, hη, one_add_one_eq_two, ht, sub_self,
      mul_zero, one_smul, zero_smul, add_zero]
  · rw [idem, map_add, map_smul, hc, hs', hsum, neg_mul, mul_comm ε, hη, sub_neg_eq_add,
      one_add_one_eq_two, ht, add_neg_cancel, mul_zero, one_smul, zero_smul, zero_add]
  · obtain ⟨h1, h3, h4⟩ := hf'
    rw [idem, map_add, map_smul] at h3 h4
    have hc' : f' (cos α) = C := by
      calc f' (cos α) = (t * 2) • f' (cos α) := by rw [ht, one_smul]
        _ = t • ((f' (cos α) + ε • f' (sin α)) + (f' (cos α) + (-ε) • f' (sin α))) := by
          rw [mul_smul, two_smul, neg_smul]; congr 1; abel
        _ = _ := by rw [h3, h4]
    have hs'' : f' (sin α) = S := by
      calc f' (sin α) = ((t * 2) * (η * ε)) • f' (sin α) := by rw [ht, hη, _root_.one_mul, one_smul]
        _ = (t * η) • ((f' (cos α) + ε • f' (sin α)) - (f' (cos α) + (-ε) • f' (sin α))) := by
          rw [show t * 2 * (η * ε) = t * η * (2 * ε) by ring, mul_smul, mul_smul (2 : R), two_smul,
            neg_smul]
          congr 1; abel
        _ = _ := by rw [h3, h4]
    refine Presented.alg_ext h1 (Presented.isAlg_desc _ _ _) fun x => ?_
    obtain ⟨i, j⟩ := x
    have r := rel α
    fin_cases i <;> fin_cases j
    · exact (congrArg f' r.1).trans (hc'.trans (hc.symm.trans (congrArg f r.1).symm))
    · refine (congrArg f' r.2).trans (Eq.trans ?_ (congrArg f r.2).symm)
      rw [map_smul, map_smul, hs', hs'']
    · exact hs''.trans hs'.symm
    · exact hc'.trans hc.symm

/-- The alternating products `g`, `g g' g`, `g g' g g' g`, … -/
noncomputable def alt : ℕ → Trig α
  | 0 => idem α ε
  | n + 1 => idem α ε * (idem α (-ε) * alt n)

/-- **Example 6.7**: the alternating products of the two idempotents are linearly independent, so the
trigonometric bialgebra has infinite rank. -/
theorem linearIndependent_alt (h : ε * ε = α) (h2 : IsUnit (2 : R)) (hε : IsUnit ε) :
    LinearIndependent R (alt α ε) := by
  let X : Polynomial R := Polynomial.X
  let V := Polynomial R × Polynomial R
  let p : Module.End R V := LinearMap.inl R _ _ ∘ₗ LinearMap.fst R _ _
  let w : V →ₗ[R] Polynomial R :=
    LinearMap.mulLeft R X ∘ₗ LinearMap.fst R _ _ + LinearMap.mulLeft R (1 - X) ∘ₗ LinearMap.snd R _ _
  let q : Module.End R V := LinearMap.prod w w
  have hp : p * p = p := by ext v <;> rfl
  have hw : ∀ u : Polynomial R, w (u, u) = u := fun u => by
    change X * u + (1 - X) * u = u
    ring
  have hq : q * q = q := LinearMap.ext fun v => by
    change (w (w v, w v), w (w v, w v)) = (w v, w v)
    rw [hw]
  obtain ⟨f, ⟨hf, hfp, hfq⟩, -⟩ := existsUnique_lift α ε h h2 hε p q hp hq
  have e : ∀ n, f (alt α ε n) ((1, 0) : V) = ((X ^ n, 0) : V) := by
    intro n
    induction n with
    | zero =>
      rw [alt, hfp, pow_zero]
      rfl
    | succ n ih =>
      rw [alt, hf.map_mul, hf.map_mul, hfp, hfq, Module.End.mul_apply, Module.End.mul_apply, ih]
      change (X * X ^ n + (1 - X) * 0, (0 : Polynomial R)) = _
      rw [mul_zero, add_zero, pow_succ']
  refine LinearIndependent.of_comp
    (LinearMap.fst R (Polynomial R) (Polynomial R) ∘ₗ LinearMap.applyₗ ((1, 0) : V) ∘ₗ f) ?_
  have e' : (LinearMap.fst R (Polynomial R) (Polynomial R) ∘ₗ LinearMap.applyₗ ((1, 0) : V) ∘ₗ f) ∘
      alt α ε = Polynomial.basisMonomials R := by
    funext n
    rw [Polynomial.coe_basisMonomials]
    exact (congrArg Prod.fst (e n)).trans (Polynomial.X_pow_eq_monomial n)
  rw [e']
  exact (Polynomial.basisMonomials R).linearIndependent

end Trig

end Quadratic

/-! ### The quaternions -/

section Quaternions

variable {R : Type*} [CommRing R]

/-- The cross product with entries in a ring that need not be commutative. -/
def cross {B : Type*} [NonUnitalNonAssocRing B] (u v : Fin 3 → B) : Fin 3 → B :=
  ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]

/-- The basis `1, i, j, k`. -/
noncomputable def quaternionBasis (R : Type*) [CommRing R] : Module.Basis (Fin 4) R (Quaternion R) :=
  QuaternionAlgebra.basisOneIJK (-1) 0 (-1)

/-- The structure constants of the quaternions, as integers. -/
def quatConst : Fin 4 → Fin 4 → Fin 4 → ℤ :=
  ![![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]],
    ![![0, 1, 0, 0], ![-1, 0, 0, 0], ![0, 0, 0, 1], ![0, 0, -1, 0]],
    ![![0, 0, 1, 0], ![0, 0, 0, -1], ![-1, 0, 0, 0], ![0, 1, 0, 0]],
    ![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, -1, 0, 0], ![-1, 0, 0, 0]]]

theorem structureConst_quaternion (i j k : Fin 4) :
    structureConst (quaternionBasis R) i j k = (quatConst i j k : R) := by
  change (quaternionBasis R).equivFun (quaternionBasis R i * quaternionBasis R j) k = _
  have h : ∀ i, quaternionBasis R i = (⟨if i = 0 then 1 else 0, if i = 1 then 1 else 0,
      if i = 2 then 1 else 0, if i = 3 then 1 else 0⟩ : Quaternion R) := fun i => by
    apply (quaternionBasis R).equivFun.injective
    funext k
    rw [Module.Basis.equivFun_self]
    fin_cases i <;> fin_cases k <;> rfl
  have h' : ∀ x : Quaternion R, (quaternionBasis R).equivFun x = ![x.re, x.imI, x.imJ, x.imK] :=
    fun _ => rfl
  rw [h, h, h']
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [quatConst]

/-- The degrees of `1, i, j, k` in the Klein four-group. -/
def quatDeg : Fin 4 → Multiplicative (ZMod 2 × ZMod 2) :=
  ![.ofAdd (0, 0), .ofAdd (1, 0), .ofAdd (0, 1), .ofAdd (1, 1)]

/-- The quaternions are graded by the Klein four-group, so Propositions 6.1 to 6.5 apply. -/
instance : Fact (∀ i j k, quatDeg i * quatDeg j ≠ quatDeg k →
    structureConst (quaternionBasis R) i j k = 0) :=
  ⟨fun i j k h => by
    rw [structureConst_quaternion, (by decide : ∀ i j k, quatDeg i * quatDeg j ≠ quatDeg k →
      quatConst i j k = 0) i j k h, Int.cast_zero]⟩

instance : Fact (quatDeg 0 = 1) := ⟨rfl⟩

/-- The product `(x₀ + x) (y₀ + y)` of quaternions, by components. -/
theorem sum_quatConst {B : Type*} [NonAssocRing B] [Module R B] (x y : Fin 4 → B) (k : Fin 4) :
    ∑ a, ∑ b, (quatConst a b k : R) • (x a * y b) =
      ![x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3,
        x 0 * y 1 + x 1 * y 0 + (x 2 * y 3 - x 3 * y 2),
        x 0 * y 2 + x 2 * y 0 + (x 3 * y 1 - x 1 * y 3),
        x 0 * y 3 + x 3 * y 0 + (x 1 * y 2 - x 2 * y 1)] k := by
  simp only [Fin.sum_univ_four]
  fin_cases k <;> simp [quatConst] <;> abel

/-- The element `∑ₐ cᵢⱼᵃ zₐ`, by cases. -/
theorem sum_quatConst' {B : Type*} [AddCommGroup B] [Module R B] (z : Fin 4 → B) (i j : Fin 4) :
    ∑ a, (quatConst i j a : R) • z a =
      ![![z 0, z 1, z 2, z 3], ![z 1, -z 0, z 3, -z 2], ![z 2, -z 3, -z 0, z 1],
        ![z 3, z 2, -z 1, -z 0]] i j := by
  simp only [Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;> simp [quatConst]

/-- **Albuquerque–Majid, Proposition 6.8**: for `t₀₀ = 1`, `tᵢ₀ = t₀ᵢ = 0` the comeasuring relations of
the quaternions say that the columns satisfy `tᵢ · tⱼ = δᵢⱼ` and
`t₁ × t₂ = t₃`, `t₁ × t₁ = 0` and so on. The entries need not commute or associate.

Cited result: arxiv-math-9802116v1#proposition:6.8 -/
theorem quaternion_relations {B : Type*} [NonAssocRing B] [Module R B] (s : Fin 4 × Fin 4 → B)
    (h0 : s (0, 0) = 1) (h1 : ∀ i : Fin 3, s (i.succ, 0) = 0) (h2 : ∀ i : Fin 3, s (0, i.succ) = 0) :
    let t : Fin 3 → Fin 3 → B := fun j i => s (i.succ, j.succ)
    (∀ i j k, ∑ a, structureConst (quaternionBasis R) i j a • s (k, a) =
        ∑ a, ∑ b, structureConst (quaternionBasis R) a b k • (s (a, i) * s (b, j))) ↔
      (∀ i j, ∑ a, t i a * t j a = if i = j then 1 else 0) ∧
        (∀ i, cross (t i) (t i) = 0) ∧
          (cross (t 0) (t 1) = t 2 ∧ cross (t 1) (t 2) = t 0 ∧ cross (t 2) (t 0) = t 1) ∧
            (cross (t 1) (t 0) = -t 2 ∧ cross (t 2) (t 1) = -t 0 ∧ cross (t 0) (t 2) = -t 1) := by
  intro t
  have z1 : s (1, 0) = 0 := h1 0
  have z2 : s (2, 0) = 0 := h1 1
  have z3 : s (3, 0) = 0 := h1 2
  have w1 : s (0, 1) = 0 := h2 0
  have w2 : s (0, 2) = 0 := h2 1
  have w3 : s (0, 3) = 0 := h2 2
  have ht : ∀ i j, t j i = s (i.succ, j.succ) := fun _ _ => rfl
  have e : ∀ i j k, (∑ a, structureConst (quaternionBasis R) i j a • s (k, a) =
      ∑ a, ∑ b, structureConst (quaternionBasis R) a b k • (s (a, i) * s (b, j))) ↔ _ = _ :=
    fun i j k => by
      simp only [structureConst_quaternion]
      rw [sum_quatConst' (fun a => s (k, a)) i j,
        sum_quatConst (fun a => s (a, i)) (fun b => s (b, j)) k]
  simp only [e]
  have T : ∀ i j : Fin 3, ![![s (0, 0), s (0, 1), s (0, 2), s (0, 3)],
      ![s (0, 1), -s (0, 0), s (0, 3), -s (0, 2)], ![s (0, 2), -s (0, 3), -s (0, 0), s (0, 1)],
      ![s (0, 3), s (0, 2), -s (0, 1), -s (0, 0)]] i.succ j.succ = -(if i = j then 1 else 0) := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [h0, w1, w2, w3]
  have d : ∀ i j : Fin 3, ![![s (0, 0), s (0, 1), s (0, 2), s (0, 3)],
      ![s (0, 1), -s (0, 0), s (0, 3), -s (0, 2)], ![s (0, 2), -s (0, 3), -s (0, 0), s (0, 1)],
      ![s (0, 3), s (0, 2), -s (0, 1), -s (0, 0)]] i.succ j.succ =
        s (0, i.succ) * s (0, j.succ) - s (1, i.succ) * s (1, j.succ) -
          s (2, i.succ) * s (2, j.succ) - s (3, i.succ) * s (3, j.succ) ↔
      ∑ a, t i a * t j a = if i = j then 1 else 0 := fun i j => by
    have h3 : ∀ a b c : B, 0 * 0 - a - b - c = -(a + b + c) := fun a b c => by
      rw [zero_mul]; abel
    rw [T, h2, h2, h3, neg_inj, eq_comm, Fin.sum_univ_three]
    rfl
  constructor
  · intro h
    refine ⟨fun i j => ?_, fun i => ?_, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
    · exact (d i j).1 (h i.succ j.succ 0)
    · funext a
      have := h i.succ i.succ a.succ
      fin_cases i <;> fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 1 2 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 2 3 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 3 1 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 2 1 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 3 2 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
    · funext a
      have := h 1 3 a.succ
      fin_cases a <;> simpa [z1, z2, z3, w1, w2, w3, cross, ht] using this.symm
  · rintro ⟨hd, h0', ⟨h12, h23, h31⟩, h21, h32, h13⟩ i j k
    refine Fin.cases ?_ (fun i => ?_) i
    · fin_cases j <;> fin_cases k <;> simp [z1, z2, z3, w1, w2, w3, h0]
    refine Fin.cases ?_ (fun j => ?_) j
    · fin_cases i <;> fin_cases k <;> simp [z1, z2, z3, w1, w2, w3, h0]
    refine Fin.cases ?_ (fun a => ?_) k
    · exact (d i j).2 (hd i j)
    · have r := congrFun (h0' i) a
      have r1 := congrFun h12 a
      have r2 := congrFun h23 a
      have r3 := congrFun h31 a
      have r4 := congrFun h21 a
      have r5 := congrFun h32 a
      have r6 := congrFun h13 a
      fin_cases i <;> fin_cases j <;> fin_cases a <;>
        simp [cross, ht] at r r1 r2 r3 r4 r5 r6 <;>
          simp [*]

/-- The determinant `t₁ · (t₂ × t₃)` is `1`. -/
theorem quaternion_det {B : Type*} [NonAssocRing B] (t : Fin 3 → Fin 3 → B)
    (h : ∑ a, t 0 a * t 0 a = 1) (h' : cross (t 1) (t 2) = t 0) :
    ∑ a, t 0 a * cross (t 1) (t 2) a = 1 := by rw [h', h]

/-- Quasi-commutativity on two generators. -/
theorem commRel_gen {ι G : Type*} [CommMonoid G] {deg : ι → G} {r : G → G → Rˣ}
    {F : Set (Free R (ι × ι))} (h : commRel deg r ⊆ F) (i j a b : ι) :
    (r (deg a) (deg b) : R) • (Presented.gen F (j, b) * Presented.gen F (i, a)) =
      (r (deg i) (deg j) : R) • (Presented.gen F (i, a) * Presented.gen F (j, b)) :=
  comm_relation deg r h (Word.gen (i, a)) (Word.gen (j, b))

/-- In the quasi-commutative quotient for the quaternions, with a quasi-bicharacter that is `1` on the
diagonal and `-1` on distinct nontrivial degrees, distinct entries of one column anticommute, and the
relation `tⱼ × tⱼ = 0` gives `2 tᵢⱼ tₖⱼ = 0`. The printed Proposition 6.8 says instead that all
generators commute. -/
theorem quaternion_anticomm {G : Type*} [CommMonoid G] {deg : Fin 4 → G} {r : G → G → Rˣ}
    (hr : ∀ g, r g g = 1) (hr' : ∀ i j : Fin 3, i ≠ j → r (deg i.succ) (deg j.succ) = -1)
    {F : Set (Free R (Fin 4 × Fin 4))} (h : commRel deg r ⊆ F)
    (hc : comeasureRel (structureConst (quaternionBasis R)) ⊆ F) (hu : unitRel R 0 ⊆ F)
    {i j : Fin 3} (hij : i ≠ j) (a : Fin 3) :
    Presented.gen F (j.succ, a.succ) * Presented.gen F (i.succ, a.succ) =
        -(Presented.gen F (i.succ, a.succ) * Presented.gen F (j.succ, a.succ)) ∧
      (2 : R) • (Presented.gen F (i.succ, a.succ) * Presented.gen F (j.succ, a.succ)) = 0 := by
  have h1 : ∀ i j : Fin 3, i ≠ j → Presented.gen F (j.succ, a.succ) * Presented.gen F (i.succ, a.succ) =
      -(Presented.gen F (i.succ, a.succ) * Presented.gen F (j.succ, a.succ)) := fun i j hij => by
    have h2 := commRel_gen h i.succ j.succ a.succ a.succ
    rwa [hr, hr' i j hij, Units.val_one, one_smul, Units.val_neg, Units.val_one, neg_smul,
      one_smul] at h2
  have h3 := ((quaternion_relations (R := R) (Presented.gen F) (unit_relation hu)
    (fun i => unit_relation_left hu i.succ_ne_zero)
    (fun i => unit_relation_right hu i.succ_ne_zero)).1 (comeasure_relation hc)).2.1 a
  have h4 : ∀ x y : Presented F, x * y - y * x = 0 → y * x = -(x * y) → (2 : R) • (x * y) = 0 :=
    fun x y h h' => by rwa [h', sub_neg_eq_add, ← two_smul R] at h
  have h5 : ∀ x y : Presented F, (2 : R) • (x * y) = 0 → y * x = -(x * y) → (2 : R) • (y * x) = 0 :=
    fun x y h h' => by rw [h', smul_neg, h, neg_zero]
  refine ⟨h1 i j hij, ?_⟩
  have k0 := h4 _ _ (congrFun h3 0) (h1 1 2 (by decide))
  have k1 := h4 _ _ (congrFun h3 1) (h1 2 0 (by decide))
  have k2 := h4 _ _ (congrFun h3 2) (h1 0 1 (by decide))
  fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · exact k2
  · exact h5 _ _ k1 (h1 2 0 (by decide))
  · exact h5 _ _ k2 (h1 0 1 (by decide))
  · exact absurd rfl hij
  · exact k0
  · exact k1
  · exact h5 _ _ k0 (h1 1 2 (by decide))
  · exact absurd rfl hij

/-- A rational rotation satisfies the relations of Proposition 6.8 with commuting entries, and the
product of two entries of its first column is not `0`. So the commutative quotient does not satisfy
the relation of `quaternion_anticomm`. -/
theorem exists_rotation : ∃ s : Fin 4 × Fin 4 → ℚ, s (0, 0) = 1 ∧ (∀ i : Fin 3, s (i.succ, 0) = 0) ∧
    (∀ i : Fin 3, s (0, i.succ) = 0) ∧
      (∀ i j k, ∑ a, structureConst (quaternionBasis ℚ) i j a • s (k, a) =
        ∑ a, ∑ b, structureConst (quaternionBasis ℚ) a b k • (s (a, i) * s (b, j))) ∧
          2 * (s (1, 1) * s (2, 1)) ≠ 0 := by
  let s : Fin 4 × Fin 4 → ℚ := fun x => (![![1, 0, 0, 0], ![0, 2 / 3, -1 / 3, 2 / 3],
    ![0, 2 / 3, 2 / 3, -1 / 3], ![0, -1 / 3, 2 / 3, 2 / 3]] : Fin 4 → Fin 4 → ℚ) x.1 x.2
  have h1 : ∀ i : Fin 3, s (i.succ, 0) = 0 := fun i => by fin_cases i <;> rfl
  have h2 : ∀ i : Fin 3, s (0, i.succ) = 0 := fun i => by fin_cases i <;> rfl
  refine ⟨s, rfl, h1, h2, (quaternion_relations s rfl h1 h2).2 ?_,
    (by norm_num : (2 : ℚ) * (2 / 3 * (2 / 3)) ≠ 0)⟩
  refine ⟨fun i j => ?_, fun i => ?_, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [s, Fin.sum_univ_three] <;> norm_num
  · funext a
    fin_cases i <;> fin_cases a <;> simp [s, cross] <;> norm_num
  all_goals
    funext a
    fin_cases a <;> simp [s, cross] <;> norm_num

end Quaternions

end DualQuasiBialgebra
