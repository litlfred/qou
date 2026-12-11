# ν_q route B*, item (iv): from a 1-D density to a vector velocity (bean `qou-ff5v`)

2026-11-30. Interactive research child of route B* (`qou-jvlg`), under epic `qou-qrrb`.
Owner, verbatim, 2026-11-30: *"do all"* (answer to the card "What should B* do next?").
Builds on `docs/audits/2026-11-30-qns-nu-q-route-b-star.md` (checks K1–K15, PR #10499)
and the ASEP child's `computations/asep_hecke_probe.py` (PR #10498), check A6, which
already shows the multi-species σ satisfies the Hecke and braid relations. Neither is redone.

**This memo changes no paper content.**

- Exact probe: [`computations/qns_nu_q_b_star_multispecies_probe.py`](../../computations/qns_nu_q_b_star_multispecies_probe.py)
  (sympy, symbolic, no float; checks V1–V9 with negative controls, all PASS, about 2 s).
- Lean: [`QOU/FluidDynamics/HeckeMultispeciesLift.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/HeckeMultispeciesLift.lean)
  (`lake env lean`, 0 `sorry`, no axioms). The m = 3 case: Hecke quadratic relation,
  left–right symmetrisation, both threshold lumpings, diagonal Euler Jacobian.

## 0. Headline

1. **The multi-species lift gives a vector of N − 1 copies of the 1-D model, and no new
   transport number.** Each cumulative class η_{≥k} (species k or higher counted as a
   particle) evolves **exactly** as the one-species tick, in both readings R1 and R2.
   This holds per bond (V3, Lean `tick3_lump1`, `tick3_lump2`), so it holds under every
   clock and on every chain. The transport numbers are the 1-D table of the B* memo §3,
   component by component.
2. **The diffusion matrix is isotropic in species space; the Euler part is not.** In weak
   asymmetry the diffusion matrix is D = (δx²/δt)·g·I_{N−1}, with g = p₋ = 1/(q²+1) for R1
   and g = s = [2]_q/(2q) for R2 (V2, V6). It is independent of N. The Euler fluxes
   decouple into N − 1 Burgers equations for the cumulative densities R_k, with distinct
   characteristic speeds (1 − q⁻²)(1 − 2R_k) (V5, Lean `euler_jacobian_diag`). Those speeds
   are ordered by species, so the inviscid part is anisotropic.
3. **The vector lives in species space, not in physical space.** All N − 1 components move
   along the one lattice axis. Nothing maps N to a spatial dimension d, so N is not forced.
   Every field on one axis has zero curl, so the lift carries no circulation.
4. **At fixed q > 1 there is no finite viscosity tensor.** Each component is exactly 1-D
   ASEP, which is superdiffusive in the KPZ class (V8 and Balázs–Seppäläinen 2010, cited from
   the record, not read). A finite D exists only in the weakly asymmetric scaling, and there it is g·I.
5. **The fair coin persists.** The R1 diagonal entry is p₋(1) = ½ at q = 1 for every N (V7).
   No entry equals ℏ_q/2 identically.
6. **Mass (owner: "Let B* decide").** Per component, Nelson matching gives the 1-D
   value of K15: m = ℏ_q/(4g²δx²) at consistency (V9). **The lift adds no mass constraint.**
   It does not imply m = 1 (see §6).

Scope. Headline 1 is **scope (b) within the stated class**: the class is the multi-species
stochastic R-matrix ASEP (R2) and stirring (R1) lifts on a 1-D chain, under any clock.
The proved invariant is the per-bond intertwining Π_k T_N = T_2 Π_k (V3, Lean). Every
density transport coefficient of a class η_{≥k} equals a 1-D one. Headline 3 is
**scope (a)**: these lifts alone do not produce a spatial vector velocity. Other
carriers were not tried: a d-dimensional bond lattice, or the Kuniba–Maruyama–Okado
three-dimensional R / tetrahedron-equation models (§5).

## 1. Corpus-grep (path 2, `folio/`; paths 1, 3–7 as in the options memo §1)

| searched | found |
|---|---|
| `multi-species`, `multispecies`, `second-class`, `stochastic R-matrix`, `Kuniba`, `gl_N` / `gl(N)` in `folio/quantum-observable-universe/` | **nothing** in the transport or fluid chapters. `GL_n` appears only in `mass-theory/springer-fibre-convention-scope.md` (Springer fibres; unrelated). |
| spatial dimension tied to rank or species count | nothing |
| `docs/audits`, `computations` | the ASEP child, PR #10498: A6 shows the 3-species σ satisfies Hecke + braid, and A6b forces the Markov weights for m local states. It has no hydrodynamics. |

Scope (a): no corpus block fixes N, a species-to-direction map or a vector transport coefficient.

## 2. The models

Local states 0 < 1 < … < N − 1 (0 = hole). N is the N of U_q(gl_N).

| | R1 (corpus `prop:hecke-markov-transition`, lifted) | R2 (σ/q, Hecke-faithful; A6 convention) |
|---|---|---|
| bond | K = p₊·1 + p₋·P (P = site swap), species-blind | for a pair {hi, lo}: (hi, lo) → (lo, hi) with prob 1; (lo, hi) → (hi, lo) with prob q⁻²; equal species stay |
| symmetric part (T + PTP)/2 | K itself: stirring at p₋ | **species-blind stirring at s = (1 + q⁻²)/2 = [2]_q/(2q)** (V2, Lean `tick3_symmetrised`) |
| antisymmetric part | 0 | (1 − q⁻²)/2 × (species-ordered drift) |
| Hecke quadratic for σ = qT | — | V1 (N = 2..5), Lean `tick3_quadratic` |

## 3. Results (probe V1–V9)

**V3: lumpability, the key fact.** Let π_k(a) = [a ≥ k] and let Π_k be the two-site lumping
matrix. Then Π_k T_N = T_2 Π_k (R2) and Π_k K_N = K_2 Π_k (R1), for every k = 1..N−1 and
N = 2..5. This is a per-bond identity, so it passes to every product and sum of bond
operators: Poisson, brickwork and BGK clocks, any length, open or ring. V4 checks the
full-chain generator directly (ring L = 4, N = 3; open L = 3, N = 4). *Control:* the
non-threshold lumping a ↦ [a = 1] fails for R2 and holds for R1. Species order matters
only in R2.

**V5: Euler level.** On a ring, the uniform law on each particle-number sector of the 1-D model
is stationary (L = 5). Translation-invariant ergodic stationary laws of ASEP on ℤ are
Bernoulli (Liggett; record only). So the class-k current is J_k = (1 − q⁻²)R_k(1 − R_k), and
the species currents are j_a = J_a − J_{a+1}. For N = 3, 4 the Jacobian ∂j/∂ρ is diagonal in the
coordinates R_k = Σ_{a≥k} ρ_a, with eigenvalues (1 − q⁻²)(1 − 2R_k). The cumulative densities
are Riemann invariants, and the system is N − 1 uncoupled inviscid Burgers equations.

**V6: diffusion matrix.** The stirring part closes linearly. G η_a(x) = s·Δη_a(x) for R2's
symmetric part and p₋·Δη_a(x) for R1, for every species a and site x (ring L = 4, N = 3).
*Control:* the full R2 generator does not close; it has the Burgers term. So in weak
asymmetry D = (δx²/δt)·g·I_{N−1}. D ∝ I is invariant under any linear change of
variables, so it is the same in ρ and in R coordinates.

**V7: the ½.** Diagonal entries at q = 1: ½ (R1) and 1 (R2), for every N.

**V8: no finite viscosity at fixed q > 1.** ∂²J_k/∂R_k² = −2(1 − q⁻²), which is zero iff q = 1.
Each component is exactly 1-D ASEP (V3). At fixed q ≠ 1 its integrated current variance grows
as t^{2/3} (Balázs–Seppäläinen 2010; record only). So the Green–Kubo diffusivity diverges.

**V9: mass.** See §6.

## 4. Answers to the brief

**Isotropic or anisotropic viscosity tensor?** Both, in different parts. The dissipative part
(weak asymmetry) is exactly isotropic in species space, D = g·I_{N−1}, because the symmetric part
of the Hecke tick is species-blind stirring (V2). The inviscid part is anisotropic: each
species class has its own characteristic speed (V5). At fixed q > 1 the dissipative part does
not exist as a finite tensor (V8). Note the rank. D_ab is a rank-2 *diffusivity* on densities. A
d-dimensional Newtonian viscosity is a rank-4 tensor acting on ∂_i u_j, with shear and bulk
parts. The species lift supplies no candidate for the shear part.

**Which N maps to d? Is it forced?** No N maps to d. The N − 1 components are conserved
species charges, and all of them move along the same axis. Nothing in U_q(gl_N), the
stochastic R-matrix or the corpus ties N − 1 to a spatial dimension (§1; scope (a)). Setting
N − 1 = d by hand would be a free choice, and it was not made. The ½ would not depend on it:
by V6 every diagonal entry is g, whatever N.

**Does the ½ / fair-coin structure persist?** Yes, exactly, for every N (V7). It persists
because each class η_{≥k} *is* the 1-D model (V3). The lift cannot change it.

**Does the viscosity act on u (current velocity) or on w (drift)?** (Route C question, relayed
by the parent.) D multiplies Δρ, so it is a density diffusivity. In Nelson's decomposition
the forward drift is b = v + D∇ln ρ: the current velocity v plus the osmotic velocity. The
lattice D therefore enters through the osmotic part of the drift w = b, not as a viscosity
acting on the current velocity v. Circulation quantisation lives in v and needs a curl. In this
lift every field lives on one axis, so the curl is identically zero (scope (a)).

## 5. What would be needed, and what was not tried

A spatial vector velocity needs bonds in d ≥ 2 directions. Type-A Hecke relations need a
linear order of strands, and a square lattice's bonds are not a Coxeter chain. Two candidate
carriers were not tried here: (i) one Hecke chain per lattice axis with a cross-axis coupling;
(ii) the Kuniba–Maruyama–Okado multi-species models from the tetrahedron equation, whose
three-dimensional R acts on layers. Both are known from records only (arxiv.org is blocked;
nothing read or ingested). Either would be a new modelling choice, and the owner should be
asked before one is pursued.

## 6. The mass, and the m = 1 warning (owner: "Let B* decide"; "it m=1 is result---- warn me")

Per component, Nelson matching ν = (δx²/δt)·g = ℏ_q/(2m) gives m_N = ℏ_q δt/(2δx² g). Requiring
consistency with q-PV = NT (m_PV = T_q δt²/δx², T_q = ℏ_q) forces δt = 1/(2g) and
m = ℏ_q/(4g²δx²), the 1-D K15 value, for every component and every N (V9). **B*'s choice from
the list {1, ℏ_q, ℏ_q[n]_q, [n]_q/ℏ_q, none}: the lift adds "none", that is, no new constraint.**
The 1-D answer stands: m → ℏ_q at leading order (δx = 1), not exact.

**m = 1 does not follow from the lift.** One sub-case comes close. R2 with s(1) = 1 at q = 1,
at the consistent δt = 1/(2s) = ½, gives m = ℏ_q/(4s²δx²) → ℏ_q/4 at δx = 1, not 1.
Anti-fit audit of every chart, unit and normalisation behind V1–V9:

| choice | value | forced? | could it have been tuned toward ℏ_q/2 or m = 1? |
|---|---|---|---|
| number of states N | 2..5 checked; results N-independent | not forced; nothing depends on it | no: V3 and V6 make every transport number N-independent |
| Poisson rate per bond | 1 | convention, as in the B* memo | rescales δt only, which consistency fixes |
| lattice spacing δx | 1 | **not forced** (as in the B* memo §9) | yes in principle: m ∝ 1/δx². Not used for that. |
| δt | 1/(2g) | forced by m_PV = m_N | no |
| T_q | ℏ_q | corpus `def:quantum-temperature` | no |
| species order (hi drifts right) | A6 convention | a mirror choice; flips the sign of the drift only | no: D is mirror-symmetric (V2) |
| Bernoulli stationarity | Liggett, record only | theorem (cited, not read) | no |

## 7. Sources (records only; arxiv.org blocked; nothing ingested)

Alcaraz–Rittenberg, *Phys. Lett. B* 314 (1993) (Hecke ↔ exclusion). Liggett, *Interacting
Particle Systems* (1985), Ch. VIII (ASEP invariant measures). Balázs–Seppäläinen, *Ann. Math.*
171 (2010) (order of current variance in ASEP, t^{2/3}). Kuniba–Maruyama–Okado, multi-species
TASEP/ASEP and the tetrahedron equation (2015–2016 papers). Spohn, *J. Stat. Phys.* 154 (2014)
(nonlinear fluctuating hydrodynamics, multi-component). None was read in full here. The
lumpability (V3) is proved here directly and does not depend on any of them.

## 8. The Kuniba–Maruyama–Okado route (owner card tap, 2026-11-30: "Kuniba–Maruyama–Okado models")

**Update (2026-11-30, after un-parking): sources now read** from `library/arxiv-1506.04490v3`, `-1509.09018v1`, `-1511.09168v2`, `-1602.04574v2`, `-1602.00764v1`, `-1604.08304v4` (ingested by the ν_q lead, #10507). Verified: the n-TASEP is on a one-dimensional periodic chain with (α, β) → (β, α) for α > β at uniform rate (1509.09018 §2.1, eq. 2.2), which is exactly the x = 0 case of V10; the 3-D R enters the steady state as Tr(X_{σ1}⋯X_{σL}), "a partition function of a 3D lattice model" built from layer-to-layer transfer matrices (1509.09018 §1, §4), not the dynamics. The n-TAZRP is on a one-dimensional periodic lattice (1511.09168 §1, §2.1). The text below is kept as written before reading.

**Source status (as first written): none of the KMO papers could be read.** arxiv.org is blocked, the
paper-search tools returned nothing (OpenAlex and Semantic Scholar queries, and an arXiv read of
1509.09018, all came back empty), and no KMO item is in `library/` or on project storage.
Everything in this section that is attributed to KMO is from records and memory. It is flagged as
**unverified**, and no conclusion below depends on it except where stated.

Records (titles and venues from memory, unverified): Kuniba–Maruyama–Okado, *Multispecies
TASEP and combinatorial R*, J. Phys. A 48 (2015); *Multispecies TASEP and the tetrahedron
equation*, J. Phys. A 49 (2016); *Multispecies totally asymmetric zero range process I, II*
(2016); Kuniba–Mangazeev–Maruyama–Okado, *Stochastic R matrix for U_q(A_n^(1))*, Nucl. Phys.
B 913 (2016); Kuniba, *Quantum Groups in Three-Dimensional Integrability* (Springer, 2022).

**Unverified reading.** In these works the particles live on a **1-D ring**. The 3-D R (a
solution of the tetrahedron equation) enters through the *auxiliary* spaces of the
matrix-product stationary measure, layer by layer. If so, the tetrahedron equation's third
dimension is not a spatial direction of the particle system.

**Exact, and independent of that reading (V10).** The lumpability Π_k T_N = T_2 Π_k holds as
an identity in an arbitrary left-hop probability x, including x = 0. The n-species TASEP is the
x = 0 point. So that model, whatever builds its stationary measure, is N − 1 exact copies of
1-D TASEP, and it gives no spatial vector velocity. This rests on the TASEP's bond rule, which is
standard. It does not rest on the unread papers.

**Not covered (open, scope (a)).**
1. The KMO multi-species **zero-range** processes (multiple occupancy; stochastic R for symmetric
   tensor representations). Their rates are not reconstructed here, because doing that from memory
   would be guessing. Whether a threshold lumpability holds for them is untested.
2. Whether any **stochastic process on a genuinely 3-D lattice** can be built directly from the
   3-D R. This would need a stochastic normalisation of the 3-D R itself. It is the real d = 3
   question, and it is blocked on reading the sources.

**Source route found after parking** (relayed by the ν_q lead, 2026-11-30 ~13:41Z): `export.arxiv.org` serves the PDFs (`https://export.arxiv.org/pdf/<id>`; search `https://export.arxiv.org/api/query?search_query=au:Kuniba+AND+au:Okado+AND+au:Maruyama`). Papers: 1506.04490, 1509.09018, 1511.09168, 1602.04574, 1602.00764, 1604.08304. Ingest with `cat-harness-tools/scripts/pdf-structure.py <pdf> --outdir library`; write `licence.json` by hand from the abs page; keep PDFs out of the repo. (A fetch from this child session was refused by the session's permission layer.)

**Parked** (owner card tap "Park it", 2026-11-30); ingestion bean `qou-e81b`. When resumed: ingest the KMO TASEP-tetrahedron paper and the stochastic-R paper (or Kuniba's book,
Ch. on stochastic models) under `skills/local/document-intake.md`, then test items 1 and 2 exactly.

## 9. Carrier (3), surface braids / affine Hecke: pre-registration

Owner, verbatim, 2026-11-30: *"2 3 --- see recent work on networks and resistance and graphs"*.
It was recorded on branch `claude/nu-q-rulings-electrical-2026-11-30` and relayed by the parent.
Split: the parent takes (2), the d-dimensional electrical-network carrier. This child takes (3).
Written at ~13:50Z, **before** any check below was run.

**Corpus-grep (path 2).** `double affine`, `DAHA`, `Cherednik`, `surface braid`, `elliptic braid`,
`annular braid`, `B_n(T`: **0 hits** in `folio/quantum-observable-universe` (`.md` and `.lean`).
`affine Hecke`: one prior-art block (`braids-and-knots/affine-hecke-homology-prior-art.md`,
Solleveld). `torus braid`: braids *of torus knots*, not braids *on a torus*. Scope (a): the corpus
has no surface-braid carrier.

**Object.** A Markov carrier on a surface Σ is a representation of the braid group B_n(Σ), or
of its Hecke quotient, in which each generator acts as a positive scalar times a
column-stochastic matrix. The crossing is σ = q·T, with T stochastic, as in R2. Loop or
translation generators act as particle moves.

**Invariant used (registered now).** In such a representation 1ᵀ is a common left eigenvector,
so g ↦ (its eigenvalue on 1ᵀ) is a homomorphism χ: B_n(Σ) → (ℝ_{>0}, ×), with χ(σ_i) = q. A
homomorphism to an abelian group kills commutators. So q is constrained by H_1(B_n(Σ)).

Pre-registered checks and predictions:

- **S1 (annulus = affine type Ã).** The ring exclusion representation (σ_0 is the wrap bond, τ the
  rotation) satisfies τσ_iτ⁻¹ = σ_{i+1} (indices mod L) and the braid relations including σ_0. This is an
  exact sympy check at L = 3, 4. χ(τ) = 1 and χ(σ) = q impose no constraint on q. *Prediction:* q free; the carrier is a ring,
  so 1-D; no new transport number (V4 already covers the ring).
- **S2 (closed surfaces: torus, genus g ≥ 1, and sphere).** A strand pushed around the
  boundary word of the surface (∏[a_r, b_r] for genus g; trivial for the sphere) equals, up to
  orientation, the strand encircling the other n − 1 strands: σ_1⋯σ_{n−1}²⋯σ_1. This is a
  geometric argument; Bellingeri 2004 gives the presentation (record only, not read). So
  χ(σ)^{±2(n−1)} = 1. Positivity then forces **q = 1**. *Prediction:* any Markov Hecke carrier on a
  closed surface with n ≥ 2 sits at the symmetric point, the fair coin p₋ = ½, with no
  asymmetry. This is scope (b), with the invariant being the character χ. The abstract step goes into Lean.
- **S3 (DAHA = Hecke quotient of the central extension of B_n(T²)).** If the boundary-word relation
  carries a central element c ↦ 𝔮, the character gives 𝔮·q^{±2(n−1)} = 1. *Prediction:* a positive
  Markov DAHA carrier needs 𝔮 = q^{∓2(n−1)}, which **depends on n**. A carrier at fixed 𝔮 works for
  at most one particle number, so it is not a lattice gas with varying density. The exact
  convention for c is from memory, so this check is limited to the n-dependence.
- **S4 (planar surfaces with k ≥ 2 boundary circles, i.e. punctured disks).** Loop generators around
  the punctures leave σ free in H_1, so q is unconstrained. Whether a genuinely 2-D lattice gas
  arises there is **not tested** in this round (scope (a)).

Success criterion: an exact statement with no free number. No N, chart, clock, m or 𝔮 is picked to
reach ℏ_q/2. The m = 1 warning rule applies.

## 10. Carrier (3): results (probe S1–S3, all PASS; Lean `SurfaceBraidMarkovCharacter.lean`)

- Exact probe: [`computations/qns_nu_q_b_star_surface_braid_probe.py`](../../computations/qns_nu_q_b_star_surface_braid_probe.py) (about 1 s).
- Lean: [`QOU/FluidDynamics/SurfaceBraidMarkovCharacter.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/SurfaceBraidMarkovCharacter.lean)
  (`lake env lean`, 0 `sorry`, no axioms): `chi_conj`, `chi_commutator`, `chi_braid_eq`, `torus_forces_one`.

| | prediction (§9) | result |
|---|---|---|
| **S1** annulus / affine Ã | q free; ring; no new number | **as predicted.** The ring exclusion representation satisfies every affine relation: τσ_iτ⁻¹ = σ_{i+1 mod L}, Hecke, braid including the wrap bond, far bonds commuting (L = 3, 4, 5). χ(σ) = q, χ(τ) = 1. The affine carrier is the 1-D ring of V4, so the transport numbers are the 1-D table. |
| **S2** closed surface, n ≥ 2 | q = 1 | **as predicted.** χ(σ)^{2(n−1)} = 1 with q > 0 forces q = 1 (n = 2..6 in sympy; Lean `torus_forces_one` for any k ≠ 0). **Scope (b)** for Markov Hecke carriers on a closed surface. The invariant is the positive character χ given by 1ᵀ. The one cited input is the boundary-word relation of B_n(Σ) (Bellingeri 2004, record only), which enters Lean as the hypothesis `hrel`. |
| **S3** DAHA-type central extension | required 𝔮 depends on n | **as predicted.** 𝔮(n) = q^{∓2(n−1)}, and 𝔮(n) = 𝔮(n′) for n ≠ n′ iff q = 1. A fixed-𝔮 Markov DAHA carrier exists for at most one particle number. |
| **S4** punctured planar surfaces | q free; 2-D lattice gas untested | **not tested** (scope (a)); handed to the d-dimensional carrier (2) by owner ruling ("Record and stop", 2026-11-30). |

**Reading.**
1. On a closed surface the only Markov Hecke tick is the **symmetric** one. So the surface carrier
   reproduces exactly the fair coin p₋ = ½ and no q-dependence at all. At q = 1 the
   electrical form of the crossing (ElectricalTL, 1 + d·a + a² = 0 with d = −[2]_q) has the double root
   a = 1, d = −2: unit conductance. This was observed, not chosen.
2. The surfaces that leave q free (the annulus, and planar surfaces with holes) either reduce to the 1-D ring (S1)
   or are untested (S4).
3. **Mass:** no new constraint. At q = 1, ℏ_q = 0, so ν = ℏ_q/2 = 0 while g = ½. The closed-surface carrier
   **cannot** host ℏ_q/2 at all, because its only allowed point is q = 1. **m = 1 is not implied**: no chart or
   normalisation enters S1–S3 beyond χ(σ) = q, which is the R2 normalisation of the B* memo.

**Anti-fit:** n (the particle number) and L (the ring length) were scanned, not chosen. No 𝔮 was picked; S3 reports
the 𝔮 that a carrier would need, and that it depends on n.

## 11. KMO un-parked: pre-registration (owner "Un-park (Rec.)", relayed; written before any check below)

Sources: the six `library/arxiv-…` entries above. The 3-D R is 1602.04574 eq. (3.7):
R^{abc}_{ijk} = δ^{a+b}_{i+j} δ^{b+c}_{j+k} Σ_{λ+μ=b} (−1)^λ q^{i(c−j)+(k+1)λ+μ(μ−k)} ((q²)_{c+μ}/(q²)_c) [i μ]_{q²} [j λ]_{q²},
acting on F⊗F⊗F and conserving i+j and j+k. At q = 0 it is the bijection
(i, j, k) ↦ (j + (i−k)₊, min(i, k), j + (k−i)₊) (eq. 5.1).

- **T1 (n-TAZRP lumpability).** n-TAZRP (1511.09168 §2.1): from site i+1 with multiset β = (β₁ ≤ … ≤ β_r),
  the k smallest particles hop to site i, for each k ∈ [1, r], at rate 1. *Prediction:* forgetting the species below
  k₀ (keeping the class ≥ k₀) is lumpable onto the 1-species TAZRP; forgetting the species above k₀ is not,
  because the priority goes to the small species. Exact rate check.
- **T1b (1-species TAZRP hydrodynamics).** *Test:* is the uniform law on each sector of a ring stationary?
  If it is, the grand-canonical site law is geometric, J(ρ) = E[r(r+1)/2] = ρ + ρ², and J'' ≠ 0, so the model is
  KPZ-type in 1-D with no finite viscosity. This is a 1-D carrier either way.
- **T2 (the real d = 3 question).** Can the 3-D R be a stochastic local update on a 3-D lattice?
  *Invariant (registered now):* for any diagonal gauge (positive or signed) and any nonzero scalar normalisation c,
  a 2-cycle product R_{xy}R_{yx} keeps its sign. If some 2-cycle product is negative, no gauge and no scaling makes
  R nonnegative, so it is not stochastic in any gauge. *Test:* compute the conserved blocks (i+j, j+k) ≤ (2, 2)
  exactly, and look for negative 2-cycle products at rational q ∈ {1/2, 2} and symbolically.
  *Prediction:* negative products exist for generic q; at q = 0, R is a permutation (a deterministic local
  update).
- **T3 (viscosity on u).** Only if T2 leaves a stochastic 3-D update: build its transport. If only q = 0
  survives, the update is a deterministic, noiseless permutation (a reversible cellular automaton). The B*
  noise route then gives no diffusion coefficient, and the viscosity on u is not derived. Scope stated at the
  time.

Success criterion: exact statements, no free number. No q, gauge, chart or m is picked to reach ℏ_q/2.
The m = 1 warning rule applies.

## 12. KMO results (probe T1–T2c, all PASS; Lean `KMOThreeDRGauge.lean`)

- Exact probe: [`computations/qns_nu_q_b_star_kmo_probe.py`](../../computations/qns_nu_q_b_star_kmo_probe.py) (about 1 s).
- Lean: [`QOU/FluidDynamics/KMOThreeDRGauge.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/KMOThreeDRGauge.lean)
  (`lake env lean`, 0 `sorry`, no axioms): `rblock11_sq`, `gauge_diag`, `rblock11_no_stochastic_gauge`.

| | prediction (§11) | result |
|---|---|---|
| **T1** n-TAZRP lumpability | the classes ≥ k₀ lump onto the 1-species model; the classes ≤ k₀ do not | **as predicted** (n = 2, 3; every k₀; site occupancy ≤ 3). The species priority makes the hierarchy one-way: each top-class marginal is exactly the 1-species TAZRP, and the bottom classes are not autonomous. |
| **T1b** 1-species TAZRP | uniform law stationary; J = ρ + ρ² | **as predicted** (ring L = 3, 4; N ≤ 4). J'' = 2 ≠ 0, so in 1-D the model is expected to be KPZ-type with no finite viscosity, by universality; that step is not proved here. The lattice is 1-D (1511.09168 §1). |
| **T2a** transcription of (3.7) | — | R² = 1 on every block (i+j, j+k) ≤ (2, 2) (eq. 3.10), and R at q = 0 is the bijection (5.1). |
| **T2b** 2-cycle sign (pre-registered) | negative for generic q | **partly failed.** R_xy R_yx = (1 − q²)·(positive): negative for q > 1 (the corpus regime) but **positive for 0 < q < 1**. The prediction holds only for q > 1, and this is recorded as it came out. |
| **T2c** diagonal-entry invariant (**post-registration**, added after T2b) | — | Block (1, 1) is [[q, 1 − q²], [1, −q]]. A diagonal gauge leaves diagonal entries unchanged (Lean `gauge_diag`), and a scalar multiplies them all by c. So the entries q and −q always have opposite signs. **For every real q ≠ 0, no gauge and no normalisation makes the 3-D R nonnegative, so it is stochastic in no gauge** (Lean `rblock11_no_stochastic_gauge`). This is an exact theorem, not a fit, but it was not pre-registered. |
| **T3** viscosity on u | only if T2 leaves a stochastic 3-D update | **No stochastic 3-D update exists for q ≠ 0.** At q = 0 the 3-D R is a permutation, a deterministic reversible local update. The B* noise route then gives no diffusion coefficient, so **no viscosity on u in physical space is derived.** |

**Verified reading of the sources.** Every KMO stochastic model is on a one-dimensional periodic lattice:
n-TASEP (1509.09018 §2.1), n-TAZRP (1511.09168 §1), and the U_q(A_n^(1)) stochastic transfer matrices, which are
row transfer matrices of length L with periodic boundary condition (1604.08304 §3.1). The 3-D R and
the tetrahedron equation build their **steady states** as 3-D partition functions (layer-to-layer transfer
matrices). They do not build the dynamics. The U_q(A_n^(1)) chains are stochastic only after the specialisation
of 1604.08304 eq. (39), with q > 0 and l ≤ min m_i.

**Scope.**
- T2c is **scope (b)** for the KMO 3-D R itself, under every diagonal gauge and scalar normalisation. The invariant is the
  sign of the gauge-invariant diagonal entries.
- **Not covered (scope (a)):** affine combinations a·1 + b·R. For 0 < q < 1 these can be nonnegative on block (1, 1),
  but they need not satisfy the tetrahedron equation (compare R1's K, which breaks the braid relation; the B* memo's K2).
  Also not covered: the 3-D L-operator of 1509.09018 §3.2, and KMO's q identified with the corpus q.
  T2c holds for every real q ≠ 0, so that identification does not matter for it.
- **Mass:** no new constraint, and **m = 1 is not implied**. No chart, clock or normalisation enters T1–T2c.

**Item (iv) overall (closed as a recorded negative by owner card tap, 2026-11-30, after §13–§14):** none of the carriers tried gives a viscosity on u in physical space. These are the
multi-species lift (§0–§7), the closed-surface and affine Hecke carriers (§9–§10), and the KMO TASEP, TAZRP and 3-D R (§11–§12).
The punctured plane (S4) was done by the parent (#10499 §11).

## 13. The 3-D L-operator: pre-registration (owner card tap "Test the 3-D L-operator"; written before any check)

Source: 1509.09018 §3.1–§3.2, eqs. (3.2), (3.5). L(z) acts on V⊗V⊗F with
L^{00}_{00} = L^{11}_{11} = 1, L^{01}_{10} = z a⁺, L^{10}_{01} = z⁻¹ a⁻, L^{01}_{01} = k, L^{10}_{10} = q k,
where a⁺|m⟩ = |m+1⟩, a⁻|m⟩ = (1 − q^{2m})|m−1⟩ and k|m⟩ = (−q)^m|m⟩. M(z) is the same with k̃|m⟩ = q^m|m⟩ and
M^{10}_{10} = −q k̃. My reading of (3.5): L conserves a + b and i + m, so the nontrivial blocks are 2×2
(basis (1,0,s−1), (0,1,s), s ≥ 1). This reading is checked against the source formulas in the probe.

- **T4a.** *Prediction:* the diagonal entries of each nontrivial block are q(−q)^{s−1} = −(−q)^s and (−q)^s. They are
  opposite in sign for every real q ≠ 0, so L is stochastic in no diagonal gauge and no scalar normalisation (the
  same invariant as T2c, now pre-registered). The same holds for M, with diagonal q^s and −q^s. Note that z is itself a diagonal
  gauge (z^h).
- **T4b.** *Prediction:* each block has trace 0 and determinant −1 for every q, so it is isospectral to the swap.
  A non-diagonal similarity that mixes configuration states could carry it to the swap. That is a change of state
  space, not a gauge, and the result is still deterministic, so there is no noise.
- **T4c.** *Prediction:* at q = 0 each block is a monomial matrix (zero diagonal), which is a permutation after the z-gauge.
- **T4d.** *Viscosity on u:* only if T4a fails.

The m = 1 warning rule applies. No q, z or gauge is chosen.

## 14. The 3-D L-operator: results (probe T4, all PASS; Lean `lblock_no_stochastic_gauge`)

| | prediction (§13) | result |
|---|---|---|
| **T4-tr** transcription | — | L and M built directly from (3.2) and (3.5) satisfy the tetrahedron equation (3.12) on V⊗⁴⊗F⊗² (Fock inputs ≤ 1, symbolic z₁…z₄, q). Negative control: flipping the sign of M^{10}_{10} breaks (3.12). |
| **T4a** gauge | no stochastic gauge for real q ≠ 0 | **as predicted.** Every nontrivial block (s = 1..5 checked; all s in Lean) closes on {(1,0,s−1), (0,1,s)}, with diagonal entries (−(−q)^s, (−q)^s) for L and (−q^s, q^s) for M. **L and M are stochastic in no diagonal gauge and no normalisation for any real q ≠ 0.** Lean: `no_stochastic_gauge_of_opposite_diag`, `lblock_no_stochastic_gauge`. |
| **T4b** spectrum | trace 0, det −1 | **as predicted** for all q: every block is isospectral to the swap. Only a state-mixing (non-gauge) similarity could carry it to a permutation, and that is deterministic. |
| **T4c** q = 0 | monomial | **as predicted:** a permutation after the z-gauge. |
| **T4d** viscosity on u | only if T4a fails | **T4a held, so no stochastic 3-D update and no viscosity on u.** |

**Scope.** T4a is **scope (b)** for KMO's L and M under every diagonal gauge and scalar normalisation (the
invariant is the sign of the gauge-invariant diagonal entries). This covers the spectral parameter z, and covers
the Bazhanov–Sergeev gauge P₁(α)P₂(β) that 1509.09018 §3.4 mentions, provided those P_i are diagonal on V; the
source does not display P_i, so that proviso is not checked.
**Not covered (scope (a)):** affine combinations a·1 + b·L, and non-diagonal (state-mixing) changes of basis.
**m = 1 is not implied**, because no chart or normalisation enters.
