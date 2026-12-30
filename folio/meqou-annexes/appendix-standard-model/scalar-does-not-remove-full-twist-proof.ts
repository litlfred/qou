import { proof } from "../../schema/builders";

export default proof({
  label: "prf:scalar-does-not-remove-full-twist",
  of: "prop:scalar-does-not-remove-full-twist",
  title: "Proof: A framing scalar does not remove the full twist",
  uses: ["prop:scalar-does-not-remove-full-twist"],
  lean: { ref: "qou:QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist.no_scalar_removes_full_twist" },
});
