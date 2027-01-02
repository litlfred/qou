import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# The typed crossings of the `q`-Toffoli gate

Let `h = q - 1/q`. A crossing of two strands of types `a`, `b` is `σ + d` with `d = 0`, `-h/2` or `-h`, where `σ² = h σ + 1`.

* `typed_crossing_isUnit`: every typed crossing is a unit;
* `toffoli_not_unitary`: a product `(σ₀ + d) (σ₀ + d') (σ₁ + d'')` of typed crossings preserves no form that is positive on the two
  one-dimensional representations of the Hecke algebra, unless `q = 1`;
* `eigen_left`: in every algebra with the Hecke relations, `∑ r^ℓ(w) σ_w` over the six words of three strands spans the
  one-dimensional representation `σᵢ ↦ r`, for `r = q` and for `r = -1/q`.
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleGates

/-- The constant `d` of the crossing `σ + d` of two strands with types `a`, `b` (`true` a proton); `c` is `1/2` and `h = q - 1/q`. -/
def typeShift {R : Type*} [CommRing R] (c h : R) : Bool → Bool → R
  | true, true => 0
  | false, false => -h
  | _, _ => -(c * h)

/-- **Every typed crossing is a unit**, over any commutative ring in which `q`, `q² + 1` and `2` are units. -/
theorem typed_crossing_isUnit {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q p di c : R} (hp : q * p = 1)
    (hdi : (q ^ 2 + 1) * di = 1) (hc : 2 * c = 1) {σ : A} (hσ : σ ^ 2 = (q - p) • σ + 1) (a b : Bool) :
    IsUnit (σ + algebraMap R A (typeShift c (q - p) a b)) := by
  have key : ∀ d e : R, (1 - d * (d + (q - p))) * e = 1 → IsUnit (σ + algebraMap R A d) := by
    intro d e he
    have hcm : ∀ r : R, algebraMap R A r * σ = σ * algebraMap R A r := fun r => Algebra.commutes r σ
    have h2 : σ * σ = algebraMap R A (q - p) * σ + 1 := by rw [← pow_two, hσ, Algebra.smul_def]
    have m1 : (σ + algebraMap R A d) * (σ - algebraMap R A (d + (q - p))) = algebraMap R A (1 - d * (d + (q - p))) := by
      simp only [add_mul, mul_sub, h2, map_sub, map_add, map_mul, map_one, mul_add, hcm, sub_mul]; noncomm_ring
    have m2 : (σ - algebraMap R A (d + (q - p))) * (σ + algebraMap R A d) = algebraMap R A (1 - d * (d + (q - p))) := by
      rw [← m1]; exact ((Commute.refl σ).sub_left (Algebra.commutes _ σ)).add_right
        ((Algebra.commutes d (σ - algebraMap R A (d + (q - p)))).symm) |>.eq
    refine ⟨⟨_, (σ - algebraMap R A (d + (q - p))) * algebraMap R A e, ?_, ?_⟩, rfl⟩
    · rw [← mul_assoc, m1, ← map_mul, he, map_one]
    · rw [mul_assoc, Algebra.commutes e, ← mul_assoc, m2, ← map_mul, he, map_one]
  cases a <;> cases b
  · exact key _ 1 (by simp [typeShift])
  · exact key _ (4 * (q * di) ^ 2) (by simp only [typeShift]; grind)
  · exact key _ (4 * (q * di) ^ 2) (by simp only [typeShift]; grind)
  · exact key _ 1 (by simp [typeShift])

/-- **No `q`-Toffoli braid is unitary away from `q = 1`**, whatever the types of the three strands. `v` and `w` span the two
one-dimensional representations of the Hecke algebra, and `B` is any form that is positive on them. -/
theorem toffoli_not_unitary {R V : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [AddCommGroup V] [Module R V]
    {q p c : R} (hq : 0 < q) (hp : q * p = 1) (hc : 2 * c = 1) (σ₀ σ₁ : Module.End R V) (B : V →ₗ[R] V →ₗ[R] R) {v w : V}
    (hv : 0 < B v v) (hw : 0 < B w w) (v0 : σ₀ v = q • v) (v1 : σ₁ v = q • v) (w0 : σ₀ w = -p • w) (w1 : σ₁ w = -p • w)
    (k₁ k₂ k₃ : Bool) :
    let d := fun a b => algebraMap R (Module.End R V) (typeShift c (q - p) a b)
    let T := (σ₀ + d k₁ k₂) * (σ₀ + d k₁ k₃) * (σ₁ + d k₂ k₃)
    (∀ x, B (T x) (T x) = B x x) → q = 1 := by
  intro d T hT
  have ev : ∀ (x : V) (r : R), σ₀ x = r • x → σ₁ x = r • x → 0 < B x x →
      ((r + typeShift c (q - p) k₁ k₂) * (r + typeShift c (q - p) k₁ k₃) * (r + typeShift c (q - p) k₂ k₃)) ^ 2 = 1 := by
    intro x r h0 h1 hx
    have hTx : T x = ((r + typeShift c (q - p) k₁ k₂) * (r + typeShift c (q - p) k₁ k₃) * (r + typeShift c (q - p) k₂ k₃)) • x := by
      simp only [T, d, Module.End.mul_apply, LinearMap.add_apply, Module.algebraMap_end_apply, h1, h0, map_smul, smul_smul,
        ← add_smul]
      congr 1; ring
    have := hT x
    rw [hTx, map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← pow_two] at this
    exact mul_right_cancel₀ hx.ne' (this.trans (one_mul _).symm)
  have p0 : 0 < p := by by_contra h; nlinarith [mul_nonpos_of_nonneg_of_nonpos hq.le (not_lt.1 h)]
  have e1 := ev v q v0 v1 hv
  have e2 := ev w (-p) w0 w1 hw
  have one : ∀ x : R, 0 < x → x ^ 2 = 1 → x = 1 := fun x hx h => (pow_eq_one_iff_of_nonneg hx.le two_ne_zero).1 h
  have c0 : 0 < c := by by_contra h; linarith
  obtain ⟨m, hm⟩ : ∃ m, m = c * (q + p) := ⟨_, rfl⟩
  have m0 : 0 < m := hm ▸ mul_pos c0 (add_pos hq p0)
  have a1 : q + -(c * (q - p)) = m := by rw [hm]; linear_combination -q * hc
  have a2 : -p + -(c * (q - p)) = -m := by rw [hm]; linear_combination p * hc
  have a3 : q + -(q - p) = p := by ring
  have a4 : -p + -(q - p) = -q := by ring
  have fin : ∀ x : R, 0 < x → x * q = 1 → x * p = 1 → q = 1 := fun x hx h h' => by
    have e : q = p := mul_left_cancel₀ hx.ne' (h.trans h'.symm)
    exact one q hq (by rw [pow_two]; nth_rewrite 2 [e]; exact hp)
  have cube : q ^ 3 = 1 → q = 1 := (pow_eq_one_iff_of_nonneg hq.le three_ne_zero).1
  have mm := mul_pos m0 m0
  cases k₁ <;> cases k₂ <;> cases k₃ <;> simp only [typeShift, a1, a2, a3, a4, add_zero] at e1 e2
  · exact cube (one _ (pow_pos hq 3) (by linear_combination e2))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e2)) (one _ (mul_pos mm p0) (by linear_combination e1))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e2)) (one _ (mul_pos mm p0) (by linear_combination e1))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e1)) (one _ (mul_pos mm p0) (by linear_combination e2))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e2)) (one _ (mul_pos mm p0) (by linear_combination e1))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e1)) (one _ (mul_pos mm p0) (by linear_combination e2))
  · exact fin _ mm (one _ (mul_pos mm hq) (by linear_combination e1)) (one _ (mul_pos mm p0) (by linear_combination e2))
  · exact cube (one _ (pow_pos hq 3) (by linear_combination e1))

/-- The sum of `r^ℓ(w) σ_w` over the six words of three strands. -/
def wordSum {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (r : R) (σ₀ σ₁ : A) : A :=
  1 + r • σ₀ + r • σ₁ + r ^ 2 • (σ₀ * σ₁) + r ^ 2 • (σ₁ * σ₀) + r ^ 3 • (σ₀ * σ₁ * σ₀)

/-- `σ₀` and `σ₁` act on the word sum by the root `r` of `x² = h x + 1`. -/
theorem eigen_left {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {r h : R} (hr : r ^ 2 = h * r + 1) {σ₀ σ₁ : A}
    (h0 : σ₀ ^ 2 = h • σ₀ + 1) (h1 : σ₁ ^ 2 = h • σ₁ + 1) (hb : σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁) :
    σ₀ * wordSum r σ₀ σ₁ = r • wordSum r σ₀ σ₁ ∧ σ₁ * wordSum r σ₀ σ₁ = r • wordSum r σ₀ σ₁ := by
  have key : ∀ σ τ : A, σ ^ 2 = h • σ + 1 → σ * wordSum r σ τ = r • wordSum r σ τ := by
    intro σ τ hσ
    have h2 : σ * σ = h • σ + 1 := by rw [← pow_two, hσ]
    simp only [wordSum, mul_add, mul_one, mul_smul_comm, ← mul_assoc, h2, add_mul, smul_mul_assoc, one_mul, smul_add, smul_smul]
    match_scalars <;>
      first | ring1 | linear_combination -hr | linear_combination -r * hr | linear_combination -r ^ 2 * hr
  refine ⟨key σ₀ σ₁ h0, ?_⟩
  have hs : wordSum r σ₀ σ₁ = wordSum r σ₁ σ₀ := by
    rw [wordSum, wordSum, hb]
    abel
  rw [hs]
  exact key σ₁ σ₀ h1

end MathlibExt.ReversibleGates
