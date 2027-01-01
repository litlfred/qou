---
$schema: bean/1.0.0
id: qou-btp1
title: "Exploration & tension record: Bring/brane-tower projections, [CommRing R] EDs, and 27 Dec braid-trace mass ruling"
type: research
status: open
priority: normal
created_at: 2027-01-01T00:39:37Z
updated_at: 2027-01-01T00:39:37Z
tags:
  - brings-surface
  - brane-tower
  - exceptional-divisor
  - dilogarithm
  - tension-record
---

# Exploration & 27 Dec Tension Record (Owner Tap: "A Explore, tension recorded" — Report Only, Nothing Adopted)

Picked up the stalled 2026-12-31 `qou-sw31` mass-tower exploration at the owner's pointers:
- *"V on the central pentagon, the others in the exceptional divisors (ED) of the projection from Bring's surface to the (quantum/projective?)-sphere going around the holes — see also the projection in the brane tower."*
- *"not sure why ... P^1(C) and not commring R or so.."*

## 1. Quantum Sphere vs Projective Line over `[CommRing R]`

- **Quantum sphere `S^2_q` ruled out over commutative rings:** `QOU/QuantumGroup/PodlesFamilyBring.lean` proves that any flat quantization of Bring's surface receiving any Podleś sphere algebra with classical limit `pi_3` forces the Poisson bracket to vanish at all 12 ramified icosahedral vertices (`poisson_vanish_at_ramified`), whereas every Podleś bracket vanishes only on the plane `A = 0` (`height_zero_of_bracket_zero`), and the 12 icosahedral vertices are not coplanar (`icosahedron_not_coplanar`). Also `A_5` cannot act on `S^2_q` for `q != 1` (`2026-12-27-bring-cover-meets-sphere.md` §5).
- **Only classical `P^1_R` (Archimedean `P^1(C)`) works as target:** degree-3 `pi_3: B_R -> P^1_R` (`A_5`-equivariant, 12 icosahedral branch points, `12+12` pentagons; `DegreeThreeFromQuadric.lean`) and degree-6 pair-coordinate `pi_z: B_R -> P^1_R` (regular `S_3`-Galois cover, 6 branch points, 6 blow-up spheres `S_c`, pulls back Hopf bundle to `L(B)` with `e = 6*(-1) = -6`; `ColourCubicPairCoordinates.lean` over any `[CommRing R]`).
- **`def:exceptional-divisor` gap:** `folio/meqou-foundations/quantum-observable-universes/exceptional-divisor.md` hard-codes `P^1(C)` with angles `(phi, psi)` despite `exceptional-divisor.ts` noting generic `[CommRing R]` content (`lean.validation: not_checked`). Queued for `[CommRing R]` promotion (`P^1_R = Proj(bigoplus I^d/I^{d+1})`, Veronese/Killing null conic `h^2 + 4ef = 0`, Segre quadric `P^1_R x_R P^1_R`, `O_q(SL_{2,R})^{R^x}`) keeping `P^1(C)` as Archimedean specialization.

## 2. Brane-Tower Projections on `origin/main`

- Algebraic retraction `r_{n+1}: A_{n+1} -> A_n` and idempotent descent projection `tau_hat_n = l_n o d_{n+1}` (`recursive-brane-tower.md`, `descent-involution.md`); Killing null conic `P^1_R subset P(sl_{2,R})` inside defining boundary `partial A_1` (`brane-boundary-exceptional-object.md`).
- Geometric frame tower `... -> S_3 -> S_2 -> S_1 -> M` (`brane-tower-levels.md`): `S_{>=2}` have orthogonal-group fibres (not state bundles) and are not obtained via `tau`.
- Holomorphic jet tower `J^n T B -> J^{n-1} T B` (`jet-tower-splitting-bring.md`): `e_n propto 3n(n-3)`, splitting uniquely at `n = 3` (Bol operator; vanishes smoothly; not the gerbe class `kappa_n`, which requires extra central-extension data per `p3-blowup-yekutieli.md`).

## 3. Three Integration Domains Tested under `INN(G_q)` (`ker Phi = 1`)

1. **Closed ED (`P^1`, `S_c`, or closed `B`):** identically `1` by 2D Stokes (G2). Even with non-injective `ker Phi = U(1)`, `H^2(Sigma, Z) = Z` yields only a discrete integer (e.g. `-6`), not a continuous dilogarithm.
2. **Pentagon face `P` with boundary:** `MI int_P = Hol_alpha(partial P)` survives, but a dilogarithm requires logarithmic KZ poles + Heisenberg `INN(H)` (not `INN(G_q)`), and taking a matrix trace annihilates `Li_2(-z)` (`2026-12-31-dilogarithm-heisenberg-simplex.md` §4). Also picking one "central" pentagon breaks `A_5`/`S_5` transitivity.
3. **Handle cycles (`H_1(B) = 2 W_4`):** 1D holonomy / Coleman-KZ iterated integrals survive (pure braid monodromy `P_3` under `pi_z`), but `H_1(B)` has no `A_5`-invariant 1-cycle, and `B \ P` is redundant with `P` unless extra branch-point punctures are cut.

## 4. Tension with 27 Dec Ruling (`mass = braid trace, no geometric factor`)

- **Conflicts:** Adding a geometric/pentagon/ED integral *into the mass formula* directly contradicts the 27 Dec ruling (`def:mass-identity`), `prop:topological-mass` (traces vanish on `ker r`), and `prop:mass-not-holonomy-plus-dilogarithm` (trefoil has smaller mass than unknot).
- **Five unconstructed bridges:** (i) no canonical central pentagon; (ii) no identification of `S_p` with the base `P^1_R` of `pi_3` or `pi_z` (explicitly declined in `bring-and-exceptional-divisor.md`); (iii) `D_r, D_g, D_b` on `higgs-t28.md` are defined nowhere; (iv) brane tower does not supply central gerbe extensions; (v) no derivation equating the free simplex endpoint `z` with a braid quantity `|V|`.
- **Viable non-mass route (no tension):** Study punctured Bring surfaces with 1D unipotent KZ/Coleman handle periods or Bloch/Ptolemy coordinates strictly as a *pre-trace / cohomological* origin of dilogarithm structure, never as an additive mass term.
