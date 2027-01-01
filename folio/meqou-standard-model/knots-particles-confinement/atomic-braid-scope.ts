import { remark } from "../../schema/builders";

export default remark({
  label: "rem:atomic-braid-scope",
  title: "Atomic braid: cost of the ground-state ordering, and the nuclear core",
  interprets: "def:atomic-braid",
  uses: ["def:atomic-braid", "meqou-annexes:prose:notation-collisions"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:atomic-braid (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T7 integration (PR #22135; top-down exhaustion across d = 1..6 and all d >= 5, 135/130/85-dps dual-engine witness, 2.03e-131 parity across 36 quantities, fake_retirements = 0): proves unique d = 3 finite-size stable Coulomb atom (E_Ryd +0.043 ppb, a_0 -0.320 ppb), zero stable atoms at d = 4 (1/r^2 threshold), unconditional fall-to-center collapse for all d >= 5, and exact SO(d) atomic and harmonic-oscillator shell capacities.",
    },
  ],
});
