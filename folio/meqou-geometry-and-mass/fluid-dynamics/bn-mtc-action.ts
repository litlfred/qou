import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bn-mtc-action",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.braid_action_every_item", validation: "leanok" },
  title: "Braid group action on $\\mathbf{V}^{\\otimes n}$ does not factor through $S_n$",
  tags: ["braid-group", "mtc", "anyons", "fractional-statistics"],
  uses: ["def:observable-mtc"],
  cites: ["kitaev2006", "kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.braid_action_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-22", body: "`lean.ref` is `braidAut_factors_iff_of_semisimple` (`lean/BraidKnotOctonion/BraidActionSemisimple.lean`): in a braided category that is semisimple (monomorphisms split) with simple unit, for a non-zero object with a dual and any number of strands at least two, the braid action factors through the symmetric group if and only if $c_{\\mathbf{V},\\mathbf{V}}^2 = \\mathrm{id}$. The retract hypothesis of the note below is now proved from the zig-zag identity, and `provedIn` and `tracking` are removed. That $\\mathbf{C}_{\\mathrm{any}}(N)$ is a ribbon fusion category is part of its definition. Bean qou-d6of." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` now points at `braidAut_factors_iff` (`HeckeTemperleyLieb/BraidedTensorPowerAction.lean`), which covers every $n$. In any braided monoidal category, `braidAut` is the homomorphism $B_{n} \\to \\mathrm{Aut}(\\mathbf{V}^{\\otimes n})$ with $\\sigma_i \\mapsto \\mathrm{id} \\otimes c_{\\mathbf{V},\\mathbf{V}} \\otimes \\mathrm{id}$, and for $n \\geq 2$ it factors through $S_n$ if and only if $c_{\\mathbf{V},\\mathbf{V}}^2 = \\mathrm{id}$, provided $\\mathbf{1}$ is a retract of $\\mathbf{V} \\otimes \\mathbf{W}$ for some $\\mathbf{W}$. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. The Lean tensor power is right-nested and ends in the unit object. Not formalised: that a simple object of $\\mathbf{C}_{\\mathrm{any}}(N)$ satisfies the retract hypothesis (its quantum dimension is non-zero). Bean qou-d6of. This supersedes the $n = 2$ scope in the older notes below.",
    },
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
