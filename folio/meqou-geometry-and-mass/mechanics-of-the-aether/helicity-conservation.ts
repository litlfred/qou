import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:helicity-conservation",
  renamedFrom: ["prop:helicity-conservation"],
  lean: { ref: "qou:QOU.FluidDynamics.helicity_conservation", validation: "not_checked" },
  title: "Categorical helicity conservation",
  uses: [
    "rem:braid-fluid",
    "meqou-foundations:prop:closure-unseen-subword",
    "meqou-foundations:prop:alexander-theorem",
    "meqou-foundations:prop:markov-theorem",
    "prop:vortex-lines-move-with-the-fluid",
  ],
  cites: ["moffatt-ricca-helicity", "komendarczyk2008", "alexander1923", "markov1936", "birman1974"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Part 4 (classical `q → 1` Moffatt limit and generic-ring writhe/twist/linking split, zero half-powers) proved unconditionally over `[CommRing R]` in `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.helicity_classical_moffatt_limit_and_ring_split` (`[n]_{q=1} = n`, `Γ_q(j) → j(j+1)`). Continuum Euler/MHD topological fluid transport remains open.",
    },
    { kind: "status", date: "2026-12-15", body: "Linking, writhe and twist are the classical integers, so the Calugareanu-White-Fuller relation is the classical theorem; q enters only through the circulations. The displayed formula exp(sum_n tr(R^n)(q-q^-1)^n/n) for the Jones polynomial was removed: it equals 1/det(1-(q-q^-1)R) for the R-matrix on V tensor V and does not depend on the link. Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15. Owner card tap 17:28:02Z 2026-12-15, option \"Classical linking, drop the formula\" (issue #14939)." },
  ],
  tags: ["helicity", "topological-invariant", "conservation", "fluid-dynamics", "knot"],
});
