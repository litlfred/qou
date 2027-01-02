import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-heat-kernel-habiro-expansion",
  of: "prop:q-heat-kernel-habiro-expansion",
  title: "Proof that the $q$-heat kernel has a unique expansion in the basis $(q;q)_n$",
  uses: ["prop:q-heat-kernel-habiro-expansion"],
  lean: {
    ref: "qou:QOU.QBeta.HabiroDigitExpansion.laurent_weight_pow_expansion",
    validation: "leanok",
  },
});
