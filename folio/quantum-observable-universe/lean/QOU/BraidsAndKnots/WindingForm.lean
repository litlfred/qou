import CompactQuantumMetrics.OqSLTorusWeights
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms
import Mathlib.CategoryTheory.Monoidal.Category
import QOU.BraidsAndKnots.ClosureReebWeight

/-!
# QOU.BraidsAndKnots.WindingForm — a form on the aether whose weight is the winding

`ClosureReebWeight` proves the fermion–boson rule for `T(2,n)` under the assumption that the weight
of a form is the winding of the closure. This file constructs such a form in `O_q(SL_n)`, the
function algebra of the aether, over any commutative ring and for any unit `q`.

Label each component of the closure of a braid by a weight vector of the fundamental object. The
**closure form** is the product over the strands `k` of the matrix coefficients
`x_{c(k), c(π k)}`. The strand `k` ends where the strand `π k` starts, and both carry the label of
their component.

* `closureForm_mem`: for the circle that acts by `ρ` on the left and by `κ` on the right, the
  weight of the form is the sum over the strands of `ρ + κ` at the label.
* `closureForm_ne_zero`: the form is not zero, since it restricts to a unit on the torus.
* Two weight vectors, of weights `1` and `-1`: a labelling is an orientation. The circle that acts
  `r` times on the left and `s` times on the right gives the weight `(r + s)` times the winding
  (`orientedForm_mem`). The charge circle has `(r, s) = (0, 1)`. The thermal grading is half of
  `(1, 1)`. Both give the winding. The adjoint action has `r + s = 0` and gives zero.
* `fermion_boson_rule`: if `r + s ≠ 0`, then `T(2,n)` is a fermion for odd `n` and every
  orientation; for even `n` it is a boson exactly for the antiparallel orientations.
* `parallel_neZeroPart`, `unoriented_neZeroPart`: the antiparallel hypothesis cannot be dropped.
  The parallel orientations have a part of non-zero weight, and so has the trace over all labels.
* `weight_eq_zero`, `braid_weight_eq_zero`: no weight on the objects of the category, and no additive
  weight of braids, gives the rule. The orientation is needed.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.WindingForm

open Finset QOU.AlgebraicSubstrate.OqMat QOU.BraidsAndKnots.ClosureReebWeight AddMonoidAlgebra

variable {R : Type*} [CommRing R] {q : Rˣ}

section General

variable {n m : ℕ} {ρ κ : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} {hκ : ∑ i, κ i = 0}

variable (R q) in
/-- The product of the matrix coefficients `x_{c(k), d(k)}` over the strands. -/
noncomputable def strandProd (c d : Fin m → Fin n) : OqSL R q n :=
  (List.ofFn fun k => slx R q n (c k) (d k)).prod

theorem strandProd_mem (c d : Fin m → Fin n) : strandProd R q c d ∈
    torusWeight R q ρ κ hρ hκ (∑ k, ρ (c k) + ∑ k, κ (d k)) := by
  have h := SetLike.list_prod_ofFn_mem_graded (A := torusWeight R q ρ κ hρ hκ) _
    (fun k => slx R q n (c k) (d k)) fun k => slx_mem (c k) (d k)
  rwa [List.sum_ofFn, sum_add_distrib] at h

theorem torusRestrict_strandProd (c d : Fin m → Fin n) :
    torusRestrict R q ρ hρ (strandProd R q c d) =
      if c = d then single (∑ k, ρ (c k)) 1 else 0 := by
  rw [strandProd, map_list_prod, List.map_ofFn]
  simp only [Function.comp_def, torusRestrict_slx]
  split_ifs with h
  · subst h
    simp only [if_true]
    rw [prod_ofFn_single]
    simp [List.ofFn_const]
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 h
    exact List.prod_eq_zero (List.mem_ofFn.2 ⟨k, if_neg hk⟩)

variable (R q) in
/-- The form of a closed braid with strand permutation `π`, for a label on each component. -/
noncomputable def closureForm (π : Equiv.Perm (Fin m)) (c : Component π → Fin n) :
    OqSL R q n :=
  strandProd R q (fun k => c (comp π k)) fun k => c (comp π (π k))

theorem comp_apply (π : Equiv.Perm (Fin m)) (k : Fin m) : comp π (π k) = comp π k :=
  Quotient.sound ⟨⟨π, Subgroup.mem_zpowers _⟩, rfl⟩

/-- **The weight of the closure form** is the sum of `ρ + κ` over the labels of the strands. -/
theorem closureForm_mem (π : Equiv.Perm (Fin m)) (c : Component π → Fin n) :
    closureForm R q π c ∈ torusWeight R q ρ κ hρ hκ (∑ k, (ρ + κ) (c (comp π k))) := by
  have h := strandProd_mem (R := R) (q := q) (hρ := hρ) (hκ := hκ) (fun k => c (comp π k))
    fun k => c (comp π (π k))
  simp only [comp_apply, ← sum_add_distrib] at h
  simpa only [closureForm, comp_apply, Pi.add_apply] using h

theorem closureForm_ne_zero [Nontrivial R] (π : Equiv.Perm (Fin m)) (c : Component π → Fin n) :
    closureForm R q π c ≠ 0 := by
  intro h
  have h1 := torusRestrict_strandProd (R := R) (q := q) (ρ := 0) (hρ := by simp)
    (fun k => c (comp π k)) fun k => c (comp π (π k))
  rw [show strandProd R q _ _ = 0 from h, map_zero, if_pos (by simp only [comp_apply])] at h1
  exact one_ne_zero (Finsupp.single_eq_zero.1 h1.symm)

/-- **The adjoint action is the only one that gives weight zero to every closed braid.** -/
theorem closureForm_weight_zero_iff [Nontrivial R] :
    (∀ (m : ℕ) (π : Equiv.Perm (Fin m)) (c : Component π → Fin n),
      neZeroPart (torusWeight R q ρ κ hρ hκ) (closureForm R q π c) = 0) ↔ κ = -ρ := by
  constructor
  · intro h
    funext i
    have h1 := (neZeroPart_eq_zero_iff _ (closureForm_mem 1 fun _ => i)
      (closureForm_ne_zero (R := R) (q := q) (1 : Equiv.Perm (Fin 1)) fun _ => i)).1 (h 1 1 _)
    rw [Fin.sum_univ_one, Pi.add_apply] at h1
    exact (neg_eq_of_add_eq_zero_right h1).symm
  · rintro rfl m π c
    exact (neZeroPart_eq_zero_iff _ (closureForm_mem π c) (closureForm_ne_zero π c)).2 (by simp)

/-- **The trace over all labels.** Let `B` be the array of an operator on the `m`-fold tensor power
that preserves the weight `κ`. Suppose that one labelling `t` has non-zero weight and a non-zero
diagonal entry, and that some circle `τ` in the torus tells `t` apart from all other labellings.
Then the trace of `B` against the matrix coefficients has a part of non-zero weight. -/
theorem fullTrace_neZeroPart (B : (Fin m → Fin n) → (Fin m → Fin n) → R)
    (hB : ∀ c d, B c d ≠ 0 → ∑ k, κ (c k) = ∑ k, κ (d k)) (t : Fin m → Fin n)
    (τ : Fin n → ℤ) (hτ : ∑ i, τ i = 0) (ht : ∀ c, ∑ k, τ (c k) = ∑ k, τ (t k) → c = t)
    (h0 : ∑ k, (ρ + κ) (t k) ≠ 0) (hBt : B t t ≠ 0) :
    neZeroPart (torusWeight R q ρ κ hρ hκ) (∑ c, ∑ d, B c d • strandProd R q c d) ≠ 0 := by
  have hterm : ∀ c d, neZeroPart (torusWeight R q ρ κ hρ hκ) (B c d • strandProd R q c d) =
      if ∑ k, (ρ + κ) (c k) = 0 then 0 else B c d • strandProd R q c d := by
    intro c d
    by_cases hz : B c d = 0
    · simp [neZeroPart, hz]
    have hm := Submodule.smul_mem _ (B c d)
      (strandProd_mem (R := R) (q := q) (hρ := hρ) (hκ := hκ) c d)
    rw [← hB c d hz, ← sum_add_distrib] at hm
    simp only [Pi.add_apply]
    split_ifs with h
    · rw [h] at hm
      rw [neZeroPart, DirectSum.decompose_of_mem_same _ hm, sub_self]
    · rw [neZeroPart, DirectSum.decompose_of_mem_ne _ hm h, sub_zero]
  have hsum : neZeroPart (torusWeight R q ρ κ hρ hκ) (∑ c, ∑ d, B c d • strandProd R q c d) =
      ∑ c, ∑ d, if ∑ k, (ρ + κ) (c k) = 0 then 0 else B c d • strandProd R q c d := by
    simp only [← hterm]
    change _ - GradedRing.proj (torusWeight R q ρ κ hρ hκ) 0 _ =
      ∑ c, ∑ d, (_ - GradedRing.proj (torusWeight R q ρ κ hρ hκ) 0 _)
    simp only [map_sum, sum_sub_distrib]
  rw [hsum]
  intro h
  let e : OqSL R q n →+ R := (Finsupp.applyAddHom (∑ k, τ (t k))).comp
    (torusRestrict R q τ hτ : OqSL R q n →+ AddMonoidAlgebra R ℤ)
  have he : ∀ c d, e (B c d • strandProd R q c d) = if c = d ∧ c = t then B c d else 0 := by
    intro c d
    change (torusRestrict R q τ hτ (B c d • strandProd R q c d)) (∑ k, τ (t k)) = _
    rw [map_smul, torusRestrict_strandProd]
    by_cases hcd : c = d
    · rw [if_pos hcd, smul_single, single_apply, smul_eq_mul, mul_one]
      exact if_congr ⟨fun h => ⟨hcd, ht c h⟩, fun h => by rw [h.2]⟩ rfl rfl
    · rw [if_neg hcd, if_neg fun h => hcd h.1, smul_zero]
      rfl
  have h1 := congrArg e h
  rw [map_sum, sum_eq_single t, map_sum, sum_eq_single t, if_neg h0, he, if_pos ⟨rfl, rfl⟩,
    map_zero] at h1
  · exact hBt h1
  · intro d _ hd
    rw [if_neg h0, he, if_neg fun h => hd h.1.symm]
  · exact fun h => absurd (mem_univ _) h
  · intro c _ hc
    rw [map_sum]
    refine sum_eq_zero fun d _ => ?_
    split_ifs
    · exact map_zero e
    · rw [he, if_neg fun h => hc h.2]
  · exact fun h => absurd (mem_univ _) h

end General

section TwoLabels

/-- The weights of the two weight vectors of the fundamental object of `SL_2`. -/
def wt : Fin 2 → ℤ := ![1, -1]

theorem sum_smul_wt (r : ℤ) : ∑ i, (r • wt) i = 0 := by simp [wt, Fin.sum_univ_two]

/-- The weight vector of a sign. -/
def label (u : ℤˣ) : Fin 2 := if u = 1 then 0 else 1

theorem wt_label (u : ℤˣ) : wt (label u) = u := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> decide

variable (R q) in
/-- The grading of `O_q(SL_2)` by `r` times the left weight plus `s` times the right weight. -/
noncomputable abbrev lrWeight (r s : ℤ) := torusWeight R q (r • wt) (s • wt)
  (sum_smul_wt r) (sum_smul_wt s)

variable (R q) in
/-- The form of an oriented closed braid. -/
noncomputable def orientedForm {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ) :
    OqSL R q 2 := closureForm R q π fun c => label (o c)

/-- **The weight is the winding**, times `r + s`. -/
theorem orientedForm_mem (r s : ℤ) {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ) :
    orientedForm R q π o ∈ lrWeight R q r s ((r + s) * winding π o) := by
  have h := closureForm_mem (R := R) (q := q) (hρ := sum_smul_wt r) (hκ := sum_smul_wt s) π
    fun c => label (o c)
  simp only [← add_smul, Pi.smul_apply, wt_label, smul_eq_mul, ← mul_sum] at h
  exact h

theorem neZeroPart_orientedForm_iff [Nontrivial R] {r s : ℤ} (hrs : r + s ≠ 0) {m : ℕ}
    (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ) :
    neZeroPart (lrWeight R q r s) (orientedForm R q π o) = 0 ↔ winding π o = 0 := by
  rw [neZeroPart_eq_zero_iff _ (orientedForm_mem r s π o) (closureForm_ne_zero π _), mul_eq_zero,
    or_iff_right hrs]

/-- **The fermion–boson rule for `T(2,n)`.** Let the circle act `r` times on the left and `s` times
on the right, with `r + s ≠ 0`. For odd `n` the form of `T(2,n)` has a part of non-zero weight for
every orientation. For even `n` it has none exactly for the antiparallel orientations, and these
exist. -/
theorem fermion_boson_rule [Nontrivial R] {r s : ℤ} (hrs : r + s ≠ 0) (n : ℕ) :
    (n % 2 = 1 → ∀ o,
      neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) ≠ 0) ∧
    (n % 2 = 0 → ∃ o,
      neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) = 0) ∧
    ∀ o, neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) = 0 ↔
      o (comp _ 0) = -o (comp _ 1) := by
  simp only [ne_eq, neZeroPart_orientedForm_iff hrs]
  exact t2_weight n

theorem wt_le (i : Fin 2) : wt i ≤ 1 := by fin_cases i <;> decide

theorem eq_zero_of_wt (i : Fin 2) (h : wt i = 1) : i = 0 := by
  fin_cases i
  · rfl
  · exact absurd h (by decide)

/-- **The rule needs an orientation.** Sum over all labels instead, against any operator `B` on
`V^{⊗m}` that preserves the weight and does not kill the highest weight vector, such as the action
of a braid. The result has a part of non-zero weight, for every `m ≥ 1`. In particular this holds
for `T(2,n)` with `n` even. -/
theorem unoriented_neZeroPart {r s : ℤ} (hrs : r + s ≠ 0) {m : ℕ} (hm : m ≠ 0)
    (B : (Fin m → Fin 2) → (Fin m → Fin 2) → R)
    (hB : ∀ c d, B c d ≠ 0 → ∑ k, wt (c k) = ∑ k, wt (d k)) (hB0 : B 0 0 ≠ 0) :
    neZeroPart (lrWeight R q r s) (∑ c, ∑ d, B c d • strandProd R q c d) ≠ 0 := by
  refine fullTrace_neZeroPart B (fun c d h => ?_) 0 wt (by decide) (fun c hc => ?_) ?_ hB0
  · simp only [Pi.smul_apply, ← smul_sum, hB c d h]
  · have h := (sum_eq_sum_iff_of_le fun k _ => wt_le (c k)).1 (hc.trans rfl)
    exact funext fun k => eq_zero_of_wt _ (h k (mem_univ k))
  · have h1 : wt 0 = 1 := rfl
    simp [h1, hrs, hm]

/-- For even `n` the two parallel orientations of `T(2,n)` have a part of non-zero weight. So the
antiparallel hypothesis cannot be dropped. -/
theorem parallel_neZeroPart [Nontrivial R] {r s : ℤ} (hrs : r + s ≠ 0) (n : ℕ) (u : ℤˣ) :
    neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) fun _ => u) ≠ 0 := by
  rw [ne_eq, (fermion_boson_rule hrs n).2.2]
  rcases Int.units_eq_one_or u with rfl | rfl <;> decide

-- Ref: [leitner2026]
/-- **The winding form** (`prop:winding-form`). Let `R` be a non-trivial commutative ring and `q` a
unit. Let the circle act on `O_q(SL_2)` with weight `r` times the left plus `s` times the right.

1. The form of an oriented closed braid is not zero, and its weight is `r + s` times the winding.
2. If `r + s ≠ 0`, the form of `T(2,n)` has a part of non-zero weight for every orientation when `n`
   is odd. When `n` is even it has none exactly for the antiparallel orientations.
3. If `r + s ≠ 0`, the trace over all labels has a part of non-zero weight, for every operator that
   preserves the weight and does not kill the highest weight vector. -/
theorem winding_form [Nontrivial R] (r s : ℤ) :
    (∀ {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ), orientedForm R q π o ≠ 0 ∧
      orientedForm R q π o ∈ lrWeight R q r s ((r + s) * winding π o)) ∧
    (r + s ≠ 0 → ∀ n : ℕ,
      (n % 2 = 1 → ∀ o, neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) ≠ 0) ∧
      (n % 2 = 0 → ∃ o, neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) = 0) ∧
      ∀ o, neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) = 0 ↔
        o (comp _ 0) = -o (comp _ 1)) ∧
    (r + s ≠ 0 → ∀ {m : ℕ}, m ≠ 0 → ∀ B : (Fin m → Fin 2) → (Fin m → Fin 2) → R,
      (∀ c d, B c d ≠ 0 → ∑ k, wt (c k) = ∑ k, wt (d k)) → B 0 0 ≠ 0 →
        neZeroPart (lrWeight R q r s) (∑ c, ∑ d, B c d • strandProd R q c d) ≠ 0) :=
  ⟨fun π o => ⟨closureForm_ne_zero π _, orientedForm_mem r s π o⟩,
    fun h n => fermion_boson_rule h n, fun h _ hm B hB hB0 => unoriented_neZeroPart h hm B hB hB0⟩

end TwoLabels

section NoGo

open CategoryTheory MonoidalCategory

/-- **No weight on the category itself gives the rule.** Let `ω` assign to each object an element of
a torsion-free group, additive on tensor products and equal on two objects with a non-zero map
between them. If there is a non-zero map `V ⊗ V ⟶ 𝟙`, as the axioms ask, then `ω V = 0`. So the
sign of a component is a choice of weight vector and not a property of the object. -/
theorem weight_eq_zero {C : Type*} [Category C] [MonoidalCategory C] [Limits.HasZeroMorphisms C]
    {A : Type*} [AddGroup A] [IsAddTorsionFree A] (ω : C → A)
    (hω : ∀ X Y, ω (X ⊗ Y) = ω X + ω Y) (hmap : ∀ X Y (f : X ⟶ Y), f ≠ 0 → ω X = ω Y)
    (h1 : 𝟙 (𝟙_ C) ≠ 0) {V : C} (ε : V ⊗ V ⟶ 𝟙_ C) (hε : ε ≠ 0) : ω V = 0 := by
  have hu : ω (𝟙_ C) = 0 := by
    have h := hmap _ _ (λ_ (𝟙_ C)).hom fun h => h1 (by
      rw [← (λ_ (𝟙_ C)).inv_hom_id, h, Limits.comp_zero])
    rwa [hω, add_eq_left] at h
  have h := (hω V V).symm.trans ((hmap _ _ ε hε).trans hu)
  exact nsmul_right_injective two_ne_zero (by simpa only [two_nsmul, add_zero] using h)

/-- **No additive weight of braids gives the rule.** A homomorphism from a group to a torsion-free
abelian group that vanishes on `σ²` vanishes on every power of `σ`. -/
theorem braid_weight_eq_zero {G A : Type*} [Group G] [AddCommGroup A] [IsAddTorsionFree A]
    (φ : Additive G →+ A) (σ : G) (h : φ (.ofMul (σ ^ 2)) = 0) (n : ℕ) :
    φ (.ofMul (σ ^ n)) = 0 := by
  rw [ofMul_pow, map_nsmul] at h ⊢
  rw [show φ (.ofMul σ) = 0 from nsmul_right_injective two_ne_zero (h.trans (smul_zero 2).symm),
    smul_zero]

end NoGo

end QOU.BraidsAndKnots.WindingForm
