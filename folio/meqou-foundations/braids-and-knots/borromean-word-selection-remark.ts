import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-word-selection",
  title: "Selection criteria for the Borromean braid word",
  interprets: "thm:borromean-character-fibre",
  uses: [
    "thm:borromean-word-minimal",
    "prop:neutral-braids-from-borromean",
    "thm:borromean-core-least-action",
    "meqou-standard-model:thm:photon-vertex-least-action",
    "def:f-bor-borromean-observable",
  ],
  cites: ["kassel2008", "bogopolski-sviridov2008"],
  tags: ["borromean", "selection-rule", "crossing-energy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T9 integration (PR #22137; top-down exhaustion across d = 1..7, 8 Lean theorems, 128/120/85-dps dual-engine witness, 1.14e-118 parity, fake_retirements = 0): proves exact odd-dimension self-linking parity (d odd, d >= 3), unique d = 3 coexistence of Bose/Fermi exchange dimension and 1D loop knotting/linking, Hecke non-involutive braiding q > 1, and exact q_0 Jones-polynomial locks for trefoil 3_1, amphichiral figure-eight 4_1, Hopf 2_1^2, and amphichiral Borromean 6_2^3.",
    },
  ],
});
