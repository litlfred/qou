import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.Group.Subgroup.Pointwise
import HeckeTemperleyLieb.BurauTwoBlockEnd

/-!
# Basis-free kernel and trace bridge for the `[2, 1]` Burau block

This file supplies the `q = i` specialisation, kernel theorem, and trace computation needed by
`GaugeHeckeBraidThreeFaithful`, formulated entirely in terms of `Module.End` (no `Matrix`):

* `burauNegEnd : BraidGroup 2 →* (Module.End ℤ (Fin 2 → ℤ))ˣ` — the integer Burau
  representation at `t = −1`, sending `σ₀ ↦ (v₀, v₁) ↦ (v₀ + v₁, v₁)` and
  `σ₁ ↦ (v₀, v₁) ↦ (v₀, −v₀ + v₁)`.
* `ker_burauNegEnd_eq_delta_four` — `ker(burauNegEnd) = ⟨Δ⁴⟩`, proved via the `B₃` normal
  form `z^m · y^e · (x y^{±1})⋯ · x^f` and ping-pong on the two standard basis images
  `f ![1, 0]` and `f ![0, 1]`.
* `burauEnd_i_eq_twisted` & `burauNegEnd_eq_one_of_burauEnd_i` — at `q = i` in `ℤ[i]`,
  `burauEnd ui g = i^{e(g)} • burauNegI g`, so a writhe-0 braid acting trivially at `q = i`
  lies in `ker(burauNegEnd)`.
* `trace_beta_mirror` — via `LinearMap.trace_eq_contract_apply`, the trace on `R²` of
  `σ₁σ₂⁻¹σ₁⁻¹σ₂` is `−1 − (q − qi)²` over any commutative ring with `q * qi = 1`.

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §3.3
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BurauTwoBlockKernelEnd

open QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BurauTwoBlockEnd

/-- Entry `0` of a two-entry vector. -/
@[simp] theorem vec2_zero {α : Type*} (a b : α) : ![a, b] 0 = a := rfl

/-- Entry `1` of a two-entry vector. -/
@[simp] theorem vec2_one {α : Type*} (a b : α) : ![a, b] 1 = b := rfl

/-! ## `B₃` half-twist `Δ` and braid relation -/

/-- The half-twist `Δ = σ₀ σ₁ σ₀ ∈ B₃`. -/
def delta : BraidGroup 2 := σ 0 * σ 1 * σ 0

/-- The Artin braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁` in `B₃`. -/
theorem braid_rel : (σ (0 : Fin 2) : BraidGroup 2) * σ 1 * σ 0 = σ 1 * σ 0 * σ 1 := by
  have hmem : FreeGroup.of (0 : Fin 2) * FreeGroup.of 1 * FreeGroup.of 0 *
      (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹ ∈ braidRelators 2 :=
    Or.inr ⟨0, by decide, rfl⟩
  have hq : QuotientGroup.mk (s := Subgroup.normalClosure (braidRelators 2))
      (FreeGroup.of (0 : Fin 2) * FreeGroup.of 1 * FreeGroup.of 0 *
        (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹) = 1 :=
    (QuotientGroup.eq_one_iff _).mpr (Subgroup.subset_normalClosure hmem)
  change (σ (0 : Fin 2) : BraidGroup 2) * σ 1 * σ 0 * (σ 1 * σ 0 * σ 1)⁻¹ = 1 at hq
  exact mul_inv_eq_one.mp hq

/-- The writhe of `Δ⁴` is `12`. -/
theorem exponentSum_delta_four :
    Multiplicative.toAdd (exponentSum 2 (delta ^ 4)) = 12 := by
  simp only [delta, map_pow, map_mul, exponentSum_σ, toAdd_pow, toAdd_mul, toAdd_ofAdd]
  norm_num

/-! ## Integer Burau representation at `t = −1` as `Module.End ℤ (Fin 2 → ℤ)` -/

/-- `σ₀` at `t = −1`: `(v₀, v₁) ↦ (v₀ + v₁, v₁)`. -/
def negEnd0 : Module.End ℤ (Fin 2 → ℤ) where
  toFun v := ![v 0 + v 1, v 1]
  map_add' v w := by ext i; fin_cases i <;> (simp; try abel)
  map_smul' r v := by ext i; fin_cases i <;> (simp; try ring)

/-- Inverse of `negEnd0`: `(v₀, v₁) ↦ (v₀ − v₁, v₁)`. -/
def negEnd0Inv : Module.End ℤ (Fin 2 → ℤ) where
  toFun v := ![v 0 - v 1, v 1]
  map_add' v w := by ext i; fin_cases i <;> (simp; try abel)
  map_smul' r v := by ext i; fin_cases i <;> (simp; try ring)

/-- `σ₁` at `t = −1`: `(v₀, v₁) ↦ (v₀, −v₀ + v₁)`. -/
def negEnd1 : Module.End ℤ (Fin 2 → ℤ) where
  toFun v := ![v 0, -v 0 + v 1]
  map_add' v w := by ext i; fin_cases i <;> (simp; try abel)
  map_smul' r v := by ext i; fin_cases i <;> (simp; try ring)

/-- Inverse of `negEnd1`: `(v₀, v₁) ↦ (v₀, v₀ + v₁)`. -/
def negEnd1Inv : Module.End ℤ (Fin 2 → ℤ) where
  toFun v := ![v 0, v 0 + v 1]
  map_add' v w := by ext i; fin_cases i <;> (simp; try abel)
  map_smul' r v := by ext i; fin_cases i <;> (simp; try ring)

@[simp] theorem negEnd0_apply (v : Fin 2 → ℤ) : negEnd0 v = ![v 0 + v 1, v 1] := rfl
@[simp] theorem negEnd0Inv_apply (v : Fin 2 → ℤ) : negEnd0Inv v = ![v 0 - v 1, v 1] := rfl
@[simp] theorem negEnd1_apply (v : Fin 2 → ℤ) : negEnd1 v = ![v 0, -v 0 + v 1] := rfl
@[simp] theorem negEnd1Inv_apply (v : Fin 2 → ℤ) : negEnd1Inv v = ![v 0, v 0 + v 1] := rfl

/-- Generator units for `burauNegEnd`. -/
def negGenUnit : Fin 2 → (Module.End ℤ (Fin 2 → ℤ))ˣ
  | 0 => ⟨negEnd0, negEnd0Inv,
      by ext v i; fin_cases i <;> simp,
      by ext v i; fin_cases i <;> simp⟩
  | 1 => ⟨negEnd1, negEnd1Inv,
      by ext v i; fin_cases i <;> simp,
      by ext v i; fin_cases i <;> simp⟩

theorem negGenUnit_relators :
    ∀ r ∈ braidRelators 2, (FreeGroup.lift negGenUnit) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    apply Units.ext
    ext v k
    fin_cases k <;> simp [negGenUnit]

/-- **The integer Burau representation at `t = −1`** as endomorphisms `B₃ →* (End ℤ²)ˣ`. -/
def burauNegEnd : BraidGroup 2 →* (Module.End ℤ (Fin 2 → ℤ))ˣ :=
  PresentedGroup.toGroup negGenUnit_relators

theorem burauNegEnd_σ (i : Fin 2) : burauNegEnd (σ i) = negGenUnit i :=
  PresentedGroup.toGroup.of _

/-! ## Normal form and ping-pong kernel `ker(burauNegEnd) = ⟨Δ⁴⟩` -/

namespace KernelProof

/-- `x = Δ = σ₀ σ₁ σ₀`. -/
def xx : BraidGroup 2 := delta
/-- `y = σ₀ σ₁`. -/
def yy : BraidGroup 2 := σ 0 * σ 1
/-- `z = Δ²`. -/
def zz : BraidGroup 2 := delta ^ 2

theorem x_sq : xx * xx = zz := by simp [xx, zz, pow_two]

theorem y_cube : yy ^ 3 = zz := by
  have h := braid_rel
  calc yy ^ 3 = σ 0 * σ 1 * σ 0 * (σ 1 * σ 0 * σ 1) := by
        simp only [yy, pow_succ, pow_zero, one_mul, mul_assoc]
    _ = zz := by rw [← h]; simp [zz, delta, pow_two]

theorem y_sq : yy * yy = zz * yy⁻¹ := by
  rw [← y_cube]; simp [pow_succ, mul_assoc]

theorem yinv_sq : yy⁻¹ * yy⁻¹ = zz⁻¹ * yy := by
  rw [← y_cube]; group

theorem comm_x : Commute xx zz := by
  rw [← x_sq]; exact (Commute.refl xx).mul_right (Commute.refl xx)

theorem comm_y : Commute yy zz := by
  rw [← y_cube]; exact (Commute.refl yy).pow_right 3

theorem σ0_eq : σ 0 = yy⁻¹ * xx := by
  simp only [yy, xx, delta]; group

theorem σ1_eq : σ 1 = xx * yy⁻¹ := by
  simp only [yy, xx, delta]; rw [braid_rel]; group

def sgn (b : Bool) : ℤ := if b then 1 else -1
def blk (b : Bool) : BraidGroup 2 := xx * yy ^ sgn b
def blocks (bs : List Bool) : BraidGroup 2 := (bs.map blk).prod

theorem blocks_cons (b : Bool) (bs : List Bool) : blocks (b :: bs) = blk b * blocks bs := by
  simp [blocks]

def tl (f : Bool) : BraidGroup 2 := if f then xx else 1
def core (e : ℤ) (bs : List Bool) (f : Bool) : BraidGroup 2 := yy ^ e * blocks bs * tl f

def IsNF (g : BraidGroup 2) : Prop :=
  ∃ (m e : ℤ) (bs : List Bool) (f : Bool), -1 ≤ e ∧ e ≤ 1 ∧ g = zz ^ m * core e bs f

theorem isNF_left (u : BraidGroup 2) (hc : Commute u zz)
    (h : ∀ (e : ℤ) (bs : List Bool) (f : Bool), -1 ≤ e → e ≤ 1 →
      ∃ (j e' : ℤ) (bs' : List Bool) (f' : Bool), -1 ≤ e' ∧ e' ≤ 1 ∧
        u * core e bs f = zz ^ j * core e' bs' f')
    {g : BraidGroup 2} (hg : IsNF g) : IsNF (u * g) := by
  obtain ⟨m, e, bs, f, h1, h2, rfl⟩ := hg
  obtain ⟨j, e', bs', f', h1', h2', hj⟩ := h e bs f h1 h2
  refine ⟨m + j, e', bs', f', h1', h2', ?_⟩
  rw [← mul_assoc, (hc.zpow_right m).eq, mul_assoc, hj, ← mul_assoc, ← zpow_add]

theorem isNF_zz (k : ℤ) {g : BraidGroup 2} (hg : IsNF g) : IsNF (zz ^ k * g) := by
  obtain ⟨m, e, bs, f, h1, h2, rfl⟩ := hg
  exact ⟨k + m, e, bs, f, h1, h2, by rw [← mul_assoc, ← zpow_add]⟩

theorem isNF_x {g : BraidGroup 2} (hg : IsNF g) : IsNF (xx * g) := by
  refine isNF_left xx comm_x ?_ hg
  intro e bs f h1 h2
  obtain rfl | rfl | rfl : e = -1 ∨ e = 0 ∨ e = 1 := by omega
  · exact ⟨0, 0, false :: bs, f, by norm_num, by norm_num, by
      simp [core, blocks_cons, blk, sgn, mul_assoc]⟩
  · rcases bs with _ | ⟨b, bs⟩
    · cases f
      · exact ⟨0, 0, [], true, by norm_num, by norm_num, by simp [core, blocks, tl]⟩
      · exact ⟨1, 0, [], false, by norm_num, by norm_num, by
          simp [core, blocks, tl, ← x_sq]⟩
    · refine ⟨1, sgn b, bs, f, by cases b <;> simp [sgn], by cases b <;> simp [sgn], ?_⟩
      simp only [core, blocks_cons, blk, zpow_zero, one_mul, zpow_one, ← x_sq, mul_assoc]
  · exact ⟨0, 0, true :: bs, f, by norm_num, by norm_num, by
      simp [core, blocks_cons, blk, sgn, mul_assoc]⟩

theorem isNF_y {g : BraidGroup 2} (hg : IsNF g) : IsNF (yy * g) := by
  refine isNF_left yy comm_y ?_ hg
  intro e bs f h1 h2
  obtain rfl | rfl | rfl : e = -1 ∨ e = 0 ∨ e = 1 := by omega
  · exact ⟨0, 0, bs, f, by norm_num, by norm_num, by simp [core, mul_assoc]⟩
  · exact ⟨0, 1, bs, f, by norm_num, by norm_num, by simp [core, mul_assoc]⟩
  · refine ⟨1, -1, bs, f, by norm_num, by norm_num, ?_⟩
    simp only [core, zpow_one, zpow_neg, ← mul_assoc, y_sq]

theorem isNF_yinv {g : BraidGroup 2} (hg : IsNF g) : IsNF (yy⁻¹ * g) := by
  refine isNF_left yy⁻¹ comm_y.inv_left ?_ hg
  intro e bs f h1 h2
  obtain rfl | rfl | rfl : e = -1 ∨ e = 0 ∨ e = 1 := by omega
  · refine ⟨-1, 1, bs, f, by norm_num, by norm_num, ?_⟩
    simp only [core, zpow_one, zpow_neg, ← mul_assoc, yinv_sq]
  · exact ⟨0, -1, bs, f, by norm_num, by norm_num, by simp [core, mul_assoc]⟩
  · exact ⟨0, 0, bs, f, by norm_num, by norm_num, by simp [core, mul_assoc]⟩

theorem isNF_xinv {g : BraidGroup 2} (hg : IsNF g) : IsNF (xx⁻¹ * g) := by
  have : xx⁻¹ * g = zz ^ (-1 : ℤ) * (xx * g) := by
    rw [← x_sq]; group
  rw [this]; exact isNF_zz _ (isNF_x hg)

theorem isNF_all (g : BraidGroup 2) : IsNF g := by
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of :
      Fin 2 → PresentedGroup (braidRelators 2))) := by
    rw [PresentedGroup.closure_range_of]; exact Subgroup.mem_top g
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨0, 0, [], false, by norm_num, by norm_num, by simp [core, blocks, tl]⟩
  | mul_left u hu y _ ih =>
    obtain ⟨i, rfl⟩ := hu
    change IsNF (σ i * y)
    fin_cases i
    · change IsNF (σ 0 * y); rw [σ0_eq, mul_assoc]; exact isNF_yinv (isNF_x ih)
    · change IsNF (σ 1 * y); rw [σ1_eq, mul_assoc]; exact isNF_x (isNF_yinv ih)
  | inv_mul_cancel u hu y _ ih =>
    obtain ⟨i, rfl⟩ := hu
    change IsNF ((σ i)⁻¹ * y)
    fin_cases i
    · change IsNF ((σ 0)⁻¹ * y); rw [σ0_eq, mul_inv_rev, inv_inv, mul_assoc]
      exact isNF_xinv (isNF_y ih)
    · change IsNF ((σ 1)⁻¹ * y); rw [σ1_eq, mul_inv_rev, inv_inv, mul_assoc]
      exact isNF_y (isNF_xinv ih)

/-- The underlying endomorphism `φ g : End(ℤ²)`. -/
def φ (g : BraidGroup 2) : Module.End ℤ (Fin 2 → ℤ) := (burauNegEnd g : Module.End ℤ (Fin 2 → ℤ))

theorem φ_mul (g h : BraidGroup 2) : φ (g * h) = φ g * φ h := by
  simp [φ, map_mul]

theorem φ_one : φ 1 = 1 := by simp [φ]

theorem φ_σ0 : φ (σ 0) = negEnd0 := by
  simp [φ, burauNegEnd_σ, negGenUnit]

theorem φ_σ1 : φ (σ 1) = negEnd1 := by
  simp [φ, burauNegEnd_σ, negGenUnit]

theorem φ_x_apply (v : Fin 2 → ℤ) : φ xx v = ![v 1, -v 0] := by
  simp only [xx, delta, φ_mul, φ_σ0, φ_σ1, Module.End.mul_apply]
  ext i; fin_cases i <;> simp

theorem φ_y_apply (v : Fin 2 → ℤ) : φ yy v = ![v 1, -v 0 + v 1] := by
  simp only [yy, φ_mul, φ_σ0, φ_σ1, Module.End.mul_apply]
  ext i; fin_cases i <;> simp

theorem φ_yinv_apply (v : Fin 2 → ℤ) : φ yy⁻¹ v = ![v 0 - v 1, v 0] := by
  have hmul : φ yy * φ yy⁻¹ = 1 := by rw [← φ_mul, mul_inv_cancel, φ_one]
  have hv := congrFun (congrArg (fun f : Module.End ℤ (Fin 2 → ℤ) => f v) hmul)
  have h0 := hv 0
  have h1 := hv 1
  simp only [Module.End.mul_apply, Module.End.one_apply, φ_y_apply] at h0 h1
  simp only [vec2_zero, vec2_one] at h0 h1
  ext i; fin_cases i <;> simp <;> omega

theorem φ_z_apply (v : Fin 2 → ℤ) : φ zz v = ![-v 0, -v 1] := by
  rw [← x_sq, φ_mul]
  simp only [Module.End.mul_apply, φ_x_apply]
  ext i; fin_cases i <;> simp

theorem φ_delta_four : burauNegEnd (delta ^ 4) = 1 := by
  apply Units.ext
  have h4 : (delta ^ 4 : BraidGroup 2) = zz * zz := by
    simp only [zz, ← pow_add]
  change φ (delta ^ 4) = 1
  rw [h4, φ_mul]
  apply LinearMap.ext
  intro v
  funext i
  change φ zz (φ zz v) i = v i
  simp only [φ_z_apply]
  fin_cases i <;> simp

theorem φ_blk_true_apply (v : Fin 2 → ℤ) : φ (blk true) v = ![-v 0 + v 1, -v 1] := by
  simp only [blk, sgn, if_true, zpow_one, φ_mul, Module.End.mul_apply, φ_x_apply, φ_y_apply]
  ext i; fin_cases i <;> simp

theorem φ_blk_false_apply (v : Fin 2 → ℤ) : φ (blk false) v = ![v 0, -v 0 + v 1] := by
  simp only [blk, sgn, Bool.false_eq_true, if_false, zpow_neg, zpow_one, φ_mul,
    Module.End.mul_apply, φ_x_apply, φ_yinv_apply]
  ext i; fin_cases i <;> simp [sub_eq_neg_add]

/-- Ping-pong sign pattern on `f : End(ℤ²)`, read from its action on the standard vectors
`e₀ = ![1, 0]` and `e₁ = ![0, 1]`. -/
def Good (f : Module.End ℤ (Fin 2 → ℤ)) : Prop :=
  (0 ≤ f ![1, 0] 0 ∧ f ![0, 1] 0 ≤ 0 ∧ f ![1, 0] 1 ≤ 0 ∧ 0 ≤ f ![0, 1] 1 ∧
    f ![0, 1] 0 + f ![1, 0] 1 ≤ -1) ∨
  (f ![1, 0] 0 ≤ 0 ∧ 0 ≤ f ![0, 1] 0 ∧ 0 ≤ f ![1, 0] 1 ∧ f ![0, 1] 1 ≤ 0 ∧
    1 ≤ f ![0, 1] 0 + f ![1, 0] 1)

theorem good_blk (b : Bool) : Good (φ (blk b)) := by
  cases b
  · left; simp [φ_blk_false_apply]
  · right; simp [φ_blk_true_apply]

theorem good_blk_mul (b : Bool) (f : Module.End ℤ (Fin 2 → ℤ)) (hf : Good f) :
    Good (φ (blk b) * f) := by
  unfold Good at hf ⊢
  cases b
  · simp only [Module.End.mul_apply, φ_blk_false_apply, vec2_zero,
      vec2_one]
    omega
  · simp only [Module.End.mul_apply, φ_blk_true_apply, vec2_zero,
      vec2_one]
    omega

theorem good_blocks : ∀ (bs : List Bool), bs ≠ [] → Good (φ (blocks bs))
  | [], h => absurd rfl h
  | [b], _ => by simpa [blocks] using good_blk b
  | b :: c :: bs, _ => by
    rw [blocks_cons, φ_mul]
    exact good_blk_mul b _ (good_blocks (c :: bs) (List.cons_ne_nil _ _))

theorem end_eval_0_neg1 (f : Module.End ℤ (Fin 2 → ℤ)) : f ![0, -1] = -f ![0, 1] := by
  have hv : (![0, -1] : Fin 2 → ℤ) = -![0, 1] := by ext j; fin_cases j <;> simp
  rw [hv, map_neg]

theorem nf_trivial (r e : ℤ) (bs : List Bool) (f : Bool) (hr : r = 0 ∨ r = 1)
    (h1 : -1 ≤ e) (h2 : e ≤ 1) (h : φ (zz ^ r * core e bs f) = 1) :
    r = 0 ∧ e = 0 ∧ bs = [] ∧ f = false := by
  have hP : (bs = [] ∧ φ (blocks bs) = 1) ∨ Good (φ (blocks bs)) := by
    rcases bs with _ | ⟨b, bs⟩
    · left; exact ⟨rfl, by simp [blocks, φ_one]⟩
    · right; exact good_blocks _ (List.cons_ne_nil _ _)
  simp only [core, φ_mul] at h
  generalize φ (blocks bs) = P at h hP
  obtain rfl | rfl | rfl : e = -1 ∨ e = 0 ∨ e = 1 := by omega
  all_goals
    rcases hr with rfl | rfl <;> cases f <;>
    simp only [tl, zpow_zero, zpow_one, zpow_neg, φ_one,
      Bool.false_eq_true, if_false, if_true, one_mul, mul_one] at h <;>
    have h00 := congrFun (congrArg (fun F : Module.End ℤ (Fin 2 → ℤ) => F ![1, 0]) h) 0 <;>
    have h01 := congrFun (congrArg (fun F : Module.End ℤ (Fin 2 → ℤ) => F ![0, 1]) h) 0 <;>
    have h10 := congrFun (congrArg (fun F : Module.End ℤ (Fin 2 → ℤ) => F ![1, 0]) h) 1 <;>
    have h11 := congrFun (congrArg (fun F : Module.End ℤ (Fin 2 → ℤ) => F ![0, 1]) h) 1 <;>
    simp only [Module.End.mul_apply, Module.End.one_apply, φ_z_apply, φ_x_apply, φ_y_apply,
      φ_yinv_apply, vec2_zero, vec2_one, neg_zero,
      end_eval_0_neg1, Pi.neg_apply] at h00 h01 h10 h11 <;>
    rcases hP with ⟨hb, rfl⟩ | hG
  all_goals
    first
    | exact ⟨rfl, rfl, hb, rfl⟩
    | (exfalso; simp only [Module.End.one_apply, vec2_zero, vec2_one] at h00 h01 h10 h11; omega)
    | (exfalso; unfold Good at hG; omega)

end KernelProof

open KernelProof in
/-- **The kernel of `burauNegEnd : B₃ → (End ℤ²)ˣ` is `⟨Δ⁴⟩`.** -/
theorem ker_burauNegEnd_eq_delta_four (g : BraidGroup 2) (hg : burauNegEnd g = 1) :
    ∃ k : ℤ, g = (delta ^ 4) ^ k := by
  obtain ⟨m, e, bs, f, h1, h2, rfl⟩ := isNF_all g
  have hm : zz ^ m = (delta ^ 4) ^ (m / 2) * zz ^ (m % 2) := by
    have : (delta ^ 4 : BraidGroup 2) = zz ^ (2 : ℤ) := by
      simp only [zz, zpow_ofNat, ← pow_mul]
    rw [this, ← zpow_mul, ← zpow_add, Int.mul_ediv_add_emod]
  have hk : burauNegEnd ((delta ^ 4) ^ (m / 2)) = 1 := by
    rw [map_zpow, φ_delta_four, one_zpow]
  have h' : φ (zz ^ (m % 2) * core e bs f) = 1 := by
    have hmul : burauNegEnd (zz ^ (m % 2) * core e bs f) = 1 := by
      have := hg
      rw [hm, mul_assoc, map_mul, hk, one_mul] at this
      exact this
    exact congrArg Units.val hmul
  obtain ⟨hr, rfl, rfl, rfl⟩ := nf_trivial (m % 2) e bs f (by omega) h1 h2 h'
  refine ⟨m / 2, ?_⟩
  rw [hm, hr]; simp [core, blocks, tl]

/-! ## Specialisation at `q = i` in `ℤ[i]` -/

/-- `i` as a unit of `ℤ[i]`. -/
def ui : GaussianIntˣ := ⟨⟨0, 1⟩, ⟨0, -1⟩, by decide, by decide⟩

theorem ui_inv_val : ((ui⁻¹ : GaussianIntˣ) : GaussianInt) = ⟨0, -1⟩ := rfl

/-- `σ₀` at `t = −1` on `ℤ[i]²`. -/
def negEndI0 : Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun v := ![v 0 + v 1, v 1]
  map_add' v w := by funext i; fin_cases i <;> (simp; try ring)
  map_smul' r v := by funext i; fin_cases i <;> (simp; try ring)

/-- Inverse of `negEndI0`. -/
def negEndI0Inv : Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun v := ![v 0 - v 1, v 1]
  map_add' v w := by funext i; fin_cases i <;> (simp; try ring)
  map_smul' r v := by funext i; fin_cases i <;> (simp; try ring)

/-- `σ₁` at `t = −1` on `ℤ[i]²`. -/
def negEndI1 : Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun v := ![v 0, -v 0 + v 1]
  map_add' v w := by funext i; fin_cases i <;> (simp; try ring)
  map_smul' r v := by funext i; fin_cases i <;> (simp; try ring)

/-- Inverse of `negEndI1`. -/
def negEndI1Inv : Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun v := ![v 0, v 0 + v 1]
  map_add' v w := by funext i; fin_cases i <;> (simp; try ring)
  map_smul' r v := by funext i; fin_cases i <;> (simp; try ring)

@[simp] theorem negEndI0_apply (v : Fin 2 → GaussianInt) : negEndI0 v = ![v 0 + v 1, v 1] := rfl
@[simp] theorem negEndI1_apply (v : Fin 2 → GaussianInt) : negEndI1 v = ![v 0, -v 0 + v 1] := rfl

def negGenUnitI : Fin 2 → (Module.End GaussianInt (Fin 2 → GaussianInt))ˣ
  | 0 => ⟨negEndI0, negEndI0Inv,
      by apply LinearMap.ext; intro v; funext i; fin_cases i <;> simp [negEndI0Inv],
      by apply LinearMap.ext; intro v; funext i; fin_cases i <;> simp [negEndI0Inv]⟩
  | 1 => ⟨negEndI1, negEndI1Inv,
      by apply LinearMap.ext; intro v; funext i; fin_cases i <;> simp [negEndI1Inv],
      by apply LinearMap.ext; intro v; funext i; fin_cases i <;> simp [negEndI1Inv]⟩

theorem negGenUnitI_relators :
    ∀ r ∈ braidRelators 2, (FreeGroup.lift negGenUnitI) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    apply Units.ext
    apply LinearMap.ext
    intro v
    funext k
    fin_cases k <;> (simp [negGenUnitI]; try ring)

/-- The integer Burau representation at `t = −1`, lifted to `End(ℤ[i]²)`. -/
def burauNegI : BraidGroup 2 →* (Module.End GaussianInt (Fin 2 → GaussianInt))ˣ :=
  PresentedGroup.toGroup negGenUnitI_relators

theorem burauNegI_σ (i : Fin 2) : burauNegI (σ i) = negGenUnitI i :=
  PresentedGroup.toGroup.of _

/-- `burauNegI` agrees with `burauNegEnd` on integer vectors via `ℤ → ℤ[i]`. -/
theorem burauNegI_natural (g : BraidGroup 2) (v : Fin 2 → ℤ) :
    ((burauNegI g : Module.End GaussianInt (Fin 2 → GaussianInt))) (Int.cast ∘ v)
      = Int.cast ∘ ((burauNegEnd g : Module.End ℤ (Fin 2 → ℤ)) v) := by
  let P : BraidGroup 2 → Prop := fun g => ∀ v : Fin 2 → ℤ,
    ((burauNegI g : Module.End GaussianInt (Fin 2 → GaussianInt))) (Int.cast ∘ v)
      = Int.cast ∘ ((burauNegEnd g : Module.End ℤ (Fin 2 → ℤ)) v)
  have hgen : ∀ i, P (σ i) := by
    intro i v
    rw [burauNegI_σ, burauNegEnd_σ]
    fin_cases i <;> funext k <;> fin_cases k <;> simp [negGenUnitI, negGenUnit]
  have hmul : ∀ g h, P g → P h → P (g * h) := by
    intro g h hg hh v
    simp only [map_mul, Units.val_mul, Module.End.mul_apply]
    rw [hh, hg]
  have hinv : ∀ g, P g → P g⁻¹ := by
    intro g hg v
    have key := hg (((burauNegEnd g⁻¹ : Module.End ℤ (Fin 2 → ℤ))) v)
    have h1 : ((burauNegEnd g : Module.End ℤ (Fin 2 → ℤ)))
        (((burauNegEnd g⁻¹ : Module.End ℤ (Fin 2 → ℤ))) v) = v := by
      rw [← Module.End.mul_apply, ← Units.val_mul, ← map_mul, mul_inv_cancel, map_one,
        Units.val_one, Module.End.one_apply]
    rw [h1] at key
    rw [← key, ← Module.End.mul_apply, ← Units.val_mul, ← map_mul, inv_mul_cancel, map_one,
      Units.val_one, Module.End.one_apply]
  have hall : ∀ g, P g := by
    intro g
    induction g using QuotientGroup.induction_on with
    | H x =>
      induction x using FreeGroup.induction_on with
      | C1 => intro v; simp
      | of i => exact hgen i
      | inv_of i hi => exact hinv _ hi
      | mul x y hx hy => exact hmul _ _ hx hy
  exact hall g v

/-- `g ↦ i^{e(g)} · burauNegI g`, a monoid map `B₃ → End(ℤ[i]²)`. -/
def twisted : BraidGroup 2 →* Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun g := ((ui ^ Multiplicative.toAdd (exponentSum 2 g) : GaussianIntˣ) : GaussianInt) •
    (burauNegI g : Module.End GaussianInt (Fin 2 → GaussianInt))
  map_one' := by simp
  map_mul' g h := by
    simp only [map_mul, toAdd_mul, zpow_add, Units.val_mul]
    rw [smul_mul_smul_comm]

theorem burauEnd_i_eq_twisted (g : BraidGroup 2) :
    (burauEnd ui g : Module.End GaussianInt (Fin 2 → GaussianInt)) = twisted g := by
  have key : ((Units.coeHom _).comp (burauEnd ui)).toHomUnits = twisted.toHomUnits := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    simp only [MonoidHom.coe_toHomUnits, MonoidHom.coe_comp, Function.comp_apply,
      Units.coeHom_apply]
    change ((burauEnd ui (σ i) : Module.End GaussianInt (Fin 2 → GaussianInt))) = twisted (σ i)
    rw [burauEnd_σ]
    simp only [twisted, MonoidHom.coe_mk, OneHom.coe_mk, exponentSum_σ, toAdd_ofAdd, zpow_one,
      burauNegI_σ]
    apply LinearMap.ext
    intro v
    funext k
    have hneg : ((⟨0, -1⟩ : GaussianInt)) = -⟨0, 1⟩ := by decide
    fin_cases i <;> fin_cases k <;>
      (simp [genUnit, gen, negGenUnitI, ui, hneg]; try ring)
  exact congrArg Units.val (congrArg (fun f => f g) key)

/-- **A braid of exponent sum `0` acting trivially at `q = i` lies in `ker burauNegEnd`.** -/
theorem burauNegEnd_eq_one_of_burauEnd_i {g : BraidGroup 2}
    (he : Multiplicative.toAdd (exponentSum 2 g) = 0) (h1 : burauEnd ui g = 1) :
    burauNegEnd g = 1 := by
  have h2 := burauEnd_i_eq_twisted g
  rw [h1, Units.val_one] at h2
  simp only [twisted, MonoidHom.coe_mk, OneHom.coe_mk, he, zpow_zero, Units.val_one,
    one_smul] at h2
  apply Units.ext
  apply LinearMap.ext
  intro v
  funext k
  have hnat := congrFun (burauNegI_natural g v) k
  rw [← h2] at hnat
  simp only [Module.End.one_apply, Function.comp_apply] at hnat
  exact Int.cast_injective hnat.symm

/-! ## Basis-free trace on `R²` via `dualTensorHom` and `contractLeft` -/

open scoped TensorProduct in
/-- For any `f : End(R²)`, `LinearMap.trace R (Fin 2 → R) f = f ![1, 0] 0 + f ![0, 1] 1`,
proved directly from `LinearMap.trace_eq_contract_apply` without mentioning matrices. -/
theorem trace_fin2_end {R : Type*} [CommRing R] (f : Module.End R (Fin 2 → R)) :
    LinearMap.trace R (Fin 2 → R) f = f ![1, 0] 0 + f ![0, 1] 1 := by
  let p0 : Module.Dual R (Fin 2 → R) := LinearMap.proj (R := R) (φ := fun _ : Fin 2 => R) (0 : Fin 2)
  let p1 : Module.Dual R (Fin 2 → R) := LinearMap.proj (R := R) (φ := fun _ : Fin 2 => R) (1 : Fin 2)
  have h : f = dualTensorHom R (Fin 2 → R) (Fin 2 → R)
      (p0 ⊗ₜ[R] f ![1, 0] + p1 ⊗ₜ[R] f ![0, 1]) := by
    apply LinearMap.ext
    intro v
    have hv : v = v 0 • ![1, 0] + v 1 • ![0, 1] := by
      funext j; fin_cases j <;> simp
    have hfv : f v = v 0 • f ![1, 0] + v 1 • f ![0, 1] := by
      conv_lhs => rw [hv]
      rw [map_add, map_smul, map_smul]
    rw [hfv]
    simp [p0, p1, map_add, dualTensorHom_apply]
  conv_lhs => rw [h]
  rw [LinearMap.trace_eq_contract_apply, map_add, contractLeft_apply, contractLeft_apply]
  rfl

/-- **`tr(σ₁σ₂⁻¹σ₁⁻¹σ₂) = −1 − (q − qi)²` on the `[2, 1]` block**, when `q * qi = 1`; the
inverse of `σᵢ` is `σᵢ − (q − qi)`. -/
theorem trace_beta_mirror {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    LinearMap.trace R (Fin 2 → R)
      (gen0 q qi * (gen1 q qi - (q - qi) • 1) * (gen0 q qi - (q - qi) • 1) * gen1 q qi)
      = -1 - (q - qi) ^ 2 := by
  rw [trace_fin2_end]
  simp only [Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    Module.End.one_apply, gen0_apply, gen1_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    vec2_zero, vec2_one]
  linear_combination (-qi ^ 2 + qi * q - q ^ 2 - 1) * hq

end QOU.HeckeTemperleyLieb.BurauTwoBlockKernelEnd
