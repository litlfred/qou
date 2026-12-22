import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bn-mtc-action",
  lean: { ref: "qou:QOU.bnAction", validation: "not_checked" },
  title: "Braid group action on $\\mathbf{V}^{\\otimes n}$ does not factor through $S_n$",
  tags: ["braid-group", "mtc", "anyons", "fractional-statistics"],
  uses: ["def:observable-mtc"],
  cites: ["kitaev2006", "kassel1995"],
  tracking: ["qou-d6of"],
  provedIn: {
    cite: "kassel1995",
    locator:
      "Ch. XIII, §XIII.2, Prop. XIII.2.2 (braid-group representation on V^{⊗n} in a braided monoidal category; factors through S_n iff c_{V,V}² = id)",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The general-$n$ categorical braid representation on $\\mathbf{V}^{\\otimes n}$ in a braided monoidal category and its symmetry criterion $c_{\\mathbf{V},\\mathbf{V}}^2 = \\mathrm{id}$ are cited (`provedIn`) to Kassel Ch. XIII (§XIII.2); the Lean sibling `bnAction` verifies the group-theoretic non-factorisation step at $n = 2$.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration bnAction proves that a representation sending $\\sigma$ to the braiding $c_{V,V}$ does not factor through a group in which the image of $\\sigma$ squares to $1$, assuming $c_{V,V}^2 \\neq \\mathrm{id}$; the case $n > 2$ and the non-triviality of $c_{V,V}^2$ for a simple object of $\\mathbf{C}_{\\mathrm{any}}(N)$ are not formalised.",
    },
    {
      kind: "note",
      date: "2026-09-04",
      body:
        "The Lean is proved at the `V (x) V` level (`n = 2`), not for general " +
        "`n`. The group-theoretic obstruction " +
        "(`not_factorsThrough_of_sq_ne_one`) is fully general -- arbitrary " +
        "groups, consuming only `rho sigma ^ 2 != 1` -- so the general-`n` " +
        "case needs the tensor-power construction and the fact that " +
        "whiskering preserves `square != 1`, not a new argument. " +
        "Also: the non-symmetry witness enters as an explicit hypothesis " +
        "rather than through `[ObservableMTC C]`, because content-block " +
        "siblings sit outside the Lake globs and cannot import one another. " +
        "The previous version wrote the instance binder anyway; " +
        "`autoImplicit` turned `ObservableMTC` into an auto-bound variable " +
        "and the elaborator rejected it (`invalid binder annotation, type " +
        "is not a class instance ?m.5`). That error was masking a second " +
        "defect: the old theorem concluded the definition's own " +
        "`braiding_nonsymmetric` field and proved it by projecting that " +
        "field -- the self-assuming shape AGENTS.md ss3b-cond item 5 " +
        "forbids -- and it was not the .md claim, which is non-factoring " +
        "through `B_n ->> S_n`.",
    },
  ],
});
