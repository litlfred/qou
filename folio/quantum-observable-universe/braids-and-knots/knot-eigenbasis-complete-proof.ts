import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-complete",
  title: "Proof of Completeness of the knot-type eigenbasis",
  of: "prop:knot-eigenbasis-complete",
  uses: ["prop:knot-eigenbasis-complete"],
  cites: ["geckpfeiffer2000", "jimbo1986", "chari1994guide", "alexander1923", "jones1987"],
  lean: { ref: "qou:QOU.Braiding.knot_eigenbasis_complete",
    validation: "leanok",
  },
});
