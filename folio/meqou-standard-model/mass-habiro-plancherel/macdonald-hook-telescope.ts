import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdonald-hook-telescope",
  title:
    "Macdonald hook-content telescope for $Z_n$ and clean $y_\\lambda$ closed form",
  lean: {
    ref: "qou:QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item",
    validation: "leanok",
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
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21299." },
    { kind: "status", date: "2026-12-23", body: "The written proof is self-contained: the telescope at $X = Q^r$ comes from the box-adding identity (one partial-fraction expansion), and the general case by interpolation in $X$, as in the Lean proof. `provedIn` (Wenzl Thm. 3.4 and Cor. 3.5) is dropped because nothing is cited. Issue #17973." },
    { kind: "status", date: "2026-12-22", body: "`lean.ref` now points at `sum_dim_hookContent` (`BraidKnotOctonion/HookContentTelescope.lean`), the two-variable telescope: $(1-Q)^n \\sum_{\\mu \\vdash n} f^\\mu s_{\\mu,X}(Q) = (1-X)^n$ for all $X$, $Q$ in any commutative ring in which $1 - Q^h$ is a unit for $1 \\le h \\le n$. The proof interpolates from the integer levels $X = Q^r$ and specialises from $\\mathbb{Z}[Q, X]$. The second box is `ocneanuWeight_eq_hookContent` (same file), for the Ocneanu weight over any commutative ring at every Markov parameter $z$ for which $1 - Q + qz$ is a unit (it equals $(1-Q)/(1-X)$), and `sum_dim_ocneanuWeight` gives $\\sum_\\mu f^\\mu y_\\mu = 1$. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Bean qou-vs34. This supersedes the scope recorded in the older notes below (integer levels; real $Q > 1$)." },
    { kind: "status", date: "2026-12-22", body: "Update to the 2026-12-15 note: the two-variable form at generic $X$ is now formalised for real $Q > 1$ with $Q^k \\neq 1$ for $k \\neq 0$, as `QOU.MathlibExt.MacdonaldTelescopeGeneralX.telescope_generalX` (`lean/BraidKnotOctonion/MacdonaldTelescopeGeneralX.lean`): both sides are polynomials in $X$ that agree at every $X = Q^{r+1}$, an infinite set. The second boxed closed form for $y_\\lambda$ is still not formalised separately. Owner card 2026-12-22, \"All three\"; bean qou-6l9x." },
    { kind: "status", date: "2026-12-15", body: "`lean.ref` now points at `macdonald_hook_telescope_lattice` (sibling `.lean`, via `QOU.SchurWeyl.sum_dim_schurPrincipal`): $Z_n = [r]_Q^{\\,n}$ at every integer Wenzl level $X = Q^r$, for $Q \\neq 0, 1$ not a root of unity and $[r]_Q \\neq 0$ (so $r \\ge 1$). The two-variable form at generic $X$ is not formalised and stays cited, and the second boxed closed form for $y_\\lambda$ is not formalised separately, even on the lattice. The previous `lean.ref` rested on a class with no instance (`wenzlNormalizationOfShape` was the constant 0, so its field claimed $0 = ((1-X)/(1-Q))^n$); it is marked superseded (independent review 2026-12-15)." },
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
