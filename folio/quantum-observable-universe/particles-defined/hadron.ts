import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQMLjzpHxKbg9Te8oMAgyTyRP, option A): a hadron is a non-split link of its constituents (confinement); the negative crossing-energy condition now defines a crossing-stable hadron. Constituents need not be prime (Borromean strands are unknots). Mesons and nucleons are hadrons; prop:hadron-exists now exhibits a crossing-stable hadron. Lean gap: QOU.Hadron records the constituents (at least two) but not non-splitness." },
  ],
  label: "def:hadron",
  defines: ["hadron", "crossing-stable-hadron"],
  title: "Hadron (stable knot composite)",
  tags: ["hadron", "knot", "composite", "stable", "crossing-energy"],
  lean: { ref: "qou:QOU.Hadron",
    validation: "not_checked",
  },
  uses: ["def:exceptional-divisor", "def:crossing-energy"],
  examples: ["rem:hadron-operations", "rem:knot-factorization", "rem:knot-particle-dictionary"],
});
