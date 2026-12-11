# β⁻ parent → daughter binding step: where the miss sits (2026-12-05)

Diagnostic only: nothing fitted or wired, and AME2020 is used only as the comparison target. Probe:
`computations/probes/beta_isospin_step/beta_isospin_step_probe.py`, result `beta_isospin_step_result.json`.
Owner card 2026-12-05 (Carl's "go", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMETU2RSFnGbQVaS21QKLmZN): Pauli-ladder row becomes the headline composite β⁻ row; derive pairing next.

"Need" = what AME2020 says the strong step must be if the corpus Coulomb step is right:
need = [B_AME(d) − B_AME(p)] + [C(d) − C(p)].

## Strong step by term (mean MeV over 1009 measured β⁻ transitions)

| A band | need | model total | pn-edge | mixed faces | 2p2n tets | hinges |
|---|---:|---:|---:|---:|---:|---:|
| 2–16 | 16.00 | 4.74 | 0.61 | 3.13 | 0.92 | 0.08 |
| 17–56 | 14.16 | 6.30 | 0.58 | 3.58 | 1.83 | 0.32 |
| 57–150 | 15.48 | 7.87 | 0.69 | 4.66 | 2.06 | 0.46 |
| 151–300 | 17.65 | 8.60 | 0.71 | 5.24 | 2.15 | 0.51 |
| all | 15.89 | 7.72 | 0.67 | 4.60 | 2.01 | 0.44 |

Weights at q₀: b_pair 2.2783 MeV, like/pn edge ratio 0.7881 (derived, w₂ vs w₀ projector weights),
face 2.7803, tet 3.3931, hinge 0.3604. The pn edge distinction gives only 0.67 MeV per swap.

## Adding the Pauli ladder (conj:pauli-ladder-fermi-spacing, already a Conditional row on main)

| A band | need | model | Pauli step | model + Pauli | left |
|---|---:|---:|---:|---:|---:|
| 2–16 | 16.00 | 4.74 | 8.23 | 12.98 | 3.03 |
| 17–56 | 14.16 | 6.30 | 6.09 | 12.39 | 1.77 |
| 57–150 | 15.48 | 7.87 | 6.16 | 14.02 | 1.45 |
| 151–300 | 17.65 | 8.60 | 6.88 | 15.48 | 2.18 |
| all | 15.89 | 7.72 | 6.41 | 14.14 | 1.76 |

The Pauli ladder closes 6.41 of the 8.17 MeV gap (78 %). Slope of the remainder against (N−Z−1)/A drops 50.5 → 20.1 MeV
(r 0.63 → 0.32).

## What is left is mostly pairing

| parent | n | need | model + Pauli | left |
|---|---:|---:|---:|---:|
| even-even | 188 | 14.26 | 13.90 | 0.35 |
| odd A | 501 | 15.78 | 14.25 | 1.53 |
| odd-odd | 320 | 17.04 | 14.09 | 2.95 |

Odd-odd minus even-even remainder: 4.24 MeV (A 17–56), 2.26 (57–150), 2.41 (151+). The ladder's own odd-even piece scales
as 1/A and is too small; the missing piece is a pairing gap, bean qou-r6r0 (see qou-nvoq). No scaling is chosen here.

Caveat: "need" trusts the corpus Coulomb step; the mirror check on main gives 0.934 of the mirror splits (A = 3–39), so the
need may be about 0.7 MeV larger at c = 1.

Companion: bond-class isospin audit in PR #11744 (qou-o16c): the bond-class step is a near-constant Wigner-like term; the quadratic asymmetry is mostly kinetic (Pauli ladder).

## Pairing: what the remainder asks for, and the one corpus candidate (bean `qou-r6r0`)

`pairing_remainder_probe.py` splits the remainder after production + Pauli ladder as base + P·s, with s = +1 for an odd-odd
parent, −1 for even-even and 0 for odd A. This is the step a per-species pair bonus P gives
(B ⊃ P·⌊Z/2⌋ + P·⌊N/2⌋). It is a measurement of what the target asks for, not a fit that enters anything.

| A band | base | P | odd-A mean | rms before → after |
|---|---:|---:|---:|---:|
| 2–16 | 3.05 | 0.23 | 3.28 | 4.77 → 3.69 |
| 17–56 | 1.60 | 2.12 | 1.58 | 4.45 → 3.79 |
| 57–150 | 1.31 | 1.16 | 1.22 | 3.30 → 2.85 |
| 151–300 | 1.95 | 1.22 | 1.92 | 4.01 → 3.26 |
| all | 1.59 | 1.31 | 1.53 | 3.78 → 3.21 |

The odd-A means match the base, so the parity structure is a clean pair bonus on top of the ladder's own mean-field
odd-even. Pairing removes only part of the scatter; the rest (rms ≈ 3 MeV) is shell structure (`qou-jn4w`).

**Corpus candidate.** The production like-bond weight uses the projector weight w₂ (j ≥ 2 even), and the pn bond uses w₀
(j ≥ 0 even). The difference is exactly the j = 0 channel of one bond: b_pair·(1 − w_like/pn) = 0.4828 MeV at q₀. A reading
"a time-reversed like pair re-opens the j = 0 channel on the bond it shares" gives P = 0.4828, which is 37 % of the bulk value
(1.16–1.22 for A > 56). Sharing all three strand-pair ports would give 1.448, but that multiplicity was named after the
target was seen, so it is not evidence and is not adopted. No corpus rule fixes the multiplicity yet. The scope-(a) result is
negative: the pairing strength is still open, with one derived per-bond quantum (0.4828 MeV) on record.

## Counting the j = 0 channels (owner card 2026-12-05, "Count j=0 channels in the web")

**Rule, fixed before scoring.** prop:ckm-web-port-cap-and-mode-sum item 1 says a nucleon's (3,3) web has 3 conjugate
strand-pair ports and each bond consumes one. A time-reversed (Kramers) like pair has one singlet per strand pair it
shares, so the j = 0 channels a pair opens equal the strand pairs it shares. In production that number is the cap of the
edge the pair sits on, because cap(d) = min(1, 3/d) spreads the 3 ports over all d neighbours.

**Count.** `j0_channel_count_probe.py`: the mean edge cap is 0.49, 0.39, 0.35 and 0.32 at A = 16, 40, 100 and 208 (max 0.6). The
pair gain is the 0.4828 MeV quantum times that share: 0.24, 0.19, 0.17 and 0.15 MeV, against P ≈ 1.2 MeV for A > 56.

**Could a pair concentrate its ports on each other?** The budget forbids it from paying off. Putting all 3 ports on the
partner gains at most 3 × 0.4828 = 1.45 MeV of j = 0, but it moves 3 port-units of bond weight (≈ 1.8–2.3 MeV each) off the
other neighbours, a loss of several MeV. So the most-bound arrangement keeps the share at one edge, and the bound is
P ≤ 0.4828 MeV (≤ 40 % of the need). In the bulk the share is ≈ 0.15 MeV (≈ 13 %).

**Result: negative for this route.** Under the corpus port premise the bond j = 0 channel supplies at most 40 % of the
pair bonus, and about 13 % in the bulk. Pairing at the observed size has to come from coherence across many levels
(seniority: Δ = GΩ/2, where Ω counts pair states), not from one bond. That is the next route, and it reuses this quantum as G's
per-bond unit only if a derivation says so.

## Seniority with the corpus shells (owner card 2026-12-05, "Seniority with corpus shells")

Preregistered in `SENIORITY_PREREGISTRATION.md` (committed before the run). Rule: P = GΩ, where Ω = (N_F+1)(N_F+2)/2 is the
open corpus oscillator shell and G_τ = 2 Σ_{ττ edges} j0·ce / n_τ² is the pair-state matrix element of the like-bond
j = 0 channel, for pairs spread over that species' production sites.

| A band | predicted P | needed P (remainder) | ratio |
|---|---:|---:|---:|
| 2–16 | 0.316 | 0.23 | 1.4 |
| 17–56 | 0.220 | 2.12 | 0.10 |
| 57–150 | 0.158 | 1.16 | 0.14 |
| 151–300 | 0.129 | 1.22 | 0.11 |

**Negative, as preregistered.** Coherence over the shell (Ω ≈ 10–30) does not beat the 1/n² dilution of a
nearest-neighbour contact, so seniority built on the bond j = 0 quantum gives only 10–14 % of the bulk pair bonus. Together with
the single-bond count above, this shows that the like-bond j = 0 channel at production weights cannot be the pairing force.
A pairing strength of the right size needs a like-pair interaction about 8–9× stronger than b_pair(1 − w_like/pn) in the
pair channel, or a pairing mechanism outside the bond weights. Neither is in the corpus, so qou-r6r0 stays open with these
two routes closed.

## A stronger like-pair channel: the T = 1 interface scalar

Preregistered in `T1_INTERFACE_PREREGISTRATION.md`, committed before the run. The test was not blind: the target size was
already known. The reading "one completed like pair forms one T = 1 two-nucleon interface" was named before U-1 was evaluated,
and the ±30 % pass window was fixed beforehand.

* Channel: μ₊ = (z + q⁻¹)/(q + q⁻¹), the isospin-triplet interface scalar of H₂(q) (prop:isospin-singlet-binds-more).
  It lies outside the bond weights. μ₊(q₀) = 0.752702.
* Scale: the ruled unit U-1 = m_e/f = 4.500412 MeV (owner ruling 2026-12-04). No other scale is tried.
* **P = −U-1·ln μ₊ = 1.2785 MeV.** Target for A > 56: 1.16–1.22 (+5 % to +10 %). Inside the window, so the test passes.
  For A 17–56 the target is 2.12 (−40 %), so the light band carries more odd-even than one interface.
* Other corpus scales, for the record only: 8G·m_e gives 1.064 and Λ_e gives 0.393. They are not candidates.

Effect on composite β⁻ (`score.py`, per_transition.json): the median goes 62.2 % → 59.0 % (production + Pauli → + pairing),
and the exothermic count goes 771 → 773. By band: A ≤ 56 33.8 → 36.2 %, 57–150 51.0 → 47.2 %, A > 150 190.8 → 172.9 %. The gain is small
because the smooth base (≈ 1.6 MeV) and the shell scatter (rms ≈ 3 MeV) still dominate small Q values.

Status: wired as a Conditional row (owner card 2026-12-05, "A: Yes, as a Conditional row"). Paper conjecture
`conj:t1-interface-pairing` (`folio/quantum-observable-universe/observations/t1-interface-pairing.md`); Lean class
`QOU.Nuclear.T1InterfacePairing.PairBonus`, no instance, with the β⁻ shifts +P / −P / 0 proved sorry-free (`qbeta_shift_*`).
The row is computed in mpmath by `computations/pauli_ladder_conditional.py` (key `conditional_pair`, median 42.94 %,
957/1009 exothermic on the FCC-density Pauli ladder; 59.04 % / 773 on the earlier radius-law ladder) and shown in ACCURACY.md §3.4b beside the Pauli-ladder headline (46.4 %), which stays the headline.
Production binding is unchanged; nothing is labelled Derived. The light band does not improve: A 17–56 median 38.8 % → 39.5 % on the radius-law ladder (FCC density: 24.7 % → 25.1 %)
in the producer's banding (A 17–56 needs about 2.12 MeV of pair bonus, so P is about 40 % short there); A 2–16 28.99 % → 25.55 %,
57–150 50.97 % → 47.23 %, A ≥ 151 190.8 % → 172.9 %. (The band figures above from `score.py` use different band edges.)

## Light band (A 17–56): what the literature says the shortfall is

The light band needs a pair bonus of about 2.12 MeV and the T = 1 interface supplies 1.28. Literature checked before any
new term was written down:

* Satuła, Dobaczewski, Nazarewicz, *Odd-even staggering of nuclear masses: pairing or shape effect?*, Phys. Rev. Lett. 81
  (1998) 3599, [nucl-th/9804060](https://arxiv.org/abs/nucl-th/9804060). In light nuclei the three-point odd-even filter at
  even centres carries a large single-particle (mean-field level-spacing) contribution, not only pairing.
* Bertsch, Bertulani, Nazarewicz, Schunck, Stoitsov, *Odd-even mass differences from self-consistent mean field theory*,
  Phys. Rev. C 79 (2009) 034306, [0812.0747](https://arxiv.org/abs/0812.0747). Same conclusion from self-consistent
  mean-field calculations.

Conclusion (a reading, scope (a)): the light-band excess of about 0.84 MeV is most likely uneven level spacing between shells,
which the Fermi-gas Pauli ladder (`conj:pauli-ladder-fermi-spacing`) smooths into d/2. It belongs with the shell term (bean
`qou-jn4w`), not with a stronger pair bonus. No A-dependent pair bonus is preregistered: its only motivation would be the
light-band target, which is selection against the data.

Both papers are open access on arXiv. They are not yet in `library/`: arxiv.org is blocked from this container (403 at the
proxy, 2026-12-05), so ingestion waits on network access.


Restore note (2026-12-05): the pairing row was overwritten when `647f9af6f` (Pauli density = FCC, rebuilt from PR 11366) landed after PR 11746; it was re-applied on the FCC-density ladder. The Pauli-only median is now 46.4 % and +pairing 42.9 %; P (1.2785 MeV) is unchanged.
