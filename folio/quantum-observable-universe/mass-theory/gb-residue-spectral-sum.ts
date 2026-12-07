import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gb-residue-spectral-sum",
  title:
    "Gröbner–Shirshov residue spectral sum for the mass trace",
  lean: {
    ref: "qou:QOU.BraidKnot.gb_residue_spectral_sum",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Statement restated in terms of `def:cyclotomic-principal-part` (Mittag-Leffler principal parts " +
        "of the Markov trace in Q(u), u = q^{1/2}) and proved in `prf:gb-residue-spectral-sum`. The " +
        "earlier form `m = |∫_A T_w(q_0)| + Σ_ℓ r_ℓ` contradicted `prop:categorical-mass-markov` unless " +
        "Σ r_ℓ = 0; the residue terms now sit inside the modulus. The Lean sibling still formalises the " +
        "earlier class-based form (free `mass` and `residue` fields, no Cauchy-kernel factor) and does not " +
        "match this statement; a formalisation via Mathlib's partial-fraction decomposition over a field " +
        "is open.",
    },
  ],
  uses: [
    "def:cyclotomic-principal-part",
    "def:hecke-normal-form",
    "prop:categorical-mass-markov",
  ],
  proofs: ["prf:gb-residue-spectral-sum"],
  tags: [
    "mass",
    "filtration",
    "groebner-shirshov",
    "residue",
    "spectral-sequence",
    "quantum-dilogarithm",
    "cohomology",
    "partial-fractions",
  ],
});
