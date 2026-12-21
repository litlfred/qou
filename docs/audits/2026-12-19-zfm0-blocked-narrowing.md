# zfm0: what blocks each blocked benchmark, narrowed

Date 2026-12-19. Milestone qou-zfm0. Starting point:
`computations/benchmarks/PREREGISTRATION_blocked_zfm0.md` (ten beans not run).
For each bean this note says what was checked, what the blocker is now, and
which part ran. Literature is listed per bean, before any derivation.

## Ran today

| Bean | What ran | Result | Files |
|---|---|---|---|
| qou-zf2b | Ground 2S+1, Z = 1..36, Madelung (input) + Hund 1 (Conditional) | 35/36 multiplicities, 34/36 configurations; miss Cr | `RESULT_ground_multiplicity_zf2b.md` |
| qou-zf4b | Table 3.3b B3 branching formula on 12 held-out C6/C7 isomers | sign 12/12, bar 2.0 kJ/mol 6/12, most-stable 1/2 | `RESULT_alkane_isomers_zf4b.md` |
| qou-zf1h | Re-run with a cited UV source (OpenStax McMurry 2023, sec. 14.8-14.9) | sign 3/3, magnitude 0/3 (unchanged) | `RESULT_hueckel_zf1h.md` |

Both new runs were preregistered in their own commit before the targets were
read (`PREREGISTRATION_ground_multiplicity_zf2b.md`,
`PREREGISTRATION_alkane_isomers_zf4b.md`). No bar was moved.

## Per bean

### qou-zf1b (H fine structure, Balmer line strengths)

- Literature: Sommerfeld (1916) and Dirac (1928) give the n = 2 splitting
  `alpha^2 R / 16` at leading order; Gordon (1929) and Bethe-Salpeter
  (1957, sec. 63) give closed-form Coulomb dipole matrix elements for O2.
- Corpus: "Sommerfeld" appears in 3 files, none with a level formula;
  "Dirac fine structure" 0; "Einstein A" or dipole matrix elements 0.
- Narrowed blocker: O1 needs a split of the self-square Casimir by
  `j = l +- 1/2`; nothing in `prop:rydberg-scale-balance` separates j. A
  route that copied the Dirac formula and fed it the QOU alpha would test
  only alpha, which the alpha_em row already scores, so it was not run. O2
  needs the Fock S^3 reading to supply dipole elements (Gegenbauer
  functions); that is a derivation task, not a run.

### qou-zf1d (O2 singlet ratio and triplet ground state)

- Literature: Herzberg (1950) and Slater (1963): in the single pi*^2
  configuration the three terms are X 3Sigma_g-, a 1Delta_g, b 1Sigma_g+,
  with T(b) = 2 T(a) from one exchange integral.
- Corpus: no O2 construction; "singlet O2" 0 hits.
- Narrowed blocker: the sign bit (triplet ground) is exactly Hund's first
  rule on two electrons in two degenerate pi* orbitals, the same
  `conj:shell-filling-pairing-gap` that zf2b used. It would pass, but the
  answer is common knowledge, so a preregistration cannot be blind and it
  was not run as a test. The ratio needs a two-electron exchange integral
  in the pi* pair; a candidate is the split of the Hecke generator into its
  symmetric (q) and antisymmetric (-1/q) channels, not yet worked out.

### qou-zf1e (H2O overtone 3nu1+nu3)

- Literature: Braun and Smirnov, J. Chem. Educ. 70, 612 (1993) (why water
  is blue); band origins in Tennyson et al., IUPAC critical evaluation of
  water vapour transitions, JQSRT 117, 29 (2013). This is a non-HITRAN
  citable source for the target, so zf1e no longer depends on zf3a.
  Values not yet read.
- Narrowed blocker: the preregistered "sign first" test is decided by the
  form of any Morse route (x_e > 0 for every range a > 0), so running it
  adds no information. The magnitude needs a derived Morse range for O-H.
  The current rule in qou-zf3f (a = min(g_A, g_B)/a0) misses first-row
  p-block bonds by -40 to -49 %, so O-H is outside its working scope.
  Blocker is qou-zf3f, first-row range.

### qou-zf1f (C2 Swan band heads)

- Literature: Huber and Herzberg (1979) constants for d 3Pi_g and a 3Pi_u.
- Corpus: "Swan" or "C2" 0 hits as a construction.
- Narrowed blocker: two excited states of C2 and a ladder for each; the
  ladder blocker is the same first-row Morse range (qou-zf3f).

### qou-zf3a (HITRAN)

Unchanged: owner registration only. zf1e now has a non-HITRAN source.

### qou-zf4b (organic enthalpies)

Narrowed and partly run (above). The B3 formula works for one branch point
and overbinds crowded isomers; the gauche floor counts edges one at a time
and misses 1,3 crowding across two branch points. Rings and the wider
CCCBDB set are still to run.

### qou-zf5a (polarizability ratios), qou-zf5b, qou-zf6a

- Literature: London (1937) for C6 from polarizabilities and ionisation
  energies; Dalgarno and Lewis (1955) for the exact hydrogen polarizability
  alpha(H) = 9/2 a0^3 from the Coulomb ladder.
- Corpus: "polarizab" 9 hits, all nuclear; dispersion, London, van der
  Waals 0.
- Narrowed blocker: no polarizability derivation at all. The nearest
  reachable target is alpha(H) = 9/2 a0^3, which follows by second-order
  perturbation from the same Coulomb route as zf2a. That is a derivation
  task and does not yet reach alkanes. zf5b waits on zf5a; zf6a on qou-zfe5.

### qou-zf1h (polyene UV)

A second route already exists in the corpus and was not in the zf1h
preregistration: Table 3.3b track B5 predicts lambda_max 223.1, 273.1,
317.1 nm for butadiene to octatetraene (Conditional on the toolbox
conjecture). It covers three of the four zf1h molecules (not
beta-carotene). Adding it needs a new preregistration; noted, not run.

## zf2a Z scaling

Derived from charge additivity and linearity of the Coulomb Green function:
`docs/audits/2026-12-19-zf2a-z-scaling-from-charge-additivity.md`.
