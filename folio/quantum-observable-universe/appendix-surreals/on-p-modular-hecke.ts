import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:on-p-modular-hecke",
  title:
    "Modular Hecke at $q = \\zeta_p$ corresponds to nimber surreals $\\mathbf{On}_p$",
  lean: { ref: "qou:QOU.AppendixSurreals.OnPModularHecke", validation: "stub" },
  tags: [
    "archimedean-bridge",
    "tier:P",
    "surreal-numbers",
    "characteristic-p",
    "nimbers",
    "modular-hecke",
    "kazhdan-lusztig",
    "root-of-unity",
    "p-ary-fusion",
    "open-problem",
  ],
  uses: [
    "prop:hoefsmit-is-surreal-construction",
    "rem:algebraic-core-survives",
  ],
  cites: ["conway1976", "gonshor1986", "ehrlich2012"],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): false as stated.** At $n=1$ there is one cell and $p\\ge 2$ nimbers (Lean `QOU.ConjectureAudit.ChunkS.no_cell_nimber_bijection_n1`). The worked case is wrong: the left KL cells of $S_3$ are $\\{e\\}, \\{s_1, s_2s_1\\}, \\{s_2, s_1s_2\\}, \\{w_0\\}$ (two-sided: $\\{e\\}$, $\\{w_0\\}$, the middle four); neither 3 nor 4 is $2^3$. $\\bigcup_k \\mathbb{F}_{2^{2^k}}$ is the finite nimbers, not $\\mathbf{On}_2$; mex nim-addition always has characteristic 2. Kept as a record; see docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "status",
      body: "**Open**. The conjecture is harder than its char-0 counterpart\nbecause:\n\n1. Mathlib's nimber-arithmetic library is even less developed\n than its surreal library.\n2. Modular Hecke combinatorics requires Kazhdan--Lusztig cell\n theory, also under-developed in formalisation.\n3. The $p$-ary sign-sequence-to-nimber map is not as \n recursive as Conway's binary case.\n\nA first goal would be to verify the conjecture for $H_3(\\zeta_2)$\n(the simplest non-trivial case) by hand: KL cells of $H_3$ at $q\n= -1$ should match the first few elements of $\\mathbf{On}_2$.",
    },
  ],
});
