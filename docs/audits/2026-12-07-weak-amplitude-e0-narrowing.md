# The weak amplitude and E₀: what is derived, what is posited, and one question that is now due

**Date:** 2026-12-07 · **Base:** main `c7db7d4bd` · structural gap 8 of the 2026-12-07 gap audit
**Scope:** reading of existing results; no number moves, no content block changes, nothing wired.
Measured values appear only in the comparison column of §4.

## 1. The gap as stated

`Q_β = |ε| · E₀` (C3, `DecayEnergyScale`). E₀ is not derived, the scored row misses by a factor
`0.825` (`+21.2 %`), the reading "the weak amplitude is the weight-trace functional on the
selected `V³` elements" has no conjecture block, and the one-sided vertex exponent 2 was selected
after a null.

## 2. What is already derived about the scale (no new work; collected)

| Piece | Status | Where |
|---|---|---|
| Pole order: the unit has a simple pole `1/(q − 1)`, forced by a finite classical limit of `Q_β` | Derived | `2026-12-04-e0-pole-in-decay.md` T4 |
| The unit is read on braid classes, `Λ_f = m_e/f`, `f = q²(q²−1)/(q⁴+1)` | Derived identity; that `Λ_f` is the unit is a Reading (adopted as U-1, owner 2026-12-04) | T12; `E0BraidClassUnit.lean` |
| E₀'s extra factor `q` has no Hecke reason; it breaks `q ↦ −q` | Derived | T7–T9; `E0ParityNoGo.lean` |
| Tower factor `1/(1 − ħ_q²)` | Ruled; Frobenius-dual derivation on main | `TowerFactorStructure`, PR #11633 |
| The functional `ε` is the per-state neutron-sector mass minus the proton-sector mass | Definition (N33, per-state 2026-12-05) | `def:sector-labelled-mass` |
| A Q-value is a difference of energies additive on split unions; the interaction word enters the rate, not `Q` | Derived (pointwise functions); the linear chart is outside the uniqueness | `2026-11-28-charge-sector-log-energy.md` §2 |

So what is posited is narrow: that `Q_β` (rather than another energy) is `|ε|` times this unit,
with no other factor. That is C3, and it has two parts.

## 3. The question that is now due

On 2026-11-28 the owner deferred *"whether the 0.325 MeV nucleon cell is Q_β or m_n − m_p"* until
the energy map (`qou-91w7`) was decided. Since then two rulings fixed the map on the linear chart:

* **N33 (2026-12-04):** `ε` is a **difference of sector masses**, neutron sector minus proton sector.
* **Per-state (2026-12-05):** each sector mass is the expectation in its own states.

A difference of nucleon masses is `m_n − m_p` by definition, and the Q-value of free-neutron decay
is `Q_β = m_n − m_p − m_e` (the antineutrino carries no rest mass in the scored rows). So under
N33 the scored relation `|ε| · Λ = Q_β` (2026-11-20 reading) and the reading of `ε` as a mass
difference cannot both hold: one of them is off by exactly `m_e`.

This splits gap 8 into two different gaps:

* **8a, the Q-value.** Once `ε` is a mass difference, `Q_β` is kinematics: it needs no weak
  amplitude at all, only the nucleon and electron masses in one mass functional with one unit. Its
  open part is the unit, and that is the same question as gap 2 (the identity and the tower are two
  definitions of mass with no bridge). E₀ stops being a separate input.
* **8b, the weak vertex.** A vertex amplitude governs the rate (`τ_n`, `g_A`, `V_ud`), not `Q`. That
  belongs with the weak-couplings work (issue #12974, PR #12975). The one-sided factor
  `(1 + o)^{-2}` is a vertex factor; applying it to `Q` (the Conditional row) mixes 8a and 8b. That
  row already carries a note that it is not reversal-consistent as a factor on `Q`.

## 4. The two readings side by side (comparison only, not a selection)

Both use the scored per-state `|ε|` and the canonical unit `Λ_f/(1 − ħ_q²)`, so `|ε| · Λ = 0.948344 MeV`
at the proton `q₀`. Nothing is tuned.

| Reading | `Q_β` | `m_n − m_p` | vs CODATA `Q_β = 0.78233` | vs CODATA `m_n − m_p = 1.29333` |
|---|---|---|---|---|
| **R1** (2026-11-20, scored): `|ε| Λ = Q_β` | 0.948344 | 1.459343 | +21.2 % | +12.8 % |
| **R2** (N33 taken literally): `|ε| Λ = m_n − m_p` | 0.437345 | 0.948344 | −44.1 % | −26.7 % |

R2 is further from the data. By the standing rule, a less accurate route that follows from the
definitions outranks a more accurate one that does not, so the numbers do not decide this. The
classical limits (unit `m_e/((q−1)g)`, `g(1) = 1`, per-state classical value `|ε| → 2`): R1 gives
`Q_β → 2m_e`, R2 gives `m_n − m_p → 2m_e`, `Q_β → m_e`. Both stay positive, so neither is excluded
by the sign of the decay.

The 2026-11-28 bound (`(m_n − m_p)/m_e < 2/3` for every `q > 1` with one CAL-1 scale) is on the
**log** chart. N33 is the **linear** sector chart, where that bound does not apply; whether a
similar bound holds there depends on the electron's mass in the sector chart, which is not yet
defined (the electron is not a three-quark sector).

## 5. Missing conjecture block (proposed text, not added)

ACCURACY footnotes [8], [9] say there is no paper conjecture for "the weak amplitude is the
weight-trace functional on the selected `V³` elements". Under R2 that sentence is replaced by a
definition plus energy conservation and needs no conjecture. Under R1 it is C3, which is already a
block (`conj:decay-energy-scale`). Either way, the footnote can point at C3 instead of reporting a
missing block. Proposed wording for the footnote: *"conditional on C3 (`conj:decay-energy-scale`):
the scored Q-value is |ε| times the U-1 unit; under N33, ε is a mass difference (see audit
2026-12-07-weak-amplitude-e0-narrowing §3)"*.

## 6. Literature

* The Q-value of β⁻ decay as `m_n − m_p − m_e` (neutrino mass neglected): standard; e.g. Krane,
  *Introductory Nuclear Physics* (1988), ch. 9. Not held in `library/`.
* The split "Q-value from masses, rate from the vertex" is the standard one (Fermi 1934; the
  ft-value formalism). No corpus block states it for QOU except the 2026-11-28 audit §2, which this
  note follows.

## 7. For the owner (decision, not taken here)

Which reading of the N33 functional should the scored rows use: R1 (keep `|ε| Λ = Q_β`, so `ε` is
a mass difference that is not `m_n − m_p`), or R2 (take `ε` as `m_n − m_p`, so `Q_β = |ε| Λ − m_e`
and E₀ folds into the unit question of gap 2)?

## 8. Owner ruling and what changed (2026-12-07, 17:10Z)

Owner card tap *"R2: it is m_n − m_p"*. Applied on PR #12992:

* `derived_masses.q_beta_scored_mev` returns `|ε|Λ − m_e` (`reading="R2"`, default); R1 kept as the
  labelled backup `reading="R1"`. `master_atlas_jacobian_80dps._qbeta_base_mev_at` likewise.
* Regenerated: `master-atlas-80dps.witness.json`, `m-p-substrate-identity-50dps.witness.json`
  (its `m_n_matches_codata_within_10ppb` assertion already failed on main), the two
  scorecard-fed probes (`neutron_mass_decomposition`, `neutron_vertex_factor`), `ACCURACY.md`.
* Scored rows now: `Q_β = 0.437345 MeV` (−44.10 %), `m_n − m_p = 0.948344 MeV` (−26.67 %),
  `m_n` from `m_p + |ε|Λ`.
* The labelled one-sided-vertex comparison rows still multiply `Q` by the vertex factor. By §3 a
  vertex factor belongs on the rate, not on `Q`; retiring those rows is a separate owner decision.
* Content blocks (`conj:decay-energy-scale`, `def:sector-labelled-mass` prose) still state the R1
  wording; restating them is a follow-up for the owner's review.
