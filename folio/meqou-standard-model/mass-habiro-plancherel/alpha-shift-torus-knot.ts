import { proposition } from "../../schema/builders";

/**
 * Closed-form pole-order formula for torus-knot characters.
 *
 * For the torus knot T_{p,k} (gcd(p, k) = 1) represented as the
 * closure of β_{p,k} = (σ_1 σ_2 ⋯ σ_{p-1})^k in B_p, define
 *
 *   α_shift(T_{p,k}) := max_{λ ⊢ p} ord_{q=0}^{(−)} χ_λ(β_{p,k})
 *
 * — the largest pole order at q = 0 of the seminormal character
 * χ_λ(β_{p,k}) over all irreducible H_p(q)-representations.
 *
 * **Proposition.** For gcd(p, k) = 1:
 *   1. The maximizer is the all-anti-symmetric channel
 *      V_{(1^p)}.
 *   2. α_shift(T_{p,k}) = k(p − 1).
 *
 * On V_{(1^p)} the unique SYT carries axial-distance pattern
 * (−1, −2, …, −(p−1)) along the column; each generator σ_i acts
 * as the eigenvalue −q⁻¹ (Hoefsmit 1×1 block at ρ = −1). The
 * trace of (σ_1 ⋯ σ_{p-1})^k is therefore (−q⁻¹)^{k(p−1)},
 * which has pole order exactly k(p−1) at q = 0 with no
 * within-partition cancellation (every step visits a distinct
 * axial distance, so the b² = (1 − q^{2ρ−2})(1 − q^{2ρ+2})/
 * (1 − q^{2ρ})² zeroing on adjacent contents never fires).
 *
 * Verification: computations/alpha/alpha_shift_torus.py
 * Witness:      computations/alpha/alpha-shift-torus.witness.json
 * Audit:        docs/audits/2026-05-04-alpha-shift-torus-multiplicative-chain.md
 *
 * Test bench: (2, 3) → 3, (2, 5) → 5, (2, 9) → 9, (3, 4) → 8,
 *             (3, 5) → 10, (3, 7) → 14 — all match k(p−1) and the
 * maximizer is V_{(1^p)} in every case.
 *
 * Used by: prop:alpha-em-shift-multiplicative-chain (refactors α_EM⁻¹
 * = q · [9]_q · [10]_q as q · [α_shift(T_{2,9})]_q · [α_shift(T_{3,5})]_q).
 */
export default proposition({
  label: "prop:alpha-shift-torus-knot",
  title:
    "Pole order at $q=0$ of the torus-knot character: $\\alpha_{\\mathrm{shift}}(T_{p,k}) = k(p-1)$ on $V_{(1^p)}$",
  uses: [
    "def:delta-q-decoration",
  ],
  computation: {
    engine: "sympy",
    script: "computations/alpha/alpha_shift_torus.py",
    witness: "computations/alpha/alpha-shift-torus.witness.json",
    status: "verified",
    requires: ["sympy", "numpy"],
  },
  lean: { ref: "qou:QOU.BraidKnot.AlphaShiftTorus.alpha_shift_torus_knot_seminormal" },
  tags: [
    "alpha-shift",
    "torus-knot",
    "pole-order",
    "seminormal",
    "wedderburn-channel",
    "hoefsmit",
    "delta-q",
    "force-carrier",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean (block sibling): the full-twist bound is proved, not assumed. `BraidKnotOctonion/AlphaShiftTorus/FullTwistValuation.lean` shows $\\gamma^p = L_0 L_1 \\cdots L_{p-1}$ from the braid relations alone, that $\\Delta^2$ acts on every seminormal module $V_\\lambda$ by $q^{2c(\\lambda)}$ (from `seminormalRep_qJM`, Ram 1997 Thm 4.1), and that a matrix with $B^p = c \\cdot 1$ over a valued field has $v(\\mathrm{tr}\\,B)^p \\leq v(c)$ (eigenvalues over an algebraic closure, integrality over the valuation integers). `alpha_shift_torus_knot_seminormal` then gives, for any valuation with $v(q) < 1$ and $q$ not a root of unity, $v(\\chi_{(1^p)}(\\beta_{p,k})) = v(q)^{-k(p-1)}$ (the column has a unique standard tableau) and $v(\\chi_\\lambda(\\beta_{p,k})) < v(q)^{-k(p-1)}$ for every other $\\lambda$; `hFT_of_valuation` supplies the hypothesis `hFT` of the abstract `alpha_shift_torus_knot`. Sorry-free, axioms propext/choice/Quot.sound. The canonical module `BraidKnotOctonion/AlphaShiftTorus/AlphaShiftTorusKnot.lean` still defines alphaShift as $k(p-1)$ for its downstream callers." },
    { kind: "caveat", date: "2026-11-21", body: "$\\alpha_{\\mathrm{shift}}$ is an invariant of the braid $\\beta_{p,k}$, not of the knot: $T_{p,k} \\cong T_{k,p}$ gives $k(p-1)$ against $p(k-1)$. The six pairs of the test bench are an exact-computation check." },
  ],
});
