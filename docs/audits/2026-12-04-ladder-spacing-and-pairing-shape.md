# Ladder spacing from the corpus oscillator shells, and the pairing-gap shape (beans `qou-o16c`, `qou-r6r0`)

Follow-up to `2026-12-04-pauli-ladder-asymmetry-and-odd-even.md` (PR #11262), on the user's
"Pursue leads". Probes in `computations/probes/oscillator_ladder/`; preregistration
`PREREGISTRATION.md` committed before each comparison ran (Q1–Q4 in 4a45e4704; Q5 added in
e533646f3 after Q1–Q4 and before Q5 ran). Nothing is wired; production numbers are unchanged.

## Question

The Pauli-ladder result needs a level spacing d. PR #11262 took it from a Fermi gas (a continuum
Reading). Can the corpus's own discrete spectrum supply it? And can anything in the corpus fix the
pairing gap that the ladder leaves out?

## Literature and corpus (first)

* Corpus spectrum: braid-derived oscillator shells with capacity (N+1)(N+2) per species
  (`ClosedShellOscillatorIdentity.lean`, `derived_nuclear_magic_eq_canonical`). That file names the
  size law ħω ∝ A^{−1/3} as a modelling choice; here ħω comes from the corpus radius law instead.
* Satuła–Dobaczewski–Nazarewicz, PRL 81 (1998) 3599: without pairing Δ3 measures the gap in the
  single-particle spectrum. Racah, Phys. Rev. 63 (1943) 367: seniority; single-j pairing
  E = −(G/4)(n−v)(2Ω−n−v+2), so the gap is GΩ/2. Bohr–Mottelson–Pines, Phys. Rev. 110 (1958) 936:
  the nuclear pairing gap. Neergård, arXiv:nucl-th/0304060: kinetic symmetry energy ≈ ηT²/2.
* Corpus pairing: bean `qou-nvoq` (pairing sign = Δ_λ chirality sign; magnitude open);
  `pairing-delta-overdetermination` (pairing is not the sole quantitative b₃ mechanism);
  `delta2phi-semf-pairing` (refuted on magnitude). No corpus object fixes a pairing strength G
  (grep of `docs/audits`, `computations/probes`, beans for pairing strength/seniority: none).

## ħω from the radius law (no new input)

Match the rms radius of the filled shells to a uniform ball of radius λ̄_π A^{1/3}:
ħω = m_π²·S/(m_N·(3/5)·A^{5/3}), S = Σ_i (N_i + 3/2). ħc cancels; inputs m_π (CAL-3) and the model
m_N. ħω = 12.26, 8.87, 6.58, 5.08 MeV at A = 16, 40, 100, 208 (textbook ≈ 41 A^{−1/3}: 16.3,
12.0, 8.8, 6.9; the corpus radius is larger, so ħω is smaller).

## Results against the preregistration

| | prediction | measured | verdict |
|---|---|---|---|
| Q1 | A·d_HO within 25 % of the Fermi-gas A·d = 64.20 MeV for A ≥ 40 | 59.1, 56.0, 53.0, 52.1 (A = 40, 100, 208, 300): ratio 0.92, 0.87, 0.83, 0.81 | held; the oscillator spectrum gives the same 1/A spacing, about 17 % smaller at large A |
| Q2 | the shell filling removes 60–140 % of the missing 8.30 MeV curvature | 65.5 % overall (8.30 → 2.86); by band 53 %, 48 %, 73 %, 67 % | held, at the low end; worse than the smooth ladder (97 %) |
| Q3 | mean-field odd-even not reproduced; A·(Δ3_even − Δ3_odd) within ±5 MeV of 0 | −24.5 (N), −21.9 (Z) against measured +31.6, +35.5 | conclusion held (no mean-field odd-even); the ±5 window missed, because ħω(A) varies along a chain and leaves a smooth second difference of the wrong sign |
| Q4 | reported only | Q_β⁻ median 176 % → 114 % (smooth ladder: 68 %) | — |
| Q5 | pairing-gap slope d ln Δ3 / d ln A in [−0.40, −0.25] (seniority + oscillator + contact, Δ ∝ A^{−1/3}) | residual −0.220 (1524 points), AME −0.220 | **missed**, narrowly; the SEMF shape −0.5 is excluded much more strongly |

## What this settles

1. **The spacing's 1/A scaling now has a discrete corpus route.** The oscillator shells with the
   radius-law ħω give A·d within 8–19 % of the Fermi-gas value. Both rest on the same radius law,
   which the corpus has not derived. The spacing is still a **Reading**, now with two routes that
   agree on scale.
2. **Degenerate shells cannot carry the even-centre step d/2.** The step measured in #11262 needs
   the levels inside a shell to be split. That is the open shell term (`qou-jn4w`; the spin-orbit
   route is negative, PR 11272). The smooth ladder in #11262 works because it assumes the splitting
   averages to an even spacing.
3. **Pairing gap: not derived. The strength G is open (scope-(a) negative for this route).**
   Seniority gives the form Δ = GΩ/2, and the corpus shells give Ω. A contact-force G ∝ 1/A
   predicts Δ ∝ A^{−1/3}. The data's slope is −0.22, outside the preregistered window but much
   closer to it than to the SEMF −0.5. The residual and AME slopes agree to 10⁻³, a direct check
   that production carries no odd-even term.

## Next steps (not done here)

* A derived splitting inside the oscillator shells would give the even-centre step and the shell
  term together (coordinate with the shell thread, `qou-jn4w`).
* For G: a derived contact strength. The natural corpus candidate is the like-nucleon bond, which
  #11229 already flags as over-binding. Taking G from it because the gap lands would be a fit, so it
  is not tried here.
