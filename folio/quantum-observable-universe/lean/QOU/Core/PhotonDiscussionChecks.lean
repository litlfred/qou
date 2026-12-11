import QOU.StandardModel.HeckeH3Model
import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
  Checks of three assertions in the external discussion reviewed in
  `docs/audits/2026-12-03-formal-group-pilot-wave-discussion-review.md`.

  The photon is `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (`def:photon`); its tangent
  directions are `W = span{σ₀, σ₁, V}` with `V = σ₀σ₁⁻¹ = σ₀(σ₁ − h)`, `h = q − q⁻¹`.

  1. **A commutator of two tangent directions can land back in `W`**
     (`bracket_lands_in_W`): `[σ₀ + σ₁, V − hσ₁] = σ₁ − σ₀`, and `σ₁ − σ₀ ≠ 0` in the
     concrete model of `H₃(q)` (`model_s1_sub_s0_ne_zero`). This refutes the
     discussion's claim that `exp(w)exp(w′) = exp(w″)` with `w, w′, w″ ∈ W` forces
     `[w, w′] = 0`: the order-two condition `½[w, w′] ∈ W` holds for this
     non-commuting pair. (The vertex's cubic relation, which the discussion
     misstates with `1 − h²`, is `vertex_cubic_factor`, already proved.)
  2. **The logarithmic mean makes the discrete chain rule exact**
     (`logMean_mul_log_sub`): for `0 < x ≠ y`,
     `L(x, y) · (log y − log x) = y − x`, with `L(x, y) = (y − x)/(log y − log x)`.
     This is a property of the mean, not of `H_n(q)` or of Bring's surface.
  3. **The "10.09" chart ratio is definitional** (`eosc_div_e0_order_zero`): with
     `E_osc = m/(q − 1)²` and the order-zero scale `E₀⁽⁰⁾ = m/(q(q − 1))`,
     `E_osc = E₀⁽⁰⁾ · q/(q − 1) = E₀⁽⁰⁾/ℏ_q` with `ℏ_q = 1 − q⁻¹`, for every `q ≠ 0, 1`
     and every `m`. No value of `q` or `m` enters; the identity says nothing about
     physics, which is the point: the coincidence the discussion reports is the
     quotient of two definitions.

  4. **`ℏ_q` is the coordinate of the multiplicative formal group** (`hbar_mul`):
     `ℏ_{qq′} = ℏ_q + ℏ_{q′} − ℏ_q ℏ_{q′}`, the group law `s + t − st` of `Ĝ_m`.
     This is the formal-group fact that survives the review and anchors the
     proposed early section.

  No numerical values enter any statement.
-/

/-!
# PhotonDiscussionChecks

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.PhotonDiscussionChecks`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.PhotonDiscussionChecks

open QOU.Mass.BorromeanPhotonFactorisation

section Bracket

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- **`[σ₀ + σ₁, V − hσ₁] = σ₁ − σ₀`.** A commutator of two elements of
    `W = span{σ₀, σ₁, V}` that lies in `W` again. Holds in any algebra satisfying
    the `H₃(q)` relations. -/
theorem bracket_lands_in_W (H : HeckeH3Rel h a b) :
    (a + b) * (vertex h a b - h • b) - (vertex h a b - h • b) * (a + b) = b - a := by
  rw [vertex_eq]
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    smul_add, mul_assoc, red_aa H, red_bab' H, mul_one, H.quad_a, H.quad_b, smul_smul]
  module

end Bracket

section Model

open QOU.HeckeH3Model

/-- In the concrete model of `H₃(q)`, `σ₁ − σ₀ ≠ 0`, so the commutator in
    `bracket_lands_in_W` is not zero. -/
theorem model_s1_sub_s0_ne_zero {R : Type*} [CommRing R] [Nontrivial R] (h : R) :
    heckeL1 h - heckeL0 h ≠ 0 := by
  intro hc
  have e := congrArg (fun X : M6 R => X te 1) hc
  simp [te] at e

/-- The pair in `bracket_lands_in_W`, read in the model. -/
theorem model_bracket_lands_in_W {R : Type*} [CommRing R] (h : R) :
    (heckeL0 h + heckeL1 h) * (modelV h - h • heckeL1 h)
      - (modelV h - h • heckeL1 h) * (heckeL0 h + heckeL1 h) = heckeL1 h - heckeL0 h :=
  bracket_lands_in_W (model_rel h)

end Model

section Scalars

end Scalars

end QOU.PhotonDiscussionChecks
