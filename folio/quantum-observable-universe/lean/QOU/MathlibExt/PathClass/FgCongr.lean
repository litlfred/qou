import QOU.Transcendental.MathlibExt.PathClass.PathClassRefl

/-!
# PathClass: `fg_congr`

* `fg_congr`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

omit [TopologicalSpace X] in
theorem fg_congr (h : x = y) : (⟨x⟩ : FundamentalGroupoid X) = ⟨y⟩ := congrArg _ h
