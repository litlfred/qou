import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:jet-prolongation-C",
  lean: { ref: "qou:MathlibExt.DerivationConnection.jet_prolongation_frameConnection",
    validation: "not_checked",
  },
  title: "Archimedean realisation of jet prolongation",
  tags: ["archimedean", "jet-bundle"],
  uses: ["prop:jet-prolongation", "ex:c-quantum-observable-universe"],
  cites: ["kobayashi1963"],
  tracking: ["qou-k6ch"],
  proofs: ["prf:jet-prolongation-C"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Metric corrected (owner card 2026-12-22, \"Open PR, correct the metric\"; bean qou-k6ch). The statement took $g_M$ to be induced on $M$ by the fibre metric $g$, which an inner product on the fibres of $\\mathcal{S}$ does not determine. It is now a chosen Riemannian metric on $M$, and the data are $(A, g, g_M)$. This matches the Lean theorem, whose two metric connections are independent hypotheses. The fibre metric is said to come from one inner product on the typical fibre, because a metric invariant only fibre by fibre may be rescaled by a function on $M$, and $\\nabla^A$ does not preserve such a rescaling. The Lean takes any metric connection on $T$; that $\\nabla^g$ is the torsion-free one is not used. The extension of $A'$ to the full frame bundle $P'$ is argued only in the proof." },
    { kind: "status", date: "2026-12-22", body: "Reduction to orthonormal frames formalised (bean qou-k6ch). `metricConnectionEquiv` (module `MathlibExt.MetricConnectionFrames`) is the bijection between covariant derivatives preserving a fibre metric and connections on the orthonormal frames, given as skew-valued local forms with the gauge rule; `jet_prolongation_frameConnection` applies it to $\\nabla'$; `jetSplitting` is the algebraic form of the splitting $j^1 s \\mapsto (s, \\nabla^A s)$, for jets modelled on Kähler differentials; the smooth case is argued in the proof, and it is not linked in Lean to `jet_prolongation_frameConnection`. The setting is an open set over which the bundle has an orthonormal frame, with a commutative ring for its functions; the gluing over a cover is the frame-change rule, argued in the proof. That $\\nabla^A$ preserves $g$ and that the Levi-Civita connection preserves $g_M^{-1}$ are hypotheses of the Lean theorem and are argued in the proof. No proposition number of Kobayashi--Nomizu is recorded, since the book was not available to check. This supersedes the 2026-12-11 status note where they differ." },
    { kind: "status", date: "2026-12-11", body: "Owner card 2026-12-11 (\"Formalise core, cite Kobayashi–Nomizu\"). The Lean declaration `MathlibExt.DerivationConnection.jet_prolongation_metric` (module `MathlibExt.DerivationConnection`) proves the algebraic core over a commutative ring with a derivation: direct sums and tensor products of Leibniz connections are connections, and they preserve $g_1 \\oplus g_2$ and $g_1 \\otimes g_2$ when the factors preserve $g_1$, $g_2$; hence $\\nabla'$ preserves $g \\oplus (h \\otimes g)$. The jet splitting, metric compatibility of $\\nabla^A$ and of the Levi-Civita connection, and the reduction to orthonormal frames are argued in the narrative proof; the reduction is a granted standard fact cited to Kobayashi–Nomizu Vol. I without a verified proposition number. Bean qou-k6ch tracks the precise locator and its Lean formalisation." },
    { kind: "caveat", date: "2026-12-11", body: "Hidden hypotheses made explicit in the statement (owner standing rule 2026-12-11): $\\mathcal{S}$ is a vector bundle associated with $P$, $G$ is compact, and $g$ is a $G$-invariant fibre metric (superseded 2026-12-22: $g$ is induced by one $G$-invariant inner product on the typical fibre). The reduction to $\\mathcal{S}'$ is stated as following from the cited correspondence between metric connections and connections on the orthonormal frame bundle." },
  ],
});
