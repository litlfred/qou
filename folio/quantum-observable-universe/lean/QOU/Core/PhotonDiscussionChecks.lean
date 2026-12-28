import QOU.StandardModel.HeckeH3Model
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Tactic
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
     `E_osc = E₀⁽⁰⁾ · q/(q − 1)` and `E_osc · ℏ_q = E₀⁽⁰⁾` with `ℏ_q = 1 − q⁻¹`, for every
     commutative ring in which `q` and `q − 1` are units, and every `m`. No value of `q`
     or `m` enters; the identity says nothing about physics, which is the point: the
     coincidence the discussion reports is the quotient of two definitions.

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

section Presented

variable {R : Type*} [CommRing R]

/-- The relations of `H₃(q)`, with `h = q - q⁻¹`. -/
inductive PresRel (h : R) : FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | quad (i : Fin 2) : PresRel h (FreeAlgebra.ι R i * FreeAlgebra.ι R i) (h • FreeAlgebra.ι R i + 1)
  | braid : PresRel h (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0)
      (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1)

/-- The algebra `H₃(q)`, presented by `σ₀`, `σ₁` and the two kinds of relations. -/
abbrev Pres (h : R) : Type _ := RingQuot (PresRel h)

/-- The generator `σ_i` of `H₃(q)`. -/
def pres (h : R) (i : Fin 2) : Pres h := RingQuot.mkAlgHom R (PresRel h) (FreeAlgebra.ι R i)

theorem pres_rel (h : R) : HeckeH3Rel h (pres h 0) (pres h 1) where
  quad_a := by simpa [pres] using RingQuot.mkAlgHom_rel R (PresRel.quad (h := h) 0)
  quad_b := by simpa [pres] using RingQuot.mkAlgHom_rel R (PresRel.quad (h := h) 1)
  braid := by simpa [pres] using RingQuot.mkAlgHom_rel R (PresRel.braid (h := h))

/-- `H₃(q)` is universal among the algebras with two elements that satisfy its relations. -/
theorem exists_hom {A : Type*} [Ring A] [Algebra R A] {h : R} {a b : A} (H : HeckeH3Rel h a b) :
    ∃ f : Pres h →ₐ[R] A, f (pres h 0) = a ∧ f (pres h 1) = b := by
  refine ⟨RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R ![a, b], fun x y r => ?_⟩, ?_, ?_⟩
  · cases r with
    | quad i => fin_cases i <;> simp [H.quad_a, H.quad_b]
    | braid => simp [H.braid]
  · simp [pres]
  · simp [pres]

/-- Over a nontrivial ring `[σ₀, σ₁]` is not a combination of `1`, `σ₀`, `σ₁`, `V` in `H₃(q)`:
its coefficient on `T₁₀` is `-1`. So `W` is not closed under the commutator. -/
theorem commutator_ne_combination [Nontrivial R] (h x y z t : R) :
    pres h 0 * pres h 1 - pres h 1 * pres h 0 ≠
      x • 1 + y • pres h 0 + z • pres h 1 + t • vertex h (pres h 0) (pres h 1) := fun e => by
  obtain ⟨f, f0, f1⟩ := exists_hom (QOU.HeckeH3Model.model_rel h)
  have k := congrArg (fun u => QOU.HeckeH3Model.coord (f u) 4) e
  simp [f0, f1, vertex, QOU.HeckeH3Model.coord, QOU.HeckeH3Model.te, Module.End.mul_apply] at k

/-- **Every item of `prop:photon-lie-closure`.** Let `σ₀, σ₁` in an `R`-algebra satisfy
`σ_i² = h σ_i + 1` and the braid relation, and `V = σ₀ (σ₁ - h)`. (1) `σ₁ - h` is the inverse of
`σ₁`. (2) `[σ₀ + σ₁, V - h σ₁] = σ₁ - σ₀`; the two elements and their commutator are
`R`-combinations of `σ₀`, `σ₁`, `V`, that is, they lie in the span `W`. (3) In the presented
algebra `H₃(q)` over a nontrivial ring, `σ₁ - σ₀ ≠ 0`, so the two elements do not commute there, and
`[σ₀, σ₁]` is not a combination of `1`, `σ₀`, `σ₁`, `V`: `W` is not closed. -/
theorem photon_lie_closure_every_item (h : R) :
    (∀ {A : Type*} [Ring A] [Algebra R A] {a b : A}, HeckeH3Rel h a b →
      (b * (b - h • 1) = 1 ∧ (b - h • 1) * b = 1) ∧ vertex h a b = a * (b - h • 1) ∧
      (a + b) * (vertex h a b - h • b) - (vertex h a b - h • b) * (a + b) = b - a ∧
      (∃ x y z : R, a + b = x • a + y • b + z • vertex h a b) ∧
      (∃ x y z : R, vertex h a b - h • b = x • a + y • b + z • vertex h a b) ∧
      ∃ x y z : R, b - a = x • a + y • b + z • vertex h a b) ∧
    HeckeH3Rel h (pres h 0) (pres h 1) ∧
    (Nontrivial R → pres h 1 - pres h 0 ≠ 0 ∧
      (pres h 0 + pres h 1) * (vertex h (pres h 0) (pres h 1) - h • pres h 1)
        ≠ (vertex h (pres h 0) (pres h 1) - h • pres h 1) * (pres h 0 + pres h 1) ∧
      ∀ x y z t : R, pres h 0 * pres h 1 - pres h 1 * pres h 0 ≠
        x • 1 + y • pres h 0 + z • pres h 1 + t • vertex h (pres h 0) (pres h 1)) := by
  refine ⟨fun {A} _ _ a b H => ?_, pres_rel h, fun _ => ?_⟩
  · exact ⟨⟨H.mul_inv, H.inv_mul⟩, rfl, bracket_lands_in_W H, ⟨1, 1, 0, by simp⟩,
      ⟨0, -h, 1, by simp [sub_eq_neg_add]⟩, ⟨-1, 1, 0, by simp [sub_eq_neg_add]⟩⟩
  · have h0 : pres h 1 - pres h 0 ≠ 0 := fun e => by
      obtain ⟨f, f0, f1⟩ := exists_hom (QOU.HeckeH3Model.model_rel h)
      refine model_s1_sub_s0_ne_zero h ?_
      rw [← f0, ← f1, ← map_sub, e, map_zero]
    exact ⟨h0, fun e => h0 (by rw [← bracket_lands_in_W (pres_rel h), e, sub_self]),
      commutator_ne_combination h⟩

end Presented

section Scalars

/-! Stratum `V2` (a commutative ring with an invertible `q`): no field, no order, no real place.
Over a field `K` each statement below is recovered at `q := Units.mk0 q hq`. -/

variable {R : Type*} [CommRing R]

/-- **The chart ratio is the quotient of two definitions.**
    `m/(q − 1)² = (m/(q(q − 1))) · q/(q − 1)` in any commutative ring, for units `q` and `c`
    (the use case is `c = q − 1`; the identity does not need it). -/
theorem eosc_div_e0_order_zero (q c : Rˣ) (m : R) :
    m * ((c ^ 2)⁻¹ : Rˣ) = (m * ((q * c)⁻¹ : Rˣ)) * (q * (c⁻¹ : Rˣ)) := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := q.mul_inv
  have e : ((c ^ 2)⁻¹ : Rˣ) = c⁻¹ * c⁻¹ := by rw [sq, mul_inv]
  rw [e, mul_inv, Units.val_mul, Units.val_mul]
  linear_combination (-(m * ((c⁻¹ : Rˣ) : R) ^ 2)) * hq

/-- The same with `ℏ_q = 1 − q⁻¹`: `E_osc · ℏ_q = E₀⁽⁰⁾`, with `ℏ_q · q/(q − 1) = 1`, so
    `E_osc = E₀⁽⁰⁾ / ℏ_q`. Here `c` is the unit `q − 1`. -/
theorem eosc_eq_e0_div_hbar (q c : Rˣ) (hc : (c : R) = q - 1) (m : R) :
    (1 - ((q⁻¹ : Rˣ) : R)) * (q * (c⁻¹ : Rˣ)) = 1 ∧
      m * ((c ^ 2)⁻¹ : Rˣ) * (1 - ((q⁻¹ : Rˣ) : R)) = m * ((q * c)⁻¹ : Rˣ) := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := q.mul_inv
  have hcc : (c : R) * (c⁻¹ : Rˣ) = 1 := c.mul_inv
  have hbar : (1 : R) - (q⁻¹ : Rˣ) = c * (q⁻¹ : Rˣ) := by
    rw [hc]; linear_combination -hq
  have e : ((c ^ 2)⁻¹ : Rˣ) = c⁻¹ * c⁻¹ := by rw [sq, mul_inv]
  refine ⟨?_, ?_⟩
  · rw [hbar]; linear_combination (c : R) * ((c⁻¹ : Rˣ) : R) * hq + hcc
  · rw [e, mul_inv, Units.val_mul, Units.val_mul, hbar]
    linear_combination (m * ((c⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hcc

/-- **`ℏ_q = 1 − q⁻¹` is a coordinate of the multiplicative formal group.**
    Multiplying Aether deformation parameters adds their `ℏ` by the formal group law
    `F(s, t) = s + t − s t` of `Ĝ_m`: `ℏ_{q q'} = ℏ_q + ℏ_{q'} − ℏ_q ℏ_{q'}`, for units `q, q'` of
    any commutative ring. -/
theorem hbar_mul (q q' : Rˣ) :
    (1 : R) - ((q * q')⁻¹ : Rˣ) =
      (1 - ((q⁻¹ : Rˣ) : R)) + (1 - ((q'⁻¹ : Rˣ) : R))
        - (1 - ((q⁻¹ : Rˣ) : R)) * (1 - ((q'⁻¹ : Rˣ) : R)) := by
  rw [mul_inv, Units.val_mul]; ring

end Scalars

end QOU.PhotonDiscussionChecks
