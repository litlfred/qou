# Particles, nuclei and atoms: Lean and API coverage audit (2026-12-07)

Owner ask (thread "Define particles and nuclides in Lean and APIs"): every
particle and matter definition in the paper should have a Lean definition, and
should be reachable from the Rust and Python APIs.

Method: every `def:` block in `folio/quantum-observable-universe` whose subject
is a particle, nucleus, atom or molecule (45 blocks); its `lean.ref` resolved
with `scripts/lean-ref-check.py`; its Lean source scanned for decimal
literals, `MeV`, `CODATA`, `AME` and `sorry`; the crates under `crates/` and
`tools/qou-substrate` searched for an item tagged `defined-in: def:<label>`.

## Summary

| Question | Answer |
|---|---|
| Blocks audited | 45 |
| Lean ref resolves | 43 (2 name-only: `categorical-proton`, `categorical-neutron`) |
| Block's sibling `.lean` carries measured numbers | 8 (proton, neutron, borromean-baryon, borromean-quark, categorical-meson, hopf-diquark, and one-line comments in up/down quark, neutrino, positron, hadron) |
| Sibling `.lean` with `sorry` | 1 (`borromean-quark`) |
| Blocks with `validation` other than `not_checked` | 0 |
| Blocks reachable from the Rust API | 0 |
| Blocks reachable from the Python API | 0 |
| Paper terms with Lean but no defining block | `Nucleus` (Z, N), the nuclide: used by deuteron/triton/helion/alpha but never defined in prose; `protonContent`/`neutronContent` |

The Lean side is mostly there. The API side has measured data only:
`qou-constants::Nuclide` (AME2020 rows) and `qou_substrate.codata` (CODATA
masses). No API item exposes a paper definition (braid word, strand weight,
charge, (Z, N)).

## Table

Legend: **ok** resolves and has no measured numbers; **name-only** the ref's
namespace is wrong; **emp** the target file has measured numbers; **sorry** an
open proof in the target file.

| Block | Lean ref | Lean | Rust API | Python API |
|---|---|---|---|---|
| def:electron-knot | QOU.Archimedean.Electron | ok | none | none |
| def:positron-knot | QOU.Archimedean.Positron | ok (comment emp) | none | none |
| def:muon | QOU.StandardModel.Particles.muonWord | ok | none | none |
| def:tau-lepton | QOU.StandardModel.Particles.tauWord | ok | none | none |
| def:lepton | QOU.StandardModel.Particles.Lepton | ok | none | none |
| def:neutrino-knot | QOU.Archimedean.Neutrino | ok (comment emp) | none | none |
| def:antineutrino-knot | QOU.Archimedean.Antineutrino | ok | none | none |
| def:antiparticle | QOU.StandardModel.Particles.antiparticleCP | ok | none | none |
| def:quark | QOU.StandardModel.Particles.Quark | ok | none | none |
| def:up-quark | QOU.Archimedean.UpQuark | ok (comment emp) | none | none |
| def:down-quark | QOU.Archimedean.DownQuark | ok (comment emp) | none | none |
| def:strange-quark | QOU.StandardModel.Particles.strangeQuark | ok | none | none |
| def:borromean-quark | QOU.ParticleInteractions.BorromeanQuark | emp, sorry | none | none |
| def:photon | QOU.Photon.photon | ok | none | none |
| def:gluon | QOU.StandardModel.Particles.IsGluon | ok | none | none |
| def:w-boson | QOU.StandardModel.Particles.wBosonWord | ok | none | none |
| def:z-boson | QOU.StandardModel.Particles.zBosonWord | ok | none | none |
| def:higgs-boson | QOU.StandardModel.Particles.higgsBosonWord | ok | none | none |
| def:hadron | QOU.Hadron | ok (comment emp) | none | none |
| def:borromean-baryon | QOU.Archimedean.BorromeanBaryon | emp | none | none |
| def:categorical-proton | QOU.LiftingDescent.Torsion.CategoricalProton | **name-only, emp** (q₀ = 1.10998, Vol = 7.3277…, 938.272 MeV in the target file) | none | none |
| def:categorical-neutron | QOU.LiftingDescent.Torsion.CategoricalNeutron | **name-only, emp** | none | none |
| def:nucleon-hecke-element | NucleonHeckeElement | ok | none | none |
| def:categorical-meson | QOU.Torsion.CategoricalMeson | emp | none | none |
| def:pion | QOU.StandardModel.Particles.pionPlus | ok | none | none |
| def:kaon | QOU.StandardModel.Particles.kaonPlus | ok | none | none |
| def:hopf-diquark | QOU.Archimedean.HopfDiquark | emp | none | none |
| def:deuteron | QOU.StandardModel.Particles.deuteron | ok | none | none |
| def:triton | QOU.StandardModel.Particles.triton | ok | none | none |
| def:helion | QOU.StandardModel.Particles.helion | ok | none | none |
| def:alpha-particle | QOU.StandardModel.Particles.alphaParticle | ok | none | none |
| (no block) nuclide (Z, N) | QOU.StandardModel.Particles.Nucleus | ok, **no defining block** | `qou-constants::Nuclide` (AME data only) | none |
| def:stable-nucleus | QOU.Torsion.StableNucleus | ok | none | none |
| def:isotope-knot | QOU.BraidsAndKnots.IsotopeKnot | ok | none | none |
| def:atom-knot | QOU.BraidKnot.AtomKnot | ok | none | none |
| def:atomic-braid | NeutralAtom | ok | none | none |
| def:derived-atom | QOU.Confinement.DerivedAtom | ok | none | none |
| def:stable-atom | QOU.BraidKnot.StableAtom | ok | none | none |
| def:unstable-atom | QOU.BraidKnot.UnstableAtom | ok | none | none |
| def:molecular-braid | QOU.Molecular.MolecularBraid | ok | none | none |
| def:h2-molecular-braid | QOU.Molecular.H2Braid | ok | none | none |
| def:h2o-molecular-braid | QOU.Molecular.waterParts | ok | none | none |
| def:co-molecular-braid | QOU.Molecular.COBraid | ok | none | none |
| def:co2-molecular-braid | QOU.Molecular.CO2Braid | ok | none | none |
| def:ch4-molecular-braid | QOU.Molecular.CH4Braid | ok | none | none |
| def:benzene-molecular-braid | QOU.Molecular.BenzeneBraid | ok | none | none |

## Gaps, smallest first

1. **API catalogue (tooling, no math).** One Rust module and one Python module
   that list every block above with its label, Lean ref, and the structural
   data the Lean already fixes (braid word, strand count, strand weight,
   charge, (Z, N)). Each item tagged `defined-in:` and `lean-ref:` so
   `scripts/lean-ref-check.py` checks it. Measured masses only as a separate,
   labelled comparison field read from `qou-constants` / `qou_substrate.codata`,
   never mixed with the structural data.
2. **Proton and neutron Lean refs (math).** Repoint `def:categorical-proton` /
   `def:categorical-neutron` at the ring-generic `protonContent` /
   `neutronContent` (`QOU.StandardModel.Particles`), and move the measured
   numbers out of the target file (to an `Archimedean` comparison file, or
   fsh-guts).
3. **Nuclide definition (math).** A `def:nuclide` block for `Nucleus` (Z, N),
   with A = Z + N, weight Z − N (`Nucleus.weight_eq`), isotopes (same Z),
   isobars (same A), isotones (same N) as Lean defs with decidable equality.
   Deuteron, triton, helion and alpha then `uses` it.
4. **Measured numbers in other targets (math).** borromean-baryon,
   borromean-quark, categorical-meson, hopf-diquark: same treatment as 2.

## Correction after reading each file (same day)

The first scan counted decimal literals, so it over-counted. Reading each file:

| File | What the decimals are | Measured? | Action |
|---|---|---|---|
| `categorical-proton.lean` | q₀ = 1.10998, 938.272 MeV | yes | retired to fsh-guts; block points at `protonContent` |
| `categorical-neutron.lean` | q₀ = 1.10998, 939.565 MeV, 1.293 MeV | yes | retired to fsh-guts; block points at `neutronContent` |
| `hopf-diquark.lean` | two theorems at q = 1.1097 (the numerical q₀) | yes | the two theorems removed (whole-file copy in fsh-guts) |
| `borromean-baryon.lean`, `borromean-quark.lean` | 7.32772, a truncated Vol(Borromean) | no: a mathematical constant, not a measurement | unchanged (an exactness issue, not an empirical one) |
| `categorical-meson.lean` | a DOI | no | unchanged |
| up/down quark, neutrino, positron, hadron | comments or DOIs | no | unchanged |

So three Lean targets carried measured values, not six. None is left in a Lean target of a particle block.

## Done on this branch

- `def:nuclide` (Lean `Nucleus`): isotope, isobar and isotone as decidable relations; any two force equality (`Nucleus.eq_of_isotope_of_isotone`, `eq_of_isotope_of_isobar`, `eq_of_isobar_of_isotone`); `triton_helion_isobar`, `deuteron_triton_isotope`. Deuteron, triton, helion and alpha now use it.
- Open: the antineutrino word σ₁⁻¹ (N8) has no Lean declaration.

## Measured binding energies through the API (owner card "Yes, where digits match")

- `computations/substrate/codata_constants.py`: `ame_binding_mev`, the seven `AME_B_*_MEV_VALIDATION` constants and the atomic masses now read the exact AME2020 digit strings through `qou_substrate.particles.Nuclide.ame2020`. All 3558 rows equal the vendored table digit for digit (`binding_energy_per_A_keV`, `mass_excess_keV`, `atomic_mass_micro_u`); every value is unchanged at 60 digits.
- `computations/named_inputs.py`: 101 of the 114 `AME2020_B*_MEV` inputs are served from the API (equal digit strings; float and mpf values unchanged).
- Not matching (typed with a float64 tail; they keep their own value until the owner rules):

| Named input | Here | API (per-A × A) |
|---|---|---|
| `AME2020_B_B11_MEV` | `76.20505529999999` | `76.2050553` |
| `AME2020_B_B9_MEV` | `56.31364169999999` | `56.3136417` |
| `AME2020_B_Be10_MEV` | `64.976306000000004` | `64.976306` |
| `AME2020_B_C9_MEV` | `39.036809700000005` | `39.0368097` |
| `AME2020_B_F19_MEV` | `147.80136479999998` | `147.8013648` |
| `AME2020_B_Fe56_MEV` | `492.25995279999997` | `492.2599528` |
| `AME2020_B_He6_MEV` | `29.271119400000003` | `29.2711194` |
| `AME2020_B_Li6_MEV` | `31.993987199999996` | `31.9939872` |
| `AME2020_B_Mg24_MEV` | `198.25704720000003` | `198.2570472` |
| `AME2020_B_N12_MEV` | `74.04131999999999` | `74.04132` |
| `AME2020_B_N15_MEV` | `115.49190449999999` | `115.4919045` |
| `AME2020_B_Ne20_MEV` | `160.64482400000002` | `160.644824` |
| `AME2020_B_Si28_MEV` | `236.53684600000002` | `236.536846` |
