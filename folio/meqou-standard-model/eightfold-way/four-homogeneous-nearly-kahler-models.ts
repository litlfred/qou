import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:four-homogeneous-nearly-kahler-models",
  title: "The four homogeneous nearly Kähler models",
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.butruilleThm1_iff" },
  proofs: ["prf:four-homogeneous-nearly-kahler-models"],
  uses: ["prop:nearly-kahler-pairs-of-dimension-six"],
  cites: ["butruille2010", "wolf-gray1968", "fukami-ishihara1955", "gray1970"],
  tags: ["nearly-kahler", "homogeneous-space", "six-sphere", "lie-algebra", "g2"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 13). Lean: fourModels (the structures), and the four theorems uniqueInvariant_modelS3S3, uniqueInvariant_modelS6, uniqueInvariant_modelCP3, uniqueInvariant_modelFlag. butruilleThm1_iff states that, with these models, Butruille's Theorem 1 is equivalent to its classification clause; its proof contains the four uniqueness theorems. SU(3) in G_2 is defined as the stabiliser of e_1; that this group is isomorphic to the unitary group SU(3) is classical and not in the Lean." },
  ],
});
