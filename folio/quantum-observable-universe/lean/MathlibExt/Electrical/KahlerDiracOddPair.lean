import ElectricalNetworks.KahlerDiracOddPair

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `MathlibExt.Electrical.KahlerDiracOddPair` (import shim)

This module moved to `ElectricalNetworks.KahlerDiracOddPair` in the Lean refactor that keeps the paper
packages light (epic qou-tcvs). This module re-exports it, so existing
`import MathlibExt.Electrical.KahlerDiracOddPair` lines keep working.
-/
