import { proof } from "../../schema/builders";

export default proof({
  label: "prf:webs-span-the-maps-between-colour-strands",
  of: "prop:webs-span-the-maps-between-colour-strands",
  title: "Proof: Webs span the maps between colour strands",
  uses: ["prop:webs-span-the-maps-between-colour-strands", "prop:quantum-schur-weyl-duality", "prop:basis-of-the-operators-that-commute-with-all-crossings", "prop:knot-eigenbasis-complete"],
  cites: ["jimbo1986", "du1995weyl"],
  lean: { ref: "qou:QOU.SchurWeyl.WebSpan.span_webs" },
});
