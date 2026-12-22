import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-labels",
  provedIn: { cite: "kassel1995", locator: "Ch. VI (simple U_q(sl(2))-modules, q not a root of unity); Ch. V for q = 1" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "`UqSl2Mod.spin_labels` proves the classification for $U_q(\\mathfrak{sl}_2)$, $q$ not a root of unity, and for $\\mathfrak{sl}_2$ at $q = 1$, and `prf:spin-labels` writes the argument out. `provedIn` stays for the one step still cited: at $q = 1$, the passage from representations of $\\mathrm{SU}(2)$ to modules over $\\mathfrak{sl}_2\\mathbb{C}$. Tracked in bean qou-su2p." },
    { kind: "note", date: "2026-12-22", body: "Owner card tap 2026-12-22 \"Background only: unlink it\": thm:su2-emergence is removed from uses[]. The statement assumes C ≃ Rep(SU_q(2)) outright and cites SU(2) emergence only as a comparison (the prose link stays), so the rank-naturality conjecture behind thm:su2-emergence is not an input here. Before this, the editorial edge carried that conjecture's cone into 84 downstream results whose own Lean is unconditional (bean qou-y3x4 triage)." },
    { kind: "note", date: "2026-12-15", body: "Owner tap 2026-12-15 \"A: both, build U_q layer\": lean.ref now points at UqSl2Mod.spin_labels, which proves the classification exactly as cited, in both settings, over a field 𝕜. At q = 1 and char 𝕜 = 0 (Kassel Ch. V): a simple finite-dimensional sl₂-module is isomorphic to V(N) with N + 1 its dimension, and each V(N) is simple (MathlibExt/Sl2Classification.lean). For q not a root of unity (Kassel Ch. VI): a simple finite-dimensional U_q(sl₂)-module is isomorphic to V_{ε,n} with ε = ±1 and n + 1 its dimension, and each V_{ε,n} is simple; the type-1 modules are the V_{1,n} (MathlibExt/UqSl2Classification.lean, on the ring-first layer MathlibExt/UqSl2Modules.lean). No new axioms. The block stays cited; the hypothesis C ≃ Rep(SU_q(2)) is still a hypothesis." },
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c) names the source of the classification only: the simple finite-dimensional type-1 U_q(sl(2))-modules for q not a root of unity are the V_j of dimension 2j + 1 (Kassel, Ch. VI; Ch. V for U(sl(2)) at q = 1). Locator checked against the Springer chapter abstracts (Ch. VI: \"we classify the simple finite-dimensional modules of U_q\"); no finer theorem number could be confirmed. The equivalence C ≃ Rep(SU_q(2)) is a hypothesis of the statement (thm:su2-emergence gives only G ⊆ SU(2)), and the identifications V = V_{1/2}, Ad(A) ≅ V_1 are derived in prf:spin-labels from the classification and the Clebsch--Gordan rule, with the dimension bookkeeping checked by the Lean spin_labels." },
    { kind: "note", date: "2026-12-01", body: "Owner card answer 2026-12-01 \"authorNote only (Rec.)\" (relayed by the M_tower lead): the fibre dimensions dim τ(V_j) = 2j + 1 rest on prop:transcription-fibre-rank-two (rank two from unitarity + Bichon–De Rijdt–Vaes) under the dagger hypothesis of lem:su2-emergence-dagger-unitarity. Recorded here only, because that proposition sits after q is introduced (sec:aether-parameter), and a prose link would point forward. No status or value change." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-15: the ref now points at UqSl2Mod.spin_labels, which proves the classification of the simple modules at q = 1 and for q not a root of unity.) The Lean declaration SpinDecomposition is a structure recording a spin labelling of simple objects as data, and the file proves the dimensions $1, 2, 3$ of $V_0, V_{1/2}, V_1$; the classification of the simple objects of $\\mathbf{C} \\simeq \\mathrm{Rep}(\\mathrm{SU}_q(2))$ by spin is not formalised." },
  ],
  title: "Spin labels and the fundamental object",
  lean: { ref: "qou:UqSl2Mod.spin_labels",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:spin-labels"],
  examples: ["ex:spin-labels-su2"],
  tags: ["spin", "gauge-group"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/spin-labels-0.svg", blockIndex: 0, hash: "f9419c99c793" },
  ],

});
