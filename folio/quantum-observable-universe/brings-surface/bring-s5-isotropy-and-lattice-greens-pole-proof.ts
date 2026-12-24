import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-s5-isotropy-and-lattice-greens-pole",
  of: "thm:bring-s5-isotropy-and-lattice-greens-pole",
  title:
    "Transposition two-transitivity on $R^5$, Newton polarization on $W_4$, discrete Helmholtz pole cancellation, and Bernoulli growing-mode exclusion",
  uses: [
    "thm:bring-s5-isotropy-and-lattice-greens-pole",
    "thm:hyperelliptic-z5-classification",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65.decaying_greens_mode_step_ratio_and_uniqueness",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/StandardModel/BringS5HyperplaneSchurQuadraticIsotropyN64.lean` and `QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`.",
    },
  ],
});
