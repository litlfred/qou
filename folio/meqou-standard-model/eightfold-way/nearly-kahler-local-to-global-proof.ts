import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nearly-kahler-local-to-global",
  of: "prop:nearly-kahler-local-to-global",
  title: "Proof: From infinitesimal automorphisms to a finite covering",
  uses: ["prop:nearly-kahler-local-to-global"],
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_algebra" },
});
