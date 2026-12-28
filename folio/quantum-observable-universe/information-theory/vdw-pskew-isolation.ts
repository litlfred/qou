import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vdw-pskew-isolation",
  title:
    "Van der Waals as the bar-odd ($P_{\\mathrm{skew}}$, sinh) channel",
  lean: {
    ref: "qou:QOU.VdwPskew.vdw_pskew_every_item",
    validation: "not_checked",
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
    "def:bar-involution",
    "rem:im-q-vs-p-skew",
    "prop:alpha-em-habiro-bar-involution",
    "thm:em-spectral-completeness",
    "cor:gauge-coupling-uniqueness",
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
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.VdwPskew.vdw_pskew_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
  ],
});
