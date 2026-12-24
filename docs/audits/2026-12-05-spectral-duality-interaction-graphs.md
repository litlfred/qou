# Spectral duality of interaction graphs, peak spectra, and what colliders detect

Issue #11987. Date 2026-12-05. Status of every statement is tagged: **proved** (Lean, sorry-free,
`lean`-direct exit 0), **exact** (exact-rational probe, no float), **cited** (literature, from
memory of the standard references, not re-read this session), **analogy** (no claim).

## 1. Literature (read first)

| topic | standard source (cited) | what it gives |
|---|---|---|
| Kron reduction / Schur complement of a weighted Laplacian; response matrix = Dirichlet-to-Neumann map | Kron 1939; Dörfler–Bullo, *Kron reduction of graphs…*, 2013; Curtis–Ingerman–Morrow 1998; Colin de Verdière–Gitler–Vertigan 1996 | boundary behaviour of a network is the Schur complement; Y–Δ preserves it |
| Y–Δ is a Yang–Baxter-type move | Lam–Pylyavskyy 2012 (arXiv:1103.3475, in `library/`); Kashaev 1995 | electrical braid relation (already in corpus) |
| Hodge / combinatorial Laplacian, Hodge decomposition on graphs and complexes | Eckmann 1944; Lim 2020 | nonzero spectrum of the edge Laplacian splits into vertex part and face part |
| Planar duality of weighted networks, c ↦ 1/c | Kirchhoff/Maxwell; Temperley; Jaeger 1988 | tree-count duality; a dual network has reciprocal conductances |
| Network scattering matrix from the impedance, S = (Z−1)(Z+1)⁻¹ | Belevitch 1968 | multiport network ↔ scattering matrix; resonances are poles |
| Collider observables | Breit–Wigner 1936; Wigner 1955 / Smith 1960 (time delay); Källén–Lehmann spectral representation | peaks in cross section vs √s are S-matrix poles at s = (M − iΓ/2)²; widths are residues, not "energy of an intermediate state" |

**Does "the graph's energy at the collision peak gives off a spectrum" match what colliders detect?**
Only as an analogy. A detector records final-state momenta; one histograms invariant masses or
cross sections against √s. A peak there is a pole of the scattering amplitude (a resonance). The
emitted spectrum is fixed by transition amplitudes between initial and final states (golden-rule
type), not by the eigenvalues of the energy operator of a state at its turning point. The correct
precise bridge that exists in the literature is the network one: multiport impedance ↔ scattering
matrix, with Schur complement (Kron reduction) as the elimination of internal nodes. That is a
statement about electrical networks, and the corpus already restricts "interaction" to
electrical-network gluing (owner ruling 2026-12-03). So: **useful as exact mathematics of the
network model, not evidence for any collider spectrum.** No measured values are used below.

## 2. What the corpus already has

- Kennelly/star–triangle commutes with planar duality c ↦ 1/c; K4 is self-dual with opposite
  edges matched (`MathlibExt/Electrical/StarTriangleDuality`, PR #11113).
- Cellular Dirac operator: D² is the Hodge Laplacian; the dual complex swaps vertex and face
  blocks (`MathlibExt/Electrical/CellDiracDuality`). This is the exact "spectral duality": for
  unit weights spec⁺(Δ₁) = spec⁺(L_V) ⊔ spec⁺(L_F) (nonzero parts); it does **not** say L_V and
  L_F are isospectral except where the complex is self-dual (K4).
- Discrete Lichnerowicz D² = Δ_w − Q (`QOU/FluidDynamics/DiscreteLichnerowicz`, PR #11937).
- Peak model: hinge fold of unit K4 gives conductances (1,2,2)
  (`QOU/Core/ElectricalFoldingRebound`, `unitK4_hinge_pleat_conductance_jump`); rebound/collision
  triage in `docs/audits/2026-12-01-electrical-collision-network-triage.md`.
- Tait-graph tower and q-tetrahedron fold ribbon (`QTetFoldRibbon`, `TaitGraphTower`).

## 3. New exact formulas (this PR)

Weighted K4 with opposite-edge pairs (01|23)=a, (02|13)=b, (03|12)=c, Laplacian L:

| quantity | formula | status |
|---|---|---|
| spectrum | 0, 2(b+c), 2(a+c), 2(a+b) with characters (1,1,−1,−1), (1,−1,1,−1), (1,−1,−1,1) | proved (`WeightedK4Spectrum`) + exact probe |
| weighted tree count (reduced determinant) | 2(a+b)(a+c)(b+c); unit weights: 16 | proved |
| dual K4 (weights 1/a,1/b,1/c) | same eigenvectors; λ*_a = λ_a /(b c), λ*_b = λ_b/(a c), λ*_c = λ_c/(a b) | proved (aliases + product identities) |
| weighted triangle (x,y,z) | char. poly t³ − 2(x+y+z)t² + 3(xy+yz+zx)t; nonzero eigenvalues S ± √(S² − 3τ), S = x+y+z, τ = xy+yz+zx | proved |

Worked exact peak spectra (triangle model of a folded/pleated cell):

| graph | S | τ | nonzero spectrum |
|---|---|---|---|
| unit K4 | — | 16 trees | 4, 4, 4 |
| unit triangle | 3 | 3 | 3, 3 |
| hinge pleat (1,2,2) | 5 | 8 | 4, 6 |
| fig-8 Tait multigraph (2,1,1) | 4 | 5 | 3, 5 |

**How each q^k-tetrahedron contributes.** Exactly, at the level of the quadratic form: the Dirichlet
energy is additive over cells, E(φ) = Σ_cells Σ_edges c_e (φ_u − φ_v)², so a weight q^k edge
contributes q^k (Δφ)². Eigenvalues are **not** additive under gluing. For a single tetrahedron
with weights (q^i, q^j, q^l) on opposite pairs the contributions are the closed forms above:
the a-pair does not enter its own eigenvalue 2(b+c). For chains the corpus has the ladder
continued-fraction route (`LadderContinuedFraction`); no closed form for the glued spectrum is
claimed here.

## 4. Gaps and negatives

- **Gap.** Which Tait-graph edge gets weight q or q⁻¹ for a given braid word is a chosen dictionary in
  `QTetFoldRibbon` (open item recorded in the tower thread); the (2,1,1) fig-8 row uses unit-ish
  weights only and carries no q.
- **Negative / scope (a).** L_V and L_F are not isospectral in general (only Hodge-complementary);
  no spectrum "at the peak" is derived from dynamics: the peak configuration is the model's hinge-fold
  graph, a chosen model of the collision, not derived from first principles.
- **Not claimed.** Any comparison with collider data. If wanted it goes in a separate labelled
  audit and must not select a form.

## 5. Reproduce

`python3 -I computations/probes/spectral_duality_k4_probe.py` (exact Fractions) and
`lean -DautoImplicit=false -s 65536 folio/quantum-observable-universe/lean/MathlibExt/Electrical/WeightedK4Spectrum.lean`.
