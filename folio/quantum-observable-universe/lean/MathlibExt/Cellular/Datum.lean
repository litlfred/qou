import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.RingTheory.OrzechProperty
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.FiniteType
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NoncommRing

/-!
# Cellular algebras: the form on a cell module, and splitting

`CellDatum`: an algebra `A` over a commutative ring `K` with a basis `m_{st}`, where `s` and `t` run
over a finite set `T λ` and `λ` over a finite partially ordered set. Modulo the span `above λ` of the
basis vectors with a larger index, `X m_{st}` is a combination of the `m_{ut}` with coefficients that
do not depend on `t`, and in the same way on the right.

* `mul_mem`: `m_{at} m_{sb} ≡ φ(t,s) m_{ab}` modulo `above λ`. This defines the form `φ` (`form`) on
  the cell module `S^λ`, the free module on `T λ`.
* `cellHom`: the action of `A` on `S^λ`.
* `bijective_cellHom`: if every form is a perfect pairing, the actions give an isomorphism of `A` with the
  product of the algebras `End(S^λ)`.
* `injective_formL`: if `z A z ⊆ above λ` implies `z ∈ above λ`, then the form on `S^λ` has no
  radical.

Base ring: any commutative ring.

-- Ref: [grahamlehrer1996] Graham–Lehrer, Cellular algebras, Invent. Math. 123 (1996).
-- Ref: [mathas1999] Mathas, Iwahori–Hecke algebras and Schur algebras, Section 2.1 and Corollary 2.18.
-/

set_option autoImplicit false

open Finset

/-- A cellular basis. -/
structure CellDatum (K A : Type*) [CommRing K] [Ring A] [Algebra K A] (L : Type*) [PartialOrder L]
    (T : L → Type*) [∀ l, Fintype (T l)] where
  /-- The basis `m_{st}`. -/
  m : Module.Basis (Σ l, T l × T l) K A
  left : ∀ (l : L) (X : A) (s : T l), ∃ r : T l → K, ∀ t,
    X * m ⟨l, s, t⟩ - ∑ u, r u • m ⟨l, u, t⟩ ∈ Submodule.span K (m '' {x | l < x.1})
  right : ∀ (l : L) (X : A) (t : T l), ∃ r : T l → K, ∀ s,
    m ⟨l, s, t⟩ * X - ∑ u, r u • m ⟨l, s, u⟩ ∈ Submodule.span K (m '' {x | l < x.1})

namespace CellDatum

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {L : Type*} [PartialOrder L]
  {T : L → Type*} [∀ l, Fintype (T l)] (D : CellDatum K A L T)

/-- The span of the basis vectors with an index larger than `l`. -/
def above (l : L) : Submodule K A := Submodule.span K (D.m '' {x | l < x.1})

theorem above_mono {l l' : L} (h : l ≤ l') : D.above l' ≤ D.above l :=
  Submodule.span_mono (Set.image_mono fun _ hx => lt_of_le_of_lt h hx)

theorem m_mem_above {l l' : L} (h : l < l') (s t : T l') : D.m ⟨l', s, t⟩ ∈ D.above l :=
  Submodule.subset_span ⟨_, h, rfl⟩

theorem mul_mem_above (l : L) (X : A) {y : A} (hy : y ∈ D.above l) : X * y ∈ D.above l := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨⟨l', s, t⟩, hl, rfl⟩ := hy
    obtain ⟨r, hr⟩ := D.left l' X s
    rw [← sub_add_cancel (X * _) (∑ u, r u • D.m ⟨l', u, t⟩)]
    exact add_mem (D.above_mono (le_of_lt hl) (hr t))
      (sum_mem fun u _ => Submodule.smul_mem _ _ (D.m_mem_above hl u t))
  | zero => rw [mul_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
  | smul r a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

theorem mem_above_mul (l : L) (X : A) {y : A} (hy : y ∈ D.above l) : y * X ∈ D.above l := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨⟨l', s, t⟩, hl, rfl⟩ := hy
    obtain ⟨r, hr⟩ := D.right l' X t
    rw [← sub_add_cancel (_ * X) (∑ u, r u • D.m ⟨l', s, u⟩)]
    exact add_mem (D.above_mono (le_of_lt hl) (hr s))
      (sum_mem fun u _ => Submodule.smul_mem _ _ (D.m_mem_above hl s u))
  | zero => rw [zero_mul]; exact zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | smul r a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ ha

/-- Elements of `above l` have no coordinate at an index that is not larger than `l`. -/
theorem repr_eq_zero {l l' : L} (hl : ¬ l < l') {y : A} (hy : y ∈ D.above l) (s t : T l') :
    D.m.repr y ⟨l', s, t⟩ = 0 := by
  have h := (D.m.mem_span_image).1 hy
  by_contra h'
  exact absurd (h (Finsupp.mem_support_iff.2 h')) hl

variable [∀ l, DecidableEq (T l)]

theorem repr_sum_left (l : L) (r : T l → K) (t u v : T l) :
    D.m.repr (∑ w, r w • D.m ⟨l, w, t⟩) ⟨l, u, v⟩ = if v = t then r u else 0 := by
  simp only [map_sum, map_smul, Module.Basis.repr_self, Finsupp.coe_finset_sum, Finset.sum_apply,
    Finsupp.smul_apply, smul_eq_mul]
  by_cases h : v = t
  · subst h
    rw [if_pos rfl, sum_eq_single u, Finsupp.single_eq_same, mul_one]
    · intro w _ hw
      rw [Finsupp.single_eq_of_ne, mul_zero]
      intro e
      simp only [Sigma.mk.injEq, heq_eq_eq, true_and, Prod.mk.injEq, and_true] at e
      exact hw e.symm
    · exact fun h => absurd (mem_univ _) h
  · rw [if_neg h]
    refine sum_eq_zero fun w _ => ?_
    rw [Finsupp.single_eq_of_ne, mul_zero]
    intro e
    simp only [Sigma.mk.injEq, heq_eq_eq, true_and, Prod.mk.injEq] at e
    exact h e.2

theorem repr_sum_right (l : L) (r : T l → K) (s u v : T l) :
    D.m.repr (∑ w, r w • D.m ⟨l, s, w⟩) ⟨l, u, v⟩ = if u = s then r v else 0 := by
  simp only [map_sum, map_smul, Module.Basis.repr_self, Finsupp.coe_finset_sum, Finset.sum_apply,
    Finsupp.smul_apply, smul_eq_mul]
  by_cases h : u = s
  · subst h
    rw [if_pos rfl, sum_eq_single v, Finsupp.single_eq_same, mul_one]
    · intro w _ hw
      rw [Finsupp.single_eq_of_ne, mul_zero]
      intro e
      simp only [Sigma.mk.injEq, heq_eq_eq, true_and, Prod.mk.injEq] at e
      exact hw e.symm
    · exact fun h => absurd (mem_univ _) h
  · rw [if_neg h]
    refine sum_eq_zero fun w _ => ?_
    rw [Finsupp.single_eq_of_ne, mul_zero]
    intro e
    simp only [Sigma.mk.injEq, heq_eq_eq, true_and, Prod.mk.injEq] at e
    exact h e.1

omit [∀ l, DecidableEq (T l)] in
/-- Congruent elements have the same coordinates at `l`. -/
theorem repr_congr {l : L} {x y : A} (h : x - y ∈ D.above l) (s t : T l) :
    D.m.repr x ⟨l, s, t⟩ = D.m.repr y ⟨l, s, t⟩ := by
  have := D.repr_eq_zero (lt_irrefl l) h s t
  rwa [map_sub, Finsupp.sub_apply, sub_eq_zero] at this

/-- The form `φ(t, s)` on the cell module `S^l`. -/
noncomputable def form (l : L) (t s : T l) : K :=
  D.m.repr (D.m ⟨l, s, t⟩ * D.m ⟨l, s, t⟩) ⟨l, s, t⟩

/-- **`m_{at} m_{sb} ≡ φ(t,s) m_{ab}`** modulo the basis vectors with a larger index. -/
theorem mul_mem (l : L) (a t s b : T l) :
    D.m ⟨l, a, t⟩ * D.m ⟨l, s, b⟩ - D.form l t s • D.m ⟨l, a, b⟩ ∈ D.above l := by
  have hr := fun a => D.left l (D.m ⟨l, a, t⟩) s
  have hr' := fun b => D.right l (D.m ⟨l, s, b⟩) t
  choose r hr using hr
  choose r' hr' using hr'
  have c1 : ∀ a b u v, D.m.repr (D.m ⟨l, a, t⟩ * D.m ⟨l, s, b⟩) ⟨l, u, v⟩ = if v = b then r a u else 0 :=
    fun a b u v => (D.repr_congr (hr a b) u v).trans (D.repr_sum_left l _ _ _ _)
  have c2 : ∀ a b u v, D.m.repr (D.m ⟨l, a, t⟩ * D.m ⟨l, s, b⟩) ⟨l, u, v⟩ = if u = a then r' b v else 0 :=
    fun a b u v => (D.repr_congr (hr' b a) u v).trans (D.repr_sum_right l _ _ _ _)
  have h0 : ∀ u, u ≠ a → r a u = 0 := fun u hu => by
    have := (c1 a b u b).symm.trans (c2 a b u b)
    rwa [if_pos rfl, if_neg hu] at this
  have h1 : ∀ a b, r a a = r' b b := fun a b => by
    have := (c1 a b a b).symm.trans (c2 a b a b)
    rwa [if_pos rfl, if_pos rfl] at this
  have h2 : D.form l t s = r a a := by
    rw [form, c1, if_pos rfl, h1 s b, ← h1 a b]
  have h3 : ∑ u, r a u • D.m ⟨l, u, b⟩ = D.form l t s • D.m ⟨l, a, b⟩ := by
    rw [sum_eq_single a (fun u _ hu => by rw [h0 u hu, zero_smul]) (fun h => absurd (mem_univ _) h), h2]
  rw [← h3]
  exact hr a b

/-- The map `v ↦ φ(·, v)` from `S^l` to its dual, in coordinates. -/
noncomputable def formL (l : L) : (T l → K) →ₗ[K] (T l → K) where
  toFun v t := ∑ s, D.form l t s * v s
  map_add' v w := by ext t; simp [mul_add, sum_add_distrib]
  map_smul' c v := by ext t; simp [mul_sum, mul_left_comm]

/-! ### The radical -/

/-- **If `z A z ⊆ above l` implies `z ∈ above l`, the form on `S^l` has no radical.** -/
theorem injective_formL (l : L)
    (h : ∀ z : A, (∀ X, z * X * z ∈ D.above l) → z ∈ D.above l) :
    Function.Injective (D.formL l) := by
  refine (injective_iff_map_eq_zero _).2 fun v hv => funext fun t => ?_
  have hz : ∑ s, v s • D.m ⟨l, s, t⟩ ∈ D.above l := by
    refine h _ fun X => ?_
    obtain ⟨r, hr⟩ := D.right l X t
    have h1 : ∀ s, D.m ⟨l, s, t⟩ * X * ∑ s', v s' • D.m ⟨l, s', t⟩ ∈ D.above l := fun s => by
      have h2 := D.mem_above_mul l (∑ s', v s' • D.m ⟨l, s', t⟩) (hr s)
      have h3 : (∑ u, r u • D.m ⟨l, s, u⟩) * ∑ s', v s' • D.m ⟨l, s', t⟩ ∈ D.above l := by
        have e : (∑ u, r u • D.m ⟨l, s, u⟩) * ∑ s', v s' • D.m ⟨l, s', t⟩
            = ∑ u, r u • ∑ s', v s' •
              (D.m ⟨l, s, u⟩ * D.m ⟨l, s', t⟩ - D.form l u s' • D.m ⟨l, s, t⟩) := by
          rw [sum_mul]
          refine sum_congr rfl fun u _ => ?_
          rw [smul_mul_assoc]
          congr 1
          have h4 : ∑ s', D.form l u s' * v s' = 0 := congrFun hv u
          simp only [smul_sub, sum_sub_distrib, mul_sum, mul_smul_comm, smul_smul]
          rw [← sum_smul, show ∑ s', v s' * D.form l u s' = 0 by simpa [mul_comm] using h4,
            zero_smul, sub_zero]
        rw [e]
        exact sum_mem fun u _ => Submodule.smul_mem _ _ (sum_mem fun s' _ =>
          Submodule.smul_mem _ _ (D.mul_mem l s u s' t))
      have := add_mem h2 h3
      rwa [sub_mul, sub_add_cancel] at this
    rw [sum_mul, sum_mul]
    exact sum_mem fun s _ => by
      rw [smul_mul_assoc, smul_mul_assoc]; exact Submodule.smul_mem _ _ (h1 s)
  have := D.repr_eq_zero (lt_irrefl l) hz t t
  rwa [D.repr_sum_left, if_pos rfl] at this

/-! ### The cell representations -/

/-- The action of `A` on the cell module `S^l`, in coordinates. -/
noncomputable def act (l : L) (X : A) : Module.End K (T l → K) where
  toFun v u := ∑ s, v s * D.m.repr (X * D.m ⟨l, s, u⟩) ⟨l, u, u⟩
  map_add' v w := by ext t; simp [add_mul, sum_add_distrib]
  map_smul' c v := by ext t; simp [mul_sum, mul_assoc]

theorem mul_m_sub_mem (l : L) (X : A) (s t : T l) :
    X * D.m ⟨l, s, t⟩ - ∑ u, D.m.repr (X * D.m ⟨l, s, u⟩) ⟨l, u, u⟩ • D.m ⟨l, u, t⟩
      ∈ D.above l := by
  obtain ⟨r, hr⟩ := D.left l X s
  have h : ∀ u, D.m.repr (X * D.m ⟨l, s, u⟩) ⟨l, u, u⟩ = r u := fun u => by
    rw [D.repr_congr (hr u) u u, D.repr_sum_left, if_pos rfl]
  simp only [h]
  exact hr t

/-- The vector `Σ_s v_s m_{st}`. -/
noncomputable def vec (l : L) (t : T l) (v : T l → K) : A := ∑ s, v s • D.m ⟨l, s, t⟩

theorem mul_vec_sub_mem (l : L) (X : A) (v : T l → K) (t : T l) :
    X * D.vec l t v - D.vec l t (D.act l X v) ∈ D.above l := by
  have e : X * D.vec l t v - D.vec l t (D.act l X v)
      = ∑ s, v s • (X * D.m ⟨l, s, t⟩
          - ∑ u, D.m.repr (X * D.m ⟨l, s, u⟩) ⟨l, u, u⟩ • D.m ⟨l, u, t⟩) := by
    simp only [vec, act, LinearMap.coe_mk, AddHom.coe_mk, smul_sub, sum_sub_distrib, mul_sum,
      mul_smul_comm, sum_smul, smul_sum, smul_smul]
    rw [sum_comm (γ := T l)]
  rw [e]
  exact sum_mem fun s _ => Submodule.smul_mem _ _ (D.mul_m_sub_mem l X s t)

/-- A vector is determined by its class modulo `above l`. -/
theorem eq_of_vec_sub_mem {l : L} {v w : T l → K}
    (h : ∀ t, D.vec l t v - D.vec l t w ∈ D.above l) : v = w := by
  funext t
  have := D.repr_congr (h t) t t
  rwa [vec, vec, D.repr_sum_left, D.repr_sum_left, if_pos rfl, if_pos rfl] at this

theorem act_eq_of_mem {l : L} {X : A} {v w : T l → K}
    (h : ∀ t, X * D.vec l t v - D.vec l t w ∈ D.above l) : D.act l X v = w :=
  D.eq_of_vec_sub_mem fun t => by
    have := sub_mem (h t) (D.mul_vec_sub_mem l X v t)
    rwa [sub_sub_sub_cancel_left] at this

/-- **The cell representation** of `A` on `S^l`. -/
noncomputable def cellHom (l : L) : A →ₐ[K] Module.End K (T l → K) where
  toFun := D.act l
  map_one' := LinearMap.ext fun v => D.act_eq_of_mem fun t => by simp
  map_mul' X Y := LinearMap.ext fun v => D.act_eq_of_mem fun t => by
    have h1 := D.mul_mem_above l X (D.mul_vec_sub_mem l Y v t)
    have h2 := add_mem h1 (D.mul_vec_sub_mem l X (D.act l Y v) t)
    rwa [mul_sub, ← mul_assoc, sub_add_sub_cancel] at h2
  map_zero' := LinearMap.ext fun v => D.act_eq_of_mem fun t => by simp [vec]
  map_add' X Y := LinearMap.ext fun v => by
    ext u; simp [act, add_mul, mul_add, sum_add_distrib]
  commutes' r := LinearMap.ext fun v => D.act_eq_of_mem fun t => by
    simp [vec, Algebra.algebraMap_eq_smul_one, smul_sum, smul_smul]

/-- `m_{at}` acts on `S^l` by `v ↦ φ(t, v) e_a`. -/
theorem cellHom_m (l : L) (a t : T l) (v : T l → K) :
    D.cellHom l (D.m ⟨l, a, t⟩) v = D.formL l v t • (Pi.single a (1 : K) : T l → K) := by
  refine D.act_eq_of_mem fun b => ?_
  have e : D.m ⟨l, a, t⟩ * D.vec l b v - D.vec l b (D.formL l v t • (Pi.single a (1 : K) : T l → K))
      = ∑ s, v s • (D.m ⟨l, a, t⟩ * D.m ⟨l, s, b⟩ - D.form l t s • D.m ⟨l, a, b⟩) := by
    have h : D.vec l b (D.formL l v t • (Pi.single a (1 : K) : T l → K)) = D.formL l v t • D.m ⟨l, a, b⟩ := by
      simp [vec, Pi.single_apply]
    rw [h]
    simp only [vec, formL, LinearMap.coe_mk, AddHom.coe_mk, smul_sub, sum_sub_distrib, mul_sum,
      mul_smul_comm, sum_smul, smul_smul]
    simp only [mul_comm]
  rw [e]
  exact sum_mem fun s _ => Submodule.smul_mem _ _ (D.mul_mem l a t s b)

/-- **`m^l` acts as zero on `S^{l'}` unless `l ≤ l'`.** -/
theorem cellHom_m_eq_zero {l l' : L} (h : ¬ l ≤ l') (a t : T l) :
    D.cellHom l' (D.m ⟨l, a, t⟩) = 0 := by
  refine LinearMap.ext fun v => funext fun u => ?_
  show ∑ s, v s * D.m.repr (D.m ⟨l, a, t⟩ * D.m ⟨l', s, u⟩) ⟨l', u, u⟩ = 0
  refine sum_eq_zero fun s _ => ?_
  obtain ⟨r, hr⟩ := D.right l (D.m ⟨l', s, u⟩) t
  have h1 := D.repr_eq_zero (fun h' => h h'.le) (hr a) u u
  have h2 : D.m.repr (∑ w, r w • D.m ⟨l, a, w⟩) ⟨l', u, u⟩ = 0 := by
    simp only [map_sum, map_smul, Module.Basis.repr_self, Finsupp.coe_finset_sum, Finset.sum_apply,
      Finsupp.smul_apply, smul_eq_mul]
    refine sum_eq_zero fun w _ => ?_
    rw [Finsupp.single_eq_of_ne, mul_zero]
    exact fun e => h (congrArg Sigma.fst e).ge
  rw [map_sub, Finsupp.sub_apply, h2, sub_zero] at h1
  rw [h1, mul_zero]

/-! ### Splitting -/

section Split

variable [Fintype L]

/-- If every form is a perfect pairing, the cell representations together are surjective. -/
theorem surjective_cellHom (h : ∀ l, Function.Bijective (D.formL l)) :
    Function.Surjective (Pi.algHom K (fun l => Module.End K (T l → K)) D.cellHom) := by
  classical
  set Φ := Pi.algHom K (fun l => Module.End K (T l → K)) D.cellHom with hΦ
  have key : ∀ l, ∀ f : Module.End K (T l → K), Pi.single l f ∈ Φ.range := by
    intro l
    induction l using WellFoundedGT.induction with
    | _ l ih =>
      have one : ∀ (a : T l) (g : (T l → K) →ₗ[K] K),
          (Pi.single l (g.smulRight (Pi.single a 1)) : ∀ l, Module.End K (T l → K)) ∈ Φ.range := by
        intro a g
        -- the functional `g` is `v ↦ Σ_t c_t φ(t, v)`
        obtain ⟨c, hc⟩ : ∃ c : T l → K, ∀ v, g v = ∑ t, c t * D.formL l v t := by
          let e := LinearEquiv.ofBijective _ (h l)
          refine ⟨fun t => g (e.symm (Pi.single t 1)), fun v => ?_⟩
          have h1 : g v = (g ∘ₗ e.symm.toLinearMap) (e v) := by simp
          rw [h1, LinearMap.pi_apply_eq_sum_univ (g ∘ₗ e.symm.toLinearMap)]
          refine sum_congr rfl fun t _ => ?_
          rw [smul_eq_mul, mul_comm]
          congr 1
          exact congrArg (fun w => g (e.symm w))
            (funext fun i => by simp [Pi.single_apply, eq_comm])
        set y : A := ∑ t, c t • D.m ⟨l, a, t⟩ with hy
        have hl : D.cellHom l y = g.smulRight (Pi.single a 1) := by
          refine LinearMap.ext fun v => ?_
          simp only [hy, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, cellHom_m,
            LinearMap.smulRight_apply, hc, sum_smul, smul_smul]
        have hl' : ∀ l', ¬ l ≤ l' → D.cellHom l' y = 0 := fun l' h' => by
          simp only [hy, map_sum, map_smul, D.cellHom_m_eq_zero h', smul_zero, sum_const_zero]
        have e : (Pi.single l (g.smulRight (Pi.single a 1)) : ∀ l, Module.End K (T l → K))
            = Φ y - ∑ l' ∈ univ.filter (l < ·), Pi.single l' (D.cellHom l' y) := by
          funext l'
          rw [Pi.sub_apply, Finset.sum_apply]
          show _ = D.cellHom l' y - _
          rw [sum_filter]
          by_cases h1 : l' = l
          · subst h1
            rw [Pi.single_eq_same, hl, sum_eq_zero, sub_zero]
            intro x _
            split_ifs with h2
            · rw [Pi.single_eq_of_ne h2.ne]
            · rfl
          · rw [Pi.single_eq_of_ne h1, sum_eq_single l', Pi.single_eq_same]
            · by_cases h2 : l < l'
              · rw [if_pos h2, sub_self]
              · rw [if_neg h2, hl' l' fun h3 => h2 (lt_of_le_of_ne h3 (Ne.symm h1)), sub_zero]
            · intro x _ hx
              split_ifs
              · rw [Pi.single_eq_of_ne hx.symm]
              · rfl
            · exact fun h2 => absurd (mem_univ _) h2
        rw [e]
        exact sub_mem ⟨y, rfl⟩ (sum_mem fun l' hl' => ih l' (mem_filter.1 hl').2 _)
      intro f
      have e : f = ∑ a, ((LinearMap.proj a : (T l → K) →ₗ[K] K) ∘ₗ f).smulRight (Pi.single a 1) := by
        refine LinearMap.ext fun v => funext fun u => ?_
        simp [LinearMap.sum_apply, Pi.single_apply]
      have e2 : (Pi.single l f : ∀ l, Module.End K (T l → K)) = ∑ a, Pi.single l
          (((LinearMap.proj a : (T l → K) →ₗ[K] K) ∘ₗ f).smulRight (Pi.single a 1)) := by
        conv_lhs => rw [e]
        exact map_sum (AddMonoidHom.single (fun l => Module.End K (T l → K)) l) _ _
      rw [e2]
      exact sum_mem fun a _ => one a _
  intro f
  have e : f = ∑ l, Pi.single l (f l) := (Finset.univ_sum_single f).symm
  have : f ∈ Φ.range := by rw [e]; exact sum_mem fun l _ => key l _
  exact this

/-- **If every form is a perfect pairing, the algebra splits**: the cell representations give an
isomorphism of `A` with the product of the endomorphism algebras of the cell modules. -/
theorem bijective_cellHom (h : ∀ l, Function.Bijective (D.formL l)) :
    Function.Bijective (Pi.algHom K (fun l => Module.End K (T l → K)) D.cellHom) := by
  have hs := D.surjective_cellHom h
  refine ⟨?_, hs⟩
  let b : Module.Basis (Σ l, T l × T l) K (∀ l, Module.End K (T l → K)) :=
    Pi.basis fun l => (Pi.basisFun K (T l)).linearMap (Pi.basisFun K (T l))
  let e : (∀ l, Module.End K (T l → K)) ≃ₗ[K] A := b.equiv D.m (Equiv.refl _)
  haveI : Module.Finite K A := Module.Finite.of_basis D.m
  have := OrzechProperty.injective_of_surjective_endomorphism
    (e.toLinearMap ∘ₗ (Pi.algHom K (fun l => Module.End K (T l → K)) D.cellHom).toLinearMap)
    (e.surjective.comp hs)
  exact fun x y hxy => this (congrArg e hxy)

end Split

end CellDatum
