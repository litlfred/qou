# Facet split: the q-spiral rule forces the Brocard point; the √3 flip mesh at the q-barycentre is positive for every q

> **Corrected 2026-12-04 (issue #11170).** This doc first stated that the √3 flip mesh is positive exactly for
> |q − q⁻¹| < 1. That was wrong: the probe it reused swapped the two leg weights of each √3 triangle. The corrected
> result, derived exactly, is that the mesh is positive for every q > 0. See Result 2.

Date 2026-12-04. Issue #11170. Beans `qou-bgho` (q-spiral), `qou-fvb0` (alternative C), `qou-l7dt` (alternative B).
Follows #11089, #11102, #11122 (owner rulings 2026-12-03: q-centre = Kennelly q-barycentre; option A, signed edges).

Preregistration (written before any probe ran):
[`computations/probes/facet-q-spiral/preregistration.md`](../../computations/probes/facet-q-spiral/preregistration.md).

Setting: one facet (a, b, c) of the chiral q-tetrahedron, side conductances c(ab) = 1, c(bc) = q, c(ca) = q⁻¹,
read as κ·cot of the opposite angle. Normalised cotangents x = cot A = q/r, y = cot B = 1/(qr), z = cot C = 1/r with
r² = s = q + 1 + q⁻¹, so that xy + yz + zx = 1. Nothing here is physical; all statements are geometry of that triangle.

## Literature first

Read this session (page text):

- MacTutor, *Henri Brocard* (https://mathshistory.st-andrews.ac.uk/Biographies/Brocard/): the Brocard angle
  "satisfies" cot ω = cot A + cot B + cot C; Lucas (1877) asked for the curves traced by three dogs chasing each other
  from the corners of an equilateral triangle; Brocard (1880) showed each path is a logarithmic spiral and the dogs meet.
- MathWorld, *Brocard Points* (https://mathworld.wolfram.com/BrocardPoints.html): defining equal angles
  ∠ΩAB = ∠ΩBC = ∠ΩCA = ω; trilinears c/b : a/c : b/a and b/c : c/a : a/b for the two points (Kimberling).
  **Caveat stated there**: the common claim that constant-speed pursuit from a general triangle ends at a Brocard point
  "is incorrect". Our statement below is not that claim: it is about shape-preserving (spiral-similarity) motion with
  one common pitch, which is a different speed law.
- Wikipedia, *Brocard points* (https://en.wikipedia.org/wiki/Brocard_points): the cevians AP, BP, CP "form the same
  angle ω with the respective sides".
- arXiv:2309.02471, *Investigating the classical problem of pursuit, in two modes*: Lucas 1877 / Brocard 1880;
  N bugs on a regular N-gon with constant speed move on logarithmic spirals and meet at the centre.

Corpus: no prior Brocard content (`grep -rli brocard folio computations docs library/INDEX.md beans/defs` empty).
So the classical result is cited, not re-derived; what is new here is its use as the facet split's q-spiral rule.

## Result 1 — the q-spiral rule (bean `qou-bgho`)

**Rule.** From each corner an equiangular (logarithmic) spiral leaves along the next side (a→b, b→c, c→a); all three
have the same pitch ω (angle between tangent and radius) and the same centre P.

**Derived.** Then each line PA, PB, PC makes the angle ω with the next side, and trigonometric Ceva with equal offsets
reads (w − x)(w − y)(w − z) = (x + y)(y + z)(z + x), w = cot ω. This cubic factors as
(w − (x + y + z))(w² + 1) (Lean `equalPitch_cubic_normalised`), so over the reals the pitch is unique,
cot ω = cot A + cot B + cot C (Lean `equalPitch_iff`), and P is a Brocard point.

**Classical formula recovered (remark).** cot ω = cot A + cot B + cot C is Brocard's angle formula; in the conductance
reading it says the spiral pitch is the sum of the three side conductances over √s.

**For the chiral facet.** cot ω = √(q + 1 + q⁻¹) (Lean `chiral_pitch`); ω = 30° at q = 1, 29.96° at q = 1.1,
28.13° at q = 2. The per-turn contraction exp(2π cot ω) is fixed by q (5.3·10⁴ at q = 1); it is **not a free ratio and
not q**, which answers the bean's open "ratio q per turn" guess in the negative.

**Measured (60 digits, q ∈ {1, 1.1, 2, 3}, `spiral_probe.out.txt`), all preregistered predictions S1–S5 hold:**

| Prediction | Result |
|---|---|
| S1 Brocard cevians make equal angle ω, cot ω = Σcot | residual ≤ 2e-61 |
| S2 cot ω = √(q+1+q⁻¹) | residual ≤ 2e-61 |
| S3 Brocard ≠ orthocentre for q ≠ 1 | distance 0.024 (q = 1.1), 0.172 (q = 2) in circumdiameter units; 0 at q = 1 |
| S4 cotangent split at Ω: Kron/area exact, every old side gets −(parent conductance of the cyclically preceding side) | residuals ≤ 5e-61; all three old sides negative |
| S5 q ↦ q⁻¹ mirrors the facet and swaps the two Brocard points; ω bar-invariant | residual 0 |

Area fractions at the first Brocard point, children on (bc, ca, ab): (q² + 1 : q² + q : q³ + q)/((q + 1)(q² + q + 1))
(Lean `chiral_brocard_weights` for the weights; 60-digit check). Compare the q-barycentre (1 : q² : q)/(q² + q + 1).

**Consequence for the ruled centre.** The orthocentre (= Kennelly q-barycentre, ruled 2026-12-03) is reached by the
altitude split, whose three offsets 90° − B, 90° − C, 90° − A differ: it is three spirals of different pitch, not one.
A single common-pitch q-spiral selects the Brocard point instead. The two coincide only at q = 1. Either centre keeps
every proved property of the split (area additivity, Kron-exactness, recursion, per-triangle energy ≥ 0); neither fixes
the sign problem, which is forced for any planar interior centre. Chirality reading only: the orientation a→b→c of the
facet picks the first Brocard point and the bar involution picks the second.

## Result 2 — alternative C, the √3 flip mesh (bean `qou-fvb0`)

Refine all four facets of the chiral q-tetrahedron at the q-barycentre and flip the six old edges.

**Correction.** The first version of this section reused `computations/probes/facet-subdivision/sqrt3_tet_probe.py`
from PR #11122 unchanged. In each new triangle (v, P_f, P_g) that probe gave the leg v–P_f the cotangent of the angle
opposite v–P_g, and vice versa. The sum it measured was therefore not the cotangent Laplacian of the mesh. The window
|q − q⁻¹| < 1, the golden-ratio threshold and the formula w_min = (q+1)(1−h)/(2q√s) all belong to that mislabelled sum.
So does PR #11122's statement that the q-barycentre mesh fails at q = 2. The probe is fixed in place. The threshold
probe is kept with a SUPERSEDED header as the record of the wrong measurement. The centroid case was not affected,
because there the swapped legs carry equal weights.

**Literature.** The cotangent weight of an interior edge is ½(cot α + cot β). It is ≥ 0 exactly when the two
opposite angles sum to at most π, and a triangulation has all weights ≥ 0 iff it is (intrinsically) Delaunay
(Bobenko–Springborn, *A discrete Laplace–Beltrami operator for simplicial surfaces*, Discrete Comput. Geom. 38 (2007),
Lemma 9 and Prop. 17). The √3 scheme (refine at an interior point, flip the old edges) is from Kobbelt, *√3-subdivision*,
SIGGRAPH 2000, and Labsik–Greiner, *Interpolatory √3-subdivision*, Eurographics 2000. Neither treats the
orthocentre or cotangent positivity of this mesh.

**Derived (exact symbolic, sympy; not Lean)** (`computations/probes/facet-q-spiral/sqrt3_exact_weights.py`):
with r = √(q + 1 + q⁻¹), every one of the 18 weights of the flipped mesh is r⁻¹ times one of 1, q, q⁻¹, q², q⁻².
The six centre–centre edges carry r⁻¹·c, where c ∈ {1, q, q⁻¹} is the conductance of the old edge they replace. The
twelve vertex–centre legs carry r⁻¹·{1, q², q⁻²}. So **every weight is positive for every q > 0**, and the flipped
mesh is intrinsically Delaunay for all q. Cross-check against the corrected 60-digit mesh at q ∈ {1/5, 7/10, 11/10,
3/2, 2, 3, 10}: worst residual 7.5e-61. Preregistration `preregistration_flip.md`: F1 holds; F2 and F3 fail, because
they had been written from the mislabelled measurement; F4 (the Delaunay reading) holds with the window replaced by
all q.

**Measured, not derived (centroid, for comparison)** (`sqrt3_probe_fixcheck.out.txt`): at the centroid the weights
are positive exactly on (√3 − 1)/2 < q < 1 + √3. The endpoints were identified by `findpoly` as roots of
2q² + 2q − 1 and q² − 2q − 2. So the orthocentre is the centre for which the √3 flip never breaks positivity.

**Lean (sorry-free, lean-direct exit 0; axioms propext, Classical.choice, Quot.sound).**
`folio/quantum-observable-universe/lean/MathlibExt/Electrical/FacetSqrt3Flip.lean` states all 18 weights
(`leg_*`, `centre_*`) with q = p², n = √(p⁴+p²+1), m = √((p²+1)(p⁴+1)), and `all_weights_pos`. Each proof is an
ideal-membership certificate generated by `sqrt3_lean_generator.py`. The classical orthocentre facts (|vH| = cos V at
circumdiameter 1, and the angle π/2 − W between vH and vw) are the input; they are cited, not formalised, as in
`FacetBrocardSpiral.lean`.

**Energy loss of the hinge flip (derived, Lean).** Preregistration `preregistration_flip_energy.md`; exact
`flip_energy_exact.py`; Lean `MathlibExt/Electrical/FacetSqrt3FlipEnergy.lean` (sorry-free, lean-direct exit 0).
Refine two facets on a hinge at their q-barycentres and flip the hinge. Kron-reducing the two centres gives

  E_coarse − E_flip = λ(q)·(φ₁ + φ₂ − φ₀ − φ₃)²,   λ(q) = 2q²/(q⁴ + 2q³ + q² + 2q + 1) = 2/(s² − 2),   s = q + 1 + q⁻¹.

- The unfolded pair is a parallelogram, so the kink φ₁ + φ₂ − φ₀ − φ₃ vanishes exactly on affine data.
- λ(1) = 2/7, which matches the exploratory 60-digit probe, and λ(q⁻¹) = λ(q).
- λ > 0, so the flip never raises energy, as Rippa (1990) proves for flips toward Delaunay.
- Preregistered E1 (rank one) and E2 (λ > 0) hold. In E3, λ(1) = 2/7 and bar-invariance hold, but λ is rational,
  not r⁻¹ times a rational as predicted.
- The cotangent weights of the flipped two-facet network are computed input. The Lean proves the Kron reduction
  and the inequality E_flip(x) ≥ E_coarse − λ·kink² for every interior assignment.

`qou-fvb0` has no open item left; the 2/7 is now a formula.

## Alternative B (bean `qou-l7dt`)

Not changed by this work: `star_share_const` already shows the all-positive star cannot share energy by area from its
own legs, so B remains "area split as a convention". Nothing new to test.

## Status labels

- Derived (Lean, sorry-free once verified): the cubic factorisation, the uniqueness of the pitch, the chiral pitch
  √(q+1+q⁻¹), the chiral Brocard weights. The trigonometric-Ceva-to-cotangent rewriting is classical and cited, not
  formalised.
- Derived (Lean, modulo the classical orthocentre facts): the √3 flip weights r⁻¹·{1, q^±1, q^±2} at the q-barycentre, hence positivity for every q.
- Measured: all 60-digit checks above; the centroid window ((√3 − 1)/2, 1 + √3).
- Withdrawn: the window |q − q⁻¹| < 1 and the w_min formula of the first version (mislabelled probe).
- Reading: the chirality remark; "the q-spiral is the centre rule" is a proposed definition, not a theorem.

No empirical input enters any statement. No row of the accuracy table or dashboard uses the facet split.

## Decision for the owner

Which centre the facet split uses is an owner ruling (2026-12-03: Kennelly q-barycentre). Result 1 shows the q-spiral
idea selects a different point. The question is raised on a card in the thread; the default if unanswered is no change.
