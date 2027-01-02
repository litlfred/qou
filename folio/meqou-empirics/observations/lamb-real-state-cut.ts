import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lamb-real-state-cut",
  title: "The real states give the literature cut of the electron factor",
  lean: { ref: "qou:QOU.StandardModel.LambRealStateCut.realStateCut_eq_litCut", validation: "leanok" },
  proofs: ["prf:lamb-real-state-cut"],
  uses: ["prop:lamb-literature-cut-moment"],
  cites: ["eides-grotch-shelyuto2001-light-hydrogenlike"],
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "real-states"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". New theorem, split off from conj:lamb-self-energy-real-state, which keeps only the physical premises. The Dirac traces are evaluated exactly by computer algebra (computations/probes/lamb_selfenergy_a50_realstate/), outside Lean; the Lean file takes their values as definitions. Bean qou-l5re." },
  ],
});
