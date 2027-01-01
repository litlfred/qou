import { remark } from "../../schema/builders";

export default remark({
  label: "rem:poincare-lefschetz-borromean-volume",
  interprets: "prop:poincare-lefschetz-borromean",
  title: "The Borromean volume is not a duality pairing",
  uses: ["prop:poincare-lefschetz-borromean", "conj:borromean-bloch-group-element"],
  tags: ["borromean-complement", "hyperbolic-volume", "simplicial-volume", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from conj:poincare-lefschetz-borromean by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\". The former claim that Vol = 8G is a Poincaré–Lefschetz pairing of the volume form with the fundamental class is ill-posed: H³(M;ℝ) = 0 for the non-compact M, and on the compact core the volume form is not a relative cocycle." },
  ],
});
