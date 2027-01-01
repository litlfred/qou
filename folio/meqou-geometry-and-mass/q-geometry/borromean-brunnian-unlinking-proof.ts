import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-brunnian-unlinking",
  renamedFrom: ["prf:brunnian-property-of-borromean"],
  of: "prop:borromean-brunnian-unlinking",
  title: "Proof of the Brunnian property of the Borromean link",
  uses: ["prop:borromean-brunnian-unlinking", "meqou-foundations:prop:milnor-triple-number"],
  lean: { ref: "qou:QOU.KnotTheory.Brunnian.borromean_brunnian" },
  cites: ["kawauchi1996", "dgkmsv2009"],
});
