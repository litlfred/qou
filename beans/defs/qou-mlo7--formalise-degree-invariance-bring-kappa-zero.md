---
# qou-mlo7
$schema: bean/1.0.0
title: 'GAP: prove BringKappaZeroAgreesWithModel (tangent Chern degree is a homeomorphism invariant, Bring vs the genus-4 model)'
status: todo
type: task
priority: normal
created_at: 2026-12-19T14:50:00Z
updated_at: 2026-12-19T14:50:00Z
parent: qou-n2aa
---

Fix bean for the named premise class `CentralExtension.Cech.Genus4.BringKappaZeroAgreesWithModel`
in `QOU/Transcendental/BraidKnotOctonion/Genus4KappaZeroIsEuler.lean` (no instance).

`deg_chern_tangentCocycle_genus4` proves κ₀ = `kappaZeroModel` = V − E + F = −6 for the tangent cocycle of the 19-vertex,
75-edge, 50-face genus-4 triangulation `Genus4.Surf`. This triangulation is not S₅-invariant (it has a
single degree-18 vertex, and point stabilisers of Bring's S₅ action are cyclic), so it is not the
natural triangulation of Bring's curve; nothing in Lean identifies the two surfaces.
What carries the value to Bring's surface is that the degree of the tangent Chern class
depends only on the homeomorphism type of a closed oriented surface.

Routes: (a) prove invariance of the Čech degree under homeomorphism (pullback of covers and
cocycles); (b) build a triangulation of Bring's curve (e.g. from the {5,4} tiling by 24
pentagons, 30 vertices, 60 edges, subdivided) and rerun the discrete Gauss–Bonnet on it.
