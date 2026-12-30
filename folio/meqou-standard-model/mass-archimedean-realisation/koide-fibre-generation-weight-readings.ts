import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koide-fibre-generation-weight-readings",
  interprets: "prop:koide-fibre-generation-weight",
  title: "Readings of the Koide fibre weight that the proposition does not prove",
  uses: ["prop:koide-fibre-generation-weight", "meqou-foundations:def:quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Split out of prop:koide-fibre-generation-weight (fix7, owner standing rule 2026-12-11 case 3): the q-dependent claims and the step 2, 4 and 5 readings, which the backing Lean `QOU.MassTheory.Backing.KoideFibreGenerationWeight` does not cover. Some are formalised elsewhere (named below); the rest are not proved here." },
  ],
});
