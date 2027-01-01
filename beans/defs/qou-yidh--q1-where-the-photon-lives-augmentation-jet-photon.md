---
# qou-yidh
$schema: bean/1.0.0
title: 'Q1: where the photon lives — augmentation jet, photon filtration, Frobenius Gram on W'
status: todo
type: task
priority: normal
created_at: 2026-11-25T10:30:31Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-afb0
targets:
    - 'prop:photon-augmentation-jet'
    - 'prop:photon-response-determines-q'
---

2026-11-25: I/I^2 = 0 over Q(q) (proved: PhotonJet.hecke_sub_mul_self/sub_eq_smul_sq); photon not in 1+ker eps (augmentation_photon); lives in affine 1+W, W=span{s0,s1,V}; photon filtration H3 1,4,6 / H4 1,6,15,22,24; gr noncommutative; W->sl2 in reflection block, trace form signature (2,1). PR #9415, docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md. OPEN: categorical reason for gg (braided tensor algebra candidate, untested).

2026-11-25 round 2: PhotonTangent.lean (infinitesimal photons add; Borromean weights forced on R.V); V^3 = gamma(phi)gamma(psi) has exactly the corpus pair over ALL photons at q=3/2,7/5 (not generic proof); gr H3 = T(W)/(R), dim R=7; braided carrier PhotonBraidedConjecture.lean (no instance; gl3/sl2 standard braidings excluded by dimension). Content blocks prop:photon-augmentation-jet, prop:photon-response-determines-q added. OPEN: generic-q uniqueness proof; braiding search.

2026-11-25 round 3: PhotonAssertions.lean (all sorry-free): markov_trace_photon, flipReverse_photon, reflection block + Gram det, independent_of_rep, borromean_weights_forced_of_rep. §9: theta.rho stabilises W and is trace-invisible; theta maps W to its mirror W' (chirality invisible to traces); (l,G) symmetry SO(1,1) at q0 (q^4<2), broken by cubic trace; F1 normaliser = centre. §10 status table. NEXT: a concrete Lean model of H3(q) would turn every 'measured' row into a theorem.

2026-11-25 round 4 (owner: 'Fix - no lean model of H3(q)'): HeckeH3Model.lean, regular representation over any comm ring; model_rel, F1_independent, one_V_V2_independent (any ring), borromean_weights_forced_model, commutator_not_mem_F1, mirror_not_mem_W, electron_eq, normaliser_F1_central — all sorry-free. Remaining measured-only: general 6-weight factorisation uniqueness (symbolic Groebner over Q(h) running), dim R=7, continuous symmetry, Gassmann counts.

2026-11-25 round 5: CORRECTED my claim that the two-photon factorisation of V^3 is unique over all photons; Singular shows 8 points, 2 real extra at q0. #9415 head 4635901077.

2026-11-25 round 6: L(n)=floor(n^2/4) for n=3..6 (conj); bounds proved on paper, Lean core; external discussion part 2 not incorporated. PR #9427 stacked on #9415.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 — claimed (drain round 4, photon polarization cluster; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

- 2026-12-22: the open item 'gr H3 quadratic, dim R = 7 (measured)' is now exact over Z[h]. The preregistered probe photon_quadratic_presentation (PR #17172) gives the relations a²=ab=av=b²=vb=0, va=bv+h·ba, v²=ba. Degree 3 is 0 over every commutative ring, since xb=0 for every generator. Still open: the six-weight factorisation (8 points, §11.2), the continuous symmetry and its signature (needs an ordered field), the Gassmann counts, and a categorical reason for γγ.

- 2026-12-26: PR #17172 merged on 2026-12-24. The probes photon_eigenline_polarization and photon_quadratic_presentation are now on main. Claim released; the remaining open items are as noted above.

- 2026-12-26: PR #20227 (issue #20225) proves in Lean that gr H3 is quadratic over any commutative ring. The owner approved it as a math PR on a card. Theorems: HeckeH3Model.rel_aa…rel_vv and ba_bv_independent_mod_F1, plus PhotonQuadraticPresentation.triple_eq_zero.

- 2026-12-27: PR #20227 merged. gr H3 being quadratic on the photons is now a Lean theorem over any commutative ring. Claim released. Still open: the six-weight factorisation (8 points), the continuous symmetry and its signature, the Gassmann counts, and a categorical reason for γγ.
