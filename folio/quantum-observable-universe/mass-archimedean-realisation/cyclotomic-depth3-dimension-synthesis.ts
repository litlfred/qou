import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cyclotomic-depth3-dimension-synthesis",
  proofs: ["prf:cyclotomic-depth3-dimension-synthesis-sketch"],
  title:
    "Cyclotomic depth-3 dimension synthesis: $(K - 3)/2$ at every prime $K \\geq 5$",
  computation: {
    engine: "mpmath",
    script: "computations/cyclotomic_depth3_dimension_pslq.py",
    witness:
      "computations/cyclotomic-depth3-dimension-pslq.witness.json",
    status: "verified",
  },
  uses: ["conj:two-filtration-bridge-general", "prop:cyclotomic-dimension-upper-bound"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-23", body: "Bean qsb4: the equality was attributed to Beilinson's conjecture. For number fields the statement about the regulator lattice is Borel's theorem, and it does not give Q-linear independence of the individual values; the period conjecture predicts that. The conjectured number is unchanged. (Supersedes the attribution in the 2026-11-21 note.)" },
    { kind: "status", date: "2026-12-18", body: "Split (bean qou-skf0): the upper bound, for the real realisation (span of Re and Im of Li_n at the K-th roots modulo Q pi^n + Q zeta(n)), is now `prop:cyclotomic-dimension-upper-bound` with Lean. Missing step: Q-linear independence of the surviving right-parity values modulo that line, which is open." },
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "Demoted from proposition to conjecture (owner card, 2026-11-21, \"Prove and demote\"). " +
        "The equality needs a lower bound: that the surviving real (or imaginary) parts are " +
        "Q-linearly independent modulo the Tate and zeta lines. That is the open Beilinson / Zagier " +
        "conjecture for cyclotomic fields, not an unconditional result. The upper-bound counting " +
        "is kept as a sketch; the PSLQ witnesses at small K are evidence, not proof. The old " +
        "lean.ref named a declaration that does not exist and is removed.",
    },
  ],
  cites: ["bloch2000", "zagier1986", "kontsevich-zagier2001"],
  tags: [
    "cyclotomic",
    "depth-3-dimension",
    "borel-saturation",
    "beilinson-conditional",
    "K-5-certified",
    "K-7-certified",
    "synthesis",
    "graded-mikusinski",
  ],
});
