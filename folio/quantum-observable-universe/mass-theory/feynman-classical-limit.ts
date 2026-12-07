import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:feynman-classical-limit",
  renamedFrom: ["prop:feynman-classical-limit"],
  lean: { ref: "qou:QOU.FeynmanPathIntegrals.ClassicalLimitDegeneration",
    validation: "not_checked",
  },
  title: "Classical limit: recovery of the symmetric path integral",
  tags: ["path-integral", "feynman", "classical-limit", "hecke-degeneration"],
  uses: [
    "prop:feynman-categorical-trace",
    "def:q-energy",
    "conj:classical-limit-stpart",
    "rem:hecke-algebra-from-braiding",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:classical-limit-stpart` (owner: propagation runs both ways). Flip back when `conj:classical-limit-stpart` is proved." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-undecided-carrier-witnesses.lean` inhabits the sibling `ClassicalLimitStpart` carrier via the constant function `fun _ => 1`.",
      see: "docs/audits/2026-08-24-undecided-carrier-witnesses.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "Item 2 previously said z → 0 and that tr_M degenerates to the augmentation ε. Both were wrong: under convention D, z(1) = 1/2 and the limit trace is 2^{-(n-c(w))}; ε is the z = 1 trace and z → 0 gives δ_{w,1}. Item 5 said every closure becomes the unknot; the value depends on the number of components. Still open for the weak-proofs pass: the class `ClassicalLimitStpart` asserted only that a constant function ℕ → ℝ equal to 1 exists, which is trivially true. Fixed 2026-11-16: the class now takes the Jones evaluator as a parameter and requires `jones K 1 = 1` for every knot; `classicalLimitStpart_not_trivial` shows it is not inhabited by every evaluator. The standard-part identification itself is still not encoded.",
    },
  ],
});
