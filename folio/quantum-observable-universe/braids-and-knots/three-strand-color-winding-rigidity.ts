import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-color-winding-rigidity",
  title:
    "Rigidity of the three-strand color winding: $(\\sigma_1\\sigma_2)^3 = \\mathrm{Id}$ on the $(2,1)$ block, $q$-independently",
  lean: { ref: "qou:QOU.BraidsAndKnots.threeStrand_color_winding_rigidity" },
  uses: ["prop:hoefsmit-binding-amplitude", "prop:hoefsmit-toroidal-ladder-locus"],
  cites: ["jones1987", "wenzl1988c"],
  computation: {
    engine: "python",
    script:
      "computations/substrate/toroidal_level_selection_three_strand_probe.py",
    witness:
      "computations/substrate/toroidal-level-selection-three-strand-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The\nLean sibling states both over a generic commutative ring with $q$ a unit\nand with both $\\beta$ and the axial entry $a_{-2}$ carried as constrained\nvariables — $\\beta^2 = a_{-2} a_2 + 1$ and $a_{-2} (1 - q^4) = q - q^{-1}$ — so\nneither the square root nor the axial-distance quotient appears (no\ndivision, no $\\mathbb{R}$), and derives the cube identity from the two\nscalar facts.\n\nThe Lean sibling, which carries $a_{-2}$ as a constrained variable, needs\nonly $1 - q^2$ invertible and only for the trace; the statement's\nhypothesis implies it." },
    {
      kind: "refined-framing",
      date: "2026-08-09",
      body:
        "**Base ring minimised (AGENTS.md §7c).** The Lean sibling moved from " +
        "`[Field R]` + `field_simp` to a generic `[CommRing R]` with the " +
        "modulus carried as a unit `q : Units R`. The `M2` Cayley–Hamilton core was " +
        "already `CommRing`; what moved is the Hoefsmit layer. The " +
        "axial-distance quotient `a₂ = h/(1 − q⁴)` is now carried as its " +
        "defining **relation** `a₂·(1 − q⁴) = h` — the same move already used " +
        "for the binding amplitude `β` to avoid the square root — and the " +
        "axial-distance −2 entry is *derived*, `a₋₂ = −q⁴·a₂` (`axialNeg`), " +
        "with `axialNeg_rel` proving it satisfies its own relation with no " +
        "hypothesis. Consequences: the determinant identity is now " +
        "**hypothesis-free** (previously it needed four non-vanishing facts " +
        "and two `field_simp`s), and the trace needs only `IsUnit (1 − q²)`, " +
        "which is *weaker* than the previous `q ≠ 0 ∧ q⁴ ≠ 1` — so the " +
        "proposition is strictly more general than before, not less. That " +
        "hypothesis is genuine rather than technical: at `q² = 1` the " +
        "defining relation for `a₂` degenerates to `0 = 0` and constrains " +
        "nothing. `axial_eq_div` (the only field-using declaration left) " +
        "records that over a field with `1 − q⁴ ≠ 0` the relation form is " +
        "literally the classical Hoefsmit quotient.",
    },
  ],
  tags: [
    "hoefsmit",
    "three-strand",
    "color-winding",
    "zeta3",
    "torus-links",
    "cayley-hamilton",
    "level-selection",
  ],
});
