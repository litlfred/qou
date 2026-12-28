import MathlibExt.CoordinateProjection
import MathlibExt.StateOnWords
import Mathlib.LinearAlgebra.Dual.Lemmas

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# An invariant functional is positive

`A` is a complex `*`-algebra and `W` a finite unitary array with entries in `A`, thought of as a
unitary representation of a quantum group. A linear functional `h` with `h 1 = 1` is assumed
invariant on the products `(W i j)* W k l`, on both sides. The entries of `W` are also unitary for
the other order of the indices, up to positive weights `ρ`:
`∑ⱼ ρⱼ (W i j)* W k j = ρᵢ δ i k`.

* `nonneg`: `h (a* a) ≥ 0` for `a = ∑ cᵢ ωⱼ W i j`.

Neither a norm nor a comultiplication on `A` is used.

Why it holds. For an array `Y` let `E Y` have entries `∑ Y i k h((W i j)* W k l)`. By invariance
`E Y` commutes with `W`. Take `Y i k = c̄ᵢ cₖ`, which is positive, and let `Z = E Y`. Let `t` be an
eigenvalue of `Z` and `p` the projection onto its eigenspace. Then `p` commutes with `W`, so
`p Z p = E (p Y p)`. The weighted trace with weights `ρ` is unchanged by `E`, hence
`t tr(ρ p) = tr(ρ p Y p) ≥ 0`, and `t ≥ 0`. So `Z` is positive, and `h (a* a)` is a value of the
quadratic form of `Z`.
-/

namespace InvariantFunctional

open Finset

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- The hypotheses on `h` and `W`. -/
structure Data (h : A →ₗ[ℂ] ℂ) (W : I → I → A) (ρ : I → ℝ) : Prop where
  one : h 1 = 1
  uv : ∀ i j, ∑ k, W i k * star (W j k) = if i = j then 1 else 0
  pos : ∀ i, 0 < ρ i
  weight : ∀ i k, ∑ j, (ρ j : ℂ) • (star (W i j) * W k j) = if i = k then (ρ i : ℂ) • 1 else 0
  left : ∀ i k j l, ∑ m, ∑ n, h (star (W i m) * W k n) • (star (W m j) * W n l) =
    h (star (W i j) * W k l) • 1
  right : ∀ i k j l, ∑ m, ∑ n, h (star (W m j) * W n l) • (star (W i m) * W k n) =
    h (star (W i j) * W k l) • 1

variable {h : A →ₗ[ℂ] ℂ} {W : I → I → A} {ρ : I → ℝ}

namespace Data

/-- By uniqueness of the invariant functional, `h` takes adjoints to conjugates. -/
theorem star_mul_eq (d : Data h W ρ) (i k j l : I) :
    star (h (star (W i j) * W k l)) = h (star (W k l) * W i j) := by
  have e1 := congrArg star (congrArg h (congrArg star (d.right k i l j)))
  have e2 := congrArg h (congrArg star (d.left i k j l))
  simp only [star_sum, star_smul, star_mul, star_star, map_sum, map_smul, smul_eq_mul, star_one,
    d.one, mul_one] at e1 e2
  rw [← e1, ← e2, sum_comm]

/-- The combination `∑ cᵢ W i j`. -/
def row (W : I → I → A) (c : I → ℂ) (j : I) : A := ∑ i, c i • W i j

/-- The array `Z j l = h ((∑ cᵢ W i j)* (∑ cₖ W k l))`. -/
def form (h : A →ₗ[ℂ] ℂ) (W : I → I → A) (c : I → ℂ) (j l : I) : ℂ :=
  h (star (row W c j) * row W c l)

theorem form_eq (c : I → ℂ) (j l : I) :
    form h W c j l = ∑ i, ∑ k, star (c i) * c k * h (star (W i j) * W k l) := by
  simp only [form, row, star_sum, star_smul, sum_mul_sum, smul_mul_smul_comm, map_sum, map_smul,
    smul_eq_mul]

theorem form_star (d : Data h W ρ) (c : I → ℂ) (j l : I) :
    star (form h W c j l) = form h W c l j := by
  simp only [form_eq, star_sum, star_mul, star_star, d.star_mul_eq]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun k _ => by ring

/-- `Z` commutes with `W`. -/
theorem form_comm (d : Data h W ρ) (c : I → ℂ) (r l : I) :
    ∑ n, form h W c r n • W n l = ∑ j, form h W c j l • W r j := by
  have e : ∀ j, ∑ m, ∑ n, form h W c m n • (star (W m j) * W n l) = form h W c j l • 1 := by
    intro j
    simp only [form_eq, sum_smul]
    have e1 : ∀ i k, (star (c i) * c k) • ∑ m, ∑ n, h (star (W i m) * W k n) •
        (star (W m j) * W n l) = (star (c i) * c k * h (star (W i j) * W k l)) • (1 : A) :=
      fun i k => by rw [d.left, smul_smul]
    simp only [← e1, smul_sum, smul_smul]
    calc _ = ∑ m, ∑ i, ∑ n, ∑ k, (star (c i) * c k * h (star (W i m) * W k n)) •
          (star (W m j) * W n l) := sum_congr rfl fun m _ => sum_comm
      _ = ∑ i, ∑ m, ∑ n, ∑ k, (star (c i) * c k * h (star (W i m) * W k n)) •
          (star (W m j) * W n l) := sum_comm
      _ = ∑ i, ∑ m, ∑ k, ∑ n, (star (c i) * c k * h (star (W i m) * W k n)) •
          (star (W m j) * W n l) := sum_congr rfl fun i _ => sum_congr rfl fun m _ => sum_comm
      _ = _ := sum_congr rfl fun i _ => sum_comm
  calc _ = ∑ m, ∑ n, form h W c m n • ((∑ j, W r j * star (W m j)) * W n l) := by
        refine ((sum_eq_single r (fun m _ hm => ?_) (by simp)).trans ?_).symm
        · simp [d.uv, Ne.symm hm]
        · simp [d.uv]
    _ = ∑ j, W r j * ∑ m, ∑ n, form h W c m n • (star (W m j) * W n l) := by
        simp only [sum_mul, mul_sum, smul_sum, mul_smul_comm, mul_assoc]
        rw [sum_comm' (s := univ) (t := fun _ => univ) (t' := univ) (s' := fun _ => univ) (by simp)]
        exact (sum_congr rfl fun n _ => sum_comm).trans sum_comm |>.trans
          (sum_congr rfl fun j _ => sum_comm)
    _ = _ := by simp only [e, mul_smul_comm, mul_one]

/-- The weighted trace of `Z`. -/
theorem sum_form (d : Data h W ρ) (c : I → ℂ) :
    ∑ j, (ρ j : ℂ) * form h W c j j = ((∑ i, ρ i * Complex.normSq (c i) : ℝ) : ℂ) := by
  have e : ∀ i k, ∑ j, (ρ j : ℂ) * h (star (W i j) * W k j) = if i = k then (ρ i : ℂ) else 0 := by
    intro i k
    have := congrArg h (d.weight i k)
    simpa only [map_sum, map_smul, smul_eq_mul, apply_ite h, d.one, mul_one, map_zero] using this
  calc _ = ∑ i, ∑ k, star (c i) * c k * ∑ j, (ρ j : ℂ) * h (star (W i j) * W k j) := by
        simp only [form_eq, mul_sum]
        rw [sum_comm]
        refine sum_congr rfl fun i _ => ?_
        rw [sum_comm]
        exact sum_congr rfl fun k _ => sum_congr rfl fun j _ => by ring
    _ = _ := by
        rw [Complex.ofReal_sum]
        refine sum_congr rfl fun i _ => ?_
        simp only [e, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
        rw [Complex.ofReal_mul, ← Complex.mul_conj, Complex.star_def]
        ring

/-- **Positivity.** -/
theorem nonneg (d : Data h W ρ) (c ω : I → ℂ) :
    0 ≤ (h (star (∑ j, ω j • row W c j) * ∑ j, ω j • row W c j)).re ∧
      (h (star (∑ j, ω j • row W c j) * ∑ j, ω j • row W c j)).im = 0 := by
  have e : h (star (∑ j, ω j • row W c j) * ∑ j, ω j • row W c j) =
      ∑ i, ∑ j, star (ω i) * (form h W c i j * ω j) := by
    simp only [form, star_sum, star_smul, sum_mul_sum, smul_mul_smul_comm, map_sum, map_smul,
      smul_eq_mul]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  rw [e]
  refine CoordinateProjection.nonneg_of_eigen (d.form_star c) (fun t p hp hZp hc hne => ?_) ω
  -- `p` commutes with `W`
  have hpW : ∀ r l, ∑ n, p r n • W n l = ∑ j, p j l • W r j := by
    intro r l
    rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
    intro f
    have h1 := hc (fun i j => f (W i j)) (fun i j => by
      have := congrArg f (d.form_comm c i j)
      simp only [map_sum, map_smul, smul_eq_mul] at this
      rw [this]; exact sum_congr rfl fun k _ => mul_comm _ _) r l
    rw [map_sub, sub_eq_zero]
    simp only [map_sum, map_smul, smul_eq_mul]
    rw [h1]; exact sum_congr rfl fun k _ => mul_comm _ _
  let c' : I → ℂ := fun k => ∑ n, c n * p n k
  have hrow : ∀ l, row W c' l = ∑ j, p j l • row W c j := by
    intro l
    calc _ = ∑ n, c n • ∑ k, p n k • W k l := by
          simp only [row, c', sum_smul, smul_sum, smul_smul]; exact sum_comm
      _ = _ := by
          simp only [hpW, row, smul_sum, smul_smul]
          rw [sum_comm]
          exact sum_congr rfl fun j _ => sum_congr rfl fun n _ => by rw [mul_comm]
  have hform : ∀ j, form h W c' j j = t * ((∑ a, Complex.normSq (p a j) : ℝ) : ℂ) := by
    intro j
    calc _ = ∑ a, star (p a j) * ∑ b, form h W c a b * p b j := by
          simp only [form, hrow, star_sum, star_smul, sum_mul_sum, smul_mul_smul_comm, map_sum,
            map_smul, smul_eq_mul]
          refine sum_congr rfl fun a _ => ?_
          rw [mul_sum]
          exact sum_congr rfl fun b _ => by ring
      _ = _ := by
          rw [Complex.ofReal_sum, mul_sum]
          refine sum_congr rfl fun a _ => ?_
          rw [hZp, ← Complex.mul_conj, Complex.star_def]; ring
  have hsum := d.sum_form c'
  simp only [hform] at hsum
  have hreal : t * ∑ j, ρ j * ∑ a, Complex.normSq (p a j) =
      ∑ i, ρ i * Complex.normSq (c' i) := by
    have : ((t * ∑ j, ρ j * ∑ a, Complex.normSq (p a j) : ℝ) : ℂ) =
        ((∑ i, ρ i * Complex.normSq (c' i) : ℝ) : ℂ) := by
      rw [← hsum]
      push_cast
      rw [mul_sum]
      exact sum_congr rfl fun j _ => by ring
    exact_mod_cast this
  have h1 : 0 ≤ ∑ i, ρ i * Complex.normSq (c' i) :=
    sum_nonneg fun i _ => mul_nonneg (d.pos i).le (Complex.normSq_nonneg _)
  have h2 : 0 < ∑ j, ρ j * ∑ a, Complex.normSq (p a j) := by
    obtain ⟨a, j, haj⟩ := hne
    refine sum_pos' (fun j _ => mul_nonneg (d.pos j).le
      (sum_nonneg fun a _ => Complex.normSq_nonneg _)) ⟨j, mem_univ j, mul_pos (d.pos j) ?_⟩
    exact sum_pos' (fun a _ => Complex.normSq_nonneg _) ⟨a, mem_univ a, Complex.normSq_pos.2 haj⟩
  by_contra ht
  push_neg at ht
  have := mul_neg_of_neg_of_pos ht h2
  linarith

end Data

/-! ### Direct sums -/

section Block

variable {T : Type*} [Fintype T] [DecidableEq T] {J : T → Type*} [∀ t, Fintype (J t)]
  [∀ t, DecidableEq (J t)]

/-- The array with the blocks `W t` on the diagonal. -/
def block (W : ∀ t, J t → J t → A) (a b : Σ t, J t) : A :=
  if e : b.1 = a.1 then W a.1 a.2 (e ▸ b.2) else 0

theorem block_same (W : ∀ t, J t → J t → A) (t : T) (i j : J t) :
    block W ⟨t, i⟩ ⟨t, j⟩ = W t i j := by simp [block]

theorem block_ne (W : ∀ t, J t → J t → A) {a b : Σ t, J t} (e : b.1 ≠ a.1) : block W a b = 0 := by
  simp [block, e]

theorem sum_block {M : Type*} [AddCommMonoid M] (F : (Σ t, J t) → M) (t : T)
    (hF : ∀ b, b.1 ≠ t → F b = 0) : ∑ b, F b = ∑ j, F ⟨t, j⟩ := by
  rw [Fintype.sum_sigma]
  exact sum_eq_single t (fun t' _ ht => sum_eq_zero fun j _ => hF _ ht) (by simp)

/-- The hypotheses for a direct sum, from the hypotheses for the blocks. -/
theorem Data.block {W : ∀ t, J t → J t → A} {ρ : ∀ t, J t → ℝ} (h1 : h 1 = 1)
    (uv : ∀ t i j, ∑ k, W t i k * star (W t j k) = if i = j then 1 else 0)
    (pos : ∀ t i, 0 < ρ t i)
    (weight : ∀ t i k, ∑ j, (ρ t j : ℂ) • (star (W t i j) * W t k j) =
      if i = k then (ρ t i : ℂ) • 1 else 0)
    (left : ∀ t t' i j k l, ∑ m, ∑ n, h (star (W t i m) * W t' k n) •
      (star (W t m j) * W t' n l) = h (star (W t i j) * W t' k l) • 1)
    (right : ∀ t t' i j k l, ∑ m, ∑ n, h (star (W t m j) * W t' n l) •
      (star (W t i m) * W t' k n) = h (star (W t i j) * W t' k l) • 1) :
    Data h (InvariantFunctional.block W) (fun a : Σ t, J t => ρ a.1 a.2) where
  one := h1
  uv a b := by
    obtain ⟨t, i⟩ := a
    obtain ⟨t', j⟩ := b
    rw [sum_block _ t fun b hb => by rw [block_ne W hb, zero_mul]]
    by_cases e : t = t'
    · subst e
      simp only [block_same, uv, Sigma.mk.injEq, heq_eq_eq, true_and]
    · rw [if_neg fun e' => e (congrArg Sigma.fst e')]
      exact sum_eq_zero fun k _ => by
        rw [block_ne W (a := ⟨t', j⟩) (b := ⟨t, k⟩) e, star_zero, mul_zero]
  pos a := pos a.1 a.2
  weight a b := by
    obtain ⟨t, i⟩ := a
    obtain ⟨t', j⟩ := b
    rw [sum_block _ t fun b hb => by rw [block_ne W hb, star_zero, zero_mul, smul_zero]]
    by_cases e : t = t'
    · subst e
      simp only [block_same, weight, Sigma.mk.injEq, heq_eq_eq, true_and]
    · rw [if_neg fun e' => e (congrArg Sigma.fst e')]
      exact sum_eq_zero fun k _ => by
        rw [block_ne W (a := ⟨t', j⟩) (b := ⟨t, k⟩) e, mul_zero, smul_zero]
  left a c b d := by
    obtain ⟨t, i⟩ := a
    obtain ⟨t', k⟩ := c
    rw [sum_block _ t fun m hm => by
      simp [block_ne W (a := ⟨t, i⟩) (b := m) hm]]
    have e1 : ∀ m : J t, ∑ n, h (star (InvariantFunctional.block W ⟨t, i⟩ ⟨t, m⟩) *
        InvariantFunctional.block W ⟨t', k⟩ n) •
          (star (InvariantFunctional.block W ⟨t, m⟩ b) * InvariantFunctional.block W n d) =
        ∑ n : J t', h (star (W t i m) * W t' k n) •
          (star (InvariantFunctional.block W ⟨t, m⟩ b) *
            InvariantFunctional.block W ⟨t', n⟩ d) := fun m => by
      rw [sum_block _ t' fun n hn => by
        simp [block_ne W (a := ⟨t', k⟩) (b := n) hn]]
      simp only [block_same]
    simp only [e1]
    obtain ⟨s, j⟩ := b
    obtain ⟨s', l⟩ := d
    by_cases hs : s = t
    · subst hs
      by_cases hs' : s' = t'
      · subst hs'
        simp only [block_same, left]
      · simp [block_ne W (b := ⟨s', l⟩) (a := ⟨t', _⟩) hs']
    · simp [block_ne W (b := ⟨s, j⟩) (a := ⟨t, _⟩) hs]
  right a c b d := by
    obtain ⟨t, i⟩ := a
    obtain ⟨t', k⟩ := c
    rw [sum_block _ t fun m hm => by
      simp [block_ne W (a := ⟨t, i⟩) (b := m) hm]]
    have e1 : ∀ m : J t, ∑ n, h (star (InvariantFunctional.block W ⟨t, m⟩ b) *
        InvariantFunctional.block W n d) •
          (star (InvariantFunctional.block W ⟨t, i⟩ ⟨t, m⟩) *
            InvariantFunctional.block W ⟨t', k⟩ n) =
        ∑ n : J t', h (star (InvariantFunctional.block W ⟨t, m⟩ b) *
            InvariantFunctional.block W ⟨t', n⟩ d) •
          (star (W t i m) * W t' k n) := fun m => by
      rw [sum_block _ t' fun n hn => by
        simp [block_ne W (a := ⟨t', k⟩) (b := n) hn]]
      simp only [block_same]
    simp only [e1]
    obtain ⟨s, j⟩ := b
    obtain ⟨s', l⟩ := d
    by_cases hs : s = t
    · subst hs
      by_cases hs' : s' = t'
      · subst hs'
        simp only [block_same, right]
      · simp [block_ne W (b := ⟨s', l⟩) (a := ⟨t', _⟩) hs']
    · simp [block_ne W (b := ⟨s, j⟩) (a := ⟨t, _⟩) hs]

/-- **Positivity on combinations of entries of several arrays.** -/
theorem Data.nonneg_sum {W : ∀ t, J t → J t → A} {ρ : (Σ t, J t) → ℝ}
    (d : Data h (InvariantFunctional.block W) ρ) (c : T → ℂ) (i j : ∀ t, J t) :
    0 ≤ (h (star (∑ t, c t • W t (i t) (j t)) * ∑ t, c t • W t (i t) (j t))).re ∧
      (h (star (∑ t, c t • W t (i t) (j t)) * ∑ t, c t • W t (i t) (j t))).im = 0 := by
  have e : ∑ b : Σ t, J t, (if b.2 = j b.1 then (1 : ℂ) else 0) •
      Data.row (InvariantFunctional.block W) (fun a => if a.2 = i a.1 then c a.1 else 0) b =
      ∑ t, c t • W t (i t) (j t) := by
    rw [Fintype.sum_sigma]
    refine sum_congr rfl fun t _ => ?_
    rw [sum_eq_single (j t) (fun b _ hb => by simp [hb]) (by simp)]
    simp only [if_true, one_smul, Data.row]
    rw [sum_block _ t fun b hb => by rw [block_ne W (Ne.symm hb), smul_zero]]
    simp [block_same]
  have := d.nonneg (fun a => if a.2 = i a.1 then c a.1 else 0)
    (fun b => if b.2 = j b.1 then (1 : ℂ) else 0)
  rwa [e] at this

end Block

/-- An additive and homogeneous function as a linear map. -/
def lin (h : A → ℂ) (ha : ∀ a b, h (a + b) = h a + h b) (hs : ∀ (c : ℂ) a, h (c • a) = c * h a) :
    A →ₗ[ℂ] ℂ where
  toFun := h
  map_add' := ha
  map_smul' := hs

end InvariantFunctional
