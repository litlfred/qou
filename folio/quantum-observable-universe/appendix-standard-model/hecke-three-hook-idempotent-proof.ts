import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-three-hook-idempotent",
  of: "prop:hecke-three-hook-idempotent",
  title: "Proof of in any algebra with the three-strand Hecke relations, the fraction-free hook element is central, kills the symmetriser and antisymmetriser, and squares to a scalar multiple of itself",
  lean: { ref: "qou:QOU.StandardModel.Sm36HookIdempotent.hook_mul_sym" },
  uses: ["prop:hecke-three-hook-idempotent"],
});
