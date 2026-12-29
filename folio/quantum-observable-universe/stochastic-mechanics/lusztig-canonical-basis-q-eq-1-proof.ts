import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lusztig-canonical-basis-q-eq-1",
  title: "Proof of the Kazhdan–Lusztig basis theorem and its value at $q = 1$",
  of: "prop:lusztig-canonical-basis-q-eq-1",
  uses: ["prop:lusztig-canonical-basis-q-eq-1", "prop:hecke-standard-basis", "def:bar-involution"],
  lean: { ref: "qou:QOU.SchurWeyl.KazhdanLusztigSn.kazhdanLusztig_basis" },
});
