---
# qou-s4ld
$schema: bean/1.0.0
title: 'Solitons by sector (L, V, W): where vortices, monopoles and instantons sit, and what the fourth direction is'
status: in-progress
type: task
priority: normal
tags:
    - research
    - instanton
    - bring
created_at: 2026-12-31T23:06:39Z
updated_at: 2027-01-01T02:58:16Z
parent: qou-8lxd
related:
    - qou-8w53
    - qou-vqbn
    - qou-au5c
    - qou-au8c
---

Claimed by session_01EucfRo3QhuXjZp1qkrUXPN (research child of swarm qou-sw31). Owner, 2026-12-31, verbatim: *"there is brings surface, but there are also the V W adn L sectors... depends where solitons are"*; card tap *"A By sector (Recommended)"*.

**Problem.** `ex:instanton` and `ex:self-dual-curvature` need dim_R H = 4 (a five-dimensional contact base). Every explicit model has a three-dimensional base with H of rank 2, where the equation F|_H = *_H F|_H is not typed. The wording batches of qou-au5c item 2 and qou-au8c item 2 (editor session) touch the same two pages; one text should serve both.

## Question 1: what the corpus holds (main @ 56f260f028)

Labels: P proved, C classical and cited, K conditional, R reading, A assumed.

| Topic | Found | Label |
|---|---|---|
| Vortices on Bring's surface | None as gauge (Higgs) vortices. "Vortex" in the paper means a fluid vortex; `primordial-vortex` is a reading. No Bradlow bound, no flux quantisation on Bring. | gap |
| Monopoles | `topological-defects`, `AharonovBohmDiracQuantizationAndMonopoleBridge`: arithmetic from an assumed BPS bound, at a unification scale. No monopole of V alone. | K |
| Skyrmions, codimension table | `rem:q-laplacian-heat-dimension`, Lean `GeneralTowerDerrick...Bridge`. The Lean codimension is the definition k + 1, not homotopy theory. | P (scaling arithmetic), C (homotopy) |
| Instantons | `prop:categorical-instanton-exists`: flat ones, and one with constant non-zero curvature. `conj:categorical-instanton-bpst` open (qou-vqbn). | P / open |
| `prop:categorical-self-duality` | Lean proves the bound for a positive definite pairing with an isometric star, given the split F = F+ + F-. | P |
| `ex:instanton`, `ex:self-dual-curvature` | Lean `InstantonConnection` says in its docstring that it does not encode the definition (real-valued proxies, arbitrary involution). The badge `leanok` overstates it. | A |
| Blow-up reading | `rem:bring-and-exceptional-divisor`: Bring's surface B is the exceptional divisor of its own cone C(B); also B x P^1 with a sphere over each point. That the state-bundle fibre is such a sphere "is not claimed". | C / R |
| Link of the cone | `rem:bring-cone-link-unit-tangent-bundle`: the link is the unit tangent bundle of B, Euler number -6, and carries two different contact forms, Boothby-Wang (Reeb = fibre circle) and Liouville (Reeb = geodesic flow). | C |
| Pair coordinates x0, x1 | `rem:brings-qou-4tuple`: "they are not positions or times"; owner ruling 2026-12-28 06:10Z renamed them from "spacetime". The owner's 2026-12-31 reading (x0, x1 as space) differs from that text. | R, conflict |
| Time | Owner ruling 2026-12-28 05:44Z: the U(1) loop in the fibre, the diagonal U(1) of SU_q(2). So time is already inside M^3. | ruling |
| A four-dimensional calculus | N28, `rem:frame-soldering-details`: the minimal bicovariant calculus on O_q(SL2) with a classical limit has dimension 4, three sl2 directions and the inner form theta. | C, used in N28 |
| "d = 4 is a choice" | qou-8w53; `rem:q-laplacian-heat-dimension`. | open |

`def:categorical-instanton` fixes no dimension. The prose star maps k-forms to (n-k)-forms, so star F = F is typed only for n = 4. The Lean definition takes any involution of the two-forms object, so with star = id every connection qualifies. By `prop:quantum-hodge-square`, star^2 = q^-4 on two-forms for n = 4 and the unit metric, so the star must also be rescaled. q-Hodge duality does not select 4; it is consistent only with 4.

## The table, tested against the definitions

- Ranks 2, 3, 1 of V, W, L are fibre ranks. Confirmed; nothing in S0 gives a direction in space.
- L vortex and V monopole need a breaking. The paper's breaking is SU(2)_L x U(1)_Y -> U(1)_em (`categorical-higgs-mechanism`). Its vacuum manifold is S^3, and pi_1(S^3) = pi_2(S^3) = 0 (C): with that breaking there is NO topologically stable vortex or monopole. The table's rows for L and V hold only for each sector taken alone. This is the main correction.
- W is unbroken: instantons only. L: no instanton on S^4 or R^4; on a four-manifold with H^2 != 0 a line bundle can still have F = *F.
- V broken to U(1) means a section of the state bundle S = P x_G P^1; `ex:c-quantum-observable-universe` asks that S has no invariant section. A monopole is where such a section fails to extend. (R)

## What the fourth direction could be

All three have four real dimensions. None is adopted; the choice is the owner's.

**A. Scale: the cone direction s = log r.** With the Boothby-Wang form, M^3 x R with d(e^s Theta) is the cone C(B) minus its vertex, and blowing up the vertex puts B there (C, to be written out). So s is the common scale of the five homogeneous coordinates. For M = S^3 the same construction is C^2 minus the origin.
Cost: s-independent solutions on a closed base are flat. From F = +-*D(Phi): integral |F|^2 = +-integral d tr(Phi F) = 0, so F = 0 and D(Phi) = 0 (C; short proof). M over Bring is closed, so smooth static monopoles do not exist there; one needs point singularities or s-dependent solutions. BPST on S^3 x R is s-dependent.
Refuted by: a proof that the paper's contact form must be the Liouville one (then the cone identification fails).

**B. The inner form theta of the four-dimensional calculus.** The category supplies it, at every generic q.
Cost: N28 takes theta timelike on SU_q(2). At q = 1 a Lorentzian star has star^2 = -1 on two-forms, so F = *F gives 2F = 0. It needs a Euclidean metric, a second choice beside N28. theta is not a classical tangent direction.
Refuted by: a proof that no invariant bimodule metric on the calculus has star^2 = +1 on two-forms, after a scalar rescaling over the ground ring.

**C. The sphere over each point: B x P^1.** Two dimensions of Bring plus two of the fibre, no extra line. SU(2) self-duality with rotational symmetry on the sphere reduces to vortices on B (Witten; Manton-Rink; C). If B has curvature -1/2 and the sphere +1/2, Bradlow's bound gives N < 2g - 2 = 6, so at most five vortices (K, on that metric). Nearest to the owner's "exceptional divisor" reading.
Cost: the identification of the fibre with that sphere is not claimed in the paper; the Reeb direction is dropped, so this is a static picture; the relative scale is a choice.
Refuted by: the state bundle over B not being the product bundle under the paper's own transition functions.

Fallback D: state the two pages for dim_R H = 4 only, and say that no explicit model meets it. No new claim, but the examples then illustrate nothing in the paper.

## Findings on neighbouring pages (no text changed)

1. `c-substrate-via-levi`: "Lambda^{1,1}H* is contained in Lambda^+H*" is false. With the orientation (dTheta)^2, dTheta is self-dual and the primitive (1,1)-forms are anti-self-dual (C).
2. `calabi-yau` uses F^+ = 0, the other pages F^- = 0. With F^+ = 0 the formula q = 1 + |<L, F^+>| gives q = 1 everywhere.
3. `brings-qou-4tuple`: item 1 uses the Liouville form, whose Reeb flow is geodesic, while `reeb-decomposition` says the Reeb field generates a circle action. On genus 4 these cannot be the same form. Item 2 gives Bring's surface a degree 3 map x0/x1 with six branch points; that is the genus-one colour cubic (Riemann-Hurwitz: 3(-2) + 6 = 0). On B itself the degree is 6.
4. `self-dual-curvature`: only the difference of the two squared norms is topological (also qou-au5c). `brings-qou-axiom-map` (W2) against `archimedean-realisations` item 1 on the source of epsilon: the second is right, since H has complex rank 1 (also qou-au5c).
5. `rem:frame-soldering-details` calls theta the "vertical Reeb-fibre direction"; `reeb-su2` takes the Reeb form to be omega_3, one of the three sl2 directions.

## Plan

1. Lean, generic commutative ring: on R x M^3 write F = F_M - ds ^ D(Phi) with orientation ds ^ vol; prove *F = F iff F_M = -*_3 D(Phi), and the opposite sign for the opposite orientation. Add 2F = 0 when star^2 = -1.
2. Written proofs: conformal invariance on two-forms in dimension 4 (so d(e^s Theta) and the cylinder give the same equation); flatness of static solutions on a closed base; the cone identification.
3. Test B: compute star^2 on two-forms of the four-dimensional calculus. Test C: the state bundle over B against the paper's transition functions.
4. Exact before/after for the two instanton pages, agreed with the editor session, to the owner through the manager. Draft PR only.

## Results (branch `claude/solitons-by-sector-2026-12-31`, no PR yet)

Note `docs/audits/2026-12-31-solitons-by-sector.md`; Lean `MathlibExt/BogomolnyReduction.lean`, `QOU/Core/DimensionalReduction.lean`: lean-direct, no sorry, standard axioms; 16 strangler ratchets clean.

- Correction to question 1: it missed `QOU/Core/SelfDualityDegree.lean` and `docs/audits/2026-09-04-the-cr-dimension-decision-full-context.md`, which already have the dimension obstruction and already suggested T*S as the four-manifold.
- Plan 1 and 2 done. s-invariant self-duality is F_M = -*_3 D(Phi) for ds ^ vol, and + for the other orientation; the star on two-forms is conformally invariant in dimension 4; on a closed base such solutions are flat (Stokes is a hypothesis in Lean).
- Test B: fails at q = 1 for the central metric with q real (both real forms have an odd number of minus signs, so star^2 = -1). No star was computed at q != 1.
- Test C: topology allows it, but the connection of `rem:brings-qou-4tuple` item 4 has non-central holonomy, so the reduction to vortices does not apply to it.
- New candidate E (A with the vertex blown up): F = d(f Theta) with f = n exp(-kappa int a/b^2) is anti-self-dual, of finite action, with quantised flux k = 6n through Bring's surface as exceptional divisor. Existence is proved in the note, algebra in Lean.
- `self-dual-curvature`: the corrected sentence also needs the connection to be pulled back from a closed four-dimensional quotient; on a general five-dimensional M the difference of the two norms is not topological either.

Open: owner's choice of text and direction; reading the papers (arXiv is blocked in this container); agreement with the editor session on the two pages.

## Owner taps and second round (2027-01-01)

Owner card taps of 2026-12-31, relayed by swarm manager #2: Q1 *"A Test all, then pick (Recommended)"*; Q2 *"A Test as a reading (Recommended)"*. Both done in the note, sections 8 to 11.

- The cone modulo the colour permutations S_3 is C^2 with coordinates x0, x1 (finite map, degree 6, branched over six lines). Blowing up both vertices gives Bring -> P^1, exceptional divisor onto exceptional divisor.
- Reading of x0, x1 as space that agrees with the ruling "time is the U(1) loop": space is C^2/U(1) = R^3 and the common phase is time. All four real dimensions of C^2 cannot be space under that ruling.
- Candidate F: the BPST instanton pulled back to the cone, six times the action, invariant under the phase. Cost: cone angle 4 pi along the branch lines.
- Sphaleron, embedded Z-string, Nambu monopole: unstable; stated from memory, sources to read.
- Neighbouring pages checked, exact before/after in section 11. The curvature formula for q in `rem:brings-qou-4tuple` item 4 needs an owner decision, not wording.
- Correction to the findings above: in `calabi-yau` the sign is an orientation; the wrong sentence is the one on q.

## Literature checked

Held library: grep of sections/ and ocr/ for instanton, vortices, Bradlow, Bogomolny, contact instanton: nothing on point for self-duality on a contact cylinder or vortices on a closed surface. Web, search summaries only, papers not yet read: Pauly, Math. Ann. 311 (1998) 125-146, and arXiv:2210.13754 (singular monopoles on closed three-manifolds); arXiv:1404.5616 (smooth ones are trivial); arXiv:1703.08848 (Bradlow bound); arXiv:1401.5140 (contact instantons, dimension 5); arXiv:1104.0425 and arXiv:1103.0419 (Hodge operators on the four-dimensional calculus; an instanton on a quantum four-sphere).

Not searched: MathSciNet, zbMATH. `corpus-search.ts` was run at limit 25 on eight queries; the six multi-word ones returned no seeds.
