import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:diophantine-birthday-trajectory",
  title:
    "The birthday-trajectory separation: impossible at the birthday, unobstructed at the trajectory, and blocked only by a quantifier",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "birthday",
    "sign-expansion",
    "diophantine",
    "liouville",
    "roth",
    "gonshor",
    "dyadic-approximation",
  ],
  lean: {
    ref: "qou:QOU.AppendixSurreals.diophantine_birthday_trajectory",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:diophantine-birthday-growth", 
    // The claims are classical and proved in DiophantineBirthdayTrajectory.lean (rational-shift invariance, runs imply LiouvilleWith); Roth enters as a stated hypothesis.
  ],
  cites: ["conway1976", "gonshor1986"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The exact birthday bound for dyadic approximants is proved in Lean outside the bundled theorem: birthday_odd_div_two_pow and birthday_nearest_dyadic_le in MathlibExt.SurrealNumbers.DyadicBirthday, for Conway's surreals. conj:diophantine-birthday, which it refutes, is in the Recycle Bin (fsh-guts/retired-blocks/diophantine-birthday; owner card 2026-12-26)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Original wording: Liouville's theorem \"is fully formalised, with $\\sum 2^{-n!}$ as a concrete witness\"; \"Roth proved it in 1955. What is missing is a *formalisation*, not a proof\"." },
  ],
});
