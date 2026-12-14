/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `QOU.Observations.GabrielsHornDifferentialRedshift` — Stage-`T2` Differential-`q` Redshift & Gabriel's-Horn Cusp Algebra

Purely algebraic Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
zero `sorry`, zero `axiom`, zero `Matrix`, zero `ℝ`/`ℂ`, zero `[Field]`, zero `/` division, zero `Float`,
zero decimal literals) formalization for the JWST Little Red Dots (LRD) differential-`q` redshift and
Gabriel's-horn throat package (`qou-lr2s`, `LRD-1`..`LRD-5`):

1. **`QCarrier R` and cleared hyperbolic formal group law (`hypAdd`):**
   * Unit pair `(q, q_inv)` with `q * q_inv = 1`, `hbar_q := 1 - q_inv`, `step_h := q - q_inv`,
     `dLoop := q + q_inv`, and skein discriminant `dLoop ^ 2 - step_h ^ 2 = 4`.
   * Cleared projective hyperbolic composition
     `hypAdd κ (X₁, Y₁) (X₂, Y₂) = (X₁ * Y₂ + X₂ * Y₁, Y₁ * Y₂ + κ * X₁ * X₂)`,
     proving commutativity, associativity, right/left identity `(0, 1)`, the `κ = 1` Cayley
     multiplicative isomorphism `q_spiral_cayley_product`, and strict sub-luminal saturation
     `(hypAdd 1 p₁ p₂).1 < (hypAdd 1 p₁ p₂).2` (and `|(hypAdd 1 p₁ p₂).1| < (hypAdd 1 p₁ p₂).2`)
     whenever `|p₁.1| < p₁.2` and `|p₂.1| < p₂.2`.
2. **`DualNumber R` logarithmic Euler lift (`eulerLogLift`):**
   * First-order jet ring `DualNumber R` (`val + ε · der`, `ε ^ 2 = 0`) lifting `QCarrier R` to
     `QCarrier (DualNumber R)` via `q ↦ (q, 1 * q)` and `q_inv ↦ (q_inv, -q_inv)` so that
     `(q + ε q) * (q_inv - ε q_inv) = 1`.
   * `eulerLog_skein_duality`: `D_ln(step_h) = dLoop`, `D_ln(dLoop) = step_h`, and
     `dLoop ^ 2 - step_h ^ 2 = 4`.
   * `hecke_lever_arm_gt_nine`: cleared ordered-ring bound `2 * dLoop > 19 * step_h` whenever
     `1 < q` and `108 * (q - 1) < 12` (equivalently `9 * (q - 1) < 1`, derived from the sharp
     quadratic equivalence `19 * step_h < 2 * dLoop ↔ 17 * q ^ 2 < 21` for `0 < q`), certifying
     `d_q / h_q > 19 / 2` without decimal or field division.
   * `ribbon_twist_spin_orbit_elasticity`: `D_ln(q ^ (2 * ℓ + 1)) = (2 * ℓ + 1) • q ^ (2 * ℓ + 1)`.
   * `conformal_lapse_cancels_on_ratios_not_q`: a common conformal metric lapse jet `L` cancels
     identically from co-spatial transition cross-ratios and from the cleared logarithmic ratio
     Wronskian `logWronskian (L * E₁) (L * E₂) = L.val ^ 2 * e₁ * e₂ * (κ₁ - κ₂)` (independent
     of `L.der`), while differential `q`-elasticity `κ₁ - κ₂` persists.
3. **Gabriel's-horn throat geometry & three-phase Balmer `L_{-1}` cascade:**
   * `gabriels_horn_finite_volume_unbounded_depth`: cleared geometric-series volume upper bound
     `(b - a) * ∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m) = b ^ K - a ^ K < b ^ K` for
     `0 < a < b` (`1 ≤ K`) versus strictly unbounded linear growth `K • step` of throat depth.
   * `three_phase_balmer_flux_conservation`: exact bolometric flux conservation across the
     three-phase `L_{-1}` down-conversion cascade without dust loss, together with strict blue-side
     Balmer-edge depletion and red-side Balmer flux amplification.
-/

namespace QOU.Observations.GabrielsHornDifferentialRedshift

universe u

/-! ## 1. `QCarrier R` and the Cleared Hyperbolic Formal Group Law -/

/-- Pre-field `[CommRing R]` carrier for an invertible deformation parameter `q` with explicit
two-sided inverse `q_inv` (`q * q_inv = 1`). -/
structure QCarrier (R : Type u) [CommRing R] where
  /-- Deformation parameter `q`. -/
  q : R
  /-- Multiplicative inverse `q⁻¹` represented without `[Field R]` or `/`. -/
  q_inv : R
  /-- Unit witness `q * q_inv = 1`. -/
  h_inv : q * q_inv = 1

namespace QCarrier

variable {R : Type u} [CommRing R]

/-- Commuted unit witness `q_inv * q = 1`. -/
theorem q_inv_mul_q (c : QCarrier R) : c.q_inv * c.q = 1 := by
  rw [mul_comm, c.h_inv]

/-- Reduced deformation quantum `ℏ_q = 1 - q⁻¹`. -/
def hbar_q (c : QCarrier R) : R :=
  1 - c.q_inv

/-- Hecke skein step `h_q = q - q⁻¹`. -/
def step_h (c : QCarrier R) : R :=
  c.q - c.q_inv

/-- Unknot / `[2]_q` loop weight `d_q = q + q⁻¹`. -/
def dLoop (c : QCarrier R) : R :=
  c.q + c.q_inv

/-- Hyperbolic skein discriminant identity `(q + q⁻¹)² - (q - q⁻¹)² = 4`. -/
theorem dLoop_sq_sub_step_h_sq (c : QCarrier R) :
    c.dLoop ^ 2 - c.step_h ^ 2 = 4 := by
  calc
    c.dLoop ^ 2 - c.step_h ^ 2 = 4 * (c.q * c.q_inv) := by
      unfold dLoop step_h
      ring
    _ = 4 := by
      rw [c.h_inv]
      ring

end QCarrier

/-- Cleared-denominator projective hyperbolic formal group law representing
`(u₁ + u₂) / (1 + κ u₁ u₂)` on homogeneous pairs `p = (X, Y)` (`u = X / Y`). -/
def hypAdd {R : Type u} [CommRing R] (κ : R) (p₁ p₂ : R × R) : R × R :=
  (p₁.1 * p₂.2 + p₂.1 * p₁.2, p₁.2 * p₂.2 + κ * p₁.1 * p₂.1)

/-- Commutativity of the cleared hyperbolic formal group law `hypAdd`. -/
theorem hypAdd_comm {R : Type u} [CommRing R] (κ : R) (p₁ p₂ : R × R) :
    hypAdd κ p₁ p₂ = hypAdd κ p₂ p₁ := by
  ext <;> dsimp [hypAdd] <;> ring

/-- Associativity of the cleared hyperbolic formal group law `hypAdd`. -/
theorem hypAdd_assoc {R : Type u} [CommRing R] (κ : R) (p₁ p₂ p₃ : R × R) :
    hypAdd κ (hypAdd κ p₁ p₂) p₃ = hypAdd κ p₁ (hypAdd κ p₂ p₃) := by
  ext <;> dsimp [hypAdd] <;> ring

/-- Right identity `(0, 1)` of the cleared hyperbolic formal group law `hypAdd`. -/
theorem hypAdd_zero_right {R : Type u} [CommRing R] (κ : R) (p : R × R) :
    hypAdd κ p (0, 1) = p := by
  ext <;> dsimp [hypAdd] <;> ring

/-- Left identity `(0, 1)` of the cleared hyperbolic formal group law `hypAdd`. -/
theorem hypAdd_zero_left {R : Type u} [CommRing R] (κ : R) (p : R × R) :
    hypAdd κ (0, 1) p = p := by
  ext <;> dsimp [hypAdd] <;> ring

/-- Homogeneous Cayley light-cone transform `(X, Y) ↦ (Y + X, Y - X)`. -/
def cayleyMap {R : Type u} [CommRing R] (p : R × R) : R × R :=
  (p.2 + p.1, p.2 - p.1)

/-- At `κ = 1`, `cayleyMap` intertwines `hypAdd 1` with componentwise multiplication of `q`-spiral
Doppler factors on `R × R`. -/
theorem q_spiral_cayley_product {R : Type u} [CommRing R] (p₁ p₂ : R × R) :
    cayleyMap (hypAdd 1 p₁ p₂) =
      ((cayleyMap p₁).1 * (cayleyMap p₂).1, (cayleyMap p₁).2 * (cayleyMap p₂).2) := by
  ext <;> dsimp [cayleyMap, hypAdd] <;> ring

/-- Over a strict linearly ordered commutative ring, composing two sub-luminal pairs
(`|X₁| < Y₁` and `|X₂| < Y₂`) under `hypAdd 1` strictly preserves sub-luminal saturation
`X_comp < Y_comp` (and full two-sided sub-luminality `|X_comp| < Y_comp`). -/
theorem hypAdd_subluminal_saturation
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (p₁ p₂ : R × R) (h₁ : |p₁.1| < p₁.2) (h₂ : |p₂.1| < p₂.2) :
    (hypAdd 1 p₁ p₂).1 < (hypAdd 1 p₁ p₂).2 ∧
      |(hypAdd 1 p₁ p₂).1| < (hypAdd 1 p₁ p₂).2 := by
  have h₁_bounds := abs_lt.mp h₁
  have h₂_bounds := abs_lt.mp h₂
  have h_diff_pos : 0 < (p₁.2 - p₁.1) * (p₂.2 - p₂.1) :=
    mul_pos (by linarith [h₁_bounds.2]) (by linarith [h₂_bounds.2])
  have h_sum_pos : 0 < (p₁.2 + p₁.1) * (p₂.2 + p₂.1) :=
    mul_pos (by linarith [h₁_bounds.1]) (by linarith [h₂_bounds.1])
  have h_lt : (hypAdd 1 p₁ p₂).1 < (hypAdd 1 p₁ p₂).2 := by
    have h_eq :
        (hypAdd 1 p₁ p₂).2 - (hypAdd 1 p₁ p₂).1 = (p₁.2 - p₁.1) * (p₂.2 - p₂.1) := by
      dsimp [hypAdd]
      ring
    linarith
  have h_neg_lt : -(hypAdd 1 p₁ p₂).2 < (hypAdd 1 p₁ p₂).1 := by
    have h_eq :
        (hypAdd 1 p₁ p₂).2 + (hypAdd 1 p₁ p₂).1 = (p₁.2 + p₁.1) * (p₂.2 + p₂.1) := by
      dsimp [hypAdd]
      ring
    linarith
  exact ⟨h_lt, abs_lt.mpr ⟨h_neg_lt, h_lt⟩⟩

/-! ## 2. `DualNumber R` Logarithmic Euler Lift & Differential-`q` Lever Arms -/

/-- Lightweight Stage-`T2` dual-number ring `R[ε] / (ε²)` (`val + ε · der`), used to encode the
logarithmic Euler derivation `D_ln = q · ∂_q` algebraically over `[CommRing R]` without pulling in
`Module` or `TrivSqZeroExt`. -/
@[ext]
structure DualNumber (R : Type u) where
  /-- Primal value `f(q)`. -/
  val : R
  /-- First-order logarithmic derivative `D_ln(f)(q) = q · ∂_q f(q)`. -/
  der : R
  deriving DecidableEq

namespace DualNumber

section RingInstances

variable {R : Type u} [CommRing R]

instance : Zero (DualNumber R) := ⟨⟨0, 0⟩⟩
instance : One (DualNumber R) := ⟨⟨1, 0⟩⟩
instance : Add (DualNumber R) := ⟨fun x y => ⟨x.val + y.val, x.der + y.der⟩⟩
instance : Neg (DualNumber R) := ⟨fun x => ⟨-x.val, -x.der⟩⟩
instance : Sub (DualNumber R) := ⟨fun x y => ⟨x.val - y.val, x.der - y.der⟩⟩
instance : Mul (DualNumber R) :=
  ⟨fun x y => ⟨x.val * y.val, x.val * y.der + x.der * y.val⟩⟩

instance : NatCast (DualNumber R) := ⟨fun n => ⟨(n : R), 0⟩⟩
instance : IntCast (DualNumber R) := ⟨fun z => ⟨(z : R), 0⟩⟩
instance : SMul ℕ (DualNumber R) := ⟨fun n x => ⟨n • x.val, n • x.der⟩⟩
instance : SMul ℤ (DualNumber R) := ⟨fun z x => ⟨z • x.val, z • x.der⟩⟩

@[simp] theorem zero_val : (0 : DualNumber R).val = 0 := rfl
@[simp] theorem zero_der : (0 : DualNumber R).der = 0 := rfl
@[simp] theorem one_val : (1 : DualNumber R).val = 1 := rfl
@[simp] theorem one_der : (1 : DualNumber R).der = 0 := rfl
@[simp] theorem add_val (x y : DualNumber R) : (x + y).val = x.val + y.val := rfl
@[simp] theorem add_der (x y : DualNumber R) : (x + y).der = x.der + y.der := rfl
@[simp] theorem neg_val (x : DualNumber R) : (-x).val = -x.val := rfl
@[simp] theorem neg_der (x : DualNumber R) : (-x).der = -x.der := rfl
@[simp] theorem sub_val (x y : DualNumber R) : (x - y).val = x.val - y.val := rfl
@[simp] theorem sub_der (x y : DualNumber R) : (x - y).der = x.der - y.der := rfl
@[simp] theorem mul_val (x y : DualNumber R) : (x * y).val = x.val * y.val := rfl
@[simp] theorem mul_der (x y : DualNumber R) :
    (x * y).der = x.val * y.der + x.der * y.val := rfl
@[simp] theorem smul_nat_val (n : ℕ) (x : DualNumber R) : (n • x).val = n • x.val := rfl
@[simp] theorem smul_nat_der (n : ℕ) (x : DualNumber R) : (n • x).der = n • x.der := rfl
@[simp] theorem smul_int_val (z : ℤ) (x : DualNumber R) : (z • x).val = z • x.val := rfl
@[simp] theorem smul_int_der (z : ℤ) (x : DualNumber R) : (z • x).der = z • x.der := rfl
@[simp] theorem natCast_val (n : ℕ) : ((n : DualNumber R)).val = (n : R) := rfl
@[simp] theorem natCast_der (n : ℕ) : ((n : DualNumber R)).der = 0 := rfl
@[simp] theorem intCast_val (z : ℤ) : ((z : DualNumber R)).val = (z : R) := rfl
@[simp] theorem intCast_der (z : ℤ) : ((z : DualNumber R)).der = 0 := rfl

private def npowRec : ℕ → DualNumber R → DualNumber R
  | 0, _ => 1
  | n + 1, x => npowRec n x * x

instance : Pow (DualNumber R) ℕ := ⟨fun x n => npowRec n x⟩

@[simp] theorem pow_zero_eq (x : DualNumber R) : x ^ (0 : ℕ) = 1 := rfl
@[simp] theorem pow_succ_eq (x : DualNumber R) (n : ℕ) : x ^ (n + 1) = x ^ n * x := rfl

instance : CommRing (DualNumber R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp [add_assoc]
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul n a := n • a
  nsmul_zero a := by ext <;> simp
  nsmul_succ n a := by ext <;> simp <;> ring
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  zsmul z a := z • a
  zsmul_zero' a := by ext <;> simp
  zsmul_succ' n a := by
    ext <;> simp <;> ring
  zsmul_neg' n a := by
    ext <;> simp <;> ring
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp [add_comm]
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  npow := npowRec
  npow_zero _ := rfl
  npow_succ _ _ := rfl
  natCast n := ⟨(n : R), 0⟩
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp
  intCast z := ⟨(z : R), 0⟩
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

/-- Constant scalar embedding `r ↦ r + 0 · ε` into `DualNumber R`. -/
def const (r : R) : DualNumber R :=
  ⟨r, 0⟩

/-- Dual infinitesimal unit `ε` satisfying `ε² = 0`. -/
def eps : DualNumber R :=
  ⟨0, 1⟩

/-- Square-zero law `ε * ε = 0` in `DualNumber R`. -/
theorem eps_mul_eps : (eps : DualNumber R) * eps = 0 := by
  ext <;> simp [eps]

/-- Cleared quotient derivative (Wronskian) `b.val * a.der - a.val * b.der`, representing
`b.val ^ 2 · D_ln(a / b)` over `[CommRing R]` without field division. -/
def logWronskian (a b : DualNumber R) : R :=
  b.val * a.der - a.val * b.der

end RingInstances

end DualNumber

/-- Logarithmic Euler lift `D_ln = q · ∂_q` transporting `c : QCarrier R` to
`QCarrier (DualNumber R)` via `q ↦ (q, 1 * q)` and `q_inv ↦ (q_inv, -q_inv)`. -/
def eulerLogLift {R : Type u} [CommRing R] (c : QCarrier R) : QCarrier (DualNumber R) where
  q := ⟨c.q, 1 * c.q⟩
  q_inv := ⟨c.q_inv, -c.q_inv⟩
  h_inv := by
    ext
    · simpa using c.h_inv
    · dsimp
      ring

/-- Explicit dual-number product identity `(q + ε q) * (q_inv - ε q_inv) = 1`. -/
theorem eulerLogLift_unit_identity {R : Type u} [CommRing R] (c : QCarrier R) :
    (DualNumber.const c.q + DualNumber.eps * DualNumber.const c.q) *
        (DualNumber.const c.q_inv - DualNumber.eps * DualNumber.const c.q_inv) = 1 := by
  ext
  · simpa [DualNumber.const, DualNumber.eps] using c.h_inv
  · simp [DualNumber.const, DualNumber.eps]

/-- Logarithmic Euler skein duality: `D_ln(q - q⁻¹) = q + q⁻¹`, `D_ln(q + q⁻¹) = q - q⁻¹`,
and `dLoop ^ 2 - step_h ^ 2 = 4`. -/
theorem eulerLog_skein_duality {R : Type u} [CommRing R] (c : QCarrier R) :
    (eulerLogLift c).step_h.der = c.dLoop ∧
      (eulerLogLift c).dLoop.der = c.step_h ∧
      c.dLoop ^ 2 - c.step_h ^ 2 = 4 := by
  refine ⟨?_, ?_, c.dLoop_sq_sub_step_h_sq⟩
  · dsimp [QCarrier.step_h, QCarrier.dLoop, eulerLogLift]
    ring
  · dsimp [QCarrier.step_h, QCarrier.dLoop, eulerLogLift]
    ring

/-- Sharp cleared equivalence for the Hecke 2-strand logarithmic elasticity exceeding `19 / 2`
(`9.5`): for `0 < q`, `19 * step_h < 2 * dLoop` holds if and only if `17 * q ^ 2 < 21`. -/
theorem hecke_lever_arm_gt_nine_iff
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : QCarrier R) (hq_pos : 0 < c.q) :
    19 * c.step_h < 2 * c.dLoop ↔ 17 * c.q ^ 2 < 21 := by
  have h_key : c.q * (2 * c.dLoop - 19 * c.step_h) = 21 - 17 * c.q ^ 2 := by
    calc
      c.q * (2 * c.dLoop - 19 * c.step_h)
          = 21 * (c.q * c.q_inv) - 17 * c.q ^ 2 := by
            unfold QCarrier.dLoop QCarrier.step_h
            ring
      _ = 21 - 17 * c.q ^ 2 := by
            rw [c.h_inv]
            ring
  constructor
  · intro h_lt
    have h_diff : 0 < 2 * c.dLoop - 19 * c.step_h := sub_pos.mpr h_lt
    have h_prod : 0 < c.q * (2 * c.dLoop - 19 * c.step_h) := mul_pos hq_pos h_diff
    rw [h_key] at h_prod
    linarith
  · intro h_q2
    have h_prod : 0 < c.q * (2 * c.dLoop - 19 * c.step_h) := by
      rw [h_key]
      linarith
    have h_diff : 0 < 2 * c.dLoop - 19 * c.step_h :=
      (mul_pos_iff_of_pos_left hq_pos).mp h_prod
    linarith

/-- Cleared ordered-ring inequality certifying `2 * dLoop > 19 * step_h` (i.e. Hecke logarithmic
elasticity `d_q / h_q > 19 / 2`) across the rational substrate enclosure `1 < q` and
`108 * (q - 1) < 12` (equivalently `9 * (q - 1) < 1`, covering `[1, 10 / 9)` including `q₀`),
without float literals or field division. -/
theorem hecke_lever_arm_gt_nine
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : QCarrier R) (hq_gt_one : 1 < c.q) (hq_window : 108 * (c.q - 1) < 12) :
    2 * c.dLoop > 19 * c.step_h := by
  have hq_pos : 0 < c.q := lt_trans zero_lt_one hq_gt_one
  have h9q : 9 * c.q < 10 := by linarith
  have h9q_pos : 0 < 9 * c.q := mul_pos (by norm_num) hq_pos
  have h81q2 : (9 * c.q) * (9 * c.q) < 10 * 10 :=
    mul_lt_mul'' h9q h9q (le_of_lt h9q_pos) (le_of_lt h9q_pos)
  have h17 : 17 * c.q ^ 2 < 21 := by
    have h_expand : (9 * c.q) * (9 * c.q) = 81 * c.q ^ 2 := by ring
    rw [h_expand] at h81q2
    linarith
  exact (hecke_lever_arm_gt_nine_iff c hq_pos).mpr h17

/-- Power rule for the logarithmic Euler lift: `((q, 1 * q) ^ n) = (q ^ n, n • q ^ n)`. -/
theorem eulerLog_pow {R : Type u} [CommRing R] (q : R) :
    ∀ n : ℕ, (⟨q, 1 * q⟩ : DualNumber R) ^ n = ⟨q ^ n, n • (q ^ n)⟩
  | 0 => by
      ext <;> simp
  | n + 1 => by
      rw [DualNumber.pow_succ_eq, eulerLog_pow q n]
      ext
      · simp [pow_succ]
      · simp [pow_succ, nsmul_eq_mul]
        ring

/-- Spin-orbit / ribbon-twist elasticity law: under the logarithmic Euler derivation `D_ln`,
the odd spin-orbit monomial `q ^ (2 * ℓ + 1)` carries exact integer elasticity `2 * ℓ + 1`. -/
theorem ribbon_twist_spin_orbit_elasticity
    {R : Type u} [CommRing R] (c : QCarrier R) (ℓ : ℕ) :
    ((eulerLogLift c).q ^ (2 * ℓ + 1)).der = (2 * ℓ + 1) • (c.q ^ (2 * ℓ + 1)) := by
  have h := eulerLog_pow c.q (2 * ℓ + 1)
  exact congrArg DualNumber.der h

/-- **Conformal lapse cancellation versus differential `q`-elasticity persistence.**
For any conformal/gravitational metric lapse jet `L : DualNumber R` (with arbitrary value `L.val`
and arbitrary throat lapse gradient `L.der`) multiplying two co-spatial spectral lines
`E₁ = (e₁, κ₁ * e₁)` and `E₂ = (e₂, κ₂ * e₂)`:
1. `L.val` factors identically out of co-spatial transition cross-comparisons against any
   observer reference frame `(L_ref, e₁_ref, e₂_ref)` and cancels identically in `(L * E₁).val * e₂`;
2. `L.der` cancels identically out of the cleared logarithmic ratio derivative
   `DualNumber.logWronskian (L * E₁) (L * E₂) = L.val ^ 2 * e₁ * e₂ * (κ₁ - κ₂)`, so differential
   `q`-elasticity `κ₁ - κ₂` persists unimpeded by metric redshift. -/
theorem conformal_lapse_cancels_on_ratios_not_q
    {R : Type u} [CommRing R]
    (L : DualNumber R) (L_ref e₁ e₂ e₁_ref e₂_ref κ₁ κ₂ : R) :
    let E₁ : DualNumber R := ⟨e₁, κ₁ * e₁⟩
    let E₂ : DualNumber R := ⟨e₂, κ₂ * e₂⟩
    (L * E₁).val * (L_ref * e₂_ref) - (L * E₂).val * (L_ref * e₁_ref) =
        (L.val * L_ref) * (e₁ * e₂_ref - e₂ * e₁_ref) ∧
      DualNumber.logWronskian (L * E₁) (L * E₂) =
        L.val ^ 2 * e₁ * e₂ * (κ₁ - κ₂) := by
  constructor
  · dsimp
    ring
  · dsimp [DualNumber.logWronskian]
    ring

/-- Ordered-ring non-vanishing corollary: whenever `L.val ≠ 0`, `0 < e₁`, `0 < e₂`, and `κ₂ < κ₁`,
the co-spatial logarithmic ratio Wronskian is strictly positive regardless of `L.der`. -/
theorem conformal_lapse_differential_wronskian_pos
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (L : DualNumber R) {e₁ e₂ κ₁ κ₂ : R}
    (hL : L.val ≠ 0) (he₁ : 0 < e₁) (he₂ : 0 < e₂) (hκ : κ₂ < κ₁) :
    0 < DualNumber.logWronskian (L * ⟨e₁, κ₁ * e₁⟩) (L * ⟨e₂, κ₂ * e₂⟩) := by
  have h_eq := (conformal_lapse_cancels_on_ratios_not_q L 1 e₁ e₂ 1 1 κ₁ κ₂).2
  rw [h_eq]
  have hL2 : 0 < L.val ^ 2 := by
    rcases lt_or_gt_of_ne hL with hneg | hpos
    · have : 0 < (-L.val) * (-L.val) := mul_pos (neg_pos.mpr hneg) (neg_pos.mpr hneg)
      simpa [sq] using this
    · simpa [sq] using mul_pos hpos hpos
  exact mul_pos (mul_pos (mul_pos hL2 he₁) he₂) (sub_pos.mpr hκ)

/-! ## 3. Gabriel's-Horn Throat Volume Bound & Three-Phase Balmer Cascade -/

private theorem mul_sum_range {R : Type u} [CommRing R] (b : R) (f : ℕ → R) :
    ∀ K : ℕ, b * (∑ m ∈ Finset.range K, f m) = ∑ m ∈ Finset.range K, b * f m
  | 0 => by simp
  | K + 1 => by
      rw [Finset.sum_range_succ, Finset.sum_range_succ, mul_add, mul_sum_range b f K]

/-- Cleared geometric-series telescoping identity over any `[CommRing R]`:
`(b - a) * ∑_{m < K} a^m * b^(K - 1 - m) = b^K - a^K`. -/
theorem geom_series_cleared {R : Type u} [CommRing R] (a b : R) :
    ∀ K : ℕ, (b - a) * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m)) = b ^ K - a ^ K
  | 0 => by
      simp
  | K + 1 => by
      have h_split :
          (∑ m ∈ Finset.range (K + 1), a ^ m * b ^ (K - m)) =
            b * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m)) + a ^ K := by
        rw [Finset.sum_range_succ, mul_sum_range]
        have h_congr :
            (∑ m ∈ Finset.range K, a ^ m * b ^ (K - m)) =
              ∑ m ∈ Finset.range K, b * (a ^ m * b ^ (K - 1 - m)) := by
          refine Finset.sum_congr rfl ?_
          intro m hm
          have hm_lt : m < K := Finset.mem_range.mp hm
          have h_exp : K - m = (K - 1 - m) + 1 := by omega
          rw [h_exp, pow_succ]
          ring
        rw [h_congr, Nat.sub_self, pow_zero, mul_one]
      have h_sub : K + 1 - 1 = K := Nat.add_sub_cancel K 1
      simp only [h_sub]
      rw [h_split]
      calc
        (b - a) * (b * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m)) + a ^ K)
            = b * ((b - a) * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m))) + (b - a) * a ^ K := by
              ring
        _ = b * (b ^ K - a ^ K) + (b - a) * a ^ K := by
              rw [geom_series_cleared a b K]
        _ = b ^ (K + 1) - a ^ (K + 1) := by
              rw [pow_succ, pow_succ]
              ring

/-- **Gabriel's-horn finite volume versus unbounded throat depth.**
For shell cross-section contraction `0 < a < b`, positive axial step `0 < step`, and shell count
`1 ≤ K`:
1. The cleared cumulative horn volume satisfies
   `(b - a) * ∑_{m < K} a^m * b^(K - 1 - m) = b^K - a^K < b^K` (uniformly bounded by `b / (b - a)`
   in ratio form);
2. The cumulative axial throat depth `∑_{m < K} step = K • step` grows linearly with `K`, strictly
   exceeding `N • step` for every `N < K`. -/
theorem gabriels_horn_finite_volume_unbounded_depth
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b step : R} (ha : 0 < a) (hab : a < b) (hstep : 0 < step)
    {K : ℕ} (_hK : 1 ≤ K) :
    (b - a) * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m)) = b ^ K - a ^ K ∧
      (b - a) * (∑ m ∈ Finset.range K, a ^ m * b ^ (K - 1 - m)) < b ^ K ∧
      (∑ _m ∈ Finset.range K, step) = K • step ∧
      ∀ N : ℕ, N < K → N • step < (∑ _m ∈ Finset.range K, step) := by
  have h_eq := geom_series_cleared a b K
  have haK : 0 < a ^ K := pow_pos ha K
  have h_depth : (∑ _m ∈ Finset.range K, step) = K • step := by
    simp
  refine ⟨h_eq, ?_, h_depth, ?_⟩
  · rw [h_eq]
    linarith
  · intro N hNK
    rw [h_depth]
    obtain ⟨d, hd_pos, rfl⟩ : ∃ d : ℕ, 0 < d ∧ K = N + d :=
      ⟨K - N, Nat.sub_pos_of_lt hNK, (Nat.add_sub_of_le (Nat.le_of_lt hNK)).symm⟩
    rw [add_nsmul]
    have hd_step : 0 < d • step := nsmul_pos hstep (Nat.ne_of_gt hd_pos)
    linarith

/-- Three-phase `L_{-1}` down-conversion flux accounting across Phase 1 (relaxed outer rim),
Phase 2 (steep `q`-gradient Balmer-edge cusp), and Phase 3 (deep Gabriel's-horn throat),
with zero dust absorption. -/
structure ThreePhaseBalmerCascade (R : Type u) [CommRing R] where
  /-- Incident blue-side UV / super-Balmer continuum flux entering Phase 2. -/
  blueIn : R
  /-- Incident red-side Balmer / optical continuum and line flux entering Phase 2. -/
  redIn : R
  /-- Incident low-frequency soft-step flux entering Phase 2. -/
  softIn : R
  /-- Phase-2 Balmer-edge cusp transfer into the red-side Balmer channel. -/
  δ₂Red : R
  /-- Phase-2 Balmer-edge cusp transfer into soft-step modes. -/
  δ₂Soft : R
  /-- Phase-3 deep-throat `L_{-1}` cascade transfer into the red-side Balmer channel. -/
  δ₃Red : R
  /-- Phase-3 deep-throat `L_{-1}` cascade transfer into soft-step modes. -/
  δ₃Soft : R

namespace ThreePhaseBalmerCascade

variable {R : Type u} [CommRing R]

/-- Emergent blue-side UV flux after Phase-2 and Phase-3 `L_{-1}` down-conversion. -/
def blueOut (c : ThreePhaseBalmerCascade R) : R :=
  c.blueIn - (c.δ₂Red + c.δ₂Soft) - (c.δ₃Red + c.δ₃Soft)

/-- Emergent red-side Balmer/optical flux amplified by the `L_{-1}` cascade. -/
def redOut (c : ThreePhaseBalmerCascade R) : R :=
  c.redIn + c.δ₂Red + c.δ₃Red

/-- Emergent soft-step companion flux after the `L_{-1}` cascade. -/
def softOut (c : ThreePhaseBalmerCascade R) : R :=
  c.softIn + c.δ₂Soft + c.δ₃Soft

end ThreePhaseBalmerCascade

/-- **Three-phase Balmer bolometric conservation & dust-free V-shape amplification.**
Across the Phase-1 → Phase-2 → Phase-3 `L_{-1}` down-conversion cascade:
1. Total three-channel bolometric flux is conserved identically (`blueOut + redOut + softOut =
   blueIn + redIn + softIn`, zero dust extinction);
2. Whenever `0 ≤ δ₂Soft`, `0 ≤ δ₃Soft`, and `0 < δ₂Red + δ₃Red`, the emergent spectrum exhibits
   simultaneous blue-side Balmer-edge depletion (`blueOut < blueIn`) and red-side Balmer flux
   amplification (`redIn < redOut`). -/
theorem three_phase_balmer_flux_conservation
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : ThreePhaseBalmerCascade R)
    (h_soft₂ : 0 ≤ c.δ₂Soft) (h_soft₃ : 0 ≤ c.δ₃Soft)
    (h_red_pos : 0 < c.δ₂Red + c.δ₃Red) :
    c.blueOut + c.redOut + c.softOut = c.blueIn + c.redIn + c.softIn ∧
      c.blueOut < c.blueIn ∧
      c.redIn < c.redOut := by
  refine ⟨?_, ?_, ?_⟩
  · unfold ThreePhaseBalmerCascade.blueOut ThreePhaseBalmerCascade.redOut
      ThreePhaseBalmerCascade.softOut
    ring
  · unfold ThreePhaseBalmerCascade.blueOut
    linarith
  · unfold ThreePhaseBalmerCascade.redOut
    linarith

/-- Master Stage-`T2` package combining Euler-log skein duality, the `> 19 / 2` Hecke lever-arm
inequality, conformal lapse cancellation on co-spatial transition ratios, and Gabriel's-horn
finite-volume / dust-free V-shape Balmer conservation (`thm:gabriels-horn-differential-redshift`). -/
theorem gabriels_horn_differential_redshift_package
    {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : QCarrier R) (hq_gt_one : 1 < c.q) (hq_window : 108 * (c.q - 1) < 12)
    (L : DualNumber R) (e₁ e₂ κ₁ κ₂ : R)
    (cas : ThreePhaseBalmerCascade R)
    (h_soft₂ : 0 ≤ cas.δ₂Soft) (h_soft₃ : 0 ≤ cas.δ₃Soft)
    (h_red_pos : 0 < cas.δ₂Red + cas.δ₃Red) :
    ((eulerLogLift c).step_h.der = c.dLoop ∧ (eulerLogLift c).dLoop.der = c.step_h) ∧
      2 * c.dLoop > 19 * c.step_h ∧
      DualNumber.logWronskian (L * ⟨e₁, κ₁ * e₁⟩) (L * ⟨e₂, κ₂ * e₂⟩) =
        L.val ^ 2 * e₁ * e₂ * (κ₁ - κ₂) ∧
      (cas.blueOut + cas.redOut + cas.softOut = cas.blueIn + cas.redIn + cas.softIn ∧
        cas.blueOut < cas.blueIn ∧ cas.redIn < cas.redOut) := by
  have h_duality := eulerLog_skein_duality c
  refine ⟨⟨h_duality.1, h_duality.2.1⟩, hecke_lever_arm_gt_nine c hq_gt_one hq_window, ?_, ?_⟩
  · exact (conformal_lapse_cancels_on_ratios_not_q L 1 e₁ e₂ 1 1 κ₁ κ₂).2
  · exact three_phase_balmer_flux_conservation cas h_soft₂ h_soft₃ h_red_pos

end QOU.Observations.GabrielsHornDifferentialRedshift
