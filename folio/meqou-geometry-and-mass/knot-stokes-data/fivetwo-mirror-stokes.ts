import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-mirror-stokes",
  title: "At $q = 0$ the mirror image of $5_2$ changes the signs of the Stokes constants and does not exchange them",
  lean: { ref: "qou:QCalculus.FiveTwoStokesQSeries.fiveTwo_mirror_stokes" },
  proofs: ["prf:fivetwo-mirror-stokes"],
  uses: ["prop:fivetwo-stokes-unimodular", "prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "figure-eight", "stokes-matrix", "mirror-image", "chirality"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New (owner card tap 2027-01-02 19:01:01Z, \"Yes, and open the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMGRgo1nbvJfLym3sZCFkH4J; docs/audits/2027-01-02-fivetwo-mirror-stokes.md). It replaces prop:fivetwo-dt-spectrum-split and prop:dt-spectrum-bar-eigenspace, which said that the mirror image exchanges 4 and 3. Both are in the Recycle Bin. Lean, sorry-free, over every commutative ring for (1), (2) and (4) and over the integers for (3). That the matrix P S^- P belongs to the mirror image is an argument on the page, not a Lean statement." },
  ],
});
