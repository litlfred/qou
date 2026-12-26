import { proof } from "../../schema/builders";

export default proof({
  label: "prf:component-framing-constant-on-knots",
  of: "prop:component-framing-constant-on-knots",
  title: "Proof of a per-strand framing that is constant along each closed component is constant on a knot closure, so a knot word with total twist 3Q carries Q on every strand",
  lean: { ref: "qou:QOU.StandardModel.ComponentFraming.lepton_framing_determined" },
  uses: ["prop:component-framing-constant-on-knots"],
});
