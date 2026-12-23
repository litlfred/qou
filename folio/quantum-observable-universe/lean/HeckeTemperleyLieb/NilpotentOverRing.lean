import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.Combinatorics.Young.YoungDiagram

/-!
# The Jordan form of a nilpotent endomorphism, over any ring

Let `N` be a nilpotent endomorphism of a module `V` over a ring `R`. The submodules
`J_j = N^j V ∩ ker N` decrease from `ker N` to `0`. Put `Q_j = J_j / J_{j+1}`.

* `exists_model`: if every `Q_j` is projective, `(V, N)` is isomorphic to `⨁_j Q_j^{j+1}` with the
  shift `(q_0, …, q_j) ↦ (0, q_0, …, q_{j−1})`;
* `exists_jordanForm`: if every `Q_j` is free of finite rank, then `N` is conjugate to the shift on
  the cells of a Young diagram, `b_{(r, a+1)} ↦ b_{(r, a)}`; `jordanForm_iff` adds the converse and
  `jordanForm_unique` says that the diagram is unique;
* `exists_equiv_of_graded`: if every `Q_j` is projective and `Q_j ≅ Q'_j` for all `j`, then `N`
  and `N'` are conjugate; `gradedEquiv` is the converse, over any ring and for any modules.

Over a field the `Q_j` are free, and their dimensions are the numbers of Jordan blocks of size
`j + 1`. Over a ring the ranks of the powers of `N` do not determine the class of `N`: on `ℤ²`
the endomorphisms `e₂ ↦ e₁` and `e₂ ↦ 2 e₁` have the same ranks, but `Q_0 = 0` for the first and
`Q_0 = ℤ/2` for the second. So the hypothesis is on the modules `Q_j`, not on ranks.
-/

open scoped BigOperators

namespace QOU.Springer

open Submodule

variable {R V V' : Type} [Ring R] [AddCommGroup V] [Module R V] [AddCommGroup V'] [Module R V']

/-- `J_j = N^j V ∩ ker N`. -/
def JKer (N : Module.End R V) (j : ℕ) : Submodule R V :=
  LinearMap.range (N ^ j) ⊓ LinearMap.ker N

lemma jKer_succ_le (N : Module.End R V) (j : ℕ) : JKer N (j + 1) ≤ JKer N j := by
  refine inf_le_inf_right _ ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨N x, by rw [pow_succ]; rfl⟩

/-- `Q_j = J_j / J_{j+1}`. For `N` over a field its dimension is the number of Jordan blocks of size
`j + 1`. -/
abbrev Blocks (N : Module.End R V) (j : ℕ) : Type :=
  JKer N j ⧸ (JKer N (j + 1)).submoduleOf (JKer N j)

/-- The class of an element of `J_j` in `Q_j`. -/
def blk (N : Module.End R V) (j : ℕ) : JKer N j →ₗ[R] Blocks N j :=
  ((JKer N (j + 1)).submoduleOf (JKer N j)).mkQ

lemma blk_eq_zero {N : Module.End R V} {j : ℕ} {x : JKer N j} :
    blk N j x = 0 ↔ (x : V) ∈ JKer N (j + 1) :=
  Submodule.Quotient.mk_eq_zero _

/-! ### The model -/

/-- The module `⨁_{j < s} Q_j^{j+1}`. -/
abbrev Model (s : ℕ) (Q : ℕ → Type) : Type := (j : Fin s) → Fin (j + 1) → Q j

section Model

variable {s : ℕ} {Q Q' : ℕ → Type} [∀ j, AddCommGroup (Q j)] [∀ j, Module R (Q j)]
  [∀ j, AddCommGroup (Q' j)] [∀ j, Module R (Q' j)]

variable (R s Q) in
/-- The shift `(q_0, …, q_j) ↦ (0, q_0, …, q_{j−1})` on each block. -/
def modelShift : Module.End R (Model s Q) where
  toFun f j := Fin.cons 0 fun a => f j a.castSucc
  map_add' f g := by
    funext j a
    refine Fin.cases ?_ (fun a => ?_) a
    · exact (add_zero (0 : Q j)).symm
    · rfl
  map_smul' c f := by
    funext j a
    refine Fin.cases ?_ (fun a => ?_) a
    · exact (smul_zero c).symm
    · rfl

/-- Isomorphisms of the blocks give an isomorphism of the models. -/
def modelCongr (e : ∀ j : ℕ, Q j ≃ₗ[R] Q' j) : Model s Q ≃ₗ[R] Model s Q' :=
  LinearEquiv.piCongrRight fun j : Fin s =>
    LinearEquiv.piCongrRight fun _ : Fin (j + 1) => e j

lemma modelCongr_shift (e : ∀ j : ℕ, Q j ≃ₗ[R] Q' j) (f : Model s Q) :
    modelCongr e (modelShift R s Q f) = modelShift R s Q' (modelCongr e f) := by
  funext j a
  refine Fin.cases ?_ (fun a => ?_) a
  · exact map_zero (e j)
  · rfl

end Model

section Structure

variable {N : Module.End R V} {s : ℕ}

/-- Generators `u_j : Q_j → V`: `N^j u_j(q)` lies in `J_j` and has class `q`. -/
def IsGen (N : Module.End R V) (j : ℕ) (u : Blocks N j →ₗ[R] V) : Prop :=
  ∀ q, ∃ h : (N ^ j) (u q) ∈ JKer N j, blk N j ⟨_, h⟩ = q

/-- Generators exist when `Q_j` is projective. -/
lemma exists_isGen (N : Module.End R V) (j : ℕ) [Module.Projective R (Blocks N j)] :
    ∃ u : Blocks N j →ₗ[R] V, IsGen N j u := by
  -- `ker N^{j+1} → J_j → Q_j` is onto
  let P : Submodule R V := LinearMap.ker (N ^ (j + 1))
  have hP : ∀ x : P, (N ^ j) x ∈ JKer N j := fun x => ⟨⟨x, rfl⟩, by
    have := x.2
    rw [LinearMap.mem_ker, pow_succ'] at this
    exact this⟩
  let p : P →ₗ[R] JKer N j := ((N ^ j) ∘ₗ P.subtype).codRestrict _ hP
  have hs : Function.Surjective (blk N j ∘ₗ p) := by
    refine (Submodule.mkQ_surjective _).comp ?_
    rintro ⟨_, ⟨x, rfl⟩, hx⟩
    exact ⟨⟨x, by rw [LinearMap.mem_ker, pow_succ']; exact hx⟩, rfl⟩
  obtain ⟨u, hu⟩ := Module.projective_lifting_property (blk N j ∘ₗ p) LinearMap.id hs
  exact ⟨P.subtype ∘ₗ u, fun q => ⟨hP (u q), LinearMap.congr_fun hu q⟩⟩

variable (N) in
/-- The map `(q_{j,a}) ↦ ∑ N^a u_j(q_{j,a})`. -/
def modelMap (s : ℕ) (u : ∀ j, Blocks N j →ₗ[R] V) : Model s (Blocks N) →ₗ[R] V :=
  ∑ j : Fin s, ∑ a : Fin (j + 1),
    (N ^ (a : ℕ)) ∘ₗ u j ∘ₗ LinearMap.proj a ∘ₗ LinearMap.proj (φ := fun j : Fin s =>
      Fin (j + 1) → Blocks N j) j

lemma modelMap_apply (u : ∀ j, Blocks N j →ₗ[R] V) (f : Model s (Blocks N)) :
    modelMap N s u f = ∑ j : Fin s, ∑ a : Fin (j + 1), (N ^ (a : ℕ)) (u j (f j a)) := by
  simp only [modelMap, LinearMap.sum_apply]
  rfl

lemma pow_gen_eq_zero {j : ℕ} {u : Blocks N j →ₗ[R] V} (hu : IsGen N j u) {i : ℕ} (hi : j < i)
    (q : Blocks N j) : (N ^ i) (u q) = 0 := by
  obtain ⟨h, _⟩ := hu q
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hi
  rw [show j + r + 1 = r + (j + 1) by ring, pow_add, Module.End.mul_apply, pow_succ',
    Module.End.mul_apply, show N ((N ^ j) (u q)) = 0 from h.2, map_zero]

/-- The model map intertwines the shift and `N`. -/
lemma modelMap_shift {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j))
    (f : Model s (Blocks N)) :
    modelMap N s u (modelShift R s _ f) = N (modelMap N s u f) := by
  rw [modelMap_apply, modelMap_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Fin.sum_univ_succ, map_sum, Fin.sum_univ_castSucc]
  have h0 : modelShift R s (Blocks N) f j 0 = 0 := rfl
  have h1 : ∀ a : Fin j, modelShift R s (Blocks N) f j a.succ = f j a.castSucc := fun _ => rfl
  rw [h0, map_zero, map_zero, zero_add, ← Module.End.mul_apply, ← pow_succ', Fin.val_last,
    pow_gen_eq_zero (hu j) (Nat.lt_succ_self j), add_zero]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [h1, Fin.val_succ, pow_succ', Module.End.mul_apply]; rfl

lemma pow_mem_range_modelMap {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j))
    {x : V} (hx : x ∈ LinearMap.range (modelMap N s u)) :
    N x ∈ LinearMap.range (modelMap N s u) := by
  obtain ⟨f, rfl⟩ := hx
  exact ⟨_, modelMap_shift hu f⟩

lemma gen_mem_range (u : ∀ j, Blocks N j →ₗ[R] V) {j : ℕ} (hj : j < s) (q : Blocks N j) :
    u j q ∈ LinearMap.range (modelMap N s u) := by
  refine ⟨Pi.single ⟨j, hj⟩ (Pi.single 0 q), ?_⟩
  rw [modelMap_apply, Finset.sum_eq_single ⟨j, hj⟩, Finset.sum_eq_single 0]
  · rw [Pi.single_eq_same, Pi.single_eq_same]; rfl
  · intro a _ ha
    rw [Pi.single_eq_same, Pi.single_eq_of_ne ha, map_zero, map_zero]
  · exact fun h => (h (Finset.mem_univ _)).elim
  · intro i _ hi
    refine Finset.sum_eq_zero fun a _ => ?_
    rw [Pi.single_eq_of_ne hi, Pi.zero_apply, map_zero, map_zero]
  · exact fun h => (h (Finset.mem_univ _)).elim

/-- Every element of `J_j` is `N^j` of an element of the range. -/
lemma exists_range_pow {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j))
    (hs : N ^ s = 0) : ∀ (r j : ℕ), s ≤ j + r → ∀ y ∈ JKer N j,
      ∃ w ∈ LinearMap.range (modelMap N s u), (N ^ j) w = y := by
  intro r
  induction r with
  | zero =>
    rintro j hj _ ⟨⟨x, rfl⟩, _⟩
    refine ⟨0, Submodule.zero_mem _, ?_⟩
    rw [pow_eq_zero_of_le (show s ≤ j from hj) hs]; rfl
  | succ r ih =>
    intro j hj y hy
    by_cases hjs : s ≤ j
    · obtain ⟨x, rfl⟩ := hy.1
      exact ⟨0, Submodule.zero_mem _, by
        rw [pow_eq_zero_of_le hjs hs]; rfl⟩
    obtain ⟨h, hq⟩ := hu j (blk N j ⟨y, hy⟩)
    have hd : y - (N ^ j) (u j (blk N j ⟨y, hy⟩)) ∈ JKer N (j + 1) := by
      have : blk N j (⟨y, hy⟩ - ⟨_, h⟩) = 0 := by rw [map_sub, hq, sub_self]
      exact blk_eq_zero.1 this
    obtain ⟨w, hw, hwy⟩ := ih (j + 1) (by omega) _ hd
    refine ⟨u j (blk N j ⟨y, hy⟩) + N w, Submodule.add_mem _
      (gen_mem_range u (not_le.1 hjs) _) (pow_mem_range_modelMap hu hw), ?_⟩
    rw [map_add, ← Module.End.mul_apply (N ^ j) N, ← pow_succ, hwy, add_sub_cancel]

lemma modelMap_surjective {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j))
    (hs : N ^ s = 0) : Function.Surjective (modelMap N s u) := by
  suffices H : ∀ (m : ℕ) (x : V), (N ^ m) x = 0 → x ∈ LinearMap.range (modelMap N s u) from
    fun x => H s x (by rw [hs, LinearMap.zero_apply])
  intro m
  induction m with
  | zero => intro x hx; rw [show x = 0 from hx]; exact Submodule.zero_mem _
  | succ m ih =>
    intro x hx
    obtain ⟨w, hw, hwx⟩ := exists_range_pow hu hs s m (Nat.le_add_left s m) ((N ^ m) x)
      ⟨⟨x, rfl⟩, by rw [pow_succ'] at hx; exact hx⟩
    have := ih (x - w) (by rw [map_sub, hwx, sub_self])
    simpa using Submodule.add_mem _ this hw

/-- A relation between the last vectors of the blocks is trivial. -/
lemma gen_independent {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j))
    (q : ∀ j, Blocks N j) (h : ∑ j ∈ Finset.range s, (N ^ j) (u j (q j)) = 0) :
    ∀ j < s, q j = 0 := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  intro hj
  have hsplit := Finset.sum_range_add_sum_Ico (fun j => (N ^ j) (u j (q j))) (Nat.succ_le_of_lt hj)
  rw [h, Finset.sum_range_succ, Finset.sum_eq_zero fun i hi => by
    have hi' := Finset.mem_range.1 hi
    rw [ih i hi' (hi'.trans hj), map_zero, map_zero], zero_add] at hsplit
  obtain ⟨h1, h2⟩ := hu j (q j)
  rw [← h2, blk_eq_zero]
  show (N ^ j) (u j (q j)) ∈ JKer N (j + 1)
  rw [eq_neg_of_add_eq_zero_left hsplit]
  refine Submodule.neg_mem _ (Submodule.sum_mem _ fun i hi => ?_)
  have hanti : Antitone (JKer N) := antitone_nat_of_succ_le (jKer_succ_le N)
  exact hanti (Finset.mem_Ico.1 hi).1 (hu i (q i)).1

lemma modelMap_injective {u : ∀ j, Blocks N j →ₗ[R] V} (hu : ∀ j, IsGen N j (u j)) :
    Function.Injective (modelMap N s u) := by
  refine (injective_iff_map_eq_zero _).2 fun f hf => ?_
  -- the entries at distance at least `m` from the end of their block vanish
  suffices H : ∀ (r m : ℕ), s ≤ m + r → ∀ (j : Fin s) (a : Fin (j + 1)), a + m ≤ j → f j a = 0 from
    funext fun j => funext fun a => H s 0 (by omega) j a (by have := a.2; omega)
  intro r
  induction r with
  | zero => intro m hm j a ha; have := j.2; omega
  | succ r ih =>
    intro m hm j a ha
    by_cases hne : (a : ℕ) + (m + 1) ≤ j
    · exact ih (m + 1) (by omega) j a hne
    have h0 := congrArg (N ^ m) hf
    rw [map_zero, modelMap_apply, map_sum] at h0
    let q : ∀ i, Blocks N i := fun i =>
      if h : i < s ∧ m ≤ i then f ⟨i, h.1⟩ ⟨i - m, by show i - m < i + 1; omega⟩ else 0
    have h1 : ∑ i ∈ Finset.range s, (N ^ i) (u i (q i)) = 0 := by
      rw [← h0, ← Fin.sum_univ_eq_sum_range (fun i => (N ^ i) (u i (q i)))]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_sum]
      by_cases hi : m ≤ i
      · rw [Finset.sum_eq_single (⟨i - m, by omega⟩ : Fin (i + 1))]
        · rw [← Module.End.mul_apply, ← pow_add]
          simp only [q]
          rw [dif_pos ⟨i.2, hi⟩, Nat.add_sub_cancel' hi]
        · intro b _ hb
          have hb' : (b : ℕ) ≠ i - m := fun h => hb (Fin.ext h)
          rw [← Module.End.mul_apply, ← pow_add]
          rcases lt_or_gt_of_ne hb' with hlt | hgt
          · rw [ih (m + 1) (by omega) i b (by omega), map_zero, map_zero]
          · exact pow_gen_eq_zero (hu i) (by omega) _
        · exact fun h => (h (Finset.mem_univ _)).elim
      · simp only [q]
        rw [dif_neg (fun h => hi h.2), map_zero, map_zero]
        refine (Finset.sum_eq_zero fun b _ => ?_).symm
        rw [← Module.End.mul_apply, ← pow_add]
        exact pow_gen_eq_zero (hu i) (by omega) _
    have h2 := gen_independent hu q h1 j j.2
    simp only [q] at h2
    rw [dif_pos ⟨j.2, by omega⟩] at h2
    rw [← h2]
    exact congrArg (f j) (Fin.ext (by show (a : ℕ) = j - m; omega))

/-- **Jordan form over any ring.** If `N^s = 0` and the modules `Q_j` are projective, then `(V, N)` is
isomorphic to `⨁_{j < s} Q_j^{j+1}` with the shift. -/
theorem exists_model (N : Module.End R V) (hs : N ^ s = 0)
    [∀ j, Module.Projective R (Blocks N j)] :
    ∃ e : Model s (Blocks N) ≃ₗ[R] V, ∀ f, e (modelShift R s _ f) = N (e f) := by
  choose u hu using fun j => exists_isGen N j
  exact ⟨LinearEquiv.ofBijective (modelMap N s u)
    ⟨modelMap_injective hu, modelMap_surjective hu hs⟩, modelMap_shift hu⟩

end Structure

/-! ### Conjugacy -/

/-- Conjugate endomorphisms have isomorphic modules `Q_j`. -/
theorem gradedEquiv {N : Module.End R V} {N' : Module.End R V'} (e : V ≃ₗ[R] V')
    (he : ∀ v, e (N v) = N' (e v)) (j : ℕ) : Nonempty (Blocks N j ≃ₗ[R] Blocks N' j) := by
  have hp : ∀ (j : ℕ) (v : V), e ((N ^ j) v) = (N' ^ j) (e v) := by
    intro j
    induction j with
    | zero => intro v; rfl
    | succ j ih => intro v; rw [pow_succ, pow_succ, Module.End.mul_apply, ih, he]; rfl
  have hJ : ∀ j, (JKer N j).map e.toLinearMap = JKer N' j := by
    intro j
    ext y
    constructor
    · rintro ⟨_, ⟨⟨x, rfl⟩, hx⟩, rfl⟩
      refine ⟨⟨e x, (hp j x).symm⟩, ?_⟩
      show N' (e _) = 0
      rw [← he, show N ((N ^ j) x) = 0 from hx, map_zero]
    · rintro ⟨⟨x, rfl⟩, hx⟩
      refine ⟨(N ^ j) (e.symm x), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
      · apply e.injective
        rw [he, hp, e.apply_symm_apply, show N' ((N' ^ j) x) = 0 from hx, map_zero]
      · show e _ = _
        rw [hp, e.apply_symm_apply]
  let E : JKer N j ≃ₗ[R] JKer N' j := e.submoduleMap (JKer N j) ≪≫ₗ LinearEquiv.ofEq _ _ (hJ j)
  refine ⟨Submodule.Quotient.equiv _ _ E ?_⟩
  ext ⟨y, hy⟩
  constructor
  · rintro ⟨x, hx, hxy⟩
    have : e (x : V) = y := congrArg Subtype.val hxy
    show y ∈ JKer N' (j + 1)
    rw [← hJ, ← this]
    exact ⟨x, hx, rfl⟩
  · intro hy'
    have hy' : y ∈ JKer N' (j + 1) := hy'
    rw [← hJ] at hy'
    obtain ⟨x, hx, rfl⟩ := hy'
    exact ⟨⟨x, jKer_succ_le N j hx⟩, hx, rfl⟩

/-- **Nilpotents with isomorphic projective modules `Q_j` are conjugate**, over any ring. -/
theorem exists_equiv_of_graded {N : Module.End R V} {N' : Module.End R V'} (hN : IsNilpotent N)
    (hN' : IsNilpotent N') [∀ j, Module.Projective R (Blocks N j)]
    (E : ∀ j, Nonempty (Blocks N j ≃ₗ[R] Blocks N' j)) :
    ∃ e : V ≃ₗ[R] V', ∀ v, e (N v) = N' (e v) := by
  obtain ⟨s, hs⟩ := hN
  obtain ⟨s', hs'⟩ := hN'
  haveI : ∀ j, Module.Projective R (Blocks N' j) := fun j => .of_equiv (E j).some
  obtain ⟨a, ha⟩ := exists_model (s := s + s') N (pow_eq_zero_of_le (Nat.le_add_right _ _) hs)
  obtain ⟨b, hb⟩ := exists_model (s := s + s') N' (pow_eq_zero_of_le (Nat.le_add_left _ _) hs')
  refine ⟨a.symm ≪≫ₗ modelCongr (fun j => (E j).some) ≪≫ₗ b, fun v => ?_⟩
  obtain ⟨f, rfl⟩ := a.surjective v
  simp only [LinearEquiv.trans_apply]
  rw [← ha, a.symm_apply_apply, a.symm_apply_apply, modelCongr_shift, hb]

/-! ### Young diagrams -/

section Diagram

/-- The shift on functions on the cells of `μ`: `(N f)(i, j) = f(i, j + 1)`. -/
def shift (R : Type) [Ring R] (μ : YoungDiagram) : Module.End R (μ.cells → R) where
  toFun f x := if hx : (x.1.1, x.1.2 + 1) ∈ μ.cells then f ⟨_, hx⟩ else 0
  map_add' f g := by funext x; dsimp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' a f := by funext x; dsimp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

lemma shift_pow (μ : YoungDiagram) (j : ℕ) (f : μ.cells → R) (x : μ.cells) :
    (shift R μ ^ j) f x = if hx : (x.1.1, x.1.2 + j) ∈ μ.cells then f ⟨_, hx⟩ else 0 := by
  induction j generalizing x with
  | zero => rw [pow_zero, dif_pos (show (x.1.1, x.1.2 + 0) ∈ μ.cells from x.2)]; rfl
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply]
    show (if hx : _ then _ else _) = _
    by_cases h1 : (x.1.1, x.1.2 + 1) ∈ μ.cells
    · rw [dif_pos h1, ih]
      simp only [add_assoc, add_comm 1 j]
    · rw [dif_neg h1, dif_neg fun h => h1 ?_]
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (by omega)
        ((YoungDiagram.mem_cells _).1 h))

/-- The rows of `μ` of length `j + 1`. -/
abbrev RowsOf (μ : YoungDiagram) (j : ℕ) : Type :=
  {x : μ.cells // x.1.2 = j ∧ (x.1.1, j + 1) ∉ μ.cells}

lemma card_rowsOf (μ : YoungDiagram) (j : ℕ) :
    Fintype.card (RowsOf μ j) = μ.colLen j - μ.colLen (j + 1) := by
  rw [← Nat.card_Ico, ← Fintype.card_coe]
  refine Fintype.card_congr
    { toFun := fun x => ⟨x.1.1.1, ?_⟩
      invFun := fun i => ⟨⟨(i.1, j), ?_⟩, rfl, ?_⟩
      left_inv := fun x => Subtype.ext (Subtype.ext (Prod.ext rfl x.2.1.symm))
      right_inv := fun _ => rfl }
  · have h1 := (YoungDiagram.mem_cells _).1 x.1.2
    have h2 := x.2.2
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen] at h2
    have h3 : x.1.1.1 < μ.colLen x.1.1.2 := YoungDiagram.mem_iff_lt_colLen.1 h1
    rw [x.2.1] at h3
    exact Finset.mem_Ico.2 ⟨not_lt.1 h2, h3⟩
  · exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 (Finset.mem_Ico.1 i.2).2)
  · rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen]
    exact not_lt.2 (Finset.mem_Ico.1 i.2).1

/-- **The modules `Q_j` of the shift** are free on the rows of length `j + 1`, over any ring. -/
theorem blocks_shift (R : Type) [Ring R] (μ : YoungDiagram) (j : ℕ) :
    Nonempty (Blocks (shift R μ) j ≃ₗ[R] (RowsOf μ j → R)) := by
  have h0 : ∀ x : RowsOf μ j, (x.1.1.1, 0) ∈ μ.cells := fun x =>
    (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (Nat.zero_le _)
      ((YoungDiagram.mem_cells _).1 x.1.2))
  let p : JKer (shift R μ) j →ₗ[R] (RowsOf μ j → R) :=
    { toFun := fun f x => (f : μ.cells → R) ⟨_, h0 x⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  -- elements of the kernel of the shift live in column `0`
  have hker : ∀ f : μ.cells → R, shift R μ f = 0 → ∀ x : μ.cells, x.1.2 ≠ 0 → f x = 0 := by
    intro f hf x hx
    have hm : (x.1.1, x.1.2 - 1) ∈ μ.cells := (YoungDiagram.mem_cells _).2
      (μ.up_left_mem le_rfl (Nat.sub_le _ _) ((YoungDiagram.mem_cells _).1 x.2))
    have he : (x.1.1, x.1.2 - 1 + 1) = x.1 := Prod.ext rfl (by show x.1.2 - 1 + 1 = x.1.2; omega)
    have := congrFun hf ⟨_, hm⟩
    change (if h : (x.1.1, x.1.2 - 1 + 1) ∈ μ.cells then f ⟨_, h⟩ else 0) = 0 at this
    rw [dif_pos (he.symm ▸ x.2)] at this
    rw [← this]
    exact congrArg f (Subtype.ext he.symm)
  -- a function on column `0` is in `J_i` when it vanishes on the rows of length at most `i`
  have hmem : ∀ (i : ℕ) (f : μ.cells → R),
      (∀ x : μ.cells, (x.1.2 ≠ 0 ∨ (x.1.1, i) ∉ μ.cells) → f x = 0) → f ∈ JKer (shift R μ) i := by
    intro i f hf
    refine ⟨⟨fun y => if h : (y.1.1, 0) ∈ μ.cells ∧ y.1.2 = i then f ⟨_, h.1⟩ else 0, ?_⟩, ?_⟩
    · funext x
      rw [shift_pow]
      by_cases hx : x.1.2 = 0
      · have hx' : (x.1.1, 0) = x.1 := Prod.ext rfl hx.symm
        by_cases hi : (x.1.1, x.1.2 + i) ∈ μ.cells
        · rw [dif_pos hi, dif_pos ⟨by rw [hx']; exact x.2, by show x.1.2 + i = i; omega⟩]
          exact congrArg f (Subtype.ext hx')
        · rw [dif_neg hi, hf x (Or.inr (by rwa [hx, zero_add] at hi))]
      · rw [hf x (Or.inl hx)]
        split_ifs with h1 h2
        · have : x.1.2 + i = i := h2.2
          omega
        · rfl
        · rfl
    · funext x
      show (if h : _ then _ else _) = _
      split_ifs with h
      · exact hf _ (Or.inl (Nat.succ_ne_zero _))
      · rfl
  have hk : LinearMap.ker p = (JKer (shift R μ) (j + 1)).submoduleOf (JKer (shift R μ) j) := by
    ext ⟨f, hf⟩
    constructor
    · intro h
      refine hmem (j + 1) f fun x hx => ?_
      by_cases hx0 : x.1.2 = 0
      · have hx1 := hx.resolve_left (fun h => h hx0)
        have hx' : (x.1.1, 0) = x.1 := Prod.ext rfl hx0.symm
        by_cases hj : (x.1.1, j) ∈ μ.cells
        · have := congrFun h (⟨⟨_, hj⟩, rfl, hx1⟩ : RowsOf μ j)
          rw [← show f ⟨(x.1.1, 0), hx'.symm ▸ x.2⟩ = f x from congrArg f (Subtype.ext hx')]
          exact this
        · obtain ⟨g, rfl⟩ := hf.1
          rw [shift_pow, dif_neg (by rwa [hx0, zero_add])]
      · exact hker f hf.2 x hx0
    · rintro ⟨⟨g, hg⟩, _⟩
      funext x
      show f ⟨_, h0 x⟩ = 0
      have : (shift R μ ^ (j + 1)) g = f := hg
      rw [← this, shift_pow]
      exact dif_neg (by show (x.1.1.1, 0 + (j + 1)) ∉ μ.cells; rw [zero_add]; exact x.2.2)
  have hs : Function.Surjective p := by
    intro q
    refine ⟨⟨fun y => if h : y.1.2 = 0 ∧ (y.1.1, j) ∈ μ.cells ∧ (y.1.1, j + 1) ∉ μ.cells then
      q ⟨⟨_, h.2.1⟩, rfl, h.2.2⟩ else 0, hmem j _ fun x hx => dif_neg fun h => ?_⟩, ?_⟩
    · exact hx.elim (fun h' => h' h.1) fun h' => h' h.2.1
    · funext x
      have hx : (x.1.1.1, j) = x.1.1 := Prod.ext rfl x.2.1.symm
      refine (dif_pos ⟨rfl, by rw [hx]; exact x.1.2, x.2.2⟩).trans ?_
      exact congrArg q (Subtype.ext (Subtype.ext hx))
  exact ⟨(Submodule.quotEquivOfEq _ _ hk).symm ≪≫ₗ p.quotKerEquivOfSurjective hs⟩

lemma shift_nilpotent (R : Type) [Ring R] (μ : YoungDiagram) : IsNilpotent (shift R μ) := by
  refine ⟨μ.cells.sup (fun x => x.2) + 1, LinearMap.ext fun f => funext fun x => ?_⟩
  rw [shift_pow]
  refine dif_neg fun h => ?_
  have := Finset.le_sup (f := fun x : ℕ × ℕ => x.2) h
  dsimp only at this
  omega

/-- The diagram with `m j` rows of length `j + 1`, for `j < s`. -/
lemma exists_diagram_of_mult (m : ℕ → ℕ) {s : ℕ} (hm : ∀ j, s ≤ j → m j = 0) :
    ∃ μ : YoungDiagram, ∀ j, μ.colLen j - μ.colLen (j + 1) = m j := by
  let c : ℕ → ℕ := fun j => ∑ i ∈ Finset.Ico j s, m i
  have hc : ∀ j, c j = m j + c (j + 1) := by
    intro j
    by_cases h : j < s
    · exact Finset.sum_eq_sum_Ico_succ_bot h m
    · simp only [c]
      rw [Finset.Ico_eq_empty h, Finset.Ico_eq_empty (by omega), hm j (not_lt.1 h),
        Finset.sum_empty, zero_add]
  have hanti : Antitone c := antitone_nat_of_succ_le fun j => by rw [hc j]; omega
  let μ : YoungDiagram :=
    { cells := (Finset.range (c 0) ×ˢ Finset.range s).filter fun x => x.1 < c x.2
      isLowerSet := by
        rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨h1, h2⟩ hx
        simp only [Finset.coe_filter, Finset.mem_product, Finset.mem_range, Set.mem_setOf_eq]
          at hx ⊢
        dsimp only at h1 h2
        have := hanti h2
        have := hanti (Nat.zero_le b')
        omega }
  have hμ : ∀ j, μ.colLen j = c j := by
    intro j
    refine eq_of_forall_lt_iff fun i => ?_
    rw [← YoungDiagram.mem_iff_lt_colLen, ← YoungDiagram.mem_cells]
    show (i, j) ∈ (Finset.range (c 0) ×ˢ Finset.range s).filter _ ↔ _
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    refine ⟨fun h => h.2, fun h => ⟨⟨h.trans_le (hanti (Nat.zero_le j)), ?_⟩, h⟩⟩
    by_contra hs'
    rw [show c j = 0 by simp only [c]; rw [Finset.Ico_eq_empty hs', Finset.sum_empty]] at h
    omega
  exact ⟨μ, fun j => by rw [hμ, hμ, hc j]; omega⟩

/-- `N` has Jordan type `μ`: it is conjugate to the shift on the cells of `μ`. -/
def HasForm (N : Module.End R V) (μ : YoungDiagram) : Prop :=
  ∃ e : V ≃ₗ[R] (μ.cells → R), ∀ v, e (N v) = shift R μ (e v)

/-- The type of a nilpotent, read from the modules `Q_j`. -/
theorem hasForm_iff {N : Module.End R V} (hN : IsNilpotent N) (μ : YoungDiagram) :
    HasForm N μ ↔ ∀ j, Nonempty (Blocks N j ≃ₗ[R] (RowsOf μ j → R)) := by
  constructor
  · rintro ⟨e, he⟩ j
    exact ⟨(gradedEquiv e he j).some ≪≫ₗ (blocks_shift R μ j).some⟩
  · intro h
    haveI : ∀ j, Module.Projective R (Blocks N j) := fun j => .of_equiv (h j).some.symm
    exact exists_equiv_of_graded hN (shift_nilpotent R μ) fun j =>
      ⟨(h j).some ≪≫ₗ (blocks_shift R μ j).some.symm⟩

/-- **Jordan form over any ring**: if every `Q_j` is free of finite rank, `N` has a Young diagram as
its type. -/
theorem exists_jordanForm {N : Module.End R V} (hN : IsNilpotent N) (m : ℕ → ℕ)
    (h : ∀ j, Nonempty (Blocks N j ≃ₗ[R] (Fin (m j) → R))) : ∃ μ, HasForm N μ := by
  obtain ⟨s, hs⟩ := hN
  -- `Q_j = 0` for `j ≥ s`
  have h0 : ∀ j, s ≤ j → Subsingleton (Blocks N j) := by
    intro j hj
    refine ⟨fun a b => ?_⟩
    have : ∀ a : Blocks N j, a = 0 := by
      intro a
      obtain ⟨⟨_, ⟨x, rfl⟩, hx⟩, rfl⟩ := Submodule.mkQ_surjective _ a
      refine (Submodule.Quotient.mk_eq_zero _).2 ?_
      show (N ^ j) x ∈ JKer N (j + 1)
      rw [pow_eq_zero_of_le hj hs]
      exact Submodule.zero_mem _
    rw [this a, this b]
  obtain ⟨μ, hμ⟩ := exists_diagram_of_mult (fun j => if j < s then m j else 0) (s := s)
    fun j hj => if_neg (not_lt.2 hj)
  refine ⟨μ, (hasForm_iff ⟨s, hs⟩ μ).2 fun j => ?_⟩
  have hcard : Fintype.card (RowsOf μ j) = if j < s then m j else 0 := by rw [card_rowsOf, hμ]
  by_cases hj : j < s
  · rw [if_pos hj] at hcard
    exact ⟨(h j).some ≪≫ₗ LinearEquiv.funCongrLeft R R (Fintype.equivFinOfCardEq hcard)⟩
  · rw [if_neg hj] at hcard
    haveI := h0 j (not_lt.1 hj)
    haveI := Fintype.card_eq_zero_iff.1 hcard
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩

/-- **When the Jordan form exists**: exactly when every `Q_j` is free of finite rank. -/
theorem jordanForm_iff {N : Module.End R V} (hN : IsNilpotent N) :
    (∃ μ, HasForm N μ) ↔ ∀ j, ∃ m : ℕ, Nonempty (Blocks N j ≃ₗ[R] (Fin m → R)) := by
  constructor
  · rintro ⟨μ, h⟩ j
    exact ⟨_, ⟨((hasForm_iff hN μ).1 h j).some ≪≫ₗ
      LinearEquiv.funCongrLeft R R (Fintype.equivFin (RowsOf μ j)).symm⟩⟩
  · intro h
    choose m hm using h
    exact exists_jordanForm hN m hm

/-- **The type is unique**, over any ring in which the rank of a finite free module is well
defined, in particular over every non-zero commutative ring. -/
theorem jordanForm_unique [InvariantBasisNumber R] {N : Module.End R V} (hN : IsNilpotent N)
    {μ ν : YoungDiagram} (hμ : HasForm N μ) (hν : HasForm N ν) : μ = ν := by
  have h1 : ∀ j, μ.colLen j - μ.colLen (j + 1) = ν.colLen j - ν.colLen (j + 1) := by
    intro j
    rw [← card_rowsOf, ← card_rowsOf]
    exact card_eq_of_linearEquiv R (((hasForm_iff hN μ).1 hμ j).some.symm ≪≫ₗ
      ((hasForm_iff hN ν).1 hν j).some)
  have hz : ∀ ρ : YoungDiagram, ∃ s, ∀ j, s ≤ j → ρ.colLen j = 0 := by
    intro ρ
    refine ⟨ρ.cells.sup (fun x => x.2) + 1, fun j hj => ?_⟩
    by_contra h
    have := Finset.le_sup (f := fun x : ℕ × ℕ => x.2) ((YoungDiagram.mem_cells _).2
      (YoungDiagram.mem_iff_lt_colLen.2 (Nat.pos_of_ne_zero h)))
    dsimp only at this
    omega
  obtain ⟨s, hs⟩ := hz μ
  obtain ⟨s', hs'⟩ := hz ν
  have h2 : ∀ r j, s + s' ≤ j + r → μ.colLen j = ν.colLen j := by
    intro r
    induction r with
    | zero => intro j hj; rw [hs j (by omega), hs' j (by omega)]
    | succ r ih =>
      intro j hj
      have a := ih (j + 1) (by omega)
      have b := h1 j
      have c := μ.colLen_anti j (j + 1) (Nat.le_succ j)
      have d := ν.colLen_anti j (j + 1) (Nat.le_succ j)
      omega
  apply YoungDiagram.ext
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    YoungDiagram.mem_iff_lt_colLen, h2 (s + s') j (Nat.le_add_left _ _)]

/-- **A Jordan basis over any ring**, indexed by the cells of the type: `N` moves each cell one
column back, and kills column `0`. -/
theorem exists_jordanBasis {N : Module.End R V} {μ : YoungDiagram} (h : HasForm N μ) :
    ∃ b : Module.Basis μ.cells R V, (∀ x : μ.cells, x.1.2 = 0 → N (b x) = 0) ∧
      ∀ x y : μ.cells, y.1 = (x.1.1, x.1.2 + 1) → N (b y) = b x := by
  obtain ⟨e, he⟩ := h
  have hb : ∀ x, Module.Basis.ofEquivFun e x = e.symm (Pi.single x 1) := fun x => by
    rw [Module.Basis.coe_ofEquivFun]
  refine ⟨Module.Basis.ofEquivFun e, fun x hx => e.injective ?_, fun x y hy => e.injective ?_⟩
  · rw [he, hb, e.apply_symm_apply, map_zero]
    funext z
    show (if h : _ then _ else _) = _
    split_ifs with h
    · refine Pi.single_eq_of_ne (fun h' => ?_) _
      have : z.1.2 + 1 = x.1.2 := congrArg (fun w : μ.cells => w.1.2) h'
      omega
    · rfl
  · rw [he, hb, hb, e.apply_symm_apply, e.apply_symm_apply]
    funext z
    show (if h : _ then _ else _) = _
    by_cases hz : z = x
    · subst hz
      rw [Pi.single_eq_same, dif_pos (hy ▸ y.2)]
      rw [show (⟨(z.1.1, z.1.2 + 1), hy ▸ y.2⟩ : μ.cells) = y from Subtype.ext hy.symm]
      exact Pi.single_eq_same _ _
    · rw [Pi.single_eq_of_ne hz]
      split_ifs with h
      · refine Pi.single_eq_of_ne (fun h' => hz ?_) _
        have h2 := (congrArg Subtype.val h').trans hy
        have h3 := Prod.ext_iff.1 h2
        exact Subtype.ext (Prod.ext h3.1 (by have := h3.2; dsimp only at this; omega))
      · rfl

/-- Nilpotents of the same type are conjugate, over any ring. -/
theorem exists_equiv_of_hasForm {N : Module.End R V} {N' : Module.End R V'} {μ : YoungDiagram}
    (h : HasForm N μ) (h' : HasForm N' μ) : ∃ e : V ≃ₗ[R] V', ∀ v, e (N v) = N' (e v) := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := h'
  refine ⟨a ≪≫ₗ b.symm, fun v => ?_⟩
  simp only [LinearEquiv.trans_apply]
  rw [LinearEquiv.symm_apply_eq, hb, b.apply_symm_apply, ha]

/-- **Nilpotent endomorphisms over a ring.** (1) If the modules `Q_j` of `N` are projective, `N'` is
conjugate to `N` exactly when it has isomorphic modules `Q_j`. (2) `N` has type `μ` exactly when
every `Q_j` is free with one basis vector for each row of `μ` of length `j + 1`. (3) `N` has some
type exactly when every `Q_j` is free of finite rank. (4) The type is unique if ranks of finite
free modules are well defined. -/
theorem nilpotent_classification {N : Module.End R V} (hN : IsNilpotent N) :
    ((∀ j, Module.Projective R (Blocks N j)) → ∀ (V' : Type) [AddCommGroup V'] [Module R V']
      (N' : Module.End R V'), IsNilpotent N' →
        ((∃ e : V ≃ₗ[R] V', ∀ v, e (N v) = N' (e v)) ↔
          ∀ j, Nonempty (Blocks N j ≃ₗ[R] Blocks N' j))) ∧
    (∀ μ, HasForm N μ ↔ ∀ j, Nonempty (Blocks N j ≃ₗ[R] (RowsOf μ j → R))) ∧
    ((∃ μ, HasForm N μ) ↔ ∀ j, ∃ m : ℕ, Nonempty (Blocks N j ≃ₗ[R] (Fin m → R))) ∧
    (InvariantBasisNumber R → ∀ μ ν, HasForm N μ → HasForm N ν → μ = ν) :=
  ⟨fun _ _ _ _ _ hN' => ⟨fun ⟨e, he⟩ => gradedEquiv e he, exists_equiv_of_graded hN hN'⟩,
    hasForm_iff hN, jordanForm_iff hN, fun _ _ _ => jordanForm_unique hN⟩

end Diagram

end QOU.Springer
