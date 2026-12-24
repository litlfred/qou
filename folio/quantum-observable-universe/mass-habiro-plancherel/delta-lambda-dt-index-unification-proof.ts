import { proof } from "../../schema/builders";

export default proof({
  label: "prf:delta-lambda-dt-index-unification",
  title: "Proof that $\\Delta_\\lambda$ is a DT/3d-index Euler characteristic with geometric chirality",
  uses: ["prop:delta-lambda-dt-index-unification"],
  cites: ["springer1976", "macdonald1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"This geometric input is cited from \\cite{springer1976}; its Lean statement is pending.\"" },
  ],
});
