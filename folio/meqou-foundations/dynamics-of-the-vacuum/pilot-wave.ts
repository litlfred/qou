import { definition } from "../../schema/builders";

export default definition({
  label: "def:pilot-wave",
  title: "Pilot wave of a process",
  tags: ["category-theory", "ribbon", "pilot-wave", "cup"],
  defines: ["pilot-wave"],
  lean: { ref: "qou:MathlibExt.InternalEndFrobenius.name", validation: "not_checked" },
  uses: ["def:snake-identity"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner 2026-12-28 21:59Z, verbatim: \"There's a third important version that we put in there which is the pilot wave view. Really rather than a commutative square. What we have is a commutative triangle.\" Placed in the Foundations volume by owner card 2026-12-28 22:26Z (\"Introduce the pilot wave in Volume 1?\"), option verbatim \"Yes, right after the pairing page\". The Lean declaration is stated for any process on any object with a right dual. It is the bent process of the production chapter (PR #21365)." },
  ],
});
