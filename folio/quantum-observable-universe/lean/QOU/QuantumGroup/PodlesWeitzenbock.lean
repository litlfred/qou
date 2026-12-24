/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesForms

/-!
# The Weitzenböck formula and the scalar curvature of the Podleś sphere

`R` is a commutative ring, `q` a unit, and `w` an inverse of `q² + q⁻²`. On the standard Podleś sphere, with the
connections of `QOU.QuantumGroup.PodlesForms`:

* `ext_facts`: the projection `1 - Ψ` onto the two-forms is idempotent, kills the line element `G`, and `σ G = G`;
* `dForm_comm`, `dForm_mul`: `d = -(1 - Ψ) ∇` kills exact forms and satisfies the Leibniz rule, so `∇` has no torsion;
* `curvature_term`: the Clifford image of the spinor curvature is `diag(q², q⁻²) / (q² + q⁻²)`;
* `weitzenbock`: `D² = Δ + c(R)`;
* `curvG_eq`, `ric_eq`, `scal_eq`: the Riemann, Ricci and scalar curvatures; the last is
  `[2] (q⁶ + q⁻⁶) / (q² + q⁻²)`;
* `balanced_eq_product`: tensors over the sphere algebra are determined by products of coordinates.

The statements are those of Mesland and Rennie, *Curvature and Weitzenbock formula for the Podleś quantum sphere*
(arXiv 2406.18483), who work over the complex numbers. Over a ring the only hypotheses are that `q` and `q² + q⁻²` are
invertible; both occur in the statements.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.QuantumGroup.PodlesForms

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule QOU.QuantumGroup.PodlesSpinorDirac
open QOU.QuantumGroup.PodlesFields

variable {R : Type*} [CommRing R] (q : Rˣ) (w : R)

/-! ### Two-tensors: metric, junk projection, braiding, Clifford action -/

/-- The metric on two-tensors, `ω ⊗ η ↦ g(ω, η)`. -/
def met2 (x : Fin 2 → Fin 2 → OqSU2 R q) : OqSU2 R q := (q : R) • x 0 1 + ((q⁻¹ : Rˣ) : R) • x 1 0

/-- The pairing `x ↦ q⁻¹ x₊₋ - q x₋₊` with the skew tensor `C`. -/
def skew (x : Fin 2 → Fin 2 → OqSU2 R q) : OqSU2 R q := ((q⁻¹ : Rˣ) : R) • x 0 1 - (q : R) • x 1 0

/-- The projection `1 - Ψ` on the two-forms: it kills the parts of weight `±4` and the line element `G`, and
is `w C ⟨C, ·⟩` with `C = q⁻¹ e₊₋ - q e₋₊`. -/
def ext (x : Fin 2 → Fin 2 → OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q :=
  ![![0, (w * ((q⁻¹ : Rˣ) : R)) • skew q x],
    ![(-(w * (q : R))) • skew q x, 0]]

/-- The braiding `σ` of the two-tensors. -/
def braid (x : Fin 2 → Fin 2 → OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q :=
  ![![((q⁻¹ : Rˣ) : R) ^ 2 • x 0 0, (q : R) ^ 2 • x 1 0], ![((q⁻¹ : Rˣ) : R) ^ 2 • x 0 1, (q : R) ^ 2 • x 1 1]]

/-- The product of two one-forms acting on the half-spinors of weight `-1` (`i = 0`) and `1` (`i = 1`). -/
def cliff (i : Fin 2) (x : Fin 2 → Fin 2 → OqSU2 R q) : OqSU2 R q := ![x 0 1, x 1 0] i

/-- The line element `G = Σⱼ ωⱼ ⊗ ωⱼ†`. -/
noncomputable def lineG : Fin 2 → Fin 2 → OqSU2 R q := fun a b => ∑ j, ws q j a * wd q j b

/-- The exterior derivative of one-forms, `d = -(1 - Ψ) ∇`: the connection has no torsion. -/
noncomputable def dForm (ω : Fin 2 → OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q := fun a b => -(ext q w (nablaG q ω) a b)

variable {w}

/-- `1 - Ψ` is the orthogonal projection off the line element, and `σ G = G`. -/
theorem ext_facts (hw : w * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) = 1) :
    (∀ x, ext q w (ext q w x) = ext q w x) ∧ ext q w (lineG q) = 0 ∧ braid q (lineG (R := R) q) = lineG q ∧
      ∀ x : Fin 2 → Fin 2 → OqSU2 R q, x 0 0 = 0 → x 1 1 = 0 →
        x = ext q w x + fun a b => w • (lineG q a b * met2 q x) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have g00 := frame (R := R) q 0 0
  have g01 := frame (R := R) q 0 1
  have g10 := frame (R := R) q 1 0
  have g11 := frame (R := R) q 1 1
  simp only [vec_zero, vec_one] at g00 g01 g10 g11
  refine ⟨fun x => ?_, ?_, ?_, fun x h0 h1 => ?_⟩ <;> funext a b <;> fin_cases a <;> fin_cases b <;>
  simp [-Units.mul_inv, -Units.inv_mul, ext, skew, braid, lineG, met2, g00, g01, g10, g11, *] <;>
  match_scalars <;> grind

theorem skew_nabla_comm {b : OqSU2 R q} (hb : b ∈ F q 0) : skew q (nablaG q (comm q b)) = 0 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hc := commutation q hb
  rw [cw_zero, zero_smul, sub_eq_zero] at hc
  have h2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  rw [h2] at hc
  rw [skew, nablaG_eq q (comm_isForm q hb), nablaG_eq q (comm_isForm q hb)]
  simp only [comm, X_smul]
  change ((q⁻¹ : Rˣ) : R) • (q : R) • ((q⁻¹ : Rˣ) : R) • raise q (lower q b)
    - (q : R) • ((q⁻¹ : Rˣ) : R) • (q : R) • lower q (raise q b) = 0
  rw [← hc]
  match_scalars; grind

/-- **`d` vanishes on exact forms.** -/
theorem dForm_comm {b : OqSU2 R q} (hb : b ∈ F q 0) : dForm q w (comm q b) = 0 := by
  have key := skew_nabla_comm q hb
  funext a b'
  fin_cases a <;> fin_cases b' <;> simp [dForm, ext, key]

/-- **The Leibniz rule** `d(b ω) = [D, b] ∧ ω + b dω`. -/
theorem dForm_mul {b : OqSU2 R q} (hb : b ∈ F q 0) {ω : Fin 2 → OqSU2 R q} (hω : IsForm q ω) :
    dForm q w (fun a => b * ω a) = ext q w (fun a c => comm q b a * ω c) + fun a c => b * dForm q w ω a c := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hbω : IsForm q (fun a => b * ω a) := fun a => F_mul q hb (hω a) (zero_add _)
  have h2 : ((q⁻¹ ^ (wF 1) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  have h2' : ((q⁻¹ ^ (wF 0) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
  have key : skew q (nablaG q (fun a => b * ω a)) = b * skew q (nablaG q ω) - skew q (fun a c => comm q b a * ω c) := by
    rw [skew, skew, skew, nablaG_eq q hbω, nablaG_eq q hbω, nablaG_eq q hω, nablaG_eq q hω, X_mul q 1 b (hω 0),
      X_mul q 0 b (hω 1), h2, h2']
    simp only [comm, dc, vec_zero, vec_one, smul_mul_assoc, mul_sub, mul_smul_comm]
    match_scalars <;> grind
  have hn : ∀ x : OqSU2 R q, b * -x = -(b * x) := fun x => mul_neg b x
  funext a c
  fin_cases a <;> fin_cases c <;> simp [dForm, ext, key, mul_smul_comm, smul_sub] <;>
  rw [hn, mul_smul_comm] <;> module

/-! ### The Weitzenböck formula -/

variable (w)

/-- **The connection Laplacian** `Δ(s) = w m(G) ⟨G, ∇²(s)⟩`. -/
noncomputable def lapl (i : Fin 2) (s : OqSU2 R q) : OqSU2 R q :=
  (w * (![(q : R), ((q⁻¹ : Rˣ) : R)] i)) • met2 q (hess q i s)

/-- **The curvature of the spinor connection**, `(1 - Ψ)(1 ⊗ ∇ - d ⊗ 1) ∇(s)`. -/
noncomputable def curvS (i : Fin 2) (s : OqSU2 R q) : Fin 2 → Fin 2 → OqSU2 R q :=
  ext q w fun a b => ∑ k, (comm q (s * fd q i k) a * nablaS q i (fr q i k) b
    - dForm q w (comm q (s * fd q i k)) a b * fr q i k)

variable {w}

theorem X_zero' (x : OqSU2 R q) : X q 0 x = lower q x := rfl

theorem X_one' (x : OqSU2 R q) : X q 1 x = raise q x := rfl

theorem hess_vals {s : OqSU2 R q} :
    (s ∈ F q (-1) → hess q 0 s 0 1 = ((q⁻¹ : Rˣ) : R) ^ 2 • raise q (lower q s) ∧
      hess q 0 s 1 0 = ((q⁻¹ : Rˣ) : R) ^ 2 • lower q (raise q s)) ∧
    (s ∈ F q 1 → hess q 1 s 0 1 = (q : R) ^ 2 • raise q (lower q s) ∧
      hess q 1 s 1 0 = (q : R) ^ 2 • lower q (raise q s)) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h2 : ((q⁻¹ ^ (-2 * wS 0) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  have h2' : ((q⁻¹ ^ (-2 * wS 1) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
  have d1 : dc (R := R) q 0 * dc q 1 = 1 := by simp [dc]
  have d2 : dc (R := R) q 1 * dc q 0 = 1 := by simp [dc]
  refine ⟨fun hs => ⟨?_, ?_⟩, fun hs => ⟨?_, ?_⟩⟩ 
  · rw [hess_eq q 0 hs, h2, d1, one_mul, X_zero', X_one']
  · rw [hess_eq q 0 hs, h2, d2, one_mul, X_zero', X_one']
  · rw [hess_eq q 1 hs, h2', d1, one_mul, X_zero', X_one']
  · rw [hess_eq q 1 hs, h2', d2, one_mul, X_zero', X_one']

theorem curvS_eq (i : Fin 2) {s : OqSU2 R q} (hs : s ∈ F q (wS i)) :
    curvS q w i s = ext q w (hess q i s) := by
  have hz : ∀ k, dForm q w (comm q (s * fd q i k)) = 0 := fun k =>
    dForm_comm q (F_mul q hs (fd_mem q i k) (by ring))
  have hg : ∀ k, ext q w (nablaG q (comm q (s * fd q i k))) = 0 := fun k => by
    funext a b; have := congrFun (congrFun (hz k) a) b; simpa [dForm] using this
  have hext : ∀ (x y : Fin 2 → Fin 2 → OqSU2 R q), ext q w (x + y) = ext q w x + ext q w y := fun x y => by
    funext a b; fin_cases a <;> fin_cases b <;> simp [ext, skew] <;> module
  have hmul : ∀ (x : Fin 2 → Fin 2 → OqSU2 R q) (y : OqSU2 R q),
      ext q w (fun a b => x a b * y) = fun a b => ext q w x a b * y := fun x y => by
    funext a b; fin_cases a <;> fin_cases b <;> simp [ext, skew, sub_mul, smul_mul_assoc]
  have h : hess q i s = (fun a b => nablaG q (comm q (s * fd q i 0)) a b * fr q i 0)
      + (fun a b => nablaG q (comm q (s * fd q i 1)) a b * fr q i 1)
      + fun a b => ∑ k, comm q (s * fd q i k) a * nablaS q i (fr q i k) b := by
    funext a b; simp only [hess, Fin.sum_univ_two, Pi.add_apply]; abel
  rw [h, hext, hext, hmul, hmul, hg, hg, curvS]
  simp only [hz]
  funext a b
  simp

/-- **The curvature term** of the Weitzenböck formula: `diag(q², q⁻²)/(q² + q⁻²)` on `S⁺ ⊕ S⁻`. -/
theorem curvature_term (hw : w * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) = 1) (s : OqSU2 R q) :
    (s ∈ F q (-1) → cliff q 0 (braid q (curvS q w 0 s)) = (w * (q : R) ^ 2) • s) ∧
    (s ∈ F q 1 → cliff q 1 (braid q (curvS q w 1 s)) = (w * ((q⁻¹ : Rˣ) : R) ^ 2) • s) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  obtain ⟨-, c1, c1', -, -⟩ := cw_values (R := R) q
  refine ⟨fun hs => ?_, fun hs => ?_⟩
  · have hc := commutation q hs
    rw [c1', h2] at hc
    obtain ⟨e1, e2⟩ := (hess_vals q).1 hs
    rw [curvS_eq q 0 hs]
    simp only [cliff, braid, ext, skew, e1, e2, vec_zero, vec_one]
    linear_combination (norm := skip) (-(w * (q : R) ^ 2)) • hc
    match_scalars <;> grind
  · have hc := commutation q hs
    rw [c1, h2] at hc
    obtain ⟨e1, e2⟩ := (hess_vals q).2 hs
    rw [curvS_eq q 1 hs]
    simp only [cliff, braid, ext, skew, e1, e2, vec_zero, vec_one]
    linear_combination (norm := skip) w • hc
    match_scalars <;> grind

/-- **The Weitzenböck formula on the Podleś sphere**, `D² = Δ + c(σ(R))`. -/
theorem weitzenbock (hw : w * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) = 1) {x y : OqSU2 R q} (hx : x ∈ F q 1)
    (hy : y ∈ F q (-1)) :
    dirac q (dirac q (x, y)) = (lapl q w 1 x + cliff q 1 (braid q (curvS q w 1 x)),
      lapl q w 0 y + cliff q 0 (braid q (curvS q w 0 y))) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  obtain ⟨-, c1, c1', -, -⟩ := cw_values (R := R) q
  rw [(curvature_term q hw y).1 hy, (curvature_term q hw x).2 hx, dirac_apply, dirac_apply]
  refine Prod.ext ?_ ?_
  · have hc := commutation q hx
    rw [c1, h2] at hc
    obtain ⟨e1, e2⟩ := (hess_vals q).2 hx
    simp only [lapl, met2, e1, e2, vec_zero, vec_one]
    linear_combination (norm := skip) w • hc
    match_scalars <;> grind
  · have hc := commutation q hy
    rw [c1', h2] at hc
    obtain ⟨e1, e2⟩ := (hess_vals q).1 hy
    simp only [lapl, met2, e1, e2, vec_zero, vec_one]
    linear_combination (norm := skip) (-(w * (q : R) ^ 2)) • hc
    match_scalars <;> grind

/-! ### The Riemann tensor, the Ricci tensor and the scalar curvature -/

theorem ws_isForm (j : Fin 3) : IsForm q (ws q j) := by
  have h : xs (R := R) q j ∈ F q 0 := by
    fin_cases j
    exacts [F_mul q (alpha_mem q) (beta_mem q) (by norm_num), F_mul q (alpha_mem q) (delta_mem q) (by norm_num),
      F_mul q (gamma_mem q) (delta_mem q) (by norm_num)]
  exact comm_isForm q h

theorem met_mem {ω η : Fin 2 → OqSU2 R q} (hω : IsForm q ω) (hη : IsForm q η) : met q ω η ∈ F q 0 :=
  F_add q (F_smul q _ (F_mul q (hω 0) (hη 1) (by simp [wF])))
    (F_smul q _ (F_mul q (hω 1) (hη 0) (by simp [wF])))

variable (w)

/-- **The curvature of the connection on one-forms**, `(1 ⊗ (1 - Ψ))(∇ ⊗ 1 + 1 ⊗ d) ∇(ω)`. -/
noncomputable def curvG (ω : Fin 2 → OqSU2 R q) (a : Fin 2) : Fin 2 → Fin 2 → OqSU2 R q :=
  ext q w fun b c => ∑ j, (nablaG q (ws q j) a b * comm q (met q (wd q j) ω) c
    + ws q j a * dForm q w (comm q (met q (wd q j) ω)) b c)

/-- The Riemann tensor `Σⱼ R(ωⱼ) ⊗ ωⱼ†`. -/
noncomputable def riem (a b c d : Fin 2) : OqSU2 R q := ∑ j, curvG q w (ws q j) a b c * wd q j d

/-- The Ricci tensor: the contraction of the last two legs of the Riemann tensor with the line element. -/
noncomputable def ric : Fin 2 → Fin 2 → OqSU2 R q := fun a b => met2 q (riem q w a b)

/-- **The scalar curvature**, minus the double contraction `⟨G, Ric⟩`. The curvature tensor is made of two commutators
with the Dirac operator, and in the classical limit `[D, b] = -i db`; the sign is `(-i)² = -1`, so that the round sphere
has positive curvature. -/
noncomputable def scal : OqSU2 R q := -met2 q (ric q w)

variable {w}

/-- **The Riemann curvature** acts on one-forms by `diag(q², -q⁻²) [2]`, times the skew tensor `C`. -/
theorem curvG_eq {ω : Fin 2 → OqSU2 R q} (hω : IsForm q ω) (a : Fin 2) :
    curvG q w ω a = ![![0, (w * ((q⁻¹ : Rˣ) : R) * (![(q : R) + (q : R) ^ 3,
        -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)] a)) • ω a],
      ![(-(w * (q : R) * (![(q : R) + (q : R) ^ 3, -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)] a))) • ω a, 0]] := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h2 : ((q⁻¹ ^ (wF 1) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
  have h2z : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := h2
  have h2' : ((q⁻¹ ^ (wF 0) : Rˣ) : R) = (q : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; congr 1
  have hm : ∀ j, met q (wd q j) ω ∈ F q 0 := fun j => met_mem q (wd_isForm q j) hω
  have hd : ∀ j, dForm q w (comm q (met q (wd q j) ω)) = 0 := fun j => dForm_comm q (hm j)
  have hsk : ∀ j, skew q (nablaG q (comm q (met q (wd q j) ω))) = 0 := fun j => skew_nabla_comm q (hm j)
  have step : ∀ b c, ((q⁻¹ ^ (wF c) : Rˣ) : R) • ∑ j, nablaG q (ws q j) a b * comm q (met q (wd q j) ω) c
      = (dc q b * dc q c) • X q b (X q c (ω a)) - ∑ j, ws q j a * nablaG q (comm q (met q (wd q j) ω)) c b := by
    intro b c
    have h := nablaG_eq q hω a c
    have h' : dc q b • X q b (nablaG q ω a c) = (dc q b * dc q c) • X q b (X q c (ω a)) := by
      rw [h, X_smul, smul_smul]
    rw [← h', nablaG, X_sum, smul_sum, smul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun j _ => ?_
    rw [X_mul q b _ (comm_isForm q (hm j) c), nablaG_eq q (ws_isForm q j), nablaG_eq q (comm_isForm q (hm j)), smul_add,
      mul_smul_comm, add_sub_cancel_right, smul_mul_assoc, smul_comm]
  have d1 : dc (R := R) q 0 * dc q 1 = 1 := by simp [dc]
  have d2 : dc (R := R) q 1 * dc q 0 = 1 := by simp [dc]
  have s01 := step 0 1
  have s10 := step 1 0
  rw [h2, d1, one_smul] at s01
  rw [h2', d2, one_smul] at s10
  have hN : ((q⁻¹ : Rˣ) : R) • ∑ j, ws q j a * nablaG q (comm q (met q (wd q j) ω)) 0 1
      = (q : R) • ∑ j, ws q j a * nablaG q (comm q (met q (wd q j) ω)) 1 0 := by
    rw [smul_sum, smul_sum]
    refine sum_congr rfl fun j _ => ?_
    have := hsk j
    rw [skew, sub_eq_zero] at this
    rw [← mul_smul_comm, this, mul_smul_comm]
  have hc : ((q⁻¹ : Rˣ) : R) ^ 2 • X q 1 (X q 0 (ω a)) - X q 0 (X q 1 (ω a))
      = (-((q⁻¹ : Rˣ) : R) * (![(q : R) + (q : R) ^ 3, -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)] a)) • ω a := by
    have := commutation q (hω a)
    rw [h2z] at this
    obtain ⟨-, -, -, c2, c2'⟩ := cw_values (R := R) q
    refine this.trans ?_
    congr 1
    fin_cases a
    · refine c2'.trans ?_
      change _ = -((q⁻¹ : Rˣ) : R) * ((q : R) + (q : R) ^ 3); linear_combination (1 + (q : R) ^ 2) * hq
    · refine c2.trans ?_
      change _ = -((q⁻¹ : Rˣ) : R) * -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3); ring
  have key : skew q (fun b c => ∑ j, nablaG q (ws q j) a b * comm q (met q (wd q j) ω) c)
      = (![(q : R) + (q : R) ^ 3, -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)] a) • ω a := by
    rw [skew]
    generalize (![(q : R) + (q : R) ^ 3, -(((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3)] a) = k at hc ⊢
    linear_combination (norm := skip) (q : R) • s01 - ((q⁻¹ : Rˣ) : R) • s10 + hN - (q : R) • hc
    match_scalars <;> grind
  have h0 : curvG q w ω a = ext q w (fun b c => ∑ j, nablaG q (ws q j) a b * comm q (met q (wd q j) ω) c) := by
    rw [curvG]; simp [hd]
  rw [h0, ext, key]
  funext b c
  fin_cases b <;> fin_cases c <;> simp [smul_smul]
  module

/-- **The Ricci tensor of the Podleś sphere**: `Ric₊₋ = -q⁵ [2] w` and `Ric₋₊ = -q⁻⁵ [2] w`. -/
theorem ric_eq : ric q w = ![![0, (-(w * ((q : R) ^ 4 + (q : R) ^ 6))) • 1],
    ![(-(w * (((q⁻¹ : Rˣ) : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 6))) • 1, 0]] := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have g00 := frame (R := R) q 0 0
  have g01 := frame (R := R) q 0 1
  have g10 := frame (R := R) q 1 0
  have g11 := frame (R := R) q 1 1
  simp only [vec_zero, vec_one] at g00 g01 g10 g11
  funext a b
  fin_cases a <;> fin_cases b <;>
  simp [-Units.mul_inv, -Units.inv_mul, ric, met2, riem, curvG_eq q (ws_isForm q _), smul_mul_assoc, -neg_smul,
    ← smul_sum, g00, g01, g10, g11] <;>
  match_scalars <;> grind

/-- **The scalar curvature of the Podleś sphere** is the constant `[2] (q⁶ + q⁻⁶) / (q² + q⁻²)`. -/
theorem scal_eq : scal (R := R) q w =
    (w * (((q : R) + ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ 6 + ((q⁻¹ : Rˣ) : R) ^ 6))) • 1 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  rw [scal, ric_eq]
  simp only [met2, vec_zero, vec_one]
  match_scalars; grind

/-- **Coordinates of tensors.** A biadditive map on `F m × F n` that is balanced over the sphere algebra is a function
of the product `x y ∈ F (m + n)`. So the tensor product over the sphere algebra is `F (m + n)`, which is why tensors of
one-forms and spinors are given above by products of coordinates. -/
theorem balanced_eq_product {A : Type*} [AddCommGroup A] {m n : ℤ} (φ : OqSU2 R q → OqSU2 R q → A)
    (hl : ∀ x ∈ F q m, ∀ x' ∈ F q m, ∀ y ∈ F q n, φ (x + x') y = φ x y + φ x' y)
    (hr : ∀ x ∈ F q m, ∀ y ∈ F q n, ∀ y' ∈ F q n, φ x (y + y') = φ x y + φ x y')
    (hb : ∀ x ∈ F q m, ∀ b ∈ F q 0, ∀ y ∈ F q n, φ (x * b) y = φ x (b * y)) :
    ∃ ψ : OqSU2 R q → A, (∀ z ∈ F q (m + n), ∀ z' ∈ F q (m + n), ψ (z + z') = ψ z + ψ z') ∧
      ∀ x ∈ F q m, ∀ y ∈ F q n, φ x y = ψ (x * y) := by
  suffices H : ∀ p ∈ F (R := R) q 0, ∃ ψ : OqSU2 R q → A,
      (∀ z ∈ F q (m + n), ∀ z' ∈ F q (m + n), ψ (z + z') = ψ z + ψ z') ∧
      ∀ x ∈ F q m, ∀ y ∈ F q n, φ x (y * p) = ψ (x * y) by
    obtain ⟨ψ, h, h'⟩ := H 1 (mono_mem q [])
    exact ⟨ψ, h, fun x hx y hy => by rw [← h' x hx y hy, mul_one]⟩
  intro p hp
  refine F_mul_induction q (-n) n (neg_add_cancel n) (P := fun p => ∃ ψ : OqSU2 R q → A,
    (∀ z ∈ F q (m + n), ∀ z' ∈ F q (m + n), ψ (z + z') = ψ z + ψ z') ∧
    ∀ x ∈ F q m, ∀ y ∈ F q n, φ x (y * p) = ψ (x * y)) (fun u hu v hv => ?_) (fun p hp p' hp' ih ih' => ?_) hp
  · refine ⟨fun z => φ (z * u) v, fun z hz z' hz' => ?_, fun x hx y hy => ?_⟩
    · change φ ((z + z') * u) v = _
      rw [add_mul]
      exact hl _ (F_mul q hz hu (by ring)) _ (F_mul q hz' hu (by ring)) _ hv
    · change _ = φ (x * y * u) v
      rw [mul_assoc x, hb x hx _ (F_mul q hy hu (by ring)) v hv, mul_assoc]
  · obtain ⟨ψ, h, h'⟩ := ih
    obtain ⟨ψ', k, k'⟩ := ih'
    refine ⟨fun z => ψ z + ψ' z, fun z hz z' hz' => ?_, fun x hx y hy => ?_⟩
    · change ψ (z + z') + ψ' (z + z') = _
      rw [h z hz z' hz', k z hz z' hz', add_add_add_comm]
    · rw [mul_add, hr x hx _ (F_mul q hy hp (add_zero n)) _ (F_mul q hy hp' (add_zero n)), h' x hx y hy, k' x hx y hy]

end QOU.QuantumGroup.PodlesForms
