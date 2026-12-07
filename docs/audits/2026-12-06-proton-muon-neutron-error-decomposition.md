# Where the proton, muon and neutron mass errors come from on main (diagnostic, nothing wired)

Scope (a): a measurement. No pin, witness, Lean constant or scored row is changed.
Probe: `computations/probes/mass_error_decomposition/mass_error_decomposition_probe.py`, output beside it (`probe.out.txt`), mpmath 50 dps, no float64.
Model register: "proton", "muon", "neutron" name constructions; physics enters only at the comparison with CODATA 2022.

## 1. Result

| observable | error on main | what carries it | experimental floor |
|---|---|---|---|
| m_p | **0** (round trip, not scored) | q0 is solved from `m_p/m_e` through the identity `m_p = 2(m_mu F_Bor − 6 m_e)`, so the error is moved into q0, not removed | 0.31 ppb (σ of CODATA `m_p`) |
| m_mu | **+211.2 ppb**, 9.49 σ of the ratio, 970× the 100× target | **100 % the split between the two pins of q0: 11.614 ppb of q0.** Amplification d ln m_mu / d ln q = −18.185 | 22.2 ppb (σ of `m_mu/m_e`); pin noise adds 0.015 ppb |
| m_p if pinned on the muon instead | **−243.9 ppb** (documented, `2026-12-04-gg-gap-q0-pin.md` row A5; implied d ln m_p / d ln q = 21.0) | same 11.614 ppb of q0 | |
| m_n | **+0.1660 MeV = +176.7 ppm** | **100 % the scored Q_β excess**: `Q_pred 0.94834 − Q_CODATA 0.78233` | 0.40 ppb |

## 2. Muon and proton: one number, 11.614 ppb of q0

The muon error and the proton error are two views of one discrepancy: the identity chain that fixes q0 from the proton (`m_p/m_e` with the integer 12) and the chain that fixes it from the muon (`Vol(4_1)/ħ_q²`) give q0 values that differ by 1.1614e-8 relatively. Pin on the proton and the muon is +211.2 ppb. Pin on the muon and the proton is −243.9 ppb.

Pieces tested, with the measured contribution to the 211.2 ppb:

| piece | contribution | evidence |
|---|---|---|
| CODATA edition of `m_mu/m_e` | 1.45 ppb (2018: 209.75, 2022: 211.21) | probe; the edition is not the cause |
| experimental σ of `m_p/m_e` propagated through the pin | 0.015 ppb | probe; below the 0.2177 ppb 100× target, so the pin is not noise-limited |
| neutron offset, c_3, σ(c_3) ≈ 0.79 (PR 12428) | **0** | the scored Q_β has zero c_k rungs; c_3 enters neither m_mu nor m_p |
| EM insertion on m_n | 0 on m_mu and m_p | m_n only |
| the integer 12 | **the whole 11.614 ppb** if read as one correction | the shortfall is 4.478e-4 m_e = 0.2288 keV, i.e. 12 → 11.99955216. The 12 is a fit (owner ruling 2026-11-18), so the tension sits in the fitted term or in an unmodelled term of the same size |
| `Vol(4_1)/ħ_q²` (muon side) | same 11.614 ppb, other sign convention | one identity cannot say which side is wrong; the muon side is leading order only |

So the error is not in a pin, an edition or a neutron input. It is a 0.229 keV (4.5e-4 m_e) mismatch between two leading-order identities. Under the no-fitting ruling the lever is whichever identity gets a *derived* correction of that size.

## 3. Neutron: the whole 176.7 ppm is Q_β

`m_n = m_p + Q_β + m_e` and `m_p` is exact, so the offset is `Q_pred − Q_CODATA = +0.16601 MeV` (+21.2 % of Q). The scored base has zero c_k rungs, so the c_3 re-derivation (σ(c_3) 0.79 → 3.8e-7 MeV on Q) cannot move it. It belongs to the neutron thread (m_n EM insertion) and to bean `qou-99qc`.

## 4. Candidate improvements, each classified

| candidate | what it gives | classification |
|---|---|---|
| flavor-split `X = (q−1)²(1−q⁻⁴)/3` in `m_p_substrate_identity_50dps.py` | m_n −1.76 ppm (100× better than 176.7), Δm_np −0.13 % | **Excluded: selection against the target.** Its own proof marks step 2 a "phenomenological ansatz"; `2026-11-21-per-quark-flavor-split-not-derived.md` proves in Lean (`ansatz_ne_pivotSplit`) that no derived object gives it. Accuracy does not promote a fitted route (AGENTS.md §NO FITTING). |
| any new integer or coefficient chosen so 12 → 11.99955216 | closes the muon | **Excluded** (fit). Scale ratios for orientation only, none selected: δ/m_e = 4.478e-4, δ/α = 0.0614, δ/α² = 8.41. |
| derive a correction of relative size 2.1e-7 on the muon identity or 4.5e-4 m_e on the proton identity from an object the corpus already produces | would move the pin split | open; needs a Lean class first, then a Conditional row. Not attempted here: nothing in the corpus produces a term of that size, and the 2026-12-05 mass-gap literature review (PR 12171) found no paper that closes it. |

## 5. Literature first

Corpus-grep done: `docs/audits/` (pin, CODATA, c_3, flavor-split, 12·m_e), `computations/canonical_mass.py`, the identity witness, `library/codata-2022`. External literature: CODATA 2022 is the only source with a bearing; the identity is framework-specific and no ingested paper treats it.

## 6. Next steps (not done)

1. Ask which side of the 11.614 ppb to attack: a derived correction to `Vol(4_1)/ħ_q²` (muon) or to the 12 (proton). Scale: 2.1e-7 relative vs 4.5e-4 m_e.
2. Hand the neutron figure to the neutron thread: its target is `Q_pred − Q_CODATA = 0.166 MeV`.
