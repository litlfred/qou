import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-knot-shape-fields",
  title: "Proof of the exact edge equations over the shape fields of $4_1$, $5_2$, $6_1$, $7_2$",
  uses: ["prop:hyperbolic-knot-shape-fields", "prop:gluing-criterion"],
  cites: ["neumann-zagier1985"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"Two facts are cited, with Lean statements pending: that\"" },
  ],
});
