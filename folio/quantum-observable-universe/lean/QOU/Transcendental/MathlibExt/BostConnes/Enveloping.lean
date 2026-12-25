import QOU.Transcendental.MathlibExt.BostConnes.KMS
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The Hilbert space of all states of a rational `*`-algebra

For a `ℚ`-algebra `H` with involution, a state is a `ℚ`-linear `φ : H → ℂ` with `φ 1 = 1` and
`Σ conj c_i c_j φ (x_i* x_j) ≥ 0` (`IsStateOn`). All Gelfand–Naimark–Segal spaces are built at once: `Pre H` is
the space of finitely supported families, indexed by the states `φ`, of formal complex combinations of
elements of `H`, with the form `⟨x, y⟩ = φ (x* y)` in the component of `φ`. `H` acts by left multiplication
(`act`), and `⟨a x, y⟩ = ⟨x, a* y⟩` (`inner_act`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ComplexOrder ComplexConjugate

/-- A state of a rational algebra with involution: a state of the complexified algebra. -/
structure IsStateOn {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] (φ : H →ₗ[ℚ] ℂ) : Prop where
  one : φ 1 = 1
  nonneg : ∀ (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H),
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * φ (star (x i) * x j)

namespace Enveloping

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] {φ : H →ₗ[ℚ] ℂ}

theorem nonneg_finset (hφ : IsStateOn φ) (s : Finset H) (c : H → ℂ) :
    0 ≤ ∑ x ∈ s, ∑ y ∈ s, conj (c x) * c y * φ (star x * y) := by
  have h := hφ.nonneg s.card (fun i => c (s.equivFin.symm i)) fun i => s.equivFin.symm i
  have h1 : ∀ f : H → ℂ, ∑ i, f (s.equivFin.symm i) = ∑ x ∈ s, f x := fun f => by
    rw [← Finset.sum_coe_sort s f]
    exact Equiv.sum_comp s.equivFin.symm fun x : s => f x
  have h2 : ∀ x : H, ∑ j, conj (c x) * c (s.equivFin.symm j) * φ (star x * (s.equivFin.symm j : H)) =
      ∑ y ∈ s, conj (c x) * c y * φ (star x * y) := fun x => h1 fun y => conj (c x) * c y * φ (star x * y)
  simp only [h2] at h
  rwa [h1 fun x => ∑ y ∈ s, conj (c x) * c y * φ (star x * y)] at h

/-- A state is hermitian. -/
theorem conj_apply (hφ : IsStateOn φ) (x y : H) : conj (φ (star y * x)) = φ (star x * y) := by
  have h := fun c : ℂ => (Complex.nonneg_iff.1 (hφ.nonneg 2 ![1, c] ![x, y])).2
  have hx := (Complex.nonneg_iff.1 (hφ.nonneg 1 ![1] ![x])).2
  have hy := (Complex.nonneg_iff.1 (hφ.nonneg 1 ![1] ![y])).2
  have h1 := h 1
  have h2 := h Complex.I
  simp [Fin.sum_univ_two] at hx hy h1 h2
  apply Complex.ext
  · rw [Complex.conj_re]; linarith
  · rw [Complex.conj_im]; linarith

/-- The value of `φ` on `x* v` for a formal combination `v`. -/
noncomputable def pair (φ : H →ₗ[ℚ] ℂ) (x : H) : (H →₀ ℂ) →ₗ[ℂ] ℂ :=
  Finsupp.linearCombination ℂ fun y => φ (star x * y)

theorem pair_apply (x : H) (v : H →₀ ℂ) : pair φ x v = v.sum fun y d => d * φ (star x * y) := by
  simp only [pair, Finsupp.linearCombination_apply, smul_eq_mul]

/-- The form of one state. -/
noncomputable def form (φ : H →ₗ[ℚ] ℂ) (u v : H →₀ ℂ) : ℂ := u.sum fun x c => conj c * pair φ x v

theorem form_add_left (u u' v : H →₀ ℂ) : form φ (u + u') v = form φ u v + form φ u' v :=
  Finsupp.sum_add_index' (fun _ => by rw [map_zero, zero_mul]) fun _ _ _ => by rw [map_add, add_mul]

theorem form_smul_left (r : ℂ) (u v : H →₀ ℂ) : form φ (r • u) v = conj r * form φ u v := by
  rw [form, Finsupp.sum_smul_index' fun _ => by rw [map_zero, zero_mul], form, Finsupp.mul_sum]
  exact Finset.sum_congr rfl fun x _ => by simp only [smul_eq_mul, map_mul]; ring

theorem form_add_right (u v v' : H →₀ ℂ) : form φ u (v + v') = form φ u v + form φ u v' := by
  simp only [form, map_add, mul_add, Finsupp.sum_add]

theorem form_zero_right (u : H →₀ ℂ) : form φ u 0 = 0 := by
  simp only [form, map_zero, mul_zero, Finsupp.sum_zero]

theorem form_eq_sum (u v : H →₀ ℂ) : form φ u v =
    ∑ x ∈ u.support, ∑ y ∈ v.support, conj (u x) * v y * φ (star x * y) := by
  refine Finset.sum_congr rfl fun x _ => ?_
  dsimp only
  rw [pair_apply, Finsupp.sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun y _ => by ring

theorem conj_form (hφ : IsStateOn φ) (u v : H →₀ ℂ) : conj (form φ v u) = form φ u v := by
  rw [form_eq_sum, form_eq_sum, map_sum, Finset.sum_comm' (t' := v.support) (s' := fun _ => u.support)
    (by simp)]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [map_mul, map_mul, Complex.conj_conj, conj_apply hφ]
  ring

theorem form_self_nonneg (hφ : IsStateOn φ) (u : H →₀ ℂ) : 0 ≤ form φ u u := by
  rw [form_eq_sum]; exact nonneg_finset hφ _ _

/-- Left multiplication on formal combinations. -/
noncomputable def lmul (a : H) : (H →₀ ℂ) →ₗ[ℂ] (H →₀ ℂ) := Finsupp.lmapDomain ℂ ℂ (a * ·)

omit [StarRing H] [Algebra ℚ H] in
theorem lmul_single (a x : H) (c : ℂ) : lmul a (Finsupp.single x c) = Finsupp.single (a * x) c :=
  Finsupp.mapDomain_single

theorem pair_lmul (a x : H) (v : H →₀ ℂ) : pair φ x (lmul a v) = pair φ (star a * x) v := by
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero]
  | add v w hv hw => rw [map_add, map_add, map_add, hv, hw]
  | single y c =>
    rw [lmul_single, pair, pair, Finsupp.linearCombination_single, Finsupp.linearCombination_single,
      star_mul, star_star, mul_assoc]

theorem form_lmul (a : H) (u v : H →₀ ℂ) : form φ (lmul a u) v = form φ u (lmul (star a) v) := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero]; rfl
  | add u w hu hw => rw [map_add, form_add_left, form_add_left, hu, hw]
  | single x c =>
    rw [lmul_single, form, form, Finsupp.sum_single_index (by rw [map_zero, zero_mul]),
      Finsupp.sum_single_index (by rw [map_zero, zero_mul]), pair_lmul, star_star]

/-! ### The Hilbert space -/

variable (H) in
/-- The states of `H`. -/
abbrev States : Type _ := {φ : H →ₗ[ℚ] ℂ // IsStateOn φ}

variable (H) in
/-- Families of formal combinations, one for each state, almost all zero. -/
def Pre : Type _ := States H →₀ (H →₀ ℂ)

noncomputable instance : AddCommGroup (Pre H) := inferInstanceAs (AddCommGroup (States H →₀ (H →₀ ℂ)))
noncomputable instance : Module ℂ (Pre H) := inferInstanceAs (Module ℂ (States H →₀ (H →₀ ℂ)))

/-- The component at a state. -/
def Pre.at (u : Pre H) (φ : States H) : H →₀ ℂ := DFunLike.coe (F := States H →₀ (H →₀ ℂ)) u φ

/-- The states with a nonzero component. -/
def Pre.supp (u : Pre H) : Finset (States H) := Finsupp.support (α := States H) (M := H →₀ ℂ) u

theorem Pre.ext' {u v : Pre H} (h : ∀ φ, u.at φ = v.at φ) : u = v := Finsupp.ext h
theorem Pre.at_add (u v : Pre H) (φ : States H) : (u + v).at φ = u.at φ + v.at φ := rfl
theorem Pre.at_smul (r : ℂ) (u : Pre H) (φ : States H) : (r • u).at φ = r • u.at φ := rfl
theorem Pre.at_eq_zero {u : Pre H} {φ : States H} (h : φ ∉ u.supp) : u.at φ = 0 :=
  Finsupp.notMem_support_iff.1 h

/-- The form on `Pre H`: the sum of the forms of the states. -/
noncomputable def preForm (u v : Pre H) : ℂ := ∑ φ ∈ u.supp, form φ.1 (u.at φ) (v.at φ)

theorem form_zero_left (v : H →₀ ℂ) : form φ 0 v = 0 := rfl

theorem preForm_eq_sum {u v : Pre H} {s : Finset (States H)} (h : u.supp ⊆ s) :
    preForm u v = ∑ φ ∈ s, form φ.1 (u.at φ) (v.at φ) :=
  Finset.sum_subset h fun φ _ hφ => by rw [Pre.at_eq_zero hφ, form_zero_left]

theorem conj_preForm (u v : Pre H) : conj (preForm v u) = preForm u v := by
  have h1 : preForm u v = ∑ᶠ φ : States H, form φ.1 (u.at φ) (v.at φ) :=
    (finsum_eq_sum_of_support_subset _ fun φ hφ => by
      by_contra h; exact hφ (by dsimp only; rw [Pre.at_eq_zero h, form_zero_left])).symm
  have h2 : conj (preForm v u) = ∑ᶠ φ : States H, form φ.1 (u.at φ) (v.at φ) := by
    rw [preForm, map_sum, Finset.sum_congr rfl fun φ _ => conj_form φ.2 _ _]
    exact (finsum_eq_sum_of_support_subset _ fun φ hφ => by
      by_contra h; exact hφ (by dsimp only; rw [Pre.at_eq_zero h, form_zero_right])).symm
  rw [h1, h2]

theorem preForm_self_nonneg (u : Pre H) : 0 ≤ preForm u u :=
  Finset.sum_nonneg fun φ _ => form_self_nonneg φ.2 (u.at φ)

theorem preForm_add_right (u v w : Pre H) : preForm u (v + w) = preForm u v + preForm u w := by
  rw [preForm, preForm, preForm, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun φ _ => by rw [Pre.at_add, form_add_right]

theorem form_smul_right (r : ℂ) (u v : H →₀ ℂ) : form φ u (r • v) = r * form φ u v := by
  rw [form, form, Finsupp.mul_sum]
  exact Finset.sum_congr rfl fun x _ => by simp only [map_smul, smul_eq_mul]; ring

theorem preForm_smul_right (r : ℂ) (u v : Pre H) : preForm u (r • v) = r * preForm u v := by
  rw [preForm, preForm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun φ _ => by rw [Pre.at_smul, form_smul_right]

noncomputable instance preCore : PreInnerProductSpace.Core ℂ (Pre H) where
  inner := preForm
  conj_inner_symm := conj_preForm
  re_inner_nonneg u := (Complex.nonneg_iff.1 (preForm_self_nonneg u)).1
  add_left u v w := by
    show preForm (u + v) w = preForm u w + preForm v w
    rw [← conj_preForm, preForm_add_right, map_add, conj_preForm, conj_preForm]
  smul_left u v r := by
    show preForm (r • u) v = conj r * preForm u v
    rw [← conj_preForm, preForm_smul_right, map_mul, conj_preForm]

noncomputable instance : SeminormedAddCommGroup (Pre H) :=
  InnerProductSpace.Core.toSeminormedAddCommGroup (c := preCore)

noncomputable instance : InnerProductSpace ℂ (Pre H) :=
  { InnerProductSpace.Core.toNormedSpace (c := preCore), preCore with
    norm_sq_eq_re_inner := fun u => Real.sq_sqrt (preCore.re_inner_nonneg u) }

theorem inner_def (u v : Pre H) : inner ℂ u v = preForm u v := rfl

/-- **Left multiplication on `Pre H`.** -/
noncomputable def act (a : H) : Pre H →ₗ[ℂ] Pre H :=
  Finsupp.mapRange.linearMap (α := States H) (lmul a)

theorem at_act (a : H) (u : Pre H) (φ : States H) : (act a u).at φ = lmul a (u.at φ) := rfl

theorem supp_act (a : H) (u : Pre H) : (act a u).supp ⊆ u.supp :=
  Finsupp.support_mapRange (hf := map_zero (lmul a))

theorem inner_act (a : H) (u v : Pre H) : inner ℂ (act a u) v = inner ℂ u (act (star a) v) := by
  rw [inner_def, inner_def, preForm_eq_sum (supp_act a u), preForm]
  exact Finset.sum_congr rfl fun φ _ => by rw [at_act, at_act, form_lmul]

theorem act_mul (a b : H) (u : Pre H) : act (a * b) u = act a (act b u) := by
  refine Pre.ext' fun φ => ?_
  show Finsupp.mapDomain _ _ = Finsupp.mapDomain _ (Finsupp.mapDomain _ _)
  rw [← Finsupp.mapDomain_comp]
  congr 1
  exact funext fun x => mul_assoc a b x

theorem act_one (u : Pre H) : act 1 u = u := by
  refine Pre.ext' fun φ => ?_
  show Finsupp.mapDomain _ _ = _
  simp only [one_mul]
  exact Finsupp.mapDomain_id

theorem form_lmul_add (a b : H) (u v : H →₀ ℂ) :
    form φ u (lmul (a + b) v) = form φ u (lmul a v) + form φ u (lmul b v) := by
  rw [← form_add_right]
  refine Finset.sum_congr rfl fun x _ => ?_
  dsimp only
  congr 1
  rw [map_add]
  induction v using Finsupp.induction_linear with
  | zero => simp only [map_zero, add_zero]
  | add v w hv hw => simp only [map_add, hv, hw]; ring
  | single y c =>
    simp only [lmul_single, pair, Finsupp.linearCombination_single, smul_eq_mul]
    rw [add_mul, mul_add, map_add, mul_add]

theorem form_lmul_smul (q : ℚ) (a : H) (u v : H →₀ ℂ) :
    form φ u (lmul (q • a) v) = (q : ℂ) * form φ u (lmul a v) := by
  rw [form, form, Finsupp.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  have h1 : pair φ x (lmul (q • a) v) = (q : ℂ) * pair φ x (lmul a v) := by
    induction v using Finsupp.induction_linear with
    | zero => simp only [map_zero, mul_zero]
    | add v w hv hw => simp only [map_add, hv, hw]; ring
    | single y c =>
      simp only [lmul_single, pair, Finsupp.linearCombination_single, smul_eq_mul]
      rw [smul_mul_assoc, mul_smul_comm, map_smul, Rat.smul_def]; ring
  dsimp only
  rw [h1]; ring

theorem inner_act_add (a b : H) (u v : Pre H) :
    inner ℂ u (act (a + b) v) = inner ℂ u (act a v) + inner ℂ u (act b v) := by
  rw [inner_def, inner_def, inner_def, preForm, preForm, preForm, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun φ _ => form_lmul_add a b (u.at φ) (v.at φ)

theorem inner_act_smul (q : ℚ) (a : H) (u v : Pre H) :
    inner ℂ u (act (q • a) v) = (q : ℂ) * inner ℂ u (act a v) := by
  rw [inner_def, inner_def, preForm, preForm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun φ _ => form_lmul_smul q a (u.at φ) (v.at φ)

/-! ### Bounded elements -/

/-- `a` acts by a bounded operator. -/
def IsBdd (a : H) : Prop := ∃ C : ℝ, ∀ u : Pre H, ‖act a u‖ ≤ C * ‖u‖

theorem norm_eq_of_inner {u v : Pre H} (h : ∀ w, inner ℂ w u = inner ℂ w v) : ‖u - v‖ = 0 := by
  have h1 : inner ℂ (u - v) (u - v) = 0 := by rw [inner_sub_right, h, sub_self]
  have h2 := norm_sq_eq_re_inner (𝕜 := ℂ) (u - v)
  rw [h1, map_zero] at h2
  exact pow_eq_zero_iff two_ne_zero |>.1 h2

theorem IsBdd.one : IsBdd (1 : H) := ⟨1, fun u => by rw [act_one, one_mul]⟩

theorem IsBdd.mul {a b : H} (ha : IsBdd a) (hb : IsBdd b) : IsBdd (a * b) := by
  obtain ⟨C, hC⟩ := ha
  obtain ⟨D, hD⟩ := hb
  refine ⟨|C| * D, fun u => ?_⟩
  rw [act_mul]
  calc ‖act a (act b u)‖ ≤ C * ‖act b u‖ := hC _
    _ ≤ |C| * ‖act b u‖ := mul_le_mul_of_nonneg_right (le_abs_self C) (norm_nonneg _)
    _ ≤ |C| * (D * ‖u‖) := mul_le_mul_of_nonneg_left (hD _) (abs_nonneg _)
    _ = |C| * D * ‖u‖ := by ring

theorem IsBdd.add {a b : H} (ha : IsBdd a) (hb : IsBdd b) : IsBdd (a + b) := by
  obtain ⟨C, hC⟩ := ha
  obtain ⟨D, hD⟩ := hb
  refine ⟨C + D, fun u => ?_⟩
  have h := norm_eq_of_inner (u := act (a + b) u) (v := act a u + act b u) fun w => by
    rw [inner_act_add, inner_add_right]
  calc ‖act (a + b) u‖ ≤ ‖act (a + b) u - (act a u + act b u)‖ + ‖act a u + act b u‖ := by
        simpa using norm_add_le (act (a + b) u - (act a u + act b u)) (act a u + act b u)
    _ ≤ 0 + (‖act a u‖ + ‖act b u‖) := add_le_add h.le (norm_add_le _ _)
    _ ≤ (C + D) * ‖u‖ := by rw [zero_add, add_mul]; exact add_le_add (hC u) (hD u)

theorem IsBdd.smul (q : ℚ) {a : H} (ha : IsBdd a) : IsBdd (q • a) := by
  obtain ⟨C, hC⟩ := ha
  refine ⟨|(q : ℝ)| * C, fun u => ?_⟩
  have h := norm_eq_of_inner (u := act (q • a) u) (v := (q : ℂ) • act a u) fun w => by
    rw [inner_act_smul, inner_smul_right]
  calc ‖act (q • a) u‖ ≤ ‖act (q • a) u - (q : ℂ) • act a u‖ + ‖(q : ℂ) • act a u‖ := by
        simpa using norm_add_le (act (q • a) u - (q : ℂ) • act a u) ((q : ℂ) • act a u)
    _ = |(q : ℝ)| * ‖act a u‖ := by
        rw [h, zero_add, norm_smul, ← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]
    _ ≤ |(q : ℝ)| * C * ‖u‖ := by
        rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (hC u) (abs_nonneg _)

theorem norm_act_isometry {s : H} (hs : star s * s = 1) (u : Pre H) : ‖act s u‖ = ‖u‖ := by
  have h1 : inner ℂ (act s u) (act s u) = inner ℂ u u := by
    rw [inner_act, ← act_mul, hs, act_one]
  have h2 := norm_sq_eq_re_inner (𝕜 := ℂ) (act s u)
  rw [h1, ← norm_sq_eq_re_inner] at h2
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h2

/-- An isometry is bounded. -/
theorem IsBdd.isometry {s : H} (hs : star s * s = 1) : IsBdd s :=
  ⟨1, fun u => by rw [norm_act_isometry hs, one_mul]⟩

/-- The adjoint of a bounded element is bounded. -/
theorem IsBdd.star {a : H} (ha : IsBdd a) : IsBdd (star a) := by
  obtain ⟨C, hC⟩ := ha
  refine ⟨C, fun u => ?_⟩
  rcases (norm_nonneg (act (Star.star a) u)).eq_or_lt with h | h
  · rw [← h]
    rcases (norm_nonneg u).eq_or_lt with h' | h'
    · rw [← h', mul_zero]
    · exact (norm_nonneg _).trans (hC u)
  · have h1 : ‖act (Star.star a) u‖ ^ 2 ≤ ‖u‖ * (C * ‖act (Star.star a) u‖) := by
      rw [norm_sq_eq_re_inner (𝕜 := ℂ), inner_act, star_star]
      exact (re_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left (hC _) (norm_nonneg _))
    refine le_of_mul_le_mul_right ?_ h
    calc _ = ‖act (Star.star a) u‖ ^ 2 := (sq _).symm
      _ ≤ _ := h1
      _ = _ := by ring

/-! ### The representation on the Hilbert space -/

open UniformSpace (Completion)

variable (H) in
/-- The Hilbert space of all states: the completion of `Pre H`. -/
abbrev Hil : Type _ := Completion (Pre H)

/-- The bounded operator of a bounded element. -/
noncomputable def rep₀ (a : H) (ha : IsBdd a) : Hil H →L[ℂ] Hil H :=
  (Completion.toComplL.comp ((act a).mkContinuousOfExistsBound ha)).extend
    (Completion.toComplL (𝕜 := ℂ) (E := Pre H)) Completion.denseRange_coe
    (Completion.isUniformInducing_coe _)

theorem rep₀_coe (a : H) (ha : IsBdd a) (u : Pre H) : rep₀ a ha (u : Hil H) = (act a u : Pre H) :=
  ContinuousLinearMap.extend_eq _ _ Completion.denseRange_coe (Completion.isUniformInducing_coe _) u

/-- Two bounded operators agree if they agree on `Pre H` up to the form. -/
theorem ext_hil {S T : Hil H →L[ℂ] Hil H}
    (h : ∀ u v : Pre H, inner ℂ (u : Hil H) (S (v : Hil H)) = inner ℂ (u : Hil H) (T (v : Hil H))) :
    S = T := by
  refine ContinuousLinearMap.ext fun x => ext_inner_left ℂ fun y => ?_
  refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) fun v u => h u v

end Enveloping

section

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H]
open Enveloping
open UniformSpace (Completion)

/-- **The representation of `H` on the Hilbert space of all states**, when every element is bounded. -/
noncomputable def Enveloping.rep (hb : ∀ a : H, IsBdd a) : H →+* (Hil H →L[ℂ] Hil H) where
  toFun a := rep₀ a (hb a)
  map_one' := ext_hil fun u v => by rw [rep₀_coe, act_one]; rfl
  map_mul' a b := ext_hil fun u v => by
    rw [rep₀_coe, act_mul, ContinuousLinearMap.mul_apply, rep₀_coe, rep₀_coe]
  map_zero' := ext_hil fun u v => by
    have h := inner_act_smul 0 (0 : H) u v
    rw [zero_smul, Rat.cast_zero, zero_mul] at h
    rw [rep₀_coe, UniformSpace.Completion.inner_coe, h, ContinuousLinearMap.zero_apply, inner_zero_right]
  map_add' a b := ext_hil fun u v => by
    rw [rep₀_coe, UniformSpace.Completion.inner_coe, inner_act_add, ContinuousLinearMap.add_apply, inner_add_right,
      rep₀_coe, rep₀_coe, UniformSpace.Completion.inner_coe, UniformSpace.Completion.inner_coe]

namespace Enveloping

variable (hb : ∀ a : H, IsBdd a)

theorem rep_coe (a : H) (u : Pre H) : rep hb a (u : Hil H) = (act a u : Pre H) := rep₀_coe a (hb a) u

theorem rep_star (a : H) : rep hb (star a) = star (rep hb a) := ext_hil fun u v => by
  rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right, rep_coe, rep_coe,
    UniformSpace.Completion.inner_coe, UniformSpace.Completion.inner_coe, inner_act]

/-- The cyclic vector of a state. -/
noncomputable def cyc (φ : States H) : Pre H := Finsupp.single φ (Finsupp.single 1 1)

/-- **Every state is a vector state.** -/
theorem inner_cyc (φ : States H) (a : H) :
    inner ℂ (cyc φ : Hil H) (rep hb a (cyc φ : Hil H)) = φ.1 a := by
  rw [rep_coe, UniformSpace.Completion.inner_coe, inner_def]
  have h1 : (cyc φ).at φ = Finsupp.single 1 1 := Finsupp.single_eq_same
  have h2 : (cyc φ).supp ⊆ {φ} := Finsupp.support_single_subset
  rw [preForm_eq_sum h2, Finset.sum_singleton, at_act, h1,
    lmul_single, form, Finsupp.sum_single_index (by rw [map_zero, zero_mul]), pair,
    Finsupp.linearCombination_single]
  simp

end Enveloping

end

end BostConnes
