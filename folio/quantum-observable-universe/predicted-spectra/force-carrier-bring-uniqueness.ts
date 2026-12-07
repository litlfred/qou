import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:force-carrier-bring-uniqueness",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Wording fixed (owner card 2026-12-07, 'Draft all fixes as PRs'): 'symplectic homology' replaced by H_1(Sigma_4, Z) with its intersection form; 'saturating generator' is now defined as the hypothesis g(K) = 4, which is how the proof uses it." },
  ],
  title:
    "$(T_{2,9}, T_{3,5})$ is the unique pair of genus-$4$ torus knots",
  lean: {
    ref: "qou:QOU.Archimedean.force_carrier_bring_uniqueness",
    validation: "not_checked",
  },
  uses: ["prop:torus-knot-genus-four-unique"],
  tags: [
    "force-carrier",
    "torus-knot",
    "genus-4",
    "brings-surface",
    "uniqueness",
    "number-theoretic",
  ],
});
