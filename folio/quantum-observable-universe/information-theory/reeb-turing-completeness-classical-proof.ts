import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-turing-completeness-classical",
  title: "Proof of classical Reeb Turing completeness (cited)",
  uses: ["prop:reeb-turing-completeness-classical"],
  cites: ["cardona2021", "cardona2023"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean statement pending." },
  ],
});
