import MathlibExt.QuantumCasimir.WordForm
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.FreeModule.Basic

/-!
# The canonical element of Lusztig's form

Let `V` be the free module on words, with the form of `MathlibExt/QuantumCasimir/WordForm.lean`. A
*dual system* (`DualSystem`) is a family `b_w`, `w` a word, with `b_w` in the span of the
rearrangements of `w` and

  `(u, v) = ∑_w (u, b_w) (w, v)`   (`w` of the length of `v`).

So `∑_w w ⊗ b_w` is the canonical element of the form, modulo the radical. In matrix terms the Gram
matrices `Γ` have generalised inverses: `Γ X Γ = Γ`. No basis of the quotient by the radical is
chosen.

* `sum_adjoint`: if `T` and `T'` are adjoint and `β` is a bilinear map that vanishes on the radical in
  each argument, then `∑_w β(T w, b_w) = ∑_u β(u, T' b_u)`.
* `sum_swap`: `∑_w β(b_w, w) = ∑_w β(w, b_w)`.
* `exists_dualSystem`: over a field there is a dual system.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Ch. 4
-/

namespace QuantumWeight.WordForm

/-- The words of length `n`. -/
def words (I : Type*) [DecidableEq I] [Fintype I] (n : ℕ) : Finset (List I) :=
  (Finset.univ : Finset (Fin n → I)).image List.ofFn

section Ring

variable {A : Type*} [CommRing A] {I : Type*} [DecidableEq I] [Fintype I] (χ : I → I → Aˣ)

@[simp] lemma mem_words {n : ℕ} {w : List I} : w ∈ words I n ↔ w.length = n := by
  rw [words, Finset.mem_image]
  refine ⟨?_, fun h => ?_⟩
  · rintro ⟨f, -, rfl⟩; exact List.length_ofFn
  · subst h; exact ⟨w.get, Finset.mem_univ _, List.ofFn_get w⟩

/-- A dual system for the form. -/
structure DualSystem where
  b : List I → (List I →₀ A)
  mem : ∀ w, b w ∈ G A w
  rep : ∀ u v : List I, form χ (wd A u) (wd A v) =
    ∑ w ∈ words I v.length, form χ (wd A u) (b w) * form χ (wd A w) (wd A v)

variable (A I) in
/-- The span of the words of length `n`. -/
def Len (n : ℕ) : Submodule A (List I →₀ A) := Finsupp.supported A A {u | u.length = n}

omit [DecidableEq I] [Fintype I] in
lemma G_le_len (w : List I) : G A w ≤ Len A I w.length :=
  Finsupp.supported_mono fun _ h => h.length_eq

omit [DecidableEq I] [Fintype I] in
lemma wd_len (w : List I) : wd A w ∈ Len A I w.length := G_le_len w (wd_mem (.refl w))

omit [DecidableEq I] [Fintype I] in
lemma len_eq {N : Type*} [AddCommGroup N] [Module A N] {f g : (List I →₀ A) →ₗ[A] N}
    {n : ℕ} (h : ∀ u : List I, u.length = n → f (wd A u) = g (wd A u)) {x : List I →₀ A}
    (hx : x ∈ Len A I n) : f x = g x := by
  have h1 : Len A I n ≤ LinearMap.ker (f - g) := by
    rw [Len, Finsupp.supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨u, hu, rfl⟩
    exact LinearMap.mem_ker.mpr (by
      rw [LinearMap.sub_apply, sub_eq_zero]; exact h u hu)
  simpa [sub_eq_zero] using h1 hx

omit [DecidableEq I] [Fintype I] in
lemma len_mem {N : Type*} [AddCommGroup N] [Module A N] {f : (List I →₀ A) →ₗ[A] N}
    {S : Submodule A N} {n : ℕ} (h : ∀ u : List I, u.length = n → f (wd A u) ∈ S)
    {x : List I →₀ A} (hx : x ∈ Len A I n) : f x ∈ S := by
  have h1 : Len A I n ≤ S.comap f := by
    rw [Len, Finsupp.supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨u, hu, rfl⟩
    exact h u hu
  exact h1 hx

variable {χ} (hχ : ∀ i j, χ i j = χ j i) (D : DualSystem χ)

omit hχ in
lemma DualSystem.rep_left (x : List I →₀ A) {n : ℕ} {y : List I →₀ A} (hy : y ∈ Len A I n) :
    form χ x y = ∑ w ∈ words I n, form χ x (D.b w) * form χ (wd A w) y := by
  have h1 : ∀ v : List I, v.length = n → form χ x (wd A v)
      = (∑ w ∈ words I n, form χ x (D.b w) • form χ (wd A w)) (wd A v) := by
    rintro v rfl
    have h2 : (form χ).flip (wd A v)
        = ∑ w ∈ words I v.length, form χ (wd A w) (wd A v) • (form χ).flip (D.b w) := by
      refine hom_ext fun u => ?_
      rw [LinearMap.flip_apply, D.rep, LinearMap.sum_apply]
      exact Finset.sum_congr rfl fun w _ => mul_comm _ _
    have h3 := LinearMap.congr_fun h2 x
    rw [LinearMap.flip_apply, LinearMap.sum_apply] at h3
    rw [h3, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun w _ => mul_comm _ _
  rw [len_eq h1 hy, LinearMap.sum_apply]
  rfl

include hχ in
lemma DualSystem.rep_right {n : ℕ} {x : List I →₀ A} (hx : x ∈ Len A I n) (y : List I →₀ A) :
    form χ x y = ∑ w ∈ words I n, form χ x (wd A w) * form χ (D.b w) y := by
  rw [form_symm χ hχ, D.rep_left y hx]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [form_symm χ hχ y, form_symm χ hχ (wd A w), mul_comm]

include hχ in
lemma DualSystem.rep_mid {n : ℕ} {x : List I →₀ A} (hx : x ∈ Len A I n) (y : List I →₀ A) :
    form χ x y = ∑ w ∈ words I n, form χ x (D.b w) * form χ (wd A w) y := by
  suffices h : form χ x = ∑ w ∈ words I n, form χ x (D.b w) • form χ (wd A w) by
    have h' := LinearMap.congr_fun h y
    rw [LinearMap.sum_apply] at h'
    exact h'
  refine hom_ext fun v => ?_
  rw [LinearMap.sum_apply]
  by_cases hv : v.length = n
  · exact D.rep_left x (hv ▸ wd_len v)
  · have h1 : form χ x (wd A v) = 0 := by
      rw [form_symm χ hχ]
      refine len_eq (g := 0) (fun u hu => ?_) hx
      exact form_eq_zero_of_not_perm χ (fun h => hv (h.length_eq.trans hu)) (wd_mem (.refl u))
    rw [h1]
    refine (Finset.sum_eq_zero fun w hw => ?_).symm
    rw [LinearMap.smul_apply, form_eq_zero_of_not_perm χ
      (fun h => hv (h.length_eq.symm.trans (mem_words.mp hw))) (wd_mem (.refl v)), smul_zero]

variable {N : Type*} [AddCommGroup N] [Module A N]
  {β : (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] N}
  (h1 : ∀ x, (∀ z, form χ x z = 0) → ∀ y, β x y = 0)
  (h2 : ∀ y, (∀ z, form χ y z = 0) → ∀ x, β x y = 0)

include hχ h1 in
/-- `x ≡ ∑_w (x, b_w) w`, in the first argument. -/
lemma DualSystem.expand_left {n : ℕ} {x : List I →₀ A} (hx : x ∈ Len A I n) (y : List I →₀ A) :
    β x y = ∑ w ∈ words I n, form χ x (D.b w) • β (wd A w) y := by
  have h := h1 (x - ∑ w ∈ words I n, form χ x (D.b w) • wd A w) (fun z => ?_) y
  · rw [map_sub, LinearMap.sub_apply, sub_eq_zero] at h
    rw [h, map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun w _ => by rw [map_smul, LinearMap.smul_apply]
  · rw [map_sub, LinearMap.sub_apply, sub_eq_zero, map_sum, LinearMap.sum_apply, D.rep_mid hχ hx]
    exact Finset.sum_congr rfl fun w _ => by rw [map_smul, LinearMap.smul_apply, smul_eq_mul]

include hχ h2 in
/-- `y ≡ ∑_w (w, y) b_w`, in the second argument. -/
lemma DualSystem.expand_right {n : ℕ} {y : List I →₀ A} (hy : y ∈ Len A I n) (x : List I →₀ A) :
    β x y = ∑ w ∈ words I n, form χ (wd A w) y • β x (D.b w) := by
  have h := h2 (y - ∑ w ∈ words I n, form χ (wd A w) y • D.b w) (fun z => ?_) x
  · rw [map_sub, sub_eq_zero] at h
    rw [h, map_sum]
    exact Finset.sum_congr rfl fun w _ => by rw [map_smul]
  · rw [map_sub, LinearMap.sub_apply, sub_eq_zero, map_sum, LinearMap.sum_apply, form_symm χ hχ,
      D.rep_left z hy]
    exact Finset.sum_congr rfl fun w _ => by
      rw [map_smul, LinearMap.smul_apply, smul_eq_mul, form_symm χ hχ z, mul_comm]

include hχ h1 h2 in
/-- **Adjoint maps move across the canonical element.** -/
theorem DualSystem.sum_adjoint {m n : ℕ} {T T' : (List I →₀ A) →ₗ[A] (List I →₀ A)}
    (hT : ∀ x ∈ Len A I m, T x ∈ Len A I n) (hT' : ∀ x ∈ Len A I n, T' x ∈ Len A I m)
    (hadj : ∀ x y, form χ (T x) y = form χ x (T' y)) :
    ∑ w ∈ words I m, β (T (wd A w)) (D.b w) = ∑ u ∈ words I n, β (wd A u) (T' (D.b u)) := by
  have e1 : ∀ w ∈ words I m, β (T (wd A w)) (D.b w)
      = ∑ u ∈ words I n, form χ (wd A w) (T' (D.b u)) • β (wd A u) (D.b w) := fun w hw => by
    rw [D.expand_left hχ h1 (hT _ (mem_words.mp hw ▸ wd_len w))]
    exact Finset.sum_congr rfl fun u _ => by rw [hadj]
  rw [Finset.sum_congr rfl e1, Finset.sum_comm]
  refine Finset.sum_congr rfl fun u hu => ?_
  exact (D.expand_right hχ h2 (hT' _ (mem_words.mp hu ▸ G_le_len u (D.mem u))) _).symm

include hχ h1 h2 in
/-- The canonical element is symmetric. -/
theorem DualSystem.sum_swap (n : ℕ) :
    ∑ w ∈ words I n, β (D.b w) (wd A w) = ∑ w ∈ words I n, β (wd A w) (D.b w) := by
  have hb : ∀ w ∈ words I n, D.b w ∈ Len A I n := fun w hw =>
    mem_words.mp hw ▸ G_le_len w (D.mem w)
  have e1 : ∀ w ∈ words I n, β (D.b w) (wd A w)
      = ∑ u ∈ words I n, form χ (D.b w) (D.b u) • β (wd A u) (wd A w) := fun w hw =>
    D.expand_left hχ h1 (hb w hw) _
  rw [Finset.sum_congr rfl e1, Finset.sum_comm]
  refine Finset.sum_congr rfl fun u hu => ?_
  -- `b_u ≡ ∑_w (b_w, b_u) w`
  have h := h2 (D.b u - ∑ w ∈ words I n, form χ (D.b w) (D.b u) • wd A w) (fun z => ?_) (wd A u)
  · rw [map_sub, sub_eq_zero] at h
    rw [h, map_sum]
    exact Finset.sum_congr rfl fun w _ => by rw [map_smul]
  · rw [map_sub, LinearMap.sub_apply, sub_eq_zero, map_sum, LinearMap.sum_apply,
      D.rep_mid hχ (hb u hu)]
    exact Finset.sum_congr rfl fun w _ => by
      rw [map_smul, LinearMap.smul_apply, smul_eq_mul, form_symm χ hχ (D.b u)]

end Ring

section Field

variable {K : Type*} [Field K] {I : Type*} [DecidableEq I] [Fintype I] {χ : I → I → Kˣ}

/-- Every linear map between vector spaces has a generalised inverse. -/
lemma exists_genInverse {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (f : V →ₗ[K] W) : ∃ g : W →ₗ[K] V, ∀ x, f (g (f x)) = f x := by
  obtain ⟨s, hs⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨p, hp⟩ := LinearMap.exists_leftInverse_of_injective
    (LinearMap.range f).subtype (LinearMap.range f).ker_subtype
  refine ⟨s ∘ₗ p, fun x => ?_⟩
  have h1 : p (f x) = f.rangeRestrict x := LinearMap.congr_fun hp (f.rangeRestrict x)
  have h2 := congrArg Subtype.val (LinearMap.congr_fun hs (f.rangeRestrict x))
  rw [LinearMap.comp_apply, h1]
  exact h2

/-- **Over a field the form has a dual system.** -/
theorem exists_dualSystem (χ : I → I → Kˣ) : Nonempty (DualSystem χ) := by
  have h : ∀ n : ℕ, ∃ g : (words I n → K) →ₗ[K] (List I →₀ K), ∀ u ∈ words I n, ∀ x,
      form χ (wd K u) (g fun w => form χ (wd K w) x) = form χ (wd K u) x := fun n => by
    obtain ⟨g, hg⟩ := exists_genInverse
      (LinearMap.pi fun w : words I n => form χ (wd K (w : List I)))
    exact ⟨g, fun u hu x => congrFun (hg x) ⟨u, hu⟩⟩
  choose g hg using h
  let c : List I → (List I →₀ K) := fun w =>
    g w.length (Pi.single ⟨w, mem_words.mpr rfl⟩ 1)
  refine ⟨⟨fun w => (c w).filter (·.Perm w), fun w => filt_mem w (c w), fun u v => ?_⟩⟩
  · by_cases huv : u.Perm v
    · have hu : u ∈ words I v.length := mem_words.mpr huv.length_eq
      have h1 : (fun w : words I v.length => form χ (wd K (w : List I)) (wd K v))
          = ∑ w : words I v.length, form χ (wd K (w : List I)) (wd K v) •
              (Pi.single w 1 : words I v.length → K) := by
        funext z
        simp [Finset.sum_apply, Pi.single_apply]
      rw [← hg v.length u hu, h1, map_sum, map_sum, ← Finset.sum_coe_sort (words I v.length)]
      refine Finset.sum_congr rfl fun w _ => ?_
      rw [map_smul, map_smul, smul_eq_mul, mul_comm, form_filter]
      by_cases hw : (w : List I).Perm v
      · have hl : (w : List I).length = v.length := hw.length_eq
        rw [if_pos (huv.trans hw.symm)]
        congr 2
        obtain ⟨w, hw'⟩ := w
        have hl' : v.length = w.length := hl.symm
        change _ = g w.length _
        clear h1 hg
        generalize_proofs p1
        revert hw' p1
        rw [hl']
        intros; rfl
      · rw [form_eq_zero_of_not_perm χ hw (wd_mem (.refl v)), mul_zero, mul_zero]
    · rw [form_eq_zero_of_not_perm χ huv (wd_mem (.refl v))]
      refine (Finset.sum_eq_zero fun w _ => ?_).symm
      rw [form_filter]
      by_cases hw : w.Perm v
      · rw [if_neg fun h => huv (h.trans hw), zero_mul]
      · rw [form_eq_zero_of_not_perm χ hw (wd_mem (.refl v)), mul_zero]

end Field

end QuantumWeight.WordForm
