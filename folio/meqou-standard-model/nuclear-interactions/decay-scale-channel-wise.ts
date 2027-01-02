import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:decay-scale-channel-wise",
  title: "The decay scale compares the split with the electron's rewrite channel, not its whole mass",
  lean: { ref: "qou:QOU.Nuclear.DecayScaleLiteralH.c3_contradicts_literal_H" },
  uses: ["def:decay-energy-scale", "meqou-geometry-and-mass:def:mass-identity"],
  proofs: ["prf:decay-scale-channel-wise"],
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner, 2027-01-02, \"yes to all recommnded\" (relayed by the swarm manager): the electron's $\\kappa[4]q^{-3}$ is called its framing-corrected form, before the division by the vacuum loops, not its class mass. [def:mass-identity](#meqou-geometry-and-mass:def:mass-identity) divides by one $[2]$ per component, so the class mass of the Hopf link is $[4]q^{-3}/[2]^2$. Formula and Lean unchanged. With the class mass the same steps give $q^{-2} = -1$, also impossible for $q > 0$ (by hand, not in Lean)." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 22:06:50Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMCPPr9d4eEtzY2rq9pRPtWM), option \"Name channel-wise H\". Thread \"Narrow the mass tower's unknowns\"; verdict /mnt/project-files/selected-to-derived-2027-01-01/decay-scale/verdict.md. Premise H and the rewrite-channel unit were adopted together on 2026-12-07; this proposition shows they agree only when H is read channel-wise. No number changes." },
  ],
});
