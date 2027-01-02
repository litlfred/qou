import MathlibExt.QuantumExterior.Action
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.DirectSum.Module

/-!
# Gradings of the quantum exterior algebra

Give the generator `z_{ij}` the degree `d j` in an additive commutative monoid. The relations are
homogeneous, so the algebra is the direct sum of its homogeneous parts (`isInternal_part`), and a
product of generators is homogeneous (`letters_mem`). With `d j = 1` this is the grading by word
length, and with `d j` the `j`-th unit vector it is the decomposition into weight spaces of the
quantum group of the column index (`QOU.SkewHowe.mem_part_iff_colK`).

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

variable {R : Type*} [CommRing R] {q : Rˣ} {n m : ℕ} {G : Type*} [AddCommMonoid G]

theorem isQExt_deg (d : Fin m → G) : IsQExt q fun (i : Fin n) (j : Fin m) =>
    (AddMonoidAlgebra.single (d j) (gen q i j) : AddMonoidAlgebra (QExt q n m) G) := by
  have h := isQExt_gen (q := q) (n := n) (m := m)
  have sz : ∀ g : G, (AddMonoidAlgebra.single g 0 : AddMonoidAlgebra (QExt q n m) G) = 0 :=
    fun g => AddMonoidAlgebra.single_zero g
  have sn : ∀ (g : G) (a : QExt q n m), (AddMonoidAlgebra.single g (-a) : AddMonoidAlgebra _ G)
      = -AddMonoidAlgebra.single g a := fun g a => AddMonoidAlgebra.single_neg g a
  have sa : ∀ (g : G) (a b : QExt q n m), (AddMonoidAlgebra.single g (a + b) :
      AddMonoidAlgebra _ G) = AddMonoidAlgebra.single g a + AddMonoidAlgebra.single g b :=
    fun g a b => AddMonoidAlgebra.single_add g a b
  have ss : ∀ (r : R) (g : G) (a : QExt q n m), (AddMonoidAlgebra.single g (r • a) :
      AddMonoidAlgebra _ G) = r • AddMonoidAlgebra.single g a :=
    fun r g a => (AddMonoidAlgebra.smul_single r g a).symm
  refine ⟨fun i j => ?_, fun j hil => ?_, fun i _ _ hjp => ?_, fun {i l j p} hil hjp => ?_,
    fun {i l j p} hil hjp => ?_⟩ <;> simp only [AddMonoidAlgebra.single_mul_single]
  · rw [h.sq, sz]
  · rw [h.col j hil, ss]
  · rw [h.row i hjp, ss, add_comm]
  · rw [h.comm hil hjp, sn, add_comm]
  · rw [h.cross hil hjp, sa, sn, ss, add_comm (d p) (d j)]

/-- The coaction of the grading: `z_{ij} ↦ z_{ij} t^{d j}`. -/
noncomputable def degHom (d : Fin m → G) : QExt q n m →ₐ[R] AddMonoidAlgebra (QExt q n m) G :=
  lift (isQExt_deg d)

/-- **The homogeneous part of degree `g`.** -/
noncomputable def part (q : Rˣ) (n : ℕ) (d : Fin m → G) (g : G) : Submodule R (QExt q n m) where
  carrier := {a | degHom d a = AddMonoidAlgebra.single g a}
  add_mem' ha hb := by
    simp only [Set.mem_setOf_eq] at *; rw [map_add, ha, hb, AddMonoidAlgebra.single_add]
  zero_mem' := by simp
  smul_mem' r a ha := by
    simp only [Set.mem_setOf_eq] at *; rw [map_smul, ha, AddMonoidAlgebra.smul_single]

theorem mem_part {d : Fin m → G} {g : G} {a : QExt q n m} :
    a ∈ part q n d g ↔ degHom d a = AddMonoidAlgebra.single g a := Iff.rfl

/-- The product of the letters of `g`. -/
noncomputable def letters (q : Rˣ) {K : ℕ} (g : Fin K → Fin n × Fin m) : QExt q n m :=
  (List.ofFn fun k => gen q (g k).1 (g k).2).prod

theorem letters_succ {K : ℕ} (g : Fin (K + 1) → Fin n × Fin m) :
    letters q g = gen q (g 0).1 (g 0).2 * letters q fun k => g k.succ := by
  rw [letters, List.ofFn_succ, List.prod_cons]; rfl

theorem gen_mem (d : Fin m → G) (i : Fin n) (j : Fin m) : gen q i j ∈ part q n d (d j) := by
  rw [mem_part, degHom, lift_gen]

theorem one_mem_part (d : Fin m → G) : (1 : QExt q n m) ∈ part q n d 0 := by
  rw [mem_part, map_one]; rfl

theorem mul_mem_part {d : Fin m → G} {g g' : G} {a b : QExt q n m} (ha : a ∈ part q n d g)
    (hb : b ∈ part q n d g') : a * b ∈ part q n d (g + g') := by
  rw [mem_part, map_mul, mem_part.1 ha, mem_part.1 hb]
  exact AddMonoidAlgebra.single_mul_single _ _ _ _

theorem letters_mem (d : Fin m → G) {K : ℕ} (g : Fin K → Fin n × Fin m) :
    letters q g ∈ part q n d (∑ k, d (g k).2) := by
  induction K with
  | zero => simpa [letters] using one_mem_part (q := q) (n := n) d
  | succ K ih =>
    rw [letters_succ, Fin.sum_univ_succ]
    exact mul_mem_part (gen_mem d _ _) (ih _)

/-- The products of generators span. -/
theorem span_letters : Submodule.span R {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g}
    = ⊤ := by
  refine Submodule.eq_top_iff'.2 fun x => induction_left (S := Submodule.span R
    {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g})
    (Submodule.subset_span ⟨0, Fin.elim0, by simp [letters]⟩) (fun i j a ha => ?_) x
  induction ha using Submodule.span_induction with
  | mem a ha =>
    obtain ⟨K, g, rfl⟩ := ha
    refine Submodule.subset_span ⟨K + 1, Fin.cons (i, j) g, ?_⟩
    rw [letters_succ]; simp
  | zero => rw [mul_zero]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [mul_add]; exact Submodule.add_mem _ ha hb
  | smul r a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ r ha

/-- The homogeneous component. -/
noncomputable def comp (d : Fin m → G) (g : G) : QExt q n m →ₗ[R] QExt q n m where
  toFun a := (degHom d a).coeff g
  map_add' a b := by rw [map_add]; rfl
  map_smul' r a := by rw [map_smul]; rfl

theorem comp_of_mem [DecidableEq G] {d : Fin m → G} {g : G} {a : QExt q n m}
    (ha : a ∈ part q n d g) (g' : G) : comp d g' a = if g = g' then a else 0 := by
  change (degHom d a).coeff g' = _
  rw [mem_part.1 ha, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]

theorem comp_mem [DecidableEq G] (d : Fin m → G) (g : G) (a : QExt q n m) : comp d g a ∈ part q n d g := by
  have ha : a ∈ Submodule.span R {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g} := by
    rw [span_letters]; trivial
  refine Submodule.span_le (p := (part q n d g).comap (comp d g)).2 ?_ ha
  rintro _ ⟨K, w, rfl⟩
  rw [SetLike.mem_coe, Submodule.mem_comap, comp_of_mem (letters_mem d w)]
  split_ifs with h
  · rw [← h]; exact letters_mem d w
  · exact Submodule.zero_mem _

variable (q n) in
/-- **The algebra is the direct sum of its homogeneous parts.** -/
theorem isInternal_part [DecidableEq G] (d : Fin m → G) :
    DirectSum.IsInternal (part q n d) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    refine DFinsupp.ext fun g => Subtype.ext ?_
    have h : ∀ x : DirectSum G fun g => part q n d g,
        comp d g (DirectSum.coeAddMonoidHom (part q n d) x) = x g := by
      intro x
      induction x using DirectSum.induction_on with
      | zero => simp
      | of g' a =>
        rw [DirectSum.coeAddMonoidHom_of, comp_of_mem a.2]
        by_cases h : g' = g
        · subst h; rw [if_pos rfl, DirectSum.of_eq_same]
        · rw [if_neg h, DirectSum.of_eq_of_ne _ _ _ (Ne.symm h)]; rfl
      | add a b ha hb => rw [map_add, map_add, ha, hb]; rfl
    rw [← h x, hx, map_zero]; rfl
  · intro a
    have ha : a ∈ Submodule.span R {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g} := by
      rw [span_letters]; trivial
    induction ha using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨K, g, rfl⟩ := ha
      exact ⟨DirectSum.of (fun g => part q n d g) _ ⟨_, letters_mem d g⟩,
        DirectSum.coeAddMonoidHom_of _ _ _⟩
    | zero => exact ⟨0, map_zero _⟩
    | add a b _ _ ha hb =>
      obtain ⟨x, rfl⟩ := ha; obtain ⟨y, rfl⟩ := hb
      exact ⟨x + y, map_add _ _ _⟩
    | smul r a _ ha =>
      obtain ⟨x, rfl⟩ := ha
      exact ⟨r • x, (DirectSum.coeLinearMap (part q n d)).map_smul r x⟩

/-- A homogeneous part is spanned by the products of generators of that degree. -/
theorem part_le_span [DecidableEq G] (d : Fin m → G) (g₀ : G) : part q n d g₀ ≤
    Submodule.span R {a | ∃ (K : ℕ) (g : Fin K → _), ∑ k, d (g k).2 = g₀ ∧ a = letters q g} := by
  intro a ha
  have h : ∀ a : QExt q n m, comp d g₀ a ∈ Submodule.span R
      {a | ∃ (K : ℕ) (g : Fin K → _), ∑ k, d (g k).2 = g₀ ∧ a = letters q g} := by
    intro a
    have ha : a ∈ Submodule.span R {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g} := by
      rw [span_letters]; trivial
    induction ha using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨K, g, rfl⟩ := ha
      rw [comp_of_mem (letters_mem d g)]
      split_ifs with h
      · exact Submodule.subset_span ⟨K, g, h, rfl⟩
      · exact Submodule.zero_mem _
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
    | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ r ha
  have := h a
  rwa [comp_of_mem ha, if_pos rfl] at this

end MathlibExt.QuantumExterior
