import { conjecture } from "../../schema/builders";

/**
 * The seven-term atomic mass-formula coefficients are q-integer products.
 *
 * All seven coefficients are derivable from the substrate parameter q₀
 * alone as products of quantum integers
 * [n]_q = (q^n - q^{-n})/(q - q^{-1}) times m_e.  The two additional
 * terms (exchange Coulomb and shell correction) are derived from Hecke
 * representation theory and the shell closure / palindromicity
 * conjectures.
 */
export default conjecture({
  label: "conj:q-integer-mass-formula",
  title: "Seven-term atomic mass formula with $q$-integer coefficients",
  lean: {
    ref: "qou:QOU.Interactions.QIntegerMassFormula",
    validation: "not_checked",
  },
  uses: [
    "rem:wedderburn-functional-atomic-reading",
    "prop:operator-selection-lp",
    "conj:palindromicity-orbital-type",
  ],
  tags: [
    "mass-formula",
    "q-integer",
    "zero-parameters",
    "Wedderburn",
    "exchange-coulomb",
    "shell-correction",
    "exceptional-divisor",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. Coefficients fitted to the semi-empirical mass formula (the Lean docstring says they are not derived); the class is proved uninhabitable. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-qintegermassformula-vacuity-probe.lean` shows `QOU.Interactions.QIntegerMassFormula` synthesises `canonical` (`f_magic = 0`) globally and `fits_AME_conditional` projects `IsAMEValue.fits_bound` directly.",
      see: "docs/audits/2026-08-24-qintegermassformula-vacuity-probe.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation refutation (`qou-x60n`): `2026-09-04-conjecture-carriers-round-two.lean` (`C5.not_inhabited`) proves the unrestricted `∀ B_AME : ℝ` `QIntegerMassFormula` class in `mass-archimedean-realisation/q-integer-mass-formula.lean` is uninhabitable (`¬ Nonempty QIntegerMassFormula`), making theorems conditioned on that copy vacuously true.",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
