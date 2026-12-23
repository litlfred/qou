import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Lean (bean qou-bxbr): `QOU.LinkCarrier.positive_fullTwist_least` proves the whole statement on closed braids modulo the Markov moves, with the HOMFLY polynomial from the Hecke algebra trace; axioms propext, Classical.choice, Quot.sound. Not covered: diagrams of $T_{3,5}$ that are not closed braids. That the crossing number over all diagrams is $10$ is cited in rem:box-braid-irreducibility-interpretation; its proof needs a link-diagram model with Alexander's and Markov's theorems (beans qou-1js9, qou-37dd) and is tracked by bean qou-bxbr.",
    },
  ],
  label: "prop:box-braid-irreducibility",
  title:
    "Positive closed braids with a full twist are minimal; the $T_{3,5}$ box braid",
  tags: [
    "neutrino",
    "stability",
    "box-diagram",
    "groebner-basis",
    "irreducibility",
    "skein-relation",
    "weak-force",
    "photon",
    "virtual-particles",
  ],
  lean: { ref: "qou:QOU.LinkCarrier.positive_fullTwist_least",
    validation: "leanok",
  },
  // rem:electron-immortality dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  cites: ["franks1987", "morton1986"],
  uses: [
    "rem:virtual-particles-exceptional-divisor",
    "ex:photon-wavefront"
  ],
});
