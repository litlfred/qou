import { remark } from "../../schema/builders";

/**
 * The Habiro-tail cyclotomic boundary sits at the keystone order n=5.
 *
 * The binding q-deformation of the na-Stokes period obeys
 *   S(n) = S(n-1) + [n-1]_q S(n-2) + D(n),   S(n) = Σ_{λ⊢n} dim_q(λ),
 * and the Habiro tail D(n) is cyclotomic (a product of cyclotomic
 * polynomials, times the universal (q-1)^2 double root and a q-monomial)
 * exactly for n ≤ 5, going genuinely non-cyclotomic from n = 6.
 *
 * The alignment: n ≤ 5 is EXACTLY the framework's {calibration orders
 * c=1,2,3 → n=2,3,4} ∪ {S₅ keystone n=5}.
 *
 * The ARITHMETIC mechanism (established): S(n)|_{q=1} = Σ_λ f^λ = I(n),
 * the involution/telephone numbers (A000085; RSK), so S(n) is the
 * q-involution / Rogers-Szegő / q-Hermite moment and D(n) is the deviation
 * of its q-lifted 3-term recurrence. Prior analysis (q-involution kernel
 * 2026-06-27 + Habiro-tail Stages 7-9, 2026-06-28) establishes the tail:
 * (q-1)^2 double root × a bar-even cofactor, cyclotomic through n=5,
 * genuinely non-cyclotomic + NON-q-HOLONOMIC from n=6. That is a property
 * of the ALTERNATING-SUM cancellation, not of any individual dim_q.
 *
 * CORRECTION (this PR): every dim_q(λ) = [n]_q!/∏[h]_q is a product of
 * cyclotomics for EVERY n, so single-[m]_q-vs-compound does NOT locate the
 * boundary (a product of several cyclotomics is still cyclotomic). The
 * McKay 2I↔Ê₈ value map (#3685) — at n=5 the four bwS0 classes carry the
 * E₈ marks [1]_q,[4]_q,[5]_q,[5]_q+1 (A₅ ≅ 2I/{±1} icosahedral, A₅ the
 * last McKay-ADE alt. group, A₆=PSL(2,9) non-McKay) — is a true rep-theory
 * COINCIDENCE OF ORDERS, but it does NOT act through cyclotomic-purity of
 * the dims and does not supply the arithmetic mechanism. (Prior wording
 * "4/11 single [m]_q vs 7/7 ⟹ leaves the ring" conflated single-[m]_q
 * with cyclotomic; corrected.)
 *
 * Scope-(a) correlation at 3 tiers (arithmetic / alignment / rep-theory);
 * causation OPEN. The n≥6 non-cyclotomicity is VERIFIED THROUGH n=11, NOT
 * proved for all n (the cofactor's non-q-holonomic degree growth is the
 * structural reason, not yet a proof). No fit, no wiring, no closure.
 * Magnitudes not interpreted (numerology guard).
 */
export default remark({
  label: "rem:cyclotomic-boundary-at-keystone",
  renamedFrom: ["conj:cyclotomic-boundary-at-keystone"],
  title: "The cyclotomic boundary $n \\le 5$ and the quintic order (a reading)",
  uses: [
    "rem:binding-manybody-eq-jet-filtration",
    "meqou-geometry-and-mass:prop:sw-period-residue-sum",
    "rem:calibration-cohomology-alignment",
    "prop:habiro-tail-cyclotomic-iff-n-le-5",
  ],
  computation: {
    engine: "python",
    script: "computations/lever1_cyclotomic_boundary_keystone_conjecture.py",
    witness: "computations/lever1-cyclotomic-boundary-keystone-conjecture.witness.json",
    status: "verified",
  },
  tags: [
    "reading",
    "binding",
    "habiro-tail",
    "cyclotomic",
    "keystone",
    "s5-so3",
    "mckay",
    "e8",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): conjecture to remark, marked as a reading. The mathematics, D(n) cyclotomic exactly for n <= 5, is prop:habiro-tail-cyclotomic-iff-n-le-5. The coincidence with the calibration orders and the quintic order is the reading. The proofs on the page stay." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Partial formalization.** The Lean module [`QOU.Mass.CyclotomicBoundaryKeystone`](../../quantum-observable-universe/lean/QOU/Mass/CyclotomicBoundaryKeystone.lean) formalizes what is honestly provable. ... (with the factors verified equal to Mathlib's cyclotomic polynomials) ... (immediate from $\\mathrm{disc}(\\tilde C)=-44208<0$; Mathlib lacks the discriminant–root-product bridge). The full Tier-2 claim (non-cyclotomic for *all* $n\\geq 6$) is not formalized — it remains verified-through-$n=11$." },
    { kind: "note", date: "2026-11-27", body: "Derived and certified in [`QOU.Mass.CyclotomicBoundaryCertified`](../../quantum-observable-universe/lean/QOU/MassTheory/CyclotomicBoundaryCertified.lean): D(n) is derived from the hook-length definition for 2 ≤ n ≤ 9 (D(2) = D(3) = 0; the old audit table's D(3) = (q−1)²Φ₃ is D(4)), cyclotomic for n ≤ 5, and not cyclotomic for 6 ≤ n ≤ 20 by finite mod-p order witnesses (`not_isCycloProduct_of_witness`; witnesses from `computations/cyclotomic_boundary_certificates.py`). The families n = T_j ± 1 (triangular T_j) are settled for all j by the leading-coefficient/content argument in the block text. All n ≥ 6 stays open." },
    { kind: "note", date: "2026-11-27", body: "Triangular n settled for all j by the power-sum test (|a₁² − 2c·a₂| ≤ c²·deg for any cyclotomic product; [`QOU.Mass.CyclotomicPowerSum`](../../quantum-observable-universe/lean/QOU/MassTheory/CyclotomicPowerSum.lean), sorry-free). The Lean family theorems take the top coefficients of P_n as hypotheses; the partition count supplying them is on paper only. Both tests settle every n ≤ 90 (`computations/cyclotomic_boundary_power_sum.py`). Open: non-triangular n outside T_j ± 1, n > 90." },
    { kind: "note", date: "2026-12-23", body: "D(4), D(5), D(6) derived from the definition of the tail over every commutative ring and every unit q in [`QOU.MassTheory.KeystoneTailDerivation`](../../quantum-observable-universe/lean/QOU/MassTheory/KeystoneTailDerivation.lean) (`D4_eval_eq`, `D5_eval_eq`, `D6_eval_eq`; sorry-free, axioms propext, Classical.choice, Quot.sound). The double root (q−1)² for every n is `tailD_sq_dvd` in `QOU.MassTheory.TailDoubleRoot`." },
  ],
});
