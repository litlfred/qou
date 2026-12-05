import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreAveraging

The averaging operation of the mass tower, on one channel block (owner idea, 2026-12-04 ~18:06Z:
"the observable is potentially many states, and we see the average across the Hecke class").
At colour `k` a word acts on `V_k^{⊗n} = ⊕_J V_J ⊗ M_J`; averaging over conjugation projects each
block `M_J` onto its scalars, `E(A) = (tr A · d⁻¹) · 1`. Stated over a commutative ring `R` with an
inverse `dinv` of the block dimension supplied as data (base-ring rule §7c; that such an inverse is
needed at all is `CentreAveragingRing.isUnit_card_of_tracial_state`):

* `avg_conj`: `E(P A P⁻¹) = E(A)` for every invertible `P` (no presentation dependence);
* `trace_avg`, `avg_idem`, `avg_one`: `E` preserves the trace, is idempotent and unital;
* `avg_mul_scalar`, `avg_central`: `E` is `R`-linear and central elements pass through, so every
  divided power of the twist does too;
* `channel_cauchy_schwarz`: for weights `a_J = w_J d_J ≥ 0` and channel values `u_J = t_J / d_J`,
  `(Σ a u)² ≤ (Σ a)(Σ a u²)` over an ordered commutative ring (no square roots, no division).
  With `Σ a = [k+1]ⁿ` this is `x^Z ≤ 1`.

Human statement: *averaging a block over conjugation replaces it by its normalised trace; this is
conjugation invariant, unital, idempotent and trace preserving, commutes with central elements,
and the averaged fidelity is at most 1 (weighted Cauchy–Schwarz).*

Probe: `computations/probes/meson_electron/n23_centre_projection_probe.py`.
Ledger: `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` (N23 route 3).

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [ghj1989] F. Goodman, P. de la Harpe, V. F. R. Jones, Coxeter graphs and towers of
--   algebras, MSRI Publ. 14, Springer (1989), Ch. 2.
-/

namespace QOU.MassTheory.CentreAveraging

open Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- The block average: `E(A) = (tr A · dinv) · 1`, `dinv` an inverse of `d = dim M_J`. -/
def avg (dinv : R) (A : Matrix n n R) : Matrix n n R :=
  (A.trace * dinv) • (1 : Matrix n n R)

/-- **No presentation dependence**: conjugate words have the same average. -/
theorem avg_conj (dinv : R) (A P : Matrix n n R) (hP : IsUnit P.det) :
    avg dinv (P * A * P⁻¹) = avg dinv A := by
  unfold avg
  rw [Matrix.trace_mul_cycle, Matrix.nonsing_inv_mul _ hP, Matrix.one_mul]

/-- `E` preserves the trace. -/
theorem trace_avg (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) (A : Matrix n n R) :
    (avg dinv A).trace = A.trace := by
  simp only [avg, trace_smul, trace_one, smul_eq_mul]
  rw [mul_assoc, mul_comm dinv, hd, mul_one]

/-- `E` fixes the identity. -/
theorem avg_one (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) :
    avg dinv (1 : Matrix n n R) = 1 := by
  simp [avg, trace_one, hd]

/-- `E` is idempotent. -/
theorem avg_idem (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) (A : Matrix n n R) :
    avg dinv (avg dinv A) = avg dinv A := by
  unfold avg
  rw [show ((A.trace * dinv) • (1 : Matrix n n R)).trace = A.trace from trace_avg dinv hd A]

/-- `E` is linear over scalars. -/
theorem avg_mul_scalar (dinv c : R) (A : Matrix n n R) :
    avg dinv (c • A) = c • avg dinv A := by
  simp only [avg, trace_smul, smul_eq_mul, smul_smul]
  ring_nf

/-- A central element `z • 1` (the twist on a block) passes through the average, so any
(divided-power) series in it does too. -/
theorem avg_central (dinv z : R) (A : Matrix n n R) :
    avg dinv ((z • (1 : Matrix n n R)) * A) = z • avg dinv A := by
  rw [Matrix.smul_mul, Matrix.one_mul, avg_mul_scalar]

/-- **Channel Cauchy–Schwarz** (weighted, division-free): for `a ≥ 0`,
`(Σ a u)² ≤ (Σ a)(Σ a u²)`. With `a_J = [J+1] d_J`, `u_J = t_J / d_J` and `Σ a = [k+1]ⁿ` this is
`x^Z ≤ 1`. Proof: twice the gap is `Σᵢ Σⱼ aᵢ aⱼ (uᵢ − uⱼ)² ≥ 0`. -/
theorem channel_cauchy_schwarz {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {ι : Type*} (s : Finset ι) (a u : ι → S) (ha : ∀ i ∈ s, 0 ≤ a i) :
    (∑ i ∈ s, a i * u i) ^ 2 ≤ (∑ i ∈ s, a i) * ∑ i ∈ s, a i * u i ^ 2 := by
  have key : 2 * ((∑ i ∈ s, a i) * (∑ i ∈ s, a i * u i ^ 2) - (∑ i ∈ s, a i * u i) ^ 2) =
      ∑ i ∈ s, ∑ j ∈ s, a i * a j * (u i - u j) ^ 2 := by
    have A1 : (∑ i ∈ s, a i) * (∑ i ∈ s, a i * u i ^ 2) =
        ∑ i ∈ s, ∑ j ∈ s, a i * a j * u j ^ 2 := by
      rw [Finset.sum_mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    have A2 : (∑ i ∈ s, a i) * (∑ i ∈ s, a i * u i ^ 2) =
        ∑ i ∈ s, ∑ j ∈ s, a i * a j * u i ^ 2 := by
      rw [A1, Finset.sum_comm]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    have B : (∑ i ∈ s, a i * u i) ^ 2 = ∑ i ∈ s, ∑ j ∈ s, a i * u i * (a j * u j) := by
      rw [sq, Finset.sum_mul_sum]
    have e1 : ∀ i j, a i * a j * (u i - u j) ^ 2 =
        a i * a j * u i ^ 2 + a i * a j * u j ^ 2 - 2 * (a i * u i * (a j * u j)) := fun i j => by ring
    have R : ∑ i ∈ s, ∑ j ∈ s, a i * a j * (u i - u j) ^ 2 =
        ∑ i ∈ s, ∑ j ∈ s, a i * a j * u i ^ 2 + ∑ i ∈ s, ∑ j ∈ s, a i * a j * u j ^ 2 -
          2 * ∑ i ∈ s, ∑ j ∈ s, a i * u i * (a j * u j) := by
      simp only [e1, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum]
    rw [R, ← A1, ← A2, ← B]
    ring
  have hnn : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, a i * a j * (u i - u j) ^ 2 :=
    Finset.sum_nonneg fun i hi => Finset.sum_nonneg fun j hj =>
      mul_nonneg (mul_nonneg (ha i hi) (ha j hj)) (sq_nonneg _)
  have : 0 ≤ (∑ i ∈ s, a i) * (∑ i ∈ s, a i * u i ^ 2) - (∑ i ∈ s, a i * u i) ^ 2 := by
    rw [← key] at hnn; linarith
  linarith

end QOU.MassTheory.CentreAveraging
