import { proof } from "../../schema/builders";

export default proof({
  label: "prf:geometry-of-incompleteness",
  title: "Proof that a Turing-complete QOU has a nonempty horizon",
  uses: ["thm:geometry-of-incompleteness", "def:computational-boundary", "def:information-bandwidth"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Information.geometry_of_incompleteness, qou_physical_intractability_unconditional, superPoly_two_pow, horizon_nonempty" },
  ],
});
