import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-torus-q-difference-kernel",
  title: "The q-difference operator is an inner derivation of the quantum torus, and its kernel is the constants",
  lean: { ref: "qou:QOU.Machinery.QuantumTorus.twistedComm_eq_zero_iff_const" },
  uses: [],
  cites: [],
  tags: ["q-difference", "quantum-torus", "inner-derivation", "difference-equation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean (proved earlier, not previously in the paper): `QOU.Machinery.QuantumTorus.twistedComm_emb`, `twistedComm_emb_eq_zero_iff`, `sigma_eq_self_iff`, `twistedComm_eq_zero_iff_const` (sorry-free).",
    },
  ],
});
