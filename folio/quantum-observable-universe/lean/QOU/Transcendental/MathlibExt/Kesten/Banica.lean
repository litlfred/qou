import QOU.Transcendental.MathlibExt.Kesten.CompactQuantumGroup
import QOU.Transcendental.MathlibExt.Kesten.HalfLine
import Mathlib.Algebra.Star.Subalgebra

/-!
# Banica's theorem: coamenability and the norm of the fusion graph

Let `u` be a unitary corepresentation of dimension `n` of a compact quantum group, with
self-adjoint character and with coefficients that generate the algebra. Its fusion graph has the
irreducible corepresentations as vertices and the multiplicity of `b` in `u ⊗ a` as the entry
`N_{ab}`; the dimensions are a positive eigenvector for the eigenvalue `n`.

* `CompactQuantumGroup.Coamenable`: the counit is bounded by the norm of left multiplication on
  the `L²` space of the Haar state, so it extends to the reduced C*-algebra;
* `CompactQuantumGroup.banica`: the norm of the fusion graph on `ℓ²` equals `n` exactly when the
  quantum group is coamenable;
* `CompactQuantumGroup.coamenable_of_halfLine`: if `n = 2` and the fusion graph is the half-line,
  the quantum group is coamenable. This is the case of `SU_q(2)`.

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1, Corollary 6.2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset TensorProduct Coalgebra

namespace MathlibExt.CompactQuantumGroup

open WeightedGraph

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable (G : CompactQuantumGroup.{u, v, w} A)

/-! ## The `L²` norm of the Haar state -/

/-- `⟨x, y⟩ = Re h(x* y)`. -/
def re (x y : A) : ℝ := (G.haar (star x * y)).re

/-- `‖x‖² = h(x* x)`. -/
def nsq (x : A) : ℝ := G.re x x

theorem nsq_nonneg (x : A) : 0 ≤ G.nsq x := by
  by_cases h : x = 0
  · simp [nsq, re, h]
  · exact (G.haar_pos x h).le

theorem re_comm (x y : A) : G.re x y = G.re y x := by
  rw [re, re, ← Complex.conj_re, ← Complex.star_def, ← G.haar_star, star_mul, star_star]

theorem re_add_left (x y z : A) : G.re (x + y) z = G.re x z + G.re y z := by
  simp [re, add_mul]

theorem re_add_right (x y z : A) : G.re x (y + z) = G.re x y + G.re x z := by
  simp [re, mul_add]

theorem re_neg_right (x y : A) : G.re x (-y) = -G.re x y := by simp [re]

theorem re_neg_left (x y : A) : G.re (-x) y = -G.re x y := by simp [re]

theorem re_sum_right {ι : Type*} (s : Finset ι) (x : A) (y : ι → A) :
    G.re x (∑ i ∈ s, y i) = ∑ i ∈ s, G.re x (y i) := by simp [re, mul_sum]

theorem re_rsmul_left (t : ℝ) (x y : A) : G.re ((t : ℂ) • x) y = t * G.re x y := by
  simp [re, star_smul]

theorem re_rsmul_right (t : ℝ) (x y : A) : G.re x ((t : ℂ) • y) = t * G.re x y := by
  simp [re]

theorem re_mul_left (a x y : A) : G.re (a * x) y = G.re x (star a * y) := by
  simp [re, mul_assoc]

theorem nsq_add (x y : A) : G.nsq (x + y) = G.nsq x + G.nsq y + 2 * G.re x y := by
  simp only [nsq, re_add_left, re_add_right, G.re_comm y x]; ring

theorem nsq_sub (x y : A) : G.nsq (x - y) = G.nsq x + G.nsq y - 2 * G.re x y := by
  rw [sub_eq_add_neg, nsq_add, re_neg_right, nsq, nsq, nsq, re_neg_right, re_neg_left]; ring

theorem nsq_smul (c : ℂ) (x : A) : G.nsq (c • x) = ‖c‖ ^ 2 * G.nsq x := by
  have : G.haar (star (c • x) * (c • x)) = ((‖c‖ ^ 2 : ℝ) : ℂ) * G.haar (star x * x) := by
    rw [star_smul, smul_mul_smul_comm, map_smul, smul_eq_mul, Complex.star_def,
      ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq]
  rw [nsq, re, this, Complex.re_ofReal_mul]; rfl

theorem nsq_add_le (x y : A) : G.nsq (x + y) ≤ 2 * G.nsq x + 2 * G.nsq y := by
  have h := G.nsq_nonneg (x - y)
  rw [nsq_sub] at h
  rw [nsq_add]; linarith

theorem re_sq_le (x y : A) : G.re x y ^ 2 ≤ G.nsq x * G.nsq y := by
  rcases (G.nsq_nonneg y).eq_or_lt with h | h
  · have hy : y = 0 := by
      by_contra h'
      exact (G.haar_pos y h').ne h
    simp [hy, re, nsq]
  · have h1 := G.nsq_nonneg (((G.nsq y : ℝ) : ℂ) • x - ((G.re x y : ℝ) : ℂ) • y)
    rw [nsq_sub, nsq_smul, nsq_smul, re_rsmul_left, re_rsmul_right, Complex.norm_real,
      Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs] at h1
    have h2 : 0 ≤ G.nsq y * (G.nsq x * G.nsq y - G.re x y ^ 2) := by nlinarith
    exact sub_nonneg.1 (nonneg_of_mul_nonneg_right h2 h)

/-- The counit is bounded by the norm of left multiplication on `L²(h)`. -/
def Coamenable : Prop :=
  ∀ (a : A) (C : ℝ), (∀ b, G.nsq (a * b) ≤ C * G.nsq b) → ‖counit (R := ℂ) a‖ ^ 2 ≤ C

/-! ## Almost invariant vectors -/

variable {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep A ι)

theorem sum_nsq_mat (j : ι) (x : A) : ∑ i, G.nsq (u.mat i j * x) = G.nsq x := by
  simp only [nsq, G.re_mul_left]
  rw [← re_sum_right]
  simp only [← mul_assoc, ← sum_mul, u.star_mul_mat, if_true, one_mul]

theorem sum_nsq_star (i : ι) (x : A) : ∑ j, G.nsq (star (u.mat i j) * x) = G.nsq x := by
  simp only [nsq, G.re_mul_left, star_star]
  rw [← re_sum_right]
  simp only [← mul_assoc, ← sum_mul, u.mat_mul_star, if_true, one_mul]

/-- How far a vector is from being invariant. -/
theorem defect (x : A) : ∑ j, ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0) =
    2 * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) := by
  have h : ∀ i j, G.nsq (u.mat i j * x - if i = j then x else 0) = G.nsq (u.mat i j * x) +
      (if i = j then G.nsq x else 0) - 2 * if i = j then G.re x (u.mat i j * x) else 0 := by
    intro i j
    rw [nsq_sub]
    split_ifs
    · rw [G.re_comm x]
    · simp [nsq, re]
  simp only [h, sum_sub_distrib, sum_add_distrib, G.sum_nsq_mat, ← mul_sum, sum_ite_eq', mem_univ,
    if_true, sum_const, card_univ, nsmul_eq_mul]
  rw [Corep.character, sum_mul, re_sum_right]; ring

theorem defect_star (x : A) : ∑ i, ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) =
    2 * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) := by
  have h : ∀ i j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) =
      G.nsq (star (u.mat i j) * x) +
      (if i = j then G.nsq x else 0) - 2 * if i = j then G.re x (u.mat i j * x) else 0 := by
    intro i j
    rw [nsq_sub]
    split_ifs
    · rw [G.re_mul_left, star_star]
    · simp [nsq, re]
  simp only [h, sum_sub_distrib, sum_add_distrib, G.sum_nsq_star, ← mul_sum, sum_ite_eq, mem_univ,
    if_true, sum_const, card_univ, nsmul_eq_mul]
  rw [Corep.character, sum_mul, re_sum_right]; ring

/-- `a` is bounded, and it moves almost invariant vectors by almost its counit. -/
def Tame (a : A) : Prop :=
  (∃ C, 0 ≤ C ∧ ∀ x, G.nsq (a * x) ≤ C * G.nsq x) ∧ ∀ η > 0, ∃ δ > 0, ∀ x,
    Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x →
      G.nsq (a * x - counit (R := ℂ) a • x) ≤ η * G.nsq x

variable {u} in
theorem Tame.add {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a + b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨2 * C + 2 * C', by positivity, fun x => ?_⟩, fun η hη => ?_⟩
  · rw [add_mul]
    refine (G.nsq_add_le _ _).trans ?_
    linarith [hC x, hC' x]
  · obtain ⟨δ, hδ, h1⟩ := ha (η / 4) (by positivity)
    obtain ⟨δ', hδ', h2⟩ := hb (η / 4) (by positivity)
    refine ⟨min δ δ', lt_min hδ hδ', fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h0))
    have e2 := h2 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h0))
    have e : (a + b) * x - counit (R := ℂ) (a + b) • x =
        (a * x - counit (R := ℂ) a • x) + (b * x - counit (R := ℂ) b • x) := by
      rw [map_add, add_smul, add_mul]; abel
    rw [e]
    refine (G.nsq_add_le _ _).trans ?_
    linarith

variable {u} in
theorem Tame.mul {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a * b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨C * C', by positivity, fun x => ?_⟩, fun η hη => ?_⟩
  · rw [mul_assoc, mul_assoc]
    exact (hC _).trans (mul_le_mul_of_nonneg_left (hC' x) hC0)
  · set t := ‖counit (R := ℂ) b‖ ^ 2
    have ht : 0 ≤ t := sq_nonneg _
    obtain ⟨δ, hδ, h1⟩ := ha (η / (4 * (t + 1))) (by positivity)
    obtain ⟨δ', hδ', h2⟩ := hb (η / (4 * (C + 1))) (by positivity)
    refine ⟨min δ δ', lt_min hδ hδ', fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h0))
    have e2 := h2 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h0))
    have e : a * b * x - counit (R := ℂ) (a * b) • x =
        a * (b * x - counit (R := ℂ) b • x) +
          counit (R := ℂ) b • (a * x - counit (R := ℂ) a • x) := by
      rw [Bialgebra.counit_mul, mul_sub, smul_sub, mul_smul_comm, mul_assoc, smul_smul,
        mul_comm (counit (R := ℂ) b)]
      abel
    rw [e]
    refine (G.nsq_add_le _ _).trans ?_
    rw [nsq_smul]
    have f1 : C * (η / (4 * (C + 1)) * G.nsq x) ≤ η / 4 * G.nsq x := by
      rw [← mul_assoc]
      refine mul_le_mul_of_nonneg_right ?_ h0
      rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    have f2 : t * (η / (4 * (t + 1)) * G.nsq x) ≤ η / 4 * G.nsq x := by
      rw [← mul_assoc]
      refine mul_le_mul_of_nonneg_right ?_ h0
      rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    have g1 := (hC _).trans (mul_le_mul_of_nonneg_left e2 hC0)
    have g2 := mul_le_mul_of_nonneg_left e1 ht
    linarith

theorem Tame.algebraMap (c : ℂ) : G.Tame u (algebraMap ℂ A c) := by
  refine ⟨⟨‖c‖ ^ 2, by positivity, fun x => ?_⟩, fun η hη => ⟨1, one_pos, fun x _ => ?_⟩⟩
  · rw [← Algebra.smul_def, nsq_smul]
  · rw [Bialgebra.counit_algebraMap, ← Algebra.smul_def, sub_self]
    have h0 := G.nsq_nonneg x
    simp only [nsq, re, mul_zero, map_zero, Complex.zero_re]
    exact mul_nonneg hη.le h0

theorem Tame.mat (i j : ι) : G.Tame u (u.mat i j) := by
  haveI := G.nontrivial
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η hη => ⟨η / 2, by positivity, fun x hx => ?_⟩⟩
  · rw [one_mul, ← G.sum_nsq_mat u j x]
    exact single_le_sum (f := fun i => G.nsq (u.mat i j * x)) (fun _ _ => G.nsq_nonneg _)
      (mem_univ i)
  · have h1 : G.nsq (u.mat i j * x - if i = j then x else 0) ≤
        ∑ j, ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0) :=
      (single_le_sum (f := fun i => G.nsq (u.mat i j * x - if i = j then x else 0))
        (fun _ _ => G.nsq_nonneg _) (mem_univ i)).trans
        (single_le_sum (f := fun j => ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0))
          (fun _ _ => sum_nonneg fun _ _ => G.nsq_nonneg _) (mem_univ j))
    rw [defect] at h1
    rw [u.counit_mat, ite_smul, one_smul, zero_smul]
    linarith

theorem counit_star_mat [Nontrivial A] (i j : ι) :
    counit (R := ℂ) (star (u.mat i j)) = if i = j then 1 else 0 := by
  have := congrArg (counit (R := ℂ)) (u.star_mul_mat j i)
  rw [map_sum] at this
  simp only [Bialgebra.counit_mul, u.counit_mat, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ,
    if_true] at this
  rw [this]
  by_cases hij : i = j
  · simp [hij]
  · simp [hij, Ne.symm hij]

theorem Tame.star_mat (i j : ι) : G.Tame u (star (u.mat i j)) := by
  haveI := G.nontrivial
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η hη => ⟨η / 2, by positivity, fun x hx => ?_⟩⟩
  · rw [one_mul, ← G.sum_nsq_star u i x]
    exact single_le_sum (f := fun j => G.nsq (star (u.mat i j) * x)) (fun _ _ => G.nsq_nonneg _)
      (mem_univ j)
  · have h1 : G.nsq (star (u.mat i j) * x - if i = j then x else 0) ≤
        ∑ i, ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) :=
      (single_le_sum (f := fun j => G.nsq (star (u.mat i j) * x - if i = j then x else 0))
        (fun _ _ => G.nsq_nonneg _) (mem_univ j)).trans
        (single_le_sum (f := fun i => ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0))
          (fun _ _ => sum_nonneg fun _ _ => G.nsq_nonneg _) (mem_univ i))
    rw [defect_star] at h1
    rw [counit_star_mat, ite_smul, one_smul, zero_smul]
    linarith

/-- The coefficients of `u` generate the algebra. -/
def Generates : Prop := StarAlgebra.adjoin ℂ {x | ∃ i j, x = u.mat i j} = ⊤

variable {u} in
theorem tame (hu : Generates u) (a : A) : G.Tame u a := by
  have ha : a ∈ StarAlgebra.adjoin ℂ {x | ∃ i j, x = u.mat i j} := by
    rw [hu]; exact StarSubalgebra.mem_top
  change a ∈ Algebra.adjoin ℂ _ at ha
  induction ha using Algebra.adjoin_induction with
  | mem x hx =>
    rcases hx with ⟨i, j, rfl⟩ | hx
    · exact Tame.mat G u i j
    · obtain ⟨i, j, h⟩ := hx
      rw [← star_star x, h]; exact Tame.star_mat G u i j
  | algebraMap c => exact Tame.algebraMap G u c
  | add x y _ _ hx hy => exact hx.add G hy
  | mul x y _ _ hx hy => exact hx.mul G hy

/-- Almost invariant vectors make the quantum group coamenable. -/
theorem coamenable_of_vectors (hu : Generates u)
    (h : ∀ δ > 0, ∃ x : A, x ≠ 0 ∧
      Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x) : G.Coamenable := by
  intro a C hC
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hC0 : 0 ≤ C := by
    have h1 := (G.nsq_nonneg _).trans (hC 1)
    have h2 : 0 < G.nsq (1 : A) := by
      haveI := G.nontrivial
      exact G.haar_pos 1 one_ne_zero
    exact nonneg_of_mul_nonneg_left h1 h2
  -- `s` is the weight in `‖x + y‖² ≤ (1 + s) ‖x‖² + (1 + s⁻¹) ‖y‖²`
  set s := ε / (2 * (C + 1))
  have hs : 0 < s := by positivity
  obtain ⟨δ, hδ, h1⟩ := (G.tame hu a).2 (ε / (2 * (1 + s⁻¹))) (by positivity)
  obtain ⟨x, hx, h2⟩ := h δ hδ
  have hpos : 0 < G.nsq x := G.haar_pos x hx
  have h3 := h1 x h2
  set y := a * x
  set z := counit (R := ℂ) a • x
  have h4 : G.nsq z ≤ (1 + s) * G.nsq y + (1 + s⁻¹) * G.nsq (y - z) := by
    have h5 := G.nsq_nonneg (((s : ℝ) : ℂ) • y + (y - z))
    rw [nsq_add, nsq_smul, re_rsmul_left, Complex.norm_real, Real.norm_eq_abs, sq_abs] at h5
    have h6 : G.re y (y - z) = G.nsq y - G.re y z := by
      rw [sub_eq_add_neg, re_add_right, re_neg_right]; rfl
    have h7 := G.nsq_sub y z
    have h8 : 0 ≤ s⁻¹ * (s ^ 2 * G.nsq y + G.nsq (y - z) + 2 * (s * G.re y (y - z))) :=
      mul_nonneg (inv_nonneg.2 hs.le) h5
    have h9 : s⁻¹ * (s ^ 2 * G.nsq y + G.nsq (y - z) + 2 * (s * G.re y (y - z))) =
        s * G.nsq y + s⁻¹ * G.nsq (y - z) + 2 * G.re y (y - z) := by
      have : s⁻¹ * s = 1 := inv_mul_cancel₀ hs.ne'
      linear_combination (s * G.nsq y + 2 * G.re y (y - z)) * this
    rw [h9, h6] at h8
    linarith
  rw [nsq_smul] at h4
  have h10 := hC x
  have h11 : (1 + s⁻¹) * (ε / (2 * (1 + s⁻¹)) * G.nsq x) = ε / 2 * G.nsq x := by
    have : (1 + s⁻¹) ≠ 0 := by positivity
    rw [← mul_assoc]; congr 1
    rw [mul_div_assoc', div_eq_div_iff (by positivity) (by norm_num)]; ring
  have h12 : s * C ≤ ε / 2 := by
    rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have h13 := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 1 + s⁻¹)
  have h14 := mul_le_mul_of_nonneg_left h10 (by positivity : 0 ≤ 1 + s)
  refine le_of_mul_le_mul_right ?_ hpos
  nlinarith [mul_le_mul_of_nonneg_right h12 hpos.le]

/-! ## The fusion graph -/

theorem haar_comb (x y : G.Irr →₀ ℝ) :
    G.haar (star (G.comb x) * G.comb y) = ((ip x y : ℝ) : ℂ) := by
  rw [comb_apply, comb_apply, Finsupp.sum, star_sum, Finsupp.sum, sum_mul, map_sum, ip,
    Finsupp.sum, Complex.ofReal_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [mul_sum, map_sum]
  simp only [star_smul, smul_mul_smul_comm, map_smul, G.haar_character, smul_eq_mul, mul_ite,
    mul_one, mul_zero, Complex.star_def, Complex.conj_ofReal, sum_ite_eq, Finsupp.mem_support_iff]
  split_ifs with h
  · push_cast; rfl
  · simp [not_not.1 h]

theorem re_comb (x y : G.Irr →₀ ℝ) : G.re (G.comb x) (G.comb y) = ip x y := by
  rw [re, haar_comb, Complex.ofReal_re]

theorem mult_eq {κ : Type w} [Fintype κ] [DecidableEq κ] (v : Corep A κ) (a : G.Irr) :
    G.mult v a = G.re (G.chi a) v.character := by
  have h : G.chi a = G.comb (Finsupp.single a 1) := by simp [comb_single]
  rw [h, character_eq, re_comb, ip, Finsupp.sum_single_index (zero_mul _), one_mul]
  rfl

theorem counit_chi (a : G.Irr) : counit (R := ℂ) (G.chi a) = (Fintype.card (G.J a) : ℂ) := by
  haveI := G.nontrivial
  exact (G.irr a).counit_character

variable {u} in
/-- **The fusion graph** of a corepresentation with self-adjoint character: `N_{ab}` is the
multiplicity of `b` in `u ⊗ a`, and the dimensions are an eigenvector for the dimension of `u`. -/
noncomputable def fusionGraph (hχ : star u.character = u.character) : WeightedGraph G.Irr ℝ where
  N a := G.multF (u.tensor (G.irr a).toCorep)
  d a := Fintype.card (G.J a)
  D := Fintype.card ι
  nonneg a b := G.mult_nonneg _ _
  symm a b := by
    change G.mult _ b = G.mult _ a
    rw [mult_eq, mult_eq, Corep.character_tensor, Corep.character_tensor, re_comm, re_mul_left, hχ]
    rfl
  d_pos a := by exact_mod_cast Fintype.card_pos
  eigen a := by
    haveI := G.nontrivial
    have h := congrArg (counit (R := ℂ)) (G.character_eq (u.tensor (G.irr a).toCorep))
    rw [Corep.character_tensor, Bialgebra.counit_mul, u.counit_character,
      (G.irr a).counit_character, comb_apply, Finsupp.sum, map_sum] at h
    simp only [map_smul, counit_chi, smul_eq_mul] at h
    exact_mod_cast h.symm

variable {u} in
/-- The operator of the fusion graph is multiplication by the character of `u`. -/
theorem comb_op (hχ : star u.character = u.character) (x : G.Irr →₀ ℝ) :
    G.comb ((G.fusionGraph hχ).op x) = u.character * G.comb x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, map_add, mul_add, hx, hy]
  | single a t =>
    rw [comb_single, op, Finsupp.linearCombination_single]
    have h : ∀ (t : ℝ) (y : G.Irr →₀ ℝ), G.comb (t • y) = (t : ℂ) • G.comb y := fun t y => by
      rw [comb_apply, Finsupp.sum_smul_index' fun _ => by simp, comb_apply, Finsupp.smul_sum]
      exact Finsupp.sum_congr fun b _ => by rw [smul_eq_mul, Complex.ofReal_mul, mul_smul]
    rw [h, mul_smul_comm]
    congr 1
    change G.comb (G.multF _) = _
    rw [← character_eq, Corep.character_tensor]; rfl

theorem chi_triv : G.chi G.triv = 1 := by
  obtain ⟨i⟩ := G.nonemptyJ G.triv
  have h := (G.irr G.triv).star_mul_mat i i
  simp only [G.triv_mat, star_one, one_mul, if_true] at h
  rw [chi, Corep.character]
  simpa only [G.triv_mat] using h

variable {u} in
/-- If the norm of the fusion graph is the dimension, the quantum group is coamenable. -/
theorem coamenable_of_norm (𝕜 : Type*) [RCLike 𝕜] (hu : Generates u)
    (hχ : star u.character = u.character)
    (h : ‖(G.fusionGraph hχ).l2op 𝕜‖ = Fintype.card ι) : G.Coamenable := by
  refine G.coamenable_of_vectors u hu fun δ hδ => ?_
  haveI : Nonempty G.Irr := ⟨G.triv⟩
  by_contra hn
  simp only [not_exists, not_and, not_le] at hn
  set r := max ((Fintype.card ι : ℝ) - δ) 0
  have hform : ∀ x, ip x ((G.fusionGraph hχ).op x) ≤ ((Fintype.card ι : ℝ) - δ) * ip x x := by
    intro x
    rcases eq_or_ne x 0 with rfl | hx
    · simp [ip]
    · have hx' : G.comb x ≠ 0 := fun h0 => by
        have := G.re_comb x x
        rw [h0] at this
        exact (ip_self_pos hx).ne (by simpa [re] using this)
      have := hn _ hx'
      rw [← comb_op G hχ, re_comb, nsq, re_comb] at this
      linarith
  have h1 := ((G.fusionGraph hχ).norm_le_iff (𝕜 := 𝕜) (le_max_right _ _ : 0 ≤ r)).2
    ((G.fusionGraph hχ).form_le_of_le (le_max_left _ _) hform)
  rw [h] at h1
  rcases le_max_iff.1 h1 with h2 | h2
  · linarith
  · -- dimension zero: the defect vanishes on every vector
    haveI : IsEmpty ι := Fintype.card_eq_zero_iff.1 (by
      have : (Fintype.card ι : ℝ) = 0 := le_antisymm h2 (Nat.cast_nonneg _)
      exact_mod_cast this)
    haveI := G.nontrivial
    have := hn 1 one_ne_zero
    simp only [Corep.character, univ_eq_empty, sum_empty, zero_mul, re, mul_zero, map_zero,
      Complex.zero_re, sub_zero, Fintype.card_eq_zero, Nat.cast_zero] at this
    exact absurd this (not_lt.2 (mul_nonneg hδ.le (G.nsq_nonneg 1)))

/-! ## From coamenability to the norm -/

variable {u} in
/-- Multiplication by the character of `u` on all of `L²` is bounded by the norm of the fusion
graph. The moments of the character grow no faster than the powers of that norm. -/
theorem nsq_character_mul_le (hχ : star u.character = u.character) {r : ℝ} (hr : 0 < r)
    (h : ∀ x, ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x) (b : A) :
    G.nsq (u.character * b) ≤ r ^ 2 * G.nsq b := by
  set χ := u.character
  let t : ℕ → ℝ := fun m => G.nsq (χ ^ m * b)
  have ht0 : ∀ m, 0 ≤ t m := fun m => G.nsq_nonneg _
  have hstar : ∀ m, star (χ ^ m) = χ ^ m := fun m => by rw [star_pow, hχ]
  have hconv : ∀ m, t (m + 1) ^ 2 ≤ t m * t (m + 2) := by
    intro m
    have e : t (m + 1) = G.re (χ ^ m * b) (χ ^ (m + 2) * b) := by
      simp only [t, nsq, re_mul_left, hstar, ← mul_assoc, ← pow_add]
      congr 3; ring
    rw [e]; exact G.re_sq_le _ _
  -- the moments are at most `M r^(2m)`
  let e0 : G.Irr →₀ ℝ := Finsupp.single G.triv 1
  let k : ℕ → G.Irr →₀ ℝ := fun m => ((G.fusionGraph hχ).op ^ m) e0
  have hk : ∀ m, ip (k m) (k m) ≤ (r ^ 2) ^ m := by
    intro m
    induction m with
    | zero => simp [k, e0, ip, Finsupp.sum_single_index]
    | succ m ih =>
      have : k (m + 1) = (G.fusionGraph hχ).op (k m) := by
        simp only [k, pow_succ']; rfl
      rw [this, pow_succ']
      have h1 := (G.fusionGraph hχ).normSq_op_le zero_le_one hr (by simpa using h) (k m)
      rw [one_pow, one_mul] at h1
      exact h1.trans
        (mul_le_mul_of_nonneg_left ih (sq_nonneg r))
  have hpow : ∀ m, χ ^ m = G.comb (k m) := by
    intro m
    induction m with
    | zero => rw [pow_zero]; simp [k, e0, comb_single, G.chi_triv]
    | succ m ih =>
      have : k (m + 1) = (G.fusionGraph hχ).op (k m) := by
        simp only [k, pow_succ']; rfl
      rw [this, comb_op, ← ih, pow_succ']
  let β : G.Irr → ℝ := fun a => G.re b (G.chi a * b)
  have hβ : (Function.support β).Finite := by
    refine (G.finite_haar b b).subset fun a ha => ?_
    by_contra hn
    simp only [Set.mem_setOf_eq, not_exists, not_not, mul_assoc] at hn
    refine ha ?_
    simp only [β, re, chi, Corep.character, sum_mul, mul_sum, map_sum, hn, sum_const_zero,
      Complex.zero_re]
  set M := ∑ a ∈ hβ.toFinset, |β a|
  have hmom : ∀ m, t m ≤ (r ^ 2) ^ m * M := by
    intro m
    have e1 : t m = ∑ a ∈ (k (2 * m)).support, k (2 * m) a * β a := by
      have : t m = G.re b (G.comb (k (2 * m)) * b) := by
        rw [← hpow]
        simp only [t, nsq, re_mul_left, hstar, ← mul_assoc, ← pow_add]
        congr 3; ring
      rw [this, comb_apply, Finsupp.sum, sum_mul, re_sum_right]
      exact sum_congr rfl fun a _ => by rw [smul_mul_assoc, re_rsmul_right]
    have e2 : ∀ a, |k (2 * m) a| ≤ (r ^ 2) ^ m := by
      intro a
      refine abs_le_of_sq_le_sq ?_ (by positivity)
      calc k (2 * m) a ^ 2 ≤ ip (k (2 * m)) (k (2 * m)) := by
            rw [ip_eq _ (subset_union_left (s₂ := {a})), sq]
            exact single_le_sum (f := fun a => k (2 * m) a * k (2 * m) a)
              (fun _ _ => mul_self_nonneg _) (mem_union_right _ (mem_singleton_self a))
        _ ≤ _ := (hk _).trans (le_of_eq (by ring))
    rw [e1, mul_sum]
    calc _ ≤ ∑ a ∈ (k (2 * m)).support ∪ hβ.toFinset, (r ^ 2) ^ m * |β a| := by
          refine (sum_le_sum fun a _ => ?_).trans (sum_le_sum_of_subset_of_nonneg
            subset_union_left fun a _ _ => by positivity)
          refine (le_abs_self _).trans ?_
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_right (e2 a) (abs_nonneg _)
      _ = _ := (sum_subset subset_union_right fun a _ ha => by
          have : β a = 0 := by simpa using ha
          rw [this, abs_zero, mul_zero]).symm
  have e0' : t 0 = G.nsq b := by simp [t]
  have e1' : t 1 = G.nsq (χ * b) := by simp [t]
  rw [← e0', ← e1']
  by_contra hlt
  rw [not_le] at hlt
  have hr2 : 0 < r ^ 2 := by positivity
  have h0 : 0 < t 0 := by
    refine (ht0 0).lt_of_ne fun h' => ?_
    have := hconv 0
    have h1 : t 1 = 0 := by
      have : t 1 ^ 2 ≤ 0 := by simpa [← h'] using hconv 0
      exact pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm this (sq_nonneg _))
    rw [h1, ← h', mul_zero] at hlt
    exact lt_irrefl _ hlt
  set ρ := t 1 / t 0
  have hρ : r ^ 2 < ρ := (lt_div_iff₀ h0).2 hlt
  have hρ0 : 0 < ρ := hr2.trans hρ
  have hgrow : ∀ m, 0 < t m ∧ ρ * t m ≤ t (m + 1) := by
    intro m
    induction m with
    | zero => exact ⟨h0, (div_mul_cancel₀ _ h0.ne').le⟩
    | succ m ih =>
      have h1 : 0 < t (m + 1) := (mul_pos hρ0 ih.1).trans_le ih.2
      refine ⟨h1, ?_⟩
      have h2 := hconv m
      refine le_of_mul_le_mul_left ?_ ih.1
      nlinarith [mul_le_mul_of_nonneg_right ih.2 h1.le]
  have hlow : ∀ m, ρ ^ m * t 0 ≤ t m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      calc ρ ^ (m + 1) * t 0 = ρ * (ρ ^ m * t 0) := by ring
        _ ≤ ρ * t m := mul_le_mul_of_nonneg_left ih hρ0.le
        _ ≤ _ := (hgrow m).2
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (M / t 0) ((one_lt_div hr2).2 hρ)
  rw [div_lt_iff₀ h0, div_pow, div_mul_eq_mul_div, lt_div_iff₀ (by positivity)] at hm
  have := (hlow m).trans (hmom m)
  linarith

variable {u} in
/-- If the quantum group is coamenable, the norm of the fusion graph is the dimension. -/
theorem norm_of_coamenable (𝕜 : Type*) [RCLike 𝕜] (hχ : star u.character = u.character)
    (h : G.Coamenable) : ‖(G.fusionGraph hχ).l2op 𝕜‖ = Fintype.card ι := by
  haveI : Nonempty G.Irr := ⟨G.triv⟩
  haveI := G.nontrivial
  refine le_antisymm (G.fusionGraph hχ).norm_le_D (le_of_forall_pos_le_add fun ε hε => ?_)
  have hr : 0 < ‖(G.fusionGraph hχ).l2op 𝕜‖ + ε := by positivity
  have h1 := h u.character _ (G.nsq_character_mul_le hχ hr
    (((G.fusionGraph hχ).norm_le_iff (𝕜 := 𝕜) hr.le).1 (by linarith)))
  rw [u.counit_character, Complex.norm_natCast] at h1
  exact le_of_sq_le_sq h1 hr.le

variable {u} in
/-- **Banica's theorem.** Let `u` be a unitary corepresentation of a compact quantum group whose
coefficients generate the algebra and whose character is self-adjoint. The quantum group is
coamenable exactly when the norm of the fusion graph of `u` is the dimension of `u`. -/
theorem banica (𝕜 : Type*) [RCLike 𝕜] (hu : Generates u) (hχ : star u.character = u.character) :
    G.Coamenable ↔ ‖(G.fusionGraph hχ).l2op 𝕜‖ = Fintype.card ι :=
  ⟨G.norm_of_coamenable 𝕜 hχ, G.coamenable_of_norm 𝕜 hu hχ⟩

variable {u} in
/-- The same with sets of small boundary in the fusion graph. -/
theorem coamenable_iff_amenable (hu : Generates u) (hχ : star u.character = u.character) :
    G.Coamenable ↔ (G.fusionGraph hχ).Amenable := by
  haveI : Nonempty G.Irr := ⟨G.triv⟩
  exact (G.banica ℝ hu hχ).trans (G.fusionGraph hχ).norm_eq_iff

variable {u} in
/-- If `u` has dimension `2` and its fusion graph is the half-line, as for the fundamental
corepresentation of `SU_q(2)`, the quantum group is coamenable. -/
theorem coamenable_of_halfLine (hu : Generates u) (hχ : star u.character = u.character)
    (hcard : Fintype.card ι = 2) (e : G.Irr ≃ ℕ)
    (he : ∀ a b, (G.fusionGraph hχ).N a b = if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) :
    G.Coamenable :=
  (G.coamenable_iff_amenable hu hχ).2
    (amenable_of_halfLine _ e he (by change (Fintype.card ι : ℝ) = 2; rw [hcard]; norm_num))

end MathlibExt.CompactQuantumGroup
