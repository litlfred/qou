import BraidKnotOctonion.MurphyRestricted
import HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
import Mathlib.RingTheory.Finiteness.Nakayama

/-!
# The simple modules of the Hecke algebra over any commutative ring

`R` is any commutative ring, `q ∈ R` a unit, `H = H_{n+1}(R, q)`. For a maximal ideal `𝔪` of `R` and
a partition `λ` that is restricted for `q mod 𝔪`, the module `D^λ` over `R / 𝔪` is a simple
`H`-module through `reduce 𝔪 : H_{n+1}(R, q) → H_{n+1}(R / 𝔪, q)`.

**`simple_classification_anyRing`**: every simple `H`-module is one of these, for exactly one pair
`(𝔪, λ)`.

A simple module `L` is finitely generated over `R`, because `H` is. So if `r ∈ R` does not kill `L`,
then `r L = L`, and Nakayama's lemma gives an element `t ≡ 1 (mod r)` that kills `L`. Hence the
annihilator `𝔪` of `L` in `R` is a maximal ideal. The kernel of `reduce 𝔪` is `𝔪 H`, by the basis
`T_w`, so `L` is a simple module over `H_{n+1}(R / 𝔪, q)`, and the classification over a field
applies.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, Theorem 6.3 and Theorem 7.6
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyRestricted

open HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
open QOU.BraidKnot.MurphySimple QOU.BraidKnot.MurphyGram QOU.BraidKnot.RowWords
open QOU.Hecke QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke

variable {R : Type*} [CommRing R] (q : R) (n : ℕ)

/-- Reduction of the coefficients modulo an ideal. -/
def reduce (I : Ideal R) :
    IwahoriHecke R q n →+* IwahoriHecke (R ⧸ I) (Ideal.Quotient.mk I q) n :=
  liftTwistedRingHom (Ideal.Quotient.mk I) q n (σ (R ⧸ I) (Ideal.Quotient.mk I q) n)
    { quadratic := fun i => by rw [σ_quadratic, map_sub, map_one]
      braid := fun i hi => σ_braid _ _ n i hi
      commute := fun i j h => σ_commute _ _ n i j h }

variable {q n}

theorem reduce_σ (I : Ideal R) (i : Fin n) :
    reduce q n I (σ R q n i) = σ (R ⧸ I) (Ideal.Quotient.mk I q) n i :=
  liftTwistedRingHom_σ _ _ _ _ _ i

theorem reduce_smul (I : Ideal R) (c : R) (a : IwahoriHecke R q n) :
    reduce q n I (c • a) = Ideal.Quotient.mk I c • reduce q n I a := by
  rw [Algebra.smul_def, map_mul, Algebra.smul_def]
  congr 1
  exact liftTwistedRingHom_algebraMap _ _ _ _ _ c

theorem reduce_surjective (I : Ideal R) : Function.Surjective (reduce q n I) := by
  intro a
  induction a using hecke_induction with
  | h1 => exact ⟨1, map_one _⟩
  | hσ i => exact ⟨_, reduce_σ I i⟩
  | hmul a b ha hb =>
      obtain ⟨a, rfl⟩ := ha; obtain ⟨b, rfl⟩ := hb; exact ⟨a * b, map_mul _ _ _⟩
  | hadd a b ha hb =>
      obtain ⟨a, rfl⟩ := ha; obtain ⟨b, rfl⟩ := hb; exact ⟨a + b, map_add _ _ _⟩
  | hsmul c a ha =>
      obtain ⟨a, rfl⟩ := ha
      obtain ⟨c, rfl⟩ := Ideal.Quotient.mk_surjective c
      exact ⟨c • a, reduce_smul I c a⟩

theorem reduce_Tw (I : Ideal R) (w : Equiv.Perm (Fin (n + 1))) :
    reduce q n I (Tw R q n w) = Tw (R ⧸ I) (Ideal.Quotient.mk I q) n w := by
  have h : ∀ (ω : List (Fin n)) (a : IwahoriHecke R q n) , reduce q n I (ω.foldl (fun h i => σ R q n i * h) a)
      = ω.foldl (fun h i => σ (R ⧸ I) (Ideal.Quotient.mk I q) n i * h) (reduce q n I a) := by
    intro ω
    induction ω with
    | nil => intro a; rfl
    | cons i ω ih => intro a; rw [List.foldl_cons, ih, map_mul, reduce_σ]; rfl
  rw [Tw, TwOf, h, map_one]; rfl

/-- The kernel of the reduction is `I·H`, in coordinates. -/
theorem repr_mem_of_reduce_eq_zero (I : Ideal R) {a : IwahoriHecke R q n} (ha : reduce q n I a = 0)
    (w : Equiv.Perm (Fin (n + 1))) : (basisTwOfField R q n).repr a w ∈ I := by
  have h1 : ∑ v, Ideal.Quotient.mk I ((basisTwOfField R q n).repr a v)
      • Tw (R ⧸ I) (Ideal.Quotient.mk I q) n v = 0 := by
    rw [← ha]
    conv_rhs => rw [← (basisTwOfField R q n).sum_repr a, map_sum]
    exact Finset.sum_congr rfl fun v _ => by rw [reduce_smul, coe_basisTwOfField, reduce_Tw]
  exact Ideal.Quotient.eq_zero_iff_mem.1
    (Fintype.linearIndependent_iff.1 (linearIndependent_Tw (R ⧸ I) (Ideal.Quotient.mk I q) n) _ h1 w)

/-! ### Simple modules -/

section Simple

variable {L : Type*} [AddCommGroup L] [Module (IwahoriHecke R q n) L]

/-- The scalars that kill `L`. -/
def scalarAnn (L : Type*) [AddCommGroup L] [Module (IwahoriHecke R q n) L] : Ideal R :=
  (Module.annihilator (IwahoriHecke R q n) L).comap (algebraMap R (IwahoriHecke R q n))

theorem mem_scalarAnn {r : R} : r ∈ scalarAnn (q := q) (n := n) L ↔
    ∀ x : L, algebraMap R (IwahoriHecke R q n) r • x = 0 := by
  rw [scalarAnn, Ideal.mem_comap, Module.mem_annihilator]

/-- **The scalars that kill a simple module form a maximal ideal.** -/
theorem scalarAnn_isMaximal [IsSimpleModule (IwahoriHecke R q n) L] :
    (scalarAnn (q := q) (n := n) L).IsMaximal := by
  letI : Module R L := Module.compHom L (algebraMap R (IwahoriHecke R q n))
  have hsm : ∀ (r : R) (x : L), r • x = algebraMap R (IwahoriHecke R q n) r • x := fun _ _ => rfl
  haveI := IsSimpleModule.nontrivial (IwahoriHecke R q n) L
  obtain ⟨v, hv⟩ := exists_ne (0 : L)
  have hfin : (⊤ : Submodule R L).FG := by
    let f : IwahoriHecke R q n →ₗ[R] L :=
      { toFun := fun a => a • v
        map_add' := fun a b => add_smul a b v
        map_smul' := fun r a => by
          rw [RingHom.id_apply, hsm, smul_smul, Algebra.smul_def] }
    have hf : Function.Surjective f := IsSimpleModule.toSpanSingleton_surjective _ hv
    haveI : Module.Finite R (IwahoriHecke R q n) := Module.Finite.of_basis (basisTwOfField R q n)
    exact (Module.Finite.of_surjective f hf).fg_top
  rw [Ideal.isMaximal_iff]
  refine ⟨fun h => hv ?_, fun J r hJ hr hrJ => ?_⟩
  · have := mem_scalarAnn.1 h v
    rwa [map_one, one_smul] at this
  · -- `r L = L`
    obtain ⟨x, hx⟩ : ∃ x : L, algebraMap R (IwahoriHecke R q n) r • x ≠ 0 := by
      by_contra hc; push_neg at hc; exact hr (mem_scalarAnn.2 hc)
    have hle : (⊤ : Submodule R L) ≤ Ideal.span {r} • (⊤ : Submodule R L) := by
      intro y _
      obtain ⟨a, ha⟩ := IsSimpleModule.toSpanSingleton_surjective (IwahoriHecke R q n) hx y
      have h1 : y = r • (a • x) := by
        rw [← ha, hsm, smul_smul, Algebra.commutes, ← smul_smul]; rfl
      rw [h1]
      exact Submodule.smul_mem_smul (Ideal.mem_span_singleton_self r) trivial
    obtain ⟨t, ht, ht0⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul
      (Ideal.span {r}) ⊤ hfin hle
    have h2 : t ∈ J := hJ (mem_scalarAnn.2 fun x => ht0 x trivial)
    have h3 : t - 1 ∈ J := (Ideal.span_singleton_le_iff_mem J).2 hrJ ht
    simpa using sub_mem h2 h3

/-- What `reduce` sends to `0` kills `L`. -/
theorem smul_eq_zero_of_reduce {a : IwahoriHecke R q n}
    (ha : reduce q n (scalarAnn (q := q) (n := n) L) a = 0) (x : L) : a • x = 0 := by
  rw [← (basisTwOfField R q n).sum_repr a, Finset.sum_smul]
  refine Finset.sum_eq_zero fun w _ => ?_
  rw [Algebra.smul_def, mul_smul]
  exact mem_scalarAnn.1 (repr_mem_of_reduce_eq_zero _ ha w) _

end Simple

variable [Invertible q]

/-- The image of `q` in a quotient is a unit. -/
instance invertibleMk (I : Ideal R) : Invertible (Ideal.Quotient.mk I q) :=
  Invertible.map (Ideal.Quotient.mk I) q

/-- `D^λ` over `R / 𝔪`. -/
def simpleAt (q : R) [Invertible q] (𝔪 : Ideal R) (p : Nat.Partition (n + 1)) : Type _ :=
  simpleHead (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) p

noncomputable instance (𝔪 : Ideal R) (p : Nat.Partition (n + 1)) : AddCommGroup (simpleAt q 𝔪 p) :=
  Submodule.Quotient.addCommGroup (radical (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) p)

noncomputable instance (𝔪 : Ideal R) (p : Nat.Partition (n + 1)) :
    Module (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) (simpleAt q 𝔪 p) :=
  Submodule.Quotient.module (radical (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) p)

/-- **The simple modules of `H_{n+1}(R, q)`, for any commutative ring `R` and any unit `q`.** They are
the `D^λ` over `R / 𝔪`, for `𝔪` a maximal ideal of `R` and `λ` restricted for `q mod 𝔪`; and
different pairs `(𝔪, λ)` give non-isomorphic modules. The algebra acts on `D^λ` through
`reduce 𝔪`. -/
theorem simple_classification_anyRing :
    (∀ (𝔪 : Ideal R) [𝔪.IsMaximal] (p : Nat.Partition (n + 1)),
      Restricted (Ideal.Quotient.mk 𝔪 q) p →
      Nontrivial (simpleAt q 𝔪 p) ∧ ∀ x y : simpleAt q 𝔪 p, x ≠ 0 →
        ∃ a : IwahoriHecke R q n, reduce q n 𝔪 a • x = y) ∧
    (∀ (𝔪 𝔪' : Ideal R) [𝔪.IsMaximal] [𝔪'.IsMaximal] (p r : Nat.Partition (n + 1)),
      Restricted (Ideal.Quotient.mk 𝔪 q) p → Restricted (Ideal.Quotient.mk 𝔪' q) r →
      (∃ e : simpleAt q 𝔪 p ≃+ simpleAt q 𝔪' r, ∀ (a : IwahoriHecke R q n) x,
        e (reduce q n 𝔪 a • x) = reduce q n 𝔪' a • e x) → 𝔪 = 𝔪' ∧ p = r) ∧
    (∀ (L : Type*) [AddCommGroup L] [Module (IwahoriHecke R q n) L],
      IsSimpleModule (IwahoriHecke R q n) L →
      ∃ (𝔪 : Ideal R) (_ : 𝔪.IsMaximal) (p : Nat.Partition (n + 1)),
        Restricted (Ideal.Quotient.mk 𝔪 q) p ∧
        ∃ e : simpleAt q 𝔪 p ≃+ L, ∀ (a : IwahoriHecke R q n) x,
          e (reduce q n 𝔪 a • x) = a • e x) := by
  have hF : ∀ (𝔪 : Ideal R) [𝔪.IsMaximal], IsField (R ⧸ 𝔪) := fun 𝔪 _ =>
    (Ideal.Quotient.maximal_ideal_iff_isField_quotient 𝔪).1 inferInstance
  have hS : ∀ (𝔪 : Ideal R) [𝔪.IsMaximal] (p : Nat.Partition (n + 1)),
      Restricted (Ideal.Quotient.mk 𝔪 q) p →
      IsSimpleModule (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) (simpleAt q 𝔪 p) :=
    fun 𝔪 _ p hp => (simple_classification.{_, 0} (n := n) (hF 𝔪)).1 p hp
  refine ⟨fun 𝔪 _ p hp => ?_, fun 𝔪 𝔪' _ _ p r hp hr => ?_, fun L _ _ hL => ?_⟩
  · haveI := hS 𝔪 p hp
    refine ⟨IsSimpleModule.nontrivial (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) _,
      fun x y hx => ?_⟩
    obtain ⟨b, hb⟩ := IsSimpleModule.toSpanSingleton_surjective
      (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) hx y
    obtain ⟨a, rfl⟩ := reduce_surjective 𝔪 b
    exact ⟨a, hb⟩
  · rintro ⟨e, he⟩
    haveI := hS 𝔪' r hr
    haveI := IsSimpleModule.nontrivial (IwahoriHecke (R ⧸ 𝔪') (Ideal.Quotient.mk 𝔪' q) n)
      (simpleAt q 𝔪' r)
    have hle : 𝔪 ≤ 𝔪' := by
      intro c hc
      by_contra hc'
      obtain ⟨y, hy⟩ := exists_ne (0 : simpleAt q 𝔪' r)
      obtain ⟨x, rfl⟩ := e.surjective y
      have h1 := he (c • 1) x
      rw [reduce_smul, reduce_smul, map_one, map_one, Ideal.Quotient.eq_zero_iff_mem.2 hc,
        zero_smul, zero_smul, map_zero, Algebra.smul_def, mul_one] at h1
      obtain ⟨d, hd⟩ := (hF 𝔪').mul_inv_cancel
        (fun h => hc' (Ideal.Quotient.eq_zero_iff_mem.1 h) : Ideal.Quotient.mk 𝔪' c ≠ 0)
      refine hy ?_
      calc e x = (algebraMap (R ⧸ 𝔪') (IwahoriHecke (R ⧸ 𝔪') (Ideal.Quotient.mk 𝔪' q) n) d
              * algebraMap _ _ (Ideal.Quotient.mk 𝔪' c)) • e x := by
            rw [← map_mul, mul_comm, hd, map_one, one_smul]
        _ = 0 := by rw [mul_smul, ← h1, smul_zero]
    obtain rfl : 𝔪 = 𝔪' := Ideal.IsMaximal.eq_of_le inferInstance (Ideal.IsPrime.ne_top inferInstance) hle
    let e' : simpleAt q 𝔪 p ≃ₗ[IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n] simpleAt q 𝔪 r :=
      e.toLinearEquiv fun b x => by
        obtain ⟨a, rfl⟩ := reduce_surjective 𝔪 b
        exact he a x
    exact ⟨rfl, (simple_classification.{_, 0} (n := n) (hF 𝔪)).2.1 p r hp hr ⟨e'⟩⟩
  · let 𝔪 : Ideal R := scalarAnn (q := q) (n := n) L
    haveI hm : 𝔪.IsMaximal := scalarAnn_isMaximal
    let g : IwahoriHecke R q n →+* AddMonoid.End L := Module.toAddMonoidEnd _ L
    let g' : IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n →+* AddMonoid.End L :=
      RingHom.liftOfSurjective (reduce q n 𝔪) (reduce_surjective 𝔪) ⟨g, fun a ha => by
        rw [RingHom.mem_ker] at ha ⊢
        exact AddMonoidHom.ext fun x => smul_eq_zero_of_reduce ha x⟩
    have hg : ∀ a, g' (reduce q n 𝔪 a) = g a := fun a =>
      RingHom.liftOfRightInverse_comp_apply _ _ _ _ a
    letI : Module (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) L := Module.compHom L g'
    have hact : ∀ (a : IwahoriHecke R q n) (x : L), reduce q n 𝔪 a • x = a • x := fun a x =>
      DFunLike.congr_fun (hg a) x
    haveI := IsSimpleModule.nontrivial (IwahoriHecke R q n) L
    have hL' : IsSimpleModule (IwahoriHecke (R ⧸ 𝔪) (Ideal.Quotient.mk 𝔪 q) n) L :=
      isSimpleModule_iff_toSpanSingleton_surjective.2 ⟨inferInstance, fun x hx y => by
        obtain ⟨a, ha⟩ := IsSimpleModule.toSpanSingleton_surjective (IwahoriHecke R q n) hx y
        exact ⟨reduce q n 𝔪 a, (hact a x).trans ha⟩⟩
    obtain ⟨p, hp, ⟨e⟩⟩ := (simple_classification (n := n) (hF 𝔪)).2.2 L hL'
    refine ⟨𝔪, hm, p, hp, e.toAddEquiv, fun a x => ?_⟩
    exact (e.map_smul _ x).trans (hact a (e x))

end QOU.BraidKnot.MurphyRestricted
