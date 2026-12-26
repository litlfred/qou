import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-closures-not-exchange-form",
  of: "prop:jones-closures-not-exchange-form",
  title: "Proof that infinitely many closed braids are not closures of a braid $U s^{-1} V s$",
  uses: ["prop:jones-closures-not-exchange-form", "prop:markov-theorem"],
  cites: ["jones1985"],
  lean: { ref: "qou:QOU.LinkCarrier.jones_theorem_7",
    validation: "not_checked",
  },
});
