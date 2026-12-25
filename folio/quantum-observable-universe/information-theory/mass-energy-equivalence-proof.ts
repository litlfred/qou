import { remark } from "../../schema/builders";

export default remark({
  interprets: "cor:braid-rest-energy",
  label: "rem:mass-energy-not-crossing-energy",
  title: "Energy is not crossing energy",
  uses: ["cor:braid-rest-energy", "def:crossing-energy", "def:mass-identity"],
  cites: ["reshetikhin1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): the counterexample now uses the mass with the division by the loop value [2] per component, so the trivial braid has mass 1." },
  ],
});
