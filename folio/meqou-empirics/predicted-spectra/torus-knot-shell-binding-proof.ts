import { remark } from "../../schema/builders";

export default remark({
  label: "rem:torus-knot-shell-binding-construction",
  interprets: "meqou-standard-model:def:inter-shell-operator",
  title: "Construction sketch of the withdrawn torus-knot shell-binding proposal",
  uses: ["rem:torus-knot-shell-binding", "meqou-standard-model:def:inter-shell-operator", "meqou-standard-model:def:chebyshev-torus-coefficients"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the comparison remark](#rem:torus-knot-shell-binding-comparison)" },
    { kind: "note", date: "2026-11-29", body: "Owner ruling 2026-11-29 (docs/coordination/owner-rulings.md, narrative-proof item (3)): \"Demote it to a remark\". The block it sketched is now a remark, and a remark has no proof, so this former proof sketch was re-kinded to a remark in turn; its content is kept as the construction the withdrawn proposal describes (bean qou-pco9)." },
    { kind: "note", date: "2026-11-21", body: "The withdrawal of the T(2,n_s) shell-size rule is an owner ruling of 2026-11-21 (docs/coordination/owner-rulings.md). The ruling attribution was moved here from the prose on QA review of #8837." },
    { kind: "note", date: "2026-11-21", body: "Owner ruling 2026-11-21 (docs/coordination/owner-rulings.md): the nuclear Regime-I shell-size rule T(2,n_s) is withdrawn; its basis was a mislabel ((sigma_0 sigma_1)^2 sigma_0 closes to T(2,4), not T(2,5)). The block is withdrawn in place, not deleted, because observations/double-magic-delta-i-bound and hopf-link-non-magic cite it. Sidecar retriage 2026-11-21 also found the Lean sibling is rfl/decide over a hard-coded table." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Construction rules for nuclear shells from the torus knot hierarchy](#rem:shell-construction-rules); [Magic numbers $\\mathfrak{M} = \\{2, 8, 20, 28, 50, 82, 126\\}$ as ranks of $S_5$-stable Bring period sub-lattices](#conj:magic-numbers-bring))" },
  ],
});
