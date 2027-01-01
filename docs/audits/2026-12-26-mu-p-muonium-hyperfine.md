# Could the muonium hyperfine theory hide the muon gap? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 12:06Z: *"Work hyperfine?"* Follows [the volume audit](2026-12-26-mu-p-volume-q-dependence.md).
[Preregistration](../../computations/probes/mu_p_muonium_hyperfine/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_muonium_hyperfine/probe.py),
[output](../../computations/probes/mu_p_muonium_hyperfine/probe.out.txt). This checks a measured value. Nothing here is an input of the model, and no pin moves.

## Result

**Very unlikely.** I rebuilt the published theory from its formulas, and it reproduces the published mass ratio: 206.7682834, against 206.7682827(46) in CODATA 2022.
With the model's ratio, 206.7683264, the theory falls 916 Hz short of the measured splitting. That is 9σ, with 53 Hz for the measurement and 85 Hz for the theory.

1. **No term can supply 916 Hz within five times its error.** The terms known least well, two constants quoted as 40(10) and −40(10), would each have to move by 344. The two-loop constant 10(2.5) would have to move by 716.
2. **No input can supply it.** The fine-structure constant would have to be off by 640 times its error, the muon anomaly by about 500 times, and the measured splitting by 17 times.
3. **The newest corrections go the wrong way.** Two calculations published in 2026 lower the theory, by 8 Hz and by about 5 Hz, and so widen the shortfall slightly.
4. **The most suspect class of term was recalculated in 2026 and stands.** For hydrogen, the recoil term of order `(Zα)² m/M` was found to be wrong. For a point particle with g = 2, which covers the muon to this accuracy, the new result agrees with the old one.

## The contributions

| contribution | Hz | change needed to supply 916 Hz alone |
|---|---|---|
| Fermi energy | 4 453 838 064 | set by the inputs |
| muon anomaly | 5 192 822 | 0.018 % |
| Dirac | 356 201 | 0.26 % |
| radiative, one loop | 4 717 127 | 0.019 % |
| radiative, two and three loops | −7 448 | 12 % |
| recoil, `Zα` | −800 304 | 0.11 % |
| recoil, `(Zα)²` | 9 047 | 10 % |
| recoil, `(Zα)³` | −181 | 5 times its size |
| radiative recoil, `α²` | −3 861 | 24 % |
| radiative recoil, `α³` | 209 (240 for the main part, −31 for the three-loop part) | 4 times its size |
| weak | −65 | 14 times its size |
| hadronic | 238 | 4 times its size |

The large terms are known exactly or to many digits. The uncertain ones are small, so an error of 916 Hz would have to be a mistake in a term that several groups have checked, and not a missing higher order.

## What rests on this theory and what does not

| route to m_μ/m_e | model minus measured | depends on hyperfine theory |
|---|---|---|
| muonium hyperfine splitting | +219 ppb, 11σ with the published 4e-6 error | yes |
| magnetic moments of muon and proton, same experiment | +239 ppb, 2.1σ | no |
| muonium 1S–2S | −259 ppb, 0.3σ | no |

These three rows are from the sibling thread's audit (#19748). The moment ratio comes from the difference of the two measured frequencies, and the splitting from their sum, with correlation 0.195. So it is a separate test, from the same apparatus.
The zero-field measurement at J-PARC, 4 463 301.61(71) kHz, lies between and decides nothing: it is 0.3σ from the model's splitting and 1.6σ from the 1999 value.

**What would decide it.** MuSEUM at J-PARC aims at 13 ppb statistical error on the moment ratio. A shift of 211 ppb would then show at more than 10σ without any hyperfine theory. The high-field run was postponed from 2024, and I found no published high-field result.

## An error of mine, caught by the check

My first version gave 206.7688089 and failed the preregistered criterion, off by 5e-4. I had read two exponents in CODATA's eq. (169) as factors of 2, from text extracted from the PDF. The page image shows `ln(Zα)⁻²` with coefficient 1, and the 2026 paper gives the same expression.
The published formula has been used since. The agreement above comes from that correction and not from any adjustment.

## Notes for the repository

- The [2026-12-24 wave-19 audit](2026-12-24-wave19-muonium-positronium-hfs-and-hydrogen-1s2s.md) lists 4 463 301.848 kHz for the model's own mass ratio. This rebuild gives 4 463 301.849 kHz, so the two agree.
- Its headline agreement at +0.02σ uses the measured mass ratio. That ratio was itself obtained from this splitting, so the agreement is circular and is not a test of the model.
- Eides (2026) notes that CODATA's "recommended" splitting is in effect the measured one. That concerns the splitting. The mass ratio and its error are not affected by the wording.

## Literature

- Mohr, Newell, Taylor and Tiesinga, CODATA 2022, Rev. Mod. Phys. 97, 025002 (2025), arXiv:2409.03787, eqs. 160 to 188.
- Liu et al., Phys. Rev. Lett. 82, 711 (1999): the measurement.
- Eides, Phys. Lett. B 795, 113 (2019), arXiv:1812.10881; and arXiv:2510.07281 (2026).
- Hevler, Maroń and Pachucki, *Relativistic nuclear recoil effects in hyperfine splitting of hydrogenic systems*, arXiv:2602.15616 (2026): eqs. 88 to 90.
- Adkins, Kovats-Bernat, Mitchell and Turan, arXiv:2611.25154 (2026): −7.98(1) Hz.
- Martynenko, Martynenko and Seredina, arXiv:2603.04026 (2026): weak contribution −70.12 Hz, against −65 Hz in CODATA.
- Strasser et al. (MuSEUM), Eur. Phys. J. D 79, 20 (2025), arXiv:2501.02736: plans, error budget and the zero-field value.

## What this leaves

The measured ratio is unlikely to be the cause, so the gap should be treated as real. The open possibility is a mechanism that acts on the muon and leaves the proton alone, outside the classes tested so far.
