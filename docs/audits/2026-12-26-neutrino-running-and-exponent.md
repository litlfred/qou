# The neutrino mass scale: running included, and whether the exponent 14 can be derived

Date: 2026-12-26. Follows [the neutrino inputs audit](2026-12-26-neutrino-inputs-derivation.md) (PR 19920) and carries out
[this preregistration](../preregistrations/2026-12-26-neutrino-running-and-exponent.md). Beans `qou-mrsc`, `qou-qydm`.

## Result

1. **With the Standard Model running included, the scale misses the larger splitting by 34 to 42 %.** Without it the miss is 1.6 %.
   All six variants leave the NuFIT 6.0 three-sigma range, so by the preregistered rule the exponent-14 scale is **excluded** as a
   prediction of that splitting. The 1.6 % agreement comes from leaving the running out.
2. **The exponent 14 is not derived, and two of the ways to derive it are closed by proof.** The ruled condensate, one full twist,
   supplies exponent 1. No quantity that is defined at q = 1 can supply any positive exponent. The exponent stays a picked input.

Scope of the exclusion: exponent 14, the left-right Dirac coupling with ribbon factor q0, one heavy neutrino at M_R, and no new particles
between M_Z and M_R. A different heavy spectrum is not tested here.

## Part 1. The running

Probe: [`computations/probes/neutrino_scale_running/`](../../computations/probes/neutrino_scale_running/) (`probe.py`, `out.json`).
Inputs are the paper's own couplings at M_Z, from the committed Weinberg-operator witness. The gauge couplings, the third-generation Yukawa
couplings, the quartic coupling and the Weinberg operator are integrated together from M_Z to M_R = 6.936e10 GeV. Halving the step changes
the logarithm of the operator by 1.5e-9 or less.

| variant | Dirac coupling fixed | operator, M_Z over M_R | m3 (meV) | larger splitting (1e-3 eV²) | against NuFIT 6.0 |
|---|---|---|---|---|---|
| no running (published) | at M_Z | 1 | 50.53 | 2.554 | +1.6 % |
| **one loop, quartic runs (headline)** | at M_R | 0.7772 | 40.61 | 1.649 | **−34.4 %** |
| one loop, quartic runs | at M_Z | 0.7772 | 39.28 | 1.543 | −38.6 % |
| one loop, quartic held at the witness value | at M_R | 0.7575 | 39.58 | 1.567 | −37.7 % |
| one loop, quartic held at the witness value | at M_Z | 0.7575 | 38.28 | 1.465 | −41.7 % |
| two-loop couplings, quartic runs | at M_R | 0.7892 | 40.38 | 1.631 | −35.1 % |
| two-loop couplings, quartic runs | at M_Z | 0.7892 | 39.88 | 1.591 | −36.7 % |

NuFIT 6.0 normal ordering: 2.513 (+0.021, −0.019), three-sigma range 2.451 to 2.578. The spread between variants (7 points) is far smaller
than the miss. The rows with the quartic held fixed reproduce the factors 0.7574 and 1.0169² of the committed witness, so the earlier figure
of about 42 % is confirmed as the largest of the six rather than the typical one.

The quartic coupling turns negative below M_R in both running variants (−0.037 at one loop, −0.018 at two). This is the usual
metastability of the Standard Model potential with these inputs. It lowers the running by a few points and does not change the conclusion.

What the running moves in the four rows of PR 19920 (headline variant; the ratio of the two splittings shifts by less than 1e-4):

| quantity | published | with running |
|---|---|---|
| smaller splitting (1e-5 eV²) | 7.64 (+0.8 σ) | 4.93 (−13.5 σ) |
| sum of masses, lightest zero (meV) | 59.3 | 47.6 |
| solar survival, beryllium-7 | −0.09 σ | −0.45 σ |
| solar survival, boron-8 at 10 MeV | −0.26 σ | −1.25 σ |
| double-beta mass range (meV) | 1.41 to 3.70 | 1.14 to 2.97 |

The two solar survival rows still agree with experiment. They depend weakly on the splitting and cannot be read as support for the scale.

## Part 2. The exponent

Lean: [`MajoranaExponentOrder.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MajoranaExponentOrder.lean).

- **E1, what the ruled condensate supplies.** In the two-strand Hecke algebra g² = h g + 1, so condensate minus vacuum is Δ² − 1 = h g.
  On the eigenline g = q this is exactly q² − 1. On the other it is −q⁻²(q² − 1). One full twist therefore supplies one power, and the
  m-th power needs m insertions. The premise at 14 would need fourteen insertions, and the ruling has one condensate.
  At exponent 1 (comparison only) M_R would be about 392 GeV and the light mass about 9 MeV, far outside the preregistered factor of 10. E1 fails.
- **E2, what no invariant can supply.** Suppose M_R and M_Z live in a ring where q can be set to 1 and M_Z stays nonzero. Setting q = 1
  in M_R (q² − 1)^k = M_Z gives 0 = M_Z unless k = 0. Traces, closures and powers of twists are Laurent polynomials in q, so none of
  them is the heavy mass at any positive exponent. A derivation has to use something singular at q = 1.

Not tried, by the preregistration: a second condensate word, or any count that equals 14.

What would still have to be shown for 14 (from the [reconciliation audit](2026-12-25-qou-qk25-kr14-f19-reconciliation.md)): why the exponent is
even, why the ladder index is the N70 tower index, and a stopping rule that does not use the value of q0. E2 adds that the mechanism has to
be singular at q = 1. The N70 tower has poles, so E2 does not exclude it.

## Literature

- S. Antusch, M. Drees, J. Kersten, M. Lindner, M. Ratz, *Neutrino mass operator renormalization revisited*, Phys. Lett. B 519 (2001) 238,
  arXiv:hep-ph/0108005. Source of the one-loop operator equation, with the corrected quartic term. Their quartic is four times ours.
- D. Buttazzo et al., *Investigating the near-criticality of the Higgs boson*, JHEP 12 (2013) 089, arXiv:1307.3536. Source of the coupling equations.
- I. Esteban et al., *NuFit-6.0*, JHEP 12 (2024) 216, arXiv:2410.05380, Table 1. Comparison values only.
- J. Birman, X.-S. Lin, Invent. Math. 111 (1993) 225. The m-th power of the deformation parameter counts m double points, which is the
  general form of E1.
- C. D. Froggatt, H. B. Nielsen, Nucl. Phys. B 147 (1979) 277. In flavour models such exponents are counts of charges, chosen per model.
- arXiv:2609.31406 (Hecke and Temperley–Lieb seesaw) leaves the heavy scale as a normalisation. No paper was found that derives such an exponent.

## Open

- Adopted: owner tap 14:17Z on 2026-12-26, "Include it, mark scale excluded". The four rows of PR 19920 now use the headline variant and say the
  scale is excluded. The gallium row moves from −0.58 σ to −0.91 σ, and its improvement factor over no oscillation from 28.0 to 17.8. The producer
  asserted a factor above 20, a bound set on the scale without running. The bound is kept, the miss is recorded in the witness
  (`ga71_collapse_factor_vs_bound`), and the scored row says so. It no longer gates the witness.
- Carried further: owner tap 14:38Z, "Yes, all three".
  - Relic density: Ω_ν h² goes from 0.000637 to 0.000512. The acoustic angle in the same row goes from −1.10 σ to −2.15 σ against Planck 2018, outside
    the producer's bound of 0.0005. The bound is kept and the miss recorded (`theta_star_vs_bound`). The closure row reads the same density: 188 to 234.
  - Falsification ledger: 11 of 12 tests pass. Test 2 needs a mass sum between 58 and 72 meV and gets 47.6. Its provenance check compared two commit ids
    and failed for 4 of 15 witnesses on main for reasons unrelated to their content; it now compares the recorded script hash with the script.
  - Predictions chapter: this uses another seesaw arm, with heavy mass M_R²/Λ₁₅ = 3.57e10 GeV and the Yukawa already at M_R. Only the operator runs, by a
    factor 0.7794, so m3 goes from 55.9 to 43.6 meV. Its splitting was 24 % too high without running and is 24 % too low with it. Excluded both ways.
- The exponent itself (`conj:majorana-condensate-scale`, bean `qou-mrsc`) stays a conjecture with no instance.
