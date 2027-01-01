import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:discrete-vortex-spectrum",
  label: "rem:discrete-vortex-physical",
  title: "Vortex intensity levels as fluid-dynamical orbitals",
  uses: ["prop:discrete-vortex-spectrum"],
  tags: ["vortex", "analogy", "orbitals", "physical-interpretation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-21 General Tower Pillar T22 integration (PR #22154, GeneralTowerSuperfluidBECCondensationAndVortexFilamentBridge; top-down exhaustion across d = 1..6, 4.36e-147 dual-engine parity, fake_retirements = 0): proves bulk free-space BEC T_c > 0 iff d >= 3, unique d = 3 coexistence of bulk BEC and 1D knotted quantized vortex filaments (d - 2 = 1), exact Bogoliubov dispersion, Landau v_L = c_s, and k xi_GP = sqrt(2) crossover.",
    },
  ],
});
