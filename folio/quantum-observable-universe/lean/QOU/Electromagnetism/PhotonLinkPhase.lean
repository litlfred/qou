/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Electromagnetism.PhotonLocalPhase

/-!
# A charge phase on the links of the photon

Ref: [leitner2026] `def:photon`.

`PhotonLocalPhase` shows that the weights of a photon cannot make up for a separate choice of charge phase on each strand. Here
the crossings get one more factor. When the proton hops from strand `i` to strand `i + 1` or back, its amplitude is multiplied by a
unit of the ring or by its inverse. One proton sits among neutrons on three strands, as in `PhotonLocalPhase`; `p` is the inverse of `q`.

* `link_quadratic₀`, `link_quadratic₁`, `link_braid`: the crossings keep the Hecke relation and the braid relation.
* `local_phase`: separate phases `t₀, t₁, t₂` on the strands are made up for by a change of the two link phases.
* `photon_one`: with link phases 1 this is the present photon.
* `dress_photon`: the photon with link phases is the photon without them, seen with phases `1, u⁻¹, (uv)⁻¹`. So one photon alone
  has nothing that depends on the link phases up to such a change: three strands in a row contain no closed loop.

This is an extension of the photon that the paper does not make; no definition is changed. Over any commutative ring. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.PhotonLinkPhase

variable {R : Type*} [CommRing R]

/-- The amplitudes of the proton on three strands. -/
abbrev State (R : Type*) := R × R × R

/-- The crossing `q − e₀` with the phase `u` on the hop between strands 0 and 1. -/
def cross₀ (q p : R) (u : Rˣ) (w : State R) : State R :=
  ((q - p) * w.1 + u * w.2.1, ↑u⁻¹ * w.1, q * w.2.2)

/-- The crossing `q − e₁` with the phase `v` on the hop between strands 1 and 2. -/
def cross₁ (q p : R) (v : Rˣ) (w : State R) : State R :=
  (q * w.1, (q - p) * w.2.1 + v * w.2.2, ↑v⁻¹ * w.2.1)

/-- The inverse of the second crossing, `p − e₁` with the same phase. -/
def crossInv₁ (q p : R) (v : Rˣ) (w : State R) : State R :=
  (p * w.1, v * w.2.2, ↑v⁻¹ * w.2.1 - (q - p) * w.2.2)

/-- The photon `1 + a σ₀ + b σ₁ + c σ₀σ₁⁻¹` with link phases `u, v`. -/
def photon (q p : R) (u v : Rˣ) (a b c : R) (w : State R) : State R :=
  w + a • cross₀ q p u w + b • cross₁ q p v w + c • cross₀ q p u (crossInv₁ q p v w)

/-- A separate charge phase on each strand. -/
def phase (t₀ t₁ t₂ : Rˣ) (w : State R) : State R := (t₀ * w.1, t₁ * w.2.1, t₂ * w.2.2)

theorem cross₁_inv {q p : R} (hp : q * p = 1) (v : Rˣ) (w : State R) :
    cross₁ q p v (crossInv₁ q p v w) = w := by
  obtain ⟨x, y, z⟩ := w
  have hv : (v : R) * ↑v⁻¹ = 1 := v.mul_inv
  ext <;> simp only [cross₁, crossInv₁]
  · linear_combination x * hp
  · linear_combination y * hv
  · linear_combination z * hv

/-- The Hecke relation `σ² = (q − p) σ + 1` for the first crossing. -/
theorem link_quadratic₀ {q p : R} (hp : q * p = 1) (u : Rˣ) (w : State R) :
    cross₀ q p u (cross₀ q p u w) = (q - p) • cross₀ q p u w + w := by
  obtain ⟨x, y, z⟩ := w
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  ext <;> simp only [cross₀, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
  · linear_combination x * hu
  · linear_combination y * hu
  · linear_combination z * hp

/-- The Hecke relation for the second crossing. -/
theorem link_quadratic₁ {q p : R} (hp : q * p = 1) (v : Rˣ) (w : State R) :
    cross₁ q p v (cross₁ q p v w) = (q - p) • cross₁ q p v w + w := by
  obtain ⟨x, y, z⟩ := w
  have hv : (v : R) * ↑v⁻¹ = 1 := v.mul_inv
  ext <;> simp only [cross₁, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
  · linear_combination x * hp
  · linear_combination y * hv
  · linear_combination z * hv

/-- The braid relation, for every pair of link phases. -/
theorem link_braid {q p : R} (hp : q * p = 1) (u v : Rˣ) (w : State R) :
    cross₀ q p u (cross₁ q p v (cross₀ q p u w)) = cross₁ q p v (cross₀ q p u (cross₁ q p v w)) := by
  obtain ⟨x, y, z⟩ := w
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  have hv : (v : R) * ↑v⁻¹ = 1 := v.mul_inv
  ext <;> simp only [cross₀, cross₁]
  · linear_combination (q - p) * x * hu - (q - p) * x * hp
  · linear_combination q * y * hu - q * y * hv
  · ring

theorem phase_cross₀ (q p : R) (u t₀ t₁ t₂ : Rˣ) (w : State R) :
    cross₀ q p (u * t₀ * t₁⁻¹) (phase t₀ t₁ t₂ w) = phase t₀ t₁ t₂ (cross₀ q p u w) := by
  obtain ⟨x, y, z⟩ := w
  have h₀ : (t₀ : R) * ↑t₀⁻¹ = 1 := t₀.mul_inv
  have h₁ : (t₁ : R) * ↑t₁⁻¹ = 1 := t₁.mul_inv
  ext <;> simp only [phase, cross₀, mul_inv_rev, inv_inv, Units.val_mul]
  · linear_combination (u : R) * t₀ * y * h₁
  · linear_combination (t₁ : R) * ↑u⁻¹ * x * h₀
  · ring

theorem phase_cross₁ (q p : R) (v t₀ t₁ t₂ : Rˣ) (w : State R) :
    cross₁ q p (v * t₁ * t₂⁻¹) (phase t₀ t₁ t₂ w) = phase t₀ t₁ t₂ (cross₁ q p v w) := by
  obtain ⟨x, y, z⟩ := w
  have h₁ : (t₁ : R) * ↑t₁⁻¹ = 1 := t₁.mul_inv
  have h₂ : (t₂ : R) * ↑t₂⁻¹ = 1 := t₂.mul_inv
  ext <;> simp only [phase, cross₁, mul_inv_rev, inv_inv, Units.val_mul]
  · ring
  · linear_combination (v : R) * t₁ * z * h₂
  · linear_combination (t₂ : R) * ↑v⁻¹ * y * h₁

theorem phase_crossInv₁ (q p : R) (v t₀ t₁ t₂ : Rˣ) (w : State R) :
    crossInv₁ q p (v * t₁ * t₂⁻¹) (phase t₀ t₁ t₂ w) = phase t₀ t₁ t₂ (crossInv₁ q p v w) := by
  obtain ⟨x, y, z⟩ := w
  have h₁ : (t₁ : R) * ↑t₁⁻¹ = 1 := t₁.mul_inv
  have h₂ : (t₂ : R) * ↑t₂⁻¹ = 1 := t₂.mul_inv
  ext <;> simp only [phase, crossInv₁, mul_inv_rev, inv_inv, Units.val_mul]
  · ring
  · linear_combination (v : R) * t₁ * z * h₂
  · linear_combination (t₂ : R) * ↑v⁻¹ * y * h₁

/-- **A local choice of charge phase is made up for by the link phases.** -/
theorem local_phase (q p : R) (u v t₀ t₁ t₂ : Rˣ) (a b c : R) (w : State R) :
    photon q p (u * t₀ * t₁⁻¹) (v * t₁ * t₂⁻¹) a b c (phase t₀ t₁ t₂ w) =
      phase t₀ t₁ t₂ (photon q p u v a b c w) := by
  simp only [photon, phase_cross₀, phase_cross₁, phase_crossInv₁]
  ext <;> simp only [phase, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

/-- With link phases 1 this is the photon of `PhotonLocalPhase`. -/
theorem photon_one (q p a b c : R) (w : State R) :
    photon q p 1 1 a b c w = PhotonLocalPhase.photon q p a b c w := by
  obtain ⟨x, y, z⟩ := w
  ext <;> simp only [photon, cross₀, cross₁, crossInv₁, PhotonLocalPhase.photon, PhotonLocalPhase.bond₀,
    PhotonLocalPhase.bond₁, inv_one, Units.val_one, Prod.smul_mk, Prod.mk_add_mk, Prod.mk_sub_mk, smul_eq_mul] <;> ring

/-- **The link phases of one photon are a change of phase on the strands.** -/
theorem dress_photon (q p : R) (u v : Rˣ) (a b c : R) (w : State R) :
    photon q p u v a b c (phase 1 u⁻¹ (u * v)⁻¹ w) =
      phase 1 u⁻¹ (u * v)⁻¹ (photon q p 1 1 a b c w) := by
  have h := local_phase q p 1 1 1 u⁻¹ (u * v)⁻¹ a b c w
  have hu : (1 : Rˣ) * 1 * u⁻¹⁻¹ = u := by simp
  have hv : (1 : Rˣ) * u⁻¹ * (u * v)⁻¹⁻¹ = v := by simp
  rwa [hu, hv] at h

end QOU.Electromagnetism.PhotonLinkPhase
