import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strong-beta-coefficients",
  title: "One- and two-loop strong beta coefficients from the colour group data, and the asymptotic-freedom window",
  lean: { ref: "qou:QOU.StandardModel.StrongBetaCoefficients.af_iff" },
  uses: ["prose:sm-params-strong-coupling"],
  cites: ["gross-wilczek1973", "politzer1973"],
  tags: ["strong-coupling", "beta-function", "asymptotic-freedom", "casimir"],
  proofs: ["prf:strong-beta-coefficients"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers StrongBetaCoefficients. Cleared denominators over a commutative ring; the general formulas are cited from the standard one- and two-loop results, not derived from braid relations. Sorry-free, no measured value." },
  ],
});
