import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-group-torsion-centre",
  title: "Proof that the braid group has no torsion and that the full twist generates its centre",
  of: "prop:braid-group-torsion-centre",
  lean: { ref: "qou:HeckeTemperleyLieb.BraidGarside.braid_garside" },
  uses: ["prop:braid-group-torsion-centre", "def:braid-group"],
  cites: ["garside1969", "dehornoy2004"],
});
