import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "Lean sibling (corrected 2026-12-11; the earlier text of this note described an ℝ-valued form that the Lean no longer uses). " +
        "The representation is cyclotomic: `GeomField = AlgebraicClosure ℚ`, root space `B →₀ GeomField`, " +
        "`bilinCoeff = -(ζ + ζ⁻¹)/2` with `ζ = primRootTwoMul m` a chosen primitive 2m-th root of unity " +
        "(so, under any embedding in ℂ, some Galois conjugate −cos(kπ/m) of −cos(π/m)), −1 at m = ∞ and 1 on the diagonal. " +
        "`reflEnd_pair_pow_eq_one` proves (f_i f_j)^m = 1 by the Laurent two-step recursion " +
        "u(k+2) = (ω + ω⁻¹) u(k+1) − u(k) with ω = ζ², ω^m = 1, and the non-vanishing 2 − 2c² = −(ζ − ζ⁻¹)²/2; " +
        "no ordering and no trigonometry. The downstream payoffs `braid_at_pair_unconditional` and " +
        "`far_commute_at_pair_unconditional` are stated over `{R : Type*} [CommRing R]` on the Hecke length-rule module.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Result-completeness drain (owner standing rule 2026-12-11, rules 2-4). New lean.ref `QOU.Machinery.CoxeterParabolic.coxeter_geometric_representation` (HeckeTemperleyLieb/CoxeterGeometricRepresentationFull.lean) bundles the form coefficients, their symmetry, the reflection formula, f_i² = 1, every Coxeter relation (`reflEnd_isLiftable`) and `simple_injective`. Axioms: propext, Classical.choice, Quot.sound. The statement was restated from the real form −cos(π/m) over ℝ (not proved in the cone) to the cyclotomic form over the algebraic closure of ℚ that the Lean proves, and the proof now explains the Laurent recursion instead of the Euclidean rotation argument. The real form (cited, humphreys1990) and the closing paragraph on the unconditional braid/far-commutation relations moved to rem:coxeter-geometric-representation-real-form.",
    },
  ],
  label: "prop:coxeter-geometric-representation",
  proofs: ["prf:coxeter-geometric-representation"],
  lean: {
    ref: "qou:QOU.Machinery.CoxeterParabolic.coxeter_geometric_representation",
    validation: "not_checked",
  },
  title:
    "The geometric representation: simple-injectivity at every Coxeter system",
  tags: [
    "coxeter",
    "geometric-representation",
    "faithfulness",
    "chebyshev",
    "hecke-algebra",
  ],
  uses: [
    "prop:coxeter-tits-residue-collapse",
    "prop:coxeter-parabolic-transversal",
  ],
  cites: ["kassel1995", "jones1987"],
});
