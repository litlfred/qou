import { remark } from "../../schema/builders";

export default remark({
  label: "rem:antiparticle-mirror-volume",
  title: "The mirror complement, the topological mass and the antilepton charge",
  interprets: "meqou-standard-model:prop:antiparticle-crossing-reversal",
  uses: ["meqou-standard-model:prop:antiparticle-crossing-reversal", "meqou-standard-model:def:vacuum-volume-scale", "meqou-standard-model:def:antiparticle", "meqou-standard-model:def:coulomb-charge", "meqou-annexes:rem:lepton-word-gauge-ledger", "meqou-standard-model:thm:hyperbolic-volume-topological-invariant"],
  tags: ["antiparticle", "mirror", "hyperbolic-volume", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Former item 4 of `prop:antiparticle-crossing-reversal` and its scope paragraph on the electric charge, moved here under the result-completeness standing rule (3): no Lean, and the mass step is conditional on `conj:topological-mass-formula`." },
  ],
});
