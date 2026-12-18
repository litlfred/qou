import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Non-Volume Frobenius/Schur Boson Ratios on `T(2,4)`, `T(3,5)`, and `T(2,6)` (`qou-vexf`)

Formalizes Gate 2 (`qou-vexf` follow-up on PR `#9198` `WeakScaleFactorisation` and `#9204`) over a
generic commutative ring `K` (§7c: zero `ℝ`, zero empirical literals, zero `sorry`). Inverses are
`Ring.inverse` and nonvanishing hypotheses are `IsUnit`; over a field these read `x⁻¹`, `x / y`
and `x ≠ 0`, so every statement is the field statement there:

1. **Exact Convention-D Ocneanu–Markov Traces on `H₂(q)` (`T(2,4) = σ₀⁴`, `T(2,6) = σ₀⁶`).**
   With `z_D(q) = q³ / (q² + 1)` (`WeakVertexT35.zDR`), the unique two-row (`SU(2)`) Wedderburn
   weights on `H₂(q) ≅ K_{(2)} ⊕ K_{(1,1)}` satisfying `tr_M(1) = 1` and `tr_M(σ₀) = z_D(q)` are
   `y_{(2)}^D = (q⁴ + q² + 1) / (q² + 1)²` and `y_{(1,1)}^D = q² / (q² + 1)²`. They agree
   identically with Hecke normal-form reduction `σ₀⁴ = (h³ + 2h) σ₀ + (h² + 1)`
   (`ocneanuD2_sigma0_pow4_eq_hecke`) and yield closed forms for `T(2,4)` and `T(2,6)`.

2. **4-Strand Realization `T(4,2) = (σ₀σ₁σ₂)² ∈ H₄(q)` & Markov Stabilization Invariance.**
   On `H₄(q)`, the `SU(2)` Temperley–Lieb quotient retains `(4)`, `(3,1)`, and `(2,2)`
   (`y4_partition_of_unity`), satisfies the exact five-block Schur–Plancherel identity
   `∑_{λ ⊢ 4} f_λ / c_λ(q) = 1` (`h4_schur_plancherel_sum_eq_one`), and obeys two-step positive
   Markov stabilization `tr_M^D((σ₀σ₁σ₂)²) = z_D(q)² · tr_M^D(σ₀⁴)` (`traceT42H4_eq_zD_sq_mul_T24`),
   so the link-stabilized functional `z_D^{-(n-1)} tr_M^D` is strictly strand-rank invariant
   (`linkStabilized_T42_eq_T24`).

3. **Tree-Level Weinberg Ratios `sin²θ_W = 1 - (M_W / M_Z)²` Without Fitted Parameters.**
   Connecting directly to `WeakVertexT35.weakVertexTraceR` (`tr_M^D((σ₀σ₁)⁵)` in `H₃(q)`):
   - Cross-rank `(T(2,4) ∈ H₂, T(3,5) ∈ H₃)` ratios depend strongly on the `H_n` Schur carrier:
     at `q = 1`, raw Markov gives `sin²θ_W = -15`, Poincaré–Schur `M3a` gives `-7/9`, and
     irrep-by-irrep Wenzl–Higman Schur `M4` gives `17/81` (`weinbergSinSq_M4_T24_T35_one`).
   - Same-rank 2-component boson-triplet `(T(2,4), T(2,6)) ⊂ H₂(q)` cancels every `H₂`-level
     prefactor (`z_D`, `c_{(2)}`, `[2]_q!/q²`, `ℏ_q⁻²`) identically (`weinbergSinSq_scale_invariant`),
     collapsing `M1`–`M3c` to `M_W / M_Z = q²(q¹⁰ + q⁸ + q⁶ + 1) / (q¹⁴ + q¹² + q¹⁰ + 1)` with
     custodial unbroken-limit `sin²θ_W(1) = 0` (`weinbergSinSq_T24_T26_one`).

-- Ref: [leitner2026] beans qou-vexf, qou-qzvs
-- Ref: [wenzl1988] Hecke algebras of type A_n and subfactors
-- Ref: [geckpfeiffer2000] Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras, Ch. 8–9
-/

namespace QOU.StandardModel.TorusLinkElectroweakSchurRatio

open QOU.Braiding.WeakVertexT35

variable {K : Type*} [CommRing K]

/-- If `a * b = 1` then `a⁻¹ = b`. -/
theorem inverse_eq_of_mul_eq_one (a b : K) (h : a * b = 1) : Ring.inverse a = b := by
  have et := Ring.inverse_mul_cancel a (IsUnit.of_mul_eq_one (a := a) b h)
  linear_combination (-Ring.inverse a) * h + b * et

/-! ## Section 1: Convention-D Ocneanu–Markov Trace on `H₂(q)` (`T(2,4)` and `T(2,6)`) -/

/-- Convention-D Wedderburn weight `y_{(2)}^D(q) = (q⁴ + q² + 1) / (q² + 1)²` on `H₂(q)`. -/
noncomputable def y2Triv (q : K) : K := (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- Convention-D Wedderburn weight `y_{(1,1)}^D(q) = q² / (q² + 1)²` on `H₂(q)`. -/
noncomputable def y2Sign (q : K) : K := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- Convention-D Wedderburn trace functional on `H₂(q)` applied to eigenvalues `(a, b)`. -/
noncomputable def ocneanuD2 (q a b : K) : K := y2Triv q * a + y2Sign q * b

/-- Closed-form Convention-D Markov trace of `T(2,4) = σ₀⁴ ∈ H₂(q)`. -/
noncomputable def traceT24H2 (q : K) : K :=
  (q ^ 10 + q ^ 8 + q ^ 6 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1) ^ 2)

/-- Closed-form Convention-D Markov trace of `T(2,6) = σ₀⁶ ∈ H₂(q)`. -/
noncomputable def traceT26H2 (q : K) : K :=
  (q ^ 14 + q ^ 12 + q ^ 10 + 1) * Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 2)

theorem ocneanuD2_basis_one (q : K) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuD2 q 1 1 = 1 := by
  have es := Ring.mul_inverse_cancel _ h2
  unfold ocneanuD2 y2Triv y2Sign
  simp only [← Ring.inverse_pow]
  · linear_combination (q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1) * es

theorem ocneanuD2_basis_sigma0 (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuD2 q q (-Ring.inverse q) = zDR q := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ h2
  unfold ocneanuD2 y2Triv y2Sign zDR
  simp only [← Ring.inverse_pow]
  · linear_combination (-q*Ring.inverse (q ^ 2 + 1)*(q^4*Ring.inverse (q ^ 2 + 1)
      + q^2*Ring.inverse (q ^ 2 + 1) - q^2 + Ring.inverse (q ^ 2 + 1))) * e
      + (q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)) * es

/-- Hecke normal-form consistency: `ocneanuD2` on `σ₀⁴` agrees with `(h³ + 2h) z_D + (h² + 1)`. -/
theorem ocneanuD2_sigma0_pow4_eq_hecke (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuD2 q (q ^ 4) ((Ring.inverse q) ^ 4) =
      ((hqR q) ^ 3 + 2 * hqR q) * zDR q + ((hqR q) ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  unfold ocneanuD2 y2Triv y2Sign zDR hqR
  simp only [QStep.stepTwo, ← Ring.inverse_pow]
  · linear_combination (-q^11*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2
      + 3*q^10*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^2 - q^10*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^9*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^2 - q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2
      + q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1) - q^9*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 + q^8*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2
      + 4*q^8*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^8*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1) - q^8*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2
      + q^8*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) - q^8*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^7*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2
      + 3*q^7*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1) - q^7*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^2 - q^7*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1) - q^7*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2
      + q^7*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + q^6*Ring.inverse q^6*Ring.inverse (q ^ 2
      + 1)^2 - q^6*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)
      + 3*q^6*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2
      + q^6*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1) - q^6*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)^2 - q^6*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) - q^6*Ring.inverse (q ^ 2 + 1)^2
      + q^6*Ring.inverse (q ^ 2 + 1) - q^5*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^2 - q^5*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)
      + q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)
      + q^5*Ring.inverse q^3 - q^5*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q^4*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^2 - q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1) - 2*q^4*Ring.inverse q^4
      + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)
      + q^4*Ring.inverse q^2 - q^4*Ring.inverse (q ^ 2 + 1)^2 + 2*q^4*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2
      + q^3*Ring.inverse q^5 - q^3*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q^3 - 2*q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q^3*Ring.inverse q - q^2*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2
      + q^2*Ring.inverse q^4 - q^2*Ring.inverse q^2 + q^2 + q*Ring.inverse q^3 - q*Ring.inverse q
      + Ring.inverse q^2 + 1) * e + (q^4*Ring.inverse q^4*(q^6*Ring.inverse (q ^ 2
      + 1) - 3*q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + 3*q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + 3*q^4*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1) - 4*q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q^2*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + 2*q^2*Ring.inverse (q ^ 2 + 1)
      + q^2 - 2*q*Ring.inverse q*Ring.inverse (q ^ 2 + 1) - 2*q*Ring.inverse q
      + Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse q^2 + Ring.inverse (q ^ 2 + 1)
      + 1)) * es

theorem traceT24H2_eq (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuD2 q (q ^ 4) ((Ring.inverse q) ^ 4) = traceT24H2 q := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  unfold ocneanuD2 y2Triv y2Sign traceT24H2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-Ring.inverse (q ^ 2 + 1)^2*(q*Ring.inverse q + 1)*(q^8 + q^6
      + q^4 - Ring.inverse q^2)) * e

theorem traceT26H2_eq (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuD2 q (q ^ 6) ((Ring.inverse q) ^ 6) = traceT26H2 q := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  unfold ocneanuD2 y2Triv y2Sign traceT26H2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-Ring.inverse (q ^ 2 + 1)^2*(q*Ring.inverse q + 1)*(q^12*Ring.inverse q^2
      + q^10*Ring.inverse q^2 + q^10 + q^8*Ring.inverse q^2 + q^8 + q^6 - Ring.inverse q^4)) * e

theorem traceT24H2_one (h2 : IsUnit (2 : K)) : traceT24H2 (1 : K) = 1 := by
  have e4 := Ring.mul_inverse_cancel _ (h2.mul h2)
  unfold traceT24H2
  norm_num at e4 ⊢
  linear_combination e4

theorem traceT26H2_one (h2 : IsUnit (2 : K)) : traceT26H2 (1 : K) = 1 := by
  have e4 := Ring.mul_inverse_cancel _ (h2.mul h2)
  unfold traceT26H2
  norm_num at e4 ⊢
  linear_combination e4

/-! ## Section 2: `H₄(q)` 4-Strand Realization `T(4,2) = (σ₀σ₁σ₂)²` & Schur–Plancherel Laws -/

/-- Convention-D Wedderburn weight `y_{(4)}^D(q)` on `H₄(q)`. -/
noncomputable def y4Triv (q : K) : K :=
  (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 4)

/-- Convention-D Wedderburn weight `y_{(3,1)}^D(q)` on `H₄(q)`. -/
noncomputable def y4Refl (q : K) : K :=
  q ^ 2 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 4)

/-- Convention-D Wedderburn weight `y_{(2,2)}^D(q)` on `H₄(q)`. -/
noncomputable def y4TwoTwo (q : K) : K := q ^ 4 * Ring.inverse ((q ^ 2 + 1) ^ 4)

/-- Closed-form Convention-D Markov trace of `T(4,2) = (σ₀σ₁σ₂)² ∈ H₄(q)`
(`χ_{(4)} = q⁶`, `χ_{(3,1)} = -q²`, `χ_{(2,2)} = 2`). -/
noncomputable def traceT42H4 (q : K) : K :=
  y4Triv q * q ^ 6 + y4Refl q * (-q ^ 2) + y4TwoTwo q * 2

theorem y4_partition_of_unity (q : K) (h2 : IsUnit (q ^ 2 + 1)) :
    y4Triv q + 3 * y4Refl q + 2 * y4TwoTwo q = 1 := by
  have es := Ring.mul_inverse_cancel _ h2
  unfold y4Triv y4Refl y4TwoTwo
  simp only [← Ring.inverse_pow]
  · linear_combination ((q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
      + 1)*(q^4*Ring.inverse (q ^ 2 + 1)^2 + 2*q^2*Ring.inverse (q ^ 2 + 1)^2
      + Ring.inverse (q ^ 2 + 1)^2 + 1)) * es

/-- **Two-step Markov stabilization identity:** `tr_M^D((σ₀σ₁σ₂)²) = z_D(q)² · tr_M^D(σ₀⁴)`. -/
theorem traceT42H4_eq_zD_sq_mul_T24 (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    traceT42H4 q = zDR q ^ 2 * traceT24H2 q := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ h2
  unfold traceT42H4 y4Triv y4Refl y4TwoTwo zDR traceT24H2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-q^4*Ring.inverse (q ^ 2 + 1)^4*(q^2 + 1)*(q*Ring.inverse q + 1)*(q^8
      + q^4 - q^2 + 1)) * e

/-- **Link-stabilized strand-rank invariance:** `z_D⁻³ tr_M^D(β_{4,2}) = z_D⁻¹ tr_M^D(β_{2,4})`. -/
theorem linkStabilized_T42_eq_T24 (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    traceT42H4 q * Ring.inverse (zDR q ^ 3) = traceT24H2 q * Ring.inverse (zDR q) := by
  have hz : IsUnit (zDR q) := (hq.pow 3).mul (isUnit_ringInverse.2 h2)
  have ez := Ring.mul_inverse_cancel _ hz
  rw [traceT42H4_eq_zD_sq_mul_T24 q hq h2, ← Ring.inverse_pow]
  linear_combination (traceT24H2 q * Ring.inverse (zDR q) * (zDR q * Ring.inverse (zDR q) + 1)) * ez

/-- Balanced `q`-integer `[k]_q` for `k = 2, 3, 4` and Wenzl–Geck–Pfeiffer Schur elements on `H₂, H₃, H₄`. -/
noncomputable def qInt2 (q : K) : K := q + Ring.inverse q
noncomputable def qInt3 (q : K) : K := q ^ 2 + 1 + (Ring.inverse q) ^ 2
noncomputable def qInt4 (q : K) : K := q ^ 3 + q + Ring.inverse q + (Ring.inverse q) ^ 3

noncomputable def c2Triv (q : K) : K := q * qInt2 q
noncomputable def c2Sign (q : K) : K := Ring.inverse q * qInt2 q
noncomputable def c3Triv (q : K) : K := q ^ 3 * qInt2 q * qInt3 q
noncomputable def c3Std (q : K) : K := qInt3 q
noncomputable def c4Triv (q : K) : K := q ^ 6 * qInt2 q * qInt3 q * qInt4 q
noncomputable def c4Refl (q : K) : K := q ^ 2 * qInt4 q * qInt2 q
noncomputable def c4TwoTwo (q : K) : K := qInt3 q * qInt2 q ^ 2
noncomputable def c4TwoOneOne (q : K) : K := (Ring.inverse q) ^ 2 * qInt4 q * qInt2 q
noncomputable def c4Sign (q : K) : K := (Ring.inverse q) ^ 6 * qInt2 q * qInt3 q * qInt4 q

/-- **Exact Plancherel Schur partition of unity on `H₄(q)`:**
`1/c_{(4)} + 3/c_{(3,1)} + 2/c_{(2,2)} + 3/c_{(2,1,1)} + 1/c_{(1⁴)} = 1`. -/
theorem h4_schur_plancherel_sum_eq_one (q : K) (hq : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1)) :
    Ring.inverse (c4Triv q) + 3 * Ring.inverse (c4Refl q) + 2 * Ring.inverse (c4TwoTwo q) +
      3 * Ring.inverse (c4TwoOneOne q) + Ring.inverse (c4Sign q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  have i1 : Ring.inverse (c4Triv q) =
      Ring.inverse (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + q ^ 2 + 1) *
        Ring.inverse (q ^ 4 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold c4Triv qInt2 qInt3 qInt4
    · linear_combination (-q^17*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1)*Ring.inverse (q ^ 4 + 1) - q^16*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^15*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^15*Ring.inverse q^3*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^14*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^14*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^13*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 3*q^13*Ring.inverse q^3*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - q^13*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^12*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^12*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^12*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1)*Ring.inverse (q ^ 4 + 1) - 6*q^11*Ring.inverse q^5*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^11*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 3*q^11*Ring.inverse q*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 6*q^10*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^10*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 2*q^10*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^9*Ring.inverse q^5*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 6*q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 4*q^9*Ring.inverse q*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^8*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 4*q^8*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 3*q^7*Ring.inverse q^5*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 4*q^7*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 2*q^7*Ring.inverse q*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 2*q^6*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^6*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4 + 1) + q^5*Ring.inverse q^5
        + q^4*Ring.inverse q^4 + q^3*Ring.inverse q^3 + q^2*Ring.inverse q^2 + q*Ring.inverse q
        + 1) * e + (q^6*Ring.inverse q^6*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * e2 + (q^6*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * e3
        + (q^6*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*(q^2
        + 1)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e4
  have i2 : Ring.inverse (c4Refl q) =
      q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold c4Refl qInt2 qInt4
    · linear_combination (-q^11*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^10*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^9*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^8*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^7*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^7*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^6*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^6*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1)
        + q^3*Ring.inverse q^3 + q^2*Ring.inverse q^2 + q*Ring.inverse q + 1) * e
        + (q^4*Ring.inverse q^4*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * e2 + (q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * e4
  have i3 : Ring.inverse (c4TwoTwo q) =
      q ^ 4 * Ring.inverse (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + q ^ 2 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold c4TwoTwo qInt2 qInt3
    · linear_combination (-q^11*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1) - q^10*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1) - 3*q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1) - q^9*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 3*q^8*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 4*q^7*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 3*q^7*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 4*q^6*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - q^6*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 3*q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - 2*q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1) - q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)
        + q^3*Ring.inverse q^3 + q^2*Ring.inverse q^2 + q*Ring.inverse q + 1) * e
        + (q^4*Ring.inverse q^4*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * e2 + (q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * e3
  have i4 : Ring.inverse (c4TwoOneOne q) =
      q ^ 6 * Ring.inverse (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold c4TwoOneOne qInt2 qInt4
    · linear_combination (-q^13*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^12*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^11*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^11*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^10*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^10*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^9*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^9*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^8*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^8*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^7*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - 2*q^7*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + 1) - q^6*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1)
        + q^5*Ring.inverse q^5 + q^4*Ring.inverse q^4 + q^3*Ring.inverse q^3
        + q^2*Ring.inverse q^2 + q*Ring.inverse q + 1) * e
        + (q^6*Ring.inverse q^6*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * e2 + (q^6*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * e4
  have i5 : Ring.inverse (c4Sign q) =
      q ^ 12 * Ring.inverse (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + q ^ 2 + 1) *
        Ring.inverse (q ^ 4 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold c4Sign qInt2 qInt3 qInt4
    · linear_combination (-q^23*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
        + q ^ 2 + 1)*Ring.inverse (q ^ 4 + 1) - q^22*Ring.inverse q^10*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^21*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^21*Ring.inverse q^9*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^20*Ring.inverse q^10*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^20*Ring.inverse q^8*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^19*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 3*q^19*Ring.inverse q^9*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - q^19*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^18*Ring.inverse q^10*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^18*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^18*Ring.inverse q^6*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 6*q^17*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^17*Ring.inverse q^9*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^17*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 6*q^16*Ring.inverse q^10*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^16*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 2*q^16*Ring.inverse q^6*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 5*q^15*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 6*q^15*Ring.inverse q^9*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 4*q^15*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 5*q^14*Ring.inverse q^10*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 4*q^14*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - q^14*Ring.inverse q^6*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 3*q^13*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 4*q^13*Ring.inverse q^9*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - 2*q^13*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) - 2*q^12*Ring.inverse q^10*Ring.inverse (q ^ 2
        + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
        + 1) - q^12*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*Ring.inverse (q ^ 4 + 1) + q^11*Ring.inverse q^11 + q^10*Ring.inverse q^10
        + q^9*Ring.inverse q^9 + q^8*Ring.inverse q^8 + q^7*Ring.inverse q^7
        + q^6*Ring.inverse q^6 + q^5*Ring.inverse q^5 + q^4*Ring.inverse q^4
        + q^3*Ring.inverse q^3 + q^2*Ring.inverse q^2 + q*Ring.inverse q + 1) * e
        + (q^12*Ring.inverse q^12*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * e2 + (q^12*Ring.inverse q^12*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * e3
        + (q^12*Ring.inverse q^12*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*(q^2 + 1)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e4
  rw [i1, i2, i3, i4, i5]
  · linear_combination ((q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
      + 1)*(3*q^10*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
      + 1)*Ring.inverse (q ^ 4 + 1) + 5*q^8*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4
      + q ^ 2 + 1)*Ring.inverse (q ^ 4 + 1) + 6*q^6*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
      + 1) - 3*q^6*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1)
      + 5*q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
      + 1) - 2*q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + 3*q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
      + 1) - 3*q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1) + 1)) * e2
      + (Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2*(2*q^8*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
      + 1) - 3*q^6*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1)
      + 2*q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*Ring.inverse (q ^ 4
      + 1) - 2*q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 3*q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + 1) + 1)) * e3
      + (-Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*(q^2
      + 1)^2*(2*q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 4 + q ^ 2 + 1) - 1)*(q^2 - q
      + 1)*(q^2 + q + 1)) * e4

/-! ## Section 3: Implied Tree-Level Weinberg Ratios `sin²θ_W = 1 - (M_W / M_Z)²` -/

/-- Tree-level Weinberg ratio `sin²θ_W = 1 - (M_W / M_Z)²`. -/
noncomputable def weinbergSinSq (mW mZ : K) : K := 1 - (mW * Ring.inverse mZ) ^ 2

/-- **Common-prefactor invariance:** scaling both `mW` and `mZ` by any unit carrier factor `S`
leaves `sin²θ_W` strictly unchanged. -/
theorem weinbergSinSq_scale_invariant (S mW mZ : K) (hS : IsUnit S) :
    weinbergSinSq (S * mW) (S * mZ) = weinbergSinSq mW mZ := by
  have e := Ring.mul_inverse_cancel S hS
  unfold weinbergSinSq
  rw [Ring.mul_inverse_rev]
  linear_combination (-(mW * Ring.inverse mZ) ^ 2 * (S * Ring.inverse S + 1)) * e

/-- `W(1) = 1/4` in the ring form. -/
theorem weakVertexTraceR_one : weakVertexTraceR (1 : K) = Ring.inverse 4 := by
  unfold weakVertexTraceR
  norm_num

/-- Raw Markov `M1` Weinberg ratio on `(W = T(2,4) ∈ H₂, Z = T(3,5) ∈ H₃)` equals `-15` at `q = 1`. -/
theorem weinbergSinSq_M1_T24_T35_one (h2 : IsUnit (2 : K)) :
    weinbergSinSq (traceT24H2 (1 : K)) (weakVertexTraceR (1 : K)) = -15 := by
  have h4 : IsUnit (4 : K) := by rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  rw [traceT24H2_one h2, weakVertexTraceR_one]
  unfold weinbergSinSq
  rw [inverse_eq_of_mul_eq_one _ 4 (Ring.inverse_mul_cancel _ h4)]
  norm_num

/-- Poincaré–Schur `M3a` Weinberg ratio on `(T(2,4) ∈ H₂, T(3,5) ∈ H₃)` equals `-7/9` at `q = 1`. -/
theorem weinbergSinSq_M3a_T24_T35_one (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    weinbergSinSq (traceT24H2 (1 : K) * c2Triv (1 : K))
        (weakVertexTraceR (1 : K) * c3Triv (1 : K)) = -7 * Ring.inverse 9 := by
  have h4 : IsUnit (4 : K) := by rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  have h9 : IsUnit (9 : K) := by rw [show (9 : K) = 3 * 3 by norm_num]; exact h3.mul h3
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  have e9 := Ring.mul_inverse_cancel _ h9
  rw [traceT24H2_one h2, weakVertexTraceR_one]
  unfold weinbergSinSq c2Triv c3Triv qInt2 qInt3
  simp only [Ring.inverse_one, one_pow, one_mul, Ring.mul_inverse_rev,
    inverse_eq_of_mul_eq_one _ 4 (Ring.inverse_mul_cancel _ h4)]
  norm_num
  · linear_combination (-(2*Ring.inverse 2
      + 1)*(576*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 9
      - 64*Ring.inverse 2^2*Ring.inverse 3^2 + 7*Ring.inverse 9 + 1)) * e2
      + (-4*Ring.inverse 2^2*(3*Ring.inverse 3
      + 1)*(576*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 9
      - 64*Ring.inverse 2^2*Ring.inverse 3^2 + 7*Ring.inverse 9 + 1)) * e3
      + (36*Ring.inverse 2^2*Ring.inverse 3^2*(8*Ring.inverse 2*Ring.inverse 3
      - 1)*(8*Ring.inverse 2*Ring.inverse 3 + 1)) * e9

/-- Irrep-by-irrep Wenzl–Higman Schur functional `M4` on `T(2,4) ∈ H₂` and `T(3,5) ∈ H₃`. -/
noncomputable def schurIrrepT24H2 (q : K) : K :=
  c2Triv q * y2Triv q * q ^ 4 + c2Sign q * y2Sign q * (Ring.inverse q) ^ 4

noncomputable def schurIrrepT35H3 (q : K) : K :=
  c3Triv q * yTrivR q * q ^ 10 + c3Std q * yStdR q * (-1)

/-- **Classical `q = 1` value of irrep-weighted Schur `M4` on `(T(2,4), T(3,5))` is `17/81`.** -/
theorem weinbergSinSq_M4_T24_T35_one (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    weinbergSinSq (schurIrrepT24H2 (1 : K)) (schurIrrepT35H3 (1 : K)) =
      17 * Ring.inverse 81 := by
  have h4 : IsUnit (4 : K) := by rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  have h9 : IsUnit (9 : K) := by rw [show (9 : K) = 3 * 3 by norm_num]; exact h3.mul h3
  have h81 : IsUnit (81 : K) := by rw [show (81 : K) = 9 * 9 by norm_num]; exact h9.mul h9
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  have e9 := Ring.mul_inverse_cancel _ h9
  have e81 := Ring.mul_inverse_cancel _ h81
  have ht24 : schurIrrepT24H2 (1 : K) = 2 := by
    unfold schurIrrepT24H2 c2Triv c2Sign y2Triv y2Sign qInt2
    norm_num
    · linear_combination (2) * e4
  have ht35 : schurIrrepT35H3 (1 : K) = 9 * Ring.inverse 4 := by
    unfold schurIrrepT35H3 c3Triv c3Std yTrivR yStdR qInt2 qInt3
    norm_num
    · ring
  rw [ht24, ht35]
  unfold weinbergSinSq
  rw [Ring.mul_inverse_rev, inverse_eq_of_mul_eq_one _ 4 (Ring.inverse_mul_cancel _ h4)]
  · linear_combination (-(9*Ring.inverse 9
      + 1)*(5184*Ring.inverse 9^2*Ring.inverse 81 - 64*Ring.inverse 9^2 - 17*Ring.inverse 81
      + 1)) * e9 + (81*Ring.inverse 9^2*(8*Ring.inverse 9 - 1)*(8*Ring.inverse 9 + 1)) * e81

/-- **Same-rank EW-triplet mass ratio `M(T(2,4)) / M(T(2,6))` in `H₂(q)` (`M1`–`M3c` universal):**
collapses to `q²(q¹⁰ + q⁸ + q⁶ + 1) / (q¹⁴ + q¹² + q¹⁰ + 1)`. -/
theorem ratioT24OverT26_eq (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (hden : IsUnit (q ^ 14 + q ^ 12 + q ^ 10 + 1)) :
    traceT24H2 q * Ring.inverse (traceT26H2 q) =
      q ^ 2 * (q ^ 10 + q ^ 8 + q ^ 6 + 1) * Ring.inverse (q ^ 14 + q ^ 12 + q ^ 10 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  have ed := Ring.mul_inverse_cancel _ hden
  have i26 : Ring.inverse (traceT26H2 q) =
      q ^ 4 * (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 14 + q ^ 12 + q ^ 10 + 1) := by
    apply inverse_eq_of_mul_eq_one
    unfold traceT26H2
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
    · linear_combination ((q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 + 1)) * e
        + (q^4*Ring.inverse q^4*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)
        + 1)) * es + (q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)^2) * ed
  rw [i26]
  unfold traceT24H2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (q^2*Ring.inverse (q ^ 14 + q ^ 12 + q ^ 10 + 1)*(q^2
      + 1)*(q*Ring.inverse q + 1)*(q^8 + q^4 - q^2 + 1)) * e
      + (q^4*Ring.inverse q^2*Ring.inverse (q ^ 14 + q ^ 12 + q ^ 10 + 1)*(q^2
      + 1)*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1)*(q^8 + q^4 - q^2 + 1)) * es

/-- **Custodial unbroken-`SU(2)` limit on `(T(2,4), T(2,6)) ⊂ H₂(q)`:** `sin²θ_W(1) = 0`. -/
theorem weinbergSinSq_T24_T26_one (h2 : IsUnit (2 : K)) :
    weinbergSinSq (traceT24H2 (1 : K)) (traceT26H2 (1 : K)) = 0 := by
  rw [traceT24H2_one h2, traceT26H2_one h2]
  unfold weinbergSinSq
  simp

end QOU.StandardModel.TorusLinkElectroweakSchurRatio
