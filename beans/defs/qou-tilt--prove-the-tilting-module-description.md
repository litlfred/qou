---
# qou-tilt
$schema: bean/1.0.0
title: 'Prove that tilting modules of U_q(sl_2) are the summands of tensor powers'
status: completed
type: task
priority: normal
created_at: 2026-12-23T21:34:03Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-pcit
---
Issue #18520. Item 2 of root-of-unity-mtc-truncation cites the description of the truncated category by tilting modules. PROVED in Lean: MathlibExt/TiltingSl2/{SplitExtension,DividedPowers,Twist,WeylModules,Filtration,TensorFiltration,Tilting,Summand}.lean (tilting implies summand of a sum of tensor powers over every commutative ring; the converse when finitely generated projective modules are free) and HeckeTemperleyLieb/TiltingTemperleyLieb.lean (Temperley-Lieb diagrams are a basis of the maps between tensor powers, every ring and unit q). Text proposition tilting-modules-tensor-powers on branch local/tilting, patches in round5/tilting. Remaining: Lean-only PR, text (needs owner's card).

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): all 9 Lean modules (`MathlibExt/TiltingSl2/{DividedPowers,Filtration,SplitExtension,Summand,TensorFiltration,Tilting,Twist,WeylModules}.lean` and `HeckeTemperleyLieb/TiltingTemperleyLieb.lean`) are present with `0` `sorry`, and the text block `folio/meqou-geometry-and-mass/fluid-dynamics/tilting-modules-tensor-powers.ts` (`QOU.HeckeTemperleyLieb.TiltingTL.tilting_modules_tensor_powers`, `validation: "leanok"`) is merged on `origin/main`.
