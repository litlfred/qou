import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdonald-hook-telescope",
  title:
    "Macdonald hook-content telescope for $Z_n$ and clean $y_\\lambda$ closed form",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.macdonald_hook_telescope",
    validation: "not_checked",
  },
  computation: {
    engine: "sympy",
    script: "computations/y_lambda_macdonald_telescope.py",
    witness: "computations/y-lambda-macdonald-telescope.witness.json",
    status: "verified",
    requires: ["sympy", "mpmath"],
  },
  uses: [
    "prop:y-lambda-closed-form-wenzl-bridge",
  ],
  proofs: ["prf:macdonald-hook-telescope"],
  cites: ["macdonald1995", "stanley1999", "wenzl1988"],
  tracking: ["qou-vs34"],
  provedIn: {
    cite: "wenzl1988",
    locator:
      "Thm. 3.4 and Cor. 3.5 (two-variable hook-content closed form for Ocneanu–Markov trace weights y_λ(q,z); Schur principal specialisation and Frobenius identity p_1^n = Σ f^μ s_μ in macdonald1995, Ch. I, §3, Ex. 1–3 and stanley1999, Ch. 7)",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The Macdonald hook-content principal specialisation and Wenzl's two-variable closed form for $y_\\lambda(q,z)$ are cited (`provedIn`) to Wenzl Thm. 3.4 / Cor. 3.5 and Macdonald Ch. I, §3, Ex. 1–3.",
    },
  ],
  tags: [
    "y-lambda",
    "macdonald-hook",
    "telescope",
    "closed-form",
    "principal-specialization",
    "wenzl-bridge",
    "schur-element",
    "kostka-frobenius",
    "crystal-basis-shortcut",
  ],
});
