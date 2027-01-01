import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:helicity-conservation",
  renamedFrom: ["conj:helicity-conservation"],
  lean: { ref: "qou:QOU.FluidDynamics.HelicityFramedIsotopy.helicity_conserved", validation: "not_checked" },
  title: "Categorical helicity conservation",
  uses: [
    "rem:braid-fluid",
    "meqou-foundations:prop:closure-unseen-subword",
    "meqou-foundations:prop:alexander-theorem",
    "meqou-foundations:prop:markov-theorem",
    "prop:vortex-lines-move-with-the-fluid",
  ],
  provedIn: {
    cite: "moffatt-ricca-helicity",
    locator: "Moffatt and Ricca 1992: helicity of a framed tube is flux squared times Wr + Tw, and the Calugareanu-White-Fuller relation; conservation for smooth ideal flow in Moreau 1961 and Moffatt 1969",
  },
  cites: ["moffatt-ricca-helicity", "komendarczyk2008", "alexander1923", "markov1936", "birman1974", "moreau1961", "moffatt1969", "calugareanu1961", "white1969"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\" (\"The workers apply it. I check each text and land it on a green check, then show you a list of what changed.\"), approving milestone b9cj option 1 for this block: conjecture to cited proposition. Item 1 is stated under framed isotopy (no reconnection) and cites moreau1961, moffatt1969; item 2 cites calugareanu1961, white1969; the circulation Gamma^(q) = [j][j+1] is named as an identification. Lean: QOU.FluidDynamics.HelicityFramedIsotopy.helicity_conserved (helicity is constant when framing numbers, levels and mutual term are; any commutative ring, any circulation function). The former ref QOU.FluidDynamics.helicity_conservation did not exist. Pre-edit text in fsh-guts retired-text/b9cj-obstruction-remarks-helicity-2027-01-01." },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Part 4 (classical `q → 1` Moffatt limit and generic-ring writhe/twist/linking split, zero half-powers) proved unconditionally over `[CommRing R]` in `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.helicity_classical_moffatt_limit_and_ring_split` (`[n]_{q=1} = n`, `Γ_q(j) → j(j+1)`). Continuum Euler/MHD topological fluid transport remains open.",
    },
    { kind: "status", date: "2026-12-15", body: "Linking, writhe and twist are the classical integers, so the Calugareanu-White-Fuller relation is the classical theorem; q enters only through the circulations. The displayed formula exp(sum_n tr(R^n)(q-q^-1)^n/n) for the Jones polynomial was removed: it equals 1/det(1-(q-q^-1)R) for the R-matrix on V tensor V and does not depend on the link. Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15. Owner card tap 17:28:02Z 2026-12-15, option \"Classical linking, drop the formula\" (issue #14939)." },
  ],
  tags: ["helicity", "topological-invariant", "conservation", "fluid-dynamics", "knot"],
});
