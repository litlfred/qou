import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Over any commutative ring, where it was over an integral domain: the leading coefficient of c·(monic) is c in general, and only the non-vanishing needs that 1 − q and 5 are not zero divisors (kappaRaw_ne_zero_of_regular). Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `yekutieli_leading_coefficient` proves $\\kappa(T_{2,p}) = c_{(p-1)/2} = 1$ only under an assumed Stokes normalisation that sets the raw obstruction to $1$; the identification of $\\kappa(T_{2,p})$ with the leading Chebyshev coefficient from the obstruction class in $H^2(\\mathcal{S},\\mathcal{B})$ is not formalised (the non-vanishing for $q \\neq 1$ is proved separately in `yekutieli_obstruction_ne_zero`)." },
  ],
  label: "lem:yekutieli-leading-coefficient",
  lean: { ref: "qou:QOU.MassTheory.yekutieli_leading_coefficient_of_stokes",
    validation: "not_checked",
  },
  title: "Obstruction equals the leading Chebyshev coefficient",
  tags: ["yekutieli", "obstruction", "chebyshev", "categorical-dq-squared"],
  uses: [
    "prop:categorical-dq-squared",
    "lem:genus-ideal-characterisation",
  ],
  proofs: ["prf:yekutieli-leading-coefficient"],
});
