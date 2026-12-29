import MathlibExt.QuantumExterior.Relations
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# The quantum exterior algebra by words

The algebra `QExt q n m` is a quotient of the free module on the words in the letters `(i, j)`. This
file identifies the kernel: it is spanned by the elements `u r v` with `r` one of the quadratic
relations (`wordMap_eq_zero_iff`). The relations are homogeneous, so a combination of words of
length `K` is zero in the algebra exactly when it is a combination of the `u r v` of length `K`
(`wordMap_eq_zero_iff_length`). This describes the part of degree `K` as the quotient of the
`K`-th tensor power of `R^n ⊗ R^m` by the sum of the relations in the places `i, i+1`.

**Proof.** The generators act on the quotient of the words by the `u r v` through `w ↦ (i, j) w`, and
these operators satisfy the relations. The action on the empty word inverts the natural map.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

open Finsupp

variable {R : Type*} [CommRing R] (q : Rˣ) {n m : ℕ}

/-- The quadratic relations, as combinations of words of length two. -/
inductive Quad : ((Fin n × Fin m) × (Fin n × Fin m) →₀ R) → Prop
  | sq (i j) : Quad (single ((i, j), (i, j)) 1)
  | col {i l} (j) (h : i < l) : Quad (single ((i, j), (l, j)) 1 + (q : R) • single ((l, j), (i, j)) 1)
  | row (i) {j p} (h : j < p) : Quad (single ((i, j), (i, p)) 1 + (q : R) • single ((i, p), (i, j)) 1)
  | comm {i l j p} (h : i < l) (h' : j < p) :
      Quad (single ((i, j), (l, p)) 1 + single ((l, p), (i, j)) 1)
  | cross {i l j p} (h : i < l) (h' : p < j) :
      Quad (single ((i, j), (l, p)) 1 + single ((l, p), (i, j)) 1
        - ((q : R) - ((q⁻¹ : Rˣ) : R)) • single ((i, p), (l, j)) 1)

variable (R n m) in
/-- The free module on the words. -/
abbrev Words := List (Fin n × Fin m) →₀ R

/-- The element `u r v`. -/
noncomputable def place (u v : List (Fin n × Fin m)) :
    ((Fin n × Fin m) × (Fin n × Fin m) →₀ R) →ₗ[R] Words R n m :=
  Finsupp.lmapDomain R R fun p => u ++ p.1 :: p.2 :: v

variable (n m) in
/-- The combinations of the elements `u r v`. -/
noncomputable def relSpan : Submodule R (Words R n m) :=
  Submodule.span R {x | ∃ u v r, Quad q r ∧ x = place u v r}

/-- The word with one more letter on the left. -/
noncomputable def consMap (a : Fin n × Fin m) : Words R n m →ₗ[R] Words R n m :=
  Finsupp.lmapDomain R R (List.cons a)

theorem consMap_single (a : Fin n × Fin m) (w : List (Fin n × Fin m)) (r : R) :
    consMap a (single w r) = single (a :: w) r := by simp [consMap]

theorem consMap_place (a : Fin n × Fin m) (u v : List (Fin n × Fin m))
    (r : (Fin n × Fin m) × (Fin n × Fin m) →₀ R) :
    consMap a (place u v r) = place (a :: u) v r := by
  rw [consMap, place, place, ← LinearMap.comp_apply, ← Finsupp.lmapDomain_comp]
  rfl

theorem consMap_mem (a : Fin n × Fin m) : relSpan q n m ≤ (relSpan q n m).comap (consMap a) := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨u, v, r, hr, rfl⟩
  exact Submodule.subset_span ⟨a :: u, v, r, hr, consMap_place a u v r⟩

/-- The words modulo the `u r v`. -/
abbrev WordQuot := Words R n m ⧸ relSpan q n m

/-- The letter `(i, j)` acts on the words modulo the `u r v`. -/
noncomputable def letter (i : Fin n) (j : Fin m) : Module.End R (WordQuot q (n := n) (m := m)) :=
  (relSpan q n m).mapQ _ (consMap (i, j)) (consMap_mem q (i, j))

/-- The class of a word. -/
noncomputable def cls (w : List (Fin n × Fin m)) : WordQuot q (n := n) (m := m) :=
  (relSpan q n m).mkQ (single w 1)

theorem letter_cls (i : Fin n) (j : Fin m) (w : List (Fin n × Fin m)) :
    letter q i j (cls q w) = cls q ((i, j) :: w) := by
  rw [letter, cls, Submodule.mkQ_apply, Submodule.mapQ_apply, consMap_single]
  rfl

theorem quot_ext {M : Type*} [AddCommGroup M] [Module R M]
    {f g : WordQuot q (n := n) (m := m) →ₗ[R] M} (h : ∀ w, f (cls q w) = g (cls q w)) : f = g :=
  Submodule.linearMap_qext _ (Finsupp.lhom_ext' fun w => LinearMap.ext_ring (h w))

theorem quad_eq_zero {r : (Fin n × Fin m) × (Fin n × Fin m) →₀ R} (hr : Quad q r)
    (v : List (Fin n × Fin m)) : (relSpan q n m).mkQ (place [] v r) = 0 :=
  (Submodule.Quotient.mk_eq_zero _).2 (Submodule.subset_span ⟨[], v, r, hr, rfl⟩)

theorem isQExt_letter : IsQExt q (letter q (n := n) (m := m)) where
  sq i j := quot_ext q fun w => by
    have := quad_eq_zero q (Quad.sq i j) w
    simp only [place, lmapDomain_apply, mapDomain_single, List.nil_append] at this
    simp only [Module.End.mul_apply, LinearMap.zero_apply, letter_cls]
    exact this
  col j h := quot_ext q fun w => by
    have := quad_eq_zero q (Quad.col j h) w
    simp only [place, map_add, map_smul, lmapDomain_apply, mapDomain_single, List.nil_append]
      at this
    simp only [Module.End.mul_apply, LinearMap.smul_apply, letter_cls]
    rw [neg_smul]
    exact eq_neg_of_add_eq_zero_left this
  row i _ _ h := quot_ext q fun w => by
    have := quad_eq_zero q (Quad.row i h) w
    simp only [place, map_add, map_smul, lmapDomain_apply, mapDomain_single, List.nil_append]
      at this
    simp only [Module.End.mul_apply, LinearMap.smul_apply, letter_cls]
    rw [neg_smul]
    exact eq_neg_of_add_eq_zero_left this
  comm h h' := quot_ext q fun w => by
    have := quad_eq_zero q (Quad.comm h h') w
    simp only [place, map_add, lmapDomain_apply, mapDomain_single, List.nil_append] at this
    simp only [Module.End.mul_apply, LinearMap.neg_apply, letter_cls]
    exact eq_neg_of_add_eq_zero_left this
  cross h h' := quot_ext q fun w => by
    have := quad_eq_zero q (Quad.cross h h') w
    simp only [place, map_add, map_sub, map_smul, lmapDomain_apply, mapDomain_single,
      List.nil_append] at this
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.neg_apply, LinearMap.smul_apply,
      letter_cls]
    rw [neg_add_eq_sub, eq_sub_iff_add_eq]
    exact sub_eq_zero.1 this

variable {q}

/-- The product of the letters of a word, in the algebra. -/
noncomputable def wordProd (w : List (Fin n × Fin m)) : QExt q n m :=
  (w.map fun a => gen q a.1 a.2).prod

variable (q n m) in
/-- The natural map from the words to the algebra. -/
noncomputable def wordMap : Words R n m →ₗ[R] QExt q n m := Finsupp.linearCombination R wordProd

theorem wordMap_single (w : List (Fin n × Fin m)) (r : R) :
    wordMap q n m (single w r) = r • wordProd w := by simp [wordMap]

theorem wordMap_place (u v : List (Fin n × Fin m)) {r : (Fin n × Fin m) × (Fin n × Fin m) →₀ R}
    (hr : Quad q r) : wordMap q n m (place u v r) = 0 := by
  have e : ∀ a b, wordProd (q := q) (u ++ a :: b :: v)
      = wordProd u * (gen q a.1 a.2 * gen q b.1 b.2) * wordProd v := fun a b => by
    simp [wordProd, mul_assoc]
  have h := isQExt_gen (q := q) (n := n) (m := m)
  cases hr with
  | sq i j => simp [place, wordMap_single, e, h.sq]
  | col j h' =>
    simp only [place, map_add, map_smul, lmapDomain_apply, mapDomain_single, wordMap_single, e,
      h.col j h', mul_smul_comm, smul_mul_assoc]
    module
  | row i h' =>
    simp only [place, map_add, map_smul, lmapDomain_apply, mapDomain_single, wordMap_single, e,
      h.row i h', mul_smul_comm, smul_mul_assoc]
    module
  | comm h' h'' =>
    simp only [place, map_add, lmapDomain_apply, mapDomain_single, wordMap_single, e,
      h.comm h' h'', mul_neg, neg_mul]
    module
  | cross h' h'' =>
    simp only [place, map_add, map_sub, map_smul, lmapDomain_apply, mapDomain_single,
      wordMap_single, e, h.cross h' h'', mul_neg, neg_mul, mul_add, add_mul, mul_smul_comm,
      smul_mul_assoc]
    module

theorem lift_letter_wordProd (w : List (Fin n × Fin m)) :
    lift (isQExt_letter q) (wordProd w) (cls q []) = cls q w := by
  induction w with
  | nil => simp [wordProd]
  | cons a w ih =>
    rw [show wordProd (q := q) (a :: w) = gen q a.1 a.2 * wordProd w by simp [wordProd], map_mul,
      Module.End.mul_apply, ih, lift_gen, letter_cls]

/-- **The kernel of the natural map is spanned by the elements `u r v`.** -/
theorem wordMap_eq_zero_iff (x : Words R n m) : wordMap q n m x = 0 ↔ x ∈ relSpan q n m := by
  constructor
  · intro hx
    have h : ∀ x : Words R n m,
        lift (isQExt_letter q) (wordMap q n m x) (cls q []) = (relSpan q n m).mkQ x := fun x => by
      suffices H : ((LinearMap.applyₗ (cls q [])).comp
          (lift (isQExt_letter q)).toLinearMap).comp (wordMap q n m) = (relSpan q n m).mkQ from
        LinearMap.congr_fun H x
      refine Finsupp.lhom_ext' fun w => LinearMap.ext_ring ?_
      change lift (isQExt_letter q) (wordMap q n m (single w 1)) (cls q []) = _
      rw [wordMap_single, one_smul, lift_letter_wordProd]
      rfl
    have := h x
    rw [hx, map_zero, LinearMap.zero_apply] at this
    exact (Submodule.Quotient.mk_eq_zero _).1 this.symm
  · intro hx
    refine Submodule.span_le (p := LinearMap.ker (wordMap q n m)).2 ?_ hx
    rintro _ ⟨u, v, r, hr, rfl⟩
    exact wordMap_place u v hr

variable (q n m) in
/-- The combinations of the elements `u r v` of length `K`. -/
noncomputable def relSpanLength (K : ℕ) : Submodule R (Words R n m) :=
  Submodule.span R {x | ∃ u v r, Quad q r ∧ u.length + 2 + v.length = K ∧ x = place u v r}

/-- The part of length `K`. -/
noncomputable def lengthPart (K : ℕ) : Words R n m →ₗ[R] Words R n m :=
  Finsupp.linearCombination R fun w => if w.length = K then single w 1 else 0

theorem lengthPart_single (K : ℕ) (w : List (Fin n × Fin m)) (r : R) :
    lengthPart K (single w r) = if w.length = K then single w r else 0 := by
  rw [lengthPart, linearCombination_single]
  split_ifs <;> simp

theorem lengthPart_place (K : ℕ) (u v : List (Fin n × Fin m))
    (r : (Fin n × Fin m) × (Fin n × Fin m) →₀ R) :
    lengthPart K (place u v r) = if u.length + 2 + v.length = K then place u v r else 0 := by
  have e : ∀ p : (Fin n × Fin m) × (Fin n × Fin m),
      (u ++ p.1 :: p.2 :: v).length = u.length + 2 + v.length := fun p => by simp; omega
  split_ifs with h
  · suffices H : (lengthPart K).comp (place u v) = (place u v : _ →ₗ[R] Words R n m) from
      LinearMap.congr_fun H r
    refine Finsupp.lhom_ext' fun p => LinearMap.ext_ring ?_
    change lengthPart K (place u v (single p 1)) = place u v (single p 1)
    rw [place, lmapDomain_apply, mapDomain_single, lengthPart_single, e, if_pos h]
  · suffices H : (lengthPart K).comp (place u v) = (0 : _ →ₗ[R] Words R n m) from
      LinearMap.congr_fun H r
    refine Finsupp.lhom_ext' fun p => LinearMap.ext_ring ?_
    change lengthPart K (place u v (single p 1)) = 0
    rw [place, lmapDomain_apply, mapDomain_single, lengthPart_single, e, if_neg h]

/-- **The kernel in one degree**: a combination of words of length `K` is zero in the algebra exactly
when it is a combination of the elements `u r v` of length `K`. -/
theorem wordMap_eq_zero_iff_length {K : ℕ} {x : Words R n m} (hx : lengthPart K x = x) :
    wordMap q n m x = 0 ↔ x ∈ relSpanLength q n m K := by
  rw [wordMap_eq_zero_iff]
  constructor
  · intro h
    have H : relSpan q n m ≤ (relSpanLength q n m K).comap (lengthPart K) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨u, v, r, hr, rfl⟩
      rw [SetLike.mem_coe, Submodule.mem_comap, lengthPart_place]
      split_ifs with hK
      · exact Submodule.subset_span ⟨u, v, r, hr, hK, rfl⟩
      · exact Submodule.zero_mem _
    rw [← hx]
    exact H h
  · intro h
    refine Submodule.span_mono ?_ h
    rintro _ ⟨u, v, r, hr, _, rfl⟩
    exact ⟨u, v, r, hr, rfl⟩

end MathlibExt.QuantumExterior
