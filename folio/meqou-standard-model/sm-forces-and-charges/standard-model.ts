import { definition } from "../../schema/builders";

export default definition({
  label: "def:standard-model",
  title: "The Standard Model",
  defines: ["standard-model", "sm-matter-object", "sm-generation", "weak-force", "strong-force", "hypercharge-force"],
  tags: ["sector", "force", "weak", "strong", "hypercharge", "axioms"],
  lean: { ref: "qou:QOU.StandardModel.BoundAxioms", validation: "leanok" },
  uses: [
    "meqou-foundations:def:quantum-universe",
    "meqou-foundations:def:quantum-universe-model",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:rigid-monoidal-category",
    "meqou-foundations:def:fundamental-object",
    "meqou-foundations:def:strand-force",
    "meqou-foundations:def:strand-degree",
    "meqou-foundations:def:hecke-strand",
    "meqou-foundations:def:coherent-strands",
    "meqou-foundations:def:bound-to-a-line",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:strand-sector",
    "meqou-foundations:def:independent-strands",
    "meqou-foundations:def:elementary-strand",
    "meqou-foundations:def:exterior-states-of-a-sum",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, on adding to S1 the sentence 'In addition, V and W are bound to L with the charges y and x. This clause is an assumption of this paper.' and changing the pages that say the opposite: \"Yes, land it (Recommended)\". S1 gains the sentence that V and W are bound to L with the charges y and x. Owner 2027-01-02, as relayed by the swarm manager: \"change SM axioms so V and W bound to L. where does that get us?\". Lean: BoundAxioms in QOU/StandardModel/BoundToLine.lean extends Axioms by this clause; theorems stated for Axioms hold without it." },
    { kind: "status", date: "2027-01-01", body: "The one-q sentence of S0 now reads \"V and W are coherent: one q, the aether deformation parameter, serves for both crossings\" by the owner tap \"Yes, call them coherent\" (21:28:27 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQM4m34bF9gsMDS55xUrqL4U3). Same content: prop:coherent-strands, item 4. Lean: Axioms.coherent_one_q in QOU/StandardModel/CoherentStrands.lean." },
    { kind: "status", date: "2027-01-01", body: "S0 gained the sentence that V and W have the same q by the owner tap \"Yes, one q in S0\" (20:56 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQMREyd8B5aCB7pahR21YUxVW). Lean: the field one_q of QOU.StandardModel.Axioms (HasTwoEigenvaluesAt with one q for V and W) replaces the two separate fields, which are now the theorems Axioms.twoEigenvalues_two and Axioms.twoEigenvalues_three. Model: oneQDatum (q = s^6 for both strands) in QOU/StandardModel/StandardModelOfDatum.lean. That the rest of S0 does not give one q: split_with_two_q. Audit docs/audits/2027-01-01-one-q-for-v-and-w.md." },
    { kind: "status", date: "2026-12-31", body: "Restated cleanly with def:hecke-strand factored out to Vol 0 and bare QOU (W0+W1) decoupled from the degree-2 strand so S0 introduces (V, W, L) uniformly without redundancy. Separated S0–S2 axioms from Immediate consequences and Physical identification; formally anchored sm-matter-object (M) and sm-generation (G)." },
    { kind: "status", date: "2026-12-30", body: "Lean: QOU.StandardModel.Axioms (QOU/StandardModel/StandardModelComplete.lean) formalizes the pre-transcription braided-monoidal projection of S0 (SplitStrands together with twoEigenvalues_two : HasTwoEigenvalues a V 2 and twoEigenvalues_three : HasTwoEigenvalues b W 3), S1 (charged, antimatter, and matter_generations : ∀ g : Fin nGen, IsGeneration a b L L' V W x y (generations g) using signed powers linePower L L'), and S2 (three_generations : nGen = 3 sharing the same strands and charges), with consequences Axioms.complete, Axioms.two_eigenvalues_duality_and_scale, and Axioms.three_generations_complete (prop:sm-three-generations-complete). Scope caveats: (1) QOU.StandardModel.Axioms stays pre-transcription (no fibre functor to ModuleCat R): the ambient quantum observable universe and crossing-preserving transcription of the preamble, together with the fibre-functor FundamentalStrand axioms N0, N1, N2, W2, W3 of def:fundamental-object and the resulting exterior-level fibre ranks 1, 2, 1 and 1, 3, 3, 1, are formalized separately in MathlibExt/NoetherAxioms.lean (NoetherAxioms.exterior_ranks_of_degree_two, NoetherAxioms.exterior_ranks_of_degree_three); (2) Both Generated (\"every object with a dual is built from the three strands\") and the preamble force carriers (cV : Carrier V V') (cW : Carrier W W') are excluded from Axioms and passed as hypotheses to Axioms.complete; (3) S1 is encoded after prop:exterior-states-of-a-sum splitting via IsGeneration across all 12 positions of Fin 4 × Fin 3 together with the combinatorial grid matching antimatter (kind/dualKind), while categorical volume duality V' ≅ Λ¹ V and W' ≅ Λ² W is derived in Axioms.two_eigenvalues_duality_and_scale under scalar faithfulness on 𝟙_ C and a compatible Loop; (4) A joint Lean model instantiating V, W and L simultaneously is tracked in qou-vwl3. Bean qou-sm3f." },
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Replaces def:standard-model-sectors and the table rem:sm-fc-assumptions, both retired to fsh-guts. Degree 3 for W stands in S0 by the owner tap \"Say it in S0\" (17:36 UTC); S1 has the short form \"the even part of the exterior states of W + V\" by the owner tap \"Yes, use the short S1\" (17:45 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQM1QwrS7z6E1m4VjEDaGWPFL), and the splitting is prop:exterior-states-of-a-sum (MathlibExt/ExteriorStatesOfASum.lean). \"Bigger than V\" left S0 with the owner tap \"Yes, use these three\" (17:57 UTC). The two-eigenvalue clause is the owner message of 18:11 UTC (cmsg_01CLiYvjTLE97k3bqmy2GDQMERYKFL3dbnf8mDwpRWxTQN, \"SM axioms assume non-elliptics\"); the wording for V and W is the owner tap \"V and W: two eigenvalues\" (18:18 UTC, cmsg_01CLiYvjTLE97k3bqmy2GDQMKs7SXzy2RDyhdv5upt8Y8A), stated directly because a crossing can have three eigenvalues without being elliptic. Epic qou-x2v3." },
  ],
});
