# Preregistration: the neutrino mass scale with its running, and the exponent (2026-12-26)

Written and committed before the probe first runs. Follows `docs/audits/2026-12-26-neutrino-inputs-derivation.md`. Beans qou-mrsc,
qou-qydm.

## Known in advance (not blind)

`weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` already has a one-loop estimate: with running, Δm²₃₁ falls about 42 % below
NuFIT. It holds the Higgs self-coupling and the small Yukawas fixed along the way. So the sign and rough size are known. What is new
is a coupled integration, its uncertainty, and the effect on the published rows.

## Part 1: the running

- **Inputs:** the paper's own couplings at M_Z and M_R at exponent 14, all read from that witness. No measured value.
- **Equations:** one-loop Standard Model running of g₁, g₂, g₃, y_t, y_b, y_τ, the Higgs self-coupling λ and the Weinberg
  operator κ (Antusch, Drees, Kersten, Lindner, Ratz, hep-ph/0108005), integrated together from M_Z to M_R.
- **Two boundary conditions, both reported:**
  - R1: y_ν3 = √q₀·y_τ holds at M_R, where the heavy neutrino is integrated out. This is the natural one and is the headline.
  - R2: y_ν3(M_R) = √q₀·y_τ(M_Z), the reading that uses the low-energy τ mass.
- **Uncertainty, both reported:** (a) λ fixed at the paper's value at M_Z and run, against the witness's midpoint value of λ;
  (b) two-loop running of the gauge couplings, y_t and λ, with κ at one loop.
- **Recorded:** m₃ and Δm²₃₁ with running, the change of Δm²₂₁/Δm²₃₁, and the moved published numbers.
- **Rule:** the running is included whatever it does to the agreement. An arm is *excluded* if Δm²₃₁ lies outside NuFIT's 3σ range
  for every variant in (a) and (b). No exponent, framing factor or boundary condition is changed after the run.

## Part 2: the exponent

Decided by proof, with no measured value.

- **E1.** The ruled condensate is one full twist Δ² = σ₁². Compute its difference from the vacuum, Δ² − 1, on the two eigenlines of
  σ₁, and read off its order in q² − 1. That order is the exponent the ruled condensate supplies. One candidate, no other word.
- **E2.** Can any invariant that is defined at q = 1 satisfy M_R (q² − 1)^k = M_Z with M_Z not zero at q = 1? If not, no trace, closure or
  twist can give the scale at any k above 0.
- After the proof only: the light mass at E1's exponent, as a labelled comparison. E1 fails if it is off by more than a factor of 10.
- No second candidate is tried if E1 misses 14. In particular no count (strands, crossings, dimensions) is sought that equals 14.
