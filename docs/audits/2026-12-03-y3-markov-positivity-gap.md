# Q_β ε: no positive Markov trace gives the y₃ that Q_β needs

Date 2026-12-03. Beans `qou-8t9i` (blind y₃), `qou-99qc` (ε ruled, not derived; stays open).
Lean: `QOU/Confinement/QBetaChiralityMarkovGap.lean` (sorry-free; lean-direct exit 0 with
`-DautoImplicit=false -s 65536`; `#print axioms` = propext, Classical.choice, Quot.sound).
Probe: `computations/qbeta/qbeta_y3_markov_positivity_gap_probe.py` (16/16).
Not preregistered: the Lean result is a classification of every Markov trace, and the probe
lists every member of the families it scans; nothing was picked from a list.

## 1. The question

`QBetaChiralityReduction.lean` proves that for every block-weighted trace on `H₃(q)`,
`τ(Δ_S) = −(h[2]/2)·τ(J)` with `τ(J) = y₃ − y₁₁₁`. So `Q_β = (h[2]/2)·τ(J)·E₀`, and "y₃" is
this one number. Is it forced by the corpus?

Needed for CODATA (comparison only): **0.889126** with the order-zero `E₀`, **0.880397** with
the tower-summed `E₀` (proton pin, 40 dps).

## 2. Result: the Markov family is fully classified, and the needed value is in its gap

For a normalised Markov trace with Ocneanu parameter `z` (proved over a generic commutative ring):

    (q² + 1)·τ(J)                    = 2qz + 1 − q²
    (q⁴ + q² + 1)·y₂₁                = −q(z − q)(qz + 1)
    (q² + 1)(q⁴ + q² + 1)·y₁₁₁       = q²(z − q)((q² + 1)z − q³)

So `τ(J)` is affine and increasing in `z`. Over an ordered field with `q > 0`
(`positive_markov_tauJ_dichotomy`): **if `y₂₁ ≥ 0` and `y₁₁₁ ≥ 0`, then `τ(J) = 1` or
`τ(J) ≤ y_D = (q⁴+1)/(q²+1)²`.** For `z_D < z < q` the sign block is negative; for `z > q`
the standard block is negative.

At the proton pin `y_D = 0.505404` and the needed value is 0.889 or 0.880, strictly inside
`(y_D, 1)`. **No positive Markov trace gives the Q_β that CODATA needs.** This is a scope-(b)
exclusion for the Markov family, with positivity as the invariant.

| Markov trace | `z` | `τ(J)` | `Q_β` order-zero | `Q_β` tower | positive? |
|---|---|---|---|---|---|
| fibre dim 1 (trivial character, augmentation) | `q` | 1 | +12.47 % | +13.59 % | yes |
| **fibre dim 2 (convention D, ruled)** | `z_D` | 0.505404 | −43.16 % | −42.59 % | yes |
| fibre dim 3 | `q³/[3]` | 0.342906 | −61.43 % | −61.05 % | yes |
| fibre dim N → ∞ | `q − q⁻¹` | 0.103964 | −88.31 % | −88.19 % | yes |
| the `z` that hits CODATA (order-zero / tower) | 0.99850 / 0.98972 | 0.889 / 0.880 | 0 | 0 | **no**: `y₁₁₁ = −0.0141 / −0.0149` |
| Form A (retired) | 1 | 0.890617 | +0.17 % | +1.16 % | **no**: `y₁₁₁ = −0.0140` |

The fibre-dimension family `z_N = q^N/[N]_q` decreases monotonically in `N` (checked N = 1…8
and the limit), so no integer fibre dimension lies between 1 and 2.

**This explains the old Form A.** The 2026-09 record called `z = 1` "inadmissible under
convention D". It is more than that: at `z = 1` the sign-block weight is negative, so Form A
is not a positive trace at all. The CODATA-hitting `z` sits next to it (0.9985).

## 3. What this does to the routes on record

* **9-strand conditional expectation (`qou-8t9i`).** With coupler `C = 1` the induced trace on
  `H₃` is the Markov trace (Markov property), so it gives `y_D`. With any positive coupler the
  induced functional is positive but in general not Markov, and its `τ(J)` is then a choice.
  The theorem above says a blind conditional expectation can land near 0.88 only by leaving the
  Markov family. That stays the open form of the bean.
* **Label B, `cJ/2 = 0.892057`** (`FlavourRoundTrip.lean`, `roundTrip_B`). It is a round-trip
  value on the four-strand sector, not a Markov trace on `H₃`, so the theorem does not exclude
  it. Its known objection stands: label B is the (3) ↔ (2,1) isospin-multiplicity flip, not
  n ↔ p.
* **Label C (T³, quantum-group E/F round trip).** Not touched; the flip is not in the Hecke
  algebra, so it also lies outside the theorem.
* **Changing `E₀` or `Δ` instead.** The theorem makes this a live option: on the ruled trace
  the factor `Q_CODATA/Q_D = 1.7592` (order-zero) or `1.7420` (tower) has to come from somewhere
  other than `y₃`.

## 4. Physics hint (reading only, never a proof input): Fermi function

The coordinator relayed the hint that the Coulomb (Fermi) function gives the standard
final-state correction. Readings:

1. In physics the Fermi function multiplies the **rate** (the `f` in `ft`), not the Q-value;
   `Q = m_n − m_p − m_e` has no final-state factor (also in
   `/mnt/project-files/bound-neutron-qbeta/findings.md`). It enters the corpus only if `Q_β`
   is read through CAL-2 as `ℏ/𝔇_β`, a width.
2. Size: the non-relativistic Fermi function averaged over the neutron spectrum (Z = 1) is
   **1.0340**. The gap on the ruled trace is a factor **1.759**. The Fermi factor is the right
   size for a percent-level correction to a near candidate (`cJ/2` at +0.33 % / +1.32 %), not
   for the 76 % gap.
3. Shape `x/(1 − e^{−x})` at eight q-natural `x`, listed in full: `ln q` 1.0531, `2 ln q`
   1.1080, `h` 1.1082, `ℏ_q` 1.0504, `ln[2]` 1.3896, `2 ln[2]` 1.8562, `2πα` 1.0231, `1` 1.5820.
   None equals 1.759; the nearest (`2 ln[2]`) is 5.5 % off, and choosing it would be selection
   against the target.

Verdict on the hint: no Fermi-shaped factor closes the y₃ gap. It is a candidate for a
percent-level final-state term if a width reading of `Q_β` is adopted.

## 5. Status

* **Derived (Lean):** the Markov classification and the positivity gap.
* **Negative:** within positive Markov traces, `y₃` cannot reach the CODATA value; the
  corpus-forced Markov value (fibre dimension 2) gives −43 %.
* **Open:** whether the decay functional is Markov at all. `qou-99qc` stays open.
