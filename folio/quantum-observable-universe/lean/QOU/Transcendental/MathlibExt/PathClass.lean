import QOU.MathlibExt.PathClass.MapClassMap

/-!
# Classes of paths as morphisms of the fundamental groupoid

`pathClass γ` is the morphism of the fundamental groupoid given by a path. Paths whose ends are equal
but not by definition are compared with `eqToHom` (`pathClass_congr`).
-/
