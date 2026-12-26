import MathlibExt.QuantumCasimir.CanonicalElement
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.Data.Finset.NatAntidiagonal

/-!
# The coproduct on words, and the coproduct of the canonical element

Let `V` be the free module on words, with Lusztig's form (`MathlibExt/QuantumCasimir/WordForm.lean`). The
coproduct `cp : V → V ⊗ V` is defined on words by

  `cp ∅ = ∅ ⊗ ∅`,  `cp (j w) = ∑ j w' ⊗ w'' + χ_j(w') w' ⊗ j w''`  for `cp w = ∑ w' ⊗ w''`.

* `form_cat`: concatenation is adjoint to the coproduct, `(x y, z) = (x ⊗ y, cp z)`.
* `sum_cp`: `∑_w cp w ⊗ b_w = ∑_{u,v} u ⊗ v ⊗ b_u b_v` modulo the radical, for the canonical element `∑_w w ⊗ b_w`.

The second statement is what the coproduct rules of the R-matrix rest on.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Prop. 1.2.3, §4.2
-/

open TensorProduct

namespace QuantumWeight.WordForm

variable {A : Type*} [CommRing A] {I : Type*} [DecidableEq I] (χ : I → I → Aˣ)

/-! ### Concatenation -/

/-- Concatenation, as a bilinear map. -/
noncomputable def cat : (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ fun u => Finsupp.lmapDomain A A (u ++ ·)

omit [DecidableEq I] in
@[simp] lemma cat_wd (u v : List I) : cat (wd A u) (wd A v) = wd A (u ++ v) := by
  simp [cat, wd, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

omit [DecidableEq I] in
lemma cat_nil (y : List I →₀ A) : cat (wd A []) y = y := by
  suffices h : cat (wd A ([] : List I)) = LinearMap.id from LinearMap.congr_fun h y
  exact hom_ext fun v => by simp

omit [DecidableEq I] in
lemma cat_cons (i : I) (x y : List I →₀ A) : cat (cons i x) y = cons i (cat x y) := by
  suffices h : cat ∘ₗ cons i = (LinearMap.compRight A (cons (A := A) i)) ∘ₗ cat from
    LinearMap.congr_fun (LinearMap.congr_fun h x) y
  refine hom_ext fun u => hom_ext fun v => ?_
  simp

omit [DecidableEq I] in
lemma cat_len {m n : ℕ} {x y : List I →₀ A} (hx : x ∈ Len A I m) (hy : y ∈ Len A I n) :
    cat x y ∈ Len A I (m + n) := by
  refine len_mem (f := cat.flip y) (fun u hu => ?_) hx
  refine len_mem (f := cat (wd A u)) (fun v hv => ?_) hy
  rw [cat_wd, ← hu, ← hv, ← List.length_append]
  exact wd_len _

/-! ### The coproduct -/

/-- `cp` on words. -/
noncomputable def cpW : List I → (List I →₀ A) ⊗[A] (List I →₀ A)
  | [] => wd A [] ⊗ₜ wd A []
  | j :: w => TensorProduct.map (cons j) LinearMap.id (cpW w) +
      TensorProduct.map (chiD χ j) (cons j) (cpW w)

/-- **The coproduct.** -/
noncomputable def cp : (List I →₀ A) →ₗ[A] (List I →₀ A) ⊗[A] (List I →₀ A) :=
  Finsupp.lift _ A _ (cpW χ)

omit [DecidableEq I] in
@[simp] lemma cp_wd (w : List I) : cp χ (wd A w) = cpW χ w := by simp [cp, wd]

omit [DecidableEq I] in
lemma cp_cons (j : I) (x : List I →₀ A) : cp χ (cons j x) =
    TensorProduct.map (cons j) LinearMap.id (cp χ x) +
      TensorProduct.map (chiD χ j) (cons j) (cp χ x) := by
  suffices h : cp χ ∘ₗ cons j = (TensorProduct.map (cons j) LinearMap.id +
      TensorProduct.map (chiD χ j) (cons j)) ∘ₗ cp χ from LinearMap.congr_fun h x
  refine hom_ext (N := (List I →₀ A) ⊗[A] (List I →₀ A)) fun w => ?_
  simp [cpW]

/-- `L_i` acts on the first factor. -/
lemma cp_lD (hχ : ∀ i j, χ i j = χ j i) (i : I) (x : List I →₀ A) :
    TensorProduct.map (lD χ i) LinearMap.id (cp χ x) = cp χ (lD χ i x) := by
  suffices h : TensorProduct.map (lD χ i) LinearMap.id ∘ₗ cp χ = cp χ ∘ₗ lD χ i from
    LinearMap.congr_fun h x
  refine hom_ext (N := (List I →₀ A) ⊗[A] (List I →₀ A)) fun w => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  induction w with
  | nil => simp [cpW, lW]
  | cons j w ih =>
    have e1 : (lD χ i ∘ₗ cons j : (List I →₀ A) →ₗ[A] _) =
        (if i = j then LinearMap.id else 0) + (χ i j : A) • (cons j ∘ₗ lD χ i) :=
      LinearMap.ext fun y => by
        rw [LinearMap.comp_apply, lD_cons]; split_ifs <;> simp
    have e2 : (lD χ i ∘ₗ chiD χ j : (List I →₀ A) →ₗ[A] _) = (χ i j : A) • (chiD χ j ∘ₗ lD χ i) :=
      LinearMap.ext fun y => by
        rw [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.comp_apply, hχ i j]
        exact (chiD_lD χ i j y).symm
    rw [← cons_wd, cp_cons, map_add, TensorProduct.map_map, TensorProduct.map_map, e1, e2,
      lD_cons, map_add, map_smul, cp_cons, ← ih]
    split_ifs with h
    all_goals
      simp only [TensorProduct.map_add_left, TensorProduct.map_smul_left, LinearMap.add_apply,
        LinearMap.smul_apply, TensorProduct.map_map, LinearMap.id_comp, LinearMap.comp_id, map_zero,
        TensorProduct.map_zero_left, LinearMap.zero_apply, TensorProduct.map_id, LinearMap.id_apply, smul_add]
      abel

/-- `(x ⊗ y, t)`. -/
noncomputable def form2 (x y : List I →₀ A) : (List I →₀ A) ⊗[A] (List I →₀ A) →ₗ[A] A :=
  LinearMap.mul' A A ∘ₗ TensorProduct.map (form χ x) (form χ y)

@[simp] lemma form2_tmul (x y x' y' : List I →₀ A) :
    form2 χ x y (x' ⊗ₜ y') = form χ x x' * form χ y y' := rfl

/-- **Concatenation is adjoint to the coproduct.** -/
theorem form_cat (hχ : ∀ i j, χ i j = χ j i) (x y z : List I →₀ A) :
    form χ (cat x y) z = form2 χ x y (cp χ z) := by
  let B : (List I →₀ A) →ₗ[A] ((List I →₀ A) ⊗[A] (List I →₀ A) →ₗ[A] A) :=
    (LinearMap.compRight A (LinearMap.mul' A A)) ∘ₗ
      (TensorProduct.mapBilinear (RingHom.id A) (List I →₀ A) (List I →₀ A) A A).flip (form χ y) ∘ₗ form χ
  suffices h : (form χ) ∘ₗ cat.flip y = LinearMap.lcomp A A (cp χ) ∘ₗ B from
    LinearMap.congr_fun (LinearMap.congr_fun h x) z
  refine hom_ext fun u => LinearMap.ext fun z => ?_
  change form χ (cat (wd A u) y) z = form2 χ (wd A u) y (cp χ z)
  induction u generalizing z with
  | nil =>
    rw [cat_nil]
    suffices h : form χ y = form2 χ (wd A []) y ∘ₗ cp χ from LinearMap.congr_fun h z
    refine hom_ext fun w => ?_
    rw [LinearMap.comp_apply, cp_wd]
    have h2 : ∀ (f : (List I →₀ A) →ₗ[A] A) (w : List I),
        LinearMap.mul' A A (TensorProduct.map eps f (cpW χ w)) = f (wd A w) := by
      intro f w
      induction w generalizing f with
      | nil => simp [cpW]
      | cons j w ih =>
        have e1 : (eps ∘ₗ cons j : (List I →₀ A) →ₗ[A] A) = 0 := LinearMap.ext fun x => eps_cons j x
        have e2 : (eps ∘ₗ chiD χ j : (List I →₀ A) →ₗ[A] A) = eps := hom_ext fun v => by
          rw [LinearMap.comp_apply, chiD_wd, map_smul]
          cases v with
          | nil => simp
          | cons k v => rw [← cons_wd, eps_cons, smul_zero]
        rw [cpW, map_add, map_add, TensorProduct.map_map, TensorProduct.map_map, e1, e2,
          TensorProduct.map_zero_left, LinearMap.zero_apply, map_zero, zero_add, ih,
          LinearMap.comp_apply, cons_wd]
    rw [← h2 (form χ y) w, form2, form_wd]; rfl
  | cons i u ih =>
    rw [← cons_wd, cat_cons, form_cons, ih, ← cp_lD χ hχ]
    have e : form2 χ (cons i (wd A u)) y = form2 χ (wd A u) y ∘ₗ TensorProduct.map (lD χ i) LinearMap.id :=
      TensorProduct.ext' fun x' y' => by
        rw [LinearMap.comp_apply, TensorProduct.map_tmul, form2_tmul, form2_tmul, form_cons, LinearMap.id_apply]
    rw [e]; rfl

/-! ### The coproduct of the canonical element -/

variable [Fintype I] {χ} (hχ : ∀ i j, χ i j = χ j i) (D : DualSystem χ)

variable (A I) in
/-- The span of the `u ⊗ v` with `|u| + |v| = n`. -/
noncomputable def Len2 (n : ℕ) : Submodule A ((List I →₀ A) ⊗[A] (List I →₀ A)) :=
  Submodule.span A {t | ∃ u v : List I, u.length + v.length = n ∧ t = wd A u ⊗ₜ wd A v}

omit [DecidableEq I] [Fintype I] in
lemma cpW_len (w : List I) : cpW χ w ∈ Len2 A I w.length := by
  induction w with
  | nil => exact Submodule.subset_span ⟨[], [], rfl, rfl⟩
  | cons j w ih =>
    refine Submodule.add_mem _ ?_ ?_
    · have h : Len2 A I w.length ≤ (Len2 A I (j :: w).length).comap
          (TensorProduct.map (cons j) LinearMap.id) := Submodule.span_le.mpr (by
        rintro _ ⟨u, v, h, rfl⟩
        rw [SetLike.mem_coe, Submodule.mem_comap, TensorProduct.map_tmul, cons_wd]
        exact Submodule.subset_span ⟨j :: u, v, by simp only [List.length_cons]; omega, rfl⟩)
      exact h ih
    · have h : Len2 A I w.length ≤ (Len2 A I (j :: w).length).comap
          (TensorProduct.map (chiD χ j) (cons j)) := Submodule.span_le.mpr (by
        rintro _ ⟨u, v, h, rfl⟩
        rw [SetLike.mem_coe, Submodule.mem_comap, TensorProduct.map_tmul, cons_wd, chiD_wd, ← smul_tmul']
        exact Submodule.smul_mem _ _
          (Submodule.subset_span ⟨u, j :: v, by simp only [List.length_cons]; omega, rfl⟩))
      exact h ih

omit [Fintype I] in
lemma form_wd_len {x : List I →₀ A} {n : ℕ} (hx : x ∈ Len A I n) {u : List I} (hu : u.length ≠ n) :
    form χ x (wd A u) = 0 := by
  have h := len_eq (f := (form χ).flip (wd A u)) (g := 0) (fun v hv => ?_) hx
  · exact h
  · rw [LinearMap.flip_apply, LinearMap.zero_apply]
    exact form_eq_zero_of_not_perm χ (fun h => hu (h.length_eq.symm.trans hv)) (wd_mem (.refl u))

lemma DualSystem.b_len {n : ℕ} {w : List I} (hw : w ∈ words I n) : D.b w ∈ Len A I n :=
  mem_words.mp hw ▸ G_le_len w (D.mem w)

variable {N : Type*} [AddCommGroup N] [Module A N]
  {γ : (List I →₀ A) ⊗[A] (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] N}
  (h1 : ∀ x, (∀ z, form χ x z = 0) → ∀ y z, γ (x ⊗ₜ y) z = 0)
  (h2 : ∀ y, (∀ z, form χ y z = 0) → ∀ x z, γ (x ⊗ₜ y) z = 0)
  (h3 : ∀ z, (∀ y, form χ z y = 0) → ∀ t, γ t z = 0)

include hχ h1 h2 in
/-- Expansion of an element of `V ⊗ V`. -/
lemma DualSystem.expand_two {n : ℕ} {t : (List I →₀ A) ⊗[A] (List I →₀ A)} (ht : t ∈ Len2 A I n)
    (z : List I →₀ A) : γ t z = ∑ p ∈ Finset.antidiagonal n, ∑ u ∈ words I p.1, ∑ v ∈ words I p.2,
      form2 χ (D.b u) (D.b v) t • γ (wd A u ⊗ₜ wd A v) z := by
  induction ht using Submodule.span_induction with
  | zero => simp
  | add s t _ _ hs ht =>
    rw [map_add, LinearMap.add_apply, hs, ht, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun v _ => by rw [map_add, add_smul]
  | smul c t _ ht =>
    rw [map_smul, LinearMap.smul_apply, ht, Finset.smul_sum]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.smul_sum]
    exact Finset.sum_congr rfl fun v _ => by rw [map_smul, smul_smul, smul_eq_mul]
  | mem t ht =>
    obtain ⟨u', v', hn, rfl⟩ := ht
    rw [Finset.sum_eq_single_of_mem (u'.length, v'.length) (Finset.mem_antidiagonal.mpr hn)]
    · let β₁ : (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] N :=
        (TensorProduct.curry (γ.flip z)).flip
      let β₂ : (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] N := TensorProduct.curry (γ.flip z)
      have e1 := D.expand_left hχ (β := β₂) (fun x hx y => h1 x hx y z) (wd_len (A := A) u') (wd A v')
      have e2 := fun u : List I =>
        D.expand_left hχ (β := β₁) (fun x hx y => h2 x hx y z) (wd_len (A := A) v') (wd A u)
      change γ (wd A u' ⊗ₜ wd A v') z = ∑ u ∈ words I u'.length,
        form χ (wd A u') (D.b u) • γ (wd A u ⊗ₜ wd A v') z at e1
      change ∀ u : List I, γ (wd A u ⊗ₜ wd A v') z = ∑ v ∈ words I v'.length,
        form χ (wd A v') (D.b v) • γ (wd A u ⊗ₜ wd A v) z at e2
      rw [e1]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [e2, Finset.smul_sum]
      exact Finset.sum_congr rfl fun v _ => by
        rw [smul_smul, form2_tmul, form_symm χ hχ (D.b u), form_symm χ hχ (D.b v)]
    · rintro ⟨k, l⟩ hp hne
      refine Finset.sum_eq_zero fun u hu => Finset.sum_eq_zero fun v hv => ?_
      rw [form2_tmul]
      have h' : u'.length ≠ k ∨ v'.length ≠ l := by
        by_contra hc
        push_neg at hc
        exact hne (by rw [hc.1, hc.2])
      rcases h' with h' | h'
      · rw [form_wd_len (D.b_len hu) h', zero_mul, zero_smul]
      · rw [form_wd_len (D.b_len hv) h', mul_zero, zero_smul]

include hχ h1 h2 h3 in
/-- **The coproduct of the canonical element**: `∑_w cp w ⊗ b_w = ∑_{u,v} u ⊗ v ⊗ b_u b_v`. -/
theorem DualSystem.sum_cp (n : ℕ) : ∑ w ∈ words I n, γ (cp χ (wd A w)) (D.b w) =
    ∑ p ∈ Finset.antidiagonal n, ∑ u ∈ words I p.1, ∑ v ∈ words I p.2,
      γ (wd A u ⊗ₜ wd A v) (cat (D.b u) (D.b v)) := by
  have e1 : ∀ w ∈ words I n, γ (cp χ (wd A w)) (D.b w) = ∑ p ∈ Finset.antidiagonal n,
      ∑ u ∈ words I p.1, ∑ v ∈ words I p.2,
        form χ (cat (D.b u) (D.b v)) (wd A w) • γ (wd A u ⊗ₜ wd A v) (D.b w) := fun w hw => by
    rw [D.expand_two hχ h1 h2 (n := n) (by rw [cp_wd, ← mem_words.mp hw]; exact cpW_len w)]
    simp only [form_cat χ hχ]
  rw [Finset.sum_congr rfl e1, Finset.sum_comm]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u hu => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun v hv => ?_
  have hl : cat (D.b u) (D.b v) ∈ Len A I n := by
    rw [← Finset.mem_antidiagonal.mp hp]; exact cat_len (D.b_len hu) (D.b_len hv)
  have h := D.expand_right hχ (β := γ ∘ₗ (TensorProduct.mk A _ _).flip (wd A v))
    (fun y hy x => h3 y hy _) hl (wd A u)
  refine Eq.trans ?_ h.symm
  exact Finset.sum_congr rfl fun w _ => by rw [form_symm χ hχ]; rfl

end QuantumWeight.WordForm
