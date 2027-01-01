import { proof } from "../../schema/builders";

// Was prf:three-calibration-inputs. The block it argued for is now the
// conjecture conj:three-calibration-inputs (owner choice 2026-11-20, bean
// qou-tm3c), so the argument is recorded as a sketch (AGENTS.md §3b).
export default proof({
  label: "prf:three-calibration-inputs-sketch",
  renamedFrom: ["rem:three-calibration-inputs-sketch"],
  sketch: true,
  of: "conj:three-calibration-inputs",
  title: "Necessity and independence of the three calibration inputs (sketch)",
  uses: ["conj:three-calibration-inputs"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass): the count of measured inputs is a statement about the method, and measured values do not enter a proof." },
    { kind: "status", date: "2026-12-18", body: "Not a mathematical statement (bean qou-skf0 triage, 2026-12-18): it counts empirical inputs, so it cannot become a proof. It should stay a sketch or move to a remark." },
  ],
  citedSteps: [{ cite: "codata2022" }, { cite: "pdg2024" }, { cite: "cao-meyerhoff2001" }, { cite: "kegel2024" }],
});
