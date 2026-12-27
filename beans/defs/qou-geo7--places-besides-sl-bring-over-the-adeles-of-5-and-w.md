---
# qou-geo7
$schema: bean/1.0.0
title: 'Places besides SL₂(ℝ): Bring over the adeles of ℚ(√5), and whether the Bloch group sees it'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T05:10:00Z
parent: qou-geoc
---

litlfred's question: is there something besides SL₂(ℝ), pre-archimedean, where the adeles or the Bloch classes come in?
Known: 𝒪 carries every place at once; modulo √5 the six axes are ℙ¹(𝔽₅); at 2 see qou-geo5 and qou-geo6.
Known limits: ℚ(√5) has no complex place, so its Borel regulator gives no hyperbolic volume; Bring's group is not commensurable with the figure-eight group (ℚ(√−3)). So the Bloch route to a volume does not run through Bring's own field.
Links, not duplicated: qou-sz2a and qou-spz0 (adelic sewing), qou-c6tz and qou-eao2 (Bloch group), audit 2026-12-05-mass-tower-and-trace-formula-on-the-adeles.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Verdict 2026-12-27

Place-by-place table done (results.md §3): φ split, PSL₂(ℝ) on ℍ; φ′ compact, |t′| < 2; (2) inert and ramified, the tree for the icosian twist and the dipole of five nodes = ℙ¹(𝔽₄); (√5) split, PGL₂(𝔽₅) ≅ S₅ on the six axes; other 𝔭, Hecke operators.
**What the adeles add (computed, brandt.py):** Ď^×\Ď^×(Â)/K has 10 points (2 components × 5 edges). Hecke operators there at 8 primes (norms 11, 11, 19, 19, 29, 31, 9, 41) have eigenvalues ±a_𝔭(50.a) with multiplicity 8 = 2 × genus, plus the Eisenstein part. So the icosians give Jac(Bring) ~ E⁴, E = 50.a (j = −25/2), independently of the period matrix. A check at 8 primes, via Jacquet–Langlands and Čerednik (cited), not a proof.
Bloch: ℚ(√5) gives no volume; the volume enters through the figure-eight bridge (qou-geoi verdict, results.md §4).

Notes: `/mnt/project-files/bring-primes-2026-12-27/results.md` (thread "Connect Bring's surface through its primes"); Lean `BringFigureEightBridge.lean` in the same folder (no sorry, standard axioms, commutative rings).

## Done when

One table gives, place by place, the group, the space it acts on and what it says about the tiling.
