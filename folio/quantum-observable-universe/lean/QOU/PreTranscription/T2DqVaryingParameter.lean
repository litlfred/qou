import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.NoncommRing

/-!
# Stage `T2`: the square of `d_q` with a varying parameter, and the Weitzenböck form of `(d_q + δ)²`

Serves `prop:dq-square-varying-parameter` and `prop:q-dirac-weitzenbock`.

## Operator level (any ring `E`, read as the endomorphisms of the forms)

`d, πV, qi, ℓ : E`. `d` is the exterior derivative (`d * d = 0`), `πV` the vertical
splitting, `qi` multiplication by `q̂⁻¹`, and `ℓ := d * qi − qi * d` the failure of `d` to
commute with `qi`. The twist is `T = qi (1 − πV) + πV` and `d_q = T d` (paper order: `X * Y`
is `X ∘ Y`). Then (`dq_sq_varying`)

  `d_q² = T ((1 − qi) d πV d + ℓ (1 − πV) d)`.

No commutativity, no idempotence of `πV`, no inverse of `qi` is used. For a constant
parameter `ℓ = 0` and this is `QOU.QExtDeriv.dq_comp_dq` read in the paper's order.

For any `δ` with `δ² = 0`, the operator `D = d_q + δ` satisfies (`dirac_q_weitzenbock`)

  `D² = (d_q δ + δ d_q) + T ((1 − qi) d πV d + ℓ (1 − πV) d)`,

a Laplacian plus a curvature term; and `D` anticommutes with a grading `γ` when `d_q` and
`δ` do (`dirac_q_odd`), while the curvature `d_q²` commutes with `γ` (`curvature_even`).

## Forms level (a ring `Ω` of forms, `d : Ω →+ Ω`)

Here the hypothesis on the parameter is stated. `q̂, q̂i : Ω` are inverse to each other and
**graded-central**: as elements of degree `0` they commute with every form (no sign). With the
Leibniz rule for `d` at `q̂` and `q̂i`, `d 1 = 0`, an `A`-linear contraction `ι` and the vertical
projection `πV ω = Θ ι(ω)`:

* `comm_d_mul` — `ℓ` is left multiplication by the 1-form `d q̂⁻¹`: `d(q̂⁻¹ω) − q̂⁻¹ dω = d(q̂⁻¹) ω`;
* `d_inv` — `d(q̂⁻¹) = −q̂⁻¹ q̂⁻¹ d q̂` (uses centrality of `q̂` against `d q̂`);
* `piV_mul` — `πV(q̂⁻¹ω) = q̂⁻¹ πV(ω)` (uses centrality against `Θ`), so the twist is the same
  whether the parameter acts before or after the splitting;
* `dq_sq_forms` — `d_q(d_q ω) = T((1 − q̂⁻¹) d(πV dω) − q̂⁻¹ q̂⁻¹ dq̂ · (dω − πV dω))`.

Ring-first: no field, no fraction, no `Module`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2DqVaryingParameter

section Operators

variable {E : Type*} [Ring E]

/-- The twist `T = q̂⁻¹ π_H + π_V`, with `π_H = 1 − π_V`. -/
def twist (qi πV : E) : E := qi * (1 - πV) + πV

/-- The `q`-exterior derivative `d_q = T ∘ d`. -/
def dq (qi πV d : E) : E := twist qi πV * d

/-- **The square of `d_q` with a varying parameter.** `ℓ = d q̂⁻¹ − q̂⁻¹ d`. -/
theorem dq_sq_varying (qi πV d ℓ : E) (hdd : d * d = 0) (hℓ : d * qi - qi * d = ℓ) :
    dq qi πV d * dq qi πV d =
      twist qi πV * ((1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d) := by
  have hdq : d * qi = qi * d + ℓ := by rw [← hℓ]; abel
  have hmid : d * twist qi πV * d = (1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d := by
    have e : d * twist qi πV * d = (d * qi) * (1 - πV) * d + d * πV * d := by
      unfold twist; noncomm_ring
    have e2 : qi * (d * d) = 0 := by rw [hdd, mul_zero]
    rw [e, hdq]
    calc (qi * d + ℓ) * (1 - πV) * d + d * πV * d
        = qi * (d * d) + ((1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d) := by noncomm_ring
      _ = (1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d := by rw [e2, zero_add]
  unfold dq
  calc twist qi πV * d * (twist qi πV * d) = twist qi πV * (d * twist qi πV * d) := by
        noncomm_ring
    _ = _ := by rw [hmid]

/-- **Constant parameter**: if `q̂⁻¹` commutes with `d`, then `d_q² = T (1 − q⁻¹) d π_V d`. -/
theorem dq_sq_const (qi πV d : E) (hdd : d * d = 0) (hc : d * qi = qi * d) :
    dq qi πV d * dq qi πV d = twist qi πV * ((1 - qi) * (d * πV * d)) := by
  rw [dq_sq_varying qi πV d 0 hdd (by rw [hc, sub_self])]; noncomm_ring

/-- **Weitzenböck form of `(d_q + δ)²`**: the Laplacian `d_q δ + δ d_q` plus the curvature
`d_q²`, written out by `dq_sq_varying`. Only `δ² = 0` is assumed of `δ`. -/
theorem dirac_q_weitzenbock (qi πV d ℓ δ : E) (hdd : d * d = 0) (hℓ : d * qi - qi * d = ℓ)
    (hδ : δ * δ = 0) :
    (dq qi πV d + δ) * (dq qi πV d + δ) =
      (dq qi πV d * δ + δ * dq qi πV d) +
        twist qi πV * ((1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d) := by
  rw [← dq_sq_varying qi πV d ℓ hdd hℓ]
  have : (dq qi πV d + δ) * (dq qi πV d + δ) =
      (dq qi πV d * δ + δ * dq qi πV d) + dq qi πV d * dq qi πV d + δ * δ := by noncomm_ring
  rw [this, hδ, add_zero]

/-- **The operator is odd**: if `d_q` and `δ` anticommute with a grading `γ`, so does `D`. -/
theorem dirac_q_odd (γ A B : E) (hA : γ * A = -(A * γ)) (hB : γ * B = -(B * γ)) :
    γ * (A + B) = -((A + B) * γ) := by
  rw [mul_add, hA, hB]; noncomm_ring

/-- **The curvature is even**: if `A` anticommutes with `γ`, then `A²` commutes with it. -/
theorem curvature_even (γ A : E) (hA : γ * A = -(A * γ)) : γ * (A * A) = A * A * γ := by
  calc γ * (A * A) = (γ * A) * A := (mul_assoc _ _ _).symm
    _ = -(A * γ) * A := by rw [hA]
    _ = -(A * (γ * A)) := by noncomm_ring
    _ = A * A * γ := by rw [hA]; noncomm_ring

/-- **Flat case**: for a constant parameter (`ℓ = 0`) with `(1 − q⁻¹) d πV d = 0`, the curvature
vanishes and `(d_q + δ)² = d_q δ + δ d_q`. -/
theorem dirac_q_flat (qi πV d δ : E) (hdd : d * d = 0) (hc : d * qi = qi * d)
    (hδ : δ * δ = 0) (hflat : (1 - qi) * (d * πV * d) = 0) :
    (dq qi πV d + δ) * (dq qi πV d + δ) = dq qi πV d * δ + δ * dq qi πV d := by
  rw [dirac_q_weitzenbock qi πV d 0 δ hdd (by rw [hc, sub_self]) hδ, hflat]; noncomm_ring

/-- **At `q = 1`** the twist is the identity and `d_q = d`, so `(d + δ)² = dδ + δd`. -/
theorem dirac_q_one (πV d δ : E) (hdd : d * d = 0) (hδ : δ * δ = 0) :
    dq 1 πV d = d ∧ (dq 1 πV d + δ) * (dq 1 πV d + δ) = d * δ + δ * d := by
  have h : dq 1 πV d = d := by unfold dq twist; noncomm_ring
  refine ⟨h, ?_⟩
  rw [h]
  have : (d + δ) * (d + δ) = d * δ + δ * d + d * d + δ * δ := by noncomm_ring
  rw [this, hdd, hδ, add_zero, add_zero]

/-- **Bundled** (`prop:q-dirac-weitzenbock`): the Weitzenböck form of `(d_q + δ)²`, oddness of
`d_q + δ` and evenness of the curvature `d_q²` for a grading `γ`. -/
theorem q_dirac_weitzenbock (qi πV d ℓ δ γ : E) (hdd : d * d = 0) (hℓ : d * qi - qi * d = ℓ)
    (hδ : δ * δ = 0) (hγd : γ * dq qi πV d = -(dq qi πV d * γ)) (hγδ : γ * δ = -(δ * γ)) :
    ((dq qi πV d + δ) * (dq qi πV d + δ) =
        (dq qi πV d * δ + δ * dq qi πV d) +
          twist qi πV * ((1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d)) ∧
      γ * (dq qi πV d + δ) = -((dq qi πV d + δ) * γ) ∧
      γ * (dq qi πV d * dq qi πV d) = dq qi πV d * dq qi πV d * γ ∧
      (d * qi = qi * d → (1 - qi) * (d * πV * d) = 0 →
        dq qi πV d * dq qi πV d = 0 ∧
        (dq qi πV d + δ) * (dq qi πV d + δ) = dq qi πV d * δ + δ * dq qi πV d) ∧
      (dq 1 πV d = d ∧ (dq 1 πV d + δ) * (dq 1 πV d + δ) = d * δ + δ * d) :=
  ⟨dirac_q_weitzenbock qi πV d ℓ δ hdd hℓ hδ, dirac_q_odd γ _ _ hγd hγδ,
    curvature_even γ _ hγd, fun hc hflat =>
      ⟨by rw [dq_sq_const qi πV d hdd hc, hflat, mul_zero],
        dirac_q_flat qi πV d δ hdd hc hδ hflat⟩,
    dirac_q_one πV d δ hdd hδ⟩

end Operators

section Forms

variable {Ω : Type*} [Ring Ω]

/-- **The commutator of `d` with the parameter is multiplication by `d q̂⁻¹`** (Leibniz at the
degree-`0` element `q̂⁻¹`). -/
theorem comm_d_mul (d : Ω →+ Ω) (qhi : Ω) (hL : ∀ ω, d (qhi * ω) = d qhi * ω + qhi * d ω)
    (ω : Ω) : d (qhi * ω) - qhi * d ω = d qhi * ω := by
  rw [hL]; abel

/-- **`d(q̂⁻¹) = −q̂⁻¹ q̂⁻¹ dq̂`** for a graded-central unit `q̂`. -/
theorem d_inv (d : Ω →+ Ω) (qh qhi : Ω) (h1 : qh * qhi = 1) (h2 : qhi * qh = 1)
    (hd1 : d 1 = 0) (hLq : ∀ ω, d (qh * ω) = d qh * ω + qh * d ω)
    (hc : qh * d qh = d qh * qh) :
    d qhi = -(qhi * qhi * d qh) := by
  -- `0 = d(q̂ q̂⁻¹) = dq̂ q̂⁻¹ + q̂ d(q̂⁻¹)`, so `d(q̂⁻¹) = −q̂⁻¹ dq̂ q̂⁻¹`.
  have h0 : d qh * qhi + qh * d qhi = 0 := by rw [← hLq, h1, hd1]
  have hci : qhi * d qh = d qh * qhi := by
    calc qhi * d qh = qhi * d qh * (qh * qhi) := by rw [h1, mul_one]
      _ = qhi * (qh * d qh) * qhi := by rw [hc]; noncomm_ring
      _ = d qh * qhi := by rw [← mul_assoc qhi qh, h2, one_mul]
  calc d qhi = qhi * (qh * d qhi) := by rw [← mul_assoc, h2, one_mul]
    _ = qhi * (-(d qh * qhi)) := by rw [eq_neg_of_add_eq_zero_right h0]
    _ = -(qhi * qhi * d qh) := by rw [← hci]; noncomm_ring

/-- **The parameter commutes with the vertical projection** `πV ω = Θ ι(ω)`, when `ι` is
`A`-linear and `q̂⁻¹` commutes with the contact form `Θ`. -/
theorem piV_mul (ι : Ω →+ Ω) (Θ qhi : Ω) (hι : ∀ ω, ι (qhi * ω) = qhi * ι ω)
    (hΘ : qhi * Θ = Θ * qhi) (ω : Ω) : Θ * ι (qhi * ω) = qhi * (Θ * ι ω) := by
  rw [hι, ← mul_assoc, ← hΘ, mul_assoc]

/-- **The square of `d_q` on forms with a varying graded-central parameter.** With
`T x = q̂⁻¹ (x − πV x) + πV x` and `d_q ω = T(dω)`:
`d_q(d_q ω) = T((1 − q̂⁻¹) d(πV dω) − q̂⁻¹ q̂⁻¹ dq̂ · (dω − πV dω))`. -/
theorem dq_sq_forms (d πV : Ω →+ Ω) (qh qhi : Ω) (h1 : qh * qhi = 1) (h2 : qhi * qh = 1)
    (hd1 : d 1 = 0) (hdd : ∀ ω, d (d ω) = 0)
    (hLq : ∀ ω, d (qh * ω) = d qh * ω + qh * d ω)
    (hLqi : ∀ ω, d (qhi * ω) = d qhi * ω + qhi * d ω)
    (hc : qh * d qh = d qh * qh) (ω : Ω) :
    let T : Ω → Ω := fun x => qhi * (x - πV x) + πV x
    T (d (T (d ω))) =
      T ((1 - qhi) * d (πV (d ω)) + -(qhi * qhi * d qh) * (d ω - πV (d ω))) := by
  intro T
  congr 1
  have hinv := d_inv d qh qhi h1 h2 hd1 hLq hc
  simp only [T, map_add, hLqi, map_sub, hdd, hinv]
  noncomm_ring

/-- **Bundled** (`prop:dq-square-varying-parameter`): items 1–2 in the operator ring `E`,
items 3–4 in the ring `Ω` of forms. -/
theorem dq_square_varying_parameter {E : Type*} [Ring E] (qi πV d ℓ : E) (hdd : d * d = 0)
    (hℓ : d * qi - qi * d = ℓ)
    (dΩ πVΩ ι : Ω →+ Ω) (qh qhi Θ : Ω) (h1 : qh * qhi = 1) (h2 : qhi * qh = 1)
    (hd1 : dΩ 1 = 0) (hddΩ : ∀ ω, dΩ (dΩ ω) = 0)
    (hLq : ∀ ω, dΩ (qh * ω) = dΩ qh * ω + qh * dΩ ω)
    (hLqi : ∀ ω, dΩ (qhi * ω) = dΩ qhi * ω + qhi * dΩ ω)
    (hc : qh * dΩ qh = dΩ qh * qh)
    (hι : ∀ ω, ι (qhi * ω) = qhi * ι ω) (hΘ : qhi * Θ = Θ * qhi) :
    (dq qi πV d * dq qi πV d =
        twist qi πV * ((1 - qi) * (d * πV * d) + ℓ * (1 - πV) * d)) ∧
      (d * qi = qi * d →
        dq qi πV d * dq qi πV d = twist qi πV * ((1 - qi) * (d * πV * d))) ∧
      (∀ ω, dΩ (qhi * ω) - qhi * dΩ ω = dΩ qhi * ω) ∧
      dΩ qhi = -(qhi * qhi * dΩ qh) ∧
      (∀ ω, Θ * ι (qhi * ω) = qhi * (Θ * ι ω)) ∧
      (∀ ω,
        let T : Ω → Ω := fun x => qhi * (x - πVΩ x) + πVΩ x
        T (dΩ (T (dΩ ω))) =
          T ((1 - qhi) * dΩ (πVΩ (dΩ ω)) + -(qhi * qhi * dΩ qh) * (dΩ ω - πVΩ (dΩ ω)))) :=
  ⟨dq_sq_varying qi πV d ℓ hdd hℓ, dq_sq_const qi πV d hdd,
    comm_d_mul dΩ qhi hLqi, d_inv dΩ qh qhi h1 h2 hd1 hLq hc, piV_mul ι Θ qhi hι hΘ,
    dq_sq_forms dΩ πVΩ qh qhi h1 h2 hd1 hddΩ hLq hLqi hc⟩

end Forms

end QOU.PreTranscription.T2DqVaryingParameter
