# Dessins d'enfants and Chebyshev polynomials: what survives over the vacuum ring

- **Date:** 2026-12-17
- **Tracking:** part of #15401 (epic `qou-dq3c`, milestone `qou-ifwe`); bean `qou-64k5` (Tranche 2).
- **Source reviewed:** an outside discussion proposing to read the corpus through dessins
  d'enfants and Chebyshev polynomials (owner-directed salvage for MEQOU).
- **Lean:** `folio/quantum-observable-universe/lean/QOU/PreTranscription/T2VacuumRingChebyshevDoubleCover.lean`
  (stage `T2`, strata `V1`/`V2`; lean-direct exit 0; no `sorry`; axioms `propext`,
  `Classical.choice`, `Quot.sound` only).
- **Fitting:** none. No measured value, no numerical evaluation, no `q₀`.

## 1. Verdict

The discussion contains one solid algebraic core and several claims that do not hold. The core is
classical: q-integers and `qⁿ + q⁻ⁿ` are Chebyshev polynomials in the loop value
`δ = q + q⁻¹`, and the passage from `q` to `δ` is a double cover branched at `δ = ±2`. Both are
statements over the vacuum ring `(k, δ)` (stratum `V1`) and its quadratic aether extension
`k_q = k[x]/(x² − δx + 1)` (stratum `V2`), so they belong to Tranche 2. Most of it was already in
the corpus; this audit records what was there, what is new, and what is rejected.

| # | Claim in the discussion | Status | Where |
|---|---|---|---|
| 1 | `[n]_q = S_{n−1}(δ)`, `qⁿ + q⁻ⁿ = C_n(δ)` (rescaled Chebyshev `U`, `T`) | **Already proved** in the corpus; **new:** identification with Mathlib's `Polynomial.Chebyshev.S`, `C` | §2 |
| 2 | Turán/Cassini `S_n² − S_{n−k}S_{n+k} = S_{k−1}²` | `k = 1` already proved; **general `k` proved here** | §2 |
| 3 | Composition `C_m(C_n(δ)) = C_{mn}(δ)` (cabling) | **Already proved** (`adamsChebyshevV_comp`); restated for `chebS` | §2 |
| 4 | `ℤ[q, q⁻¹]` over `ℤ[δ]` is a double cover branched only at `δ = ±2`; even observables in `ℤ[δ]`, odd ones in `h·ℤ[δ]` | **Proved here** in the form valid over every `(k, δ)`; the exact form needs a hypothesis on `2` | §3 |
| 5 | Torus-link genus ladder and Bring's surface | **Exposition only**, standard topology | §4 |
| 6 | Bipartite structure from the dlex order | **Rejected** | §5 |
| 7 | The name "q-Chebyshev" for these polynomials | **Rejected** (the name is taken) | §5 |
| 8 | Abelian `γγ` trees with a tree-level `γγγ` vertex | **Rejected** | §5 |
| 9 | `Gal(ℚ̄/ℚ)` selects among the dessins | **Rejected** | §5 |

## 2. Chebyshev identities over the vacuum ring (`V1`)

Notation of the corpus (`prop:q-integers-over-vacuum-ring`, Lean `chebS`, `chebU` in
`T2VacuumAetherHypothesisStrata`): `s_0 = 2`, `s_1 = δ`, `u_0 = 0`, `u_1 = 1`, both with
`x_{n+2} = δ x_{n+1} − x_n`. With `δ = q + q⁻¹`: `s_n = qⁿ + q⁻ⁿ`, `u_n = [n]_q`,
`h u_n = qⁿ − q⁻ⁿ`, `h = q − q⁻¹`, `h² = δ² − 4`.

**Already in the corpus (not repeated):** the recursions and `[n]_q = u_n`
(`VacuumRingDescent.qint_eq`, `cheb_pullback_specialization`); Cassini
`u_{n+1}² − u_n u_{n+2} = 1` (`chebU_cassini`); `s_{n+1} = u_{n+2} − u_n`
(`chebS_succ_eq_chebU_sub`); composition for the same sequence under the name
`adamsChebyshevV` (`adamsChebyshevV_comp`, `adamsChebyshevV_mul_add_sub`).

**New, proved over every commutative ring `K` and every `δ : K`:**

| Lean name | Statement | Reading at `δ = q + q⁻¹` |
|---|---|---|
| `chebU_add_succ` | `u_{n+m+1} = u_{m+1} u_{n+1} − u_m u_n` | `[n+m+1] = [m+1][n+1] − [m][n]` |
| `chebU_turan` | `u_{n+k}² − u_n u_{n+2k} = u_k²` | `[n+k]² − [n][n+2k] = [k]²` |
| `chebS_sq_sub_hSq_mul_chebU_sq` | `s_n² − (δ² − 4) u_n² = 4` | `(qⁿ + q⁻ⁿ)² − (qⁿ − q⁻ⁿ)² = 4` |
| `chebS_eq_adamsChebyshevV`, `chebS_comp` | `s_m(s_n(δ)) = s_{mn}(δ)` | `q ↦ qⁿ` then `q ↦ q^m` |
| `chebS_eq_eval_C` | `s_n = C_n(δ)`, Mathlib `Polynomial.Chebyshev.C` | — |
| `chebU_succ_eq_eval_S` | `u_{n+1} = S_n(δ)`, Mathlib `Polynomial.Chebyshev.S` | — |

The Turán identity follows from the addition formula: both `u_{n+k+1}² − u_{n+k}²` and
`u_{n+1} u_{n+2k+1} − u_n u_{n+2k}` equal `u_{2n+2k+1}`, so `u_{n+k}² − u_n u_{n+2k}` does not
depend on `n`, and at `n = 0` it is `u_k²`. The norm form is Cassini after substituting
`s_{n+1} = δ u_{n+1} − 2 u_n`. It says that `(s_n, u_n)` solves the Pell-type equation
`x² − (δ² − 4) y² = 4`, i.e. that `qⁿ` has norm one in `k_q` over `k`.

The last two rows connect the corpus sequences to the library: Mathlib's `C` and `S` are the
Chebyshev polynomials rescaled to be monic with integer coefficients (also called
Vieta–Lucas and Vieta–Fibonacci), which is the normalisation that `δ = q + q⁻¹` needs. The
rescaled `C` is the only one of the four families that composes (`Polynomial.Chebyshev.C_mul`).

## 3. The aether ring as a double cover of the vacuum ring (`V2` over `V1`)

Write an element of `k_q = AetherExt K δ` as `u = a + b q`. The deck involution `ι` of the strata
module sends `q ↦ q⁻¹ = δ − q`, so `ι u = (a + δ b) − b q`. Proved, for every commutative ring `K`:

| Lean name | Statement |
|---|---|
| `deck_parity_split` | `u + ι u = 2a + δ b ∈ K`; `u − ι u = b h`; `u + u = (2a + δ b) + b h`; `u · ι u = a² + δ a b + b² ∈ K` |
| `hEl_sq_and_branch_points` | `h² = δ² − 4 = (δ − 2)(δ + 2)`; `ι h = −h`; `(q − 1)² = q(δ − 2)`; `(q + 1)² = q(δ + 2)`; `(a h)(b h) = a b (δ² − 4) ∈ K`; if `δ² − 4` is a unit of `K` then `h` is a unit of `k_q` |
| `deck_fixed_iff` | `ι u = u` iff `2b = 0` and `δ b = 0`; so if `2` is not a zero divisor, the `ι`-fixed elements are exactly `K` |
| `deck_odd_iff` | `ι u = −u` iff `2a + δ b = 0`, and then `u + u = b h ∈ h·K`; every element of `h·K` is `ι`-odd |
| `classical_point_ramified` | at `δ = 2`: `q − 1` is `ι`-odd, `(q − 1)² = 0`, and `q − 1 ∈ h·K` forces `2` invertible in `K` |

So the discussion's "even observables live in `ℤ[δ]`, odd observables in `h·ℤ[δ]`" is correct in
this precise form. Twice any element splits as an even part in `K` plus an odd part in `h·K`; the
even part is the trace and the odd part is read off the `q`-coefficient. The even half is exact
whenever `2` is a non-zero-divisor (`deck_fixed_iff`). The odd half is exact when `2` is
invertible, and fails at the branch value otherwise: over `ℤ` at `δ = 2` the element `q − 1` is
odd, nilpotent and outside `h·ℤ` (`classical_point_ramified`). Nilpotence is what ramification
looks like in the ring: the two roots `q`, `q⁻¹` of `x² − δx + 1` collide at `δ = ±2`, where
`q = ±1`, and are separated wherever `δ² − 4` is invertible.

**Not formalised (standard, stated without proof here):** for the universal case `K = ℤ[δ]` with
`δ` an indeterminate, `k_q = ℤ[q, q⁻¹]` and the odd elements are exactly `h·ℤ[δ]`. This follows
from `deck_odd_iff` because `δ` and `2` are coprime primes of the factorial ring `ℤ[δ]`: from
`2a + δ b = 0` one gets `a = −δ c`, `b = 2c`, hence `u = c h`.

**Relation to open N-table items (readings, not results).**

- N32 (CPT): the deck involution is the bar involution `q ↔ q⁻¹`. The split above is the
  statement that a bar-even quantity needs only `(k, δ)` and a bar-odd one is `h` times such a
  quantity. It does not by itself identify `ι` with any physical conjugation.
- N68 (`q = ±1` special): `δ = ±2` are the only branch values, by `h² = (δ − 2)(δ + 2)`.
- N20 (hyperbolic positivity for `δ > 2`): over an ordered ring, `δ > 2` gives `δ² − 4 > 0` and
  `u · ι u = a² + δ a b + b²`; no positivity statement is proved in this module, which is
  order-free by design.

## 4. Topology ladder (exposition only)

Standard facts, recorded so that the reading is available; nothing in this section is used by a
proof, and no new claim is made.

- The torus link `T(2, m)` has Seifert genus `⌊(m − 1)/2⌋` (a knot for `m` odd, a two-component
  link for `m` even): `T(2, 4) → 1`, `T(2, 6) → 2`, `T(2, 8) → 3`. In general `T(p, q)` with
  `gcd(p, q) = 1` has genus `(p − 1)(q − 1)/2` \[Rolfsen, *Knots and Links*, §7.D\].
- `T(3, 5)` has genus `(2 · 4)/2 = 4`, the genus of Bring's surface.
- Bring's surface carries the regular map of type `{5, 4}` with automorphism group `S₅`; the
  quotient by `S₅` is the sphere with three cone points of orders `(2, 4, 5)`, so the quotient map
  is a Belyi map and the `{5, 4}` map is its dessin \[Weber, *Kepler's small stellated
  dodecahedron as a Riemann surface*, Pacific J. Math. 220 (2005)\].
- The Chebyshev polynomials are Shabat polynomials: `T_n` is branched only over `±1` and `∞`, and
  its dessin is a path with `n` edges \[Lando–Zvonkin, *Graphs on Surfaces and Their
  Applications*, §2.2\]. After rescaling this is the statement of §3 that `s_n` is branched over
  `δ = ±2`.

The coincidence `g(T(3, 5)) = 4 = g(Bring)` is a numerical equality of genera. The corpus has
related Lean (`LeptonLadderSeifertRibbonGenusCutoffN5`, `bringSurfaceGenus`); this audit adds no
identification between the Seifert surface and Bring's surface.

## 5. Rejected, with the reason

1. **Bipartiteness from the dlex order.** The dlex order on braid words is a choice of rewriting
   system for normal forms. A dessin's black/white colouring is a property of the covering map
   (the fibres over `0` and `1`). A different admissible order gives the same algebra and a
   different "colouring", so nothing bipartite is defined this way.
2. **"q-Chebyshev".** That name denotes the Al-Salam–Ismail polynomials, which satisfy a
   recursion whose coefficients depend on `n` \[Al-Salam, Ismail, *Orthogonal polynomials
   associated with the Rogers–Ramanujan continued fraction*, Pacific J. Math. 104 (1983)\]. The
   polynomials here are the ordinary Chebyshev polynomials evaluated at `δ`; the recursion has
   constant coefficients. The corpus should say "Chebyshev polynomials in `δ`".
3. **Abelian `γγ` trees.** There is no tree-level three-photon vertex, so a tree built from such
   vertices does not describe a process of the model. The photon is the `B₃`-conjugacy class of
   `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`; nothing in this audit changes that.
4. **Galois selection.** The Chebyshev Shabat polynomials and Bring's curve are defined over `ℚ`,
   so `Gal(ℚ̄/ℚ)` fixes their dessins. The only involution acting on the structures above is the
   deck involution `ι`. No statement that the absolute Galois group selects a particle, a
   generation or a surface is supported.

## 6. Literature checked

- Mathlib, `Mathlib/RingTheory/Polynomial/Chebyshev.lean`: `T`, `U`, `C`, `S`, `C_mul`,
  `C_mul_C`. The identities of §2 except the Turán identity for general `k` have
  counterparts there for the polynomials; the corpus sequences were not connected to them before.
- T. J. Rivlin, *Chebyshev Polynomials*, 2nd ed., Wiley 1990: composition (Ch. 1), the Pell
  equation `T_n² − (x² − 1)U_{n−1}² = 1` (Ch. 1), which is the norm form of §2 after rescaling.
- P. Turán, *On the zeros of the polynomials of Legendre*, Časopis Pěst. Mat. Fys. 75 (1950),
  113–122; for Chebyshev polynomials the Turán expression is an exact identity, a special case of
  the Catalan-type identity for Lucas sequences `u_{n+k}² − u_n u_{n+2k} = Q^n u_k²` with `Q = 1`
  \[P. Ribenboim, *The New Book of Prime Number Records*, Springer 1996, §2.IV\].
- C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. VI: q-integers.
- S. Lando, A. Zvonkin, *Graphs on Surfaces and Their Applications*, Springer 2004, §2.2:
  Chebyshev polynomials as Shabat polynomials.
- M. Weber, Pacific J. Math. 220 (2005), 167–182: Bring's curve and the `{5, 4}` tiling.
- W. A. Al-Salam, M. E. H. Ismail, Pacific J. Math. 104 (1983), 269–283: the polynomials that
  carry the name "q-Chebyshev".

None of the identities is new mathematics. What is new is that they are stated and machine-checked
at the weakest stratum that admits them, with no chiral root in §2 and no field anywhere.

## 7. Follow-ups (not done here)

- Prose: `prop:q-integers-over-vacuum-ring` could cite the Turán identity and the Mathlib names;
  that is a content change and goes to the owner first.
- Formalise the universal case of §3 (`K = ℤ[δ]`, odd part exactly `h·ℤ[δ]`).
- An ordered-ring companion for N20 (`δ > 2`), outside the `T2` stage.
