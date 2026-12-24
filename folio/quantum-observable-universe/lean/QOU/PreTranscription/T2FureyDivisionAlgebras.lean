import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Ring.Basic

/-!
# `QOU.PreTranscription.T2FureyDivisionAlgebras` — `ℂ`, `ℍ`, `𝕆` over a commutative ring, Furey conventions

Ring-first records for the division algebras in the conventions of Furey–Hughes
(arXiv 2210.10126, 2409.17948) and Furey (2607.18450):

* quaternions `ε_m ε_n = −δ_mn + ε_mnp ε_p`;
* octonions `e_i e_j = −δ_ij + f_ijk e_k` with `f_ijk = 1` on `ijk ∈ {124, 235, 346, 457, 561, 672, 713}`.

Built by Cayley–Dickson doubling: `Cpx R ≅ CD(R)`, `Quat R ≅ CD(Cpx R)`, `Oct R ≅ CD(Quat R)`
with `(a,b)(c,d) = (ac − d̄ b, da + b c̄)` (`toCD_mul` theorems: explicit signed relabelling
`e₃ ↦ ℓ`, `e₄ ↦ k`, `e₅ ↦ jℓ`, `e₆ ↦ −kℓ`, `e₇ ↦ iℓ`).

Proved identities (all `ring` per component, over any `CommRing R`):
alternativity, flexibility, `conj` anti-multiplicative, norm multiplicative; the Clifford relations
of left multiplications; `L_{e₁}⋯L_{e₆} = L_{e₇}` and `R_{e₁}⋯R_{e₆} = −R_{e₇}` (2210.10126 §2.2);
`2R_{e_i} = −L_i + L_{i+1,i+3} + L_{i+2,i+6} + L_{i+4,i+5}` for all `i` (2210 eq. (3), 2607 §3.3);
quaternionic volume elements and the `Cl(3,1)` generators of `B_ℍ` (2607 §4).
-/

namespace QOU.PreTranscription.T2FureyDivisionAlgebras

variable {R : Type*} [CommRing R]

/-! ## Records -/

@[ext] structure Cpx (R : Type*) where
  x0 : R
  x1 : R
deriving DecidableEq

@[ext] structure Quat (R : Type*) where
  x0 : R
  x1 : R
  x2 : R
  x3 : R
deriving DecidableEq

/-- Octonion with Furey indices: `x0 + Σ xᵢ eᵢ`. -/
@[ext] structure Oct (R : Type*) where
  x0 : R
  x1 : R
  x2 : R
  x3 : R
  x4 : R
  x5 : R
  x6 : R
  x7 : R
deriving DecidableEq

namespace Cpx
instance : Add (Cpx R) := ⟨fun x y => ⟨x.x0 + y.x0, x.x1 + y.x1⟩⟩
instance : Sub (Cpx R) := ⟨fun x y => ⟨x.x0 - y.x0, x.x1 - y.x1⟩⟩
instance : Neg (Cpx R) := ⟨fun x => ⟨-x.x0, -x.x1⟩⟩
instance : Mul (Cpx R) := ⟨fun x y => ⟨x.x0 * y.x0 - x.x1 * y.x1, x.x0 * y.x1 + x.x1 * y.x0⟩⟩
def conj (x : Cpx R) : Cpx R := ⟨x.x0, -x.x1⟩
def i : Cpx R := ⟨0, 1⟩
theorem mul_def (x y : Cpx R) : x * y = ⟨x.x0 * y.x0 - x.x1 * y.x1, x.x0 * y.x1 + x.x1 * y.x0⟩ := rfl
theorem add_def (x y : Cpx R) : x + y = ⟨x.x0 + y.x0, x.x1 + y.x1⟩ := rfl
theorem sub_def (x y : Cpx R) : x - y = ⟨x.x0 - y.x0, x.x1 - y.x1⟩ := rfl
theorem neg_def (x : Cpx R) : -x = ⟨-x.x0, -x.x1⟩ := rfl
/-- `ℂ` is commutative: `L_c = R_c` elementwise (2607.18450 §3.3). -/
theorem mul_comm' (x y : Cpx R) : x * y = y * x := by ext <;> simp [mul_def] <;> ring
theorem i_sq : (i : Cpx R) * i = ⟨-1, 0⟩ := by ext <;> simp [mul_def, i]
end Cpx

namespace Quat
instance : Add (Quat R) := ⟨fun x y => ⟨x.x0 + y.x0, x.x1 + y.x1, x.x2 + y.x2, x.x3 + y.x3⟩⟩
instance : Sub (Quat R) := ⟨fun x y => ⟨x.x0 - y.x0, x.x1 - y.x1, x.x2 - y.x2, x.x3 - y.x3⟩⟩
instance : Neg (Quat R) := ⟨fun x => ⟨-x.x0, -x.x1, -x.x2, -x.x3⟩⟩
instance : Mul (Quat R) := ⟨fun x y =>
  ⟨x.x0 * y.x0 - x.x1 * y.x1 - x.x2 * y.x2 - x.x3 * y.x3,
   x.x0 * y.x1 + x.x1 * y.x0 + x.x2 * y.x3 - x.x3 * y.x2,
   x.x0 * y.x2 - x.x1 * y.x3 + x.x2 * y.x0 + x.x3 * y.x1,
   x.x0 * y.x3 + x.x1 * y.x2 - x.x2 * y.x1 + x.x3 * y.x0⟩⟩
theorem mul_def (x y : Quat R) : x * y =
  ⟨x.x0 * y.x0 - x.x1 * y.x1 - x.x2 * y.x2 - x.x3 * y.x3,
   x.x0 * y.x1 + x.x1 * y.x0 + x.x2 * y.x3 - x.x3 * y.x2,
   x.x0 * y.x2 - x.x1 * y.x3 + x.x2 * y.x0 + x.x3 * y.x1,
   x.x0 * y.x3 + x.x1 * y.x2 - x.x2 * y.x1 + x.x3 * y.x0⟩ := rfl
theorem add_def (x y : Quat R) : x + y = ⟨x.x0 + y.x0, x.x1 + y.x1, x.x2 + y.x2, x.x3 + y.x3⟩ := rfl
theorem sub_def (x y : Quat R) : x - y = ⟨x.x0 - y.x0, x.x1 - y.x1, x.x2 - y.x2, x.x3 - y.x3⟩ := rfl
theorem neg_def (x : Quat R) : -x = ⟨-x.x0, -x.x1, -x.x2, -x.x3⟩ := rfl
def conj (x : Quat R) : Quat R := ⟨x.x0, -x.x1, -x.x2, -x.x3⟩
def ofR (r : R) : Quat R := ⟨r, 0, 0, 0⟩
def one : Quat R := ⟨1, 0, 0, 0⟩
def ε1 : Quat R := ⟨0, 1, 0, 0⟩
def ε2 : Quat R := ⟨0, 0, 1, 0⟩
def ε3 : Quat R := ⟨0, 0, 0, 1⟩
def smul (r : R) (x : Quat R) : Quat R := ⟨r * x.x0, r * x.x1, r * x.x2, r * x.x3⟩
/-- the norm `x x̄`. -/
def nrm (x : Quat R) : R := x.x0 ^ 2 + x.x1 ^ 2 + x.x2 ^ 2 + x.x3 ^ 2

theorem mul_assoc' (x y z : Quat R) : x * y * z = x * (y * z) := by
  ext <;> simp [mul_def] <;> ring
theorem conj_mul (x y : Quat R) : conj (x * y) = conj y * conj x := by
  ext <;> simp [mul_def, conj] <;> ring
theorem nrm_mul (x y : Quat R) : nrm (x * y) = nrm x * nrm y := by
  simp [nrm, mul_def]; ring
theorem mul_conj (x : Quat R) : x * conj x = ofR (nrm x) := by
  ext <;> simp [mul_def, conj, ofR, nrm] <;> ring

/-- `L_ℍ` and `R_ℍ` commute (associativity): `B_ℍ ≅ L_ℍ ⊗ R_ℍ` is a commuting product. -/
theorem L_R_comm (a b x : Quat R) : a * (x * b) = (a * x) * b := (mul_assoc' a x b).symm

/-- Volume elements (2210 eq. (4), 2607 §4): `L_{ε₁} L_{ε₂} = L_{ε₃}`, `R_{ε₁} R_{ε₂} = −R_{ε₃}`. -/
theorem L1_L2 (x : Quat R) : ε1 * (ε2 * x) = ε3 * x := by
  ext <;> simp [mul_def, ε1, ε2, ε3]
theorem R1_R2 (x : Quat R) : (x * ε2) * ε1 = -(x * ε3) := by
  ext <;> simp [mul_def, neg_def, ε1, ε2, ε3]
theorem L_sq (x : Quat R) : ε1 * (ε1 * x) = -x ∧ ε2 * (ε2 * x) = -x ∧ ε3 * (ε3 * x) = -x := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [mul_def, neg_def, ε1, ε2, ε3]
theorem R_sq (x : Quat R) : (x * ε1) * ε1 = -x ∧ (x * ε2) * ε2 = -x ∧ (x * ε3) * ε3 = -x := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [mul_def, neg_def, ε1, ε2, ε3]

/-- `B_ℍ ≅ Cl(3,1)` (2607 §4): `γ_i = L_{ε₁} R_{ε_i}` (`i = 1,2,3`) square to `+1`, `γ₄ = L_{ε₂}` to `−1`,
they pairwise anticommute, and `γ₁γ₂γ₃γ₄ = −L_{ε₃}`. -/
def γ (k : Fin 4) (x : Quat R) : Quat R :=
  match k with
  | 0 => ε1 * (x * ε1)
  | 1 => ε1 * (x * ε2)
  | 2 => ε1 * (x * ε3)
  | 3 => ε2 * x

theorem γ_sq (x : Quat R) :
    γ 0 (γ 0 x) = x ∧ γ 1 (γ 1 x) = x ∧ γ 2 (γ 2 x) = x ∧ γ 3 (γ 3 x) = -x := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [γ, mul_def, neg_def, ε1, ε2, ε3]

theorem γ_anticomm (x : Quat R) :
    γ 0 (γ 1 x) = -(γ 1 (γ 0 x)) ∧ γ 0 (γ 2 x) = -(γ 2 (γ 0 x)) ∧ γ 0 (γ 3 x) = -(γ 3 (γ 0 x)) ∧
    γ 1 (γ 2 x) = -(γ 2 (γ 1 x)) ∧ γ 1 (γ 3 x) = -(γ 3 (γ 1 x)) ∧ γ 2 (γ 3 x) = -(γ 3 (γ 2 x)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;> simp [γ, mul_def, neg_def, ε1, ε2, ε3] <;> ring

theorem γ_vol (x : Quat R) : γ 0 (γ 1 (γ 2 (γ 3 x))) = -(ε3 * x) := by
  ext <;> simp [γ, mul_def, neg_def, ε1, ε2, ε3] <;> ring

/-- Elementwise `L_a ≠ R_a` unless `a` is real (2607 §3.3), when `2` is regular. -/
theorem L_eq_R_iff (h2 : ∀ z : R, 2 * z = 0 → z = 0) (a : Quat R) :
    (∀ x : Quat R, a * x = x * a) ↔ a.x1 = 0 ∧ a.x2 = 0 ∧ a.x3 = 0 := by
  constructor
  · intro h
    have h1 := congrArg Quat.x2 (h ε1); have h2' := congrArg Quat.x3 (h ε2)
    have h3 := congrArg Quat.x1 (h ε3)
    simp [mul_def, ε1, ε2, ε3] at h1 h2' h3
    exact ⟨h2 _ (by linear_combination h2'), h2 _ (by linear_combination h3), h2 _ (by linear_combination h1)⟩
  · rintro ⟨h1, h2', h3⟩ x; ext <;> simp [mul_def, h1, h2', h3] <;> ring

/-- `L_ℍ ∩ R_ℍ = ℝ` (2607 §3.3): if `L_a = R_b` then `a = b` is real (`2` regular). -/
theorem L_eq_R'_iff (h2 : ∀ z : R, 2 * z = 0 → z = 0) (a b : Quat R) (h : ∀ x : Quat R, a * x = x * b) :
    a = b ∧ a.x1 = 0 ∧ a.x2 = 0 ∧ a.x3 = 0 := by
  have h0 := h one
  have hab : a = b := by
    have e1 : a * one = a := by ext <;> simp [mul_def, one]
    have e2 : one * b = b := by ext <;> simp [mul_def, one]
    rw [e1, e2] at h0; exact h0
  subst hab
  exact ⟨rfl, (L_eq_R_iff h2 a).1 h⟩

/-- Post-Higgs idempotents (2607 §6.3): `x ↦ ε₃ x ε₃` is `−1` on `span{1, ε₃}` and `+1` on
`span{ε₁, ε₂}`, so `2P_{ℍ₁} = 1 − L_{ε₃}R_{ε₃}` projects (times 2) onto the neutral Cartan plane. -/
theorem L3R3_apply (x : Quat R) : ε3 * (x * ε3) = ⟨-x.x0, x.x1, x.x2, -x.x3⟩ := by
  ext <;> simp [mul_def, ε3]

end Quat

namespace Oct
instance : Add (Oct R) := ⟨fun x y => ⟨x.x0 + y.x0, x.x1 + y.x1, x.x2 + y.x2, x.x3 + y.x3,
  x.x4 + y.x4, x.x5 + y.x5, x.x6 + y.x6, x.x7 + y.x7⟩⟩
instance : Neg (Oct R) := ⟨fun x => ⟨-x.x0, -x.x1, -x.x2, -x.x3, -x.x4, -x.x5, -x.x6, -x.x7⟩⟩
instance : Sub (Oct R) := ⟨fun x y => ⟨x.x0 - y.x0, x.x1 - y.x1, x.x2 - y.x2, x.x3 - y.x3,
  x.x4 - y.x4, x.x5 - y.x5, x.x6 - y.x6, x.x7 - y.x7⟩⟩
instance : Mul (Oct R) := ⟨fun x y =>
  ⟨x.x0 * y.x0 - x.x1 * y.x1 - x.x2 * y.x2 - x.x3 * y.x3 - x.x4 * y.x4 - x.x5 * y.x5 - x.x6 * y.x6 - x.x7 * y.x7,
   x.x0 * y.x1 + x.x1 * y.x0 + x.x2 * y.x4 + x.x3 * y.x7 - x.x4 * y.x2 + x.x5 * y.x6 - x.x6 * y.x5 - x.x7 * y.x3,
   x.x0 * y.x2 - x.x1 * y.x4 + x.x2 * y.x0 + x.x3 * y.x5 + x.x4 * y.x1 - x.x5 * y.x3 + x.x6 * y.x7 - x.x7 * y.x6,
   x.x0 * y.x3 - x.x1 * y.x7 - x.x2 * y.x5 + x.x3 * y.x0 + x.x4 * y.x6 + x.x5 * y.x2 - x.x6 * y.x4 + x.x7 * y.x1,
   x.x0 * y.x4 + x.x1 * y.x2 - x.x2 * y.x1 - x.x3 * y.x6 + x.x4 * y.x0 + x.x5 * y.x7 + x.x6 * y.x3 - x.x7 * y.x5,
   x.x0 * y.x5 - x.x1 * y.x6 + x.x2 * y.x3 - x.x3 * y.x2 - x.x4 * y.x7 + x.x5 * y.x0 + x.x6 * y.x1 + x.x7 * y.x4,
   x.x0 * y.x6 + x.x1 * y.x5 - x.x2 * y.x7 + x.x3 * y.x4 - x.x4 * y.x3 - x.x5 * y.x1 + x.x6 * y.x0 + x.x7 * y.x2,
   x.x0 * y.x7 + x.x1 * y.x3 + x.x2 * y.x6 - x.x3 * y.x1 + x.x4 * y.x5 - x.x5 * y.x4 - x.x6 * y.x2 + x.x7 * y.x0⟩⟩
theorem mul_def (x y : Oct R) : x * y =
  ⟨x.x0 * y.x0 - x.x1 * y.x1 - x.x2 * y.x2 - x.x3 * y.x3 - x.x4 * y.x4 - x.x5 * y.x5 - x.x6 * y.x6 - x.x7 * y.x7,
   x.x0 * y.x1 + x.x1 * y.x0 + x.x2 * y.x4 + x.x3 * y.x7 - x.x4 * y.x2 + x.x5 * y.x6 - x.x6 * y.x5 - x.x7 * y.x3,
   x.x0 * y.x2 - x.x1 * y.x4 + x.x2 * y.x0 + x.x3 * y.x5 + x.x4 * y.x1 - x.x5 * y.x3 + x.x6 * y.x7 - x.x7 * y.x6,
   x.x0 * y.x3 - x.x1 * y.x7 - x.x2 * y.x5 + x.x3 * y.x0 + x.x4 * y.x6 + x.x5 * y.x2 - x.x6 * y.x4 + x.x7 * y.x1,
   x.x0 * y.x4 + x.x1 * y.x2 - x.x2 * y.x1 - x.x3 * y.x6 + x.x4 * y.x0 + x.x5 * y.x7 + x.x6 * y.x3 - x.x7 * y.x5,
   x.x0 * y.x5 - x.x1 * y.x6 + x.x2 * y.x3 - x.x3 * y.x2 - x.x4 * y.x7 + x.x5 * y.x0 + x.x6 * y.x1 + x.x7 * y.x4,
   x.x0 * y.x6 + x.x1 * y.x5 - x.x2 * y.x7 + x.x3 * y.x4 - x.x4 * y.x3 - x.x5 * y.x1 + x.x6 * y.x0 + x.x7 * y.x2,
   x.x0 * y.x7 + x.x1 * y.x3 + x.x2 * y.x6 - x.x3 * y.x1 + x.x4 * y.x5 - x.x5 * y.x4 - x.x6 * y.x2 + x.x7 * y.x0⟩ := rfl
theorem add_def (x y : Oct R) : x + y = ⟨x.x0 + y.x0, x.x1 + y.x1, x.x2 + y.x2, x.x3 + y.x3,
  x.x4 + y.x4, x.x5 + y.x5, x.x6 + y.x6, x.x7 + y.x7⟩ := rfl
theorem neg_def (x : Oct R) : -x = ⟨-x.x0, -x.x1, -x.x2, -x.x3, -x.x4, -x.x5, -x.x6, -x.x7⟩ := rfl
theorem sub_def (x y : Oct R) : x - y = ⟨x.x0 - y.x0, x.x1 - y.x1, x.x2 - y.x2, x.x3 - y.x3,
  x.x4 - y.x4, x.x5 - y.x5, x.x6 - y.x6, x.x7 - y.x7⟩ := rfl
def conj (x : Oct R) : Oct R := ⟨x.x0, -x.x1, -x.x2, -x.x3, -x.x4, -x.x5, -x.x6, -x.x7⟩
def nrm (x : Oct R) : R := x.x0^2 + x.x1^2 + x.x2^2 + x.x3^2 + x.x4^2 + x.x5^2 + x.x6^2 + x.x7^2
def ofR (r : R) : Oct R := ⟨r, 0, 0, 0, 0, 0, 0, 0⟩
def one : Oct R := ofR 1
def e1 : Oct R := ⟨0, 1, 0, 0, 0, 0, 0, 0⟩
def e2 : Oct R := ⟨0, 0, 1, 0, 0, 0, 0, 0⟩
def e3 : Oct R := ⟨0, 0, 0, 1, 0, 0, 0, 0⟩
def e4 : Oct R := ⟨0, 0, 0, 0, 1, 0, 0, 0⟩
def e5 : Oct R := ⟨0, 0, 0, 0, 0, 1, 0, 0⟩
def e6 : Oct R := ⟨0, 0, 0, 0, 0, 0, 1, 0⟩
def e7 : Oct R := ⟨0, 0, 0, 0, 0, 0, 0, 1⟩
/-- Real part `⟨x⟩`. -/
def re (x : Oct R) : R := x.x0

theorem left_alt (x y : Oct R) : x * (x * y) = (x * x) * y := by ext <;> simp [mul_def] <;> ring
theorem right_alt (x y : Oct R) : (y * x) * x = y * (x * x) := by ext <;> simp [mul_def] <;> ring
theorem flexible (x y : Oct R) : (x * y) * x = x * (y * x) := by ext <;> simp [mul_def] <;> ring
theorem conj_mul (x y : Oct R) : conj (x * y) = conj y * conj x := by
  ext <;> simp [mul_def, conj] <;> ring
theorem nrm_mul (x y : Oct R) : nrm (x * y) = nrm x * nrm y := by simp [nrm, mul_def]; ring
theorem mul_conj (x : Oct R) : x * conj x = ofR (nrm x) := by
  ext <;> simp [mul_def, conj, ofR, nrm] <;> ring

/-- Index cycling and doubling symmetries of the Furey table (2409.17948 §2.1) hold by construction
of `f_ijk` on `{(i, i+1, i+3)}`: e.g. `e₁e₂ = e₄ ⇒ e₂e₃ = e₅`, `e₂e₄ = e₁`. -/
theorem table_samples : (e1 : Oct R) * e2 = e4 ∧ (e2 : Oct R) * e3 = e5 ∧ (e2 : Oct R) * e4 = e1 ∧
    (e7 : Oct R) * e1 = e3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [mul_def, e1, e2, e3, e4, e5, e7]

/-- Clifford relations of left multiplications: `L_a L_b + L_b L_a = −2⟨a,b⟩`, for imaginary units. -/
theorem L_clifford (a b x : Oct R) (ha : a.x0 = 0) (hb : b.x0 = 0) :
    a * (b * x) + b * (a * x) = ofR (-2 * (a.x1*b.x1 + a.x2*b.x2 + a.x3*b.x3 + a.x4*b.x4 + a.x5*b.x5
      + a.x6*b.x6 + a.x7*b.x7)) * x := by
  ext <;> simp [mul_def, add_def, ofR, ha, hb] <;> ring

/-- **2210.10126 §2.2**: `L_{e₁}L_{e₂}L_{e₃}L_{e₄}L_{e₅}L_{e₆} = L_{e₇}` (volume element of `Cl(0,6)`). -/
theorem L_vol (x : Oct R) : e1 * (e2 * (e3 * (e4 * (e5 * (e6 * x))))) = e7 * x := by
  ext <;> simp [mul_def, e1, e2, e3, e4, e5, e6, e7]

/-- The "analogous statement" for right multiplication holds **with a sign**:
`R_{e₁}R_{e₂}⋯R_{e₆} = −R_{e₇}` (consistent with `ω = −R_{e₇}` in 2607.18450 §4). -/
theorem R_vol (x : Oct R) : (((((x * e6) * e5) * e4) * e3) * e2) * e1 = -(x * e7) := by
  ext <;> simp [mul_def, neg_def, e1, e2, e3, e4, e5, e6, e7]

theorem L7_sq (x : Oct R) : e7 * (e7 * x) = -x := by ext <;> simp [mul_def, neg_def, e7]
theorem R7_sq (x : Oct R) : (x * e7) * e7 = -x := by ext <;> simp [mul_def, neg_def, e7]
/-- `L_{e₇}` and `R_{e₇}` commute (flexibility). -/
theorem L7_R7 (x : Oct R) : e7 * (x * e7) = (e7 * x) * e7 := (flexible e7 x).symm

/-- **2210 eq. (3) / 2607 §3.3**: `R_i = ½(−L_i + L_{i+1,i+3} + L_{i+2,i+6} + L_{i+4,i+5})`, all seven `i`
(indices mod 7), stated without `½`. -/
theorem two_R_e1 (x : Oct R) :
    x * e1 + x * e1 = -(e1 * x) + e2 * (e4 * x) + e3 * (e7 * x) + e5 * (e6 * x) := by
  ext <;> simp [mul_def, e1, e2, e3, e4, e5, e6, e7, add_def, neg_def] <;> ring

theorem two_R_e2 (x : Oct R) :
    x * e2 + x * e2 = -(e2 * x) + e3 * (e5 * x) + e4 * (e1 * x) + e6 * (e7 * x) := by
  ext <;> simp [mul_def, e2, e3, e4, e5, e6, e7, e1, add_def, neg_def] <;> ring

theorem two_R_e3 (x : Oct R) :
    x * e3 + x * e3 = -(e3 * x) + e4 * (e6 * x) + e5 * (e2 * x) + e7 * (e1 * x) := by
  ext <;> simp [mul_def, e3, e4, e5, e6, e7, e1, e2, add_def, neg_def] <;> ring

theorem two_R_e4 (x : Oct R) :
    x * e4 + x * e4 = -(e4 * x) + e5 * (e7 * x) + e6 * (e3 * x) + e1 * (e2 * x) := by
  ext <;> simp [mul_def, e4, e5, e6, e7, e1, e2, e3, add_def, neg_def] <;> ring

theorem two_R_e5 (x : Oct R) :
    x * e5 + x * e5 = -(e5 * x) + e6 * (e1 * x) + e7 * (e4 * x) + e2 * (e3 * x) := by
  ext <;> simp [mul_def, e5, e6, e7, e1, e2, e3, e4, add_def, neg_def] <;> ring

theorem two_R_e6 (x : Oct R) :
    x * e6 + x * e6 = -(e6 * x) + e7 * (e2 * x) + e1 * (e5 * x) + e3 * (e4 * x) := by
  ext <;> simp [mul_def, e6, e7, e1, e2, e3, e4, e5, add_def, neg_def] <;> ring

theorem two_R_e7 (x : Oct R) :
    x * e7 + x * e7 = -(e7 * x) + e1 * (e3 * x) + e2 * (e6 * x) + e4 * (e5 * x) := by
  ext <;> simp [mul_def, e7, e1, e2, e3, e4, e5, e6, add_def, neg_def] <;> ring

/-- Conversely `L_𝕆 ⊆ R_𝕆` ("by symmetry", 2607 §3.3): `2L_i = −R_i − R_{i+1}R_{i+3} − R_{i+2}R_{i+6} − R_{i+4}R_{i+5}`
(`R_a R_b x = (x e_b) e_a`), all seven `i`. -/
theorem two_L_e1 (x : Oct R) :
    e1 * x + e1 * x = -(x * e1) - (x * e4) * e2 - (x * e7) * e3 - (x * e6) * e5 := by
  ext <;> simp [mul_def, e1, e2, e4, e3, e7, e5, e6, add_def, neg_def, sub_def] <;> ring

theorem two_L_e2 (x : Oct R) :
    e2 * x + e2 * x = -(x * e2) - (x * e5) * e3 - (x * e1) * e4 - (x * e7) * e6 := by
  ext <;> simp [mul_def, e2, e3, e5, e4, e1, e6, e7, add_def, neg_def, sub_def] <;> ring

theorem two_L_e3 (x : Oct R) :
    e3 * x + e3 * x = -(x * e3) - (x * e6) * e4 - (x * e2) * e5 - (x * e1) * e7 := by
  ext <;> simp [mul_def, e3, e4, e6, e5, e2, e7, e1, add_def, neg_def, sub_def] <;> ring

theorem two_L_e4 (x : Oct R) :
    e4 * x + e4 * x = -(x * e4) - (x * e7) * e5 - (x * e3) * e6 - (x * e2) * e1 := by
  ext <;> simp [mul_def, e4, e5, e7, e6, e3, e1, e2, add_def, neg_def, sub_def] <;> ring

theorem two_L_e5 (x : Oct R) :
    e5 * x + e5 * x = -(x * e5) - (x * e1) * e6 - (x * e4) * e7 - (x * e3) * e2 := by
  ext <;> simp [mul_def, e5, e6, e1, e7, e4, e2, e3, add_def, neg_def, sub_def] <;> ring

theorem two_L_e6 (x : Oct R) :
    e6 * x + e6 * x = -(x * e6) - (x * e2) * e7 - (x * e5) * e1 - (x * e4) * e3 := by
  ext <;> simp [mul_def, e6, e7, e2, e1, e5, e3, e4, add_def, neg_def, sub_def] <;> ring

theorem two_L_e7 (x : Oct R) :
    e7 * x + e7 * x = -(x * e7) - (x * e3) * e1 - (x * e6) * e2 - (x * e5) * e4 := by
  ext <;> simp [mul_def, e7, e1, e3, e2, e6, e4, e5, add_def, neg_def, sub_def] <;> ring

/-- `L_ℍ`-type statement for `𝕆`: `L_a = R_a` elementwise only for real `a` (`2` regular). -/
theorem L_eq_R_iff (h2 : ∀ z : R, 2 * z = 0 → z = 0) (a : Oct R) :
    (∀ x : Oct R, a * x = x * a) ↔
      a.x1 = 0 ∧ a.x2 = 0 ∧ a.x3 = 0 ∧ a.x4 = 0 ∧ a.x5 = 0 ∧ a.x6 = 0 ∧ a.x7 = 0 := by
  constructor
  · intro h
    have c1 := congrArg Oct.x4 (h e2); have c2 := congrArg Oct.x4 (h e1)
    have c3 := congrArg Oct.x7 (h e1); have c4 := congrArg Oct.x2 (h e1)
    have c5 := congrArg Oct.x6 (h e1); have c6 := congrArg Oct.x5 (h e1)
    have c7 := congrArg Oct.x3 (h e1)
    simp [mul_def, e1, e2] at c1 c2 c3 c4 c5 c6 c7
    refine ⟨h2 _ ?_, h2 _ ?_, h2 _ ?_, h2 _ ?_, h2 _ ?_, h2 _ ?_, h2 _ ?_⟩
    · first | linear_combination c1 | linear_combination -c1
    · first | linear_combination c2 | linear_combination -c2
    · first | linear_combination c3 | linear_combination -c3
    · first | linear_combination c4 | linear_combination -c4
    · first | linear_combination c5 | linear_combination -c5
    · first | linear_combination c6 | linear_combination -c6
    · first | linear_combination c7 | linear_combination -c7
  · rintro ⟨h1, h2', h3, h4, h5, h6, h7⟩ x
    ext <;> simp [mul_def, h1, h2', h3, h4, h5, h6, h7] <;> ring

/-! ## Cayley–Dickson doubling -/
end Oct

/-- Cayley–Dickson product `(a,b)(c,d) = (ac − d̄ b, da + b c̄)`. -/
def cdMul {A : Type*} [Mul A] [Add A] [Sub A] (conj : A → A) (p q : A × A) : A × A :=
  (p.1 * q.1 - conj q.2 * p.2, q.2 * p.1 + p.2 * conj q.1)

/-- `ℂ = CD(R)`. -/
def Cpx.toCD (x : Cpx R) : R × R := (x.x0, x.x1)
theorem Cpx.toCD_mul (x y : Cpx R) : (x * y).toCD = cdMul id x.toCD y.toCD := by
  simp [Cpx.toCD, cdMul, Cpx.mul_def]; constructor <;> ring

/-- `ℍ = CD(ℂ)`: `x0 + x1 ε₁ + x2 ε₂ + x3 ε₃ ↦ (x0 + x1 i, x2 + x3 i)` (`ℓ = ε₂`). -/
def Quat.toCD (x : Quat R) : Cpx R × Cpx R := (⟨x.x0, x.x1⟩, ⟨x.x2, x.x3⟩)
theorem Quat.toCD_mul (x y : Quat R) : (x * y).toCD = cdMul Cpx.conj x.toCD y.toCD := by
  simp only [Quat.toCD, cdMul, Quat.mul_def, Cpx.mul_def, Cpx.conj, Cpx.add_def, Cpx.sub_def,
    Prod.mk.injEq, Cpx.mk.injEq]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> ring

/-- `𝕆 = CD(ℍ)` in Furey's labelling: `(x0 + x1ε₁ + x2ε₂ + x4ε₃, x3 + x7ε₁ + x5ε₂ − x6ε₃)`. -/
def Oct.toCD (x : Oct R) : Quat R × Quat R := (⟨x.x0, x.x1, x.x2, x.x4⟩, ⟨x.x3, x.x7, x.x5, -x.x6⟩)
theorem Oct.toCD_mul (x y : Oct R) : (x * y).toCD = cdMul Quat.conj x.toCD y.toCD := by
  simp only [Oct.toCD, cdMul, Oct.mul_def, Quat.mul_def, Quat.conj, Quat.add_def, Quat.sub_def,
    Prod.mk.injEq, Quat.mk.injEq]
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> ring
theorem Oct.toCD_injective : Function.Injective (Oct.toCD : Oct R → Quat R × Quat R) := by
  intro x y h
  simp only [Oct.toCD, Prod.mk.injEq, Quat.mk.injEq, neg_inj] at h
  ext <;> tauto

end QOU.PreTranscription.T2FureyDivisionAlgebras
