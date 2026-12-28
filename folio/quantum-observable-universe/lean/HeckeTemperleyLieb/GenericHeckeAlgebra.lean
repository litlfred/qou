import HeckeTemperleyLieb.Matsumoto
import HeckeTemperleyLieb.TwFromMatsumoto
import HeckeTemperleyLieb.IwahoriHeckeAlgebra

/-!
# The generic Hecke algebra of a Coxeter system, with unequal parameters

Let `(W, S)` be a Coxeter system with matrix `M`, `R` a commutative ring, and `a, b : B → R` two
families of parameters, one pair for every simple reflection. `GenericHecke R a b M` is the
`R`-algebra with generators `T_i` and relations

  `T_i T_i = a_i T_i + b_i`,  `T_i T_j T_i ⋯ = T_j T_i T_j ⋯` (`M i j` factors on each side).

Special cases: `a = q − 1`, `b = q` is the Iwahori normalisation; `a_i = v_i − v_i⁻¹`, `b = 1` is
the normalisation of Lusztig, where `v_i = v ^ L(s_i)` for a weight function `L`.

## What is proved

* `lift`, `hom_ext`: the universal property.
* `Tw_wordProd`: the product of the generators along a reduced word of `w` depends only on `w`
  (Matsumoto's theorem, `QOU.IwahoriHecke.Matsumoto.matsumoto'`).
* `Tw_mul_T_up`, `Tw_mul_T_down`: the multiplication rule.
* `span_Tw`: the `T_w` span the algebra. No condition on the parameters is needed.

That the `T_w` are linearly independent, when conjugate simple reflections have equal parameters,
is `QOU.IwahoriHecke.Generic.basisTw` in `HeckeTemperleyLieb.GenericHeckeBasis`.

Base ring: any commutative ring, any parameters.

-- Ref: [bourbaki1968] Ch. IV §2, Ex. 23
-- Ref: [geckpfeiffer2000] §4.4
-- Ref: [lusztig2003] Ch. 3
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.Generic

open QOU.MathlibExt.IwahoriHecke (altProd altProd_zero altProd_succ map_altProd)
open QOU.IwahoriHecke.BraidWord QOU.IwahoriHecke.TwMatsumoto

universe u v w

/-! ## The algebra -/

section Presentation

variable (R : Type v) [CommRing R] {B : Type u} (a b : B → R) (M : B → B → ℕ)

/-- The defining relations: the quadratic relation with parameters `a i`, `b i`, and the braid
relations of `M`. -/
inductive Rel : FreeAlgebra R B → FreeAlgebra R B → Prop
  | quadratic (i : B) :
      Rel (FreeAlgebra.ι R i * FreeAlgebra.ι R i)
          (a i • FreeAlgebra.ι R i + b i • (1 : FreeAlgebra R B))
  | braid (i j : B) :
      Rel (altProd (FreeAlgebra.ι R i) (FreeAlgebra.ι R j) (M i j))
          (altProd (FreeAlgebra.ι R j) (FreeAlgebra.ι R i) (M j i))

/-- **The generic Hecke algebra** with parameters `a`, `b`. -/
def GenericHecke : Type max u v := RingQuot (Rel R a b M)

noncomputable instance : Ring (GenericHecke R a b M) :=
  inferInstanceAs (Ring (RingQuot (Rel R a b M)))

noncomputable instance : Algebra R (GenericHecke R a b M) :=
  inferInstanceAs (Algebra R (RingQuot (Rel R a b M)))

/-- The generator `T_i`. -/
noncomputable def T (i : B) : GenericHecke R a b M :=
  RingQuot.mkAlgHom R (Rel R a b M) (FreeAlgebra.ι R i)

/-- **The quadratic relation**: `T_i T_i = a_i T_i + b_i`. -/
theorem T_mul_T (i : B) :
    T R a b M i * T R a b M i = a i • T R a b M i + b i • (1 : GenericHecke R a b M) := by
  have h := RingQuot.mkAlgHom_rel R (Rel.quadratic (R := R) (a := a) (b := b) (M := M) i)
  rwa [map_mul, map_add, map_smul, map_smul, map_one] at h

/-- **The braid relation.** -/
theorem T_braid (i j : B) :
    altProd (T R a b M i) (T R a b M j) (M i j) = altProd (T R a b M j) (T R a b M i) (M j i) := by
  have h := RingQuot.mkAlgHom_rel R (Rel.braid (R := R) (a := a) (b := b) (M := M) i j)
  rwa [map_altProd, map_altProd] at h

/-- A family in an `R`-algebra that satisfies the relations. -/
structure IsHeckeFamily {A : Type w} [Ring A] [Algebra R A] (t : B → A) : Prop where
  /-- The quadratic relation. -/
  quadratic : ∀ i, t i * t i = a i • t i + b i • (1 : A)
  /-- The braid relation. -/
  braid : ∀ i j, altProd (t i) (t j) (M i j) = altProd (t j) (t i) (M j i)

/-- The generators satisfy the relations. -/
theorem isHeckeFamily_T : IsHeckeFamily R a b M (T R a b M) :=
  ⟨T_mul_T R a b M, T_braid R a b M⟩

variable {a b M}

/-- **Existence**: a family that satisfies the relations extends to an algebra map. -/
noncomputable def lift {A : Type w} [Ring A] [Algebra R A] {t : B → A}
    (ht : IsHeckeFamily R a b M t) : GenericHecke R a b M →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R t, by
    intro x y h
    induction h with
    | quadratic i =>
        simpa only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
          using ht.quadratic i
    | braid i j =>
        rw [map_altProd, map_altProd, FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply]
        exact ht.braid i j⟩

@[simp] theorem lift_T {A : Type w} [Ring A] [Algebra R A] {t : B → A}
    (ht : IsHeckeFamily R a b M t) (i : B) : lift R ht (T R a b M i) = t i := by
  show RingQuot.liftAlgHom R _ (RingQuot.mkAlgHom R (Rel R a b M) (FreeAlgebra.ι R i)) = t i
  rw [RingQuot.liftAlgHom_mkAlgHom_apply]
  simp

/-- **Uniqueness**: algebra maps that agree on the generators are equal. -/
theorem hom_ext {A : Type w} [Ring A] [Algebra R A] {φ ψ : GenericHecke R a b M →ₐ[R] A}
    (h : ∀ i : B, φ (T R a b M i) = ψ (T R a b M i)) : φ = ψ := by
  have hcomp : φ.comp (RingQuot.mkAlgHom R (Rel R a b M))
      = ψ.comp (RingQuot.mkAlgHom R (Rel R a b M)) := by
    apply FreeAlgebra.hom_ext
    funext i
    simpa [T] using h i
  apply AlgHom.ext
  intro x
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel R a b M) x
  exact congrArg (fun α : FreeAlgebra R B →ₐ[R] A => α y) hcomp

/-- The generators generate the algebra. -/
theorem adjoin_range_T : Algebra.adjoin R (Set.range (T R a b M)) = ⊤ := by
  let mkH : FreeAlgebra R B →ₐ[R] GenericHecke R a b M := RingQuot.mkAlgHom R (Rel R a b M)
  have hrange : Set.range (T R a b M) = mkH '' Set.range (FreeAlgebra.ι R) := by
    rw [← Set.range_comp]; rfl
  rw [hrange, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top,
    AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R _

end Presentation

/-! ## Products along words -/

section Words

variable {A : Type w} [Monoid A] {B : Type u} (t : B → A)

/-- The product along an alternating word is the alternating product. -/
theorem prod_map_altWord (n : ℕ) (i j : B) :
    ((altWord i j n).map t).prod = altProd (t i) (t j) n := by
  induction n generalizing i j with
  | zero => rfl
  | succ n ih => rw [altWord_succ, List.map_cons, List.prod_cons, ih, altProd_succ]

/-- For a family that satisfies the braid relations, braid-equivalent words have equal products. -/
theorem prod_map_eq_of_braidEquiv {M : B → B → ℕ}
    (hb : ∀ i j, altProd (t i) (t j) (M i j) = altProd (t j) (t i) (M j i)) {l l' : List B}
    (h : BraidEquiv M l l') : (l.map t).prod = (l'.map t).prod := by
  induction h with
  | refl => rfl
  | tail _ hstep ih =>
    rw [ih]
    cases hstep with
    | move l₁ l₂ i j =>
      simp only [List.map_append, List.prod_append, prod_map_altWord, hb i j]

end Words

/-! ## The elements `T_w` -/

section Tw

variable {B : Type u} {W : Type w} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {R : Type v} [CommRing R] (a b : B → R)

/-- The generic Hecke algebra of the matrix of a Coxeter system. -/
abbrev H (M : CoxeterMatrix B) := GenericHecke R a b (fun i j => M i j)

/-- The generator `T_i` of `H a b M`. -/
noncomputable abbrev gen (M : CoxeterMatrix B) (i : B) : H a b M := T R a b (fun i j => M i j) i

/-- `T_w`: the product of the generators along a reduced word of `w`. -/
noncomputable def Tw (x : W) : H a b M := ((redWord cs x).map (gen a b M)).prod

/-- **`T_w` is well defined**: it is the product along every reduced word of `w`. -/
theorem Tw_wordProd {l : List B} (hl : cs.IsReduced l) :
    Tw cs a b (cs.wordProd l) = (l.map (gen a b M)).prod :=
  prod_map_eq_of_braidEquiv _ (T_braid R a b _)
    (QOU.IwahoriHecke.Matsumoto.matsumoto' cs (redWord_isReduced cs _) hl
      (wordProd_redWord cs (cs.wordProd l)))

/-- `T_1 = 1`. -/
@[simp] theorem Tw_one : Tw cs a b (1 : W) = 1 := by
  simpa using Tw_wordProd cs a b (l := []) (by simp [CoxeterSystem.IsReduced])

/-- `T_{s_i} = T_i`. -/
theorem Tw_simple (i : B) : Tw cs a b (cs.simple i) = gen a b M i := by
  have hred : cs.IsReduced [i] := by simp [CoxeterSystem.IsReduced, cs.length_simple]
  simpa using Tw_wordProd cs a b hred

/-- **Ascent**: `T_w T_i = T_{w s_i}` when `ℓ(w s_i) = ℓ(w) + 1`. -/
theorem Tw_mul_T_up (x : W) (i : B) (h : cs.length (x * cs.simple i) = cs.length x + 1) :
    Tw cs a b x * gen a b M i = Tw cs a b (x * cs.simple i) := by
  have hprod : cs.wordProd (redWord cs x ++ [i]) = x * cs.simple i := by
    rw [cs.wordProd_append, cs.wordProd_singleton, wordProd_redWord]
  have hred : cs.IsReduced (redWord cs x ++ [i]) := by
    have hx := redWord_isReduced cs x
    rw [CoxeterSystem.IsReduced, wordProd_redWord] at hx
    rw [CoxeterSystem.IsReduced, hprod, h, List.length_append, List.length_singleton, hx]
  rw [← hprod, Tw_wordProd cs a b hred, Tw]
  simp

/-- **Descent**: `T_w T_i = a_i T_w + b_i T_{w s_i}` when `ℓ(w s_i) + 1 = ℓ(w)`. -/
theorem Tw_mul_T_down (x : W) (i : B) (h : cs.length (x * cs.simple i) + 1 = cs.length x) :
    Tw cs a b x * gen a b M i = a i • Tw cs a b x + b i • Tw cs a b (x * cs.simple i) := by
  have hinv : x * cs.simple i * cs.simple i = x := by
    rw [mul_assoc, cs.simple_mul_simple_self, mul_one]
  have hup : Tw cs a b (x * cs.simple i) * gen a b M i = Tw cs a b x := by
    rw [Tw_mul_T_up cs a b _ i (by rw [hinv]; omega), hinv]
  rw [← hup, mul_assoc, T_mul_T, mul_add, mul_smul_comm, mul_smul_comm, mul_one, hup]

/-- The span of the `T_w` is closed under right multiplication by a generator. -/
theorem mul_T_mem {y : H a b M} (hy : y ∈ Submodule.span R (Set.range (Tw cs a b))) (i : B) :
    y * gen a b M i ∈ Submodule.span R (Set.range (Tw cs a b)) := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨x, rfl⟩ := hy
      rcases cs.length_mul_simple x i with h | h
      · rw [Tw_mul_T_up cs a b x i h]
        exact Submodule.subset_span ⟨_, rfl⟩
      · rw [Tw_mul_T_down cs a b x i h]
        exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
  | zero => simp
  | add y z _ _ hy hz => rw [add_mul]; exact Submodule.add_mem _ hy hz
  | smul c y _ hy => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hy

/-- **The `T_w` span the generic Hecke algebra**, for any parameters. -/
theorem span_Tw : Submodule.span R (Set.range (Tw cs a b)) = ⊤ := by
  let S : Subalgebra R (H a b M) :=
    { carrier := {y | ∀ x ∈ Submodule.span R (Set.range (Tw cs a b)),
        x * y ∈ Submodule.span R (Set.range (Tw cs a b))}
      mul_mem' := fun {y z} hy hz x hx => by rw [← mul_assoc]; exact hz _ (hy x hx)
      add_mem' := fun {y z} hy hz x hx => by
        rw [mul_add]; exact Submodule.add_mem _ (hy x hx) (hz x hx)
      algebraMap_mem' := fun c x hx => by
        rw [← Algebra.commutes, ← Algebra.smul_def]; exact Submodule.smul_mem _ _ hx }
  have hle : Algebra.adjoin R (Set.range (gen a b M)) ≤ S := by
    rw [Algebra.adjoin_le_iff]
    rintro _ ⟨i, rfl⟩ x hx
    exact mul_T_mem cs a b hx i
  rw [adjoin_range_T] at hle
  rw [eq_top_iff]
  intro y _
  have h1 : (1 : H a b M) ∈ Submodule.span R (Set.range (Tw cs a b)) := by
    rw [← Tw_one cs a b]; exact Submodule.subset_span ⟨_, rfl⟩
  simpa using hle Algebra.mem_top 1 h1

end Tw

end QOU.IwahoriHecke.Generic
