import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:magic-numbers-from-q",
  label: "rem:magic-numbers-from-q-computation",
  title: "Magic numbers from $q$: computation, $q$-dependence, and homological route",
  tags: ["magic-numbers", "hoefsmit", "shell-closure", "computation"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The file `shell-closure.witness.json` records $\\delta^2 \\Phi(Z)$ for $Z = 1\\ldots 30$ at $K = 10$. The block-diagonal optimised computation resides in `shell_closure_compute.py`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The numerical agreement at $Z = 8, 20, 28$ above provides the [empirical computational verification](#rem:k12-barrier-bypass) of the homological prediction at the strand counts where Hoefsmit matrices remain tractable." },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 differential nuclear precision audit integration (PR #22126, DifferentialSeparationEnergiesShellGapsAndOddEvenStaggeringBridge; downstream macroscopic consistency F29/F49, 120/100/85-dps dual-engine witness, 4.46e-84 parity, fake_retirements = 0): 48Ca S_2n -0.44%, 132Sn S_2p +0.40%, 208Pb delta_2n -1.32%, 6/6 magic delta_2n > 0, 5-point pairing Delta_n^(5) median error 0.2194 MeV, Q_beta^- 5/5 sign match above 0.5 MeV (2 near-threshold misses reported), and Garvey-Kelson transverse median 2.06 keV.",
    },
  ],
});
