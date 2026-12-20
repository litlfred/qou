# Diatomic work: is temperature (or air) missing? Audit and categorical reading (2026-12-12)

Scope (a). No new numerics. Owner question: the old angstrom was defined by the Cd red line in dry air at fixed temperature and pressure; are we missing temperature?

## 1. What every input is
- NIST Webbook constants (`computations/data/nist-webbook-*/constants.json`): ω_e, ω_e x_e, B_e, α_e, D_e (centrifugal), T_e in cm^-1 (vacuum wavenumber, spectroscopic convention, which is the inverse of the VACUUM wavelength), r_e in angstrom. These are equilibrium (v-independent) constants fitted to vibration-rotation term values, extrapolated to the potential minimum. No air wavelength and no thermally averaged r_g or r_0 is used.
- Air versus vacuum: if a source had used air wavelengths the offset is (n-1) = 2.8e-4 in wavelength, i.e. 2.8e-4 relative in wavenumber and in any ω_e or B_e derived from it. That is below every error we report (smallest scored miss ~1%), so it could not change a verdict. We found no source using air.
- The angstrom itself: the old Cd-line definition is superseded (1 A = 1e-10 m exactly), so no temperature enters the unit.
- Mixed vibrational states: r_e, κ = μ(2πc ω_e)^2 and B_e are equilibrium quantities. r_0 and r_g (thermal or zero-point averaged) differ from r_e by ~0.5% to 1% for H2 and are NOT used as targets. One exception to flag: the H2 dissociation energy 38297 cm^-1 used in some probes is recalled, not read from the NIST page (the constants.json note says so). Any score using D_e(H2) is unverified until the value is checked against Kolos or Ruedenberg.
- Isotope probes use mass-scaled equilibrium constants (Born-Oppenheimer), no thermal average.

Verdict: temperature is not missing from the targets. The targets are T = 0 (potential-minimum) quantities; thermal effects would enter only if we predicted populations, line shapes or r_g, which we do not.

## 2. Temperature categorically: what the corpus says (read, not extended)
- The corpus has no temperature variable in H4(q). It has a Gibbs vertex state with weights q^(-cost) and a grand-canonical Hecke tower with fugacity (audit 2026-12-06-hq-grand-canonical-attempt.md, held sources arxiv-1909.06797 sec. 4, arxiv-2105.09342 sec. 3: fugacity t>0).
- Round 11 (2026-12-04-c9-lambda-round11-thermodynamic-anchor-findings.md) already tried the K-weighted Gibbs state at β = 1 in modular units: it does not supply the needed anchor, and "any fix would need a different β, which is the very quantity being derived."
- Reading (coordinator's, labelled unproved): q = e^(-βε) with β the modular-flow (KMS) parameter of the Markov-trace state; Reeb step u = q is the dilation, Wick u = e^(-t) -> e^(iθ) (reeb-thermal-vs-charge-circle audit). So categorical temperature = the u = q choice of the single Reeb step, with t the Euclidean time and β its period. Physical kT then needs a calibration (CAL-1 scale), exactly like length.
- Consequence: at T = 0 targets, β -> infinity, nothing to add. Temperature would matter for populations of the vibrational ladder (weights q^(-n) style), a prediction we have not preregistered.

Status: Conditional reading only; nothing wired; no Derived claim.
