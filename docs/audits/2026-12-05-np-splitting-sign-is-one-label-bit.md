# The n–p splitting sign is one label bit (mass-tower sibling M6; U-ud, `qou-q6pp`, `qou-ha6c`)

Dec 5 2026. Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/NPSplittingSignOrientation.lean`
(commutative ring / ordered ring, no `ℝ`, no measured value, no `sorry`).
Probe: `computations/probes/np_sign_label_bit_probe.py` (exact sympy, its own Jimbo `Ř`).
**Nothing wired, nothing adopted.**

## Result

1. **Convention D cannot fix the bit (scope (b)).** Call the line where `K = q` the
   *`K = q` line*. Both `K` and `K⁻¹` give the Markov parameter with the Jimbo `Ř`:
   `Tr(K^{±1}⊗K^{±1} Ř)/[2]² = q³/(q²+1) = z_D` (probe). Swapping the two lines conjugates
   `Ř` to `PŘP`, which a strand-order reversal undoes, and the Markov trace is
   reversal-invariant. So whether `u` (and `ν`) or `d` (and `e⁻`) sits on the `K = q` line is
   **one label bit `o`** that no convention-D trace sees. The corpus has `o = true`
   (`u`/`ν` on `K = q`).
2. **Two derivations of `m_n − m_p`, one sign factor.** The Cartan-refined labelled trace
   (flavour-C1 note §3) gives `m_n − m_p = c·t·(w_d − w_u)` (`labelled_split_eq`). The
   convention-D pair mass with pivotal strand masses `μ_a = μ·w_a` gives `κ·μ·(w_d − w_u)`
   (`pairSkein_pivotal_split`). Same factor, so same sign for either label.
3. **The bit flips the sign and nothing averaged.** `o ↦ ¬o` negates `w_d − w_u`
   (`splitFactor_flip`). Nucleon and `Δ` sector-weight sums are unchanged
   (`nucleonWeightSum_flip`, `deltaWeightSum_flip`). So in this reading the n–p sign is
   independent of `Δ − N`. The earlier coupling of the two signs (`EnergyScaleOrientation`,
   #9767) belongs to the unrefined chart readings, not to this one.
4. **The bit is the crossing sign of the β⁻ vertex.** Corpus label: β⁻ needs the negative
   crossing (`betaMinusProj_neg_eq`, `betaMinusProj_pos_eq_zero`). Swapped label: β⁻ is the
   positive crossing's exchange `h·(E⊗F)`, and the negative one is killed
   (`betaMinus_swapped_pos`, `betaMinus_swapped_neg`).
5. **Sign on the γγ base.** For `1 < q ≤ 23/20` the `V³` weight-space trace
   `t = −P(q)/q⁶` is positive (`trace_pos_of_polyP`; `P(1) = −3`). Hence
   (`np_sign_gammaGamma`):

   > `m_n > m_p` ⟺ `d`/`e⁻` carry the `K = q` line ⟺ the β⁻ vertex is a positive crossing.

   The corpus label gives `m_n < m_p` (this is `fV3 < 0`, `epsFlavour_V3_neg`), and its β⁻
   vertex is a negative crossing. These are one fact, not two.

## What this does to the open items

* **`qou-q6pp` (wrong-signed split).** The sign is not a defect of the trace. It is the label
  bit, and it is the same bit as the β⁻ crossing sign. It adds **no new bit**: it is a row of
  the isospin-order / C bit of `qou-pm7s` (S4: hypercharge sign = which isospin member is the
  neutrino; here, which member sits on `K = q`). The relative constant for this row is now
  derived: `sign(m_n − m_p) = −(label bit)` for `q > 1`.
* **U-ud (`μ_u, μ_d`).** In the pivotal strand-mass reading the pair is one scale `μ` and the
  bit: `μ_d = μ_u·w_d²`, so `μ_d/μ_u = q^{∓2}` (`strandMass_down_eq`). At the proton pin that
  is `q₀^{±2}` = 1.232 or 0.812. For comparison only, not used: the literature MS-bar ratio is
  about 2.2. So the ratio does **not** follow from the pivotal weight alone. The reading stays
  unadopted, and the scale `μ` stays open.
* **`qou-ha6c`.** Unchanged in substance: only `μ_d − μ_u` enters `m_n − m_p`. Its sign is
  now the label bit.

## What is not done

* The value of the bit. Picking it from the measured sign of `m_n − m_p` would be choosing by
  the miss. It needs a derivation, for example a rule tying the β⁻ vertex's crossing sign to
  the electron word `σ₀σ₁σ₀` (all positive crossings), or Carl's card.
* The size of the split. The scale `E` (or `μ`) is still the open lever (M4, `qou-mbfv`).

## Literature

* Jimbo 1986; Kassel, *Quantum Groups* §VII–VIII: the pivotal element `K` is tied to the
  coproduct (`S²(x) = K x K⁻¹`). The co-opposite Hopf structure has pivotal element `K⁻¹`, and
  it gives the same Markov trace on braid words up to strand reversal (checked above).
* Klein-Kreisler and Ruiz-Altaba (`library/arxiv-hep-ph-9612303v1`): q-isospin quark model. It
  postulates its mass operators, and its `m_u ≠ m_d` are coefficients. It does not fix the
  orientation.
* Library re-scan (`n-p sign`, `isospin orientation`, `pivotal`): no source derives the flavour
  label of the pivotal line.

## Row for the `qou-pm7s` sign-bit ledger (recorded, not adopted)

Applied under the standing rule on Dec 5 2026, matching the owner ruling of Dec 4 16:27Z
("Two bits, record both, adopt none"). No corpus label changes.

| Sign | Bean / PR | Flipped by | Relative constant (derived) | Corpus evidence |
|---|---|---|---|---|
| `m_n − m_p` on the γγ base | qou-q6pp, #11677 | isospin order (label of the `K = q` line); same bit as the β⁻ vertex crossing sign | `sign(m_n − m_p) = −(label)` for `1 < q ≤ 23/20`; `+` ⟺ `d`/`e⁻` on `K = q` ⟺ β⁻ is a positive crossing | `np_sign_gammaGamma`, `splitFactor_flip`, `betaMinus_swapped_pos/neg` |

When #11357 merges, this row goes into `docs/audits/2026-12-04-one-ordering-sign-bits.md`.
