# Shell term from the model's own levels, and the proton-neutron cross term (2026-12-24)

Written before any run. Beans `qou-jn4w`, `qou-dn2m`. Nothing is wired. Measured bindings enter only
in the scoring step S, never in a formula.

## What is set by hand in the scored arm (`arm_4`)

`build_shell_table`: closures 2, 8, ..., 184; amplitude E_TD c(c+1)/2 at the c-th closure from 28
on; shape 1 - 6f(1-f); skew -4 f(1-f)(1-2f) from 28 on. The same arm carries a level scheme, the
Nilsson point (1, C_K, D_Thomas), which it uses for pairing and not for the shell energy.

Earlier attempts (dn2m stages 11 to 16) changed the profile or the slopes and kept the hand
amplitudes. Stages 2 and 3 replaced the whole term by a deformed shell sum: better for Q_alpha at
A = 180-209, worse over the full range.

## Derivation under test

Shell binding S(M) = -(sum of the lowest M levels - smooth part), so S' = λ - e, with λ the smooth
Fermi level.

- **Band law.** Levels spread evenly over a band of capacity Ω, gap g to the next band, λ linear:
  S = (Ω g / 12)(1 - 6 f(1-f)), if S has mean zero over the band. So the hand shape is a theorem and
  the amplitude is Ω g / 12, with no constant to choose.
- **Skew law.** Capacity growing by the fraction r per shell at constant spacing: to first order in
  r the skew coefficient is 4 r, not 4. (Worked by hand before this note; to be proved.)

## Runs

- **L1.** S(M) by Strutinsky smoothing of the levels at (1, C_K, D_Thomas), shells N = 0..16,
  Gaussian width 1.2, curvature order 6 (the choices of stage 15). Plateau check: widths 1.0 to 1.5.
  Units ħω. No closure list enters.
- **L2.** At each closure: S(M_c), the band law Ω g / 12 with Ω the mean of the two adjacent
  capacities, and the hand amplitude at A = 2M_c + (N-Z of stability not used; also at A = 208).
- **L3.** Skew of S on each band by projection on f(1-f)(1-2f), beside 4 r.
- **S.** Scoring, diagnosis only: hand table against L1 in the arm, everything else unchanged,
  (i) as is, (ii) after the same smooth terms are refitted for both (the lead thread's `an.py`
  basis). Binding, Q_alpha, Q_beta from binding differences.
- **PN.** Volume-conserving oscillator: total energy 3 (Λx Λy Λz)^(1/3) ħω, Λi the summed quanta. To
  second order the gain is q²/(4Λ), q = 2Λz - Λx - Λy, Λ = Λx+Λy+Λz. With q = q_p + q_n the coupling
  of valence protons to neutrons is the cross term q_p q_n/(2Λ) ħω: no free strength. q(M): fill the
  open band of the same level scheme from the most prolate m-doublet up. Score the cross term alone
  added to (i) and (ii).

## Predictions

- P1. Band law and L1 agree within 30 % at 28, 50, 82, 126.
- P2. The hand amplitudes are smaller than L1 at 28, 50 and 82.
- P3. The skew of L1 is below 4 on every band.
- P4. (i) the as-is binding median gets worse with L1. (ii) after the refit the rms changes by less
  than 10 % either way.
- P5. The cross term lowers the refitted rms.

No arm is chosen by its score. A failed prediction is reported.

## Addendum 1 (after the runs above, before the runs below)

Seen so far: P1 fails (the law has the right size, the wrong offset), P2 fails at 28, P3 fails on two bands,
P4 fails both ways, P5 depends on the shell term it is added to. Cause of P1: for equal bands the smooth part meets the exact
sum *at the closures*, so the law is S = -(Ω g/2) f(1-f), zero at a closure and not mean zero.

- **L4.** Test of the corrected law, free of the offset: S(closure) minus the mean of S at the two
  neighbouring mid-bands, against Ω g / 8 averaged over the two bands. Prediction: within 30 % at 82.
- **PN2.** The beta rule already contains part of the coupling, so adding the cross term counts it
  twice. Replace the rule by the oscillator's own deformation gain: the best filling of the same
  levels under a common field, S = S_spherical - Σ(e - e_spherical) + (q_p + q_n)²/(4Λ), field on a
  grid of both signs. No strength, no beta rule. Compare with the same thing without q_p q_n.
  Prediction: refitted rms below L1 with the beta rule (2.71 MeV), and dropping q_p q_n raises it.

## Addendum 2 (after PN2, before PN3)

Seen: the unmixed filling of PN2 is too weak (refitted rms 4.78 MeV, prediction failed), though
dropping q_p q_n makes it worse (4.99). The field also mixes l and l ± 2 inside a major shell, which
PN2 leaves out.

- **PN3.** PN2 with that mixing: diagonalise e - δ q in each (N, m) block, q = 2n_z - n_x - n_y
  restricted to the shell, and use 3(Λx Λy Λz)^(1/3) itself in place of its second order. Checks: q
  has eigenvalues 3 n_z - N; δ = 0 gives back the levels. Prediction: refitted rms below 2.71 MeV,
  and dropping the coupling raises it.
