/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesFields

/-!
# One-forms and spinors on the Podleś sphere: frames and connections

`R` is a commutative ring and `q` a unit of `R`. The functions on the standard Podleś sphere are the elements of weight
`0` of `O_q(SU(2))`. A one-form is a pair `(ω₊, ω₋)` of weights `(-2, 2)`, a spinor is a pair of weights `(1, -1)`, and a
tensor over the sphere algebra is written by the products of its coordinates (justified in `balanced_eq_product`). The
geometry is that of Mesland and Rennie; everything is proved here.

* `comm b = [D, b] = (q⁻¹ lower b, q raise b)`; `dirac_mul`: `D(b s) = [D, b] · s + b D(s)`.
* `frame`, `frame_expand`: three differentials `ωⱼ` and `ωⱼ†` with `ω = Σⱼ ωⱼ g(ωⱼ†, ω)` for every one-form.
* `nablaG`, `nablaG_eq`: the Grassmann connection of this frame is `(∇ω)ₐᵦ = cᵦ Xᵦ(ωₐ)`.
* `nablaS`, `nablaS_eq`: the connection on spinors, and `dirac_eq_nablaS`: `D = c ∘ ∇`.
* `hess`, `hess_eq`: the second covariant derivative of a spinor.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.QuantumGroup.PodlesForms

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule QOU.QuantumGroup.PodlesSpinorDirac
open QOU.QuantumGroup.PodlesFields

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The two fields: `X 0 = lower` changes the weight by `-2`, `X 1 = raise` by `2`. -/
noncomputable def X : Fin 2 → OqSU2 R q → OqSU2 R q := ![fun x => lower q x, fun x => raise q x]

/-- The factors `q⁻¹`, `q` of the two fields in a commutator with the Dirac operator. -/
def dc : Fin 2 → R := ![((q⁻¹ : Rˣ) : R), (q : R)]

noncomputable def comm (b : OqSU2 R q) : Fin 2 → OqSU2 R q := fun a => dc q a • X q a b

/-- Functions `αβ`, `αδ`, `γδ` on the sphere, whose differentials are the frame. -/
noncomputable def xs : Fin 3 → OqSU2 R q := ![α q * β q, α q * δ q, γ q * δ q]

noncomputable def ws (j : Fin 3) : Fin 2 → OqSU2 R q := comm q (xs q j)

noncomputable def wd : Fin 3 → Fin 2 → OqSU2 R q :=
  ![((q⁻¹ : Rˣ) : R) ^ 2 • comm q (γ q * δ q),
    (-(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)) • comm q (α q * δ q), comm q (α q * β q)]

section Frame

theorem n1 : α (R := R) q * β q = (q : R) • (β q * α q) := rel_ab q
theorem n2 : α (R := R) q * γ q = (q : R) • (γ q * α q) := rel_ag q
theorem n3 : δ (R := R) q * β q = ((q⁻¹ : Rˣ) : R) • (β q * δ q) := by
  rw [rel_bd, smul_smul, Units.inv_mul, one_smul]
theorem n4 : δ (R := R) q * γ q = ((q⁻¹ : Rˣ) : R) • (γ q * δ q) := by
  rw [rel_gd, smul_smul, Units.inv_mul, one_smul]
theorem n5 : γ (R := R) q * β q = β q * γ q := (rel_bg q).symm
theorem n6 : α (R := R) q * δ q = 1 + (q : R) • (β q * γ q) := by rw [← rel_det_left q]; abel
theorem n7 : δ (R := R) q * α q = 1 + ((q⁻¹ : Rˣ) : R) • (β q * γ q) := by rw [← rel_det_right q]; abel

theorem m1 (x : OqSU2 R q) : α q * (β q * x) = (q : R) • (β q * (α q * x)) := by
  rw [← mul_assoc, n1, smul_mul_assoc, mul_assoc]
theorem m2 (x : OqSU2 R q) : α q * (γ q * x) = (q : R) • (γ q * (α q * x)) := by
  rw [← mul_assoc, n2, smul_mul_assoc, mul_assoc]
theorem m3 (x : OqSU2 R q) : δ q * (β q * x) = ((q⁻¹ : Rˣ) : R) • (β q * (δ q * x)) := by
  rw [← mul_assoc, n3, smul_mul_assoc, mul_assoc]
theorem m4 (x : OqSU2 R q) : δ q * (γ q * x) = ((q⁻¹ : Rˣ) : R) • (γ q * (δ q * x)) := by
  rw [← mul_assoc, n4, smul_mul_assoc, mul_assoc]
theorem m5 (x : OqSU2 R q) : γ q * (β q * x) = β q * (γ q * x) := by
  rw [← mul_assoc, n5, mul_assoc]
theorem m6 (x : OqSU2 R q) : α q * (δ q * x) = x + (q : R) • (β q * (γ q * x)) := by
  rw [← mul_assoc, n6, add_mul, one_mul, smul_mul_assoc, mul_assoc]
theorem m7 (x : OqSU2 R q) : δ q * (α q * x) = x + ((q⁻¹ : Rˣ) : R) • (β q * (γ q * x)) := by
  rw [← mul_assoc, n7, add_mul, one_mul, smul_mul_assoc, mul_assoc]

/-- The weight-one product rules on the generators. -/
theorem lg : (∀ x, lower q (x * α (R := R) q) = ((q⁻¹ : Rˣ) : R) • (lower q x * α q) + x * β q) ∧
    (∀ x, lower q (x * β (R := R) q) = (q : R) • (lower q x * β q)) ∧
    (∀ x, lower q (x * γ (R := R) q) = ((q⁻¹ : Rˣ) : R) • (lower q x * γ q) + x * δ q) ∧
    (∀ x, lower q (x * δ (R := R) q) = (q : R) • (lower q x * δ q)) := by
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_, fun x => ?_⟩
  · rw [lower_mul q x (alpha_mem q), field_alpha]; simp
  · rw [lower_mul q x (beta_mem q), field_beta]; simp
  · rw [lower_mul q x (gamma_mem q), field_gamma]; simp
  · rw [lower_mul q x (delta_mem q), field_delta]; simp

theorem rg : (∀ x, raise q (x * α (R := R) q) = ((q⁻¹ : Rˣ) : R) • (raise q x * α q)) ∧
    (∀ x, raise q (x * β (R := R) q) = (q : R) • (raise q x * β q) + x * α q) ∧
    (∀ x, raise q (x * γ (R := R) q) = ((q⁻¹ : Rˣ) : R) • (raise q x * γ q)) ∧
    (∀ x, raise q (x * δ (R := R) q) = (q : R) • (raise q x * δ q) + x * γ q) := by
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_, fun x => ?_⟩
  · rw [raise_mul q x (alpha_mem q), field_alpha]; simp
  · rw [raise_mul q x (beta_mem q), field_beta]; simp
  · rw [raise_mul q x (gamma_mem q), field_gamma]; simp
  · rw [raise_mul q x (delta_mem q), field_delta]; simp

theorem lgen : lower q (α (R := R) q) = β q ∧ lower q (β (R := R) q) = 0 ∧ lower q (γ (R := R) q) = δ q ∧
    lower q (δ (R := R) q) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [field_alpha, field_beta, field_gamma, field_delta]

theorem rgen : raise q (α (R := R) q) = 0 ∧ raise q (β (R := R) q) = α q ∧ raise q (γ (R := R) q) = 0 ∧
    raise q (δ (R := R) q) = γ q := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [field_alpha, field_beta, field_gamma, field_delta]

theorem frame (a c : Fin 2) : ∑ j, ws q j a * wd q j c = (![![0, (q : R)], ![((q⁻¹ : Rˣ) : R), 0]] a c) • 1 := by
  obtain ⟨l1, l2, l3, l4⟩ := lg (R := R) q
  obtain ⟨r1, r2, r3, r4⟩ := rg (R := R) q
  obtain ⟨L1, L2, L3, L4⟩ := lgen (R := R) q
  obtain ⟨R1, R2, R3, R4⟩ := rgen (R := R) q
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  fin_cases a <;> fin_cases c <;>
  simp [Fin.sum_univ_three, ws, wd, xs, comm, X, dc, l1, l2, l3, l4, r1, r2, r3, r4, L1, L2, L3, L4,
    R1, R2, R3, R4] <;>
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc, m1, m2, m3, m4, m5, m6, m7, n1, n2, n3, n4, n5, n6,
    n7, mul_add, add_mul, smul_add, mul_one, one_mul, neg_smul, smul_neg, mul_neg, neg_mul] <;>
  match_scalars <;> grind

/-- The duals of the frame are of highest or lowest weight up to one step: `Σⱼ ωⱼ X(ωⱼ†) = 0`. -/
theorem frame_X (a b c : Fin 2) : ∑ j, ws q j a * X q b (wd q j c) = 0 := by
  obtain ⟨l1, l2, l3, l4⟩ := lg (R := R) q
  obtain ⟨r1, r2, r3, r4⟩ := rg (R := R) q
  obtain ⟨L1, L2, L3, L4⟩ := lgen (R := R) q
  obtain ⟨R1, R2, R3, R4⟩ := rgen (R := R) q
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
  simp [Fin.sum_univ_three, ws, wd, xs, comm, X, dc, l1, l2, l3, l4, r1, r2, r3, r4, L1, L2, L3, L4,
    R1, R2, R3, R4] <;>
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc, m1, m2, m3, m4, m5, m6, m7, n1, n2, n3, n4, n5, n6,
    n7, mul_add, add_mul, smul_add, mul_one, one_mul, neg_smul, smul_neg, mul_neg, neg_mul] <;>
  match_scalars <;> grind

end Frame

/-! ### Weights -/

/-- The weight of the component `a` of a one-form: `-2`, `2`. -/
def wF : Fin 2 → ℤ := ![-2, 2]

/-- The weight of a half-spinor: `-1`, `1`. -/
def wS : Fin 2 → ℤ := ![-1, 1]

theorem X_mem {n : ℤ} {x : OqSU2 R q} (hx : x ∈ F q n) (a : Fin 2) : X q a x ∈ F q (n + wF a) := by
  fin_cases a
  · exact mem_F_of_eq q (by simp [wF]; ring) (lower_shift q n hx)
  · exact raise_shift q n hx

theorem X_mul {n : ℤ} (a : Fin 2) (x : OqSU2 R q) {y : OqSU2 R q} (hy : y ∈ F q n) :
    X q a (x * y) = ((q⁻¹ ^ n : Rˣ) : R) • (X q a x * y) + x * X q a y := by
  fin_cases a
  exacts [lower_mul q x hy, raise_mul q x hy]

theorem X_add (a : Fin 2) (x y : OqSU2 R q) : X q a (x + y) = X q a x + X q a y := by
  fin_cases a
  exacts [map_add (lower q) x y, map_add (raise q) x y]

theorem X_smul (a : Fin 2) (r : R) (x : OqSU2 R q) : X q a (r • x) = r • X q a x := by
  fin_cases a
  exacts [map_smul (lower q) r x, map_smul (raise q) r x]

theorem X_sum {ι : Type*} (s : Finset ι) (a : Fin 2) (f : ι → OqSU2 R q) :
    X q a (∑ i ∈ s, f i) = ∑ i ∈ s, X q a (f i) := by
  fin_cases a
  exacts [map_sum (lower q) f s, map_sum (raise q) f s]

/-! ### One-forms, metric, and the connection on one-forms -/

/-- The bilinear form of the metric on one-forms, `g(ω, η) = q ω₊ η₋ + q⁻¹ ω₋ η₊`. -/
def met (ω η : Fin 2 → OqSU2 R q) : OqSU2 R q := (q : R) • (ω 0 * η 1) + ((q⁻¹ : Rˣ) : R) • (ω 1 * η 0)

/-- `ω` is a one-form: its components have weights `-2` and `2`. -/
def IsForm (ω : Fin 2 → OqSU2 R q) : Prop := ∀ a, ω a ∈ F q (wF a)

theorem comm_isForm {b : OqSU2 R q} (hb : b ∈ F q 0) : IsForm q (comm q b) := fun a =>
  F_smul q _ (mem_F_of_eq q (by ring) (X_mem q hb a))

theorem wd_isForm (j : Fin 3) : IsForm q (wd q j) := by
  have h1 := comm_isForm q (F_mul q (gamma_mem q) (delta_mem q) (by norm_num))
  have h2 := comm_isForm q (F_mul q (alpha_mem q) (delta_mem q) (by norm_num))
  have h3 := comm_isForm q (F_mul q (alpha_mem q) (beta_mem q) (by norm_num))
  fin_cases j
  · exact fun a => F_smul q _ (h1 a)
  · exact fun a => F_smul q _ (h2 a)
  · exact h3

/-- **The frame**: `ω = Σⱼ ωⱼ g(ωⱼ†, ω)` for every one-form. -/
theorem frame_expand (ω : Fin 2 → OqSU2 R q) (a : Fin 2) : ∑ j, ws q j a * met q (wd q j) ω = ω a := by
  have h0 := frame q a 0
  have h1 := frame q a 1
  have : ∑ j, ws q j a * met q (wd q j) ω
      = (q : R) • ((∑ j, ws q j a * wd q j 0) * ω 1) + ((q⁻¹ : Rˣ) : R) • ((∑ j, ws q j a * wd q j 1) * ω 0) := by
    simp only [met, mul_add, mul_smul_comm, sum_add_distrib, smul_sum, sum_mul, mul_assoc]
  rw [this, h0, h1]
  fin_cases a <;> simp [smul_smul]

/-- **The connection on one-forms**: `∇(ω) = Σⱼ ωⱼ ⊗ [D, g(ωⱼ†, ω)]`, the Grassmann connection of the frame. -/
noncomputable def nablaG (ω : Fin 2 → OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q :=
  fun a b => ∑ j, ws q j a * comm q (met q (wd q j) ω) b

theorem nablaG_eq {ω : Fin 2 → OqSU2 R q} (hω : IsForm q ω) (a b : Fin 2) :
    nablaG q ω a b = dc q b • X q b (ω a) := by
  have h0 := frame q a 0
  have h1 := frame q a 1
  have k0 := frame_X q a b 0
  have k1 := frame_X q a b 1
  have e0 : ω 0 ∈ F q (-2) := hω 0
  have e1 : ω 1 ∈ F q 2 := hω 1
  have : nablaG q ω a b
      = dc q b • ((q : R) • (((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • ((∑ j, ws q j a * X q b (wd q j 0)) * ω 1)
          + (∑ j, ws q j a * wd q j 0) * X q b (ω 1))
        + ((q⁻¹ : Rˣ) : R) • (((q⁻¹ ^ (-2 : ℤ) : Rˣ) : R) • ((∑ j, ws q j a * X q b (wd q j 1)) * ω 0)
          + (∑ j, ws q j a * wd q j 1) * X q b (ω 0))) := by
    simp only [nablaG, comm, met, X_add, X_smul, X_mul q b _ e1, X_mul q b _ e0, mul_smul_comm, mul_add, smul_add,
      sum_add_distrib, smul_sum, sum_mul, mul_assoc]
  rw [this, h0, h1, k0, k1]
  fin_cases a <;> simp [smul_smul]

/-! ### Spinors and their connection -/

/-- The frame of the half-spinors: `β, δ` in weight `-1` and `α, γ` in weight `1`. -/
noncomputable def fr : Fin 2 → Fin 2 → OqSU2 R q := ![![β q, δ q], ![α q, γ q]]

/-- Its dual frame. -/
noncomputable def fd : Fin 2 → Fin 2 → OqSU2 R q :=
  ![![(-(q : R)) • γ q, α q], ![δ q, (-((q⁻¹ : Rˣ) : R)) • β q]]

theorem fr_mem (i k : Fin 2) : fr (R := R) q i k ∈ F q (wS i) := by
  fin_cases i <;> fin_cases k
  exacts [beta_mem q, delta_mem q, alpha_mem q, gamma_mem q]

theorem fd_mem (i k : Fin 2) : fd (R := R) q i k ∈ F q (-wS i) := by
  fin_cases i <;> fin_cases k
  · exact F_smul q _ (gamma_mem q)
  · exact alpha_mem q
  · exact delta_mem q
  · exact F_smul q _ (beta_mem q)

theorem spin_frame (i : Fin 2) : ∑ k, fd q i k * fr (R := R) q i k = 1 := by
  fin_cases i
  · simp only [Fin.sum_univ_two]
    change (-(q : R)) • γ q * β q + α q * δ q = 1
    rw [smul_mul_assoc, ← translation_plus q]; module
  · simp only [Fin.sum_univ_two]
    change δ q * α q + (-((q⁻¹ : Rˣ) : R)) • β q * γ q = 1
    rw [smul_mul_assoc, ← translation_minus q]; module

theorem spin_frame_X (i a : Fin 2) : ∑ k, X q a (fd q i k) * fr (R := R) q i k = 0 := by
  obtain ⟨L1, L2, L3, L4⟩ := lgen (R := R) q
  obtain ⟨R1, R2, R3, R4⟩ := rgen (R := R) q
  fin_cases i <;> fin_cases a <;>
  simp [X, fr, fd, L1, L2, L3, L4, R1, R2, R3, R4, rel_bd, rel_ag, smul_smul] <;>
  module

/-- **The connection on spinors** as a sum of tensors: `∇(s) = Σₖ [D, s sₖ*] ⊗ sₖ`. These are its coordinates. -/
noncomputable def nablaS (i : Fin 2) (s : OqSU2 R q) : Fin 2 → OqSU2 R q :=
  fun a => ∑ k, comm q (s * fd q i k) a * fr q i k

theorem nablaS_eq (i : Fin 2) (s : OqSU2 R q) (a : Fin 2) :
    nablaS q i s a = (dc q a * ((q⁻¹ ^ (-wS i) : Rˣ) : R)) • X q a s := by
  have : nablaS q i s a = dc q a • (((q⁻¹ ^ (-wS i) : Rˣ) : R) • (X q a s * ∑ k, fd q i k * fr q i k)
      + s * ∑ k, X q a (fd q i k) * fr q i k) := by
    simp only [nablaS, comm, X_mul q a s (fd_mem q i _), smul_mul_assoc, add_mul, sum_add_distrib, smul_sum, mul_sum,
      smul_add, mul_assoc]
  rw [this, spin_frame, spin_frame_X, mul_one, mul_zero, add_zero, smul_smul]

/-- **`[D, b]` acts by Clifford multiplication**: `D(b s) = [D, b] · s + b D(s)`. -/
theorem dirac_mul (b : OqSU2 R q) {x y : OqSU2 R q} (hx : x ∈ F q 1) (hy : y ∈ F q (-1)) :
    dirac q (b * x, b * y) = (comm q b 1 * y + b * (dirac q (x, y)).1, comm q b 0 * x + b * (dirac q (x, y)).2) := by
  have h1 : ((q⁻¹ ^ (1 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) := by rw [zpow_one]
  have h2 : ((q⁻¹ ^ (-1 : ℤ) : Rˣ) : R) = (q : R) := by rw [zpow_neg_one, inv_inv]
  simp only [dirac_apply]
  rw [raise_mul q b hy, lower_mul q b hx, h1, h2]
  refine Prod.ext ?_ ?_
  · change _ = ((q : R) • raise q b) * y + _
    rw [smul_mul_assoc]
  · change _ = (((q⁻¹ : Rˣ) : R) • lower q b) * x + _
    rw [smul_mul_assoc]

/-- **The Dirac operator is `c ∘ ∇`.** -/
theorem dirac_eq_nablaS (x y : OqSU2 R q) : dirac q (x, y) = (nablaS q 0 y 1, nablaS q 1 x 0) := by
  have h1 : ((q⁻¹ ^ (-wS 0) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) := by
    rw [show -wS 0 = 1 from rfl, zpow_one]
  have h2 : ((q⁻¹ ^ (-wS 1) : Rˣ) : R) = (q : R) := by
    rw [show -wS 1 = -1 from rfl, zpow_neg_one, inv_inv]
  rw [dirac_apply, nablaS_eq, nablaS_eq, h1, h2]
  refine Prod.ext ?_ ?_
  · change _ = ((q : R) * ((q⁻¹ : Rˣ) : R)) • raise q y
    rw [Units.mul_inv, one_smul]
  · change _ = (((q⁻¹ : Rˣ) : R) * (q : R)) • lower q x
    rw [Units.inv_mul, one_smul]

/-- The second covariant derivative `(∇ ⊗ 1 + 1 ⊗ ∇) ∇(s)`, in coordinates. -/
noncomputable def hess (i : Fin 2) (s : OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q := fun a b =>
  ∑ k, (nablaG q (comm q (s * fd q i k)) a b * fr q i k + comm q (s * fd q i k) a * nablaS q i (fr q i k) b)

theorem hess_eq (i : Fin 2) {s : OqSU2 R q} (hs : s ∈ F q (wS i)) (a b : Fin 2) :
    hess q i s a b = (dc q a * dc q b * ((q⁻¹ ^ (-2 * wS i) : Rˣ) : R)) • X q b (X q a s) := by
  have hc : ∀ k, IsForm q (comm q (s * fd q i k)) := fun k =>
    comm_isForm q (F_mul q hs (fd_mem q i k) (by ring))
  have hz : ((q⁻¹ ^ (-wS i) : Rˣ) : R) * ((q⁻¹ ^ (wS i) : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one]
  have hz2 : ((q⁻¹ ^ (-wS i) : Rˣ) : R) * ((q⁻¹ ^ (-wS i) : Rˣ) : R) = ((q⁻¹ ^ (-2 * wS i) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  have key : ∀ k, nablaG q (comm q (s * fd q i k)) a b * fr q i k + comm q (s * fd q i k) a * nablaS q i (fr q i k) b
      = (dc q b * ((q⁻¹ ^ (-wS i) : Rˣ) : R)) • X q b (comm q (s * fd q i k) a * fr q i k) := by
    intro k
    rw [nablaG_eq q (hc k), nablaS_eq, X_mul q b _ (fr_mem q i k), smul_add, smul_smul, mul_assoc (dc q b), hz, mul_one,
      smul_mul_assoc, mul_smul_comm]
  rw [hess, sum_congr rfl fun k _ => key k, ← smul_sum, ← X_sum]
  change _ • X q b (nablaS q i s a) = _
  rw [nablaS_eq, X_smul, smul_smul, ← hz2]
  congr 1; ring

end QOU.QuantumGroup.PodlesForms
