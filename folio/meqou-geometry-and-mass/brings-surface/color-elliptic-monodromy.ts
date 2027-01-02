import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-elliptic-monodromy",
  renamedFrom: ["conj:color-elliptic-monodromy"],
  provedIn: {
    cite: "lvovski2019",
    locator: "Section 2, Proposition 2.1 and Remark 2.2 (the map B_3 -> SL_2(Z) on half twists), and the commutative diagram of Section 3 (monodromy of the family is the braid of the roots followed by this map)",
  },
  tracking: ["qou-we5y"],
  title: "Monodromy of the fibrewise colour elliptic curves",
  uses: ["prop:color-elliptic", "meqou-foundations:rem:holonomy-trefoil"],
  cites: ["silverman1994", "kassel2008", "lvovski2019"],
  tags: ["bring-surface", "elliptic-curve", "monodromy", "cited-theorem"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:color-elliptic-monodromy. The statement is in print for every family y^2 = monic cubic: Lvovski 2019 (arXiv:1705.02129), section 2 (Proposition 2.1, Remark 2.2) defines the map B_3 -> SL_2(Z) by lifting homeomorphisms and computes it on half twists, and section 3 has the commutative diagram with the braid of the roots. The translation that removes the X^2 term does not change the curve. Lean: the simple zeros of D (QOU.BringsSurface.ColorEllipticDiscriminant.sextic_no_double_root). The topology is not in Lean; bean qou-we5y stays open for it." },
    { kind: "status", date: "2027-01-01", body: "Restated by owner card (relayed by swarm manager #2), verbatim option \"Colour elliptic (Recommended)\" (\"The monodromy is the three-sheet braid monodromy through B₃ → SL₂(ℤ), not the SU(2) rotation. The simple-node part is proved in Lean.\"). The old statement said the monodromy recovers the SU(2) generators H₁, H₂; local monodromies are Dehn twists of infinite order, so it could not. Lean proves the simple zeros of D (`sextic_no_double_root`, Bézout certificate S·D + T·D′ = 8000); disc_X F = −D is `QOU.Brings.ColorEllipticStatement.disc_F`. Not formalised: Kodaira type I₁ from a simple zero, the fibre at infinity, and the identification of the monodromy with braid monodromy (Picard–Lefschetz). The former carrier `ColorEllipticMonodromyClass` had free variables and is no longer cited." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.ColorEllipticMonodromyClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `color_elliptic_braid_word_one`." },
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-we5y (prove or refute)." },
  ],
});
