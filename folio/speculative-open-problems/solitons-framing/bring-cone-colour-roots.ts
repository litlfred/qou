import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-cone-colour-roots",
  title: "On the cone over Bring's surface the colour coordinates are the roots of a cubic",
  lean: { ref: "qou:MathlibExt.PowerSumCone.cone_iff_prod", validation: "leanok" },
  proofs: ["prf:bring-cone-colour-roots"],
  uses: ["meqou-foundations:def:brings-surface"],
  tags: ["brings-surface", "colour", "newton-identities"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean: `cone_iff_prod` in MathlibExt/PowerSumConeRoots.lean, over any commutative ring in which 2 and 3 can be cancelled." },
  ],
});
