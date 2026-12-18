import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:q-yang-mills-levi",
  label: "rem:gr-aether-geometry",
  renamedFrom: ["rem:gr-substrate-geometry"],
  title: "General Relativity as the Aether Geometry",
  uses: ["def:q-yang-mills-levi"],
  tags: ["gravity", "substrate"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to the gravity-spacetime chapter (whose \"What is known\" paragraph already records that the categorical Einstein equation carries no coupling): \" ([the gravitational-coupling conjecture](#conj:gravitational-coupling-fefferman))\"" },
  ],
});
