import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:decay-scale-channel-wise",
  title: "The decay scale compares the split with the electron's rewrite channel, not its whole mass",
  lean: { ref: "qou:QOU.Nuclear.DecayScaleLiteralH.c3_contradicts_literal_H" },
  uses: ["def:decay-energy-scale", "meqou-geometry-and-mass:def:mass-identity"],
  proofs: ["prf:decay-scale-channel-wise"],
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 22:06:50Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMCPPr9d4eEtzY2rq9pRPtWM), option \"Name channel-wise H\". Thread \"Narrow the mass tower's unknowns\"; verdict /mnt/project-files/selected-to-derived-2027-01-01/decay-scale/verdict.md. Premise H and the rewrite-channel unit were adopted together on 2026-12-07; this proposition shows they agree only when H is read channel-wise. No number changes." },
  ],
});
