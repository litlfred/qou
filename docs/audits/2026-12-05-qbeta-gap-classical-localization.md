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

## 4a. Two of the three places are already fixed by proved corpus results

* **`P(1)` is not a count we choose.** `ε_flavour(V³) = (q² − 1)P/(q⁴(q² + 1)³)` is a theorem
  (`QOU.QBeta.FlavourWeightSplit.epsFlavour_V3_eq`), computed from the weight-space traces of the γγ base
  `V³`. `P(1) = −3` is its value, not an input.
* **The `[2]³` normalisation is forced for the Markov trace, not for every reading** (scope narrowed
  2026-12-05 after M6, PR #11677). Convention D's Markov trace is the quantum trace `Tr(K^{⊗3}·)/[2]³`,
  and `[2]³` is what makes the whole-space (link) trace equal `z_D`. Dividing each weight space's
  K-weighted trace by its own `q`-dimension `3q^{±1}` cancels the Cartan weight and gives **zero**
  (`normalised_split_V3_eq_zero`). But a third normalisation exists and was missed in the first version
  of this section: keep the Cartan weight and divide by the plain dimension `dim W = 3` (a per-state
  expectation). That gives `([2]³/3)·ε_flavour`, nonzero, with classical value `(8/3)·(3/4) = 2`. M6 found
  that this is the production flavour cell `2U ln q`, agreeing to 0.013 % at `q₀`. So the factor `8/3`
  between the D1 reading (3/4) and the cell (2) is the normalisation choice. Which normalisation the β
  reading uses is part of the reading (D1), not a proved fact; any change goes on Carl's card through M6.
  It is not scored against the measured `Q_β` here.

That leaves the third place only: the residue `g(1)` of the unit (a U-1 change, Carl's tap), or the
reading step itself, `Q_β = |ε_flavour(V³)|·E₀` (owner ruling D1 = A, 2026-11-20, conditional on C1–C3).
This step identifies `ε_flavour` with the decay amplitude; it is a ruling and not a theorem
(`FlavourWeightSplit`, "What is NOT claimed"). The other reading on record, the 9-strand KMS release
(`docs/audits/2026-12-02-nine-strand-qbeta-amplitude.md`), does not share this classical value: its
`Q_β/m_e = 2Λ L(q)/m_e` has its own scale question (C9-Λ). So the β-decay gap is a question about the
**reading** (D1/C1–C3) or the **unit residue**. It is not a question about the tower, the U-1 refinement,
or the count `P(1)`; the normalisation belongs to the reading (above).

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

## 4e. The trace definition at q = 1 is settled (owner ruling, Dec 15)

Owner card tap 2026-12-15 12:17Z, option A "Keep the Markov [2]^3 normalisation". The neutron trace keeps
the forced Markov normalisation `[2]³` and the derived unit residue `g(1) = 1`. With `P(1) = −3` a theorem
(§2), nothing in the definition of the trace at `q = 1` is open, so **the ×2.236 gap is not in the trace
definition**. The two alternatives were compared exactly at the proton pin
`q₀ = 1.10997858275138080759…`, with `m_e = 0.51099895069 MeV`. In the table, `m_n` is `m_p + Δ_pn`, with
the measured `m_p` used for comparison only:

| Choice | factor on the reading | `Q_β` (MeV) | vs 0.78233 | `Δ_pn` | `m_n` |
|---|---|---|---|---|---|
| Markov `[2]³`, `g(1) = 1` (kept) | 1 | 0.349879 | −55.28 % | 0.860878 | 939.132967 |
| per-state, divide by `dim W = 3` | `(q₀²+1)³/3 = 3.706738` | 1.296910 | +65.78 % | 1.807909 | 940.079998 |
| closure residue `g(1) = 1/2` | 2 | 0.699758 | −10.55 % | 1.210757 | 939.482846 |

The per-state normalisation is not the Markov trace, and it overshoots. The residue `1/2` was read off after
the fact, which makes it a fit. Neither one is adopted. The scored rows (reading R2,
`Q_β = |ε|·Λ − m_e`) are a separate route and do not move.

The open item is now the **reading step D1**, `Q_β = |ε_flavour(V³)|·E₀` (owner ruling D1 = A,
2026-11-20, conditional on C1–C3). That is a ruling, not a theorem, and it is where the remaining factor
has to be explained.

## 5. Next leads

* Count, normalisation and unit residue: closed by §4a and §4e (the count and the normalisation are fixed by
  proved results, and the residue by the 2026-12-15 ruling).
* Reading step: test C1–C3 (`QOU.QBeta.DecayConjectures`) for a structural reason that `Q_β` is read
  through the electron's unit at all. Front G (PR 11622) found that the sector-resolved reading makes E₀
  the unit of that channel, which is a different unit from the mass channel's. That belongs to M6 and front
  G; M4 will not duplicate it.

## 4c. What the classical value 3/4 is made of (Dec 5)

At `q = 1` the V₃ cycle is trivial (`v3_classical_trivial`, `decide`), and
`classical_value_split` proves `Q_β/m_e(1) = 2 · (C(3,1)/2³) = 2 · 3/8`:
the Cartan weight gap of one flipped strand (2) times the fraction of the
three-strand states that lie in one nucleon sector (3/8). So the classical
×2.041 shortfall is a statement about those two counts, or about the unit
that multiplies them (U-1 residue g(1)). Neither count is fitted; both are
fixed by P(1) and, for the Markov-trace reading, the [2]³ normalisation; a per-state reading divides by 3 instead (§4a).

## 4d. C3's datum and the unit residue g(1) (Dec 5, `QBetaScaleDatum.lean`)

* **C3 needs exactly one datum: an independent n–p splitting.** With energy conservation,
  `|ε|·E₀ = Δm − m_e` holds iff `E₀ = (Δm − m_e)/|ε|` (`scale_iff_splitting`, any comm ring).
  The mass channel's unit-trace scale `2 m_μ [3]_q!/q³` (945.76 MeV) cannot supply `Δm`,
  because the plain trace does not separate n from p (`photonPair_trace_n_eq_p`). So the β
  scale stays posited until the mass channel has its own n–p mechanism (M6 / front G).
* **Every derived unit has g(1) = 1.** Writing `U = m_e/((q−1)g(q))`: E₀ (`g = q`), U-1
  (`g = q²(q+1)/(q⁴+1)`) and the canonical tower-summed scale (`g = (q+1)(2q−1)/(q⁴+1)`) all
  give `g(1) = 1`. No derived unit moves the classical value 3/4, so there is no derived
  candidate to put on Carl's card. The only `g(1) ≠ 1` in the corpus is the closure reading
  (`g(1) = 1/2`), which was post-hoc and is not adopted here.
