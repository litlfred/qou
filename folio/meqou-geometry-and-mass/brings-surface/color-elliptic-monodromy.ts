import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:color-elliptic-monodromy",
  lean: { ref: "qou:QOU.BringsSurface.ColorEllipticDiscriminant.sextic_no_double_root" },
  title: "Monodromy of the fibrewise colour elliptic curves",
  uses: ["prop:color-elliptic", "meqou-foundations:rem:holonomy-trefoil"],
  cites: ["silverman1994", "kassel2008"],
  tags: ["bring-surface", "elliptic-curve", "monodromy", "conjectural-framing"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated by owner card (relayed by swarm manager #2), verbatim option \"Colour elliptic (Recommended)\" (\"The monodromy is the three-sheet braid monodromy through B₃ → SL₂(ℤ), not the SU(2) rotation. The simple-node part is proved in Lean.\"). The old statement said the monodromy recovers the SU(2) generators H₁, H₂; local monodromies are Dehn twists of infinite order, so it could not. Lean proves the simple zeros of D (`sextic_no_double_root`, Bézout certificate S·D + T·D′ = 8000); disc_X F = −D is `QOU.Brings.ColorEllipticStatement.disc_F`. Not formalised: Kodaira type I₁ from a simple zero, the fibre at infinity, and the identification of the monodromy with braid monodromy (Picard–Lefschetz). The former carrier `ColorEllipticMonodromyClass` had free variables and is no longer cited." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.ColorEllipticMonodromyClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `color_elliptic_braid_word_one`." },
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-we5y (prove or refute)." },
  ],
});
