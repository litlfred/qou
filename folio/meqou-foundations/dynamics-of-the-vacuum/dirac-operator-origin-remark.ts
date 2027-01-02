import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dirac-operator-origin",
  title: "Origin of the Dirac operator",
  interprets: "def:categorical-dirac-operator",
  cites: ["woronowicz1989", "beggs-majid2020", "majid1998-braided-reconstruction"],
  uses: [
    "def:categorical-dirac-operator",
    "def:quantum-universe",
    "def:categorical-connection",
    "def:aether-parameter",
    "prop:dirac-square-varying-parameter",
    "lem:coaction-defect-composition",
    "prop:dq-square-varying-parameter",
    "prop:q-dirac-weitzenbock",
    "prop:connection-jet-of-coaction",
    "prop:varying-parameter-reading",
  ],
  tags: ["dirac", "coaction", "connection", "first-order-calculus", "heuristic"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Owner 2026-12-10, verbatim: \"if salvable, add to expostion as explaing where dirac comes from\" and \"more for analyssi and salvage :\" (two notes; material assessed in the PR). Salvaged: coaction 1-jet via the counit axiom, the factorisation d_q = T_q ∘ d with T_q = q⁻¹ id + (1 − q⁻¹) π_V (Lean QOU.QExtDeriv.dq_eq_comp_twist, twistIso), the Jackson identity with its z factor, and the coinvariance criterion for a varying parameter. Not salvaged as results: the notes' Π_q = q⁻¹ id + (1 − q⁻¹) ι_ξ (type error: ι_ξ lowers degree, π_V does not), the 'mixes degree +1 and 0' reading, the 'iff' in the coaction-anomaly proposition, and 'probability' language.",
    },
  ],
});
