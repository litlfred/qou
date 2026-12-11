import { remark } from "../../schema/builders";

/**
 * ⁴He compositional channel active set via the operator-selection LP,
 * stated symbolically (owner ruling 2026-12-11, "Symbolic + remark").
 *
 * Channels D ⊕ D, T ⊕ p, ³He ⊕ n with residuals t_i and target n.
 * For any n > 0 and 0 < t_Tp < t_He3n < t_DD the LP (G = I₃) has the
 * unique primal optimum (0, n, 0), the unique dual optimum
 * y0 = t_Tp, y = (t_DD − t_Tp, 0, t_He3n − t_Tp), zero gap, active set
 * {DD, ³He+n} and ordering y_DD > y_He3n > y_Tp = 0.
 *
 * Lean: he4_channel_active_set over any linearly ordered commutative ring.
 * The measured residuals and the probe witness are in
 * rem:he4-channel-active-set-measured-comparison.
 */
export default remark({
  label: "rem:he4-channel-active-set",
  title:
    "$^4\\mathrm{He}$ operator-selection LP: primal $\\mathrm{T} \\oplus p$, active set $\\{\\mathrm{D} \\oplus \\mathrm{D},\\,{}^3\\mathrm{He} \\oplus n\\}$",
  interprets: "prop:operator-selection-lp",
  uses: [
    "prop:operator-selection-lp",
  ],
  lean: { ref: "qou:QOU.BraidKnot.He4ChannelActiveSet.he4_channel_active_set" },
  tags: [
    "he4",
    "doubly-magic",
    "operator-selection-lp",
    "shadow-price",
    "active-set",
    "compositional-channels",
    "f1-fingerprint",
    "deuteron-pairing",
    "symbolic",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Restated symbolically (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). The residuals t_i and the target n are variables; the Lean theorem `he4_channel_active_set` solves the LP in closed form under 0 < n and 0 < t_Tp < t_He3n < t_DD, over any linearly ordered commutative ring, with no measured value. The witness-encoded class `HasHe4ChannelActiveSet` and its MeV instance are retired (Recycle Bin). The measured residuals, the probe witness and the resulting numbers moved to rem:he4-channel-active-set-measured-comparison. The block keeps its remark kind and label; with a proof it could become a proposition, which is an owner decision." },
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): We load the empirical anchors from [`magic-shell-empirical-instantiation.witness.json`](computations/magic-shell-empirical-instantiation.witness.json).\n\n**(Conditional on [`he4-sdp-compositional-canonical evaluation.witness.json`](computations/he4-sdp-compositional-canonical evaluation.witness.json).)**\n\n We make this connection explicit in `rem:he4-magic-shell-fingerprint`." },
    { kind: "note", date: "2026-12-11", body: "Lean sibling is ring-first (§7c): `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, no division, no ℝ. Superseded the earlier ℝ/ℚ class encoding, in which the measured MeV anchors were the instance data (Recycle Bin)." },
    { kind: "note", body: "(Superseded 2026-12-11.) Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "status",
      body: "(Superseded 2026-12-11.) Per the conditional-class pattern (AGENTS.md §3b-cond) the Lean\nversion is a class `HasHe4ChannelActiveSet` whose instance\nencodes the witness-verified ordering; the empirical\n$\\Delta_\\mathrm{cat}$ anchors and the LP solution are the sole\n`sorry` inputs.",
    },
  ],
});
