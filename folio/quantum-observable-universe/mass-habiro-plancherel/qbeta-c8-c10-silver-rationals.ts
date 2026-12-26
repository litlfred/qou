import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-c8-c10-silver-rationals",
  title:
    "$\\mathfrak{Q}_\\beta$ closed-form values of $c_8, c_9, c_{10}$ at the silver ratio $q = 1 + \\sqrt{2}$",
  tags: [
    "qbeta",
    "c-k",
    "habiro",
    "silver-ratio",
    "pell-lucas",
    "closed-form",
    "lean",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.QBetaC8C10SilverRationals.qbeta_c8_c10_silver_rationals",
    validation: "not_checked",
  },
  computation: {
    engine: "sympy",
    script: "computations/qbeta/qbeta_silver_rationals.py",
    witness: "computations/qbeta/qbeta-silver-rationals.witness.json",
    status: "verified",
  },
  uses: [],
  proofs: ["prf:qbeta-c8-c10-silver-rationals"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The formalization provides three pure-rational identities closed by `norm_num`." },
    {
      kind: "status",
      body: "Wires the sorry-free norm_num Lean theorems qbeta_c{8,9,10}_at_silver to a computation: the rationals c_8=49/16, c_9=−7, c_10=343/128 are verified exact (sympy.Rational) with c_3=−2 and the Hoefsmit b²=7/8, the latter itself verified exact at q=1+√2. SUBDOMINANT-but-REAL: the silver/Q_A pole is a genuine subdominant kernel root (char ≈3.12, not the dominant ≈117.4); no fit, no c_k≥3 made canonical.",
    },
  ],
});
