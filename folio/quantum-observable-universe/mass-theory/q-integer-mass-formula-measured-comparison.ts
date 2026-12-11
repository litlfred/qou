import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-integer-mass-formula-measured-comparison",
  interprets: "conj:q-integer-mass-formula",
  title: "Measured comparison: the $q$-integer mass-formula coefficients at $q_0$",
  uses: ["conj:q-integer-mass-formula"],
  cites: ["ame2020"],
  tags: ["mass-formula", "q-integer", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the MeV values of the coefficients and the comparison with the fitted liquid-drop coefficients and AME binding energies from conj:q-integer-mass-formula, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). The former Lean field fits_AME (an uninhabitable ∀ B_AME bound) is retired; this remark is its comparison, outside any proof. Measured values are labelled inputs; no Lean." },
  ],
});
