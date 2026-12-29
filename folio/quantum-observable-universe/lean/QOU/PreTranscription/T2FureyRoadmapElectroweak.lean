import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Furey's quaternionic reflection `*_H→` and the N12 electroweak carriers

Furey (2312.12377 §IV I, eq. (51)–(52), §V) inserts a quaternionic reflection
`*_H→ : L_{ε₁} ↦ −L_{ε₁}, L_{ε₂} ↦ −L_{ε₂}` between the pre-Higgs Standard Model and the
post-Higgs one; it "further breaks `W^±` away from `Z⁰`". In `T2FureyRoadmapNetwork` this is
`sm_H_ubz`: on `ℓ = Σ r_k b_k` (SM basis, `b₈ = 2L_{ε₁}s`, `b₉ = 2L_{ε₂}s`,
`b₁₀ = 2L_{ε₃}s`, `b₁₁ = 12 iY`) invariance on `Ψ_L` holds iff `r₈ = r₉ = 0`: exactly the
`W^±` directions die, `W³` and `Y` survive.

This file identifies `*_H→` on the electroweak doublet/bidoublet level, ring-first, on the
four-coefficient record `E2` (`End(V)`, `V = R²`; the same record as
`n12-bidoublet/T2N12BidoubletConjugation.lean`), with `R` any commutative ring containing
`ι`, `ι² = −1`:

* `qE` sends `ε_m ↦ −ι σ_m` (an algebra map on the unit basis, `qE_mul_*`), so
  `ε₃ ↦ diag(−ι, ι)` and `*_H→ = Ad(ε₃)` becomes `θ(a,b,c,d) = (a, −b, −c, d)` (`thetaH_eq`).
* `θ` is the **custodial action** `x ↦ g x adj(g)` of `g = diag(ι, −ι)` (`det g = 1`), i.e. the
  `SO(3)` rotation by `π` about the `T₃` axis (`theta_custodial`); it is also the Cartan torus
  action `Ad(diag(t, t⁻¹))` at `t = ι` (`theta_torus`), i.e. `θ = (−1)^{T₃}` on the
  adjoint/bidoublet: the **`T₃`-parity**.
* `θ` is an involutive algebra automorphism that commutes with quaternion conjugation (`adj`)
  and with the `O_q(SL₂)` antipode `S_q` of the N12 README for every `q` (`theta_adj`,
  `theta_Sq`); it fixes exactly the neutral (Cartan) plane `{b = c = 0}` and negates exactly
  the charged plane `{a = d = 0}` (`theta_fixed_iff`, `theta_neg_iff`).

**Reading for N12.** The corpus (`electroweak-higgs-torus-link-triplet`) notes that "the
`W` vs `Z` slot assignment is a free label": the bar/spin grading puts `W^±` and `Z` both in
`A₋`, and the writhe charge `Q(T(2,2k)) = k` cannot single out the neutral slot. Furey's
`*_H→` is a *second* `ℤ/2`-grading, independent of bar, that does separate them: it is the
`T₃`-parity `θ`, `−1` on `W^±` (`T₃ = ±1`), `+1` on `W³ → Z` and on the Higgs/trace direction.
It is compatible with every q-structure on `V ⊗ V*` used in the corpus (commutes with `S_q`,
`adj`, the custodial action), and it does **not** separate `Z` from `H` (both neutral), nor
`Z` from `γ` (that is `*_C`, `ubz_C_ub`). So it supplies the missing neutral/charged label
*as a structure*, but it does not say which braid slot (`σ₁⁴` or `σ₃⁶`) carries it: N12's
`W`/`Z` slot choice is not reduced.
-/

namespace QOU.PreTranscription.T2FureyRoadmapElectroweak

variable {R : Type*} [CommRing R]

/-- `End(V)` for `V = R²`: `x = [[a, b], [c, d]]`. -/
@[ext] structure E2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

def mul (x y : E2 R) : E2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def one : E2 R := ⟨1, 0, 0, 1⟩

/-- quaternion conjugation = adjugate. -/
def adj (x : E2 R) : E2 R := ⟨x.d, -x.b, -x.c, x.a⟩

/-- `θ = Ad(ε₃)` read on `End(V)`: `(a, b, c, d) ↦ (a, −b, −c, d)`. -/
def theta (x : E2 R) : E2 R := ⟨x.a, -x.b, -x.c, x.d⟩

/-- the Cartan torus `Ad(diag(t, s))`, `s = t⁻¹`. -/
def torus (t s : R) (x : E2 R) : E2 R := ⟨x.a, t * t * x.b, s * s * x.c, x.d⟩

/-- The `O_q(SL₂)` antipode on the coefficient span (as in the N12 bidoublet README; `qi = q⁻¹`). -/
def Sq (q qi : R) (x : E2 R) : E2 R := ⟨x.d, -qi * x.b, -q * x.c, x.a⟩

variable (ι : R)



/-- quaternion units as `2×2` matrices: `ε₀ = 1`, `ε_m = −ι σ_m`. -/
def qE : Fin 4 → E2 R
  | 0 => one
  | 1 => ⟨0, -ι, -ι, 0⟩
  | 2 => ⟨0, -1, 1, 0⟩
  | 3 => ⟨-ι, 0, 0, ι⟩

theorem qE_mul_12 (hι : ι * ι = -1) : mul (qE ι 1) (qE ι 2) = qE ι 3 := by
  ext <;> simp [mul, qE] <;> (first | ring1 | linear_combination hι | linear_combination -hι | linear_combination 2 * hι | linear_combination -2 * hι)

theorem qE_mul_23 (hι : ι * ι = -1) : mul (qE ι 2) (qE ι 3) = qE ι 1 := by
  ext <;> simp [mul, qE]

theorem qE_mul_31 (hι : ι * ι = -1) : mul (qE ι 3) (qE ι 1) = qE ι 2 := by
  ext <;> simp [mul, qE] <;> (first | ring1 | linear_combination hι | linear_combination -hι | linear_combination 2 * hι | linear_combination -2 * hι)

theorem qE_sq (hι : ι * ι = -1) (m : Fin 3) : mul (qE ι m.succ) (qE ι m.succ) = ⟨-1, 0, 0, -1⟩ := by
  fin_cases m <;> ext <;> simp [mul, qE] <;> (first | ring1 | linear_combination hι | linear_combination -hι | linear_combination 2 * hι | linear_combination -2 * hι)

/-- `ε₃⁻¹ = −ε₃`. -/
def e3inv : E2 R := ⟨ι, 0, 0, -ι⟩

theorem e3_inv (hι : ι * ι = -1) : mul (qE ι 3) (e3inv ι) = one := by
  ext <;> simp [mul, qE, e3inv, one] <;> (first | ring1 | linear_combination hι | linear_combination -hι | linear_combination 2 * hι | linear_combination -2 * hι)

/-- **`*_H→ = Ad(ε₃)` is `θ`** on all of `End(V)`. -/
theorem thetaH_eq (hι : ι * ι = -1) (x : E2 R) : mul (mul (qE ι 3) x) (e3inv ι) = theta x := by
  ext <;> simp [mul, qE, e3inv, theta]
  · linear_combination (-x.a) * hι
  · linear_combination x.b * hι
  · linear_combination x.c * hι
  · linear_combination (-x.d) * hι

/-- on the quaternion units: `ε₁, ε₂` (the `W^±` directions of `su(2)_L`) are negated,
`ε₃` (`W³`) is fixed — Furey's `L_{ε₁} ↦ −L_{ε₁}`, `L_{ε₂} ↦ −L_{ε₂}`. -/
theorem theta_units : theta (qE ι 1) = ⟨0, ι, ι, 0⟩ ∧ theta (qE ι 2) = ⟨0, 1, -1, 0⟩ ∧
    theta (qE ι 3) = qE ι 3 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [theta, qE]

/-- **custodial reading**: `θ x = g x adj(g)` with `g = diag(ι, −ι)`, `det g = 1`. -/
theorem theta_custodial (hι : ι * ι = -1) (x : E2 R) :
    mul (mul ⟨ι, 0, 0, -ι⟩ x) (adj ⟨ι, 0, 0, -ι⟩) = theta x ∧
    ι * -ι = (1 : R) := by
  refine ⟨?_, by linear_combination -hι⟩
  ext <;> simp [mul, adj, theta]
  · linear_combination (-x.a) * hι
  · linear_combination x.b * hι
  · linear_combination x.c * hι
  · linear_combination (-x.d) * hι

/-- **torus / `T₃`-parity reading**: `θ = Ad(diag(ι, ι⁻¹))`. -/
theorem theta_torus (hι : ι * ι = -1) (x : E2 R) : torus ι (-ι) x = theta x := by
  ext <;> simp [torus, theta]
  · linear_combination x.b * hι
  · linear_combination x.c * hι

/-- `θ` is multiplicative, unital and involutive. -/
theorem theta_mul (x y : E2 R) : theta (mul x y) = mul (theta x) (theta y) := by
  ext <;> simp [theta, mul] <;> ring

theorem theta_theta (x : E2 R) : theta (theta x) = x := by ext <;> simp [theta]

/-- `θ` commutes with quaternion conjugation (the bidoublet conjugation of the N12 README). -/
theorem theta_adj (x : E2 R) : theta (adj x) = adj (theta x) := by ext <;> simp [theta, adj]

/-- `θ` commutes with the `q`-antipode, for every `q`. -/
theorem theta_Sq (q qi : R) (x : E2 R) : theta (Sq q qi x) = Sq q qi (theta x) := by
  ext <;> simp [theta, Sq]

/-- fixed points of `θ` are the neutral (Cartan) plane `{b = c = 0}` (`2` regular). -/
theorem theta_fixed_iff (h2 : ∀ y : R, 2 * y = 0 → y = 0) (x : E2 R) :
    theta x = x ↔ x.b = 0 ∧ x.c = 0 := by
  constructor
  · intro h
    have hb := congrArg E2.b h; have hc := congrArg E2.c h
    simp [theta] at hb hc
    exact ⟨h2 _ (by linear_combination -hb), h2 _ (by linear_combination -hc)⟩
  · rintro ⟨hb, hc⟩; ext <;> simp [theta, hb, hc]

/-- `θ = −1` exactly on the charged plane `{a = d = 0}` (`2` regular). -/
theorem theta_neg_iff (h2 : ∀ y : R, 2 * y = 0 → y = 0) (x : E2 R) :
    theta x = ⟨-x.a, -x.b, -x.c, -x.d⟩ ↔ x.a = 0 ∧ x.d = 0 := by
  constructor
  · intro h
    have ha := congrArg E2.a h; have hd := congrArg E2.d h
    simp [theta] at ha hd
    exact ⟨h2 _ (by linear_combination ha), h2 _ (by linear_combination hd)⟩
  · rintro ⟨ha, hd⟩; ext <;> simp [theta, ha, hd]

/-- **`θ` does not separate `h` from `G⁰` (`Z_L`).** On the bidoublet `Φ = h·1 + G⁰·diag(1,−1)
+ charged part`, both neutral directions are `θ`-fixed. -/
theorem theta_neutral_pair (h g0 : R) :
    theta (⟨h + g0, 0, 0, h - g0⟩ : E2 R) = ⟨h + g0, 0, 0, h - g0⟩ := by
  ext <;> simp [theta]

end QOU.PreTranscription.T2FureyRoadmapElectroweak
