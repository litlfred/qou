import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vdw-pskew-isolation",
  title:
    "Van der Waals as the bar-odd ($P_{\\mathrm{skew}}$, sinh) channel",
  lean: {
    ref: "qou:QOU.VdwPskew.vdw_pskew_every_item",
    validation: "trivial",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/vdw_pskew_sinh_probe.py",
    witness: [
      "computations/vdw-pskew-sinh-probe.witness.json",
    ],
  },
  uses: [
    "prop:hopf-link-symmetric-decomposition",
    "def:van-der-waals-hopf-channel",
    "prop:crossing-energy-decomposition",
    "meqou-foundations:def:bar-involution",
    "rem:im-q-vs-p-skew",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
    "thm:em-spectral-completeness",
    "meqou-geometry-and-mass:cor:two-channel-symmetric-vanishing-functional-uniqueness",
  ],
  tags: [
    "van-der-waals",
    "bar-involution",
    "p-skew",
    "sinh-cosh",
    "hopf-link",
    "rapidity",
    "narrowed-probe",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `hopf_bar_even_odd_decomposition` is the `ring` identity `2(q²a + q_i²b) = (q² + q_i²)(a + b) + (q² − q_i²)(a − b)`; `q_i = q⁻¹` is not assumed, so the bar-even and bar-odd naming is not used by the proof. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.VdwPskew.vdw_pskew_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
  ],
});
