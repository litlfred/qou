import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brunnian-property-of-borromean",
  title: "Proof of the Brunnian property of the Borromean link",
  uses: ["prop:brunnian-property-of-borromean", "def:borromean-baryon", "meqou-foundations:prop:milnor-triple-number"],
  cites: ["kawauchi1996", "dgkmsv2009"],
});
