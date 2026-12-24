import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-knot-eigenbasis-general-q",
  title: "Proof of knot eigenbasis completeness at a general parameter",
  of: "prop:descartes-knot-eigenbasis-general-q",
  uses: ["prop:descartes-knot-eigenbasis-general-q", "cor:descartes-knot-eigenbasis", "prop:knot-eigenbasis-complete", "thm:jones-markov-trace"],
  lean: { ref: "qou:QOU.SchurWeyl.TwoRow.knot_eigenbasis_general", validation: "leanok" },
});
