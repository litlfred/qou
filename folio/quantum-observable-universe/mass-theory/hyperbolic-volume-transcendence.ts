import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:hyperbolic-volume-transcendence",
  title: "Algebraic independence of QOU hyperbolic volumes",
  tags: [
    "tier:famous",
    "hyperbolic-volume",
    "transcendence",
    "algebraic-independence",
    "bloch-wigner",
    "open-problem",
  ],
  uses: [],
  lean: { ref: "qou:QOU.Archimedean.VolumeTripleAlgebraicallyIndependent",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The consumers of the refuted class now use this conjecture (bean qou-glnk). `QOU/Transcendental/MassTheory/VolumeTriple/` proves: the cubic z³ − z² + 1 has exactly one root in the upper half plane, so the conjecture is about three definite numbers, the same ones as in `conj:borel-zagier-qou-volumes` and `conj:single-volume-irrationality` (`volumeTriple_iff`); it implies that each volume is transcendental (`transcendental_volumes`), and it implies both of those conjectures (`qouVolumesLinIndep`, `qouVolumesIrrational`). The theorems conditional on the Grothendieck period conjecture and the jet-order reduction are restated for the same three numbers." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former QOU-identity cell of the 4_1 row: \"Higgs boson\"." },
    { kind: "caveat", date: "2026-11-28", body: "Conjecture audit M1: the former Lean carrier `HyperbolicVolumeIndependence` was false. It is stated for `vol_4_1` and `vol_5_2`, which are decimal literals and hence rational, so it refutes itself; so do `SingleVolumeIrrational` and `BorelZagierQOU`. The refutations are proved in `QOU/Transcendental/MassTheory/VolumeIndependenceAudit.lean`, and the block now points at `VolumeTripleAlgebraicallyIndependent`, which uses the symbolic volumes. Every theorem that takes `[HyperbolicVolumeIndependence]` as a hypothesis is vacuous until those consumers are moved.", see: "docs/audits/2026-11-28-conjecture-audit-M1.md" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean\nformalisation proves the structural half: the tower\ndecomposition, Chern--Simons faithfulness, and the downstream\nimplications (algebraic independence $\\Rightarrow$ Borel--Zagier\n$\\Rightarrow$ irrationality). The transcendence core is\naxiomatised as the Lean class `HyperbolicVolumeIndependence`. Following\nthe conditional-class convention, the downstream results remain conditionally rigorous." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): These include [single-volume irrationality](#conj:single-volume-irrationality)\n(no hyperbolic 3-manifold volume is known to be irrational), [Borel--Zagier](#conj:borel-zagier-qou-volumes), and the Kontsevich--Zagier and Grothendieck period conjectures." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The framework approaches the conjecture via two complementary, partial reductions. The deeper statement remains open. The sharper reduction is the\n[jet-order reduction](#conj:three-knot-jet-order-independence). It\nreplaces Grothendieck-period machinery with a finite\nper-order Gröbner--Shirshov independence computation. The skein engine\nexecutes this computation natively. This pairs with a single QOU-native surreal bridge lemma. This reduction converts an external problem into an incremental\nresearch target natively structured on the framework's jet-order filtration. The second reduction is the [transcendence shadow](#rem:yekutieli-transcendence-shadow). It\nreduces algebraic independence to the non-collapse of the brane tower\nand Nesterenko-type arithmetic control of the quantum dilogarithm.\nBoth paths relocate the difficulty. The structural half is\nproved: the tower\ndecomposition, Chern--Simons faithfulness, and the downstream\nimplications (algebraic independence $\\Rightarrow$ Borel--Zagier\n$\\Rightarrow$ irrationality). The transcendence core is\ntaken as an explicit hypothesis, and the downstream results are rigorous conditional on it." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): As the [formal-chain\nremark](#rem:formal-chain-transcendence) records," },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The framework operates strictly on the proved numerical\n[distinctness](#rem:knot-volumes-verification) of the three volumes. This distinctness suffices for all mass predictions." },
  ],
});
