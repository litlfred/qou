import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brane-boundary-exceptional-object",
  renamedFrom: ["conj:brane-boundary-exceptional-object"],
  proofs: ["prf:brane-boundary-exceptional-object"],
  lean: {
    ref: "qou:InvariantFormsSimple.sl2_simple",
    validation: "leanok",
  },
  title: "The invariant one-forms on the defining boundary are simple at level one only",
  tags: ["brane-boundary", "blow-up", "exceptional-divisor", "monodromy"],
  uses: ["prop:brane-boundary", "def:brane-boundary"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Restated from conj:brane-boundary-exceptional-object (bean qou-ubpl). Item 1 holds at level 1 for SU(2) over a field where 2 is not zero (over a ring where 2 is a unit it can fail: 3 sl_2 is an ideal over Z[1/2]), and fails at every higher level. Item 2 of the conjecture is dropped from the page and stays on the bean: the descent projection is defined on endomorphisms of A_{n+1}, not on subobjects of A_n, and no monodromy action on the characteristic classes is defined. Lean: InvariantFormsSimple.sl2_simple, sl2_char_two_not_simple, tangent_not_simple." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BraneBoundaryExceptionalObjectClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `blowup_euler_strict_increase`." },
    { kind: "note", date: "2026-12-07", body: "Tracked by bean qou-ubpl." },
    { kind: "status", date: "2026-12-07", body: "Not derived: in general $\\ker r_n$ contains all of $\\Omega^1_{A_{n-1}}$, whose rank is the dimension of the gauge group, so simplicity can hold at most for suitably small $S$; the restriction of the descent projection to $\\partial A_n$ and the identification with monodromy fixed points are not constructed." },
  ],
});
