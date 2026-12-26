import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-family-hook-trace",
  of: "prop:torus-family-hook-trace",
  title: "Proof of along the three-strand torus family T(3, 3m+2) the hook trace does not depend on m, so only the writhe distinguishes the family",
  lean: { ref: "qou:QOU.AlphaEM.TorusFamily.torusWord_tau" },
  uses: ["prop:torus-family-hook-trace"],
});
