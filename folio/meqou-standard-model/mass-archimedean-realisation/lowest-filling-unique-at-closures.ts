import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lowest-filling-unique-at-closures",
  title: "The lowest filling is unique exactly when the shells are full",
  lean: { ref: "qou:QOU.Nuclear.LowestFilling.lowest_filling" },
  proofs: ["prf:lowest-filling-unique-at-closures"],
  uses: ["def:lowest-shell-filling", "prop:shell-transition-knot"],
  cites: ["bialynicki1973"],
  tags: ["shell-closure", "magic-numbers", "BB-stratification"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New, beside conj:homological-shell-condensation, which stays open and unchanged (owner card tap 2027-01-02 16:57:35Z, \"Yes, and keep shells open\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMTELzqGBvJNypVAHimUfHuz; docs/audits/2027-01-02-definitions-for-shells-and-stokes.md). Lean, sorry-free: lowest_iff (a), exists_unique_iff_closed (b), magic_iff (c). The geometric form is classical and not in Lean. No number changed." },
  ],
});
