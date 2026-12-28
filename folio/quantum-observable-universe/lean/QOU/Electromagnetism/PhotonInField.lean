/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Electromagnetism.PhotonLocalPhase

/-!
# A photon with a phase on the links, and the pair loop in that field

Ref: [leitner2026] `def:photon`; the pair loop is the closed trace of creation, removal.

One proton among neutrons on three strands, as in `PhotonLocalPhase`. **Assumption of the model, labelled as such
(litlfred, 2026-12-28):** each pair of neighbouring strands carries a phase, `u = (u₀₁, u₁₂)`. A choice of phases `t` on the strands changes it to `(t₁ t₀⁻¹ u₀₁, t₂ t₁⁻¹ u₁₂)`.

* `links_from_one`: every `u` comes from the trivial one.
* `dressing_unique`: an operator that depends on `u` and follows a change of `t` is fixed by its value at `u = 1`.
* `dressing_exists`: for the photon there is such an operator.
* `loop_in_field`: for two photons, the trace of the closed loop when the phases change by `t` between them.
* `loop_uniform`: it does not see a phase that is equal on all strands.
* `step_conj`: the braid `σ₀σ₁` turns `1 + a σ₀` into `1 + a σ₁`, so both represent one photon.
* `loop_sees_representative`: the loop in a field takes different values on these two forms. It is a function of
  the chosen representatives, not of the photons.

The phases are not derived from the axioms. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.PhotonInField

open PhotonLocalPhase

variable {R : Type*} [CommRing R]

/-- Phases on three strands. -/
abbrev Phases (R : Type*) [CommRing R] := Rˣ × Rˣ × Rˣ

/-- Phases on the two links. -/
abbrev Links (R : Type*) [CommRing R] := Rˣ × Rˣ

/-- The phases acting on a state. -/
def turn (t : Phases R) (w : State R) : State R := (t.1 * w.1, t.2.1 * w.2.1, t.2.2 * w.2.2)

/-- The phases acting on the links. -/
def shift (t : Phases R) (u : Links R) : Links R := (t.2.1 * t.1⁻¹ * u.1, t.2.2 * t.2.1⁻¹ * u.2)

/-- The operator `F` seen in the frame `t`. -/
def frame (t : Phases R) (F : State R → State R) (w : State R) : State R := turn t (F (turn t⁻¹ w))

/-- Every choice of links comes from the trivial one. -/
theorem links_from_one (u : Links R) : shift (1, u.1, u.2 * u.1) 1 = u := by
  ext <;> simp [shift]

/-- **The dressing is unique.** -/
theorem dressing_unique {F G : Links R → State R → State R}
    (hF : ∀ t u, F (shift t u) = frame t (F u)) (hG : ∀ t u, G (shift t u) = frame t (G u))
    (h : F 1 = G 1) : F = G := by
  funext u
  rw [← links_from_one u, hF, hG, h]

/-- The photon with phases on the links. -/
def dressed (q p a b c : R) (u : Links R) : State R → State R :=
  frame (1, u.1, u.2 * u.1) (photon q p a b c)

theorem dressed_one (q p a b c : R) : dressed q p a b c 1 = photon q p a b c := by
  funext w; simp [dressed, frame, turn]

theorem photon_smul (q p a b c r : R) (w : State R) : photon q p a b c (r • w) = r • photon q p a b c w := by
  obtain ⟨x, y, z⟩ := w
  ext <;> simp only [photon, bond₀, bond₁, Prod.smul_mk, Prod.mk_sub_mk, Prod.mk_add_mk, smul_eq_mul] <;> ring

theorem turn_mul (s t : Phases R) (w : State R) : turn (s * t) w = turn s (turn t w) := by
  simp [turn, mul_assoc]

theorem turn_const (r : Rˣ) (w : State R) : turn (r, r, r) w = (r : R) • w := rfl

theorem frame_frame (s t : Phases R) (F : State R → State R) : frame s (frame t F) = frame (s * t) F := by
  funext w; simp only [frame, mul_inv, turn_mul]
  rw [← turn_mul s⁻¹, ← turn_mul t⁻¹, mul_comm]

/-- A phase that is equal on all strands changes nothing. -/
theorem frame_const (q p a b c : R) (r : Rˣ) : frame (r, r, r) (photon q p a b c) = photon q p a b c := by
  funext w
  have h : ((r, r, r) : Phases R)⁻¹ = (r⁻¹, r⁻¹, r⁻¹) := rfl
  rw [frame, h, turn_const, turn_const, photon_smul, smul_smul, r.mul_inv, one_smul]

/-- **The dressed photon follows every change of phases.** -/
theorem dressing_exists (q p a b c : R) (t : Phases R) (u : Links R) :
    dressed q p a b c (shift t u) = frame t (dressed q p a b c u) := by
  have h : t * (1, u.1, u.2 * u.1)
      = ((1, (shift t u).1, (shift t u).2 * (shift t u).1) : Phases R) * (t.1, t.1, t.1) := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [shift, Prod.fst_mul, Prod.snd_mul]
    · exact mul_comm _ _
    · rw [mul_right_comm, inv_mul_cancel_right]
    · rw [mul_assoc (t.2.2 * t.2.1⁻¹ * u.2), mul_right_comm t.2.1, inv_mul_cancel_right,
        mul_right_comm t.2.2, mul_assoc (t.2.2 * u.2), inv_mul_cancel_left, mul_assoc]
  rw [dressed, dressed, frame_frame, h, ← frame_frame, frame_const]

/-- The photon in coordinates. -/
theorem photon_apply {q p : R} (hp : q * p = 1) (a b c x y z : R) :
    photon q p a b c (x, y, z) =
      ((1 + a * (q - p) + b * q + c * (1 - p ^ 2)) * x + a * y + c * z,
        (a + p * c) * x + (1 + b * (q - p)) * y + b * z,
        (b + q * c) * y + (1 + a * q + c * (1 - q ^ 2)) * z) := by
  ext <;> simp only [photon, bond₀, bond₁, Prod.smul_mk, Prod.mk_sub_mk, Prod.mk_add_mk, smul_eq_mul]
  · linear_combination c * x * hp
  · ring
  · linear_combination c * z * hp

/-- The trace of an operator on states. -/
def tr (F : State R → State R) : R := (F (1, 0, 0)).1 + (F (0, 1, 0)).2.1 + (F (0, 0, 1)).2.2

/-- **The pair loop in a field.** -/
theorem loop_in_field {q p : R} (hp : q * p = 1) (a b c a' b' c' : R) (t : Phases R) :
    tr (fun w => photon q p a b c (frame t (photon q p a' b' c') w)) =
      tr (fun w => photon q p a b c (photon q p a' b' c' w))
        + a * (a' + p * c') * (t.2.1 * t.1⁻¹ - 1 : R) + (a + p * c) * a' * (t.1 * t.2.1⁻¹ - 1 : R)
        + b * (b' + q * c') * (t.2.2 * t.2.1⁻¹ - 1 : R) + (b + q * c) * b' * (t.2.1 * t.2.2⁻¹ - 1 : R) := by
  obtain ⟨t₀, t₁, t₂⟩ := t
  have h₀ := t₀.mul_inv
  have h₁ := t₁.mul_inv
  have h₂ := t₂.mul_inv
  simp only [tr, frame, turn, photon_apply hp, Prod.fst_inv, Prod.snd_inv]
  linear_combination (1 + a * (q - p) + b * q + c * (1 - p ^ 2)) * (1 + a' * (q - p) + b' * q + c' * (1 - p ^ 2)) * h₀
    + (1 + b * (q - p)) * (1 + b' * (q - p)) * h₁
    + (1 + a * q + c * (1 - q ^ 2)) * (1 + a' * q + c' * (1 - q ^ 2)) * h₂

/-- **A phase equal on all strands is not seen by the loop.** -/
theorem loop_uniform (q p a b c a' b' c' : R) (r : Rˣ) :
    tr (fun w => photon q p a b c (frame (r, r, r) (photon q p a' b' c') w)) =
      tr (fun w => photon q p a b c (photon q p a' b' c' w)) := by
  rw [frame_const]

/-- The braid `σ₀σ₁` on states. -/
def step (q p : R) (w : State R) : State R :=
  let v := q • w - bond₁ q p w
  q • v - bond₀ q p v

/-- **Two forms of one photon**: `σ₀σ₁ (1 + a σ₀) = (1 + a σ₁) σ₀σ₁`. -/
theorem step_conj {q p : R} (hp : q * p = 1) (a : R) (w : State R) :
    step q p (photon q p a 0 0 w) = photon q p 0 a 0 (step q p w) := by
  obtain ⟨x, y, z⟩ := w
  simp only [step, photon_apply hp]
  ext <;> simp only [bond₀, bond₁, Prod.smul_mk, Prod.mk_sub_mk, smul_eq_mul]
  · linear_combination (a * p * x - a * q * x) * hp
  · ring
  · ring

/-- **The loop in a field depends on the representative.** With a phase `r` on the first strand, the loops of
`1 + a σ₀, 1 + a' σ₀` and of the conjugate forms `1 + a σ₁, 1 + a' σ₁` differ by `a a' (r + r⁻¹ - 2)`. -/
theorem loop_sees_representative {q p : R} (hp : q * p = 1) (a a' : R) (r : Rˣ) :
    tr (fun w => photon q p a 0 0 (frame (r, 1, 1) (photon q p a' 0 0) w))
        - tr (fun w => photon q p a 0 0 (photon q p a' 0 0 w))
      = tr (fun w => photon q p 0 a 0 (frame (r, 1, 1) (photon q p 0 a' 0) w))
        - tr (fun w => photon q p 0 a 0 (photon q p 0 a' 0 w)) + a * a' * (r + r⁻¹ - 2 : R) := by
  rw [loop_in_field hp, loop_in_field hp]
  simp only [inv_one, Units.val_one]
  ring

end QOU.Electromagnetism.PhotonInField
