import Verso
import VersoManual
import VersoBlueprint
import QOU.Core.FreeFinRigid

open Verso.Genre
open Verso.Genre.Manual
open Informal

#doc (Manual) "Free finite modules form a rigid category" =>

:::group "freefin_core"
Free modules of finite rank over a commutative ring $`R`, as a rigid monoidal
category (sources: `QOU/Core/FreeFinRigid.lean` and `MathlibExt/FreeFiniteDual.lean`).
:::

:::definition "freefin_cat" (parent := "freefin_core") (lean := "QOU.FreeFin.FreeFinModuleCat")
`FreeFinModuleCat R` is the full monoidal subcategory of `ModuleCat R` on the
modules that are free of finite rank.
:::

:::definition "freefin_coeval" (parent := "freefin_core") (lean := "Module.coevalFree")
Coevaluation over a commutative ring, for a free finite module:
$`1 \mapsto \sum_i b_i \otimes b_i^*` for the chosen basis $`(b_i)`.
It uses {uses "freefin_cat"}[].
:::

:::theorem "freefin_zigzag" (parent := "freefin_core") (lean := "Module.contractLeft_assoc_coevalFree, Module.contractLeft_assoc_coevalFree'")
The two zig-zag identities hold for {uses "freefin_coeval"}[] and the
contraction `contractLeft`.
:::

:::proof "freefin_zigzag"
Both sides are linear, so it is enough to check them on a basis vector. There
the sum $`\sum_i b_i \otimes b_i^*` contracts against $`b_j` (or $`b_j^*`) to
the single term $`i = j`, which is the identity.
:::

:::theorem "freefin_rigid" (parent := "freefin_core") (lean := "QOU.FreeFin.rigidCategory")
`FreeFinModuleCat R` is a rigid category. Right duals come from
{uses "freefin_zigzag"}[]; left duals come from the symmetric braiding.
:::

:::proof "freefin_rigid"
Each object $`V` and its dual $`V^* = \mathrm{Hom}_R(V, R)` form an exact
pairing, by {uses "freefin_zigzag"}[]. That makes the category right rigid. In a
braided category a right dual, read through the braiding, is also a left dual,
so the category is rigid.
:::
