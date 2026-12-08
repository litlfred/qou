---
# qou-35z9
$schema: bean/1.0.0
title: 'Lean: explicit Nagell map from the colour cubic h_3(X,z,w)=0 to Cremona 50a1'
status: completed
type: task
priority: normal
created_at: 2026-12-03T13:02:43Z
updated_at: 2026-12-03T13:29:05Z
---

From the 2026-12-03 review of an external nine-gap discussion (thread 'Vet nine-gap closure proposals').

Gap: brings-surface/color-elliptic-proof.md line 11 says the birational equivalence of E_col with 50a1 is not established.

Checked 2026-12-03 (exact, Fraction arithmetic, scratch script):
- [X:z:w]=[-1:1:0] lies on E_col and is a smooth flex (Hessian vanishes there; gradient (2,2,1)).
- Coordinates u=w, v=z, t=2X+2z+w (t=0 is the flex tangent) give 5u^3 + 3u^2 + 4uv - u + 8v^2 - 4v + 1 = 0 at t=1; F(u,v,0)=5u^3.
- Scaling u=-10x, v=25y gives a Weierstrass model with (a1,a2,a3,a4,a6)=(-1/5,-3/50,-1/50,-1/500,-1/5000), j = -25/2 = j(50a1).
- #E(F_p) agrees with 50a1 at p=3,7,11,13,17,19,23,29,31, so no quadratic twist separates them: isomorphic over Q.

Task: compose to an explicit rational map E_col -> 50a1 and its inverse, prove both compositions are the identity on an affine patch by field_simp; ring over a generic field with char not 2, 5. Pure algebra, no empirical input. Then update the color-elliptic-proof.md sentence (owner approval needed for the content edit).

Recorded in PR #10893 (audit + exact checks, 2026-12-03).

2026-12-03: proved in Lean, PR #10912 (lean-direct exit 0, no sorry). Complete on merge.

Merged in PR #10912 (2026-12-03).
