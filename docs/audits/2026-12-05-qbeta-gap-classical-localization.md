# Where the Q_β magnitude gap lives (Dec 5 2026, M4 follow-up)

Thread "Derive the E₀ tower sum and filament length" (mass-tower sibling M4). Lean:
`QOU/Nuclear/QBetaGapClassicalLocalization.lean` (sorry-free, any field of characteristic 0).
Builds on PR #11633 (tower factor `q²/(2q − 1)`, universal) and the U-1 ruling (Dec 4, `m_e/f`).
Readings and arithmetic only: nothing wired, no number in ACCURACY.md changes, no fitting.

## 1. Literature and corpus first

* Measured `Q_β(n) = 0.78233 MeV` (AME2020 mass difference). It is used below **only** to state the
  size of the gap, never inside a proof or to choose between alternatives.
* Corpus: `rem:energy-scale-planck` already records that the pole of the unit cancels the zero of `ε`, and
  that `Q_β/m_e → −3/4` at `q → ±1` under U-1 (`docs/audits/2026-12-04-e0-pole-in-decay.md` T4, T12).
  The `np-strong-unit-pole` result (#11311) shows that the n–p cell's "q = 1 count" is the pole residue of
  the unit. The shared-trace (#11183) and Longo free-energy findings show that no single `H₃` trace and
  no Longo dimension rule closes the gap.

## 2. What is proved

With `ε = (q² − 1)P/(q⁴(q² + 1)³)` and the canonical scale `m_e(q⁴ + 1)/((q² − 1)(2q − 1))`:

1. `Q_β/m_e = −(q⁴ + 1)P/(q⁴(2q − 1)(q² + 1)³)` (`qbeta_canonical_closed`). U-1 cancels the whole factor
   `q² − 1` of `ε`, not only `q − 1`, so the canonical `Q_β` is regular at both `q = 1` and `q = −1`.
2. Its value at `q = 1` is `3/4` (`qbeta_classical_value`).
3. The tower factor and U-1's refinement `1/u` both equal `1` at `q = 1` (`tower_at_one`, `u_at_one`).
   Every unit `m_e·T/((q − 1)g)` with `T(1) = g(1) = 1` gives the same `3/4` (`classical_value_any_unit`).

## 3. The gap, split into a classical part and a flow part

At the proton-pinned `q₀` (comparison only):

| factor | value at `q = 1` | value at `q₀` | ratio |
|---|---|---|---|
| `−ε/(q(q − 1))` (E₀ shape) | 3/4 | 0.630606 | 0.8408 |
| U-1 refinement `1/u` | 1 | 1.075115 | 1.0751 |
| tower `q²/(2q − 1)` | 1 | 1.009915 | 1.0099 |
| **canonical `Q_β/m_e`** | **3/4** | **0.684696** | **0.9129** |

Canonical `Q_β(q₀) = 0.349879 MeV` against 0.78233 MeV, so the gap is ×2.2360. It factors exactly as

  **×2.0413 (classical: `0.78233/(¾·m_e)`) × 1.0954 (flow from `q = 1` to `q₀`).**

So about 92 % of the gap, measured in log terms (ln 2.0413 / ln 2.2360 = 0.887), is already there in the
classical limit. The tower and U-1 act only on the flow, and they push the right way: together they
recover 8.6 % of the 15.9 % that the E₀ shape of `ε` loses between `q = 1` and `q₀`.

## 4. Conclusion for the E₀ lead

The now-universal tower factor and U-1 say this much about the missing factor: **it is not in them.**
Whatever is missing sits at `q = 1`, in one of three places:

* `P(1) = −3`, the flavour-split count;
* the normalisation `(q² + 1)³ = 8` of `ε` (the `[2]³` of three strands);
* the residue `g(1)` of the unit `m_e/((q − 1)g)`. Under U-1, `g(1) = 1`, and changing it is a U-1 change
  (Carl's tap).

This agrees with #11311 (the open object is the classical count and the unit residue, not the higher
jets). The remaining factor is ≈ 2.04, close to 2. That proximity is recorded, not used: choosing a factor
of 2 because it nearly matches would be choosing by the miss. A derivation must name which of the three
places changes, and why, before any number is compared.

## 4b. "The tower is q's" is forced, and so is the `q ↦ −q` breaking

`QOU/Nuclear/TowerGeneratorUniqueness.lean` (sorry-free, any commutative ring). A jet tower in a step
`ℏ` is a power series `Σ cₙ ℏⁿ`. Every level carries coefficient 1 **iff** the series times `(1 − ℏ)` is 1
(`unitTower_iff`), and such a series is unique (`unitTower_unique`). Since `q(1 − ℏ_q) = 1`, the generator
`q` is the only element with a full unit-coefficient `ℏ_q`-tower; `q²` already has coefficient 2 at level 1
(`coeff_one_unitTower_sq`). Conversely, if `q` has the full unit tower in some step `s`, then `s = ℏ_q`
(`step_forced`). So once the full-tower ruling is read as "every level populated with unit weight", both the
attribution to `q` and the choice of step are forced.

Because the step is forced to be `ℏ_q`, and `ℏ_{−q} = 1 + q⁻¹`, the tower's `q ↦ −q` breaking is forced as
well. One consequence can be checked inside the corpus: at `q = −1` the canonical `Q_β/m_e` is `−1/4`
(`qbeta_at_neg_one`), and its ratio to the `q = 1` value is the tower factor at `−1`, namely `−1/3`.
`rem:energy-scale-planck`'s statement "`Q_β/m_e → −3/4` at both `q = 1` and `q = −1`" is about the U-1
class unit at order zero, and is correct there. It does not hold for the canonical tower-summed scale. No
content edit is proposed; this note records the scope.

## 5. Next leads

* Count check, structural only: is `P(1) = −3` the full flavour-split count of the convention-D `ε` on
  the nucleon, or does the `d → u` flip have a second channel that the scored `ε` leaves out (spin or
  colour multiplicity at `q = 1`)? This needs preregistration before any scoring.
* Normalisation check: does `ε` use `[2]³` where the decay channel's state has a different strand count
  (the nucleon word versus the 9-strand amplitude, `docs/audits/2026-12-02-nine-strand-qbeta-amplitude.md`)?
