import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Ring.Periodic

/-!
# Periodic functions on the integers, and their states

The group algebra of `ℚ/ℤ` over `ℂ` is the algebra `Per` of periodic functions `ℤ → ℂ`, the element
`e(γ)` being `x ↦ exp(2πi γ x)`. (A periodic function is a locally constant function on the
profinite integers.) A state on it is a normalised positive functional (`IsState`). For the
Bost–Connes system the endomorphism `μ_n · μ_n*` becomes `shift n`: move the argument to the
multiples of `n` and extend by zero. A state scales with exponent `β` if `F (shift n h) = n^(-β) F h`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ComplexOrder

/-- The periodic functions `ℤ → ℂ`. -/
def Per : Subalgebra ℂ (ℤ → ℂ) where
  carrier := {h | ∃ N : ℕ, 0 < N ∧ Function.Periodic h (N : ℤ)}
  mul_mem' := by
    rintro f g ⟨N, hN, hf⟩ ⟨M, hM, hg⟩
    refine ⟨N * M, Nat.mul_pos hN hM, fun x => ?_⟩
    have h1 : f (x + (M : ℤ) * N) = f x := hf.int_mul M x
    have h2 : g (x + (N : ℤ) * M) = g x := hg.int_mul N x
    simp only [Pi.mul_apply, Nat.cast_mul]
    rw [mul_comm (N : ℤ), h1, mul_comm (M : ℤ), h2]
  add_mem' := by
    rintro f g ⟨N, hN, hf⟩ ⟨M, hM, hg⟩
    refine ⟨N * M, Nat.mul_pos hN hM, fun x => ?_⟩
    have h1 : f (x + (M : ℤ) * N) = f x := hf.int_mul M x
    have h2 : g (x + (N : ℤ) * M) = g x := hg.int_mul N x
    simp only [Pi.add_apply, Nat.cast_mul]
    rw [mul_comm (N : ℤ), h1, mul_comm (M : ℤ), h2]
  algebraMap_mem' c := ⟨1, one_pos, fun _ => rfl⟩

namespace Per

instance : CoeFun Per fun _ => ℤ → ℂ := ⟨Subtype.val⟩

@[ext] theorem ext' {h k : Per} (H : ∀ x, h x = k x) : h = k := Subtype.ext (funext H)

@[simp] theorem add_apply (h k : Per) (x : ℤ) : (h + k) x = h x + k x := rfl
@[simp] theorem sub_apply (h k : Per) (x : ℤ) : (h - k) x = h x - k x := rfl
@[simp] theorem neg_apply (h : Per) (x : ℤ) : (-h) x = -h x := rfl
@[simp] theorem mul_apply (h k : Per) (x : ℤ) : (h * k) x = h x * k x := rfl
@[simp] theorem smul_apply (c : ℂ) (h : Per) (x : ℤ) : (c • h) x = c * h x := rfl
@[simp] theorem one_apply (x : ℤ) : (1 : Per) x = 1 := rfl
@[simp] theorem zero_apply (x : ℤ) : (0 : Per) x = 0 := rfl

/-- Evaluation at an integer. -/
def ev (x : ℤ) : Per →ₐ[ℂ] ℂ := (Pi.evalAlgHom ℂ (fun _ : ℤ => ℂ) x).comp Per.val

@[simp] theorem ev_apply (x : ℤ) (h : Per) : ev x h = h x := rfl

@[simp] theorem sum_apply {ι : Type*} (s : Finset ι) (f : ι → Per) (x : ℤ) :
    (∑ i ∈ s, f i) x = ∑ i ∈ s, f i x := map_sum (ev x) f s

@[simp] theorem prod_apply {ι : Type*} (s : Finset ι) (f : ι → Per) (x : ℤ) :
    (∏ i ∈ s, f i) x = ∏ i ∈ s, f i x := map_prod (ev x) f s

/-- A function of a periodic function. -/
def comp (g : ℂ → ℂ) (h : Per) : Per :=
  ⟨fun x => g (h x), by obtain ⟨N, hN, H⟩ := h.2; exact ⟨N, hN, fun x => congrArg g (H x)⟩⟩

@[simp] theorem comp_apply (g : ℂ → ℂ) (h : Per) (x : ℤ) : comp g h x = g (h x) := rfl

/-- A function of the residue modulo `N`. -/
def ofResidue (N : ℕ) (hN : 0 < N) (g : ZMod N → ℂ) : Per :=
  ⟨fun x => g x, N, hN, fun x => by simp⟩

@[simp] theorem ofResidue_apply (N : ℕ) (hN : 0 < N) (g : ZMod N → ℂ) (x : ℤ) :
    ofResidue N hN g x = g x := rfl

/-- Every periodic function is a function of a residue. -/
theorem exists_eq_ofResidue (h : Per) : ∃ (N : ℕ) (hN : 0 < N) (g : ZMod N → ℂ),
    h = ofResidue N hN g := by
  obtain ⟨N, hN, H⟩ := h.2
  haveI : NeZero N := ⟨hN.ne'⟩
  refine ⟨N, hN, fun z => h (z.val : ℤ), ext' fun x => ?_⟩
  rw [ofResidue_apply, ZMod.val_intCast, Int.emod_def, mul_comm]
  exact (H.sub_int_mul_eq (x / N)).symm

/-- A periodic function is bounded. -/
theorem exists_bound (h : Per) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x, ‖h x‖ ≤ C := by
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue h
  haveI : NeZero N := ⟨hN.ne'⟩
  exact ⟨∑ z, ‖g z‖, Finset.sum_nonneg fun _ _ => norm_nonneg _, fun x =>
    Finset.single_le_sum (f := fun z => ‖g z‖) (fun _ _ => norm_nonneg _) (Finset.mem_univ _)⟩

/-- `shift n h` is `h (x / n)` on the multiples of `n` and `0` elsewhere: `μ_n h μ_n*`. -/
noncomputable def shift (n : ℕ) (hn : 0 < n) : Per →ₗ[ℂ] Per where
  toFun h := ⟨fun x => if (n : ℤ) ∣ x then h (x / n) else 0, by
    obtain ⟨N, hN, H⟩ := h.2
    refine ⟨n * N, Nat.mul_pos hn hN, fun x => ?_⟩
    have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn.ne'
    have : (n : ℤ) ∣ x + (n * N : ℕ) ↔ (n : ℤ) ∣ x := by
      rw [Nat.cast_mul]; exact (dvd_add_left (dvd_mul_right _ _))
    simp only [this]
    split_ifs with hx
    · obtain ⟨y, rfl⟩ := hx
      rw [Nat.cast_mul, ← mul_add, Int.mul_ediv_cancel_left _ hn', Int.mul_ediv_cancel_left _ hn', H]
    · rfl⟩
  map_add' h k := ext' fun x => by
    show (if (n : ℤ) ∣ x then (h + k) (x / n) else 0) =
      (if (n : ℤ) ∣ x then h (x / n) else 0) + (if (n : ℤ) ∣ x then k (x / n) else 0)
    split_ifs <;> simp
  map_smul' c h := ext' fun x => by
    show (if (n : ℤ) ∣ x then (c • h) (x / n) else 0) =
      c * (if (n : ℤ) ∣ x then h (x / n) else 0)
    split_ifs <;> simp

theorem shift_apply {n : ℕ} (hn : 0 < n) (h : Per) (x : ℤ) :
    shift n hn h x = if (n : ℤ) ∣ x then h (x / n) else 0 := rfl

theorem shift_mul_apply {n : ℕ} (hn : 0 < n) (h : Per) (y : ℤ) : shift n hn h (n * y) = h y := by
  rw [shift_apply, if_pos (dvd_mul_right _ _),
    Int.mul_ediv_cancel_left _ (by exact_mod_cast hn.ne')]

theorem shift_of_not_dvd {n : ℕ} (hn : 0 < n) (h : Per) {x : ℤ} (hx : ¬ (n : ℤ) ∣ x) :
    shift n hn h x = 0 := if_neg hx

/-- `h (n x)`: this is `μ_n* h μ_n`. -/
def dil (n : ℕ) : Per →ₐ[ℂ] Per where
  toFun h := ⟨fun x => h (n * x), by
    obtain ⟨N, hN, H⟩ := h.2
    refine ⟨N, hN, fun x => ?_⟩
    have := H.int_mul n (n * x)
    simpa only [mul_add] using this⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

@[simp] theorem dil_apply (n : ℕ) (h : Per) (x : ℤ) : dil n h x = h (n * x) := rfl

/-- The indicator of the multiples of `n`. -/
noncomputable def ind (n : ℕ) (hn : 0 < n) : Per := shift n hn 1

theorem ind_apply {n : ℕ} (hn : 0 < n) (x : ℤ) : ind n hn x = if (n : ℤ) ∣ x then 1 else 0 := rfl

/-- `1_{n | x} h(x) = 1_{n | x} k(x / n)`, `k(y) = h(n y)`. -/
theorem ind_mul {n : ℕ} (hn : 0 < n) (h : Per) : ind n hn * h = shift n hn (dil n h) := by
  ext x
  rw [mul_apply, ind_apply]
  by_cases hx : (n : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hx
    rw [shift_mul_apply, if_pos (dvd_mul_right _ _), one_mul, dil_apply]
  · rw [shift_of_not_dvd hn _ hx, if_neg hx, zero_mul]

end Per

/-! ## States -/

/-- A state: a normalised linear functional, nonnegative on nonnegative functions. -/
structure IsState (F : Per →ₗ[ℂ] ℂ) : Prop where
  one : F 1 = 1
  nonneg : ∀ h : Per, (∀ x, 0 ≤ h x) → 0 ≤ F h

/-- The scaling condition with exponent `β`: `F (μ_n h μ_n*) = n^(-β) F h`. -/
def Scales (β : ℝ) (F : Per →ₗ[ℂ] ℂ) : Prop :=
  ∀ (n : ℕ) (hn : 0 < n) (h : Per), F (Per.shift n hn h) = ((n : ℝ) ^ (-β) : ℝ) * F h

section Positive

variable {F : Per →ₗ[ℂ] ℂ} (hF : ∀ h : Per, (∀ x, 0 ≤ h x) → 0 ≤ F h)
include hF

/-- A positive functional is real on real functions. -/
theorem im_eq_zero_of_real {h : Per} (hh : ∀ x, (h x).im = 0) : (F h).im = 0 := by
  obtain ⟨C, _, hC⟩ := Per.exists_bound h
  have h1 : 0 ≤ F ((C : ℂ) • 1) := hF _ fun x => by
    have := (norm_nonneg _).trans (hC x)
    simpa using this
  have h2 : 0 ≤ F ((C : ℂ) • 1 + h) := hF _ fun x => by
    rw [Complex.nonneg_iff]
    have := (abs_le.1 ((Complex.abs_re_le_norm _).trans (hC x))).1
    simp only [Per.add_apply, Per.smul_apply, Per.one_apply, mul_one, Complex.add_re,
      Complex.ofReal_re, Complex.add_im, Complex.ofReal_im, hh x]
    exact ⟨by linarith, by simp⟩
  rw [map_add] at h2
  have e1 := (Complex.nonneg_iff.1 h1).2
  have e2 := (Complex.nonneg_iff.1 h2).2
  rw [Complex.add_im, ← e1, zero_add] at e2
  exact e2.symm

/-- **A positive functional is monotone in absolute value.** -/
theorem norm_le_of_le {h k : Per} (hk : ∀ x, ((‖h x‖ : ℝ) : ℂ) ≤ k x) : ‖F h‖ ≤ (F k).re := by
  obtain ⟨u, hu, hu'⟩ : ∃ u : ℂ, ‖u‖ = 1 ∧ u * F h = ‖F h‖ := by
    rcases eq_or_ne (F h) 0 with h0 | h0
    · exact ⟨1, norm_one, by simp [h0]⟩
    · have hn : (‖F h‖ : ℂ) ≠ 0 := by simpa using h0
      refine ⟨(starRingEnd ℂ) (F h) / ‖F h‖, by simp [h0], ?_⟩
      rw [div_mul_eq_mul_div, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
      push_cast
      field_simp
  set r : Per := Per.comp (fun z => ((z.re : ℝ) : ℂ)) (u • h) with hr
  set i : Per := Per.comp (fun z => ((z.im : ℝ) : ℂ)) (u • h) with hi
  have hd : u • h = r + Complex.I • i := by
    ext x
    simp only [hr, hi, Per.add_apply, Per.smul_apply, Per.comp_apply]
    rw [mul_comm Complex.I]
    exact (Complex.re_add_im _).symm
  have hrF := im_eq_zero_of_real hF (h := r) fun x => by simp [hr]
  have hiF := im_eq_zero_of_real hF (h := i) fun x => by simp [hi]
  have e : (‖F h‖ : ℂ) = F r + Complex.I * F i := by
    rw [← hu', ← smul_eq_mul, ← map_smul, hd, map_add, map_smul, smul_eq_mul]
  have e' := congrArg Complex.re e
  rw [Complex.ofReal_re, Complex.add_re, Complex.I_mul_re, hiF, neg_zero, add_zero] at e'
  have h3 : 0 ≤ F (k - r) := hF _ fun x => by
    have h4 := hk x
    rw [Complex.le_def] at h4
    have h5 : (u * h x).re ≤ ‖h x‖ := (Complex.re_le_norm _).trans (by rw [norm_mul, hu, one_mul])
    rw [Complex.nonneg_iff]
    simp only [hr, Per.sub_apply, Per.comp_apply, Per.smul_apply, Complex.sub_re, Complex.ofReal_re,
      Complex.sub_im, Complex.ofReal_im, sub_zero]
    exact ⟨by linarith [h4.1, Complex.ofReal_re ‖h x‖], by simpa using h4.2⟩
  have h6 := (Complex.nonneg_iff.1 h3).1
  rw [map_sub, Complex.sub_re] at h6
  linarith

end Positive

/-- A state is bounded by the maximum. -/
theorem IsState.norm_le {F : Per →ₗ[ℂ] ℂ} (hF : IsState F) {h : Per} {C : ℝ}
    (hC : ∀ x, ‖h x‖ ≤ C) : ‖F h‖ ≤ C := by
  have := norm_le_of_le hF.nonneg (h := h) (k := (C : ℂ) • 1) fun x => by
    simpa using hC x
  rwa [map_smul, hF.one, smul_eq_mul, mul_one, Complex.ofReal_re] at this

end BostConnes
