import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner tap 2026-12-28 22:26:50Z \"By the word, same test\" (bean qou-kvok, epic qou-x2v3, PR 21410): the test of 2026-12-25 is stated by trace pairings, with no basis; its values do not change. Stability is a property of the word: prop:stability-depends-on-word shows that it is not a property of the closed braid. The matrix form is prop:stability-matrix-form." },
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQM3bkkMMbuGpfVnceVoarsqJ): stability is LP-stability in normal-form coordinates (G x >= 0 with the Markov-trace Gram matrix), the proton's test, replacing the decomposition over central idempotents (only central elements lie in their span) and the integrality clause." },
  ],
  label: "def:stable-atom",
  defines: ["stable-atom"],
  title: "Stable atom (positive trace pairings of the word)",
  lean: { ref: "qou:QOU.BraidKnot.StableAtom",
    validation: "not_checked",
  },
  uses: [
    "def:atom-word",
    "def:lp-stable",
  ],
  cites: [],
  tags: [
    "stability",
    "atom",
    "frobenius-positivity",
  ],
});
