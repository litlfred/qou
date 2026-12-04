# Facet split: the q-spiral rule forces the Brocard point; the √3 flip is positive exactly for |q − q⁻¹| < 1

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

Refine all four facets of the chiral q-tetrahedron at the q-barycentre and flip the six old edges (existing probe
`computations/probes/facet-subdivision/sqrt3_tet_probe.py`, reused unchanged).

**Measured, not derived** (`sqrt3_threshold_probe.out.txt`, 60 digits): the lowest cotangent weight of the mesh is

  w_min(q) = (q + 1)(1 − h) / (2q √s),   h = q − q⁻¹,  s = q + 1 + q⁻¹,   (q ≥ 1; mirrored for q < 1)

(residual ≤ 9e-59 at 11 sample values from 0.3 to 11; found by `mp.identify` on w_min·√s at q = 2, 3, 5, 3/2 and then
checked elsewhere). Hence every weight is positive **exactly when |q − q⁻¹| < 1, i.e. 1/φ < q < φ** with φ the golden
ratio; the bisected threshold is φ to 40 digits (`findpoly` gives q² − q − 1). The adopted value q₀ ≈ 1.11 lies inside.
With the centroid instead the threshold is 1 + √3 (q² − 2q − 2 = 0), also identified, not derived.

Still open in `qou-fvb0`: a derivation (Lean) of w_min, and the energy-loss identity.

## Alternative B (bean `qou-l7dt`)

Not changed by this work: `star_share_const` already shows the all-positive star cannot share energy by area from its
own legs, so B remains "area split as a convention". Nothing new to test.

## Status labels

- Derived (Lean, sorry-free once verified): the cubic factorisation, the uniqueness of the pitch, the chiral pitch
  √(q+1+q⁻¹), the chiral Brocard weights. The trigonometric-Ceva-to-cotangent rewriting is classical and cited, not
  formalised.
- Measured: all 60-digit checks above; the √3 window |h| < 1 and the closed form of w_min.
- Reading: the chirality remark; "the q-spiral is the centre rule" is a proposed definition, not a theorem.

No empirical input enters any statement. No row of the accuracy table or dashboard uses the facet split.

## Decision for the owner

Which centre the facet split uses is an owner ruling (2026-12-03: Kennelly q-barycentre). Result 1 shows the q-spiral
idea selects a different point. The question is raised on a card in the thread; the default if unanswered is no change.
