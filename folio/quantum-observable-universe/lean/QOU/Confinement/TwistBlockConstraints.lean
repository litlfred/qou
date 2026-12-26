import QOU.Confinement.LiveBlocksAudible
import QOU.StandardModel.PhotonInaudibleTL
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The confinement constraints through the ribbon twist

Over a commutative ring `R`, let `A` be an `R`-algebra with central, idempotent, pairwise
orthogonal block elements `e i` summing to `1`, and a central element `T` (the full twist
`Δ²`) acting on block `i` by the scalar `c i` (`T * e i = c i • e i`).

* `aeval_mul_eigen` — a polynomial in `T` acts on an eigenvector by its value at the
  eigenvalue.
* `twist_projector` — for any polynomial `p`, `p(T) = ∑ i, p(c i) • e i`. In particular the
  interpolation polynomial `P_λ = ∏_{μ ≠ λ} (X − c μ)` gives
  `P_λ(T) = V_λ • e λ` with `V_λ = ∏_{μ ≠ λ} (c λ − c μ)`: the block element is a polynomial in
  the twist, up to the factor `V_λ` (no division).
* `twist_trace_constraint` — for the weighted trace `t = ∑ y_i χ_i` of `LiveBlocksAudible`
  with `R`-linear characters, `t(P_λ(T) w) = V_λ * y_λ * χ_λ(w)`.
* `constraint_iff_twist_trace` — over an ordered ring, when `V_λ y_λ > 0`, the confinement
  constraint `χ_λ(w) ≥ 0` holds exactly when `t(P_λ(T) w) ≥ 0`, and
  `constraint_iff_twist_trace_neg` — when `V_λ y_λ < 0`, exactly when `t(P_λ(T) w) ≤ 0`: the
  constraints are inequalities on the Markov trace of twist polynomials times the word.
* `fullTwist_mul_antisym` — on `H₃(q)` the full twist `(σ₀σ₁)³` acts on the
  `q`-antisymmetriser by `q⁻⁶`.

-- Ref: [leitner2026] quantum-universes/full-twist-twists (Δ² acts on each block by θ_D θ_V⁻³)
-- Ref: [leitner2026] knots-particles-confinement/live-blocks-audible
-/

namespace QOU.TwistBlockConstraints

open Finset Polynomial QOU.LiveBlocksAudible

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- A polynomial in `T` acts on an eigenvector of `T` by its value at the eigenvalue. -/
theorem aeval_mul_eigen (T v : A) (c : R) (hT : T * v = c • v) (p : R[X]) :
    aeval T p * v = p.eval c • v := by
  induction p using Polynomial.induction_on with
  | C a => rw [aeval_C, eval_C, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  | add p r hp hr => rw [map_add, add_mul, hp, hr, eval_add, add_smul]
  | monomial n a h =>
    rw [pow_succ, ← mul_assoc, map_mul, aeval_X, mul_assoc, hT, mul_smul_comm, h, smul_smul]
    congr 1
    simp only [eval_mul, eval_X, eval_C, eval_pow]
    ring

omit [DecidableEq ι] in
/-- **A polynomial in the twist is the sum of its values on the blocks.** -/
theorem twist_projector (T : A) (e : ι → A) (c : ι → R)
    (hT : ∀ i, T * e i = c i • e i) (hsum : ∑ i, e i = 1) (p : R[X]) :
    aeval T p = ∑ i, p.eval (c i) • e i := by
  conv_lhs => rw [← mul_one (aeval T p), ← hsum, Finset.mul_sum]
  exact Finset.sum_congr rfl (fun i _ => aeval_mul_eigen T (e i) (c i) (hT i) p)

/-- The interpolation polynomial of block `l`: `∏_{μ ≠ l} (X − c μ)`. -/
noncomputable def interp (c : ι → R) (l : ι) : R[X] :=
  ∏ μ ∈ univ.erase l, (X - Polynomial.C (c μ))

/-- **The block element is a polynomial in the twist**, up to `V_l = ∏_{μ ≠ l} (c l − c μ)`. -/
theorem interp_twist (T : A) (e : ι → A) (c : ι → R)
    (hT : ∀ i, T * e i = c i • e i) (hsum : ∑ i, e i = 1) (l : ι) :
    aeval T (interp c l) = (∏ μ ∈ univ.erase l, (c l - c μ)) • e l := by
  rw [twist_projector T e c hT hsum]
  refine (Finset.sum_eq_single l (fun i _ hi => ?_) (fun h => absurd (mem_univ l) h)).trans ?_
  · rw [interp, eval_prod]
    rw [Finset.prod_eq_zero (i := i) (mem_erase.mpr ⟨hi, mem_univ i⟩) (by simp), zero_smul]
  · rw [interp, eval_prod]
    simp

/-- **The confinement constraint as a twist–trace value.** -/
theorem twist_trace_constraint (T : A) (y : ι → R) (τ : ι → A →+ R) (e : ι → A) (c : ι → R)
    (hT : ∀ i, T * e i = c i • e i) (hsum : ∑ i, e i = 1)
    (hidem : ∀ i, e i * e i = e i) (horth : ∀ i j, i ≠ j → e i * e j = 0)
    (hsmul : ∀ i (r : R) (u : A), τ i (r • u) = r * τ i u) (l : ι) (w : A) :
    trace y τ e (aeval T (interp c l) * w) =
      (∏ μ ∈ univ.erase l, (c l - c μ)) * y l * τ l (e l * w) := by
  rw [interp_twist T e c hT hsum, smul_mul_assoc]
  have hlin : ∀ (r : R) (u : A), trace y τ e (r • u) = r * trace y τ e u := by
    intro r u
    unfold trace
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [mul_smul_comm, hsmul]
    ring
  rw [hlin, trace_block y τ e hidem horth, mul_assoc]

/-- **Over an ordered ring the constraint `χ_l(w) ≥ 0` is a twist–trace inequality.** -/
theorem constraint_iff_twist_trace {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (k x : S) (hk : 0 < k) : 0 ≤ k * x ↔ 0 ≤ x :=
  mul_nonneg_iff_of_pos_left hk

/-- **The negative case:** when `k < 0`, `χ ≥ 0` holds exactly when `k χ ≤ 0`. -/
theorem constraint_iff_twist_trace_neg {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (k x : S) (hk : k < 0) : k * x ≤ 0 ↔ 0 ≤ x := by
  rw [← neg_nonneg, ← neg_mul]
  exact mul_nonneg_iff_of_pos_left (neg_pos.mpr hk)

section H3

open QOU.PhotonInaudibleTL QOU.Mass.BorromeanPhotonFactorisation

variable {q qi : R} {a b : A}

/-- **The full twist acts on the `q`-antisymmetriser by `q⁻⁶`.** -/
theorem fullTwist_mul_antisym (H : HeckeH3Rel (q - qi) a b) (hq : q * qi = 1) :
    (a * b) * (a * b) * (a * b) * antisym qi a b = qi ^ 6 • antisym qi a b := by
  simp only [mul_assoc, b_mul_antisym H hq, a_mul_antisym H hq, mul_smul_comm, smul_smul]
  congr 1
  ring

end H3

/-- **The confinement constraints as twist–trace inequalities (`prop:twist-block-constraints`).**
The four items of the statement, in order: a polynomial in the twist is the sum of its values on
the blocks, and `P_l(T) = V_l e_l`; the trace of `P_l(T) w`; the sign equivalences over an ordered
ring; the full twist on the `q`-antisymmetriser of `H_3(q)`. -/
theorem twist_block_constraints :
    (∀ (T : A) (e : ι → A) (c : ι → R), (∀ i, T * e i = c i • e i) → ∑ i, e i = 1 →
      (∀ p : R[X], aeval T p = ∑ i, p.eval (c i) • e i) ∧
      (∀ l, aeval T (interp c l) = (∏ μ ∈ univ.erase l, (c l - c μ)) • e l) ∧
      ∀ (y : ι → R) (τ : ι → A →+ R), (∀ i, e i * e i = e i) →
        (∀ i j, i ≠ j → e i * e j = 0) → (∀ i (r : R) (u : A), τ i (r • u) = r * τ i u) →
        ∀ l w, trace y τ e (aeval T (interp c l) * w) =
          (∏ μ ∈ univ.erase l, (c l - c μ)) * y l * τ l (e l * w)) ∧
    (∀ {S B : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] [Ring B] [Algebra S B]
      (T : B) (e : ι → B) (c : ι → S) (y : ι → S) (τ : ι → B →+ S),
      (∀ i, T * e i = c i • e i) → ∑ i, e i = 1 → (∀ i, e i * e i = e i) →
        (∀ i j, i ≠ j → e i * e j = 0) → (∀ i (r : S) (u : B), τ i (r • u) = r * τ i u) →
        ∀ l w,
          (0 < (∏ μ ∈ univ.erase l, (c l - c μ)) * y l →
            (0 ≤ τ l (e l * w) ↔ 0 ≤ trace y τ e (aeval T (interp c l) * w))) ∧
          ((∏ μ ∈ univ.erase l, (c l - c μ)) * y l < 0 →
            (0 ≤ τ l (e l * w) ↔ trace y τ e (aeval T (interp c l) * w) ≤ 0))) ∧
    (∀ {q qi : R} {a b : A}, QOU.Mass.BorromeanPhotonFactorisation.HeckeH3Rel (q - qi) a b →
      q * qi = 1 → (a * b) * (a * b) * (a * b) * QOU.PhotonInaudibleTL.antisym qi a b
        = qi ^ 6 • QOU.PhotonInaudibleTL.antisym qi a b) := by
  refine ⟨fun T e c hT hsum => ⟨twist_projector T e c hT hsum, interp_twist T e c hT hsum,
    fun y τ hidem horth hsmul l w => twist_trace_constraint T y τ e c hT hsum hidem horth hsmul l w⟩,
    fun T e c y τ hT hsum hidem horth hsmul l w => ?_, fun H hq => fullTwist_mul_antisym H hq⟩
  rw [twist_trace_constraint T y τ e c hT hsum hidem horth hsmul l w]
  exact ⟨fun hk => (constraint_iff_twist_trace _ _ hk).symm,
    fun hk => (constraint_iff_twist_trace_neg _ _ hk).symm⟩

end QOU.TwistBlockConstraints
