import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quartet-singlet-closure",
  title: "Proof that only a complete quartet has a zero-weight spin–isospin state",
  uses: ["prop:quartet-singlet-closure"],
  lean: { ref: "qou:QOU.Nuclear.QuartetSingletClosure.closes_iff_complete_quartet" },
});
