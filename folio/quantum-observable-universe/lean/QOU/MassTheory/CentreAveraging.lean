import Mathlib.LinearAlgebra.Trace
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

variable {R : Type*} [CommRing R]
variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The block average: `E(A) = (tr A · dinv) · 1`, `dinv` an inverse of `d = rank_R M`. -/
noncomputable def avg (dinv : R) (A : Module.End R M) : Module.End R M :=
  (LinearMap.trace R M A * dinv) • (1 : Module.End R M)

/-- **No presentation dependence**: conjugate words have the same average. -/
theorem avg_conj (dinv : R) (A : Module.End R M) (P : (Module.End R M)ˣ) :
    avg dinv ((P : Module.End R M) * A * (↑P⁻¹ : Module.End R M)) = avg dinv A := by
  unfold avg
  rw [LinearMap.trace_mul_comm, ← mul_assoc, P.inv_mul, one_mul]

/-- `E` preserves the trace. -/
theorem trace_avg [Module.Free R M] [Module.Finite R M] [Nontrivial R]
    (dinv : R) (hd : (Module.finrank R M : R) * dinv = 1) (A : Module.End R M) :
    LinearMap.trace R M (avg dinv A) = LinearMap.trace R M A := by
  simp only [avg, map_smul, Module.End.one_eq_id, LinearMap.trace_id, smul_eq_mul]
  rw [mul_assoc, mul_comm dinv, hd, mul_one]

/-- `E` fixes the identity. -/
theorem avg_one [Module.Free R M] [Module.Finite R M] [Nontrivial R]
    (dinv : R) (hd : (Module.finrank R M : R) * dinv = 1) :
    avg dinv (1 : Module.End R M) = 1 := by
  simp [avg, Module.End.one_eq_id, LinearMap.trace_id, hd]

/-- `E` is idempotent. -/
theorem avg_idem [Module.Free R M] [Module.Finite R M] [Nontrivial R]
    (dinv : R) (hd : (Module.finrank R M : R) * dinv = 1) (A : Module.End R M) :
    avg dinv (avg dinv A) = avg dinv A := by
  have htr := trace_avg dinv hd A
  unfold avg at htr ⊢
  rw [htr]

/-- `E` is linear over scalars. -/
theorem avg_mul_scalar (dinv c : R) (A : Module.End R M) :
    avg dinv (c • A) = c • avg dinv A := by
  simp only [avg, map_smul, smul_eq_mul, smul_smul]
  congr 1
  ring

/-- A central element `z • 1` (the twist on a block) passes through the average, so any
(divided-power) series in it does too. -/
theorem avg_central (dinv z : R) (A : Module.End R M) :
    avg dinv ((z • (1 : Module.End R M)) * A) = z • avg dinv A := by
  rw [smul_mul_assoc, one_mul, avg_mul_scalar]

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
