import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-group-torsion-centre",
  title: "The braid group has no torsion, and the full twist generates its centre",
  proofs: ["prf:braid-group-torsion-centre"],
  lean: { ref: "qou:HeckeTemperleyLieb.BraidGarside.braid_garside" },
  uses: ["def:braid-group"],
  cites: ["garside1969", "dehornoy2004"],
  tags: ["braid-group", "full-twist", "torsion", "centre", "positive-braids"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Known results (Garside 1969; Dehornoy 2004 for the torsion argument), proved in Lean because prop:bring-equivariant-braid-labellings used them as hypotheses (T) and (Z). Modules: MathlibExt/PositiveArtinMonoid.lean, MathlibExt/TorsionFreeOfJoins.lean, HeckeTemperleyLieb/BraidGarside.lean (n + 1 strands, generators numbered from 0). Bean qou-7h4w; audit docs/audits/2027-01-02-braid-torsion-and-centre.md." },
  ],
});
