import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Finsupp.Pi
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Finsupp.Span
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Lusztig's bilinear form on words

Let `A` be a commutative ring, `I` a set and `χ : I → I → Aˣ` symmetric. On the free module `V` on
the words in `I` there is one bilinear form with `(∅, ∅) = 1`, `(∅, w) = 0` for `w ≠ ∅` and
`(i w, y) = (w, L_i y)`, where `L_i` is the twisted derivation

  `L_i (j w) = δ_{ij} w + χ_{ij} · j (L_i w)`.

* `form_symm`: the form is symmetric;
* `form_snoc`: `(w i, y) = (w, R_i y)` for `R_i (j w) = j (R_i w) + δ_{ij} χ_i(w) w`, where
  `χ_i(w) = ∏_{k ∈ w} χ_{ik}`;
* `form_eq_zero_of_not_perm`: words that are not rearrangements of one another are orthogonal.

For `χ_{ij} = q^{(α_i, α_j)}` the quotient of `V` by the radical of the form is Lusztig's algebra `𝐟`,
the lower half of the quantum group. Neither the Serre relations nor any division is used.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Ch. 1
-/

namespace QuantumWeight.WordForm

variable {A : Type*} [CommRing A] {I : Type*} [DecidableEq I] (χ : I → I → Aˣ)

/-- `x ↦ i x`. -/
noncomputable def cons (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lmapDomain A A (List.cons i)

/-- `x ↦ x i`. -/
noncomputable def snoc (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lmapDomain A A (· ++ [i])

/-- The basis vector of a word. -/
noncomputable def wd (A : Type*) [CommRing A] {I : Type*} (w : List I) : List I →₀ A :=
  Finsupp.single w 1

omit [DecidableEq I] in
@[simp] lemma cons_wd (i : I) (w : List I) : cons i (wd A w) = wd A (i :: w) := by
  simp [cons, wd, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

omit [DecidableEq I] in
@[simp] lemma snoc_wd (i : I) (w : List I) : snoc i (wd A w) = wd A (w ++ [i]) := by
  simp [snoc, wd, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

omit [DecidableEq I] in
/-- Linear maps that agree on words are equal. -/
lemma hom_ext {N : Type*} [AddCommGroup N] [Module A N] {f g : (List I →₀ A) →ₗ[A] N}
    (h : ∀ w, f (wd A w) = g (wd A w)) : f = g :=
  Finsupp.lhom_ext' fun w => LinearMap.ext_ring (h w)

/-- `χ_i(w) = ∏_{k ∈ w} χ_{ik}`. -/
def chi (i : I) (w : List I) : Aˣ := (w.map (χ i)).prod

omit [DecidableEq I] in
@[simp] lemma chi_nil (i : I) : chi χ i [] = 1 := rfl

omit [DecidableEq I] in
@[simp] lemma chi_cons (i j : I) (w : List I) : chi χ i (j :: w) = χ i j * chi χ i w := by
  simp [chi]

omit [DecidableEq I] in
lemma chi_perm (i : I) {w w' : List I} (h : w.Perm w') : chi χ i w = chi χ i w' :=
  (h.map _).prod_eq

/-- `L_i` on words. -/
noncomputable def lW (i : I) : List I → (List I →₀ A)
  | [] => 0
  | j :: w => (if i = j then wd A w else 0) + (χ i j : A) • cons j (lW i w)

/-- `R_i` on words. -/
noncomputable def rW (i : I) : List I → (List I →₀ A)
  | [] => 0
  | j :: w => cons j (rW i w) + if i = j then (chi χ i w : A) • wd A w else 0

/-- `L_i`. -/
noncomputable def lD (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ (lW χ i)

/-- `R_i`. -/
noncomputable def rD (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ (rW χ i)

@[simp] lemma lD_wd (i : I) (w : List I) : lD χ i (wd A w) = lW χ i w := by
  simp [lD, wd]

@[simp] lemma rD_wd (i : I) (w : List I) : rD χ i (wd A w) = rW χ i w := by
  simp [rD, wd]

lemma lD_cons (i j : I) (x : List I →₀ A) :
    lD χ i (cons j x) = (if i = j then x else 0) + (χ i j : A) • cons j (lD χ i x) := by
  suffices h : lD χ i ∘ₗ cons j
      = (if i = j then LinearMap.id else 0) + (χ i j : A) • (cons j ∘ₗ lD χ i) by
    have := LinearMap.congr_fun h x
    split_ifs at this ⊢ <;> simpa using this
  refine hom_ext fun w => ?_
  split_ifs with h <;> simp [lW, h]

/-- The coefficient of the empty word. -/
noncomputable def eps : (List I →₀ A) →ₗ[A] A := Finsupp.lapply []

omit [DecidableEq I] in
@[simp] lemma eps_nil : eps (wd A ([] : List I)) = 1 := by simp [eps, wd]

omit [DecidableEq I] in
@[simp] lemma eps_cons (i : I) (x : List I →₀ A) : eps (cons i x) = 0 := by
  suffices h : eps ∘ₗ cons (A := A) i = 0 from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  rw [LinearMap.comp_apply, cons_wd]
  simp [eps, wd]

/-- The form, on words in the first argument. -/
noncomputable def formW : List I → ((List I →₀ A) →ₗ[A] A)
  | [] => eps
  | i :: w => formW w ∘ₗ lD χ i

/-- **Lusztig's form.** -/
noncomputable def form : (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] A :=
  Finsupp.lift _ A _ (formW χ)

@[simp] lemma form_wd (w : List I) : form χ (wd A w) = formW χ w := by
  simp [form, wd]

/-- `(i x, y) = (x, L_i y)`. -/
lemma form_cons (i : I) (x y : List I →₀ A) : form χ (cons i x) y = form χ x (lD χ i y) := by
  suffices h : form χ ∘ₗ cons i = (LinearMap.lcomp A A (lD χ i)) ∘ₗ form χ from
    LinearMap.congr_fun (LinearMap.congr_fun h x) y
  refine hom_ext fun w => LinearMap.ext fun z => ?_
  simp [formW]

lemma form_nil_symm (x : List I →₀ A) : form χ x (wd A []) = eps x := by
  suffices h : (form χ).flip (wd A []) = eps from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  cases w with
  | nil => simp [formW]
  | cons i w =>
    rw [LinearMap.flip_apply, form_wd, ← cons_wd, eps_cons]
    simp [formW, lW]

variable (hχ : ∀ i j, χ i j = χ j i)
include hχ

/-- `(x, i y) = (L_i x, y)`. -/
lemma form_cons_right (i : I) (x y : List I →₀ A) :
    form χ x (cons i y) = form χ (lD χ i x) y := by
  suffices h : ∀ w y, form χ (wd A w) (cons i y) = form χ (lD χ i (wd A w)) y by
    have : (form χ).flip (cons i y) = (form χ).flip y ∘ₗ lD χ i := hom_ext fun w => h w y
    exact LinearMap.congr_fun this x
  intro w
  induction w with
  | nil => intro y; simp [formW, lW]
  | cons j w ih =>
    intro y
    rw [← cons_wd, form_cons, lD_cons, lD_cons, map_add, map_smul, ih, map_add,
      LinearMap.add_apply, map_smul, LinearMap.smul_apply, form_cons, hχ j i]
    congr 1
    by_cases h : i = j
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h)]; simp

/-- **The form is symmetric.** -/
theorem form_symm (x y : List I →₀ A) : form χ x y = form χ y x := by
  suffices h : ∀ w y, form χ (wd A w) y = form χ y (wd A w) by
    have : (form χ).flip y = form χ y := hom_ext fun w => h w y
    exact LinearMap.congr_fun this x
  intro w
  induction w with
  | nil => intro y; rw [form_nil_symm]; simp [formW]
  | cons i w ih => intro y; rw [← cons_wd, form_cons, ih, form_cons_right χ hχ]

omit hχ in
/-- `R_j (i x) = i (R_j x) + δ_{ij} χ_j(x) x`, on words. -/
lemma rD_cons_wd (i j : I) (w : List I) : rD χ j (cons i (wd A w)) =
    cons i (rD χ j (wd A w)) + if j = i then (chi χ j w : A) • wd A w else 0 := by
  simp [rW]

/-- `D x = χ_j(x) x`. -/
noncomputable def chiD (j : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ fun w => (chi χ j w : A) • wd A w

omit hχ [DecidableEq I] in
@[simp] lemma chiD_wd (j : I) (w : List I) : chiD χ j (wd A w) = (chi χ j w : A) • wd A w := by
  simp [chiD, wd]

omit hχ [DecidableEq I] in
lemma chiD_cons (i j : I) (x : List I →₀ A) :
    chiD χ j (cons i x) = (χ j i : A) • cons i (chiD χ j x) := by
  suffices h : chiD χ j ∘ₗ cons i = (χ j i : A) • (cons i ∘ₗ chiD χ j) from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  simp [smul_smul]

omit hχ in
lemma rD_cons (i j : I) (x : List I →₀ A) :
    rD χ j (cons i x) = cons i (rD χ j x) + if j = i then chiD χ j x else 0 := by
  suffices h : rD χ j ∘ₗ cons i = cons i ∘ₗ rD χ j + if j = i then chiD χ j else 0 by
    have := LinearMap.congr_fun h x
    split_ifs at this ⊢ <;> simpa using this
  refine hom_ext fun w => ?_
  split_ifs with h <;> simp [rW, h]

omit hχ in
/-- `χ_j(L_i x) χ_{ji} = χ_j(x)`: `L_i` removes one letter `i`. -/
lemma chiD_lD (i j : I) (x : List I →₀ A) :
    (χ j i : A) • chiD χ j (lD χ i x) = lD χ i (chiD χ j x) := by
  suffices h : (χ j i : A) • (chiD χ j ∘ₗ lD χ i) = lD χ i ∘ₗ chiD χ j from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  induction w with
  | nil => simp [lW]
  | cons k w ih =>
    simp only [LinearMap.smul_apply, LinearMap.comp_apply] at ih ⊢
    rw [← cons_wd, lD_cons, chiD_cons, map_smul, lD_cons, ← ih, map_add, map_smul, chiD_cons,
      map_smul]
    by_cases h : i = k
    · subst h; simp only [if_true]
    · simp only [if_neg h, map_zero]; module

/-- `L_i` and `R_j` commute. -/
lemma lD_rD (i j : I) (x : List I →₀ A) : lD χ i (rD χ j x) = rD χ j (lD χ i x) := by
  suffices h : lD χ i ∘ₗ rD χ j = rD χ j ∘ₗ lD χ i from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  induction w with
  | nil => simp [lW, rW]
  | cons k w ih =>
    simp only [LinearMap.comp_apply] at ih ⊢
    have h1 := chiD_lD χ i j (wd A w)
    rw [← cons_wd, rD_cons, map_add, lD_cons, lD_cons, map_add, map_smul, rD_cons, ← ih]
    by_cases h : j = k
    · subst h
      simp only [if_true, ← h1, hχ i j]
      split_ifs
      · simp; module
      · simp
    · simp only [if_neg h, map_zero]
      split_ifs <;> simp

omit hχ in
lemma eps_lD (i : I) (x : List I →₀ A) : eps (lD χ i x) = eps (rD χ i x) := by
  suffices h : eps ∘ₗ lD χ i = eps ∘ₗ rD χ i from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  cases w with
  | nil => simp [lW, rW]
  | cons k w =>
    simp only [LinearMap.comp_apply, lD_wd, rD_wd, lW, rW, map_add, map_smul, eps_cons, smul_zero,
      add_zero, zero_add]
    split_ifs
    · cases w with
      | nil => simp
      | cons l w => rw [map_smul, ← cons_wd, eps_cons, smul_zero]
    · rfl

/-- `(x i, y) = (x, R_i y)`. -/
theorem form_snoc (i : I) (x y : List I →₀ A) :
    form χ (snoc i x) y = form χ x (rD χ i y) := by
  suffices h : ∀ w y, form χ (snoc i (wd A w)) y = form χ (wd A w) (rD χ i y) by
    have : (form χ).flip y ∘ₗ snoc i = (form χ).flip (rD χ i y) := hom_ext fun w => h w y
    exact LinearMap.congr_fun this x
  intro w
  induction w with
  | nil => intro y; simpa [formW] using eps_lD χ i y
  | cons j w ih =>
    intro y
    have h1 : snoc i (wd A (j :: w)) = cons j (snoc i (wd A w)) := by simp
    rw [h1, form_cons, ih, ← lD_rD χ hχ, ← cons_wd, form_cons]

/-- `(x, y i) = (R_i x, y)`. -/
lemma form_snoc_right (i : I) (x y : List I →₀ A) :
    form χ x (snoc i y) = form χ (rD χ i x) y := by
  rw [form_symm χ hχ, form_snoc χ hχ, form_symm χ hχ]

omit hχ

/-! ### The grading by rearrangement classes -/

omit [DecidableEq I] in
variable (A) in
/-- The span of the rearrangements of `w`. -/
def G (w : List I) : Submodule A (List I →₀ A) := Finsupp.supported A A {u | u.Perm w}

omit [DecidableEq I] in
lemma wd_mem {u w : List I} (h : u.Perm w) : wd A u ∈ G A w := Finsupp.single_mem_supported A 1 h

omit [DecidableEq I] in
lemma G_perm {u w : List I} (h : u.Perm w) : G A u = G A w := by
  unfold G; congr 1; ext v; exact ⟨fun h' => h'.trans h, fun h' => h'.trans h.symm⟩

omit [DecidableEq I] in
/-- A linear condition on `G w` can be checked on words. -/
lemma mem_of_words {N : Type*} [AddCommGroup N] [Module A N] (f : (List I →₀ A) →ₗ[A] N)
    (S : Submodule A N) {w : List I} (h : ∀ u, u.Perm w → f (wd A u) ∈ S) {x : List I →₀ A}
    (hx : x ∈ G A w) : f x ∈ S := by
  have h1 : G A w ≤ S.comap f := by
    rw [G, Finsupp.supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨u, hu, rfl⟩
    exact h u hu
  exact h1 hx

omit [DecidableEq I] in
/-- Linear maps that agree on the rearrangements of `w` agree on `G w`. -/
lemma eq_of_words {N : Type*} [AddCommGroup N] [Module A N] {f g : (List I →₀ A) →ₗ[A] N}
    {w : List I} (h : ∀ u, u.Perm w → f (wd A u) = g (wd A u)) {x : List I →₀ A}
    (hx : x ∈ G A w) : f x = g x := by
  have := mem_of_words (f - g) ⊥ (fun u hu => by simp [h u hu]) hx
  simpa [sub_eq_zero] using this

omit [DecidableEq I] in
lemma cons_mem (i : I) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) :
    cons i x ∈ G A (i :: w) :=
  mem_of_words _ _ (fun u hu => by rw [cons_wd]; exact wd_mem (hu.cons i)) hx

omit [DecidableEq I] in
lemma snoc_mem (i : I) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) :
    snoc i x ∈ G A (i :: w) :=
  mem_of_words _ _ (fun u hu => by
    rw [snoc_wd]; exact wd_mem ((List.perm_append_singleton i u).trans (hu.cons i))) hx

lemma lW_eq_zero {i : I} {u : List I} (h : i ∉ u) : lW χ i u = 0 := by
  induction u with
  | nil => rfl
  | cons j u ih =>
    rw [List.mem_cons, not_or] at h
    rw [lW, if_neg h.1, ih h.2, map_zero, smul_zero, add_zero]

lemma rW_eq_zero {i : I} {u : List I} (h : i ∉ u) : rW χ i u = 0 := by
  induction u with
  | nil => rfl
  | cons j u ih =>
    rw [List.mem_cons, not_or] at h
    rw [rW, if_neg h.1, ih h.2, map_zero, add_zero]

lemma lW_mem {i : I} {u w : List I} (h : u.Perm (i :: w)) : lW χ i u ∈ G A w := by
  induction u generalizing w with
  | nil => exact (List.not_perm_nil_cons i w h).elim
  | cons j u ih =>
    refine Submodule.add_mem _ ?_ (Submodule.smul_mem _ _ ?_)
    · split_ifs with hij
      · subst hij; exact wd_mem ((List.perm_cons i).mp h)
      · exact Submodule.zero_mem _
    · by_cases hi : i ∈ u
      · have h1 := List.perm_cons_erase hi
        have h2 := cons_mem j (ih h1)
        rwa [G_perm (A := A) ((List.perm_cons i).mp
          (((List.Perm.swap j i _).trans (h1.symm.cons j)).trans h))] at h2
      · rw [lW_eq_zero χ hi, map_zero]; exact Submodule.zero_mem _

lemma rW_mem {i : I} {u w : List I} (h : u.Perm (i :: w)) : rW χ i u ∈ G A w := by
  induction u generalizing w with
  | nil => exact (List.not_perm_nil_cons i w h).elim
  | cons j u ih =>
    refine Submodule.add_mem _ ?_ ?_
    · by_cases hi : i ∈ u
      · have h1 := List.perm_cons_erase hi
        have h2 := cons_mem j (ih h1)
        rwa [G_perm (A := A) ((List.perm_cons i).mp
          (((List.Perm.swap j i _).trans (h1.symm.cons j)).trans h))] at h2
      · rw [rW_eq_zero χ hi, map_zero]; exact Submodule.zero_mem _
    · split_ifs with hij
      · subst hij; exact Submodule.smul_mem _ _ (wd_mem ((List.perm_cons i).mp h))
      · exact Submodule.zero_mem _

lemma lD_mem {i : I} {w : List I} {x : List I →₀ A} (hx : x ∈ G A (i :: w)) :
    lD χ i x ∈ G A w :=
  mem_of_words _ _ (fun u hu => by rw [lD_wd]; exact lW_mem χ hu) hx

lemma rD_mem {i : I} {w : List I} {x : List I →₀ A} (hx : x ∈ G A (i :: w)) :
    rD χ i x ∈ G A w :=
  mem_of_words _ _ (fun u hu => by rw [rD_wd]; exact rW_mem χ hu) hx

lemma lD_eq_zero {i : I} {w : List I} (h : i ∉ w) {x : List I →₀ A} (hx : x ∈ G A w) :
    lD χ i x = 0 :=
  eq_of_words (g := 0) (fun u hu => by
    rw [lD_wd, lW_eq_zero χ (fun h' => h (hu.mem_iff.mp h')), LinearMap.zero_apply]) hx

lemma rD_eq_zero {i : I} {w : List I} (h : i ∉ w) {x : List I →₀ A} (hx : x ∈ G A w) :
    rD χ i x = 0 :=
  eq_of_words (g := 0) (fun u hu => by
    rw [rD_wd, rW_eq_zero χ (fun h' => h (hu.mem_iff.mp h')), LinearMap.zero_apply]) hx

/-- Different rearrangement classes are orthogonal. -/
theorem form_eq_zero_of_not_perm {u w : List I} (h : ¬ u.Perm w) {x : List I →₀ A}
    (hx : x ∈ G A w) : form χ (wd A u) x = 0 := by
  rw [form_wd]
  induction u generalizing w x with
  | nil =>
    refine eq_of_words (g := 0) (fun v hv => ?_) hx
    cases v with
    | nil => exact (h hv).elim
    | cons j v => rw [formW, ← cons_wd, eps_cons]; rfl
  | cons i u ih =>
    rw [formW, LinearMap.comp_apply]
    by_cases hi : i ∈ w
    · have h1 := List.perm_cons_erase hi
      refine ih (w := w.erase i) (fun h2 => h ((h2.cons i).trans h1.symm)) (lD_mem χ ?_)
      rwa [← G_perm h1]
    · rw [lD_eq_zero χ hi hx, map_zero]

/-- The part of `x` in the class of `w`, as a linear map. -/
def filt (w : List I) : (List I →₀ A) →ₗ[A] (List I →₀ A) where
  toFun x := Finsupp.filter (·.Perm w) x
  map_add' _ _ := Finsupp.filter_add
  map_smul' _ _ := Finsupp.filter_smul

lemma filt_mem (w : List I) (x : List I →₀ A) : filt w x ∈ G A w := by
  rw [G, Finsupp.mem_supported]
  intro z hz
  by_contra h'
  exact Finsupp.mem_support_iff.mp hz (Finsupp.filter_apply_neg _ _ h')

/-- The part of `x` in the class of `w`. -/
lemma form_filter (u w : List I) (x : List I →₀ A) :
    form χ (wd A u) (x.filter (·.Perm w)) = if u.Perm w then form χ (wd A u) x else 0 := by
  have h : (form χ (wd A u)) ∘ₗ filt w
      = if u.Perm w then form χ (wd A u) else 0 := by
    refine hom_ext fun v => ?_
    rw [LinearMap.comp_apply]
    change form χ (wd A u) ((wd A v).filter (·.Perm w)) = _
    by_cases hv : v.Perm w
    · rw [show (wd A v).filter (·.Perm w) = wd A v from Finsupp.filter_single_of_pos _ hv]
      split_ifs with hu
      · rfl
      · exact form_eq_zero_of_not_perm χ hu (wd_mem hv)
    · rw [show (wd A v).filter (·.Perm w) = 0 from Finsupp.filter_single_of_neg _ hv, map_zero]
      split_ifs with hu
      · exact (form_eq_zero_of_not_perm χ (fun h => hv (h.symm.trans hu)) (wd_mem (.refl v))).symm
      · rfl
  have h' := LinearMap.congr_fun h x
  split_ifs at h' ⊢ <;> exact h'

/-- `D_f w = f(w) w`. -/
noncomputable def diag (f : List I → A) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ fun w => f w • wd A w

omit [DecidableEq I] in
@[simp] lemma diag_wd (f : List I → A) (w : List I) : diag f (wd A w) = f w • wd A w := by
  simp [diag, wd]

omit [DecidableEq I] in
lemma diag_eq {f : List I → A} (hf : ∀ u w, u.Perm w → f u = f w) {w : List I}
    {x : List I →₀ A} (hx : x ∈ G A w) : diag f x = f w • x :=
  eq_of_words (g := f w • LinearMap.id) (fun u hu => by simp [hf u w hu]) hx

/-- A function of the class is self-adjoint. -/
lemma form_diag {f : List I → A} (hf : ∀ u w, u.Perm w → f u = f w) (x y : List I →₀ A) :
    form χ (diag f x) y = form χ x (diag f y) := by
  suffices h : (form χ) ∘ₗ diag f = (LinearMap.lcomp A A (diag f)) ∘ₗ form χ from
    LinearMap.congr_fun (LinearMap.congr_fun h x) y
  refine hom_ext fun u => hom_ext fun w => ?_
  simp only [LinearMap.comp_apply, LinearMap.lcomp_apply, diag_wd, map_smul, LinearMap.smul_apply]
  by_cases h : u.Perm w
  · rw [hf u w h]
  · rw [form_eq_zero_of_not_perm χ h (wd_mem (.refl w)), smul_zero, smul_zero]

end QuantumWeight.WordForm
