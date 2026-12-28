import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon-wave-pair",
  title: "Wave pair of a photon",
  tags: ["photon", "observation", "pilot-wave", "cup"],
  defines: ["photon-wave-pair"],
  lean: { ref: "qou:MathlibExt.InternalEndFrobenius.name", validation: "not_checked" },
  uses: ["def:photon", "thm:mass-is-closed-trace"],
  cites: ["abramsky-coecke2004"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner 2026-12-28 21:59Z, verbatim: \"There's a third important version that we put in there which is the pilot wave view. Really rather than a commutative square. What we have is a commutative triangle.\" The Lean declaration is stated for any process on any object with a right dual. It is the bent process of the production chapter (PR #21365)." },
  ],
});
