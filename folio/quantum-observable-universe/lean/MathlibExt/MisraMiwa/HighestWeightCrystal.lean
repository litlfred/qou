import MathlibExt.MisraMiwa.SignCrystal
import MathlibExt.StableSubmodule

/-!
# The crystal base of a highest weight submodule

Let `M` be the free module over a set `X` with a sign system. The basis `X` is orthonormal for a
symmetric form for which `E i` and `F i` are adjoint up to a power of `q` (`form_F`, `form_E`). Let
`v₀ ∈ X` be killed by all `E i`, and let `N` be the span of all products of the `F i` applied to
`v₀` (`cyc`).

`cyc_isCrystalBase`: **`N` has a crystal base, formed by the elements of `X` that arise from `v₀` by
the operators `f̃ i`**, provided that `E i F j = F j E i` for `i ≠ j` and each other highest element
of the crystal `X` lifts to a vector killed by all `E i`.

The idea: each such vector is orthogonal to `N`. The orthogonal complement of `N` is stable under
all operators, so each element of `X` has a lift in `N` or in the complement of `N`, and these lifts
are a basis of `M`.

-- Ref: [kashiwara1991] M. Kashiwara, On crystal bases of the q-analogue of universal enveloping
--   algebras, Duke Math. J. 63 (1991), §4
-- Ref: [misra-miwa1990]
-/

set_option autoImplicit false

universe u v

/-! ### The form -/

namespace MisraMiwa.SignSystem

open Finset UqSl2Mod QuantumStrings QuantumWeight Sl2 Flips

noncomputable section

variable {X : Type u} {I Λ : Type*} [AddCommGroup Λ] (S : SignSystem X I Λ) {R : Type v}
  [CommRing R]

/-- Two linear maps agree on a vector when they agree on the elements of `X` that occur. -/
theorem eq_on' {M : Type*} [AddCommGroup M] [Module R M] {T : Set X} {f g : (X →₀ R) →ₗ[R] M}
    (h : ∀ s ∈ T, f (Finsupp.single s 1) = g (Finsupp.single s 1)) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R T) : f x = g x := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx => obtain ⟨s, hs, rfl⟩ := hx; exact h s hs
  | zero => rw [map_zero, map_zero]
  | add _ _ _ _ h1 h2 => rw [map_add, map_add, h1, h2]
  | smul r _ _ h1 => rw [map_smul, map_smul, h1]

/-- The symmetric form for which `X` is orthonormal. -/
def form : (X →₀ R) →ₗ[R] (X →₀ R) →ₗ[R] R := Finsupp.linearCombination R fun s => Finsupp.lapply s

theorem form_apply (x y : X →₀ R) : form x y = ∑ s ∈ x.support, x s * y s := by
  rw [form, Finsupp.linearCombination_apply, Finsupp.sum, LinearMap.sum_apply]; rfl

theorem form_single (s : X) (y : X →₀ R) : form (Finsupp.single s 1) y = y s := by
  rw [form, Finsupp.linearCombination_single, one_smul]; rfl

theorem single_comm (s s' : X) :
    Finsupp.single s (1 : R) s' = Finsupp.single s' (1 : R) s := by
  by_cases h : s = s'
  · rw [h]
  · rw [Finsupp.single_eq_of_ne (Ne.symm h), Finsupp.single_eq_of_ne h]

theorem form_comm (x y : X →₀ R) : form x y = form y x := by
  have h : (form (X := X) (R := R)).flip = form := by
    refine Finsupp.lhom_ext' fun s => LinearMap.ext_ring (Finsupp.lhom_ext' fun s' =>
      LinearMap.ext_ring ?_)
    show form (Finsupp.single s' 1) (Finsupp.single s 1) =
      form (Finsupp.single s 1) (Finsupp.single s' 1)
    rw [form_single, form_single, single_comm]
  exact LinearMap.congr_fun (LinearMap.congr_fun h y) x

theorem form_eq_zero {μ ν : Λ} (h : μ ≠ ν) {x y : X →₀ R} (hx : x ∈ S.V R μ) (hy : y ∈ S.V R ν) :
    form x y = 0 := by
  rw [form_apply]
  refine sum_eq_zero fun s hs => ?_
  have h1 : S.wt s = μ := hx hs
  rw [Finsupp.notMem_support_iff.1 fun h2 => h (h1.symm.trans (hy h2)), mul_zero]

variable (q : Rˣ) (d : I → ℕ)

theorem form_single_F (i : I) (s s' : X) :
    form (S.F q d i (Finsupp.single s 1)) (Finsupp.single s' 1) =
      pw (q ^ d i) (S.h i (S.wt s) - 1) *
        form (Finsupp.single s 1) (S.E q d i (Finsupp.single s' (1 : R))) := by
  obtain ⟨m, n, hs, ht⟩ := S.supp i s
  obtain ⟨m', n', hs', -⟩ := S.supp i s'
  have h1 := hs.mono (min_le_left m m') (le_max_left n n')
  have h2 := hs'.mono (min_le_right m m') (le_max_right n n')
  have h3 : part ((S.sys i).w s) (min m m') (max n n') = S.h i (S.wt s) := by
    rw [← ht, ← part_add _ (min_le_left m m') (hs.le.trans (le_max_left n n')),
      ← part_add _ hs.le (le_max_left n n'), part_eq_zero fun x _ hx => hs.left x hx,
      part_eq_zero (a := n) fun x hx _ => hs.right x hx, zero_add, add_zero]
  rw [← h3]
  generalize min m m' = a at h1 h2
  generalize max n n' = b at h1 h2
  rw [F, E, opF_eq _ _ (Finsupp.single_mem_supported R (1 : R) h1),
    opE_eq _ _ (Finsupp.single_mem_supported R (1 : R) h2), lower_single, raise_single, map_sum,
    map_sum, LinearMap.sum_apply, mul_sum]
  refine sum_congr rfl fun p hp => ?_
  rw [mem_Ico] at hp
  rw [map_smul, map_smul, LinearMap.smul_apply, form_single, form_single, smul_eq_mul, smul_eq_mul]
  by_cases h : (S.sys i).w s p = 1 ∧ (S.sys i).flip p s = s'
  · obtain ⟨h4, rfl⟩ := h
    have h0 : (S.sys i).w s p ≠ 0 := by omega
    rw [if_pos h4, if_pos (by rw [(S.sys i).flip_self h0, h4]), (S.sys i).flip_flip h0,
      Finsupp.single_eq_same, Finsupp.single_eq_same, mul_one, mul_one, ← pw_add,
      part_congr (w := (S.sys i).w ((S.sys i).flip p s)) (w' := (S.sys i).w s) fun x _ hx =>
        (S.sys i).flip_other h0 (by omega),
      ← part_add _ hp.1 hp.2.le, part_cons hp.2, h4]
    congr 1; ring
  · have h4 : (if (S.sys i).w s p = 1 then pw (q ^ d i) (part ((S.sys i).w s) a p) else 0) *
        Finsupp.single s' (1 : R) ((S.sys i).flip p s) = 0 := by
      split_ifs with h4
      · rw [Finsupp.single_eq_of_ne fun h5 => h ⟨h4, h5⟩, mul_zero]
      · exact zero_mul _
    have h5 : (if (S.sys i).w s' p = -1 then pw (q ^ d i) (-part ((S.sys i).w s')
        (p + 1) b) else 0) *
        Finsupp.single ((S.sys i).flip p s') (1 : R) s = 0 := by
      split_ifs with h5
      · rw [Finsupp.single_eq_of_ne, mul_zero]
        rintro rfl
        have h0 : (S.sys i).w s' p ≠ 0 := by omega
        exact h ⟨by rw [(S.sys i).flip_self h0, h5]; rfl, (S.sys i).flip_flip h0⟩
      · exact zero_mul _
    rw [h4, h5, mul_zero]

/-- `F i` and `E i` are adjoint, up to a power of `q`. -/
theorem form_F (i : I) {μ : Λ} {x : X →₀ R} (hx : x ∈ S.V R μ) (y : X →₀ R) :
    form (S.F q d i x) y = pw (q ^ d i) (S.h i μ - 1) * form x (S.E q d i y) := by
  have h : ∀ s', form (S.F q d i x) (Finsupp.single s' 1) =
      pw (q ^ d i) (S.h i μ - 1) * form x (S.E q d i (Finsupp.single s' 1)) := fun s' => by
    refine eq_on' (f := (form.flip (Finsupp.single s' 1)) ∘ₗ S.F q d i)
      (g := pw (q ^ d i) (S.h i μ - 1) • form.flip (S.E q d i (Finsupp.single s' 1)))
      (fun s hs => ?_) hx
    have hs : S.wt s = μ := hs
    rw [← hs]; exact S.form_single_F q d i s s'
  exact LinearMap.congr_fun (Finsupp.lhom_ext' (φ := form (S.F q d i x))
    (ψ := pw (q ^ d i) (S.h i μ - 1) • (form x ∘ₗ S.E q d i)) fun s' => LinearMap.ext_ring (h s')) y

theorem isUnit_pw (q : Rˣ) (n : ℤ) : IsUnit (pw q n : R) := (q ^ n).isUnit

variable {q d} (H : Integrable q d S.α S.h (S.V R) (S.E q d) (S.F q d))

include H in
/-- `E i` and `F i` are adjoint, up to a power of `q`. -/
theorem form_E (i : I) {μ : Λ} {x : X →₀ R} (hx : x ∈ S.V R μ) (y : X →₀ R) :
    form x (S.F q d i y) = pw (q ^ d i) (S.h i μ + 1) * form (S.E q d i x) y := by
  refine LinearMap.congr_fun (Finsupp.lhom_ext' (φ := form x ∘ₗ S.F q d i)
    (ψ := pw (q ^ d i) (S.h i μ + 1) • form (S.E q d i x)) fun s' => LinearMap.ext_ring ?_) y
  show form x (S.F q d i (Finsupp.single s' 1)) =
    pw (q ^ d i) (S.h i μ + 1) * form (S.E q d i x) (Finsupp.single s' 1)
  have h1 : Finsupp.single s' (1 : R) ∈ S.V R (S.wt s') := Finsupp.single_mem_supported R _ rfl
  by_cases h : S.wt s' = μ + S.α i
  · rw [form_comm, S.form_F q d i h1, form_comm (S.E q d i x), h, map_add, H.cartan]
    congr 2; ring
  · rw [S.form_eq_zero (fun h2 => h ?_) hx (H.F_mem h1), S.form_eq_zero (Ne.symm h) (H.E_mem hx) h1,
      mul_zero]
    rw [h2, sub_add_cancel]

/-! ### The submodule generated by a vector -/

variable (q d) in
/-- The products of the operators `F i`, applied to `v₀`. -/
inductive Word (v₀ : X) : (X →₀ R) → Λ → Prop
  | base : Word v₀ (Finsupp.single v₀ 1) (S.wt v₀)
  | step (i : I) {x : X →₀ R} {μ : Λ} : Word v₀ x μ → Word v₀ (S.F q d i x) (μ - S.α i)

variable (q d) in
/-- The submodule that `v₀` generates under the operators `F i`. -/
def cyc (v₀ : X) : Submodule R (X →₀ R) := Submodule.span R {x | ∃ μ, S.Word q d v₀ x μ}

variable (q d) in
/-- The orthogonal complement of `cyc`. -/
def perp (v₀ : X) : Submodule R (X →₀ R) where
  carrier := {y | ∀ x ∈ S.cyc q d v₀, form x y = 0}
  add_mem' h1 h2 x hx := by rw [map_add, h1 x hx, h2 x hx, add_zero]
  zero_mem' x _ := map_zero _
  smul_mem' r y h x hx := by rw [map_smul, h x hx, smul_zero]

variable {S} {v₀ : X}

include H in
theorem Word.mem_V {x : X →₀ R} {μ : Λ} (h : S.Word q d v₀ x μ) : x ∈ S.V R μ := by
  induction h with
  | base => exact Finsupp.single_mem_supported R _ rfl
  | step i _ ih => exact H.F_mem ih

theorem Word.mem {x : X →₀ R} {μ : Λ} (h : S.Word q d v₀ x μ) : x ∈ S.cyc q d v₀ :=
  Submodule.subset_span ⟨μ, h⟩

theorem mem_perp {y : X →₀ R} (h : ∀ x μ, S.Word q d v₀ x μ → form x y = 0) :
    y ∈ S.perp q d v₀ := fun x hx => by
  induction hx using Submodule.span_induction with
  | mem _ hx => obtain ⟨μ, hx⟩ := hx; exact h _ μ hx
  | zero => rw [map_zero, LinearMap.zero_apply]
  | add _ _ _ _ h1 h2 => rw [map_add, LinearMap.add_apply, h1, h2, add_zero]
  | smul r _ _ h1 => rw [map_smul, LinearMap.smul_apply, h1, smul_zero]

theorem cyc_F (i : I) {x : X →₀ R} (hx : x ∈ S.cyc q d v₀) : S.F q d i x ∈ S.cyc q d v₀ := by
  induction hx using Submodule.span_induction with
  | mem _ hx => obtain ⟨μ, hx⟩ := hx; exact (hx.step i).mem
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

include H in
theorem cyc_graded : S.cyc q d v₀ ≤ ⨆ μ, S.cyc q d v₀ ⊓ S.V R μ := Submodule.span_le.2 (by
  rintro x ⟨μ, hx⟩
  exact Submodule.mem_iSup_of_mem μ ⟨hx.mem, hx.mem_V H⟩)

variable (hE₀ : ∀ i, S.E q d i (Finsupp.single v₀ (1 : R)) = 0)
  (hEF : ∀ i j, i ≠ j → ∀ x : X →₀ R, S.E q d i (S.F q d j x) = S.F q d j (S.E q d i x))

include H hE₀ hEF in
theorem cyc_E (i : I) {x : X →₀ R} (hx : x ∈ S.cyc q d v₀) : S.E q d i x ∈ S.cyc q d v₀ := by
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨μ, hx⟩ := hx
    induction hx with
    | base => rw [hE₀]; exact Submodule.zero_mem _
    | step j hx ih =>
      by_cases h : i = j
      · subst h
        rw [H.E_F (hx.mem_V H)]
        exact Submodule.add_mem _ (cyc_F i ih) (Submodule.smul_mem _ _ hx.mem)
      · rw [hEF i j h]; exact cyc_F j ih
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

include H in
theorem perp_E (i : I) {y : X →₀ R} (hy : y ∈ S.perp q d v₀) : S.E q d i y ∈ S.perp q d v₀ :=
  mem_perp fun x μ hx => (isUnit_pw (R := R) (q ^ d i) (S.h i μ - 1)).mul_right_eq_zero.1 (by
    rw [← S.form_F q d i (hx.mem_V H)]; exact hy _ (cyc_F i hx.mem))

include H hE₀ hEF in
theorem perp_F (i : I) {y : X →₀ R} (hy : y ∈ S.perp q d v₀) : S.F q d i y ∈ S.perp q d v₀ :=
  mem_perp fun x μ hx => by
    rw [S.form_E H i (hx.mem_V H), hy _ (cyc_E H hE₀ hEF i hx.mem), mul_zero]

include H in
/-- A vector killed by all `E i` is orthogonal to `cyc`. -/
theorem singular_perp {y : X →₀ R} (hy : ∀ i, S.E q d i y = 0) (hy₀ : y v₀ = 0) :
    y ∈ S.perp q d v₀ := mem_perp fun x μ hx => by
  cases hx with
  | base => rw [form_single, hy₀]
  | step i hx => rw [S.form_F q d i (hx.mem_V H), hy, map_zero, mul_zero]

/-! ### The form on the lattice -/

variable {A : Subring R} {t : A}

theorem form_L {x y : X →₀ R} (hx : x ∈ L X A) (hy : y ∈ L X A) : form x y ∈ A := by
  rw [form_apply]
  exact A.sum_mem fun s _ => A.mul_mem (mem_L.1 hx s) (mem_L.1 hy s)

/-- Two lifts of the same element of `X` are not orthogonal. -/
theorem form_ne_zero [Nontrivial R] (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
    {x y : X →₀ R} {s : X} (hx : x - Finsupp.single s 1 ∈ tL t (L X A))
    (hy : y - Finsupp.single s 1 ∈ tL t (L X A)) (h : form x y = 0) : False := by
  have hyL : y ∈ L X A := by simpa using Submodule.add_mem _ (tL_le hy) (single_mem_L s)
  have h1 := form_L ((mem_tL_iff ht).1 hx) hyL
  have h2 := mem_L.1 ((mem_tL_iff ht).1 hy) s
  rw [map_smul, map_sub, LinearMap.smul_apply, LinearMap.sub_apply, h, form_single] at h1
  rw [Finsupp.smul_apply, Finsupp.sub_apply, Finsupp.single_eq_same] at h2
  have h3 := A.add_mem h1 h2
  rw [← smul_add, show (0 : R) - y s + (y s - 1) = -1 by ring, smul_eq_mul, mul_neg, mul_one] at h3
  have h4 := Ideal.mem_jacobson_bot.1 hr ⟨_, h3⟩
  rw [show t * (⟨-((q⁻¹ : Rˣ) : R), h3⟩ : A) + 1 = 0 from Subtype.ext (by simp [ht])] at h4
  exact not_isUnit_zero h4

/-! ### Lifts -/

section Lifts

include H in
/-- The weight part of a vector killed by all `E i` is killed by all `E i`. -/
theorem weight_part [DecidableEq Λ] (ht : (t : R) = q) {x : X →₀ R} {s : X}
    (h1 : x - Finsupp.single s 1 ∈ tL t (L X A)) (h2 : ∀ i, S.E q d i x = 0) (h3 : x v₀ = 0) :
    ∃ y ∈ S.V R (S.wt s), y - Finsupp.single s 1 ∈ tL t (L X A) ∧ (∀ i, S.E q d i y = 0) ∧
      y v₀ = 0 := by
  set y := x.filter fun s' => S.wt s' = S.wt s with hy
  set z := x.filter fun s' => ¬ S.wt s' = S.wt s with hz
  have hyV : y ∈ S.V R (S.wt s) := fun s' hs' => by
    by_contra h
    exact Finsupp.mem_support_iff.1 hs' (Finsupp.filter_apply_neg _ x h)
  have hzV : z ∈ Finsupp.supported R R {s' | S.wt s' ≠ S.wt s} := fun s' hs' h =>
    Finsupp.mem_support_iff.1 hs' (Finsupp.filter_apply_neg _ x (not_not.2 h))
  refine ⟨y, hyV, ?_, fun i => ?_, ?_⟩
  · rw [mem_tL_iff ht, mem_L] at h1 ⊢
    intro s'
    by_cases h : S.wt s' = S.wt s
    · have := h1 s'
      rw [Finsupp.smul_apply, Finsupp.sub_apply] at this ⊢
      rwa [show y s' = x s' from Finsupp.filter_apply_pos _ x h]
    · rw [Finsupp.smul_apply, Finsupp.sub_apply, hy, Finsupp.filter_apply_neg _ x h,
        Finsupp.single_eq_of_ne fun h4 => h (by rw [h4]), sub_zero, smul_zero]
      exact A.zero_mem
  · have h4 : S.E q d i y + S.E q d i z = 0 := by
      rw [← map_add, hy, hz, Finsupp.filter_pos_add_filter_neg, h2]
    have h5 : S.E q d i z ∈ Finsupp.supported R R {s' | S.wt s' ≠ S.wt s + S.α i} :=
      Flips.opE_mem _ _ (S := {s' | S.wt s' ≠ S.wt s}) (T := {s' | S.wt s' ≠ S.wt s + S.α i})
        (fun s₁ hs₁ p hp h6 => hs₁ (by
        have h7 := (S.sys i).wt_flip (s := s₁) (p := p) (by rw [hp]; decide)
        rw [S.wt_eq, hp, neg_smul, one_smul, sub_neg_eq_add] at h7
        exact add_right_cancel (h7.symm.trans h6))) hzV
    have h6 : S.E q d i y ∈ Finsupp.supported R R {s' | S.wt s' ≠ S.wt s + S.α i} := by
      rw [eq_neg_of_add_eq_zero_left h4]; exact Submodule.neg_mem _ h5
    exact Submodule.disjoint_def.1 (Finsupp.disjoint_supported_supported (M := R) (R := R)
      (s := {s' | S.wt s' = S.wt s + S.α i}) (t := {s' | S.wt s' ≠ S.wt s + S.α i})
      (Set.disjoint_left.2 fun s₁ h7 h8 => h8 h7)) _ (H.E_mem hyV) h6
  · by_cases h : S.wt v₀ = S.wt s
    · rw [hy, Finsupp.filter_apply_pos _ x h, h3]
    · exact Finsupp.filter_apply_neg _ x h

variable (S) in
/-- The elements of `X` that arise from `v₀` by the operators `f̃ i`. -/
def Con (v₀ : X) : X → Prop := Relation.ReflTransGen (fun s s' => ∃ i, (S.sys i).Low s s') v₀

variable [DecidableEq Λ] (ht : (t : R) = q) (hd : ∀ i, 1 ≤ d i) (hu : ∀ i, Units' (q ^ d i))
  (hr : t ∈ Ideal.jacobson (⊥ : Ideal A)) (hf : ∀ μ, {s | S.wt s = μ}.Finite)
  (hv₀ : ∀ i s, ¬ (S.sys i).Low s v₀)
  (hwf : WellFounded fun s s' => ∃ i, (S.sys i).Low s s')
  (hsing : ∀ s, s ≠ v₀ → (∀ i s', ¬ (S.sys i).Low s' s) → ∃ x : X →₀ R,
    x - Finsupp.single s 1 ∈ tL t (L X A) ∧ (∀ i, S.E q d i x = 0) ∧ x v₀ = 0)

include ht hd hu hr hf hv₀ hwf hsing hE₀ hEF in
/-- Each element of `X` has a lift in `cyc` or in the complement of `cyc`. -/
theorem exists_lift_or [Nontrivial R] (s : X) : ∃ x ∈ S.V R (S.wt s),
    x - Finsupp.single s 1 ∈ tL t (L X A) ∧
      ((S.Con v₀ s ∧ x ∈ S.cyc q d v₀) ∨ (¬ S.Con v₀ s ∧ x ∈ S.perp q d v₀)) := by
  have H := S.integrable (R := R) q d hu
  have hwt : ∀ {i s s'}, (S.sys i).Low s s' → S.wt s' = S.wt s - S.α i := fun {i s s'} h => by
    obtain ⟨p, hp, rfl⟩ := h
    have h1 := (S.sys i).wt_flip (s := s) (p := p) (by rw [hp.val]; decide)
    rw [S.wt_eq, hp.val, one_smul] at h1; exact h1
  have next : ∀ {i s s' x}, (S.sys i).Low s s' → x - Finsupp.single s 1 ∈ tL t (L X A) →
      H.fT S.isInternal i x - Finsupp.single s' 1 ∈ tL t (L X A) := fun {i s s' x} h hx => by
    rcases S.fT_next ht hd hu hr hf i hx with ⟨s'', h1, h2⟩ | ⟨h1, -⟩
    · rwa [h.unique h1]
    · exact absurd h (h1 s')
  induction s using hwf.induction with
  | _ s ih =>
  by_cases h : ∃ i s', (S.sys i).Low s' s
  swap
  · have h : ∀ i s', ¬ (S.sys i).Low s' s := fun i s' h1 => h ⟨i, s', h1⟩
    by_cases h0 : s = v₀
    · subst h0
      exact ⟨_, Finsupp.single_mem_supported R _ rfl, by rw [sub_self]; exact Submodule.zero_mem _,
        .inl ⟨.refl, Word.base.mem⟩⟩
    · obtain ⟨x, h2, h3, h4⟩ := hsing s h0 h
      obtain ⟨x, h1, h2, h3, h4⟩ := weight_part H ht h2 h3 h4
      refine ⟨x, h1, h2, .inr ⟨fun h5 => ?_, singular_perp H h3 h4⟩⟩
      rcases Relation.ReflTransGen.cases_tail h5 with h5 | ⟨s', -, i, h5⟩
      · exact h0 h5
      · exact h i s' h5
  obtain ⟨i, s', h⟩ := h
  obtain ⟨x, h1, h2, h3⟩ := ih s' ⟨i, h⟩
  refine ⟨H.fT S.isInternal i x, by rw [hwt h]; exact H.fT_mem _ h1, next h h2, ?_⟩
  rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · exact .inl ⟨h3.tail ⟨i, h⟩, H.fT_mem_sub _ (fun i _ => cyc_E H hE₀ hEF i) (fun i _ => cyc_F i) i
      h4 h1⟩
  refine .inr ⟨fun h5 => ?_, H.fT_mem_sub _ (fun i _ => perp_E H i)
    (fun i _ => perp_F H hE₀ hEF i) i h4 h1⟩
  rcases Relation.ReflTransGen.cases_tail h5 with rfl | ⟨s'', h6, j, h7⟩
  · exact hv₀ i s' h
  obtain ⟨y, g1, g2, ⟨-, g3⟩ | ⟨g3, -⟩⟩ := ih s'' ⟨j, h7⟩
  swap
  · exact g3 h6
  -- `ẽ i (f̃ j y)` lies in `cyc` and is a lift of `s'`
  have g4 := H.fT_mem_sub S.isInternal (fun i _ => cyc_E H hE₀ hEF i) (fun i _ => cyc_F i) j g3 g1
  have g5 := H.eT_mem_sub S.isInternal (fun i _ => cyc_E H hE₀ hEF i) (fun i _ => cyc_F i) i g4
    (H.fT_mem S.isInternal g1)
  rcases S.eT_next ht hd hu hr hf i (next h7 g2) with ⟨s₁, g6, g7⟩ | ⟨g6, -⟩
  · obtain rfl := h.unique_left g6
    exact form_ne_zero ht hr g7 h2 (h4 _ g5)
  · exact g6 s' h

end Lifts

end

noncomputable section

variable {X : Type u} {I Λ : Type*} [AddCommGroup Λ] {S : SignSystem X I Λ} {R : Type v}
  [CommRing R]
  {q : Rˣ} {d : I → ℕ} {A : Subring R} {t : A}

/-! ### Lifts form a basis -/

section Basis

variable (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
  (hf : ∀ μ, {s | S.wt s = μ}.Finite) {x : X → X →₀ R} (hx : ∀ s, x s ∈ S.V R (S.wt s))
  (hx' : ∀ s, x s - Finsupp.single s 1 ∈ tL t (L X A))

theorem lin_L {c : X →₀ R} {T : Set X} (hc : c ∈ L X A) (hT : c ∈ Finsupp.supported R R T) :
    Finsupp.linearCombination R x c ∈ Submodule.span A (x '' T) := by
  have h := mem_span_iff.2 ⟨mem_L.1 hc, hT⟩
  clear hc hT
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨s, hs, rfl⟩ := h
    beta_reduce
    rw [Finsupp.linearCombination_single, one_smul]; exact Submodule.subset_span ⟨s, hs, rfl⟩
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [Subring.smul_def, map_smul]; exact Submodule.smul_mem _ r h1

include ht hr hf hx hx' in
theorem exists_lin {y : X →₀ R} (hy : y ∈ L X A) :
    ∃ c ∈ L X A, Finsupp.linearCombination R x c = y := by
  have h : y ∈ Submodule.span A (Set.range x) := (Submodule.span_le.2 (by
    rintro _ ⟨s, rfl⟩
    exact Submodule.span_mono (Set.image_subset_range _ _)
      (S.single_mem_lifts ht hr hf hx hx' s)) : L X A ≤ Submodule.span A (Set.range x)) hy
  clear hy
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨s, rfl⟩ := h
    exact ⟨_, single_mem_L s, by rw [Finsupp.linearCombination_single, one_smul]⟩
  | zero => exact ⟨0, Submodule.zero_mem _, map_zero _⟩
  | add _ _ _ _ h1 h2 =>
    obtain ⟨c, h1, rfl⟩ := h1
    obtain ⟨c', h2, rfl⟩ := h2
    exact ⟨c + c', Submodule.add_mem _ h1 h2, map_add _ _ _⟩
  | smul r _ _ h1 =>
    obtain ⟨c, h1, rfl⟩ := h1
    exact ⟨r • c, Submodule.smul_mem _ r h1, by rw [Subring.smul_def, map_smul]; rfl⟩

include ht hr hf hx hx' in
theorem lin_surjective : Function.Surjective (Finsupp.linearCombination R x) := by
  rw [← LinearMap.range_eq_top, eq_top_iff, ← Finsupp.supported_univ,
    Finsupp.supported_eq_span_single, Submodule.span_le]
  rintro _ ⟨s, -, rfl⟩
  obtain ⟨c, -, h⟩ := exists_lin ht hr hf hx hx' (single_mem_L s)
  exact ⟨c, h⟩

include ht hr hf hx hx' in
/-- Lifts of the elements of `X` are linearly independent. -/
theorem lin_injective : LinearIndependent R x := by
  refine LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun c hc => ?_)
  -- a finite set that is a union of weight classes
  set Z : Set X := {s | S.wt s ∈ S.wt '' (c.support : Set X)} with hZ
  have hZf : Z.Finite := (((c.support.finite_toSet).image S.wt).biUnion fun μ _ => hf μ).subset
    fun s hs => Set.mem_biUnion hs (show S.wt s = S.wt s from rfl)
  set P := Finsupp.supported R R Z with hP
  haveI : Module.Finite R P := Module.Finite.iff_fg.2 (by
    rw [hP, Finsupp.supported_eq_span_single]; exact Submodule.fg_span (hZf.image _))
  have hxP : ∀ s ∈ Z, x s ∈ P := fun s hs => Finsupp.supported_mono (fun s' hs' => by
    show S.wt s' ∈ S.wt '' (c.support : Set X)
    rw [show S.wt s' = S.wt s from hs']; exact hs) (hx s)
  have hTP : ∀ y ∈ P, Finsupp.linearCombination R x y ∈ P := fun y hy => by
    rw [Finsupp.linearCombination_apply]
    exact Submodule.sum_mem _ fun s hs => Submodule.smul_mem _ _ (hxP s (hy hs))
  have hsurj : Function.Surjective ((Finsupp.linearCombination R x).restrict hTP) := by
    have key : P ≤ P.map (Finsupp.linearCombination R x) := by
      conv_lhs => rw [hP, Finsupp.supported_eq_span_single]
      rw [Submodule.span_le]
      rintro _ ⟨s, hs, rfl⟩
      have h1 := S.single_mem_lifts ht hr hf hx hx' s
      refine (Submodule.span_le (p := (P.map
          (Finsupp.linearCombination R x)).restrictScalars A)).2 ?_ h1
      rintro _ ⟨s', hs', rfl⟩
      refine ⟨Finsupp.single s' 1, Finsupp.single_mem_supported R _ ?_, by
        rw [Finsupp.linearCombination_single, one_smul]⟩
      show S.wt s' ∈ S.wt '' (c.support : Set X)
      rw [show S.wt s' = S.wt s from hs']; exact hs
    rintro ⟨y, hy⟩
    obtain ⟨z, hz, h⟩ := key hy
    exact ⟨⟨z, hz⟩, Subtype.ext h⟩
  have hinj := OrzechProperty.injective_of_surjective_endomorphism _ hsurj
  have hcP : c ∈ P := fun s hs => ⟨s, hs, rfl⟩
  exact congrArg Subtype.val (@hinj ⟨c, hcP⟩ 0 (Subtype.ext (by
    rw [map_zero]; exact hc)))

end Basis

/-! ### The crystal base -/

variable (A t) in
/-- The lattice of `cyc`. -/
def cycL (S : SignSystem X I Λ) (q : Rˣ) (d : I → ℕ) (v₀ : X) : Submodule A (S.cyc q d v₀) :=
  (L X A).comap ((S.cyc q d v₀).subtype.restrictScalars A)

variable (A t) in
/-- The classes of the vectors of `cyc` that lift an element of `X`. -/
def cycB (S : SignSystem X I Λ) (q : Rˣ) (d : I → ℕ) (v₀ : X) :
    Set (S.cyc q d v₀ ⧸ tL (M := S.cyc q d v₀) t (cycL A S q d v₀)) :=
  {b | ∃ x : S.cyc q d v₀, ∃ s, S.Con v₀ s ∧ (x : X →₀ R) - Finsupp.single s 1 ∈ tL t (L X A) ∧
    (tL (M := S.cyc q d v₀) t (cycL A S q d v₀)).mkQ x = b}

theorem mem_tL_cyc (ht : (t : R) = q) {v₀ : X} {x : S.cyc q d v₀} :
    x ∈ tL t (cycL A S q d v₀) ↔ (x : X →₀ R) ∈ tL t (L X A) := by
  constructor
  · rintro ⟨y, hy, rfl⟩; exact ⟨y, hy, rfl⟩
  · intro h
    refine ⟨((q⁻¹ : Rˣ) : R) • x, (mem_tL_iff ht).1 h, Subtype.ext ?_⟩
    show (t : R) • ((q⁻¹ : Rˣ) : R) • (x : X →₀ R) = x
    rw [ht, smul_smul, Units.mul_inv, one_smul]

theorem mk_eq_cyc (ht : (t : R) = q) {v₀ : X} {x y : S.cyc q d v₀} :
    (tL t (cycL A S q d v₀)).mkQ x = (tL t (cycL A S q d v₀)).mkQ y ↔
      (tL t (L X A)).mkQ (x : X →₀ R) = (tL t (L X A)).mkQ (y : X →₀ R) :=
  (Submodule.Quotient.eq _).trans ((mem_tL_cyc ht).trans (Submodule.Quotient.eq _).symm)

variable {v₀ : X} [DecidableEq Λ] (ht : (t : R) = q) (hd : ∀ i, 1 ≤ d i)
  (hu : ∀ i, Units' (q ^ d i)) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
  (hf : ∀ μ, {s | S.wt s = μ}.Finite)
  (hE₀ : ∀ i, S.E q d i (Finsupp.single v₀ (1 : R)) = 0)
  (hEF : ∀ i j, i ≠ j → ∀ x : X →₀ R, S.E q d i (S.F q d j x) = S.F q d j (S.E q d i x))

omit [DecidableEq Λ] in
include hu hE₀ hEF in
/-- `cyc` is an integrable module. -/
theorem cyc_integrable : Integrable (M := S.cyc q d v₀) q d S.α S.h
    (fun μ => (S.V R μ).comap (S.cyc q d v₀).subtype)
    (fun i => (S.E q d i).restrict fun _ => cyc_E (S.integrable q d hu) hE₀ hEF i)
    fun i => (S.F q d i).restrict fun _ => cyc_F i :=
  (S.integrable q d hu).sub _ _

include hu in
theorem cyc_isInternal :
    DirectSum.IsInternal fun μ => (S.V R μ).comap (S.cyc q d v₀).subtype :=
  Integrable.sub_isInternal S.isInternal (cyc_graded (S.integrable q d hu))

section Perp

variable (hv₀ : ∀ i s, ¬ (S.sys i).Low s v₀)
  (hwf : WellFounded fun s s' => ∃ i, (S.sys i).Low s s')
  (hsing : ∀ s, s ≠ v₀ → (∀ i s', ¬ (S.sys i).Low s' s) → ∃ x : X →₀ R,
    x - Finsupp.single s 1 ∈ tL t (L X A) ∧ (∀ i, S.E q d i x = 0) ∧ x v₀ = 0)

include ht hd hu hr hf hE₀ hEF hv₀ hwf hsing in
/-- The form is nondegenerate on `cyc`. -/
theorem cyc_perp {z : X →₀ R} (h1 : z ∈ S.cyc q d v₀) (h2 : z ∈ S.perp q d v₀) : z = 0 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Finsupp.ext fun s => Subsingleton.elim _ _
  choose x hx hx' hxc using exists_lift_or (S := S) hE₀ hEF ht hd hu hr hf hv₀ hwf hsing
  have h6 : ∀ y, form z y = 0 := fun y => by
    obtain ⟨b, rfl⟩ := lin_surjective ht hr hf hx hx' y
    rw [Finsupp.linearCombination_apply R b, Finsupp.sum, map_sum]
    refine sum_eq_zero fun s _ => ?_
    rw [map_smul]
    rcases hxc s with h7 | h7
    · rw [form_comm, h2 _ h7.2, smul_zero]
    · rw [h7.2 _ h1, smul_zero]
  exact Finsupp.ext fun s => by rw [← form_single, form_comm, h6]; rfl

end Perp

include ht hd hr hf in
/-- **The crystal base of a highest weight submodule.** -/
theorem cyc_isCrystalBase (hv₀ : ∀ i s, ¬ (S.sys i).Low s v₀)
    (hwf : WellFounded fun s s' => ∃ i, (S.sys i).Low s s')
    (hsing : ∀ s, s ≠ v₀ → (∀ i s', ¬ (S.sys i).Low s' s) → ∃ x : X →₀ R,
      x - Finsupp.single s 1 ∈ tL t (L X A) ∧ (∀ i, S.E q d i x = 0) ∧ x v₀ = 0) :
    IsCrystalBase (cyc_integrable hu hE₀ hEF) (cyc_isInternal hu) A t (cycL A S q d v₀)
      (cycB A t S q d v₀) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI : Subsingleton (S.cyc q d v₀) := Module.subsingleton R _
    haveI : Subsingleton (S.cyc q d v₀ ⧸ tL t (cycL A S q d v₀)) :=
      (Submodule.mkQ_surjective _).subsingleton
    haveI : Subsingleton (Submodule A (S.cyc q d v₀)) :=
      ⟨fun a b => Submodule.ext fun x => by rw [Subsingleton.elim x 0]; simp⟩
    exact ⟨⟨PEmpty, Module.Basis.empty _, Subsingleton.elim _ _⟩, Subsingleton.elim _ _,
      fun i x hx => by rwa [Subsingleton.elim (Integrable.eT _ _ _ _) x],
      fun i x hx => by rwa [Subsingleton.elim (Integrable.fT _ _ _ _) x],
      fun b _ => ⟨0, 0, Submodule.zero_mem _, Submodule.zero_mem _, Subsingleton.elim _ _⟩,
      fun b _ => by rw [Subsingleton.elim b 0]; exact Submodule.zero_mem _,
      fun c _ b => ⟨0, Subsingleton.elim _ _⟩,
      fun i x _ _ => .inr (by rw [Subsingleton.elim (Integrable.eT _ _ _ _) 0]; exact zero_mem _),
      fun i x _ _ => .inr (by rw [Subsingleton.elim (Integrable.fT _ _ _ _) 0]; exact zero_mem _),
      fun i x _ y _ _ _ => ⟨fun _ => Subsingleton.elim _ _, fun _ => Subsingleton.elim _ _⟩⟩
  have H := S.integrable (R := R) q d hu
  have hcE : ∀ i, ∀ x ∈ S.cyc q d v₀, S.E q d i x ∈ S.cyc q d v₀ := fun i _ => cyc_E H hE₀ hEF i
  have hcF : ∀ i, ∀ x ∈ S.cyc q d v₀, S.F q d i x ∈ S.cyc q d v₀ := fun i _ => cyc_F i
  have hB := S.isCrystalBase ht hd hu hr hf
  have mk_eq : ∀ {x y : X →₀ R}, (tL t (L X A)).mkQ x = (tL t (L X A)).mkQ y ↔
      x - y ∈ tL t (L X A) := (Submodule.Quotient.eq _)
  have heT : ∀ i (x : S.cyc q d v₀), ((cyc_integrable hu hE₀ hEF).eT (cyc_isInternal hu) i x :
      X →₀ R) = H.eT S.isInternal i x := fun i x => H.eT_sub S.isInternal hcE hcF _ i x
  have hfT : ∀ i (x : S.cyc q d v₀), ((cyc_integrable hu hE₀ hEF).fT (cyc_isInternal hu) i x :
      X →₀ R) = H.fT S.isInternal i x := fun i x => H.fT_sub S.isInternal hcE hcF _ i x
  have hor := exists_lift_or (S := S) hE₀ hEF ht hd hu hr hf hv₀ hwf hsing
  choose x hx hx' hxc using hor
  have hli := lin_injective ht hr hf hx hx'
  have hcon : ∀ {s}, S.Con v₀ s → x s ∈ S.cyc q d v₀ := fun {s} h => by
    rcases hxc s with h1 | h1
    · exact h1.2
    · exact absurd h h1.1
  -- the elements of `X` with a lift in `cyc`
  have hmem : ∀ {y : X →₀ R} {s}, y ∈ S.cyc q d v₀ → y - Finsupp.single s 1 ∈ tL t (L X A) →
      S.Con v₀ s := fun {y s} hy h => by
    rcases hxc s with h1 | h1
    · exact h1.1
    · exact (form_ne_zero ht hr h (hx' s) (h1.2 y hy)).elim
  -- the coefficients of the vectors of `cyc`
  have hsupp : ∀ c, Finsupp.linearCombination R x c ∈ S.cyc q d v₀ →
      c ∈ Finsupp.supported R R {s | S.Con v₀ s} := fun c hc => by
    have h1 : c ∈ Finsupp.supported R R {s | S.Con v₀ s} ⊔
        Finsupp.supported R R {s | ¬ S.Con v₀ s} := by
      rw [← Finsupp.supported_union, show {s | S.Con v₀ s} ∪ {s | ¬ S.Con v₀ s} = Set.univ from
        Set.eq_univ_of_forall fun s => em _, Finsupp.supported_univ]
      exact Submodule.mem_top
    obtain ⟨c₁, k1, c₂, h2, rfl⟩ := Submodule.mem_sup.1 h1
    have h3 : Finsupp.linearCombination R x c₁ ∈ S.cyc q d v₀ := by
      rw [Finsupp.linearCombination_apply]
      exact Submodule.sum_mem _ fun s hs => Submodule.smul_mem _ _ (hcon (k1 hs))
    have h4 : Finsupp.linearCombination R x c₂ ∈ S.perp q d v₀ := by
      rw [Finsupp.linearCombination_apply]
      refine Submodule.sum_mem _ fun s hs => Submodule.smul_mem _ _ ?_
      rcases hxc s with h5 | h5
      · exact absurd h5.1 (h2 hs)
      · exact h5.2
    have h5 : Finsupp.linearCombination R x c₂ ∈ S.cyc q d v₀ := by
      have := Submodule.sub_mem _ hc h3
      rwa [map_add, add_sub_cancel_left] at this
    have h7 := cyc_perp ht hd hu hr hf hE₀ hEF hv₀ hwf hsing h5 h4
    rw [show c₂ = 0 from hli (h7.trans (map_zero _).symm), add_zero]; exact k1
  -- the basis
  let b : {s // S.Con v₀ s} → S.cyc q d v₀ := fun s => ⟨x s, hcon s.2⟩
  have hbL : cycL A S q d v₀ = Submodule.span A (Set.range b) := by
    apply le_antisymm
    · intro y hy
      obtain ⟨c, h1, h2⟩ := exists_lin ht hr hf hx hx' (y := y) hy
      have h3 := lin_L (x := x) h1 (hsupp c (h2 ▸ y.2))
      rw [h2] at h3
      have h4 : (Submodule.span A (Set.range b)).map ((S.cyc q d v₀).subtype.restrictScalars A) =
          Submodule.span A (x '' {s | S.Con v₀ s}) := by
        rw [Submodule.map_span, ← Set.range_comp]
        congr 1
        exact Set.ext fun z => ⟨fun ⟨s, h⟩ => ⟨s, s.2, h⟩, fun ⟨s, hs, h⟩ => ⟨⟨s, hs⟩, h⟩⟩
      rw [← h4] at h3
      obtain ⟨z, h5, h6⟩ := h3
      rwa [show y = z from Subtype.ext h6.symm]
    · rw [Submodule.span_le]
      rintro _ ⟨s, rfl⟩
      show x s ∈ L X A
      simpa using Submodule.add_mem _ (tL_le (hx' s)) (single_mem_L s.1)
  have hbli : LinearIndependent R b :=
    LinearIndependent.of_comp (S.cyc q d v₀).subtype (hli.comp _ Subtype.val_injective)
  have hbsp : ⊤ ≤ Submodule.span R (Set.range b) := fun y _ => by
    obtain ⟨c, h2⟩ := lin_surjective ht hr hf hx hx' y
    have h1 := hsupp c (h2 ▸ y.2)
    have h3 : y = ∑ s ∈ c.support.attach, c s • b ⟨s, h1 s.2⟩ := Subtype.ext (by
      rw [← h2, Finsupp.linearCombination_apply, Finsupp.sum, ← sum_attach]
      simp [b])
    rw [h3]
    exact Submodule.sum_mem _ fun s _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
  -- the classes
  have hcl : ∀ {y : S.cyc q d v₀}, (tL t (cycL A S q d v₀)).mkQ y ∈ cycB A t S q d v₀ ↔
      (tL t (L X A)).mkQ (y : X →₀ R) ∈ classes X t := fun {y} => by
    constructor
    · rintro ⟨z, s, -, h1, h2⟩
      exact ⟨s, ((mk_eq.2 h1).symm.trans ((mk_eq_cyc ht).1 h2))⟩
    · rintro ⟨s, h⟩
      have h := mk_eq.1 h.symm
      exact ⟨y, s, hmem y.2 h, h, rfl⟩
  have hbB : ∀ s, (tL t (cycL A S q d v₀)).mkQ (b s) ∈ cycB A t S q d v₀ := fun s =>
    ⟨b s, s, s.2, hx' s, rfl⟩
  refine ⟨⟨ULift.{max u v} {s // S.Con v₀ s}, (Module.Basis.mk hbli hbsp).reindex
      Equiv.ulift.symm, ?_⟩, ?_, fun i y hy => ?_, fun i y hy => ?_, ?_, ?_, ?_,
    fun i y hy h => ?_, fun i y hy h => ?_, fun i y hy z hz h1 h2 => ?_⟩
  · rw [hbL]; congr 1
    ext y; constructor
    · rintro ⟨s, rfl⟩; exact ⟨⟨s⟩, by simp⟩
    · rintro ⟨s, rfl⟩; exact ⟨s.down, by simp⟩
  · refine le_antisymm ?_ (iSup_le fun _ => inf_le_left)
    conv_lhs => rw [hbL]
    refine Submodule.span_le.2 ?_
    rintro _ ⟨s, rfl⟩
    exact Submodule.mem_iSup_of_mem (S.wt s)
      ⟨hbL ▸ Submodule.subset_span ⟨s, rfl⟩, hx s⟩
  · show (((cyc_integrable hu hE₀ hEF).eT (cyc_isInternal hu) i y : S.cyc q d v₀) : X →₀ R) ∈ L X A
    exact (heT i y).symm ▸ S.eT_L ht hd hu hr hf i hy
  · show (((cyc_integrable hu hE₀ hEF).fT (cyc_isInternal hu) i y : S.cyc q d v₀) : X →₀ R) ∈ L X A
    exact (hfT i y).symm ▸ S.fT_L ht hd hu hr hf i hy
  · rintro _ ⟨y, s, hs, h, rfl⟩
    refine ⟨S.wt s, b ⟨s, hs⟩, hbL ▸ Submodule.subset_span ⟨_, rfl⟩, hx s, ?_⟩
    rw [mk_eq_cyc ht, mk_eq.2 h]; exact mk_eq.2 (hx' s)
  · refine Submodule.map_le_iff_le_comap.2 (hbL.le.trans (Submodule.span_le.2 ?_))
    rintro _ ⟨s, rfl⟩
    exact Submodule.subset_span (hbB s)
  · intro c hc b₀
    choose y σ _ hσ hy using fun b : cycB A t S q d v₀ => b.2
    have hσi : Function.Injective σ := fun b b' h => Subtype.ext (by
      rw [← hy b, ← hy b', mk_eq_cyc ht, mk_eq.2 (hσ b), mk_eq.2 (hσ b'), h])
    have h1 : (tL t (cycL A S q d v₀)).mkQ (c.sum fun b r => r • y b) = 0 := by
      rw [← hc, map_finsuppSum]
      refine Finsupp.sum_congr fun b _ => ?_
      rw [LinearMap.map_smul, hy b]
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, mem_tL_cyc ht] at h1
    have h1 : (c.sum fun b r => r • Finsupp.single (σ b) (1 : R)) ∈ tL t (L X A) := by
      have h3 : (c.sum fun b r => r • ((y b : X →₀ R) - Finsupp.single (σ b) 1)) ∈ tL t (L X A) :=
        Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ (hσ b)
      have h4 : ((c.sum fun b r => r • y b : S.cyc q d v₀) : X →₀ R) =
          c.sum fun b r => r • (y b : X →₀ R) :=
        map_finsuppSum ((S.cyc q d v₀).subtype.restrictScalars A) c _
      rw [h4] at h1
      have h5 := Submodule.sub_mem _ h1 h3
      rw [← Finsupp.sum_sub] at h5
      simpa [smul_sub] using h5
    rw [mem_tL_iff ht, mem_L] at h1
    have h2 := h1 (σ b₀)
    rw [Finsupp.smul_apply, Finsupp.sum_apply, Finsupp.sum, Finset.sum_eq_single b₀, smul_eq_mul,
      Finsupp.smul_apply, Finsupp.single_eq_same] at h2
    · refine ⟨⟨_, h2⟩, Subtype.ext ?_⟩
      simp [Subring.smul_def, ht]
    · intro b' _ hb'
      rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (fun e => hb' (hσi e).symm), smul_zero]
    · intro hb
      rw [Finsupp.notMem_support_iff.1 hb, zero_smul, Finsupp.zero_apply]
  · have h1 := hB.B_eT i (y : X →₀ R) hy (hcl.1 h)
    rw [← heT] at h1
    exact h1.imp hcl.2 (mem_tL_cyc ht).2
  · have h1 := hB.B_fT i (y : X →₀ R) hy (hcl.1 h)
    rw [← hfT] at h1
    exact h1.imp hcl.2 (mem_tL_cyc ht).2
  · have h3 := hB.B_adj i (y : X →₀ R) hy (z : X →₀ R) hz (hcl.1 h1) (hcl.1 h2)
    rw [← heT, ← hfT] at h3
    exact (mk_eq_cyc ht).trans (h3.trans (mk_eq_cyc ht).symm)

end

end MisraMiwa.SignSystem
