import QOU.Core.FunctorialQOUModelsAndNaturality
import QOU.GrobnerShirshov.JetOrder
import TwistedFrobeniusHopf.NakayamaTrace
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Jacobson.Semiprimary
import Mathlib.GroupTheory.Perm.Fin

/-!
# Which axioms of a quantum universe are restrictions

* `trivial_coaction`: if the unit of `A` is compatible with the comultiplication and the counit, then
  `x ↦ 1 ⊗ x` is a frame coaction, in every monoidal category. So axiom 2 can always be met.
* `lex_not_wf`: axiom 1 concerns the order on words. Length-first order is well-founded, and the
  alphabetical order is not. The category plays no part.
* `traces_agree_iff`: the two closures agree on all endomorphisms exactly when `ν² = id`.
* `twisted_traces_agree_iff`: twist a symmetric form by a unit `K`. Then they agree exactly when `K²`
  is central. In the group algebra of `S₃` a 3-cycle gives an example where they differ.
* `finite_of_copairing`: a Frobenius copairing forces `A` to be a finite module, so the group algebra
  of an infinite group has none, though its integral is normalised and nondegenerate.
* `trunc_not_semisimple`: `R[x]/(xⁿ)`, `n ≥ 2`, is a symmetric Frobenius algebra and is not semisimple.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory QOU.Core.FunctorialModels

namespace TwistedFrobeniusHopf.AxiomIndependence

section Coaction

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {A : C}

/-- The trivial coaction `X ≅ 1 ⊗ X ⟶ A ⊗ X`. -/
def trivialCoaction (η : 𝟙_ C ⟶ A) : 𝟭 C ⟶ tensorLeft A where
  app X := (λ_ X).inv ≫ (η ▷ X)
  naturality X Y f := by
    change f ≫ (λ_ Y).inv ≫ (η ▷ Y) = ((λ_ X).inv ≫ (η ▷ X)) ≫ (A ◁ f)
    rw [leftUnitor_inv_naturality_assoc, whisker_exchange, Category.assoc]

theorem trivialCoaction_app (η : 𝟙_ C ⟶ A) (X : C) :
    (trivialCoaction η).app X = (λ_ X).inv ≫ (η ▷ X) := rfl

theorem trivial_coassoc (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (h : η ≫ Δ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η)) (X : C) :
    (trivialCoaction η).app X ≫ (A ◁ (trivialCoaction η).app X) =
      (trivialCoaction η).app X ≫ (Δ ▷ X) ≫ (α_ A A X).hom := by
  rw [trivialCoaction_app]
  have e : (η ▷ X) ≫ (Δ ▷ X) = ((λ_ (𝟙_ C)).inv ▷ X) ≫ ((η ⊗ₘ η) ▷ X) := by
    rw [← comp_whiskerRight, h, comp_whiskerRight]
  rw [Category.assoc, Category.assoc, reassoc_of% e]
  simp [tensorHom_def]

theorem trivial_counit (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (h : η ≫ ε = 𝟙 _) (X : C) :
    (trivialCoaction η).app X ≫ (ε ▷ X) ≫ (λ_ X).hom = 𝟙 X := by
  rw [trivialCoaction_app, Category.assoc, ← comp_whiskerRight_assoc, h]
  simp

/-- **Axiom 2 can always be met.** Every Hopf–Haar object whose unit is compatible with `Δ` and `ε`
is the aether object of a universe with the trivial coaction; its convolution action is `∫ ⊗ X`. -/
theorem trivial_coaction [BraidedCategory C] [QOU.BraidKnot.Balanced.BalancedCategory C]
    (H : HopfHaarData C) (h : H.unit ≫ H.comul = (λ_ (𝟙_ C)).inv ≫ (H.unit ⊗ₘ H.unit))
    (h' : H.unit ≫ H.counit = 𝟙 _) :
    ∃ U : RingFreeQuantumUniverse.{u, v}, U =
      { C := C, hopfHaar := H, aetherCoaction := trivialCoaction H.unit
        coaction_coassoc := trivial_coassoc _ _ h, coaction_counit := trivial_counit _ _ h' } ∧
      ∀ X : C, (H.obj ◁ (trivialCoaction H.unit).app X) ≫ (α_ H.obj H.obj X).inv ≫ (H.ev ▷ X) ≫
        (λ_ X).hom = (H.haarIntegral ▷ X) ≫ (λ_ X).hom := by
  refine ⟨_, rfl, fun X => ?_⟩
  have e : (H.obj ◁ H.unit) ≫ H.ev = (ρ_ H.obj).hom ≫ H.haarIntegral := by
    rw [HopfHaarData.ev, ← Category.assoc, H.mul_one]
  have e' : (H.obj ◁ (H.unit ▷ X)) ≫ (α_ H.obj H.obj X).inv ≫ (H.ev ▷ X) =
      (α_ H.obj (𝟙_ C) X).inv ≫ ((ρ_ H.obj).hom ▷ X) ≫ (H.haarIntegral ▷ X) := by
    rw [← comp_whiskerRight, ← e, comp_whiskerRight]
    simp
  rw [trivialCoaction_app, MonoidalCategory.whiskerLeft_comp, Category.assoc, reassoc_of% e']
  simp

end Coaction

/-- The alphabetical order on words has an infinite descending chain `1 > 01 > 001 > ⋯`. -/
theorem lex_not_wf : ¬ WellFounded ((· < ·) : List ℕ → List ℕ → Prop) := by
  intro h
  let f : ℕ → List ℕ := fun n => List.replicate n 0 ++ [1]
  have hf : ∀ n, f (n + 1) < f n := by
    intro n
    induction n with
    | zero => exact List.Lex.rel (by norm_num)
    | succ n ih => exact List.Lex.cons ih
  exact (RelEmbedding.wellFounded_iff_isEmpty.1 h).elim (RelEmbedding.natGT f hf)

section Trace

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Dual bases for the pairing `(a, b) ↦ h (a b)`: the two snake identities. -/
def IsDual (h : A →ₗ[R] R) (s : Finset ι) (x y : ι → A) : Prop :=
  (∀ b, ∑ i ∈ s, h (y i * b) • x i = b) ∧ ∀ a, ∑ i ∈ s, h (a * x i) • y i = a

/-- **The two closures agree on all endomorphisms exactly when `ν² = id`.** -/
theorem traces_agree_iff {h : A →ₗ[R] R} {s : Finset ι} {x y : ι → A} (d : IsDual h s x y)
    (ν : A →ₗ[R] A) (hν : ∀ a b, h (a * b) = h (b * ν a)) :
    (∀ f : A →ₗ[R] A, ∑ i ∈ s, h (f (x i) * y i) = ∑ i ∈ s, h (x i * f (y i))) ↔ ∀ a, ν (ν a) = a := by
  constructor
  · intro H c
    have nd : ∀ a b : A, (∀ c, h (a * c) = h (b * c)) → a = b := fun a b e => by
      rw [← d.2 a, ← d.2 b]
      exact Finset.sum_congr rfl fun i _ => by rw [e]
    have nd' : ∀ a b : A, (∀ c, h (c * a) = h (c * b)) → a = b := fun a b e => by
      rw [← d.1 a, ← d.1 b]
      exact Finset.sum_congr rfl fun i _ => by rw [e]
    let c' : A := ∑ i ∈ s, h (x i * c) • y i
    have h1 : ∀ b, h (c' * b) = h (b * c) := fun b => by
      conv_rhs => rw [← d.1 b]
      simp only [c', Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, smul_eq_mul]
      exact Finset.sum_congr rfl fun i _ => mul_comm _ _
    have h2 : ν c' = c := nd' _ _ fun b => by rw [← hν, h1]
    have h3 : ν c = c' := nd _ _ fun b => by
      have e := H ((h ∘ₗ LinearMap.mulRight R b).smulRight c)
      simp only [LinearMap.smulRight_apply, LinearMap.comp_apply, LinearMap.mulRight_apply, smul_mul_assoc,
        mul_smul_comm, map_smul, smul_eq_mul] at e
      calc h (ν c * b) = h ((∑ i ∈ s, h (y i * ν c) • x i) * b) := by rw [d.1]
        _ = ∑ i ∈ s, h (x i * b) * h (c * y i) := by
          simp only [Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, smul_eq_mul, ← hν]
          exact Finset.sum_congr rfl fun i _ => mul_comm _ _
        _ = ∑ i ∈ s, h (y i * b) * h (x i * c) := e
        _ = h (c' * b) := by
          simp only [c', Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, smul_eq_mul]
          exact Finset.sum_congr rfl fun i _ => mul_comm _ _
    rw [h3, h2]
  · intro H f
    rw [NakayamaTrace.leftLoop_eq_rightLoop_sq h s x y ν hν d.1 d.2 f]
    simp only [H]

/-- Twist a symmetric form by a unit `K`. The twisted form has dual bases, its Nakayama automorphism
is conjugation by `K`, and the two closures agree exactly when `K²` is central. -/
theorem twisted_traces_agree_iff {h : A →ₗ[R] R} {s : Finset ι} {x y : ι → A} (d : IsDual h s x y)
    (hs : ∀ a b, h (a * b) = h (b * a)) (K : Aˣ) :
    IsDual (h ∘ₗ LinearMap.mulLeft R (K : A)) s x (fun i => ((K⁻¹ : Aˣ) : A) * y i) ∧
    (∀ a b, h (K * (a * b)) = h (K * (b * (K * a * ((K⁻¹ : Aˣ) : A))))) ∧
    ((∀ f : A →ₗ[R] A, ∑ i ∈ s, h (K * (f (x i) * (((K⁻¹ : Aˣ) : A) * y i))) =
        ∑ i ∈ s, h (K * (x i * f (((K⁻¹ : Aˣ) : A) * y i)))) ↔ ∀ a : A, (K : A) ^ 2 * a = a * (K : A) ^ 2) := by
  have dual : IsDual (h ∘ₗ LinearMap.mulLeft R (K : A)) s x (fun i => ((K⁻¹ : Aˣ) : A) * y i) := by
    refine ⟨fun b => ?_, fun a => ?_⟩
    · simpa [mul_assoc] using d.1 b
    · have := congrArg (fun z => ((K⁻¹ : Aˣ) : A) * z) (d.2 (K * a))
      simpa [Finset.mul_sum, mul_assoc] using this
  have hν : ∀ a b, h (K * (a * b)) = h (K * (b * (K * a * ((K⁻¹ : Aˣ) : A)))) := fun a b => by
    rw [← mul_assoc, hs (K * a) b, show (K : A) * (b * (K * a * ((K⁻¹ : Aˣ) : A))) =
      (K * (b * (K * a))) * ((K⁻¹ : Aˣ) : A) by simp only [mul_assoc],
      hs (K * (b * (K * a))) _, Units.inv_mul_cancel_left]
  let ν : A →ₗ[R] A := LinearMap.mulRight R ((K⁻¹ : Aˣ) : A) ∘ₗ LinearMap.mulLeft R (K : A)
  refine ⟨dual, hν, (traces_agree_iff dual ν hν).trans (forall_congr' fun a => ?_)⟩
  change K * (K * a * ((K⁻¹ : Aˣ) : A)) * ((K⁻¹ : Aˣ) : A) = a ↔ _
  rw [Units.mul_inv_eq_iff_eq_mul, ← mul_assoc, Units.mul_inv_eq_iff_eq_mul, sq, mul_assoc, mul_assoc]

/-- Dual bases force `A` to be a finite module. -/
theorem finite_of_copairing {h : A →ₗ[R] R} {s : Finset ι} {x y : ι → A} (d : IsDual h s x y) :
    Module.Finite R A := by
  refine ⟨Submodule.fg_def.2 ⟨x '' (s : Set ι), s.finite_toSet.image x, eq_top_iff.2 fun b _ => ?_⟩⟩
  rw [← d.1 b]
  exact Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _
    (Submodule.subset_span (Set.mem_image_of_mem x (Finset.mem_coe.2 hi)))

end Trace

section GroupAlgebra

variable (R G : Type*) [CommRing R] [Group G]

/-- The coefficient of the unit, the Haar integral of the group algebra. -/
noncomputable def coeffOne : MonoidAlgebra R G →ₗ[R] R := Finsupp.lapply 1

theorem coeffOne_one (r : R) : coeffOne R G (MonoidAlgebra.single 1 r) = r := Finsupp.single_eq_same

theorem coeffOne_ne {g : G} (h : g ≠ 1) (r : R) : coeffOne R G (MonoidAlgebra.single g r) = 0 :=
  Finsupp.single_eq_of_ne h.symm

theorem coeffOne_mul_single (a : MonoidAlgebra R G) (g : G) :
    coeffOne R G (a * MonoidAlgebra.single g⁻¹ 1) = a g := by
  change (a * MonoidAlgebra.single g⁻¹ 1 : MonoidAlgebra R G) 1 = a g
  rw [MonoidAlgebra.mul_single_apply]; simp

theorem coeffOne_single_mul (a : MonoidAlgebra R G) (g : G) :
    coeffOne R G (MonoidAlgebra.single g⁻¹ 1 * a) = a g := by
  change (MonoidAlgebra.single g⁻¹ 1 * a : MonoidAlgebra R G) 1 = a g
  rw [MonoidAlgebra.single_mul_apply]; simp

theorem one_comm {G : Type*} [Group G] {g k : G} (h : g * k = 1) : k * g = 1 := by
  rw [mul_eq_one_iff_eq_inv.1 h, mul_inv_cancel]

theorem coeffOne_symm (a b : MonoidAlgebra R G) : coeffOne R G (a * b) = coeffOne R G (b * a) := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add x y hx hy => rw [add_mul, mul_add, map_add, map_add, hx, hy]
  | single g r =>
    induction b using MonoidAlgebra.induction_linear with
    | zero => simp
    | add x y hx hy => rw [add_mul, mul_add, map_add, map_add, hx, hy]
    | single k t =>
      rw [MonoidAlgebra.single_mul_single, MonoidAlgebra.single_mul_single, mul_comm t r]
      by_cases hg : g * k = 1
      · rw [hg, one_comm hg]
      · rw [coeffOne_ne R G hg, coeffOne_ne R G fun h => hg (one_comm h)]

theorem coeffOne_dual [Fintype G] : IsDual (coeffOne R G) Finset.univ
    (fun g : G => MonoidAlgebra.single g (1 : R)) fun g => MonoidAlgebra.single g⁻¹ 1 := by
  have e : ∀ a : MonoidAlgebra R G, ∑ g : G, a g • MonoidAlgebra.single g (1 : R) = a := fun a => by
    simp only [MonoidAlgebra.smul_single, smul_eq_mul, mul_one]
    exact Finsupp.univ_sum_single a
  refine ⟨fun b => ?_, fun a => ?_⟩
  · simp only [coeffOne_single_mul]; exact e b
  · have := e a
    refine Eq.trans (Fintype.sum_equiv (Equiv.inv G) _ _ fun g => ?_) this
    have h := coeffOne_mul_single R G a g⁻¹
    rw [inv_inv] at h
    rw [h]; rfl

/-- The group algebra of an infinite group has a normalised nondegenerate integral, and no Frobenius
copairing. -/
theorem no_copairing_of_infinite [Nontrivial R] [Infinite G] :
    coeffOne R G 1 = 1 ∧ (∀ a, (∀ b, coeffOne R G (a * b) = 0) → a = 0) ∧
      (∀ a, (∀ b, coeffOne R G (b * a) = 0) → a = 0) ∧
      ∀ (h : MonoidAlgebra R G →ₗ[R] R) (ι : Type*) (s : Finset ι) (x y : ι → MonoidAlgebra R G), ¬ IsDual h s x y := by
  refine ⟨by rw [MonoidAlgebra.one_def, coeffOne_one],
    fun a H => Finsupp.ext fun g => by rw [← coeffOne_mul_single, H]; rfl,
    fun a H => Finsupp.ext fun g => by rw [← coeffOne_single_mul, H]; rfl, fun h ι s x y d => ?_⟩
  haveI := finite_of_copairing d
  haveI : Module.Finite R (G →₀ R) := this
  exact not_finite_iff_infinite.2 ‹Infinite G› (Module.Finite.finite_basis (Finsupp.basisSingleOne (R := R) (ι := G)))

/-- Over every nonzero ring there is a Frobenius algebra whose two closures differ. -/
theorem exists_traces_differ [Nontrivial R] : ∃ K : (MonoidAlgebra R (Equiv.Perm (Fin 3)))ˣ,
    ¬ ∀ a : MonoidAlgebra R (Equiv.Perm (Fin 3)), (K : MonoidAlgebra R (Equiv.Perm (Fin 3))) ^ 2 * a = a * (K : _) ^ 2 := by
  let c : Equiv.Perm (Fin 3) := finRotate 3
  let u : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  refine ⟨Units.map (MonoidAlgebra.of R (Equiv.Perm (Fin 3)) : _ →* _) (toUnits c), fun H => ?_⟩
  have h := H (MonoidAlgebra.of R _ u)
  change MonoidAlgebra.of R _ c ^ 2 * _ = _ * MonoidAlgebra.of R _ c ^ 2 at h
  rw [← map_pow, ← map_mul, ← map_mul] at h
  exact absurd (MonoidAlgebra.of_injective h) (by decide)

end GroupAlgebra

section Truncated

open Polynomial

variable (R : Type*) [CommRing R] (n : ℕ)

/-- `R[x]/(xⁿ)`. -/
abbrev Trunc : Type _ := AdjoinRoot (X ^ n : R[X])

/-- The class of `x`. -/
noncomputable def rt : Trunc R n := AdjoinRoot.root _

theorem rt_pow : rt R n ^ n = 0 := by
  have h := AdjoinRoot.eval₂_root (X ^ n : R[X])
  rwa [eval₂_X_pow] at h

/-- Every element is `∑ a_k x^k`, and the coefficients are linear functionals with `coeff_j (x^k) = δ`. -/
theorem exists_coeff [Nontrivial R] : ∃ c : ℕ → (Trunc R n →ₗ[R] R),
    (∀ a, ∑ k ∈ Finset.range n, c k a • rt R n ^ k = a) ∧
      ∀ j k, j < n → k < n → c j (rt R n ^ k) = if k = j then 1 else 0 := by
  have hm : (X ^ n : R[X]).Monic := monic_X_pow n
  refine ⟨fun k => lcoeff R k ∘ₗ AdjoinRoot.modByMonicHom hm, fun a => ?_, fun j k hj hk => ?_⟩
  · have hd : (AdjoinRoot.modByMonicHom hm a).natDegree < n ∨ n = 0 := by
      rcases Nat.eq_zero_or_pos n with h | h
      · exact Or.inr h
      · left
        obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective a
        rw [AdjoinRoot.modByMonicHom_mk]
        have := natDegree_modByMonic_lt p hm (by
          intro h1
          have := congrArg natDegree h1
          rw [natDegree_X_pow, natDegree_one] at this
          omega)
        rwa [natDegree_X_pow] at this
    have h1 := AdjoinRoot.mk_leftInverse hm a
    rcases hd with hd | rfl
    · conv_rhs => rw [← h1, (AdjoinRoot.modByMonicHom hm a).as_sum_range' n hd]
      rw [map_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, AdjoinRoot.mk_X, AdjoinRoot.mk_C, Algebra.smul_def]
      rfl
    · haveI : Subsingleton (Trunc R 0) := by
        refine subsingleton_of_zero_eq_one ?_
        have := rt_pow R 0
        rw [pow_zero] at this; exact this.symm
      exact Subsingleton.elim _ _
  · have e : rt R n ^ k = AdjoinRoot.mk (X ^ n) (X ^ k) := by rw [map_pow, AdjoinRoot.mk_X]; rfl
    rw [e, LinearMap.comp_apply, AdjoinRoot.modByMonicHom_mk, (modByMonic_eq_self_iff hm).2 (by
      rw [degree_X_pow, degree_X_pow]; exact_mod_cast hk), lcoeff_apply, coeff_X_pow]
    simp [eq_comm]

/-- `R[x]/(xⁿ)` with the top coefficient is a symmetric Frobenius algebra; `x` is a nonzero nilpotent,
so the ring is not semisimple. -/
theorem trunc_not_semisimple [Nontrivial R] (hn : 2 ≤ n) :
    (∃ l : Trunc R n →ₗ[R] R, (∀ a : ℕ → R, l (∑ k ∈ Finset.range n, a k • rt R n ^ k) = a (n - 1)) ∧
      (∀ a b, l (a * b) = l (b * a)) ∧
      IsDual l (Finset.range n) (fun k => rt R n ^ k) fun k => rt R n ^ (n - 1 - k)) ∧
    rt R n ≠ 0 ∧ rt R n ^ n = 0 ∧ ¬ IsSemisimpleRing (Trunc R n) := by
  obtain ⟨c, h1, h2⟩ := exists_coeff R n
  have top : ∀ k, c (n - 1) (rt R n ^ k) = if k = n - 1 then 1 else 0 := fun k => by
    by_cases hk : k < n
    · exact h2 _ _ (by omega) hk
    · rw [if_neg (by omega), show k = n + (k - n) by omega, pow_add, rt_pow, zero_mul, map_zero]
  have hv : ∀ a : ℕ → R, c (n - 1) (∑ k ∈ Finset.range n, a k • rt R n ^ k) = a (n - 1) := fun a => by
    simp only [map_sum, map_smul, top, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq' , if_pos (Finset.mem_range.2 (by omega))]
  have hx : ∀ b, ∀ k ∈ Finset.range n, c (n - 1) (rt R n ^ (n - 1 - k) * b) = c k b := fun b k hk => by
    have hk := Finset.mem_range.1 hk
    conv_lhs => rw [← h1 b]
    conv_rhs => rw [← h1 b]
    simp only [Finset.mul_sum, mul_smul_comm, ← pow_add, map_sum, map_smul]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj := Finset.mem_range.1 hj
    rw [top, h2 _ _ hk hj]
    congr 1
    exact if_congr (by omega) rfl rfl
  have hne : rt R n ≠ 0 := fun e => by
    have := h2 1 1 (by omega) (by omega)
    rw [pow_one, e, map_zero, if_pos rfl] at this
    exact zero_ne_one this
  refine ⟨⟨c (n - 1), hv, fun a b => by rw [mul_comm], fun b => ?_, fun a => ?_⟩, hne, rt_pow R n, fun hs => ?_⟩
  · rw [Finset.sum_congr rfl fun k hk => by rw [hx b k hk]]; exact h1 b
  · conv_rhs => rw [← h1 a, ← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' := Finset.mem_range.1 hk
    have := hx a (n - 1 - k) (Finset.mem_range.2 (by omega))
    rw [show n - 1 - (n - 1 - k) = k by omega, mul_comm] at this
    rw [this]
  · haveI : IsReduced (Trunc R n) := inferInstance
    exact hne (IsReduced.eq_zero _ ⟨n, rt_pow R n⟩)

end Truncated

/-- **Every statement of the remark on the axioms.** Let `R` be a commutative ring.

1. In every balanced braided monoidal category, a Hopf–Haar object `A` whose unit satisfies
   `Δη = η ⊗ η` and `εη = 1` gives a universe with the frame coaction `x ↦ 1 ⊗ x`; its convolution
   action is `∫ ⊗ X`.
2. The length-first order on words is well-founded, and the alphabetical order is not.
3. Let `h` be a form on an `R`-algebra `A` with dual bases and `h(ab) = h(b ν(a))`. The left and right
   closures agree on all endomorphisms exactly when `ν² = id`.
4. If `h` is symmetric and `K` is a unit of `A`, then `a ↦ h(Ka)` has dual bases, its `ν` is
   conjugation by `K`, and its closures agree on all endomorphisms exactly when `K²` is central.
   Over every nonzero `R` they differ for some unit `K` of the group algebra of `S₃`.
5. If `A` has a form with dual bases, it is a finite `R`-module. The group algebra of an infinite group
   over a nonzero `R` has a normalised form that is nondegenerate on both sides, but no form with
   dual bases.
6. For `n ≥ 2` and `R` nonzero, `R[x]/(xⁿ)` with the top coefficient as form is symmetric and has the
   dual bases `x^k`, `x^{n-1-k}`; it has the nonzero nilpotent element `x` and is not semisimple. -/
theorem axiom_independence_every_item :
    (∀ (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C]
      [QOU.BraidKnot.Balanced.BalancedCategory C] (H : HopfHaarData C)
      (h : H.unit ≫ H.comul = (λ_ (𝟙_ C)).inv ≫ (H.unit ⊗ₘ H.unit)) (h' : H.unit ≫ H.counit = 𝟙 _),
      ∃ U : RingFreeQuantumUniverse, U =
        { C := C, hopfHaar := H, aetherCoaction := trivialCoaction H.unit
          coaction_coassoc := trivial_coassoc _ _ h, coaction_counit := trivial_counit _ _ h' } ∧
        ∀ X : C, (H.obj ◁ (trivialCoaction H.unit).app X) ≫ (α_ H.obj H.obj X).inv ≫ (H.ev ▷ X) ≫
          (λ_ X).hom = (H.haarIntegral ▷ X) ≫ (λ_ X).hom) ∧
    (WellFounded QOU.GrobnerShirshov.degLexNat ∧ ¬ WellFounded ((· < ·) : List ℕ → List ℕ → Prop)) ∧
    (∀ (R A ι : Type*) [CommRing R] [Ring A] [Algebra R A] (h : A →ₗ[R] R) (s : Finset ι) (x y : ι → A),
      IsDual h s x y → ∀ ν : A →ₗ[R] A, (∀ a b, h (a * b) = h (b * ν a)) →
        ((∀ f : A →ₗ[R] A, ∑ i ∈ s, h (f (x i) * y i) = ∑ i ∈ s, h (x i * f (y i))) ↔
          ∀ a, ν (ν a) = a)) ∧
    ((∀ (R A ι : Type*) [CommRing R] [Ring A] [Algebra R A] (h : A →ₗ[R] R) (s : Finset ι) (x y : ι → A),
      IsDual h s x y → (∀ a b, h (a * b) = h (b * a)) → ∀ K : Aˣ,
        IsDual (h ∘ₗ LinearMap.mulLeft R (K : A)) s x (fun i => ((K⁻¹ : Aˣ) : A) * y i) ∧
        (∀ a b, h (K * (a * b)) = h (K * (b * (K * a * ((K⁻¹ : Aˣ) : A))))) ∧
        ((∀ f : A →ₗ[R] A, ∑ i ∈ s, h (K * (f (x i) * (((K⁻¹ : Aˣ) : A) * y i))) =
          ∑ i ∈ s, h (K * (x i * f (((K⁻¹ : Aˣ) : A) * y i)))) ↔
            ∀ a : A, (K : A) ^ 2 * a = a * (K : A) ^ 2)) ∧
      ∀ (R : Type*) [CommRing R] [Nontrivial R],
        IsDual (coeffOne R (Equiv.Perm (Fin 3))) Finset.univ
          (fun g => MonoidAlgebra.single g (1 : R)) (fun g => MonoidAlgebra.single g⁻¹ 1) ∧
        (∀ a b, coeffOne R (Equiv.Perm (Fin 3)) (a * b) = coeffOne R _ (b * a)) ∧
        ∃ K : (MonoidAlgebra R (Equiv.Perm (Fin 3)))ˣ, ¬ ∀ a : MonoidAlgebra R (Equiv.Perm (Fin 3)),
          (K : MonoidAlgebra R (Equiv.Perm (Fin 3))) ^ 2 * a = a * (K : _) ^ 2) ∧
    ((∀ (R A ι : Type*) [CommRing R] [Ring A] [Algebra R A] (h : A →ₗ[R] R) (s : Finset ι) (x y : ι → A),
      IsDual h s x y → Module.Finite R A) ∧
      ∀ (R G ι : Type*) [CommRing R] [Nontrivial R] [Group G] [Infinite G],
        coeffOne R G 1 = 1 ∧ (∀ a, (∀ b, coeffOne R G (a * b) = 0) → a = 0) ∧
          (∀ a, (∀ b, coeffOne R G (b * a) = 0) → a = 0) ∧
          ∀ (h : MonoidAlgebra R G →ₗ[R] R) (s : Finset ι) (x y : ι → MonoidAlgebra R G),
            ¬ IsDual h s x y) ∧
    ∀ (R : Type*) [CommRing R] [Nontrivial R] (n : ℕ), 2 ≤ n →
      (∃ l : Trunc R n →ₗ[R] R, (∀ a : ℕ → R, l (∑ k ∈ Finset.range n, a k • rt R n ^ k) = a (n - 1)) ∧
        (∀ a b, l (a * b) = l (b * a)) ∧
        IsDual l (Finset.range n) (fun k => rt R n ^ k) fun k => rt R n ^ (n - 1 - k)) ∧
      rt R n ≠ 0 ∧ rt R n ^ n = 0 ∧ ¬ IsSemisimpleRing (Trunc R n) :=
  ⟨fun _ _ _ _ _ H h h' => trivial_coaction H h h', ⟨QOU.GrobnerShirshov.degLexNat_wf, lex_not_wf⟩,
    fun _ _ _ _ _ _ _ _ _ _ d ν hν => traces_agree_iff d ν hν,
    ⟨fun _ _ _ _ _ _ _ _ _ _ d hs K => twisted_traces_agree_iff d hs K,
      fun R _ _ => ⟨coeffOne_dual R _, coeffOne_symm R _, exists_traces_differ R⟩⟩,
    ⟨fun _ _ _ _ _ _ _ _ _ _ d => finite_of_copairing d, fun R G _ _ _ _ _ =>
      let t := no_copairing_of_infinite R G
      ⟨t.1, t.2.1, t.2.2.1, fun h s x y => t.2.2.2 h _ s x y⟩⟩,
    fun R _ _ n hn => trunc_not_semisimple R n hn⟩

end TwistedFrobeniusHopf.AxiomIndependence
