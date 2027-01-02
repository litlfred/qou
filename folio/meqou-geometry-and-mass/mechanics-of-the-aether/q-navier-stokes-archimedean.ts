import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-navier-stokes-archimedean",
  title: "Archimedean realisation of the $q$-Navier--Stokes system under the fibre functor",
  interprets: "def:q-navier-stokes",
  tags: ["navier-stokes", "q-deformation", "archimedean", "fluid-dynamics"],
  uses: [
    "def:q-navier-stokes",
    "meqou-foundations:prop:categorical-archimedean-bridge",
    "meqou-foundations:ex:c-quantum-observable-universe",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Owner card tap 2026-12-31, relayed by swarm manager #2, verbatim option \"A One term (Recommended)\" (\"The definition keeps only ν_q·Δv and drops the stress term. The three-dimensional version keeps only the stress form, which equals it at constant density. No later number changes.\"): the equation keeps only the stress form ρ⁻¹∇_A·σ_q with coefficient ν_q ρ; the separate ν_q Δ_q v term is dropped, and one sentence states that for constant ρ and ∇_A·v = 0 the stress term equals ν_q Δ_q v (probe V5). The pre-edit text is in fsh-guts retired-text/q-navier-stokes-viscous-terms-2026-12-31. No number changed." },
  ],
});
