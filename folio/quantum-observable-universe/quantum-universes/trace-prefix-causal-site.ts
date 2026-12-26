import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-prefix-causal-site",
  title: "Prefixes of traces form a causal site",
  tags: ["trace-monoid", "concurrency", "distributive-lattice", "grothendieck-topology", "sheaf", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.TraceMonoid.trace_prefix_causal_site",
    validation: "leanok",
  },
  uses: ["def:quantum-universe"],
  proofs: ["prf:trace-prefix-causal-site"],
  cites: ["cartier-foata1969", "diekert1990", "diekert-rozenberg1995", "birkhoff1937", "nielsen-plotkin-winskel1981", "johnstone2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "All five parts are proved for the trace monoid itself, over any alphabet (`trace_prefix_causal_site`, bean qou-t7mn): cancellation, meets, the isomorphism with order ideals, the Grothendieck topology in Mathlib's sense, the sheaf condition, and the equivalence with presheaves on prime traces. The generic lattice core in `T0PrefixCausalSite` remains as the choice-free version of parts 3 and 4." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Proposition + Lean core (Recommended)\" for the causal site on trace prefixes. Parts (a) and (b) are classical facts about trace monoids, cited (Cartier-Foata, Diekert, Diekert-Rozenberg; Birkhoff, Nielsen-Plotkin-Winskel). Parts (c) and (d) are proved here and formalised on an arbitrary distributive lattice with a least element in QOU.PreTranscription.T0PrefixCausalSite (stage T0: no ring, no sorry, no classical tactic): covers_top, covers_pullback, covers_trans, isJoinSheaf_iff. Tracking bean qou-t7mn (related qou-qs2b)." },
  ],
});
