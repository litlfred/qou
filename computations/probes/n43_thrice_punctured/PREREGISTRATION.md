# N43 and the thrice-punctured line X = P¹∖{0,1,∞} over ℤ and over a commutative ring R
(preregistered 2026-12-13, before any proof)

Owner, 2026-12-13: "etale monodromy Kim P1\{0,1,\infty}? work over Z, comm ring R. limit what is possible".

Literature: Kim, *The motivic fundamental group of P¹∖{0,1,∞} and the theorem of Siegel* (arXiv
math/0409456) gives a p-adic, unipotent-π₁ proof that X(ℤ[S⁻¹]) is finite. Dan-Cohen–Wewers (arXiv
1209.0276, depth two; 1311.7008) make the method explicit via p-adic log and Li₂. Prior in-repo work:
`docs/audits/2026-12-12-basis-free-confinement-level-literature-and-statement.md` §13 (the monodromy
M_{X,Y} as a pure-braid loop in π₁(P¹∖{0,1,∞})). The ½ in N43's premise (q₀−1)/2 needs 2 invertible.

X(R) = {u ∈ R× : 1 − u ∈ R×}. Claims, fixed before proving:
- K1. X(ℤ) is empty.
- K2. Over any commutative R, X(R) is stable under u ↦ u⁻¹ and u ↦ 1 − u (the S₃ action).
- K3. −1 ∈ X(R) iff 2 ∈ R×. When it is, its S₃-orbit contains 2 and ½. So the ½ of N43 exists exactly
  over rings in which X has the point −1; ℤ[½] is the smallest such ring, where X(ℤ[½]) = {−1, 2, ½}
  (elementary, and the case Dan-Cohen–Wewers use to check Kim's conjecture; cited, not re-proved).
- K4 (q-analogue). Over R with q ∈ R× and [2] = q + q⁻¹ ∈ R×, u = −q² ∈ X(R), and the corpus framed weight
  1/[2] = q⁻² z_D equals q·(1 − u)⁻¹. At q = 1 this specialises to the point ½.
- K5 (what monodromy can add). The local monodromy at 0 of the KZ connection on V_l ⊗ V_½ is R₂₁R₁₂
  (Drinfeld–Kohno; literature, not re-proved), already computed exactly as q^(4L·S) with no ½
  (`n43_braid_monodromy`). Kim's method constrains which points exist, not which weight a physical
  term carries.

Verdict rule: K1–K4 proved sorry-free means the ½ of N43 is located arithmetically (it needs the point
−1 of X, or its q-deformation −q²). This is a reduction, not a derivation: nothing in X(R) selects
the weight.
