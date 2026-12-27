---
# qou-uw6v
$schema: bean/1.0.0
title: Prove cited result helicity03mmj#theorem:2.5 (khesin2003) in Lean
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-27T18:41:20Z
parent: qou-5vkl
---

Cited result `helicity03mmj#theorem:2.5` (khesin2003) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/KhesinAsymptoticLinking.lean`
Declarations: `MathlibExt.KhesinAsymptoticLinking.KhesinTheorem25`

Statement as extracted (may be garbled by PDF extraction): Helicity of a divergence-free vector ﬁeld ξ on a simply connected manifold M with a volume element µ is equal to the average pairwise linking of tra- jectories of this ﬁeld, i. e., to the asymptotic l

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: helicity03mmj#theorem:2.5` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).

2026-12-23: Proved on a closed 3-manifold with a given map to S^3 (MathlibExt.ArnoldSphere.arnold_closed_manifold). KhesinTheorem25 as stated leaves the linking number free and is false for some choice (not_forall_setup). Open: manifolds with boundary. Pull request waits on the owner's card. Files: /mnt/project-files/cited-geometry-2026-12-23/.

2026-12-23: statement to correct. A corrected statement with every quantity defined is drafted in /mnt/project-files/cited-geometry-2026-12-23/corrected-statements/ and needs a second reader before a proof starts. The proofs so far are in https://github.com/litlfred/qou/pull/18486 (issue 18485).

## Second reading, 2026-12-23: not signed off yet, three differences
Reader: Claude, thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p . Read: KhesinCorrected.lean (sha256 d725138a41392b64…) against Khesin 2003 §2 and §3.4 (pp. 990–992, 998–999). It compiles.

Agrees with the source: volume form and its measure, potential, flow, helicity as the integral of α(ξ), closed orbits, the linking number by a spanning disc (sign and boundary orientation checked), Definition 3.15, L¹ convergence of Definition 2.4. Every quantity is defined and none is free.

Differences:
1. Shortest geodesics. Theorem 2.5 with Definition 2.4 closes the orbits by shortest geodesics. The draft takes any system that satisfies Definition 3.15 as a hypothesis (the version of Remark 2.6). The literal theorem follows only with Theorem 3.16 (shortest geodesics are such a system, for every field). State Theorem 3.16 next to it, and do not count Theorem 2.5 as proved without it.
2. The linking form K is a hypothesis, but it does not occur in the conclusion or in Theorem 2.5. The source says that one exists (after Definition 3.13, citing [2]). State its existence on a compact simply connected 3-manifold separately, or the theorem stays conditional on it.
3. Times. The source needs disjoint closed orbits for almost all pairs and almost all T₁, T₂. The draft asks for almost all pairs at every large T, twice (the field `disjoint`, and inside IsLinkingNumber). A system that fails at exceptional times is excluded. Fix: drop the field `disjoint`, and use the filter (atTop ×ˢ atTop) ⊓ ae volume in the hypothesis on N and in the limit.

Not a difference, for the record: compactness is only implicit in §2 (it is explicit in 3.13 and 3.16). K has no regularity off the diagonal in the draft; by a sketch on paper (not proved in Lean) this does no harm: close the orbits by a family of paths with bounded density instead of c, then two kernels that give the same linking numbers have the same integral of K(ξ, ξ).

2026-12-23 23:58Z: second version of KhesinCorrected.lean after the second reading. Now four statements: Theorem 2.5 with shortest geodesics, existence of a linking form, Theorem 3.16, and the theorem for short paths. `disjoint` is dropped and limits leave out a null set of times. New: the first three are for closed manifolds only, because geodesics inside a boundary surface can cross for a set of pairs of positive measure. Waits for a second look.

## Third reading, 2026-12-24: three of the four statements signed off
Reader: Claude, thread "Complete the mass theory results, I–P". Read: KhesinCorrected.lean, sha256 7a933fa035597750… It compiles.

Signed off: KhesinTheorem25Closed, LinkingFormExistsClosed, ShortPathsTheoremCompact. Every quantity is defined, none is free. The restriction to closed manifolds is right: with a boundary, two shortest geodesics that run inside the boundary surface cross for an open set of pairs (example: S² × [0,1] as a round shell in ℝ³), so the source's linking number is not defined there. Record this as a departure from the source.
Checked on paper: for almost all (T₁, T₂) almost all pairs of closed orbits are disjoint, for every metric and every measurable choice of shortest geodesics, also when shortest geodesics are not unique for an open set of times (Berger spheres). Reason: the geodesics that meet two given curves form a 2-parameter family, so a pair (x, T₁) whose closing path meets two given closing paths lies in a null set.

Not signed off: GeodesicsAreShortClosed. It quantifies over every linking form with the bound 1/r², and in that form it is false, by an argument on paper. Add C d_x d_y φ with φ = log r², cut off away from the diagonal, to a linking form. The sum is still a linking form with the bound 1/r². Its absolute integral over two segments that cross at distance δ grows like log(1/δ); for the Gauss form it stays below 1/2 (both checked numerically). Take a periodic divergence-free field that carries a small ball U, in time T*, to a set V so that all geodesics from g^{T*}y to y, y in U, pass through one point. Then at the times T* + kP the integral over U × U is infinite, and it exceeds every ε T₁T₂ on a set of times of positive measure beyond every bound, so there is no limit along `large`.
Fix: join statements 2 and 3. For every μ, ν, G there is one linking form K with the bound 1/r² such that for every field and every system of shortest geodesics of G the system is short for K. This is enough for the proof of Theorem 2.5, because ShortPathsTheorem gives a limit for each K and two linking forms give the same limit (the last point needs its own lemma, since the limit `lam` in ShortPathsTheorem is chosen after K). With this change the file is signed off, with no further reading of the rest.

2026-12-24, after sign-off: read the changed parts of KhesinCorrected.lean at 21ea254698 (PR #18580). Signed off: GeodesicsAreShort (one K for each μ, ν, G), HasInverseSquareBound (some path in place of the distance: the same bound up to a factor 4 in C, since x ≠ y gives a positive distance), IsLinkingNumber (same signed sum), IsGeodesicSystem.shortest. LimitsAgree agrees with the lemma proposed above. Argument on paper, not in Lean: test K − K′ against a bounded function φ that is invariant under both flows, and close the orbits by a family of paths with bounded density; the short parts are o(T₁T₂), so the ergodic average of K(ξ, ξ) − K′(ξ, ξ) is zero almost everywhere.



## 2026-12-24 01:05Z hydrogen thread (relayed)
The three Khesin differences are fixed and signed off by the second reader. The corrected statement is in litlfred/qou#18580, which is with the merge steward.

2026-12-26 (thread "Prove Khesin's asymptotic linking theorem", https://claude.ai/code/session_01Qmmkt5q1c35Hnpj2Vzg5Ka): KhesinTheorem25Closed as signed off is FALSE. For the Hopf field on S^3 and a metric that is flat on a ball in which orbits come in along the rays of a cone and go out along the opposite rays, all closing paths of an open set of points, for an open set of times beyond every bound, pass through the centre of the ball. So a set of pairs of positive measure has no linking number, for a set of times of positive measure. The third reading's reason (geodesics that meet two given curves form a 2-parameter family) fails when the two curves meet each other. Vogel, math/0011159, Theorem 5 (iv) has the same gap. Paper argument, not in Lean, needs a second reader. Counterexample, repaired statement and proof plan: /mnt/project-files/khesin-closed-2026-12-26/counterexample-and-plan.md. Repaired statement compiles on branch claude/khesin-closed-manifold-179830141123039 (no pull request; waits for litlfred's choice).

2026-12-26 (same thread): groundwork for the repaired statement is proved on the branch, in QOU/Transcendental/MathlibExt/KhesinClosed/: flow_pres, continuous_flow_manifold, orbit_meets_null, exists_moves, exists_mean_limit, ae_disjoint_brokenChord. Open: linking numbers of disjoint loops (spanning disc), the 1-form A_b with its 1/r^2 bound, the helicity integral, assembly.

2026-12-27 (same thread): the repaired statement KhesinTheorem25Closed is PROVED: `MathlibExt.KhesinClosed.khesin_theorem_2_5` (QOU/Transcendental/MathlibExt/KhesinClosed/Theorem25.lean, branch claude/khesin-suitable-paths-179835). Both kinds of paths, as litlfred chose on 2026-12-26 21:41Z: a suitable path system, and shortest geodesics of any metric when almost all pairs of closed orbits have a linking number. 978 modules rebuilt from a clean start, no sorry, axioms propext, Classical.choice, Quot.sound. No pull request yet; it waits for a card. Not covered: manifolds with boundary.


## 2026-12-27T03:16:07Z draft PR 20393
The proof is in draft PR 20393 (branch `claude/khesin-suitable-paths-179835`). litlfred allowed 41 per-theorem entries ("Allow the 41 files"); they are drained in qou-k41h. Open: manifolds with boundary.


## 2026-12-27T05:09:29Z PR 20393 merged
On main as merge commit 55f7ae51fb: `MathlibExt.KhesinClosed.khesin_theorem_2_5`. Closed simply connected 3-manifolds are done. Left, and unclaimed: compact simply connected 3-manifolds with boundary (`KhesinCorrected.ShortPathsTheoremCompact`).


## 2026-12-27T16:40:00Z (thread "Drain stability beans, slice 5 of 5")
Claimed: the remaining case, compact simply connected 3-manifolds with boundary (`KhesinCorrected.ShortPathsTheoremCompact`).


## 2026-12-27T17:30Z scoping (thread "Drain stability beans, slice 5 of 5")
What `KhesinCorrected.ShortPathsTheoremCompact` asks, measured on main:
- It is NOT the boundary case of the proved theorem. It asks `ShortPathsTheorem ∧ LimitsAgree` (a given linking form `K`, given short paths) on every compact simply connected 3-manifold, closed ones included. No file in `KhesinClosed/` mentions `ShortPathsTheorem`, `LimitsAgree` or `IsShortPaths`, so even the closed case of this statement is unproved. `khesin_theorem_2_5` (PR 20393) proves `KhesinTheorem25Closed`, a different statement (one chosen path system, plus geodesics under a linking-number hypothesis).
- The 2026-12-26 counterexample does not refute it: both halves take "almost all pairs have a linking number" as a hypothesis.
- With boundary: `IsSetting` asks for a global flow `g : ℝ → M → M`, which forces the field to be tangent to the boundary (Khesin, library/helicity03mmj, says the same). Nothing else in the statement changes.
- Reuse: 134 files in `KhesinClosed/` take `hI : ∀ x, extChartAt I x x ∈ interior (range I)`. Each lemma that uses it for a chart ball around a point needs a half-ball version at boundary points.
- Literature: Vogel math/0011159 (read 2026-12-27) treats closed M with H¹ = H² = 0 only. No held source proves the boundary case. Not held, worth ingesting before deriving: Cantarella, DeTurck and Gluck on the Biot–Savart operator for domains with boundary (J. Math. Phys. 2001), and Arnold 1974 (domains in R³).
Next honest step: prove `ShortPathsTheorem` on closed M first (the proof of Theorem25 should carry most of it), then the half-ball chart lemmas. Multi-week; it is a math change, so a pull request waits for litlfred's card.


## 2026-12-27T17:40Z plan for the closed case, and the gap in it (thread "Drain stability beans, slice 5 of 5")
`ShortPathsTheorem` is stated for an ARBITRARY linking form `K`, and `IsLinkingForm` asks only: measurability, integrability on products of continuous fields, and "the double integral of K over two closed piecewise C¹ curves is their linking number". The proved `khesin_metric` does not use a given `K`; it builds its own kernel (`exists_mid_limit`, path system `midPath`).
Route: N(T,p) = ∫ K over the box (linking clause). Split off the short-path strips; `IsShortPaths.small` kills them in L¹. The rest is a two-parameter orbit average of f(x,y) = K(x,y)(ξx, ξy), which converges in L¹ by the mean ergodic theorem for the product flow. So a limit `lam_K` exists.
Gap: the clause ∫ lam_K = helicity. For the built kernel it is proved. For an arbitrary `K`, the obvious transfer compares K with the built kernel along `midPath`-closed orbits (both integrate to the same integer). That needs `midPath` to be short for `K`, i.e. `IsShortPaths ν K g midPath`. That does not follow from `IsLinkingForm` alone: K may have any integrable singularity. Possible repairs, none chosen: add `HasInverseSquareBound` to `ShortPathsTheorem` (as `GeodesicsAreShort` already has), or prove the helicity identity for every `IsLinkingForm` by another route. Changing the statement is a math change and needs litlfred's card. Not started in Lean.


## 2026-12-27T17:20Z statement changed (thread "Drain stability beans, slice 5 of 5")
Owner chose "Add the 1/r2 bound" (card 17:00Z). Commit 3baa0a8ec7 on PR 20814: both statements take IsMetric G and HasInverseSquareBound G K (and K'). Next: the closed case, as planned in the 17:40Z note.


## 2026-12-27T17:40Z closed-case proof plan, from reading main (thread "Drain stability beans, slice 5 of 5")
The proof on main (`khesin_metric`) never uses a kernel. It compares linking numbers of `midPath`-closed orbits with sums of unit-loop linking numbers (`error_mean`) and applies the two-parameter ergodic theorem (`exists_mean_limit`). Its 1/r² machinery is chart-local: `kap k R` and `exists_kap_le` (uniform bound on ∫ kap dν), and `mean_kap` / `mean_dbl` for families of curves.
Plan for `ShortPathsTheorem` on closed M, in compilable steps:
1. Global kernel bound. From `HasInverseSquareBound G K` on compact M: finitely many smooth chart balls, a Lebesgue number δ, and |K x y v w| ≤ C·(Σᵢ kap kᵢ Rᵢ x y + 1)·|v|·|w|. Needs: G-length of a path ≥ c·chart distance while it stays in a ball (`ChartMetric`), and ≥ δ' once it leaves.
2. Orbit strips. For bounded-length measurable paths c: the mean over (x,y) of the strip [T₁,T₁+1]×[0,T₂] is ≤ C·T₂, by step 1, flow invariance of ν and `exists_kap_le`. Same with the roles of x and y swapped.
3. Corner [T₁,T₁+1]×[T₂,T₂+1] for `midPath`: finite mean, from step 1 with `mean_dbl`.
4. So `midPath` is short for every K with the bound (steps 2 and 3, divided by T₁T₂).
5. For short paths c: N_c − N_mid = (c strips) − (midPath strips). The box parts agree, by the linking clause of `IsLinkingForm` on both. So N_c/(T₁T₂) and N_mid/(T₁T₂) have the same L¹ limit, which is Q from `exists_mid_limit`, with ∫Q equal to the helicity. That gives `ShortPathsTheorem`. `LimitsAgree` follows from the same comparison.
Then the boundary: half-ball versions of the charts in step 1 and of `exists_kap_le`.
Size: several sessions. Step 1 is next.

## 2026-12-27 progress: step 1 done (PR 20814)

Step 1 (global kernel bound from the 1/r² hypothesis) is proved, sorry-free, in
`KhesinClosed/ShortPaths/`:
- `ChartLength.lean`: a curve in a chart ball has length ≥ m · chart displacement.
- `ChartExit.lean`: leaving the ball of radius ρ+1 from radius ρ costs a fixed length;
  any path from the ball has length ≥ c · min(1, chart distance).
- `ChartKernel.lean` `exists_enorm_kernel_le`: in a chart, ‖K x y v w‖ ≤ C|v||w|(kap + 1).
- `KernelCover.lean` `exists_kernel_cover`: on a closed manifold,
  ‖K x y v w‖ ≤ C|v||w|(Σᵢ kap kᵢ Rᵢ x y + 1) off the diagonal.
Commits 4794c5c4d2, 216b2c0e14 and the two after. Next: step 2 (orbit strips mean O(T)).
Lean note: the restored cache lacked ~45 Mathlib oleans in this cone; build them with
lean-direct before lean-direct-cone (a few minutes).

## 2026-12-27 progress: step 2a done, and the plan changes

Done on PR 20814 (all lean-verify exit 0, sorry-free):
- FlowStrip.lean has `lintegral_flow_le`, `lintegral_strip_le` and `lintegral_strip_le'`.
- PathOrbitStrip.lean has `measurable_closedOrbit`, `strip_path_orbit_le` and `strip_orbit_path_le`. A strip where a path meets an orbit has mean O(T) for any kernel bounded by C|v||w|F with int F(z,.) <= D.
- AbsIntLe.lean has `absInt_le`.

The old plan was to compare with `midPath`, but `midPath` is NOT short for a general 1/r^2 kernel by these tools. Its broken chords have their middle vertex on one line, A + lambda B, and those vertices do not spread. The path-against-path corner then needs a mean estimate of int int 1/r^2 between two random chart segments, and no such lemma exists. The Gauss kernel avoids this only because chord linking is topological.

New plan, following Vogel 2003 (arXiv math/0011159, Prop. 7):
1. Use the cone loops (legLoop) through two different chart points z1 != z2, as in `error_mean`. With IsLinkingForm.linking, Lambda(x,y) = Link(legLoop z1 x, legLoop z2 y) equals int int K over the loop pair.
2. Expand that integral as the box over the unit orbits plus cone terms. The cone terms telescope in orbitSum, leaving:
   - orbit x cone strips, O(T) by PathOrbitStrip;
   - one cone x cone term, O(1) by `mean_kap` with z1 != z2.
3. For a K-short c: N_c = box_K + strips_c, and strips_c/(T1 T2) -> 0 by shortness. The fractional box rows are O(T) by flow invariance and the integrability of K(xi, xi).
4. So n1(N_c - orbitSum Lambda)/(T1 T2) -> 0. The limit Q of orbitSum Lambda/(T1 T2) is the one in `exists_mid_limit`, with int Q = helicity. This gives ShortPathsTheorem with lam = Q, and LimitsAgree follows since every limit is Q.

## 2026-12-27 ~18:30Z: route through one limit Q; Step 3 done, Step 4 half done

Route (replaces midPath route): Λ_leg from `error_mean`, and Q from `exists_mean_limit` with φ = g₁×id,
ψ = id×g₁. Core lemma: for any linking form K with the 1/r² bound, and any K-short c with N, we get
MeanLimit ν N Q. ShortPathsTheorem then holds with lam = Q, ∫Q = helicity (`mean_eq_helicity`).
LimitsAgree follows because both limits equal Q, by uniqueness of L¹ limits.

Landed on claude/project-thread-ggi35j, PR 20814, all lean-direct exit 0, sorry-free, in
ShortPaths/: SquareSplit (kI_loop_loop), LoopLink (kI_link, link_legLoop), BoxOrbit (kI_orb),
BoxSum (box_sum, integrableOn_box), Telescope (sum_telescope, generic AddCommGroup), LinkGrid
(ae_apart_fam, ae_link_grid), OrbitSplit (orbitSum_split).

Next:
- n1 bound on edge terms: 2N₁‖F‖₁ + 2N₂‖G‖₁ + 4‖H‖₁, by measure preservation. F, G, H must be
  integrable; that comes from the kernel cover / strip lemmas.
- Fractional box part: area ≤ T₁ + T₂ times ‖kp K ξ‖₁, where IsLinkingForm.integrable ξ ξ gives
  ‖kp K ξ‖₁. This needs the flow to be jointly measurable.
- |N_c − B_K| ≤ strips, ae, then o(T₁T₂).

## 2026-12-27: closed case proved (thread slice 5)

The closed case is proved on branch claude/project-thread-ggi35j (PR 20814): `short_paths_closed : OnClosed (ShortPathsTheorem ∧ LimitsAgree)`, with the bound `HasInverseSquareBound` as the owner ruled. The files are in `KhesinClosed/ShortPaths/`, ending with ShortBox, ShortLimit and ShortPathsClosed. The only axioms are propext, Classical.choice and Quot.sound.

Still open: manifolds with boundary. `ShortPathsTheoremCompact` drops the interior hypothesis.
