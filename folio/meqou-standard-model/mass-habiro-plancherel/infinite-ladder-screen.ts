import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:infinite-ladder-screen",
  title: "An infinite ladder stays within a finite factor of $1$",
  uses: ["prop:order-of-magnitude-screen"],
  lean: { ref: "qou:MathlibExt.InfiniteLadderScreen.infinite_ladder_screen" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "New proposition. It proves the passage from the finite to the infinite ladder that the proof of prop:order-of-magnitude-screen left open. That the ladder coefficients c_k of Q_beta satisfy the hypothesis is not claimed; it is the radius-of-convergence conjecture." },
  ],
  tags: ["screen", "infinite-product", "archimedean"],
});
