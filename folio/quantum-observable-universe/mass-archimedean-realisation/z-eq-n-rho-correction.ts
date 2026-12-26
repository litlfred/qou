import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:z-eq-n-rho-correction",
  title:
    "Z=N aether-q correction to the Kashaev law",
  lean: {
    ref: "qou:BraidKnotOctonion.ZeqNRhoCorrection",
    validation: "not_checked",
  },
  uses: [
    "def:aether-parameter",
  ],
  cites: [],
  tags: [
    "tier:E",
    "binding-energy",
    "kashaev",
    "z-equals-n",
    "q-deformation",
    "rho-substrate",
    "1ppb",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Open conjecture, tracked by bean qou-o3qr (result-completeness case (b))." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. An empirical regularity; the Lean bindingEnergy is a free field. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** The Lean " +
        "`ZeqNRhoCorrection` compares the magnitude of the z-correction " +
        "against `Nρ` under ordering hypotheses over `ℝ`. A size comparison " +
        "between evaluated quantities has no generic-`CommRing` counterpart, " +
        "so the statement is necessarily post-wall; the algebraic objects it " +
        "compares are defined upstream.",
    },
    {
      kind: "status",
      body: "This conjecture is an **empirical regularity** at the $10^{-3}$\nprecision level — falsifiable by any single Z=N atom whose binding\ndeviates from the formula by more than $10^{-3}$. The natural\nfalsification target is **${}^{20}$Ne** ($n_\\alpha = 5$) once its native\nnon-α-cluster knot pairing is identified.\n\nA categorical derivation requires three lemmas:\n\n1. **L-1** (total-host-count): the Kashaev coefficient at finite $q$\n   is intrinsically $\\rho_{\\rm struct} + A - [A]_q$, with the\n   integer $\\rho_{\\rm struct}$ as its $q\\to 1$ limit. **Open** —\n   the proposed identification of $[A]_q$ as a Markov-trace\n   evaluation has not been written up yet.\n2. **L-2** (selective q-deformation): the Wedderburn-block\n   multiplicity $\\rho_{\\rm struct}$ is q-independent on the generic\n   locus. **Essentially classical** — proof sketch deferred to a\n   follow-up audit.\n3. **L-3** (Z=N decoupling): the isospin-asymmetry correction\n   $\\delta_{\\rm asym}(Z, N)$ vanishes at $Z = N$. Should follow from\n   the Z$\\leftrightarrow$N substrate symmetry; **tractable**.\n\nThis block is the **conjectural form**; downstream theorems consume\nit via the Lean class\n`QOU.BraidKnot.ZeqNRhoCorrection` (resolved via the `lean.ref` field on this block; the `.lean` source lives at `folio/quantum-observable-universe/lean/QOU/BraidKnot/ZeqNRhoCorrection.lean`) per\nthe conditional-class policy of\n[AGENTS.md §3b](../../../AGENTS.md).",
    },
  ],
});
