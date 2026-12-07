import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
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
    "Knots and links in the two-strand torus family",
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
  lean: { ref: "qou:fermion_iff_odd",
    validation: "not_checked",
  },
  uses: ["def:borromean-baryon"],
});
