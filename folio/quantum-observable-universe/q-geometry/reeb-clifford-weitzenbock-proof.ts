import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-clifford-weitzenbock",
  title: "Proof that the Lichnerowicz identity holds when the Reeb term carries a Clifford factor",
  of: "prop:reeb-clifford-weitzenbock",
  uses: ["prop:reeb-clifford-weitzenbock"],
  cites: ["lawson-michelsohn1989"],
  lean: { ref: "qou:QOU.Lichnerowicz.BergerSphere.reeb_clifford_weitzenbock" },
});
