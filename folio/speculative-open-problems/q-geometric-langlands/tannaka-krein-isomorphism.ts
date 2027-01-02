import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:tannaka-krein-isomorphism",
  title: "Tannaka--Krein duality for the aether",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.IsTannakaKreinDual",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:categorical-reeb-derivation",
    "meqou-geometry-and-mass:def:local-cohomology-group",
    "def:dq-module-bun-g",
    "meqou-foundations:prop:tannaka-krein-equivalence",
    "meqou-foundations:prop:oq-su2-coend",
    "ex:tannaka-krein-su2",
  ],
  tags: [
    "tannaka-krein",
    "duality",
    "representation",
    "quantum-group",
    "reconstruction",
  ],
  cites: ["reshetikhin1991", "saavedra-rivano1972", "deligne1990", "ulbrich1990", "joyal-street1991"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean carrier `IsTannakaKreinDual` states the condition over arbitrary parameter categories and is satisfiable." },
  ],
});
