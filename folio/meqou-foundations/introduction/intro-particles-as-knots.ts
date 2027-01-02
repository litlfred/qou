import { prose } from "../../schema/builders";

export default prose({
  label: "prose:intro-particles-as-knots",
  title: "State space and knots",
  cites: [
    "helmholtz1858",
    "thomson1867vortexatoms",
    "maxwell1873treatise2",
    "tait1877knots",
    "kragh2002vortexatom",
    "faddeevniemi1997",
    "finkelstein2007",
    "finkelstein2008",
    "bilson-thompson2005",
    "bilsonthompson2007",
    "bilson-thompson-hackett-kauffman2009",
    "avrin-2012",
    "doplicher-haag-roberts1971",
    "doplicher-roberts1989",
    "fredenhagen-rehren-schroer1989",
    "frohlich-gabbiani1990",
    "abramsky-coecke2004",
    "selinger2007",
    "coecke-pavlovic-vicary2013",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Correct two introduction pages on Bring's surface: the axioms leave the genus free, and choices fix genus 4 (now they say 'force g at least 1' and 'proved')?\" \"Yes, correct both (Recommended)\". Reasons: docs/audits/2027-01-02-weak-vertex-repairs-and-genus-four-pair.md, section 8." },
    { kind: "note", date: "2026-12-01", body: "Affine-plane clause for the photon (owner card answer 2026-12-01, \"Affine clause (Rec.)\", relayed by the lead): the coordinates are linear because 1, σ₀, σ₁, V = σ₀σ₁⁻¹ are linearly independent over any commutative ring, Lean `QOU.HeckeH3Model.F1_independent` (`lean/QOU/StandardModel/HeckeH3Model.lean`, regular representation of H₃(q)). Family-tangent clause added on the owner card answer 2026-12-01, \"Add family tangent (Rec.)\": over ε² = 0, γ(εφ)·γ(εψ) = γ(ε(φ+ψ)), Lean `QOU.PhotonTangent.photon_mul_photon_of_sq_eq_zero` (`lean/QOU/StandardModel/PhotonTangent.lean`), owner ruling 2026-11-25 \"W is tangent = y\" (owner-rulings row 75). This is the tangent space of the photon FAMILY; the augmentation (Lie) tangent of H_n(q) vanishes (prop:photon-augmentation-jet), and the unit-group tangent space of H₃(q) is all of H₃(q)." },
  ],
});
