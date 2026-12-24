---
name: online-sequence-and-knot-databases
roles: [collaborator, owner]
description: >
  Mandatory online integer-sequence, knot/link-census, number-theory, and
  high-precision constant-recognition lookup protocol (OEIS JSON API, KnotInfo /
  LinkInfo / SnapPy / Regina, LMFDB, and >= 80 dps PSLQ) for QOU computational
  and mathematical research (owner directive 2026-11-28, bean qou-oeis).
allowed-tools: Read Write Edit Bash Grep Glob Agent WebFetch
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Online Sequence, Knot-Census & Number-Theory Database Protocol

Upstream KG skill & governing BPMN processes:
- `online-sequence-and-knot-databases` (`cat-harness` `authoring-core`);
- `Process_QouEvidenceGatheringAndProvenance` (`processes/content/evidence-gathering-and-provenance.bpmn`);
- `Process_ResearchDelegationAndNicheRouting` (`sdlc/processes/research-delegation-and-niche-routing.bpmn`).

Owner directive (`2026-11-28`, bean `qou-oeis`):
> *"do integers have nicer form that explains wher they cpme form? $\omega_1 = \frac{11\sqrt{3}\pi}{108}, \omega_3 = \frac{1081\sqrt{3}\pi^3}{21870}, \dots$ (Add as skill/processes as part of compputational reseach to use online integer seuqecne, and other online datbasess like for knots)"*

## 1. Mandatory Unit Rescaling & OEIS Five-Transform Sweep (`https://oeis.org/search?fmt=json&q=...`)

Whenever QOU symbolic or high-precision research produces an integer sequence, a tower of rational series coefficients, or opaque composite denominators (such as `108, 27, 21870, 729, 688905, ...`), **never** stop at a single raw numerator/denominator query. Always run `curl -sL "https://oeis.org/search?fmt=json&q=..."` across all five canonicalizations:

1. **Natural 1-loop Reidemeister-torsion / geometric unit rescaling ($r_k \mapsto z_k$):**
   Divide out coordinate powers of $\pi$, $\sqrt{3}$, or $\hbar_q$ into the intrinsic 1-loop Hessian / Reidemeister-torsion / period unit $u$ so that $z_k = r_k u^{-k} \in \mathbb{Q}$.
   - *Canonical QOU case study (`QOU/Core/GaroufalidisZagierTorsionDenominators.lean`):* in `AllOrdersSaddleAndGenericKnotCuts.omega41Quad`, factoring $\omega_k(4_1) = z_k u^k$ in the 1-loop Reidemeister-torsion unit $u = \frac{2\pi}{3\sqrt{3}}$ (`torsionUnitQuad := ⟨0, 2/9⟩`) strips every $\sqrt{3}$ and $3^{-\lfloor 3k/2 \rfloor}$ power identically, collapsing $\omega_1\ldots\omega_9(4_1)$ into pure rationals:
     $$
     z_1 = \frac{11}{24},\; z_2 = \frac{1}{2},\; z_3 = \frac{1081}{720},\; z_4 = \frac{49}{8},\; z_5 = \frac{110011}{3360},\; z_6 = \frac{51973}{240},\; z_7 = \frac{32729683}{19200},\; z_8 = \frac{69709147}{4480},\; z_9 = \frac{860118209659}{5322240},
     $$
     where $z_1 = \frac{11}{24} = (-\frac{3}{4}+\frac{5}{6}) + (\frac{3}{2}-\frac{3}{8}-\frac{3}{4}) = \frac{2}{24} + \frac{9}{24}$ (1-loop Feynman diagrams + discrete Euler–Maclaurin correction).
2. **Factorial clearing ($k!\,z_k$ and $(2m)!\,z_{2m}$):**
   Test exponential generating-function normalization and even/odd slices ($(2m)!\,z_{2m} = 1, 147, 155919, 627382323 \in \mathbb{Z}$ for $2m = 2, 4, 6, 8$, while $\mathrm{den}(k!\,z_k)$ is coprime to $3$ for all $k \in \{2, 4, 5, 6, 7, 8, 9\}$).
3. **$24^k$ Dedekind / Bernoulli denominator stripping:**
   Inspect $\mathrm{den}(24^k z_k)$ (`1, 1, 5, 1, 35, 5, 25, 35, 385` for $k = 1\ldots 9$ — coprime to $6$, carrying **only** von Staudt–Clausen Bernoulli primes $p \ge 5$: $5, 7, 11$).
4. **Logged cumulants $\leftrightarrow$ unlogged exponential generating function:**
   Always pass both $\ln(1 + \sum D_k x^k)$ and $\exp(\sum c_k x^k)$ through `sympy` before querying OEIS!
   - Expanding $\exp\!\bigl(\sum_{k=1}^9 z_k (24 v)^k\bigr) = \sum_{k=0}^9 \frac{A_k}{B_k}\frac{v^k}{k!}$ yields **OEIS `A301732`** (`1, 11, 697, 724351, 278392949, 244284791741, 1140363907117019, 212114205337147471, 367362844229968131557, 44921192873529779078383921`) over **OEIS `A301733`** (`1, 1, 1, 5, 5, 7, 35, 5, 5, 275`) (Garoufalidis, `arXiv:1201.3314`), with $697 - 11^2 = 576 = 24^2 \iff z_2 = \frac{1}{2}$.
5. **Sub-sequences & consecutive ratios:** test even/odd sub-towers, first differences, and Hankel determinants.

## 2. KnotInfo, LinkInfo, SnapPy & Regina Censuses

Cross-check all knot, link, braid, and hyperbolic 3-manifold data against:
- **KnotInfo & LinkInfo** (`https://knotinfo.math.indiana.edu/`, `https://linkinfo.sitehost.iu.edu/`): crossing number, braid index & minimum braid words, Alexander / Jones / HOMFLY-PT polynomials (checking $q$ vs $t$ and mirror conventions on $3_1$ and $4_1$ first!), signature, determinant, and symmetry type (chiral vs full/reversible/negative amphichiral).
- **SnapPy (`snappy.Manifold`, `>= 80 dps`) & Regina**: complete hyperbolic volumes (backed symbolically in `QOU/Transcendental/MassTheory/SnapPyAxioms.lean` and `QOU/Transcendental/BraidKnotOctonion/FiveTwoVolumeConstant.lean`, never truncated decimals!), Chern–Simons invariants, cusp shapes, Neumann–Zagier gluing matrices, Dehn surgery slopes, invariant trace fields ($\mathbb{Q}(\sqrt{-3})$ for $4_1$; cubic $\Delta = -23$ for $5_2$), and invariant quaternion algebras.

## 3. LMFDB (`https://www.lmfdb.org/api/`)

Query `https://www.lmfdb.org/api/` (`_format=json`) for:
- Number fields (`nf_fields`: discriminant, signature, ring of integers, fundamental units, class number — keeping imaginary quadratic trace fields $\mathbb{Q}(\sqrt{-3})$ distinct from real quadratic $\mathbb{Q}(\sqrt{3})$ factors after extracting $i$);
- Dirichlet characters and special $L$-values ($L(2, \chi_{-3}) = \frac{2}{3\sqrt{3}}\mathrm{Cl}_2(\pi/3)$, $L(2, \chi_{-4}) = G$);
- Modular, Jacobi, and quantum modular forms (`mf_newforms`) and higher-genus / Bring curve automorphism passports (`hgcwa_passports`).

## 4. High-Precision Constant Recognition (`>= 80 dps` PSLQ, Zero `float64`, Zero Fitting)

1. **Precision floor (`>= 80 dps`):** call `set_compute_dps(80)` (`computations/substrate/_precision.py`) before constructing any `mpmath.mpf` operand — **never** run `mpmath.pslq` or `identify` on 53-bit `float64` values!
2. **Mathematical period basis only (anti-fit rule):** use PSLQ strictly to recognise exact *mathematical* period identities over $\{\pi^k, \sqrt{3}\pi^k, \mathrm{Cl}_2(\pi/3), G, \zeta(k), \ln p\}$ — never to fit empirical CODATA/PDG/AME measurements (NO FITTING, EXCEPT CAL-1/2/3).
3. **Held-out doubling check (`>= 160 dps`):** re-evaluate candidate relations at `>= 160 dps` (`residual < 1e-150`), ingest the primary paper via [`evidence-gathering-and-provenance.md`](evidence-gathering-and-provenance.md), and prove the exact algebraic identity in Lean 4 (`0 sorry`).
