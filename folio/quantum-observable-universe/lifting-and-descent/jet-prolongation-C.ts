import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:jet-prolongation-C",
  lean: { ref: "qou:MathlibExt.DerivationConnection.jet_prolongation_metric",
    validation: "not_checked",
  },
  title: "Archimedean realisation of jet prolongation",
  tags: ["archimedean", "jet-bundle"],
  uses: ["prop:jet-prolongation", "ex:c-quantum-observable-universe"],
  cites: ["kobayashi1963"],
  tracking: ["qou-k6ch"],
  proofs: ["prf:jet-prolongation-C"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner card 2026-12-11 (\"Formalise core, cite Kobayashi–Nomizu\"). The Lean declaration `MathlibExt.DerivationConnection.jet_prolongation_metric` (module `MathlibExt.DerivationConnection`) proves the algebraic core over a commutative ring with a derivation: direct sums and tensor products of Leibniz connections are connections, and they preserve $g_1 \\oplus g_2$ and $g_1 \\otimes g_2$ when the factors preserve $g_1$, $g_2$; hence $\\nabla'$ preserves $g \\oplus (h \\otimes g)$. The jet splitting, metric compatibility of $\\nabla^A$ and of the Levi-Civita connection, and the reduction to orthonormal frames are argued in the narrative proof; the reduction is a granted standard fact cited to Kobayashi–Nomizu Vol. I without a verified proposition number. Bean qou-k6ch tracks the precise locator and its Lean formalisation." },
    { kind: "caveat", date: "2026-12-11", body: "Hidden hypotheses made explicit in the statement (owner standing rule 2026-12-11): $\\mathcal{S}$ is a vector bundle associated with $P$, $G$ is compact, and $g$ is a $G$-invariant fibre metric. The reduction to $\\mathcal{S}'$ is stated as following from the cited correspondence between metric connections and connections on the orthonormal frame bundle." },
  ],
});
