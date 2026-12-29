# One binding model for light and heavy nuclei (accuracy target 5)

Date 2026-12-29. Scope (a): a probe result, nothing wired, no content block changed.
Probe: `computations/nuclear/light_heavy_one_model_probe.py`.
Witness: `computations/nuclear/light-heavy-one-model.witness.json`.
Preregistration (pushed before the probe was written):
`computations/nuclear/PREREGISTRATION_light_heavy_one_model.md`.

## Question

The wave-2 binding producer `wave2_cm_recoil_bohr_wheeler_2548_probe.py`
(arm 2) scores the heavy band at 0.076 % but the light band (A 5–16) at 29.6 %,
where the no-recoil baseline gave 8.4 %. Target 5 asks for one model that does
not trade the light band for the heavy band.

## Literature first

- Hafstad and Teller, Phys. Rev. 54, 681 (1938): alpha-cluster bond counting;
  light-nucleus binding is carried by the count of alpha cells and inter-alpha bonds.
- Lu, Li, Elhatisari, Lee, Epelbaum, Meißner, PLB 797, 134863 (2019),
  arXiv:1812.10928: one SU(4) interaction with four parameters reproduces 3H to
  48Ca, with 16O off by 4 %. Nearest published "one model, light and heavy";
  its locality term is what carries the light end.
- Elhatisari et al., PRL 117, 132501 (2016), arXiv:1602.04539: alpha-alpha
  binding is sensitive to the locality of the interaction.
- Bender, Rutz, Reinhard, Maruhn, EPJA 7, 467 (2000): the centre-of-mass
  correction; `(3/4)ħω` is the harmonic-oscillator estimate and is known to be
  wrong in size at small A, where the projected correction differs.

The CM-correction paper is the one that bears directly on the diagnosis below.

## Diagnosis

The light-band collapse is the CM recoil term `-(3/4)ħω₀(A)`,
`ħω₀ = 43.23·A^{-1/3}` MeV: −19.0 MeV at A = 5, −12.9 MeV at A = 16, about
−5 MeV at A ≈ 200. The same term carries the heavy gain. The exact small-A
table (A ≤ 4) skips it, so the producer applies two different rules across A.

## Arms and results

Medians of |relative error| per band. Comparison boundary: AME2020; nothing
measured enters the arms.

| arm | rule | A 5–16 | A 17–56 | A 57–150 | A 151–270 | all | Q_β | Q_α |
|---|---|---|---|---|---|---|---|---|
| L0 | arm 2 reproduction | 29.55 | 2.342 | 0.121 | 0.0762 | 0.115 | 19.6 | 15.2 |
| L1 | no recoil | 8.29 | 1.011 | 0.645 | 0.390 | 0.508 | 19.6 | 15.3 |
| L2 | recoil at every A | 31.12 | 2.342 | 0.121 | 0.0762 | 0.115 | 19.6 | 428.5 |
| L3 | three-term projection over all closures, no recoil | **6.02** | 0.787 | 0.445 | 0.209 | 0.361 | 18.6 | 15.1 |
| L4 | L3 + recoil | 19.26 | 3.030 | 1.220 | 0.301 | 0.948 | 18.6 | 15.5 |
| L5 | two-term projection over all closures, no recoil | 10.68 | 6.659 | 1.222 | 1.343 | 1.488 | 20.3 | 39.5 |
| X6 | four-term projection, all closures (exploratory) | 4.77 | 0.764 | 0.107 | 0.209 | 0.181 | 19.0 | 14.3 |
| X7 | three-term projection, A ≥ 68 closures (exploratory) | 61.3 | 10.53 | 0.496 | 0.428 | 0.519 | 20.7 | 14.5 |

X6 and X7 were added after the preregistered run, as robustness checks on L3.
They are not preregistered and carry no prediction.

## Preregistered predictions

| id | prediction | outcome |
|---|---|---|
| P0 | L0 reproduces arm 2 | holds |
| P1 | L1 light ≤ 10 %, heavy ≥ 0.20 % | holds |
| P2 | L2 light > 50 % | **fails** (31.1 %): the median is set by A 5–16, and 4He's collapse moves only Q_α |
| P3 | L3 light at least 1 pt below L1, heavy within ±0.05 pt | **fails**: light improves 2.3 pt but heavy improves 0.18 pt, outside the band |
| P4 | some arm: light ≤ 10, heavy ≤ 0.12, all ≤ 0.20 | **fails**: no arm |
| P5 | no arm brings Q_β below 13 % | holds |

## What this shows

1. The trade is one term. The recoil `-(3/4)ħω₀` buys heavy accuracy and costs
   light accuracy, and it is not applied at A ≤ 4. Applying it everywhere (L2)
   keeps the light band bad and wrecks 4He (Q_α 428 %).
2. Projecting the smooth channel counts with three terms over all closures,
   A ≥ 4, instead of over A ≥ 68 (L3) improves light and heavy together
   against the no-recoil rule. It is the best single rule among the
   preregistered arms, but its heavy band (0.21 %) is still worse than arm 2.
3. No preregistered arm meets the target. Target 5 stays open.
4. Red team. L3's gain may come from letting the projection see the light
   closures it is then scored on: the projection is not fitted to AME, but it
   is fitted to the exact ball counts at the same A. X7 (same order, heavy
   closures only) is much worse at light A, which says the gain is in the
   closure set, not the order. X6's lower all-band median (0.18 %) is
   exploratory, unregistered, and a fourth term in a polynomial in A^{-1/3}
   is the kind of extra freedom the anti-fit rule warns against; do not read
   it as a result until it is preregistered and has a derived reason.
5. What a derived fix would look like: a recoil term that follows from the
   bond model itself and is used at every A including A ≤ 4 (the projected
   CM correction of Bender et al. rather than `(3/4)ħω`), or an explicit alpha
   (quartet) cell term in place of the smooth projection at light A, as the
   accuracy-map thread proposes. Neither is derived here.

Scope (a): these are scope-limited negatives about these arms. No ingredient is
excluded. Nothing is wired; ACCURACY.md and the scorecard are unchanged.

## Constraints from PR 21588 (merged the same day)

`docs/audits/2026-12-29-term-completeness-by-sector.md` says a many-body term
sits at one (sector, connected cluster) once, given additivity over sectors and
over separated bodies. A smooth projection in powers of A^{-1/3} (L3, X6) is not
written in that form, so before any arm here could become a Conditional row its
terms would need to be read as cluster terms (volume, surface, curvature of the
FCC ball). The same PR says the bond is isospin-symmetric only at q = 1, which
bears on the symmetry term `kin`, not on the recoil diagnosis above.
