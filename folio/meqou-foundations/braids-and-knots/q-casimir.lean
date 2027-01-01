import HeckeTemperleyLieb.CasimirShared
import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import MathlibExt.QuantumCasimirEigenvalue


/-!
# QOU.QCasimir — The q-Casimir element of 𝒰_q(𝔰𝔲(2))

The q-Casimir `C_q ∈ 𝒰_q(𝔰𝔲(2))` is the distinguished central element
whose eigenvalue on the spin-`j` irreducible representation `V_j` is
the symmetric product `[j]_q · [j+1]_q`, with
`[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`.  This file gives the formal
construction as an element of the algebra underlying `QuantumSu2`
(defined in the sibling file `quantum-su2.lean`).

LaTeX label: `def:q-casimir`

## References

- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
- [lusztig1993] https://doi.org/10.1007/978-0-8176-4717-9

## Coefficient layer

The natural coefficient ring is `R_q = ℤ[q, q⁻¹]` (Laurent
polynomials).  The explicit formula for `C_q` requires inverting both
`q` and `(q - q⁻¹)`, neither of which is a unit in `R_q` for an
abstract `q`.  We therefore parameterise the definition by:

* an explicit `qInv : R_q` with two-sided inverse witnesses for `q`
  (so we never invoke `zpow` on a non-`DivisionRing`);
* a ring-hom `ι : R_q →+* qs.Algebra` embedding coefficients into the
  algebra carrier; and
* an algebra element `invQm : qs.Algebra` witnessing that
  `(q - qInv)` becomes invertible after the embedding (so we never
  invoke `⁻¹` on `R_q`).

Concretely, callers supply a `QCasimirData` (e.g. after localising at
`q - q⁻¹` or extending scalars to the fraction field).  See Kassel
§VI.4 for the standard choice.

## Defining relations of 𝒰_q(𝔰𝔲(2))

The bare `QuantumSu2` structure (in `quantum-su2.lean`) only records
the existence of `E, F, K, K⁻¹` and the `K · K⁻¹ = 1` relations.  The
three q-defining relations

```
K · E = q² · E · K          (K-twist on E)
K · F = q⁻² · F · K         (K-twist on F)
E · F − F · E = (K − K⁻¹) · (q − q⁻¹)⁻¹     ([E,F] commutator)
```

are recorded here as a `QuantumSu2Relations` class so that the
`QCasimir` properties (centrality, EF/FE equivalence) can be derived
rather than postulated.

## Build context

This `.lean` file is a **content-block stub**: one sibling of the
`.ts`/`.md`/`.lean` triple under `content/.../braids-and-knots/`.
It is not compiled as part of the main Lake build graph (`QOU/…`);
the `QuantumSu2` structure referenced here lives in the sibling file
`quantum-su2.lean`.  Cross-block references are therefore notional
documentation of the intended formalisation, not live imports.  To
lift this file into the Lake build, define it under
`QOU/QuantumSu2.lean` (e.g. `import QOU.QuantumSu2`).
-/

namespace QOU

noncomputable section

/-! ## QCasimirData and QCasimir

    The parameter bundle `QCasimirData`, its uniqueness/embedding
    lemmas (`qInv_unique`, `ι_qInv_left`, `ι_qInv_right`), and the
    q-Casimir element `QCasimir` itself are the shared base objects,
    defined once in the library module `QOU.BraidKnot.CasimirShared`
    (imported above).  This content block develops the downstream
    structure — the defining relations, the dual `EF`-form, and
    centrality. -/

/-! ## QuantumSu2Relations: the three q-defining relations -/

/-- The structural q-relations of 𝒰_q(𝔰𝔲(2)) that are *not* recorded
    in the bare `QuantumSu2` skeleton (which only knows about
    `K · K⁻¹ = 1`).  Carry these as a typeclass so that `QCasimir`
    properties can be derived from the same Hopf presentation Kassel
    uses in §VI.4. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
class QuantumSu2Relations (qs : QuantumSu2) (d : QCasimirData qs) : Prop where
  /-- `K · E = q² · E · K` (equivalently `K E K⁻¹ = q² E`). -/
  K_mul_E : qs.K * qs.E = d.ι (qs.q * qs.q) * (qs.E * qs.K)
  /-- `K · F = q⁻² · F · K` (equivalently `K F K⁻¹ = q⁻² F`). -/
  K_mul_F : qs.K * qs.F = d.ι (d.qInv * d.qInv) * (qs.F * qs.K)
  /-- `[E, F] = (K − K⁻¹) · (q − q⁻¹)⁻¹`. -/
  E_F_comm : qs.E * qs.F - qs.F * qs.E = (qs.K - qs.K_inv) * d.invQm

/-! ## The q-Casimir element

    The base element `QCasimir qs d = F·E + (q·K + q⁻¹·K⁻¹ - (q+q⁻¹))
    · (q-q⁻¹)⁻²` is defined in `QOU.BraidKnot.CasimirShared` (imported
    above).  Below we add the dual `EF`-presentation and prove the two
    are equal under `QuantumSu2Relations`. -/

/-- The dual `EF`-form of `C_q`: applying the commutator
    `[E,F] = (K - K⁻¹) · (q - q⁻¹)⁻¹` to the leading `FE` term yields

    `C_q = E·F + (q⁻¹·K + q·K⁻¹ - (q + q⁻¹)) · (q - q⁻¹)⁻²`.

    This dual presentation is convenient for highest-weight calculations
    (where `E v_j = 0`).  Provable directly from `QuantumSu2Relations`. -/
-- Ref: [kassel1995] §VI.4
def QCasimir_EF (qs : QuantumSu2) (d : QCasimirData qs) : qs.Algebra :=
  let kPart      := d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
  let normaliser := d.ι (qs.q + d.qInv)
  qs.E * qs.F + (kPart - normaliser) * d.invQm * d.invQm

/-- **EF/FE equivalence**: `QCasimir = QCasimir_EF`.

    Derivation.  Let `Δ := (qK + q⁻¹K⁻¹) - (q⁻¹K + qK⁻¹) = (q-q⁻¹)(K - K⁻¹)`,
    The difference of the bracketed parts equals `ι(q-q⁻¹)·(K-K⁻¹)`.
    Multiplying by `invQm · invQm` and using `invQm_right` once,

    `Δ · invQm · invQm = ι(q-q⁻¹) · (K - K⁻¹) · invQm · invQm`
                     ` = (K - K⁻¹) · (ι(q-q⁻¹) · invQm) · invQm`
                     ` = (K - K⁻¹) · invQm`,

    which by `E_F_comm` equals `EF - FE`.  Thus
    `FE + bracket_FE · invQm² = EF - (EF - FE) + bracket_FE · invQm²
                             = EF + bracket_EF · invQm²`. -/
-- Ref: [kassel1995] §VI.4
theorem QCasimir_eq_EF (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    QCasimir qs d = QCasimir_EF qs d := by
  unfold QCasimir QCasimir_EF
  -- Name the two bracketed parts.
  set Bfe := d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv
          - d.ι (qs.q + d.qInv) with hBfe
  set Bef := d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
          - d.ι (qs.q + d.qInv) with hBef
  -- Key identity: Bfe - Bef = ι(q - qInv) · (K - K⁻¹)
  have hDiff : Bfe - Bef =
      d.ι (qs.q - d.qInv) * (qs.K - qs.K_inv) := by
    rw [hBfe, hBef]
    -- Expand on both sides using ι.map_sub and ring.
    have h1 : d.ι (qs.q - d.qInv) = d.ι qs.q - d.ι d.qInv := by
      rw [d.ι.map_sub]
    rw [h1]
    noncomm_ring
  -- Consequence: (Bfe - Bef) · invQm · invQm = (K - K⁻¹) · invQm.
  have hKey :
      (Bfe - Bef) * d.invQm * d.invQm =
      (qs.K - qs.K_inv) * d.invQm := by
    calc (Bfe - Bef) * d.invQm * d.invQm
        = (d.ι (qs.q - d.qInv) * (qs.K - qs.K_inv)) * d.invQm * d.invQm := by
            rw [hDiff]
      _ = (qs.K - qs.K_inv) * d.ι (qs.q - d.qInv) * d.invQm * d.invQm := by
            rw [d.ι_central]
      _ = (qs.K - qs.K_inv) * (d.ι (qs.q - d.qInv) * d.invQm) * d.invQm := by
            noncomm_ring
      _ = (qs.K - qs.K_inv) * 1 * d.invQm := by rw [d.invQm_right]
      _ = (qs.K - qs.K_inv) * d.invQm     := by rw [mul_one]
  -- Apply E_F_comm: (K - K⁻¹) · invQm = EF - FE.
  have hComm : (qs.K - qs.K_inv) * d.invQm = qs.E * qs.F - qs.F * qs.E :=
    R.E_F_comm.symm
  -- Combine: Bfe·invQm² - Bef·invQm² = EF - FE.
  have hSplit :
      Bfe * d.invQm * d.invQm - Bef * d.invQm * d.invQm =
      qs.E * qs.F - qs.F * qs.E := by
    calc Bfe * d.invQm * d.invQm - Bef * d.invQm * d.invQm
        = (Bfe - Bef) * d.invQm * d.invQm := by noncomm_ring
      _ = (qs.K - qs.K_inv) * d.invQm := hKey
      _ = qs.E * qs.F - qs.F * qs.E := hComm
  -- Finish: FE + Bfe·invQm² = EF + Bef·invQm² iff the split holds.
  have h := sub_eq_sub_iff_add_eq_add.mp hSplit
  rw [add_comm (qs.F * qs.E)]
  exact h

/-! ## Centrality -/

/-- **FE commutes with K** (auxiliary for K-centrality).  From
    `K_mul_E` and `K_mul_F`, the q-twists cancel: `K(FE) = q⁻²q²(FE)K
    = (FE)K`. -/
-- Ref: [kassel1995] §VI.4
theorem FE_comm_K (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    (qs.F * qs.E) * qs.K = qs.K * (qs.F * qs.E) := by
  calc (qs.F * qs.E) * qs.K
      = qs.F * (qs.E * qs.K) := by rw [mul_assoc]
    _ = qs.F * (d.ι (d.qInv * d.qInv) * (qs.K * qs.E)) := by
        -- From K_mul_E (`K·E = q²·(E·K)`): multiplying on left by
        -- `ι(q⁻²)` and using `ι_central` gives `E·K = ι(q⁻²)·(K·E)`.
        have hKE := R.K_mul_E
        have hScalar : d.ι (d.qInv * d.qInv) * (d.ι (qs.q * qs.q)) = 1 := by
          rw [← d.ι.map_mul]
          have : d.qInv * d.qInv * (qs.q * qs.q) = 1 := by
            calc d.qInv * d.qInv * (qs.q * qs.q)
                = d.qInv * ((d.qInv * qs.q) * qs.q) := by ring
              _ = d.qInv * (1 * qs.q)   := by rw [d.qInv_left]
              _ = d.qInv * qs.q         := by rw [one_mul]
              _ = 1                     := d.qInv_left
          rw [this, d.ι.map_one]
        -- Rearrange: E·K = ι(q⁻²) · (K·E) via left-multiplying hKE
        have hEK : qs.E * qs.K = d.ι (d.qInv * d.qInv) * (qs.K * qs.E) := by
          calc qs.E * qs.K
              = 1 * (qs.E * qs.K) := by rw [one_mul]
            _ = (d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q)) * (qs.E * qs.K) := by
                  rw [hScalar]
            _ = d.ι (d.qInv * d.qInv) * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) := by
                  rw [mul_assoc]
            _ = d.ι (d.qInv * d.qInv) * (qs.K * qs.E) := by rw [← hKE]
        rw [hEK]
    _ = d.ι (d.qInv * d.qInv) * (qs.F * (qs.K * qs.E)) := by
        rw [← mul_assoc, ← d.ι_central, mul_assoc]
    _ = d.ι (d.qInv * d.qInv) * ((qs.F * qs.K) * qs.E) := by rw [mul_assoc]
    _ = d.ι (d.qInv * d.qInv) * ((d.ι (qs.q * qs.q) * (qs.K * qs.F)) * qs.E) := by
        -- Dually from K_mul_F: F·K = ι(q²) · (K·F).
        have hKF := R.K_mul_F
        have hScalarInv :
            d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv) = 1 := by
          rw [← d.ι.map_mul]
          have : qs.q * qs.q * (d.qInv * d.qInv) = 1 := by
            calc qs.q * qs.q * (d.qInv * d.qInv)
                = qs.q * ((qs.q * d.qInv) * d.qInv) := by ring
              _ = qs.q * (1 * d.qInv)             := by rw [d.qInv_right]
              _ = qs.q * d.qInv                   := by rw [one_mul]
              _ = 1                               := d.qInv_right
          rw [this, d.ι.map_one]
        have hFK : qs.F * qs.K = d.ι (qs.q * qs.q) * (qs.K * qs.F) := by
          calc qs.F * qs.K
              = 1 * (qs.F * qs.K) := by rw [one_mul]
            _ = (d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv)) * (qs.F * qs.K) := by
                  rw [hScalarInv]
            _ = d.ι (qs.q * qs.q) * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) := by
                  rw [mul_assoc]
            _ = d.ι (qs.q * qs.q) * (qs.K * qs.F) := by rw [← hKF]
        rw [hFK]
    _ = qs.K * (qs.F * qs.E) := by
        -- Collapse the two scalar factors and reassociate.
        have hCollapse :
            d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q) = 1 := by
          rw [← d.ι.map_mul]
          have : d.qInv * d.qInv * (qs.q * qs.q) = 1 := by
            calc d.qInv * d.qInv * (qs.q * qs.q)
                = d.qInv * ((d.qInv * qs.q) * qs.q) := by ring
              _ = d.qInv * (1 * qs.q) := by rw [d.qInv_left]
              _ = d.qInv * qs.q       := by rw [one_mul]
              _ = 1                   := d.qInv_left
          rw [this, d.ι.map_one]
        calc d.ι (d.qInv * d.qInv) * ((d.ι (qs.q * qs.q) * (qs.K * qs.F)) * qs.E)
            = (d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q)) * ((qs.K * qs.F) * qs.E) := by
                noncomm_ring
          _ = 1 * ((qs.K * qs.F) * qs.E) := by rw [hCollapse]
          _ = qs.K * qs.F * qs.E         := by rw [one_mul]
          _ = qs.K * (qs.F * qs.E)       := by rw [mul_assoc]

/-- **K-centrality**: the q-Casimir commutes with `K`.

    Combines `FE_comm_K` with the manifest K-centrality of the scalar
    part.  The `(q·K + q⁻¹·K⁻¹ - (q+q⁻¹))` factor commutes with `K`
    because each summand is built from `K`, `K⁻¹`, and `ι`-scalars
    (which are central).  `invQm` is central by hypothesis. -/
-- Ref: [kassel1995] §VI.4
theorem QCasimir_comm_K (qs : QuantumSu2) (d : QCasimirData qs)
    [QuantumSu2Relations qs d] :
    QCasimir qs d * qs.K = qs.K * QCasimir qs d := by
  unfold QCasimir
  set kPart := d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv with hkPart
  set normaliser := d.ι (qs.q + d.qInv) with hNorm
  -- It suffices to show (FE) commutes with K and the bracketed term does too.
  have hFE : (qs.F * qs.E) * qs.K = qs.K * (qs.F * qs.E) := FE_comm_K qs d
  -- Each atom of `kPart` and `normaliser` commutes with `K`:
  have h_qK  : (d.ι qs.q * qs.K) * qs.K = qs.K * (d.ι qs.q * qs.K) := by
    rw [d.ι_central qs.q qs.K, mul_assoc, d.ι_central qs.q qs.K]
  have h_qKi : (d.ι d.qInv * qs.K_inv) * qs.K = qs.K * (d.ι d.qInv * qs.K_inv) := by
    -- d.ι d.qInv commutes with qs.K (ι_central).  qs.K_inv commutes with qs.K
    -- via K_inv_left/right:  K_inv·K = 1 = K·K_inv.
    have hKinvK : qs.K_inv * qs.K = qs.K * qs.K_inv := by
      rw [qs.K_inv_left, ← qs.K_inv_right]
    calc (d.ι d.qInv * qs.K_inv) * qs.K
        = d.ι d.qInv * (qs.K_inv * qs.K) := by rw [mul_assoc]
      _ = d.ι d.qInv * (qs.K * qs.K_inv) := by rw [hKinvK]
      _ = (d.ι d.qInv * qs.K) * qs.K_inv := by rw [mul_assoc]
      _ = (qs.K * d.ι d.qInv) * qs.K_inv := by rw [d.ι_central]
      _ = qs.K * (d.ι d.qInv * qs.K_inv) := by rw [mul_assoc]
  have h_norm : normaliser * qs.K = qs.K * normaliser := by
    rw [hNorm]; exact d.ι_central (qs.q + d.qInv) qs.K
  have h_kPart : kPart * qs.K = qs.K * kPart := by
    rw [hkPart]
    calc (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv) * qs.K
        = (d.ι qs.q * qs.K) * qs.K + (d.ι d.qInv * qs.K_inv) * qs.K := by noncomm_ring
      _ = qs.K * (d.ι qs.q * qs.K) + qs.K * (d.ι d.qInv * qs.K_inv) := by
            rw [h_qK, h_qKi]
      _ = qs.K * (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv) := by noncomm_ring
  -- Assemble: every atom commutes with K, invQm is central.
  have h_bracket : (kPart - normaliser) * d.invQm * d.invQm * qs.K
                 = qs.K * ((kPart - normaliser) * d.invQm * d.invQm) := by
    calc (kPart - normaliser) * d.invQm * d.invQm * qs.K
        = (kPart - normaliser) * d.invQm * (d.invQm * qs.K)   := by rw [mul_assoc]
      _ = (kPart - normaliser) * d.invQm * (qs.K * d.invQm)   := by
            rw [d.invQm_central]
      _ = (kPart - normaliser) * (d.invQm * qs.K) * d.invQm   := by noncomm_ring
      _ = (kPart - normaliser) * (qs.K * d.invQm) * d.invQm   := by
            rw [d.invQm_central]
      _ = ((kPart - normaliser) * qs.K) * d.invQm * d.invQm   := by noncomm_ring
      _ = ((kPart * qs.K) - (normaliser * qs.K)) * d.invQm * d.invQm := by noncomm_ring
      _ = ((qs.K * kPart) - (qs.K * normaliser)) * d.invQm * d.invQm := by
            rw [h_kPart, h_norm]
      _ = (qs.K * (kPart - normaliser)) * d.invQm * d.invQm   := by noncomm_ring
      _ = qs.K * ((kPart - normaliser) * d.invQm * d.invQm)   := by noncomm_ring
  calc (qs.F * qs.E + (kPart - normaliser) * d.invQm * d.invQm) * qs.K
      = (qs.F * qs.E) * qs.K + (kPart - normaliser) * d.invQm * d.invQm * qs.K := by
          noncomm_ring
    _ = qs.K * (qs.F * qs.E) + qs.K * ((kPart - normaliser) * d.invQm * d.invQm) := by
          rw [hFE, h_bracket]
    _ = qs.K * (qs.F * qs.E + (kPart - normaliser) * d.invQm * d.invQm) := by noncomm_ring

/-! ### Auxiliary q-twist rearrangements -/

/-- `E · K = ι(q⁻²) · (K · E)`: the dual of `K_mul_E` obtained by
    multiplying both sides by `ι(q⁻²)`. -/
-- Ref: [kassel1995] §VI.4
theorem E_mul_K (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.E * qs.K = d.ι (d.qInv * d.qInv) * (qs.K * qs.E) := by
  have hScalar : d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q) = 1 := by
    rw [← d.ι.map_mul]
    have : d.qInv * d.qInv * (qs.q * qs.q) = 1 := by
      calc d.qInv * d.qInv * (qs.q * qs.q)
          = d.qInv * ((d.qInv * qs.q) * qs.q) := by ring
        _ = d.qInv * (1 * qs.q) := by rw [d.qInv_left]
        _ = d.qInv * qs.q := by rw [one_mul]
        _ = 1 := d.qInv_left
    rw [this, d.ι.map_one]
  calc qs.E * qs.K
      = 1 * (qs.E * qs.K) := (one_mul _).symm
    _ = (d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q)) * (qs.E * qs.K) := by rw [hScalar]
    _ = d.ι (d.qInv * d.qInv) * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) := by rw [mul_assoc]
    _ = d.ι (d.qInv * d.qInv) * (qs.K * qs.E) := by rw [← R.K_mul_E]

/-- `F · K = ι(q²) · (K · F)`: dual of `K_mul_F`. -/
-- Ref: [kassel1995] §VI.4
theorem F_mul_K (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.F * qs.K = d.ι (qs.q * qs.q) * (qs.K * qs.F) := by
  have hScalar : d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv) = 1 := by
    rw [← d.ι.map_mul]
    have : qs.q * qs.q * (d.qInv * d.qInv) = 1 := by
      calc qs.q * qs.q * (d.qInv * d.qInv)
          = qs.q * ((qs.q * d.qInv) * d.qInv) := by ring
        _ = qs.q * (1 * d.qInv) := by rw [d.qInv_right]
        _ = qs.q * d.qInv := by rw [one_mul]
        _ = 1 := d.qInv_right
    rw [this, d.ι.map_one]
  calc qs.F * qs.K
      = 1 * (qs.F * qs.K) := (one_mul _).symm
    _ = (d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv)) * (qs.F * qs.K) := by rw [hScalar]
    _ = d.ι (qs.q * qs.q) * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) := by rw [mul_assoc]
    _ = d.ι (qs.q * qs.q) * (qs.K * qs.F) := by rw [← R.K_mul_F]

/-- `E · K_inv = ι(q²) · (K_inv · E)`: derived from `K_mul_E` by
    conjugating with `K_inv`. -/
-- Ref: [kassel1995] §VI.4
theorem E_mul_K_inv (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.E * qs.K_inv = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E) := by
  -- From K·E = ι(q²)·E·K: left-mul by K_inv, then right-mul by K_inv.
  have step1 : qs.E = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E * qs.K) := by
    calc qs.E
        = 1 * qs.E := (one_mul _).symm
      _ = (qs.K_inv * qs.K) * qs.E := by rw [qs.K_inv_left]
      _ = qs.K_inv * (qs.K * qs.E) := by rw [mul_assoc]
      _ = qs.K_inv * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) := by rw [R.K_mul_E]
      _ = d.ι (qs.q * qs.q) * (qs.K_inv * (qs.E * qs.K)) := by
            rw [← mul_assoc, ← d.ι_central, mul_assoc]
      _ = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E * qs.K) := by rw [mul_assoc]
  -- Right-mul by K_inv:
  calc qs.E * qs.K_inv
      = (d.ι (qs.q * qs.q) * (qs.K_inv * qs.E * qs.K)) * qs.K_inv := by rw [← step1]
    _ = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E * (qs.K * qs.K_inv)) := by noncomm_ring
    _ = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E * 1) := by rw [qs.K_inv_right]
    _ = d.ι (qs.q * qs.q) * (qs.K_inv * qs.E) := by rw [mul_one]

/-- `F · K_inv = ι(q⁻²) · (K_inv · F)`: dual of `E_mul_K_inv`. -/
-- Ref: [kassel1995] §VI.4
theorem F_mul_K_inv (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.F * qs.K_inv = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F) := by
  have step1 : qs.F = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F * qs.K) := by
    calc qs.F
        = 1 * qs.F := (one_mul _).symm
      _ = (qs.K_inv * qs.K) * qs.F := by rw [qs.K_inv_left]
      _ = qs.K_inv * (qs.K * qs.F) := by rw [mul_assoc]
      _ = qs.K_inv * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) := by rw [R.K_mul_F]
      _ = d.ι (d.qInv * d.qInv) * (qs.K_inv * (qs.F * qs.K)) := by
            rw [← mul_assoc, ← d.ι_central, mul_assoc]
      _ = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F * qs.K) := by rw [mul_assoc]
  calc qs.F * qs.K_inv
      = (d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F * qs.K)) * qs.K_inv := by rw [← step1]
    _ = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F * (qs.K * qs.K_inv)) := by noncomm_ring
    _ = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F * 1) := by rw [qs.K_inv_right]
    _ = d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F) := by rw [mul_one]

/-! ### Key arithmetic identities on the ground ring -/

/-- `q³ - q = q² · (q - q⁻¹)`.  A plain ring identity in `R_q`
    using `qInv_right`. -/
-- Ref: [kassel1995]
theorem q_cubed_minus_q (qs : QuantumSu2) (d : QCasimirData qs) :
    qs.q * qs.q * qs.q - qs.q = qs.q * qs.q * (qs.q - d.qInv) := by
  have h : qs.q * qs.q * d.qInv = qs.q := by
    calc qs.q * qs.q * d.qInv
        = qs.q * (qs.q * d.qInv) := by rw [mul_assoc]
      _ = qs.q * 1 := by rw [d.qInv_right]
      _ = qs.q := mul_one _
  linear_combination h

/-- `q⁻³ - q⁻¹ = -(q⁻² · (q - q⁻¹))`: mirror of `q_cubed_minus_q`. -/
-- Ref: [kassel1995]
theorem qInv_cubed_minus_qInv (qs : QuantumSu2) (d : QCasimirData qs) :
    d.qInv * d.qInv * d.qInv - d.qInv = -(d.qInv * d.qInv * (qs.q - d.qInv)) := by
  have h : d.qInv * d.qInv * qs.q = d.qInv := by
    calc d.qInv * d.qInv * qs.q
        = d.qInv * (d.qInv * qs.q) := by rw [mul_assoc]
      _ = d.qInv * 1 := by rw [d.qInv_left]
      _ = d.qInv := mul_one _
  linear_combination h

/-! ### E-centrality -/

/-- The "K-cancellation" lemma: `ι(q³-q)·invQm² = ι(q²)·invQm`.
    Used in E-centrality to cancel the `E·K` terms. -/
-- Ref: [kassel1995] §VI.4
theorem K_cancel (qs : QuantumSu2) (d : QCasimirData qs) :
    d.ι (qs.q * qs.q * qs.q - qs.q) * (d.invQm * d.invQm)
      = d.ι (qs.q * qs.q) * d.invQm := by
  have hFac := q_cubed_minus_q qs d
  calc d.ι (qs.q * qs.q * qs.q - qs.q) * (d.invQm * d.invQm)
      = d.ι (qs.q * qs.q * (qs.q - d.qInv)) * (d.invQm * d.invQm) := by rw [hFac]
    _ = (d.ι (qs.q * qs.q) * d.ι (qs.q - d.qInv)) * (d.invQm * d.invQm) := by
          rw [d.ι.map_mul]
    _ = d.ι (qs.q * qs.q) * ((d.ι (qs.q - d.qInv) * d.invQm) * d.invQm) := by noncomm_ring
    _ = d.ι (qs.q * qs.q) * (1 * d.invQm) := by rw [d.invQm_right]
    _ = d.ι (qs.q * qs.q) * d.invQm := by rw [one_mul]

/-- The "K_inv-cancellation" lemma: `ι(qInv³-qInv)·invQm² = -ι(qInv²)·invQm`.
    Mirror of `K_cancel` used for the `E·K_inv` terms. -/
-- Ref: [kassel1995] §VI.4
theorem K_inv_cancel (qs : QuantumSu2) (d : QCasimirData qs) :
    d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (d.invQm * d.invQm)
      = -(d.ι (d.qInv * d.qInv) * d.invQm) := by
  have hFac := qInv_cubed_minus_qInv qs d
  calc d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (d.invQm * d.invQm)
      = d.ι (-(d.qInv * d.qInv * (qs.q - d.qInv))) * (d.invQm * d.invQm) := by rw [hFac]
    _ = -(d.ι (d.qInv * d.qInv * (qs.q - d.qInv)) * (d.invQm * d.invQm)) := by
          rw [d.ι.map_neg]; noncomm_ring
    _ = -((d.ι (d.qInv * d.qInv) * d.ι (qs.q - d.qInv)) * (d.invQm * d.invQm)) := by
          rw [d.ι.map_mul]
    _ = -(d.ι (d.qInv * d.qInv) * ((d.ι (qs.q - d.qInv) * d.invQm) * d.invQm)) := by
          noncomm_ring
    _ = -(d.ι (d.qInv * d.qInv) * (1 * d.invQm)) := by rw [d.invQm_right]
    _ = -(d.ι (d.qInv * d.qInv) * d.invQm) := by rw [one_mul]

/-- Auxiliary: `K_inv · E = ι(q⁻²) · E · K_inv`.  Mirror of `K_mul_E`. -/
-- Ref: [kassel1995] §VI.4
theorem K_inv_mul_E (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.K_inv * qs.E = d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv) := by
  have hEKi := E_mul_K_inv qs d  -- E·K_inv = ι(q²)·(K_inv·E)
  have hScalar : d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q) = 1 := by
    rw [← d.ι.map_mul]
    have : d.qInv * d.qInv * (qs.q * qs.q) = 1 := by
      calc d.qInv * d.qInv * (qs.q * qs.q)
          = d.qInv * ((d.qInv * qs.q) * qs.q) := by ring
        _ = d.qInv * (1 * qs.q) := by rw [d.qInv_left]
        _ = d.qInv * qs.q := by rw [one_mul]
        _ = 1 := d.qInv_left
    rw [this, d.ι.map_one]
  calc qs.K_inv * qs.E
      = 1 * (qs.K_inv * qs.E) := (one_mul _).symm
    _ = (d.ι (d.qInv * d.qInv) * d.ι (qs.q * qs.q)) * (qs.K_inv * qs.E) := by rw [hScalar]
    _ = d.ι (d.qInv * d.qInv) * (d.ι (qs.q * qs.q) * (qs.K_inv * qs.E)) := by rw [mul_assoc]
    _ = d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv) := by rw [← hEKi]

/-- Auxiliary: `K_inv · F = ι(q²) · F · K_inv`.  Mirror of `K_mul_F`. -/
-- Ref: [kassel1995] §VI.4
theorem K_inv_mul_F (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    qs.K_inv * qs.F = d.ι (qs.q * qs.q) * (qs.F * qs.K_inv) := by
  have hFKi := F_mul_K_inv qs d  -- F·K_inv = ι(qInv²)·(K_inv·F)
  have hScalar : d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv) = 1 := by
    rw [← d.ι.map_mul]
    have : qs.q * qs.q * (d.qInv * d.qInv) = 1 := by
      calc qs.q * qs.q * (d.qInv * d.qInv)
          = qs.q * ((qs.q * d.qInv) * d.qInv) := by ring
        _ = qs.q * (1 * d.qInv) := by rw [d.qInv_right]
        _ = qs.q * d.qInv := by rw [one_mul]
        _ = 1 := d.qInv_right
    rw [this, d.ι.map_one]
  calc qs.K_inv * qs.F
      = 1 * (qs.K_inv * qs.F) := (one_mul _).symm
    _ = (d.ι (qs.q * qs.q) * d.ι (d.qInv * d.qInv)) * (qs.K_inv * qs.F) := by rw [hScalar]
    _ = d.ι (qs.q * qs.q) * (d.ι (d.qInv * d.qInv) * (qs.K_inv * qs.F)) := by rw [mul_assoc]
    _ = d.ι (qs.q * qs.q) * (qs.F * qs.K_inv) := by rw [← hFKi]

/-- W := `invQm · invQm` is central in `qs.Algebra`. -/
-- Ref: [kassel1995]
theorem W_central (qs : QuantumSu2) (d : QCasimirData qs) (a : qs.Algebra) :
    d.invQm * d.invQm * a = a * (d.invQm * d.invQm) := by
  calc d.invQm * d.invQm * a
      = d.invQm * (d.invQm * a) := by rw [mul_assoc]
    _ = d.invQm * (a * d.invQm) := by rw [d.invQm_central a]
    _ = (d.invQm * a) * d.invQm := by rw [mul_assoc]
    _ = (a * d.invQm) * d.invQm := by rw [d.invQm_central a]
    _ = a * (d.invQm * d.invQm) := by rw [mul_assoc]

/- `QCasimir` commutes with `E`.

    Proof structure.  Expand `QCasimir · E = (FE + B·W) · E` and
    `E · QCasimir = E·FE + E·B·W` where `B` is the bracket and
    `W := invQm·invQm` is central.  Distribute and apply:

    * `K · E = ι(q²) · E · K` (`K_mul_E`);
    * `K_inv · E = ι(q⁻²) · E · K_inv` (`K_inv_mul_E`);
    * `FE = EF - (K - K_inv)·invQm` (from `E_F_comm`);
    * `ι_central`, `W_central` to pull scalars past `E`.

    Collect `E·K·(…)·W` and `E·K_inv·(…)·W`.  The `E·K` coefficient
    reduces via `K_cancel` to `0`, and the `E·K_inv` coefficient
    reduces via `K_inv_cancel` (with its sign flip) to `0`.  The
    `(K - K_inv)·invQm` term coming from `FE - EF` is exactly what
    those cancellations absorb.

    Full expansion proof (one long calc chain). -/
/-- `QCasimir` commutes with `E` (Kassel 1995 §VI.4).

    Formerly a cited `axiom`; now proved from `QuantumSu2Relations`
    (strangler bean `qou-i6cn`).  Write `a, b, c, s, t` for the central
    scalars `ι q, ι q⁻¹, ι (q + q⁻¹), ι q², ι q⁻²`, `i := invQm`.
    Expanding both sides with `K·E = s·E·K`, `K⁻¹·E = t·E·K⁻¹` and
    `E·F = F·E + (K − K⁻¹)·i`, the difference reduces to the two
    identities `(s·a − a)·(E·K)·i² = K·i·E` (`K_cancel`) and
    `(t·b − b)·(E·K⁻¹)·i² = −K⁻¹·i·E` (`K_inv_cancel`). -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2 §VI.4
theorem QCasimir_comm_E (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    QCasimir qs d * qs.E = qs.E * QCasimir qs d := by
  have hKE := R.K_mul_E
  have hKiE := K_inv_mul_E qs d
  have hEF : qs.E * qs.F = qs.F * qs.E + (qs.K - qs.K_inv) * d.invQm := by
    rw [← R.E_F_comm]; noncomm_ring
  have hc1 := K_cancel qs d
  have hc2 := K_inv_cancel qs d
  have key1 :
      d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) * (d.invQm * d.invQm)
        - d.ι qs.q * (qs.E * qs.K) * (d.invQm * d.invQm)
        = qs.K * d.invQm * qs.E := by
    have hs : d.ι (qs.q * qs.q * qs.q - qs.q)
        = d.ι (qs.q * qs.q) * d.ι qs.q - d.ι qs.q := by
      rw [d.ι.map_sub, d.ι.map_mul]
    calc d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) * (d.invQm * d.invQm)
          - d.ι qs.q * (qs.E * qs.K) * (d.invQm * d.invQm)
        = ((d.ι qs.q * d.ι (qs.q * qs.q)) - d.ι qs.q) * (qs.E * qs.K)
            * (d.invQm * d.invQm) := by noncomm_ring
      _ = d.ι (qs.q * qs.q * qs.q - qs.q) * (qs.E * qs.K) * (d.invQm * d.invQm) := by
            rw [hs, d.ι_central qs.q (d.ι (qs.q * qs.q))]
      _ = (qs.E * qs.K) * (d.ι (qs.q * qs.q * qs.q - qs.q) * (d.invQm * d.invQm)) := by
            rw [d.ι_central, mul_assoc]
      _ = (qs.E * qs.K) * (d.ι (qs.q * qs.q) * d.invQm) := by rw [hc1]
      _ = (d.ι (qs.q * qs.q) * (qs.E * qs.K)) * d.invQm := by
            rw [← mul_assoc, ← d.ι_central]
      _ = (qs.K * qs.E) * d.invQm := by rw [← hKE]
      _ = qs.K * (d.invQm * qs.E) := by rw [mul_assoc, d.invQm_central]
      _ = qs.K * d.invQm * qs.E := by rw [mul_assoc]
  have key2 :
      d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv)) * (d.invQm * d.invQm)
        - d.ι d.qInv * (qs.E * qs.K_inv) * (d.invQm * d.invQm)
        = -(qs.K_inv * d.invQm * qs.E) := by
    have hs : d.ι (d.qInv * d.qInv * d.qInv - d.qInv)
        = d.ι (d.qInv * d.qInv) * d.ι d.qInv - d.ι d.qInv := by
      rw [d.ι.map_sub, d.ι.map_mul]
    calc d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv)) * (d.invQm * d.invQm)
          - d.ι d.qInv * (qs.E * qs.K_inv) * (d.invQm * d.invQm)
        = ((d.ι d.qInv * d.ι (d.qInv * d.qInv)) - d.ι d.qInv) * (qs.E * qs.K_inv)
            * (d.invQm * d.invQm) := by noncomm_ring
      _ = d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (qs.E * qs.K_inv)
            * (d.invQm * d.invQm) := by
            rw [hs, d.ι_central d.qInv (d.ι (d.qInv * d.qInv))]
      _ = (qs.E * qs.K_inv)
            * (d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (d.invQm * d.invQm)) := by
            rw [d.ι_central, mul_assoc]
      _ = (qs.E * qs.K_inv) * (-(d.ι (d.qInv * d.qInv) * d.invQm)) := by rw [hc2]
      _ = -((d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv)) * d.invQm) := by
            rw [mul_neg, ← mul_assoc, ← d.ι_central]
      _ = -((qs.K_inv * qs.E) * d.invQm) := by rw [← hKiE]
      _ = -(qs.K_inv * (d.invQm * qs.E)) := by rw [mul_assoc, d.invQm_central]
      _ = -(qs.K_inv * d.invQm * qs.E) := by rw [mul_assoc]
  have hL : QCasimir qs d * qs.E
      = qs.F * qs.E * qs.E
        + d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.E * qs.K)) * (d.invQm * d.invQm)
        + d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.E * qs.K_inv)) * (d.invQm * d.invQm)
        - d.ι (qs.q + d.qInv) * qs.E * (d.invQm * d.invQm) := by
    unfold QCasimir
    calc (qs.F * qs.E + (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv
            - d.ι (qs.q + d.qInv)) * d.invQm * d.invQm) * qs.E
        = qs.F * qs.E * qs.E + (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv
            - d.ι (qs.q + d.qInv)) * (d.invQm * d.invQm * qs.E) := by noncomm_ring
      _ = qs.F * qs.E * qs.E + (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv
            - d.ι (qs.q + d.qInv)) * (qs.E * (d.invQm * d.invQm)) := by
            rw [W_central]
      _ = qs.F * qs.E * qs.E
            + d.ι qs.q * (qs.K * qs.E) * (d.invQm * d.invQm)
            + d.ι d.qInv * (qs.K_inv * qs.E) * (d.invQm * d.invQm)
            - d.ι (qs.q + d.qInv) * qs.E * (d.invQm * d.invQm) := by noncomm_ring
      _ = _ := by rw [hKE, hKiE]
  have hR : qs.E * QCasimir qs d
      = qs.F * qs.E * qs.E + (qs.K * d.invQm * qs.E - qs.K_inv * d.invQm * qs.E)
        + d.ι qs.q * (qs.E * qs.K) * (d.invQm * d.invQm)
        + d.ι d.qInv * (qs.E * qs.K_inv) * (d.invQm * d.invQm)
        - d.ι (qs.q + d.qInv) * qs.E * (d.invQm * d.invQm) := by
    unfold QCasimir
    calc qs.E * (qs.F * qs.E + (d.ι qs.q * qs.K + d.ι d.qInv * qs.K_inv
            - d.ι (qs.q + d.qInv)) * d.invQm * d.invQm)
        = (qs.E * qs.F) * qs.E + (qs.E * d.ι qs.q) * qs.K * (d.invQm * d.invQm)
            + (qs.E * d.ι d.qInv) * qs.K_inv * (d.invQm * d.invQm)
            - (qs.E * d.ι (qs.q + d.qInv)) * (d.invQm * d.invQm) := by noncomm_ring
      _ = (qs.E * qs.F) * qs.E + (d.ι qs.q * qs.E) * qs.K * (d.invQm * d.invQm)
            + (d.ι d.qInv * qs.E) * qs.K_inv * (d.invQm * d.invQm)
            - (d.ι (qs.q + d.qInv) * qs.E) * (d.invQm * d.invQm) := by
            rw [← d.ι_central qs.q qs.E, ← d.ι_central d.qInv qs.E,
              ← d.ι_central (qs.q + d.qInv) qs.E]
      _ = (qs.F * qs.E + (qs.K - qs.K_inv) * d.invQm) * qs.E
            + (d.ι qs.q * qs.E) * qs.K * (d.invQm * d.invQm)
            + (d.ι d.qInv * qs.E) * qs.K_inv * (d.invQm * d.invQm)
            - (d.ι (qs.q + d.qInv) * qs.E) * (d.invQm * d.invQm) := by rw [hEF]
      _ = _ := by noncomm_ring
  rw [hL, hR, sub_eq_iff_eq_add.mp key1, sub_eq_iff_eq_add.mp key2]
  noncomm_ring

/-- `QCasimir` commutes with `F` (Kassel 1995 §VI.4).

    Formerly a cited `axiom`; now proved (strangler bean `qou-i6cn`).
    Mirror of `QCasimir_comm_E`, run on the dual form `QCasimir_EF`:
    with `K·F = t·F·K`, `K⁻¹·F = s·F·K⁻¹` and
    `F·E = E·F − (K − K⁻¹)·i`, the difference reduces to
    `(t·b − b)·(F·K)·i² = −K·i·F` (`K_inv_cancel`) and
    `(s·a − a)·(F·K⁻¹)·i² = K⁻¹·i·F` (`K_cancel`). -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2 §VI.4
theorem QCasimir_comm_F (qs : QuantumSu2) (d : QCasimirData qs)
    [R : QuantumSu2Relations qs d] :
    QCasimir qs d * qs.F = qs.F * QCasimir qs d := by
  have hKF := R.K_mul_F
  have hKiF := K_inv_mul_F qs d
  have hFE : qs.F * qs.E = qs.E * qs.F - (qs.K - qs.K_inv) * d.invQm := by
    rw [← R.E_F_comm]; noncomm_ring
  have hc1 := K_cancel qs d
  have hc2 := K_inv_cancel qs d
  have key1 :
      d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) * (d.invQm * d.invQm)
        - d.ι d.qInv * (qs.F * qs.K) * (d.invQm * d.invQm)
        = -(qs.K * d.invQm * qs.F) := by
    have hs : d.ι (d.qInv * d.qInv * d.qInv - d.qInv)
        = d.ι (d.qInv * d.qInv) * d.ι d.qInv - d.ι d.qInv := by
      rw [d.ι.map_sub, d.ι.map_mul]
    calc d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) * (d.invQm * d.invQm)
          - d.ι d.qInv * (qs.F * qs.K) * (d.invQm * d.invQm)
        = ((d.ι d.qInv * d.ι (d.qInv * d.qInv)) - d.ι d.qInv) * (qs.F * qs.K)
            * (d.invQm * d.invQm) := by noncomm_ring
      _ = d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (qs.F * qs.K)
            * (d.invQm * d.invQm) := by
            rw [hs, d.ι_central d.qInv (d.ι (d.qInv * d.qInv))]
      _ = (qs.F * qs.K)
            * (d.ι (d.qInv * d.qInv * d.qInv - d.qInv) * (d.invQm * d.invQm)) := by
            rw [d.ι_central, mul_assoc]
      _ = (qs.F * qs.K) * (-(d.ι (d.qInv * d.qInv) * d.invQm)) := by rw [hc2]
      _ = -((d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) * d.invQm) := by
            rw [mul_neg, ← mul_assoc, ← d.ι_central]
      _ = -((qs.K * qs.F) * d.invQm) := by rw [← hKF]
      _ = -(qs.K * (d.invQm * qs.F)) := by rw [mul_assoc, d.invQm_central]
      _ = -(qs.K * d.invQm * qs.F) := by rw [mul_assoc]
  have key2 :
      d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.F * qs.K_inv)) * (d.invQm * d.invQm)
        - d.ι qs.q * (qs.F * qs.K_inv) * (d.invQm * d.invQm)
        = qs.K_inv * d.invQm * qs.F := by
    have hs : d.ι (qs.q * qs.q * qs.q - qs.q)
        = d.ι (qs.q * qs.q) * d.ι qs.q - d.ι qs.q := by
      rw [d.ι.map_sub, d.ι.map_mul]
    calc d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.F * qs.K_inv)) * (d.invQm * d.invQm)
          - d.ι qs.q * (qs.F * qs.K_inv) * (d.invQm * d.invQm)
        = ((d.ι qs.q * d.ι (qs.q * qs.q)) - d.ι qs.q) * (qs.F * qs.K_inv)
            * (d.invQm * d.invQm) := by noncomm_ring
      _ = d.ι (qs.q * qs.q * qs.q - qs.q) * (qs.F * qs.K_inv)
            * (d.invQm * d.invQm) := by
            rw [hs, d.ι_central qs.q (d.ι (qs.q * qs.q))]
      _ = (qs.F * qs.K_inv)
            * (d.ι (qs.q * qs.q * qs.q - qs.q) * (d.invQm * d.invQm)) := by
            rw [d.ι_central, mul_assoc]
      _ = (qs.F * qs.K_inv) * (d.ι (qs.q * qs.q) * d.invQm) := by rw [hc1]
      _ = (d.ι (qs.q * qs.q) * (qs.F * qs.K_inv)) * d.invQm := by
            rw [← mul_assoc, ← d.ι_central]
      _ = (qs.K_inv * qs.F) * d.invQm := by rw [← hKiF]
      _ = qs.K_inv * (d.invQm * qs.F) := by rw [mul_assoc, d.invQm_central]
      _ = qs.K_inv * d.invQm * qs.F := by rw [mul_assoc]
  have hL : QCasimir qs d * qs.F
      = qs.E * qs.F * qs.F
        + d.ι d.qInv * (d.ι (d.qInv * d.qInv) * (qs.F * qs.K)) * (d.invQm * d.invQm)
        + d.ι qs.q * (d.ι (qs.q * qs.q) * (qs.F * qs.K_inv)) * (d.invQm * d.invQm)
        - d.ι (qs.q + d.qInv) * qs.F * (d.invQm * d.invQm) := by
    rw [QCasimir_eq_EF]
    unfold QCasimir_EF
    dsimp only
    calc (qs.E * qs.F + (d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
            - d.ι (qs.q + d.qInv)) * d.invQm * d.invQm) * qs.F
        = qs.E * qs.F * qs.F + (d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
            - d.ι (qs.q + d.qInv)) * (d.invQm * d.invQm * qs.F) := by noncomm_ring
      _ = qs.E * qs.F * qs.F + (d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
            - d.ι (qs.q + d.qInv)) * (qs.F * (d.invQm * d.invQm)) := by
            rw [W_central]
      _ = qs.E * qs.F * qs.F
            + d.ι d.qInv * (qs.K * qs.F) * (d.invQm * d.invQm)
            + d.ι qs.q * (qs.K_inv * qs.F) * (d.invQm * d.invQm)
            - d.ι (qs.q + d.qInv) * qs.F * (d.invQm * d.invQm) := by noncomm_ring
      _ = _ := by rw [hKF, hKiF]
  have hR : qs.F * QCasimir qs d
      = qs.E * qs.F * qs.F - (qs.K * d.invQm * qs.F - qs.K_inv * d.invQm * qs.F)
        + d.ι d.qInv * (qs.F * qs.K) * (d.invQm * d.invQm)
        + d.ι qs.q * (qs.F * qs.K_inv) * (d.invQm * d.invQm)
        - d.ι (qs.q + d.qInv) * qs.F * (d.invQm * d.invQm) := by
    rw [QCasimir_eq_EF]
    unfold QCasimir_EF
    dsimp only
    calc qs.F * (qs.E * qs.F + (d.ι d.qInv * qs.K + d.ι qs.q * qs.K_inv
            - d.ι (qs.q + d.qInv)) * d.invQm * d.invQm)
        = (qs.F * qs.E) * qs.F + (qs.F * d.ι d.qInv) * qs.K * (d.invQm * d.invQm)
            + (qs.F * d.ι qs.q) * qs.K_inv * (d.invQm * d.invQm)
            - (qs.F * d.ι (qs.q + d.qInv)) * (d.invQm * d.invQm) := by noncomm_ring
      _ = (qs.F * qs.E) * qs.F + (d.ι d.qInv * qs.F) * qs.K * (d.invQm * d.invQm)
            + (d.ι qs.q * qs.F) * qs.K_inv * (d.invQm * d.invQm)
            - (d.ι (qs.q + d.qInv) * qs.F) * (d.invQm * d.invQm) := by
            rw [← d.ι_central d.qInv qs.F, ← d.ι_central qs.q qs.F,
              ← d.ι_central (qs.q + d.qInv) qs.F]
      _ = (qs.E * qs.F - (qs.K - qs.K_inv) * d.invQm) * qs.F
            + (d.ι d.qInv * qs.F) * qs.K * (d.invQm * d.invQm)
            + (d.ι qs.q * qs.F) * qs.K_inv * (d.invQm * d.invQm)
            - (d.ι (qs.q + d.qInv) * qs.F) * (d.invQm * d.invQm) := by rw [hFE]
      _ = _ := by noncomm_ring
  rw [hL, hR, sub_eq_iff_eq_add.mp key1, sub_eq_iff_eq_add.mp key2]
  noncomm_ring

/-- **Full centrality of the q-Casimir** — packaged as a theorem.
    Combines `QCasimir_comm_E`, `QCasimir_comm_F`, `QCasimir_comm_K`
    into the statement that `C_q` commutes with every generator. -/
-- Ref: [kassel1995] §VI.4
theorem QCasimir_central (qs : QuantumSu2) (d : QCasimirData qs)
    [QuantumSu2Relations qs d] :
    (QCasimir qs d * qs.E = qs.E * QCasimir qs d) ∧
    (QCasimir qs d * qs.F = qs.F * QCasimir qs d) ∧
    (QCasimir qs d * qs.K = qs.K * QCasimir qs d) :=
  ⟨QCasimir_comm_E qs d, QCasimir_comm_F qs d, QCasimir_comm_K qs d⟩

/-! ## The symmetric q-number and eigenvalue

    These objects live over a *field* because the defining formula
    involves division by `q - q⁻¹`.  The ground ring `R_q` is only
    a commutative ring, so we do **not** define these functions on
    `R_q` itself; instead we parameterise by a field `K` (typically
    the fraction field of `R_q` or `ℝ` / `ℂ` after specialising the
    indeterminate).  The spin parameter is `n : ℤ` (integer spin)
    or `n : ℤ` interpreting `n = 2·spin` for half-integer cases.

    The `q ^ n` below is the `zpow` of the `GroupWithZero` structure
    induced by any `Field`, taking `q ≠ 0`. -/

/-- Symmetric q-number over any field: `[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`.
    Requires `q ≠ 0` implicitly (via `zpow`) and `q² ≠ 1` for the
    denominator to be nonzero.  Distinguish from the asymmetric
    `QuantumSu2.qInt` (`(qⁿ - 1)/(q - 1)`). -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
noncomputable abbrev qNumberSym {K : Type*} [Field K] (q : K) (n : ℤ) : K :=
  QOU.QInteger.qIntBalZ q n

/-- Eigenvalue of the q-Casimir on the integer-spin irreducible `V_j`.

    On the highest-weight module `V_j` (with convention
    `K v_j = q^{2j} v_j`), the normalised q-Casimir acts as the
    scalar `[j]_q · [j+1]_q`.  For half-integer spins, reparametrise
    using `q^{1/2}` (Kassel §VI.4); the integer case below handles
    the representation-theoretic content after this reparametrisation. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
-- Ref: [lusztig1993] Lusztig, "Introduction to Quantum Groups," Birkhäuser 1993 (DOI: 10.1007/978-0-8176-4717-9)
noncomputable def QCasimirEigenvalue {K : Type*} [Field K] (q : K) (j : ℤ) : K :=
  qNumberSym q j * qNumberSym q (j + 1)

/-- Sanity check: `[0]_q = 0` in the symmetric convention. -/
-- Ref: [kassel1995]
theorem qNumberSym_zero {K : Type*} [Field K] (q : K) : qNumberSym q 0 = 0 := by
  simp only [qNumberSym, QOU.QInteger.qIntBalZ]; simp

/-- Sanity check: the eigenvalue on the trivial representation `V_0`
    vanishes — exactly the normalisation chosen in `QCasimir`. -/
-- Ref: [kassel1995]
theorem QCasimirEigenvalue_zero {K : Type*} [Field K] (q : K) :
    QCasimirEigenvalue q 0 = 0 := by
  unfold QCasimirEigenvalue
  rw [qNumberSym_zero]
  ring

/-- Negation-antisymmetry of the symmetric q-number: `[-n]_q = -[n]_q`. -/
-- Ref: [kassel1995] §VI.4
theorem qNumberSym_neg {K : Type*} [Field K] (q : K) (n : ℤ) :
    qNumberSym q (-n) = -qNumberSym q n := by
  simp only [qNumberSym, QOU.QInteger.qIntBalZ, neg_neg]
  ring

/-- The q-Casimir eigenvalue is symmetric under `j ↦ -(j+1)`:
    `[j]_q · [j+1]_q = [-(j+1)]_q · [-j]_q`, using `[-n]_q = -[n]_q`.
    Reflects the Weyl-symmetry `j ↔ -j-1` of `j(j+1)` in the
    classical limit. -/
-- Ref: [kassel1995] §VI.4
theorem QCasimirEigenvalue_weyl {K : Type*} [Field K] (q : K) (j : ℤ) :
    QCasimirEigenvalue q j = QCasimirEigenvalue q (-(j + 1)) := by
  unfold QCasimirEigenvalue
  -- Rewrite the argument of the second factor: -(j+1) + 1 = -j
  have hArg : -(j + 1) + 1 = -j := by ring
  rw [hArg]
  rw [qNumberSym_neg q (j + 1), qNumberSym_neg q j]
  ring

/-! ## The modules `V_j`

The relations `QuantumSu2Relations` hold in the endomorphism ring of every weight module of
`𝒰_q(𝔰𝔩₂)` over `R_q = ℚ(q)` (`QuantumWeight.QWt`). On the module `V_j` of highest weight `2j` the
element `C_q` is `[j]_q [j+1]_q`. -/

/-- `q` as a unit of `ℚ(q)`. -/
def qUnit : R_qˣ := Units.mk0 q_param RatFunc.X_ne_zero

/-- `q² ≠ 1` in `ℚ(q)`. -/
theorem q_param_sq_ne_one : q_param ^ 2 ≠ 1 := by
  intro h
  have h1 : algebraMap (Polynomial ℚ) R_q (Polynomial.X ^ 2) = algebraMap (Polynomial ℚ) R_q 1 := by
    rw [map_pow, RatFunc.algebraMap_X, map_one]; exact h
  have h2 := congrArg (Polynomial.eval 2) (RatFunc.algebraMap_injective ℚ h1)
  norm_num at h2

theorem q_sub_inv_ne_zero : q_param - q_param⁻¹ ≠ 0 := fun h => q_param_sq_ne_one (by
  have h0 : q_param ≠ 0 := RatFunc.X_ne_zero
  have h1 := sub_eq_zero.mp h
  rw [pow_two]
  nth_rewrite 2 [h1]
  exact mul_inv_cancel₀ h0)

/-- `δ = q − q⁻¹` as a unit of `ℚ(q)`. -/
def deltaUnit : R_qˣ := Units.mk0 (q_param - q_param⁻¹) q_sub_inv_ne_zero

/-- Found by hand: the search for it in `ℚ(q)` is slow. -/
local instance : SMul R_q R_q := Algebra.toSMul

section WeightModule

open QuantumWeight QuantumWeight.QWt

variable {V : Type} [AddCommGroup V] [Module R_q V]
  (ρ : QWt qUnit (cartanA 1) (fun _ => 1) (Module.End R_q V))

/-- The generators of `𝒰_q(𝔰𝔲(2))` on a weight module. -/
abbrev weightSu2 : QuantumSu2.{0} where
  q := q_param
  q_ne_one := fun h => q_param_sq_ne_one (by rw [h, one_pow])
  Algebra := Module.End R_q V
  E := ρ.E 0
  F := ρ.F 0
  K := ρ.Kz 0 1
  K_inv := ρ.Kz 0 (-1)
  K_inv_left := K_inv_mul_K ρ
  K_inv_right := K_mul_K_inv ρ

/-- The scalars that the definition of `C_q` needs. -/
abbrev weightSu2Data : QCasimirData (weightSu2 ρ) where
  qInv := q_param⁻¹
  qInv_left := inv_mul_cancel₀ RatFunc.X_ne_zero
  qInv_right := mul_inv_cancel₀ RatFunc.X_ne_zero
  ι := algebraMap R_q (Module.End R_q V)
  ι_central := Algebra.commutes (A := Module.End R_q V)
  invQm := algebraMap R_q (Module.End R_q V) (q_param - q_param⁻¹)⁻¹
  invQm_left := (map_mul (algebraMap R_q (Module.End R_q V)) _ _).symm.trans
    ((congrArg _ (inv_mul_cancel₀ q_sub_inv_ne_zero)).trans (map_one _))
  invQm_right := (map_mul (algebraMap R_q (Module.End R_q V)) _ _).symm.trans
    ((congrArg _ (mul_inv_cancel₀ q_sub_inv_ne_zero)).trans (map_one _))
  invQm_central := Algebra.commutes (A := Module.End R_q V) _

/-- **The relations of `𝒰_q(𝔰𝔲(2))` hold on every weight module.** -/
instance weightSu2Relations : QuantumSu2Relations (weightSu2 ρ) (weightSu2Data ρ) where
  K_mul_E := (K_mul_E ρ).trans (Algebra.smul_def (A := Module.End R_q V) _ _)
  K_mul_F := (K_mul_F ρ).trans (Algebra.smul_def (A := Module.End R_q V) _ _)
  E_F_comm := (EF_comm deltaUnit rfl ρ).trans
    ((Algebra.smul_def (A := Module.End R_q V) _ _).trans (Algebra.commutes _ _))

/-- `C_q` is the Casimir element of the weight module. -/
theorem QCasimir_weightSu2 :
    QCasimir (weightSu2 ρ) (weightSu2Data ρ) = ρ.casimir deltaUnit := by
  change ρ.F 0 * ρ.E 0 + (algebraMap R_q (Module.End R_q V) q_param * ρ.Kz 0 1
      + algebraMap R_q (Module.End R_q V) q_param⁻¹ * ρ.Kz 0 (-1)
      - algebraMap R_q (Module.End R_q V) (q_param + q_param⁻¹))
      * algebraMap R_q (Module.End R_q V) (q_param - q_param⁻¹)⁻¹
      * algebraMap R_q (Module.End R_q V) (q_param - q_param⁻¹)⁻¹ = _
  rw [mul_assoc, ← map_mul, ← Algebra.commutes, ← Algebra.smul_def, ← Algebra.smul_def,
    ← Algebra.smul_def, ← pow_two, Algebra.algebraMap_eq_smul_one (q_param + q_param⁻¹)]
  rfl

/-- **The eigenvalue of `C_q` on `V_j` is `[j]_q [j+1]_q`.** -/
theorem QCasimir_eigenvalue {j : ℤ} {v : V} (hv : ρ.IsHighest (fun _ => 2 * j) v) (x : V) :
    (show Module.End R_q V from QCasimir (weightSu2 ρ) (weightSu2Data ρ)) x
      = (qIntZ qUnit j * qIntZ qUnit (j + 1)) • x :=
  (LinearMap.congr_fun (QCasimir_weightSu2 ρ) x).trans (casimir_highest_even deltaUnit rfl hv x)

/-- **The modules `V_j` exist** for every `j ≥ 0`, and `C_q` acts on them by `[j]_q [j+1]_q`. -/
theorem exists_QCasimir_eigenvalue (j : ℕ) :
    ∃ (V : Type) (_ : AddCommGroup V) (_ : Module R_q V)
      (ρ : QWt qUnit (cartanA 1) (fun _ => 1) (Module.End R_q V)) (v : V), v ≠ 0 ∧
      ρ.IsHighest (fun _ => 2 * (j : ℤ)) v ∧
      ∀ x, (show Module.End R_q V from QCasimir (weightSu2 ρ) (weightSu2Data ρ)) x
        = (qIntZ qUnit j * qIntZ qUnit (j + 1)) • x := by
  obtain ⟨V, i1, i2, -, ρ, v, hv0, hv⟩ := exists_highest qUnit (n := 1) fun _ => 2 * j
  push_cast at hv
  exact ⟨V, i1, i2, ρ, v, hv0, hv, QCasimir_eigenvalue ρ hv⟩

end WeightModule

/-! ## Classical limit (separated)

    The `q → 1` archimedean specialisation — the real-analytic limits
    `[n]_q → n` and `[j]_q·[j+1]_q → j·(j+1)` over `ℝ` — is separated
    into the sibling block `prop:q-casimir-classical-limit`
    (`q-casimir-classical-limit.lean`) per CLAUDE.md §7c, keeping this
    generic construction over an abstract coefficient field ℝ-free. -/

end

end QOU
