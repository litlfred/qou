# Bring's surface: an S₅-invariant functional has no nontrivial twisted averages (2027-01-02)

Block: `conj:bring-factorization-homology-s5-action` (folio/speculative-open-problems/q-geometric-langlands/), bean qou-k8dj.
Restated by Carl's tap on 2027-01-02 at 10:33:21Z ("PR: restate with twisted family"). The label stays the same. Lean: [`BringTwistedAveragesVanish.lean`](../../folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/BringTwistedAveragesVanish.lean).
It compiles with no `sorry`, for any monoid acting on any type, with values in a commutative ring.

## Verdict: refuted as stated

Property 1 asks for ω invariant under S₅, and c is a 5-cycle in S₅. So ω(c^j · W_γ) = ω(W_γ) for every j.
The twisted average is then T_k(γ) = (Σ_{j<5} ζ₅^{-jk}) · ω(W_γ) (`twisted_average_eq`).
For k ≢ 0 mod 5, w = ζ₅^{-k} is a fifth root of unity other than 1, and 1 + w + w² + w³ + w⁴ = 0 in a domain (`geom_five_eq_zero`).
Hence T_k(γ) = 0 for every curve, at every q, and in the classical limit (`twisted_average_eq_zero`). Also T_0(γ) = 5 ω(W_γ) (`twisted_average_one`).
So the ratios in property 3 are 0 or undefined for every ω that satisfies property 1.
They cannot be the ζ₅ period ratios of Bring's surface, which are nonzero.
This holds whatever property 2 means, and for any algebra on which S₅ acts.

This is the standard fact that the twisted averages are the projections onto the c-eigenspaces, and that an invariant functional sees only the trivial eigenspace.

## The restatement (chosen)

The page now asks for a family ω_k with ω_k(c · x) = ζ₅^k ω_k(x), not all zero, built from the categorical data, and with the period ratios as ratios of the ω_k(W_γ) in the classical limit.
The twisted averages of any functional have this form: w · T(c · x) = T(x) when c⁵ = 1 and w⁵ = 1 (`twisted_average_cycle`). So the old statement is the special case of a non-invariant ω.
The old text is in fsh-guts at `superseded-wording/2027-01-02-bring-factorization-homology-s5-action/` (7947689ff6).

## Other restatements considered

- Drop invariance under c. Ask for ω invariant under a subgroup that does not contain c, for instance the stabiliser of a point of the quotient.
  Or ask for a family ω_k with ω_k(c · x) = ζ₅^k ω_k(x).
- Keep ω invariant, and put the twist on a second, c-equivariant object. An example is a section of a line bundle on which c acts by ζ₅.

Each of these needs a new statement and Carl's decision. The bullets "The action exists" and "It permutes no handles" on the page are unaffected.

## Literature

Projection onto isotypic components by character sums is standard; see Serre, *Linear Representations of Finite Groups*, §2.6.
