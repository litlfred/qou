# Preregistration: bound the EM and radiative corrections to free-neutron β decay

Date: 2026-12-29. Accuracy map target 4 (`/mnt/project-files/accuracy-map-2026-12-29/accuracy-map.md`).
Probe: `beta_em_radiative_bound_probe.py` (this directory). Written before the probe first runs.

## Question

Which EM and radiative corrections feed free-neutron Q_β, τ_n and |V_ud|, which of them the corpus
derives, makes Conditional or imports, and how far each can move the scored rows?

## Fixed inputs (no tuning)

- Model side: the recorded values in `computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json`
  (g_A on the 5/3 and shared-G arms, model Δ_R^V = 0.0231377, elastic Born δ_RC^λ, the τ_n rows).
- Literature side (comparison only, never fed into a model value): Δ_R^V from Marciano–Sirlin 2006
  (0.02361(38)), Seng et al. 2018 (0.02467(22)) and Ma et al. 2024 lattice (0.02439(19)); the
  axial radiative band δ_RC^λ ∈ [1.4, 2.6] % as recorded in the corpus from Cirigliano et al. 2022;
  Cottingham/lattice EM part of m_n − m_p over the band −0.58 to −1.30 MeV; hydrogen binding 13.6057 eV.

## Expected outcome (stated in advance)

1. Q_β is a mass difference, so no radiative (photon-loop) correction enters it. The EM content of
   Q_β is the EM self-energy part of m_n − m_p, which no derived corpus row supplies; the 13.6 eV
   atomic convention is about 17 ppm of Q_β, about 36 σ at the CODATA precision.
2. The spread of literature Δ_R^V moves τ_n by at most about 0.15 %.
3. The pion-induced axial radiative piece that the corpus does not carry (the band less the elastic
   Born +0.30 %) moves τ_n by about −1.8 % to −3.8 %, larger than every other unlisted term, so the
   scored inner-box τ_n rows have no ±1 % bound today.

## What refutes it

- (3) is refuted if the missing axial piece moves τ_n by less than 1 % in magnitude on both arms.
- (2) is refuted if the Δ_R^V spread moves τ_n by more than 0.3 %.
- (1) is refuted if any corpus Lean statement or derived row puts a photon-loop term on Q_β.

## Literature

Sirlin 1967 (outer function), Sirlin 1978 (current algebra), Wilkinson 1982 (phase space),
Marciano–Sirlin 2006, Czarnecki–Marciano–Sirlin 2018, Seng et al. 2018, Hardy–Towner 2020,
Hayen 2021, Cirigliano et al. 2022, Ma et al. 2024, Walker-Loud–Carlson–Miller 2012,
Borsanyi et al. 2015 (BMW). Keys in `folio/references/`.
