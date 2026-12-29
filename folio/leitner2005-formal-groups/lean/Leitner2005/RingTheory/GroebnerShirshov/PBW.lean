import Leitner2005.RingTheory.GroebnerShirshov.OrderedBasis
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.MonoidAlgebra.Lift
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# Proposition 3.2.1 and the Poincaré–Birkhoff–Witt theorem, for any ordered basis

F. C. Leitner, *Deformation Theory of Non-Commutative Formal Groups in Positive
Characteristic*, thesis, U. Arizona 2005, §3.2.  The base is any commutative ring
and the basis is indexed by any linearly ordered set, finite or infinite.

* `prop_3_2_1`: for an alternating bilinear bracket on a free module, the
  relations `x_a x_b - x_b x_a - [x_a, x_b]`, `b < a`, are a Gröbner–Shirshov
  basis if and only if the bracket satisfies the Jacobi identity.
* `cor_3_2_2`: the non-decreasing monomials in an ordered basis of a Lie algebra
  are a basis of its universal enveloping algebra `U B`.

`U B` is the free algebra on the basis modulo the relations, as in the thesis;
`U_universal` is its universal property among associative algebras.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 3.2.1, Cor. 3.2.2.
-/

namespace GroebnerShirshov.PBW

universe u v w

variable {A : Type u} [LinearOrder A] {k : Type v} [CommRing k]
variable {M : Type w} [AddCommGroup M] [Module k M]

/-- The structure constants of a bracket in a basis. -/
noncomputable def constants (B : Module.Basis A k M) (p : M →ₗ[k] M →ₗ[k] M) : A → A → A →₀ k :=
  fun a b => B.repr (p (B a) (B b))

omit [LinearOrder A] in
theorem brL_constants (B : Module.Basis A k M) (p : M →ₗ[k] M →ₗ[k] M) (x : M) (c : A) :
    brL (constants B p) (B.repr x) c = B.repr (p x (B c)) := by
  conv_rhs => rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply]
  simp only [Finsupp.sum, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply]
  rfl

omit [LinearOrder A] in
theorem basis_induction (B : Module.Basis A k M) {P : M → Prop} (h : ∀ a, P (B a)) (h0 : P 0)
    (hadd : ∀ x y, P x → P y → P (x + y)) (hsmul : ∀ (c : k) x, P x → P (c • x)) (x : M) : P x :=
  Submodule.span_induction (p := fun x _ => P x) (by rintro _ ⟨a, rfl⟩; exact h a) h0
    (fun x y _ _ => hadd x y) (fun c x _ => hsmul c x) (B.span_eq ▸ Submodule.mem_top : x ∈ _)

omit [LinearOrder A] in
/-- The Jacobi identity holds if it holds on a basis. -/
theorem jacobi_iff (B : Module.Basis A k M) (p : M →ₗ[k] M →ₗ[k] M) :
    (∀ a b c, brL (constants B p) (constants B p a b) c + brL (constants B p) (constants B p b c) a +
        brL (constants B p) (constants B p c a) b = 0) ↔
      ∀ x y z : M, p (p x y) z + p (p y z) x + p (p z x) y = 0 := by
  have e : ∀ a b c, brL (constants B p) (constants B p a b) c +
      brL (constants B p) (constants B p b c) a + brL (constants B p) (constants B p c a) b =
      B.repr (p (p (B a) (B b)) (B c) + p (p (B b) (B c)) (B a) + p (p (B c) (B a)) (B b)) := by
    intro a b c
    rw [map_add, map_add, ← brL_constants B p (p (B a) (B b)) c,
      ← brL_constants B p (p (B b) (B c)) a, ← brL_constants B p (p (B c) (B a)) b]
    rfl
  constructor
  · intro h
    have add : ∀ {s t : M}, s = 0 → t = 0 → s + t = 0 := by rintro _ _ rfl rfl; simp
    have h0 : ∀ a b c, p (p (B a) (B b)) (B c) + p (p (B b) (B c)) (B a) +
        p (p (B c) (B a)) (B b) = 0 := fun a b c =>
      B.repr.injective (by rw [← e, h, map_zero])
    intro x y z
    induction x using basis_induction B with
    | h0 => simp
    | hadd x x' hx hx' =>
      rw [← add hx hx']; simp only [map_add, LinearMap.add_apply]; abel
    | hsmul c x hx =>
      rw [← smul_zero c, ← hx]; simp only [map_smul, LinearMap.smul_apply, smul_add]
    | h a =>
    induction y using basis_induction B with
    | h0 => simp
    | hadd x x' hx hx' =>
      rw [← add hx hx']; simp only [map_add, LinearMap.add_apply]; abel
    | hsmul c x hx =>
      rw [← smul_zero c, ← hx]; simp only [map_smul, LinearMap.smul_apply, smul_add]
    | h b =>
    induction z using basis_induction B with
    | h0 => simp
    | hadd x x' hx hx' =>
      rw [← add hx hx']; simp only [map_add, LinearMap.add_apply]; abel
    | hsmul c x hx =>
      rw [← smul_zero c, ← hx]; simp only [map_smul, LinearMap.smul_apply, smul_add]
    | h c => exact h0 a b c
  · intro h a b c
    rw [e, h, map_zero]

/-- **Proposition 3.2.1**, both directions, for any ordered basis: the relations
`x_a x_b - x_b x_a - [x_a, x_b]`, `b < a`, are a Gröbner–Shirshov basis if and
only if the alternating bracket `p` satisfies the Jacobi identity. -/
theorem prop_3_2_1 (B : Module.Basis A k M) (p : M →ₗ[k] M →ₗ[k] M) (alt : ∀ x, p x x = 0) :
    IsGrobnerShirshov (constants B p) ↔
      ∀ x y z : M, p (p x y) z + p (p y z) x + p (p z x) y = 0 := by
  rw [← jacobi_iff B p]
  refine isGrobnerShirshov_iff (fun a => by simp [constants, alt]) fun a b => ?_
  have h : p (B a) (B b) + p (B b) (B a) = 0 := by
    have := alt (B a + B b)
    simpa [alt] using this
  rw [constants, constants, ← map_neg, eq_neg_of_add_eq_zero_right h]

/-! ### The universal enveloping algebra -/

section Lie

variable {L : Type w} [LieRing L] [LieAlgebra k L]

/-- The bracket of a Lie algebra as a bilinear map. -/
def bracket (k : Type v) (L : Type w) [CommRing k] [LieRing L] [LieAlgebra k L] : L →ₗ[k] L →ₗ[k] L :=
  LinearMap.mk₂ k (fun x y => ⁅x, y⁆) add_lie smul_lie lie_add lie_smul

omit [LinearOrder A] in
theorem isLie_constants (B : Module.Basis A k L) : IsLie (constants B (bracket k L)) := by
  refine ⟨fun a => by simp [constants, bracket], fun a b => ?_, (jacobi_iff B _).2 fun x y z => ?_⟩
  · simp only [constants, bracket, LinearMap.mk₂_apply]
    rw [← map_neg, lie_skew]
  · simp only [bracket, LinearMap.mk₂_apply]
    rw [← lie_skew ⁅x, y⁆ z, ← lie_skew ⁅y, z⁆ x, ← lie_skew ⁅z, x⁆ y, ← neg_add, ← neg_add,
      neg_eq_zero, ← lie_jacobi x y z]
    abel

/-- The universal enveloping algebra, presented on an ordered basis: the free
algebra modulo the relations `x_a x_b - x_b x_a - [x_a, x_b]`, `b < a`. -/
def U (B : Module.Basis A k L) := Poly A k ⧸ (ideal (constants B (bracket k L))).asIdeal

noncomputable instance (B : Module.Basis A k L) : Ring (U B) :=
  inferInstanceAs (Ring (Poly A k ⧸ (ideal (constants B (bracket k L))).asIdeal))

noncomputable instance (B : Module.Basis A k L) : Algebra k (U B) :=
  inferInstanceAs (Algebra k (Poly A k ⧸ (ideal (constants B (bracket k L))).asIdeal))

/-- The projection from the free algebra. -/
noncomputable def mkU (B : Module.Basis A k L) : Poly A k →ₐ[k] U B :=
  Ideal.Quotient.mkₐ k (ideal (constants B (bracket k L))).asIdeal

theorem mkU_surjective (B : Module.Basis A k L) : Function.Surjective (mkU B) :=
  Ideal.Quotient.mk_surjective

theorem mkU_eq_zero (B : Module.Basis A k L) {f : Poly A k}
    (hf : f ∈ ideal (constants B (bracket k L))) : mkU B f = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (TwoSidedIdeal.mem_asIdeal.2 hf)

/-- The canonical map of the Lie algebra to `U B`. -/
noncomputable def ι (B : Module.Basis A k L) : L →ₗ[k] U B :=
  (mkU B).toLinearMap ∘ₗ lin ∘ₗ B.repr.toLinearMap

theorem ι_basis (B : Module.Basis A k L) (a : A) :
    ι B (B a) = mkU B (word [a]) := by
  simp [ι, lin_single]

theorem ι_lie (B : Module.Basis A k L) (x y : L) :
    ι B ⁅x, y⁆ = ι B x * ι B y - ι B y * ι B x := by
  have hL := isLie_constants B
  induction x using basis_induction B with
  | h0 => simp
  | hadd x x' hx hx' => rw [add_lie, map_add, hx, hx', map_add]; noncomm_ring
  | hsmul c x hx => rw [smul_lie, map_smul, hx, map_smul, smul_sub, smul_mul_assoc, mul_smul_comm]
  | h a =>
  induction y using basis_induction B with
  | h0 => simp
  | hadd x x' hx hx' => rw [lie_add, map_add, hx, hx', map_add]; noncomm_ring
  | hsmul c x hx => rw [lie_smul, map_smul, hx, map_smul, smul_sub, smul_mul_assoc, mul_smul_comm]
  | h b =>
    have h := mkU_eq_zero B (rel_mem hL.alt hL.skew a b)
    rw [rel, map_sub, map_sub, map_mul, map_mul, sub_eq_zero] at h
    rw [ι_basis, ι_basis, h]
    rfl

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The canonical map as a homomorphism of Lie algebras. -/
noncomputable def ιLie (B : Module.Basis A k L) : L →ₗ⁅k⁆ U B :=
  { ι B with
    map_lie' := fun {x y} => (ι_lie B x y).trans (LieRing.of_associative_ring_bracket _ _).symm }

/-- **Universal property.**  Every homomorphism of Lie algebras from `L` to an
associative algebra extends uniquely to `U B`. -/
theorem U_universal (B : Module.Basis A k L) {S : Type*} [Ring S] [Algebra k S] (f : L →ₗ⁅k⁆ S) :
    ∃! F : U B →ₐ[k] S, ∀ x, F (ιLie B x) = f x := by
  let G : Poly A k →ₐ[k] S := MonoidAlgebra.lift k S (FreeMonoid A) (FreeMonoid.lift fun a => f (B a))
  have hw : ∀ a, G (word [a]) = f (B a) := fun a => by simp [G, word]
  have hlin : ∀ x : L, G (lin (B.repr x)) = f x := fun x => by
    induction x using basis_induction B with
    | h0 => simp
    | hadd x y hx hy => rw [map_add, map_add, map_add, hx, hy, map_add]
    | hsmul c x hx => rw [map_smul, map_smul, map_smul, hx, map_smul]
    | h a => rw [B.repr_self, lin_single, one_smul, hw]
  have hG : ∀ g ∈ (ideal (constants B (bracket k L))).asIdeal, G g = 0 := by
    intro g hg
    have hle : ideal (constants B (bracket k L)) ≤ TwoSidedIdeal.ker G.toRingHom := by
      refine TwoSidedIdeal.span_le.2 ?_
      rintro _ ⟨a, b, -, rfl⟩
      refine (TwoSidedIdeal.mem_ker _).2 ?_
      show G (rel _ a b) = 0
      have h1 : G (lin (constants B (bracket k L) a b)) = f ⁅B a, B b⁆ := hlin _
      rw [rel, map_sub, map_sub, map_mul, map_mul, hw, hw, h1, LieHom.map_lie,
        LieRing.of_associative_ring_bracket, sub_self]
    exact (TwoSidedIdeal.mem_ker _).1 (hle hg)
  refine ⟨Ideal.Quotient.liftₐ _ G hG, fun x => hlin x, fun F hF => ?_⟩
  refine AlgHom.ext fun y => ?_
  obtain ⟨g, rfl⟩ := mkU_surjective B y
  refine AlgHom.congr_fun (φ₁ := F.comp (mkU B)) (φ₂ := G)
    (MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun a => ?_) (Subsingleton.elim _ _)) g
  have h1 : F (mkU B (word [a])) = f (B a) := by rw [← ι_basis]; exact hF _
  exact h1.trans (hw a).symm

/-- The monomial of a word: the product of the images of its letters. -/
noncomputable def monomial (B : Module.Basis A k L) (w : List A) : U B :=
  (w.map fun a => ιLie B (B a)).prod

theorem monomial_eq (B : Module.Basis A k L) (w : List A) :
    monomial B w = mkU B (word w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [show a :: w = [a] ++ w from rfl, word_append, map_mul, ← ih, ← ι_basis]
    simp only [monomial, List.map_append, List.prod_append, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil, mul_one]
    rfl

/-- The normal form descends to `U B`. -/
noncomputable def nfU (B : Module.Basis A k L) : U B →ₗ[k] Poly A k :=
  ((ideal (constants B (bracket k L))).asIdeal.restrictScalars k).liftQ (nfL _) fun _ hf =>
    nfL_ideal (isLie_constants B) hf

/-- Non-decreasing words. -/
abbrev Sorted (A : Type u) [LinearOrder A] := {w : List A // w.IsChain (· ≤ ·)}

theorem linearIndependent_monomial (B : Module.Basis A k L) :
    LinearIndependent k fun w : Sorted A => monomial B w.1 := by
  refine LinearIndependent.of_comp (nfU B) ?_
  have : (nfU B ∘ fun w : Sorted A => monomial B w.1) = fun w => word w.1 := by
    funext w
    show nfU B (monomial B w.1) = _
    rw [monomial_eq]
    show nfL _ (word w.1) = _
    rw [nfL_word, nf_sorted _ w.2]
  rw [this]
  exact ((Finsupp.linearIndependent_single_one k (FreeMonoid A)).comp
    (fun w : Sorted A => FreeMonoid.ofList w.1) fun a b h => Subtype.ext h).map'
    (MonoidAlgebra.coeffLinearEquiv k).symm.toLinearMap (LinearEquiv.ker _)

/-- Every monomial is a combination of non-decreasing ones. -/
theorem monomial_mem_span (B : Module.Basis A k L) (w : List A) :
    monomial B w ∈ Submodule.span k (Set.range fun w : Sorted A => monomial B w.1) := by
  induction w using nf.induct with
  | case1 w h => exact Submodule.subset_span ⟨⟨w, descent_none.1 h⟩, rfl⟩
  | case2 w u a b v h ih1 ih2 =>
    obtain ⟨rfl, hba⟩ := descent_some h
    have e : (word (u ++ a :: b :: v) : Poly A k) = word (u ++ b :: a :: v) +
        ((constants B (bracket k L) a b).sum fun e c => c • word (u ++ e :: v)) +
        word u * rel (constants B (bracket k L)) a b * word v := by
      have two : ∀ x y : A, (word (u ++ x :: y :: v) : Poly A k) =
          word u * (word [x] * word [y]) * word v := by
        intro x y
        rw [← word_append, ← word_append, ← word_append]; simp
      have h2 : ((constants B (bracket k L) a b).sum fun e c => c • word (u ++ e :: v)) =
          word u * lin (constants B (bracket k L) a b) * word v := by
        rw [lin_eq_sum]
        simp only [Finsupp.sum, Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc]
        refine Finset.sum_congr rfl fun e _ => ?_
        rw [← word_append, ← word_append]; simp
      rw [h2, two, two, rel]; noncomm_ring
    have h0 : mkU B (word u * rel (constants B (bracket k L)) a b * word v) = 0 :=
      mkU_eq_zero B ((ideal _).mul_mem_right _ _ ((ideal _).mul_mem_left _ _
        (TwoSidedIdeal.subset_span ⟨a, b, hba, rfl⟩)))
    rw [monomial_eq, e, map_add, map_add, h0, add_zero, ← monomial_eq, Finsupp.sum, map_sum]
    refine add_mem ih1 (sum_mem fun e _ => ?_)
    rw [map_smul, ← monomial_eq]
    exact Submodule.smul_mem _ _ (ih2 e)

theorem span_monomial (B : Module.Basis A k L) :
    ⊤ ≤ Submodule.span k (Set.range fun w : Sorted A => monomial B w.1) := by
  intro x _
  obtain ⟨f, rfl⟩ := mkU_surjective B x
  induction f using MonoidAlgebra.induction_linear with
  | zero => exact zero_mem _
  | add f g hf hg => rw [map_add]; exact add_mem (hf trivial) (hg trivial)
  | single w c =>
    have : (MonoidAlgebra.single w c : Poly A k) = c • word w.toList := by
      refine Eq.trans ?_ (MonoidAlgebra.smul_single c w (1 : k)).symm
      rw [smul_eq_mul, mul_one]
    rw [this, map_smul]
    have h := Submodule.smul_mem _ c (monomial_mem_span B w.toList)
    rwa [monomial_eq] at h

/-- **Corollary 3.2.2 (Poincaré–Birkhoff–Witt).**  The non-decreasing monomials in
an ordered basis, finite or infinite, of a Lie algebra over a commutative ring
are a basis of its universal enveloping algebra. -/
noncomputable def pbwBasis (B : Module.Basis A k L) : Module.Basis (Sorted A) k (U B) :=
  Module.Basis.mk (linearIndependent_monomial B) (span_monomial B)

theorem cor_3_2_2 (B : Module.Basis A k L) (w : Sorted A) :
    pbwBasis B w = (w.1.map fun a => ιLie B (B a)).prod :=
  Module.Basis.mk_apply _ _ _

end Lie

end GroebnerShirshov.PBW
