import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-equivariant-braid-labellings",
  title: "Proof of the bounds of ten and thirty strands",
  of: "prop:bring-equivariant-braid-labellings",
  uses: ["prop:bring-equivariant-braid-labellings", "meqou-foundations:prop:braid-group-torsion-centre", "prop:bring-braid-labellings-tubes"],
});
