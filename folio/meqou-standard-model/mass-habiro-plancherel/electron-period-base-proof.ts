import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electron-period-base",
  title: "Proof that the electron period is the n=0 base",
  uses: ["prop:electron-period-base", "meqou-geometry-and-mass:prop:jet-sw-tau-decomposition"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean: the prefactor step is `second_period_contains_me` (by `T.recurrence 0` and `base0`); `QOU.Mass.electron_period_is_base` is the structure projection `base0`." },
  ],
});
