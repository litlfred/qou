import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-ladder-log-det",
  title: "The tower term as the log-determinant of the little $q$-Jacobi ladder",
  interprets: "prop:mtower-radial-trace-log",
  lean: { ref: "qou:QOU.MTowerF10.kron_rung_forces_point_mass", validation: "validated" },
  uses: ["prop:mtower-radial-trace-log","rem:mtower-network-reading"],
  tags: ["mass-tower","little-q-jacobi","electrical-network","asep"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Front F10b. Lean: `QOU/MassTheory/MTower/SuqHaar.lean` (`kron_rung_forces_point_mass`, `gas_site_shift`). The log-determinant identity holds exactly for the infinite ladder by the spectral argument stated (determinate moment problem); the recurrence match to little q-Jacobi (a = b = 1) and the truncation agreement are numerical (`computations/probes/mtower/f10b_network_probe.out.txt`, 70 digits, recurrence to 1e-82). Owner, 2026-11-30: \"F9 also adds F10b\\u2019s ladder log-determinant.\" Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
  ],
});
