import { definition } from "../../schema/builders";

export default definition({
  label: "def:probe-increment",
  defines: ["probe-increment"],
  title: "Probe increment",
  tags: ["observation", "probe-increment", "quantum"],
  lean: { ref: "qou:QOU.Intent",
    validation: "leanok",
  },
  uses: [
    "def:aether-parameter",
    "def:categorical-point",
    "prop:fibre-functor-atlas",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/probe-increment-0.svg", blockIndex: 0, hash: "dc276429434c" },
    { mime: "image/svg+xml", url: "rendered/probe-increment-1.svg", blockIndex: 1, hash: "98292928e613" },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 17:00Z, option verbatim \"Yes, open the draft\". This pair was labelled def:observation and named an observation (also an intent). Its mathematics is unchanged. def:observation is now the categorical definition in quantum-universes/observation. The action ψ ↦ e^w ψ e^(−w) has not been derived from it." },
  ],
});
