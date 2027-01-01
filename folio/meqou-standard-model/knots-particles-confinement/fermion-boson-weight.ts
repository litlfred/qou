import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:winding-eigenforms",
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was conj:fermion-boson-weight. The form whose weight is the winding is constructed (prop:winding-form) and is a sum of particles of that weight (prop:winding-eigenforms), so the rule is proved for the winding form and the block is a remark. Earlier notes below refer to the conjecture." },
    { kind: "status", date: "2026-12-27", body: "The winding computation is now prop:closure-winding-weight (Lean closure_winding_weight). The earlier supporting argument (additive weights, antiparallel components, the 2\\pi and 4\\pi reading) is replaced by what is proved and what is assumed. In the adjoint-trace reading the rule fails for odd n (clause 4 there)." },
    { kind: "status", date: "2026-12-07", body: "Split from prop:fermion-boson-knot-link (owner card 2026-12-07, verbatim: \"Split it\"; thread \"Back knots, observation and fluid proofs with Lean\"). The proposition keeps the proved component count (Lean t2_knot_iff_odd_link_iff_even); this conjecture carries the fermion/boson identification. Pending, tracked in bean qou-9y6i: (1) for odd $n$, a derivation that the single component's Reeb winding gives $\\mathrm{wt}_{\\neq 0}(\\alpha) \\neq 0$; (2) for even $n$, the additivity of torus weights over the two components with the antiparallel orientation; (3) the spin-statistics reading. No Lean statement yet." },
    { kind: "note", date: "2026-11-21", body: "Fermion-rule ruling (owner card, 2026-11-21 14:31Z, option 'Scope the rule, mark it open'): the rule is a statement about the T(2,n) family only. The electron is sigma_0 sigma_1 sigma_0 in B_3 (closure: the Hopf link); its statistics are not classified by it. Issue #8822. Carried over from prop:fermion-boson-knot-link at the 2026-12-07 split." },
  ],
  label: "rem:fermion-boson-weight",
  cites: ["finkelstein2007"],
  title: "Fermions are knots, bosons are antiparallel links in the $T(2,n)$ family",
  tags: [
    "fermion",
    "boson",
    "knot",
    "link",
    "torus-knot",
    "torus-weight",
    "spin-statistics",
    "reeb-flow",
  ],
  uses: [
    "meqou-foundations:def:reeb-time-loop",
    "prop:fermion-boson-knot-link",
    "prop:closure-winding-weight",
    "meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form",
    "prop:winding-eigenforms",
    "meqou-foundations:def:fermion-boson-decomposition",
    "meqou-foundations:def:weight-decomposition",
    "meqou-foundations:def:categorical-reeb",
  ],
});
