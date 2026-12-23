import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-lepton-meson-bridge",
  title:
    "Frobenius restriction: $V_{(2,1)} \\!\\downarrow_{H_2} = V_{(2)} \\oplus V_{(1,1)}$",
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Over any nonzero commutative ring, where it was over an integral domain; the Lean hypothesis is that [2]_q is not a zero divisor. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    { kind: "note", date: "2026-12-11", body: "lean.ref moved from standard_restricts_to_both_leptons (a lookup table, flagged as laundering on 2026-12-07) to frobenius_lepton_meson_bridge, which bundles the restriction isomorphism mesonStandard_restrict_equiv, the b = 0 decoupling for the Hoefsmit σ₂, and rank one of both Frobenius intertwiner spaces (axioms propext, Classical.choice, Quot.sound). The statement now names its hypothesis (integral domain, [2]_q ≠ 0; owner standing rule 2026-12-11, rule 2) and states reciprocity with coinduction, the form proved." },
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.frobenius_lepton_meson_bridge" },
  uses: ["prop:c-equals-bar-iff-all-1dim"],
  cites: [
    "wenzl1988c",
    "jones1987",
  ],
  tags: [
    "frobenius-reciprocity",
    "branching",
    "lepton",
    "meson",
    "standard-representation",
    "entanglement",
    "hoefsmit",
  ],
});
