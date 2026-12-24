---
# qou-phx1
$schema: bean/1.0.0
title: "Prove that the real integral phiB extends to Faddeev's quantum dilogarithm for real b (PhiBFibreExtension)"
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T21:38:22Z
updated_at: 2026-12-22T21:58:20Z
parent: qou-a30t
---

`QOU.MathlibExt.PhiBFibreExtension b` (QCalculus/PhiBFibreExtension/OffAxisBridge.lean) assumes that the real integral `phiB b` extends to a function on the complex plane with both Faddeev shift equations; its docstring calls the real case `|q| = 1` open. With Faddeev's contour integral from qou-gws5 both parts are provable:

1. `1/G((b + 1/b)/2 - iz)` satisfies both shift equations for every b with Re b > 0.
2. On the real axis it equals `phiB b`: the triple pole at 0 has residue -(x^2/2 + (b^2 + b^-2)/24), and the rest is the real integral.

The class as written is false for some b. The first shift equation has no guard, so it forces a zero at every w = k/b, also where the true function is finite and non-zero; on the real axis this hits x = 0 when b^2 is a ratio of two odd integers (b = 1, for example), while phiB(0) is not 0.

## Done when

The extension is a theorem for all real b > 0 with correctly guarded shift equations, the false cases of the old class are proved false, and the class is replaced (owner card for the change of definition).

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

Proved, standard axioms: `Complex.Faddeev.phiB_eq_extension_inv` (the real integral is the contour integral, every real b > 0), `fibrePhi_faddeevPhi` (both shift equations, Re b > 0), `phiBFibreExtensionOfPos` and `isEmpty_phiBFibreExtension` (the class PhiBFibreExtension is inhabited exactly when b^2 is not a ratio of two odd positive integers). On branch claude/project-thread-g0novz; card next.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
