import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polar-cap-hexadecapole-sign",
  title: "The hexadecapole moment of a double polar cap changes sign at $\\cos^2\\theta = 3/7$",
  lean: { ref: "qou:QOU.Nuclear.PolarCap.polar_cap_every_item" },
  proofs: ["prf:polar-cap-hexadecapole-sign"],
  uses: [],
  tags: ["deformation", "hexadecapole", "legendre-polynomial"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.PolarCap.polar_cap_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21301." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free, for $8P_4$ over an ordered commutative ring: `kramers_polar_cap_p4_sign_transition` (`QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean`); that the polynomial $8F$ is an antiderivative of $8P_4$ is the first identity of `legendre_hexadecapole_moments_and_anharmonic_coupling`. The integral over the reals and the quadrupole comparison are elementary and not in Lean." },
  ],
});
