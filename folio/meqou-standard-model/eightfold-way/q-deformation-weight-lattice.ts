import { remark } from "../../schema/builders";

/**
 * What q-deformation does and does not do to the weight lattice.
 *
 * Key result from the dialog assessment: the root datum (Cartan matrix,
 * root angles, Weyl group) is an INPUT to the Drinfeld–Jimbo quantization
 * functor, so it is q-independent. What q deforms is the representation
 * category (R-matrices, braiding, quantum dimensions).
 *
 * ANTI-FITTING: This block corrects a specific error (the "two 2s"
 * conflation) and prevents future occurrences. The q-independence of the
 * weight multiplicities is prop:quantum-weight-multiplicities (Lean);
 * WeylInvarianceQDeformation.lean proves the arithmetic of the separation.
 */
export default remark({
  label: "rem:q-deformation-weight-lattice",
  title: "The $q$-deformation and the invariance of the root datum",
  interprets: "meqou-foundations:prop:a2-from-three-strands",
  uses: [
    "meqou-foundations:prop:a2-from-three-strands",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
    "meqou-foundations:prop:quantum-group-weight-multiplicities",
    "prop:quantum-modules-no-symmetry",
  ],
  cites: ["knutson-tao1999"],
  // The ref now names a DECLARATION, not the module.
  // `cartan_fixed_while_qSerre_moves` is the conjunction the file's own
  // docstring calls "the file's actual claim" — the Cartan datum constant in
  // q, the Serre coefficient demonstrably not (witnessed at q = 2) — which is
  // exactly this block's "two 2s" separation. The
  // q-independence of the weight multiplicities is a separate theorem,
  // prop:quantum-weight-multiplicities.
  lean: {
    ref: "qou:QOU.Eightfold.WeylInvarianceQDeformation.cartan_fixed_while_qSerre_moves",
  },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_mdmu_weakisospin_psl27_probe.py",
    witness:
      "computations/eightfold_way/eightfold-mdmu-weakisospin-psl27.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Correction. The bullet on weight multiplicities said that for generic $q$ the category $\\mathrm{Rep}\\,\\mathcal{U}_q(\\mathfrak{g})$ is tensor-equivalent to $\\mathrm{Rep}\\,\\mathfrak{g}$. This is false: `QuantumWeight.not_tensor_equivalent` (`MathlibExt/QuantumCasimir/NotSymmetric.lean`) shows that the modules of the quantum group have no symmetry, for every type and over every nontrivial commutative ring in which the $q_i - q_i^{-1}$ and the $q$-integers are units. What does hold is the equality of weight and tensor product multiplicities, proved in Lean for `prop:quantum-weight-multiplicities`; the paragraphs headed Pending and standard are replaced accordingly. The notes of 2026-11-20 and 2026-08-08 below, which call the $q$-independence of the weights cited, are superseded." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **What is $q$-independent — machine-checked.**\nThe following are proved in\n`QOU/EightfoldWay/WeylInvarianceQDeformation.lean`:\n\n**What the Lean does not establish.**\nThat Drinfeld--Jimbo quantisation leaves the root datum invariant is a\ntheorem of Lusztig/Kashiwara, cited here and *not* formalised in this\ncorpus; it belongs to the \"standard, but not formalised\" list below, not\nto the machine-checked list above.  What is machine-checked is the\n\n**What is $q$-independent — standard, but not formalised here.**\nThese follow from the Drinfeld--Jimbo construction and are cited here, not\nmachine-checked:" },
    {
      kind: "refined-framing",
      date: "2026-08-08",
      body:
        "The machine-checked list previously included " +
        "`cartanMatrix_A2_q_independent`, cited as proving that the Cartan " +
        "datum is q-independent. That declaration asserted only " +
        "`cartanMatrix_A2 = cartanMatrix_A2 := rfl`, with its `R, q₁, q₂` " +
        "binders unused, so it said nothing about q; and its file did not " +
        "compile (two `No goals to be solved` errors). Both were repaired " +
        "on PR #4727 — the file is now `lean`-direct exit 0, sorry-free, " +
        "and the contentful half of the separation (`qSerre_not_constant`, " +
        "witnessed at q = 2) was added. The mathematics is unchanged: " +
        "q-independence of the root datum is a standard Drinfeld–Jimbo " +
        "result, correctly cited, and only the evidence line was wrong. " +
        "See docs/audits/2026-08-08-weyl-invariance-file-repair.md.",
      see: "docs/audits/2026-08-08-weyl-invariance-file-repair.md",
    },
  ],
});
