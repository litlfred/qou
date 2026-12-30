import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:root-of-unity-truncation",
  lean: { ref: "qou:QOU.FluidDynamics.root_of_unity_truncation_conditional", validation: "not_checked" },
  title:
    "Representation-theoretic truncation at roots of unity and the $q = 1$ accumulation",
  uses: ["conj:vorticity-lower-bound", "meqou-foundations:prop:q-laplacian-spectral-tower", "prop:observable-mtc-verlinde"],
  cites: ["verlinde1988"],
  tags: [
    "root-of-unity",
    "truncation",
    "verlinde",
    "modular-tensor-category",
    "regularity",
    "accumulation-point",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The Verlinde formula in regime 2 read $N_{ij}^k = \\int_0^1 S_{ik}S_{jk}/S_{0k}\\,dk$. The label $k$ runs over a finite set, and the inverse of $S$ was missing. It is now the finite sum of `prop:observable-mtc-verlinde`, which is proved in Lean.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-28",
      body:
        "Relabelled from proposition to conjecture (owner Lean ruling 2026-11-28: only Lean with a human semantic equivalent counts as proved). The statement is downstream of conj:vorticity-lower-bound and its Lean is a def assembling two Prop fields of a context class (core_bound, blowup_iff_coreBounded), a self-assuming projection. Content kept as a documented open item; label renamed from prop: to conj:.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Levi reading withdrawn by owner decision (PR #7747, bean qou-fm7s, option 1: re-scope " +
        "files still stating the withdrawn Levi branch (A); this block was missed by the earlier " +
        "scan). The boxed equivalence read \"NS blows up ⟺ Levi form stays non-degenerate at " +
        "collision ⟺ κ(t) = O(1)\"; the middle term is removed. The paragraph identifying κ(t)² " +
        "with the Levi condition number λ_max/λ_min is replaced by a withdrawal note. Old text, " +
        "verbatim: \"The explicit [Levi form condition number](#def:levi-form-defect) governing the vortex core rigidly evaluates to $\\lambda_{\\max}/\\lambda_{\\min}$, perfectly equating to $\\kappa(t)^2$. The underlying contact structure mathematically degenerates (flipping completely integrable) exactly if and only if $\\lambda_{\\min} \\to 0$, driving $\\kappa(t) \\to \\infty$. This establishes the boxed equivalence stated above.\" Reason: in dimension 3 the Levi datum is the single scalar ξ·curl ξ " +
        "(prop:core-levi-form) and branch (A) is refuted by a Beltrami solution " +
        "(conj:levi-degeneracy). The remaining equivalence NS blows up ⟺ κ(t) = O(1) is unchanged " +
        "and stays conditional on the listed conjectures. Lean: the field leviNonDegenerate is " +
        "replaced by coreBounded in both encodings.",
      see: "conj:levi-degeneracy",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This establishes exactly the [regularity breakdown](#conj:regularity-breakdown) regime." },
  ],
});
