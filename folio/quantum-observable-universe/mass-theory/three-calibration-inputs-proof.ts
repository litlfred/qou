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
});
