import { remark } from "../../schema/builders";

export default remark({
  label: "rem:torus-knot-shell-binding",
  interprets: "meqou-standard-model:def:inter-shell-operator",
  title:
    "The withdrawn torus-knot shell-binding proposal: $T_{2,3} \\to T_{2,5} \\to T_{2,7} \\to T_{2,9}$",
  tags: [
    "torus-knot",
    "shell-binding",
    "magic-numbers",
    "chebyshev",
    "hecke-algebra",
    "transfer-matrix",
    "nuclear-structure",
    "inductive-construction",
  ],
  lean: { ref: "qou:QOU.Archimedean.torus_knot_shell_binding",
    validation: "stub",
  },
  uses: [
    "meqou-standard-model:def:inter-shell-operator",
    "meqou-standard-model:def:chebyshev-torus-coefficients",
    "meqou-standard-model:def:transfer-matrix-operator",
    "meqou-geometry-and-mass:prop:torus-knot-generators",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the construction remark](#rem:torus-knot-shell-binding-construction)" },
    { kind: "note", date: "2026-11-29", body: "Owner ruling 2026-11-29 (docs/coordination/owner-rulings.md, narrative-proof item (3), decision card): \"Demote it to a remark\". Re-kinded from a withdrawn proposition to this remark, keeping its statement as an observation with no claim of proof; its proof sketch was re-kinded to rem:torus-knot-shell-binding-construction, and the uses of its tables and of observations/double-magic-delta-i-bound and predicted-spectra/hopf-link-non-magic were retargeted here (bean qou-pco9)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration torus_knot_shell_binding proves the base case of the shell operator, the Chebyshev recurrence for the torus-knot coefficients and the listed magic numbers; the shell-binding rule itself, withdrawn in the statement, is not formalised." },
    { kind: "note", date: "2026-11-21", body: "The withdrawal of the T(2,n_s) shell-size rule is an owner ruling of 2026-11-21 (docs/coordination/owner-rulings.md). The ruling attribution was moved here from the prose on QA review of #8837." },
    { kind: "note", date: "2026-11-21", body: "Owner ruling 2026-11-21 (docs/coordination/owner-rulings.md): the nuclear Regime-I shell-size rule T(2,n_s) is withdrawn; its basis was a mislabel ((sigma_0 sigma_1)^2 sigma_0 closes to T(2,4), not T(2,5)). The block is withdrawn in place, not deleted, because observations/double-magic-delta-i-bound and hopf-link-non-magic cite it. Sidecar retriage 2026-11-21 also found the Lean sibling is rfl/decide over a hard-coded table." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Construction rules for nuclear shells from the torus knot hierarchy](#rem:shell-construction-rules); [Magic numbers $\\mathfrak{M} = \\{2, 8, 20, 28, 50, 82, 126\\}$ as ranks of $S_5$-stable Bring period sub-lattices](#conj:magic-numbers-bring))" },
  ],
});
