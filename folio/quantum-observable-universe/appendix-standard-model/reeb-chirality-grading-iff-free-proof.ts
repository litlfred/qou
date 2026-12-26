import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-chirality-grading-iff-free",
  of: "prop:reeb-chirality-grading-iff-free",
  title: "Proof that an odd chirality grading exists exactly when the involution is free",
  uses: ["prop:reeb-chirality-grading-iff-free"],
  lean: { ref: "qou:QOU.StandardModel.TypeBFoldingChiralityObstruction.no_state_chirality_of_folding_fixed_point" },
});
