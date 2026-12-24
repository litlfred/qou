import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation refutation & repair record (`qou-x60n`, `qou-lsib`): `docs/audits/artifacts/2026-08-28-eigenvalue-norm-sq-axiom-refutation.lean` derives `False` from the former `eigenvalue_norm_sq_axiom` at `eigenvalues = 0`, which was repaired by adding `eigenvalues_ne_zero` and proving the norm-squared equality.",
      see: "docs/audits/artifacts/2026-08-28-eigenvalue-norm-sq-axiom-refutation.lean",
    },
    { kind: "note", date: "2026-12-24", body: "Lean, with no hypothesis beyond the statement (issue #18689, bean `qou-8e6n`): `RiemannRoch.hasse_weil_curve` (QOU/Transcendental/WeilRH/HasseWeilCurve.lean) proves (1)--(4) for every function field over a finite field $k$ in which $k$ is algebraically closed, and that Bring's curve over a field with $10 \\neq 0$ is such a field of genus 4. `RiemannRoch.hasse_weil` (QOU/Transcendental/WeilRH/HasseWeil.lean) is the version for any field of constants. $N_r$ is `placeCount`, the sum of $\\deg P$ over the places with $\\deg P \\mid r$, and `card_rational_places_eq` identifies it with the number of rational places over the extension of degree $r$. The form of the zeta function is `curveZeta_rational_of_closed`, its Euler product `hasProd_curveZeta`. Riemann--Roch is `RiemannRoch.riemannRoch`, also proved. Only propext, Classical.choice and Quot.sound are used." },
    { kind: "note", date: "2026-12-24", body: "The class `IsWeilZeta` in the block's Lean sibling carries the two Weil inputs as fields, for the consequences proved there (bean `qou-hwax`). `RiemannRoch.IsBring.isWeilZeta` provides it for Bring's curve, so those consequences hold without hypotheses too (`RiemannRoch.IsBring.hasse_weil_bound`)." },
  ],
  label: "thm:hasse-weil-bound",
  renamedFrom: ["speculative-open-problems:thm:hasse-weil-bound"],
  title: "Hasse--Weil bound for curves over a finite field",
  lean: { ref: "qou:RiemannRoch.hasse_weil_curve",
    validation: "not_checked",
  },
  uses: ["def:local-q-zeta-function"],
  tags: [
    "hasse-weil",
    "eigenvalue-bound",
    "frobenius",
    "bombieri",
    "riemann-hypothesis-finite-field",
  ],
  cites: ["weil1948"],
});
