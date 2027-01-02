import { proposition } from "../../schema/builders";

/**
 * Meson octet from tensor decomposition 3 ⊗ 3̄ = 8 ⊕ 1.
 *
 * Derives the meson multiplet structure from the ⊗_K product of
 * flavor triplet and antitriplet. The 8 mesons sit at the vertices
 * and edges of the hexagonal weight lattice; the singlet η′ sits
 * at the origin.
 *
 * ANTI-FITTING: Pure representation theory of SU(3) / A₂.
 * The physics identification (π, K, η, η′) is stated as a
 * dictionary entry, not as an input to the derivation.
 */
export default proposition({
  label: "prop:meson-octet-decomposition",
  title: "The meson octet via $\\mathbf{3} \\otimes \\bar{\\mathbf{3}}$",
  // rem:flavor-charge-assignments dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: ["meqou-foundations:prop:a2-from-three-strands"],
  cites: ["fulton-harris1991"],
  // Lean backs the splitting (idempotents, any linear category over a
  // commutative ring), rank ker e = n^2 - 1, and irreducibility for SL(V) over a
  // commutative ring, SU(n) over C, and U_q(sl_n) over a commutative ring. The weight table
  // is narrative.
  lean: { ref: "qou:QOU.Eightfold.MesonOctet.meson_octet_decomposition" },
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Stated for every rank n, with the octet as n = 3 (owner card tap 2027-01-01 21:40:14Z, \"Yes, both steps\"). `meson_octet_decomposition` is restated for every n in the same way; the real case uses `qInt_succ_ne_zero_real`. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
    { kind: "note", date: "2026-12-23", body: "Item 3 is stronger than before: `meson_octet` (`MathlibExt/QuantumVectorModule.lean`, `MathlibExt/QuantumAdjointModule.lean`) classifies all submodules of $V \\otimes V^*$ under $U_q(\\mathfrak{sl}_n)$ over a commutative ring in which $q$ and $[n]_q$ are units, with no condition on the order of $q$ (issue #18273, owner card, DR-1856). `quantum_octet` stays as the version for the adjoint action on $\\operatorname{End} V$." },
    { kind: "note", date: "2026-12-23", body: "Irreducibility of the octet is proved in Lean: `special_stable_iff` and `finrank_ker_trace` (`MathlibExt/AdjointUnits.lean`, any finite free module over a commutative ring whose rank is a unit), `special_unitary_irreducible` (`MathlibExt/AdjointUnitary.lean`, any finite-dimensional complex inner product space), `quantum_stable_iff`, `quantum_irreducible` and `finrank_ker_qtr` (`MathlibExt/AdjointQuantum.lean`, every $n$). `meson_octet_decomposition` bundles them at $n = 3$ with the idempotent splitting, now over a commutative ring. The adjoint action is written with the generators in the vector representation; that these operators satisfy the relations of $U_q(\\mathfrak{sl}_3)$ is `QOU.EightfoldWay.UqSl3FundamentalGenerators`. This supersedes the older notes below that call irreducibility cited." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): cited; its Lean statement is pending. | The machine-checked part is the idempotent algebra of the | table below are the narrative argument of the proof, not formalised." },
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): the italic headline asserted $\\mathbf{3} \\otimes \\bar{\\mathbf{3}} = \\mathbf{8} \\oplus \\mathbf{1}$ unscoped, while `meson_octet_splitting` proves the idempotent algebra and the numeral $9 = 8 + 1$ with `adjointDim` defined as $N^2 - 1$. The headline now states the canonical splitting $\\operatorname{im} c \\oplus \\ker e$ of dimensions $1$ and $8$ and marks irreducibility as the cited classical decomposition (fulton-harris1991); a Scope note says $\\dim \\ker e = 8$ and the weight table are narrative, not Lean. Proof now says the rank--nullity step is not formalised. Lean that would close the gap: finrank of the kernel of the trace on $3 \\times 3$ matrices equals $8$." },
    { kind: "note", date: "2026-12-07", body: "The Lean ref now points to `QOU.Eightfold.MesonOctet.meson_octet_splitting`, which bundles the canonical trace splitting (complementary idempotents through coevaluation and killed by evaluation, from `QOU.Eightfold.TraceSplitting`), $[3]_q \\neq 0$ for real $q \\neq 0$, and $9 = 8 + 1$. The previous ref `meson_octet_at_three` checked only the dimension count. Irreducibility of the octet is not formalised." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: triple since the 2026-12-05 owner ruling, or" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The idempotent algebra is formalised for any $k$-linear category:\n\nThe Lean does not\nprove that the octet is irreducible, and it does not construct" },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "The QOU realization paragraph previously called 3⊗3̄ a Clebsch–Gordan decomposition of H₃(q) Specht modules. H₃(q) is not a Hopf algebra, so its modules carry no tensor product, and its Specht modules have dimensions 1, 2, 1; it acts on V^{⊗3} (the baryon side), not on V⊗V*. The paragraph now uses the rigid-category trace splitting in Rep U_q(sl₃): singlet = image of coevaluation, octet = kernel of evaluation, projector coev∘ev/[3]_q. The idempotent algebra is proved sorry-free for any k-linear category in `QOU.Eightfold.TraceSplitting` (proj_idem, coproj_idem, proj_add_coproj, coev_comp_coproj, coproj_comp_ev, qint_three_ne_zero). That file does not construct U_q(sl₃), does not supply the pivotal structure, and does not prove the octet irreducible.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): As noted in\n[the Schur--Weyl proposition](#prop:schur-weyl-eightfold), the $N = 3$ question is" },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Umbrella wiring (`qou-8fw2`, `qou-8fl1`): both `QOU.EightfoldWay.MesonOctetTracelessSplit` (`traceless_add_scalar`, `trace_tracelessPart`, `scalar_coeff_unique`, `traceless_scalar_disjoint`, `meson_split_dims`) and `QOU.Eightfold.TraceSplitting` (`proj_idem`, `coproj_idem`, `proj_add_coproj`, `qint_three_ne_zero`) are now wired into `QOU.lean` alongside the sibling `meson-octet-decomposition.lean`.",
    },
  ],
});
