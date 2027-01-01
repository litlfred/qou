import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:root-of-unity-truncation",
  renamedFrom: ["conj:root-of-unity-truncation"],
  title:
    "Truncation of the representation category at roots of unity",
  uses: ["meqou-foundations:prop:q-laplacian-spectral-tower", "prop:observable-mtc-modular", "prop:observable-mtc-verlinde", "meqou-foundations:def:aether-parameter"],
  provedIn: {
    cite: "bakalovkirillov2001",
    locator:
      "Ch. 3, Sec. 3.3: at q = e^{i pi/kappa} the semisimplified category of tilting modules of U_q(sl_2) is modular, with simple objects V_0, ..., V_{kappa-2} (highest weight lambda, dimension lambda + 1), and its fusion is given by the Verlinde formula; see also Kirby-Melvin 1991, Sec. 1-4, and Reshetikhin-Turaev. Lean: bean qou-rt7k",
  },
  cites: ["verlinde1988", "reshetikhin-turaev1990", "kirbymelvin1991", "bakalovkirillov2001"],
  tags: [
    "root-of-unity",
    "truncation",
    "verlinde",
    "modular-tensor-category",
    "regularity",
    "accumulation-point",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> proposition (cited) on the owner card tap 2027-01-01 19:27:13Z, \"Yes, seven; N46 one waits\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPyPu1Uriaj5NtVuDurG8f2), under the one-rule relabelling of the same day; old text in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-mass-loose/`: the truncation at roots of unity is a known fact (Reshetikhin-Turaev, Kirby-Melvin, Bakalov-Kirillov; Verlinde), cited with the two propositions already on the page. The vortex-collision part (finite-mode bound, aspect-ratio regimes, the singularity iff kappa(t) = O(1)), resting on six conjectures, moved to rem:root-of-unity-truncation-fluid-reading. The Lean stub root_of_unity_truncation_conditional (not_checked) is no longer referenced; its file is unchanged. No number changed." },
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
