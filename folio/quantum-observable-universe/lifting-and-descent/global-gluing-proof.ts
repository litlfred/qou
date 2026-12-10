import { proof } from "../../schema/builders";

export default proof({
  label: "prf:global-gluing",
  title: "Proof of global gluing via twisted quantization",
  uses: ["prop:global-gluing", "def:quantum-planck-constant", "def:direct-limit-algebra"],
  cites: [
    "yekutieli2008",
    "yekutieli2009",
    "yekutieli2015-twisted-dq",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.global_gluing` is an instance that reads the ring structure of the global algebra from a field of the structure `GlobalGluing`; the gluing itself is not formalised." },
  ],
});
