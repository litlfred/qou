import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner tap 2026-12-28 22:26:50Z \"By the word, same test\" (bean qou-kvok, epic qou-x2v3, PR 21410): follows def:stable-atom, which now names no basis." },
    { kind: "status", date: "2026-12-25", body: "Follow-on to the 2026-12-25 owner ruling on def:stable-atom (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQM3bkkMMbuGpfVnceVoarsqJ, PR 19411): unstable now means not LP-stable in normal-form coordinates; the integrality clause and the confinement-filtration wording went with the old stable-atom statement." },
  ],
  label: "def:unstable-atom",
  defines: ["unstable-atom"],
  title: "Unstable atom (a negative trace pairing)",
  lean: { ref: "qou:QOU.BraidKnot.UnstableAtom",
    validation: "not_checked",
  },
  cites: [],
  uses: [
    // Defined as the negation of this condition, so it carries no content of
    // its own until the reader has the positive case.
    "def:stable-atom",
  ],
  tags: [
    "instability",
    "decay",
    "atom",
    "phase-boundary",
  ],
});
