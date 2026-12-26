import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hopf-electron-framing-needs-unit-range",
  title: "On the two-component Hopf closure of the electron word, total twist minus three forces twist minus one on every strand only under the unit range cap",
  lean: { ref: "qou:QOU.StandardModel.HopfFramingAndHirzebruchDefect.hopf_electron_forced_with_range" },
  uses: ["prop:component-framing-constant-on-knots", "prop:framing-slides-preserve-component-twist"],
  tags: ["framing", "hopf-link", "electron-word"],
  proofs: ["prf:hopf-electron-framing-needs-unit-range"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers HopfFramingAndHirzebruchDefect (Section 1 only; the Hirzebruch-defect, Baez–Huerta and Coleman–Glashow sections are not part of this block). Integer framings. Sorry-free, no measured value." },
  ],
});
