import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdonald-hook-telescope",
  title:
    "Macdonald hook-content telescope for $Z_n$ and clean $y_\\lambda$ closed form",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.MacdonaldGenuine.macdonald_hook_telescope_genuine",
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
  provedIn: {
    cite: "wenzl1988",
    locator:
      "Thm. 3.4 and Cor. 3.5 (two-variable hook-content closed form for Ocneanu–Markov trace weights y_λ(q,z); Schur principal specialisation and Frobenius identity p_1^n = Σ f^μ s_μ in macdonald1995, Ch. I, §3, Ex. 1–3 and stanley1999, Ch. 7)",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Formalised further (owner ruling 2026-12-11, formalise now). The old Lean declared $Z_n$ as an opaque constant equal to $0$ and stored the telescope as a class field, so it proved nothing. The new section `MacdonaldGenuine` of the Lean sibling defines $Z_n$ from the partitions of $n$, the standard-tableau counts $f^\\mu$, the contents, the hook lengths and $n(\\mu)$, as a polynomial in the level variable $X$ over a commutative domain with $Q$ a unit (`wenzlZ`). It proves Step 1 (`wenzl_level_eq_pow`), Step 4 (`macdonald_hook_telescope_of_integer_levels`: if $Q$ is not a root of unity, agreement at the levels $X = Q^r$, $r \\ge 1$, gives the identity in $X$) and Step 5 (`y_lambda_closed_form_genuine`). Still a hypothesis in the Lean: the identity at the integer levels (Steps 2 and 3, the hook-content formula and $p_1^n = \\sum_\\mu f^\\mu s_\\mu$, cited; Mathlib has no Schur polynomials). Tracked in bean qou-6l9x. The old declarations are kept." },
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
