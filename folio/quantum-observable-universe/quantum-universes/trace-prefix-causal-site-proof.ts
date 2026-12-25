import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-prefix-causal-site",
  title: "Proof that prefixes of traces form a causal site",
  uses: ["prop:trace-prefix-causal-site"],
  cites: ["cartier-foata1969", "diekert1990", "diekert-rozenberg1995", "birkhoff1937", "nielsen-plotkin-winskel1981", "johnstone2002"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean core works in an arbitrary distributive lattice» | «(`covers_top`).» | «so the pullback covers $v$ (`covers_pullback`).» | «So $R$ covers $w$ (`covers_trans`; the Lean proof collects the families by induction on the cover, with no choice of witnesses).» | «(`uniqueInitial_of_isJoinSheaf`, `binaryGluing_of_isJoinSheaf`).» | «The Lean statement `isJoinSheaf_iff` proves this equivalence for presheaves of types on any distributive lattice with a least element. Its induction runs over finite index sets and adds one piece at a time, using the same distributive identity `Finset.sup_inf_distrib_left`.»" },
  ],
});
