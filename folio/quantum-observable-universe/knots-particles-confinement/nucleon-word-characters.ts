import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-word-characters",
  title: "One-dimensional characters of the proton and neutron words in $H_3(q)$",
  proofs: ["prf:nucleon-word-characters"],
  uses: ["def:quark-antiquark-production"],
  lean: { ref: "qou:QOU.Confinement.nucleon_characters_every_item", validation: "not_checked" },
  tags: ["nucleon", "proton", "neutron", "hecke-characters", "borromean"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Confinement.nucleon_characters_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Split from conj:four-term-pair-nucleon (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This block is the character computation for the two given words, which the Lean proves over a commutative ring. The conjecture keeps the claim that three photon pair productions derive these words.",
    },
  ],
});
