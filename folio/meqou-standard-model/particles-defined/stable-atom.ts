import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQM3bkkMMbuGpfVnceVoarsqJ): stability is LP-stability in normal-form coordinates (G x >= 0 with the Markov-trace Gram matrix), the proton's test, replacing the decomposition over central idempotents (only central elements lie in their span) and the integrality clause." },
  ],
  label: "def:stable-atom",
  defines: ["stable-atom"],
  title: "Stable atom (Frobenius positivity of the normal form)",
  lean: { ref: "qou:QOU.BraidKnot.StableAtom",
    validation: "not_checked",
  },
  uses: [
    "def:atom-word",
    "meqou-geometry-and-mass:def:lp-stable",
  ],
  cites: [],
  tags: [
    "stability",
    "ilp",
    "lp-dual",
    "atom",
    "frobenius-positivity",
  ],
});
