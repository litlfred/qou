import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.FermionBosonKnotLink.knot_link_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-07", body: "Split (owner card 2026-12-07, verbatim: \"Split it\"; thread \"Back knots, observation and fluid proofs with Lean\"). This proposition keeps the proved topological part: the closure of $\\sigma_0^n \\in B_2$ is a knot iff $n$ is odd and a two-component link iff $n$ is even (Lean t2_knot_iff_odd_link_iff_even). The identification of knots with fermions and two-component links with bosons moved to conj:fermion-boson-weight (bean qou-9y6i), with the spin-statistics reading and the scope paragraph on the electron." },
    { kind: "status", date: "2026-12-07", body: "Lean ref repointed from fermion_iff_odd, where the component count of T(2,n) is defined as gcd(2,n), to t2_knot_iff_odd_link_iff_even in fermion-boson-knot-link.lean, where the count is derived: the closure of $\\sigma_0^n \\in B_2$ has as many components as the strand permutation has orbits, and that is gcd(2,n). The identification of one-component closures with $\\alpha_{\\neq 0} \\neq 0$ (fermions) and two-component closures with $\\alpha_{\\neq 0} = 0$ (bosons) is still not formalised; the proof block calls it asserted (bean qou-9y6i). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration fermion_iff_odd proves that the closure $T(2,n)$, $n \\ge 2$, has one component if and only if $n$ is odd; the identification of one-component closures with $\\alpha_{\\neq 0} \\neq 0$ (fermions) and two-component closures with $\\alpha_{\\neq 0} = 0$ (bosons) is not formalised." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` records the retired `QOU.Braiding.fermion_boson_knot_link` wrapper finding (block resolves to substantive `TorusKnotLink` sibling).",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    { kind: "note", date: "2026-11-21", body: "Fermion-rule ruling (owner card, 2026-11-21 14:31Z, option 'Scope the rule, mark it open'): prop:fermion-boson-knot-link is a statement about the T(2,n) family only. The electron is sigma_0 sigma_1 sigma_0 in B_3 (closure: the Hopf link); its statistics are not classified by that proposition and are open. Issue #8822. The added paragraph scopes the statement; the Lean (fermion_iff_odd, boson_iff_even on T(2,n)) is unchanged." },
  ],
  label: "prop:fermion-boson-knot-link",
  title:
    "The closure of $\\sigma_0^n \\in B_2$ is a knot for odd $n$ and a two-component link for even $n$",
  tags: [
    "fermion",
    "boson",
    "knot",
    "link",
    "torus-knot",
    "component",
    "reeb-flow",
    "vertical",
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.FermionBosonKnotLink.knot_link_every_item",
    validation: "not_checked",
  },
  uses: ["def:borromean-baryon"],
});
