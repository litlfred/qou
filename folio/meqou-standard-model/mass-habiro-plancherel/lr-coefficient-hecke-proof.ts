import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lr-coefficient-hecke",
  title: "Proof of the Littlewood–Richardson rule for Iwahori–Hecke branching",
  uses: ["prop:lr-coefficient-hecke", "meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: ["ram1991", "macdonald1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"This combinatorial rule is cited; its Lean statement is pending.\"" },
  ],
  citedSteps: [{ cite: "ram1991" }, { cite: "macdonald1995", locator: "§I.7" }],
});
