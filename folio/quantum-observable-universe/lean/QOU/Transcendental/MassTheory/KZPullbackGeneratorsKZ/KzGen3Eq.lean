import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.MassTheory.KZPullbackHypothesis

/-!
# `KZPullbackGeneratorsKZ`, step 1 of 5: `kzGen3_eq`

Split from `QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZPullbackGeneratorsKZ.lean`.

Archimedean step: T1 kzGen3_eq
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace _root_.KZHolonomy
open QOU.MathlibExt.Braid

-- The operator norm used by `KohnoAssembly` to make `kzBraidRep` land in matrices.
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `End(V^{⊗3})`, `V = ℂ²`, as matrices indexed by `Fin 3 → Fin 2`. -/
abbrev KZMat3 : Type := Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ

/-- The `j`-th KZ monodromy generator on three strands at coupling `κ(t)`, through `H₃(e^t)`. -/
noncomputable def kzGen3 (c : ℂ) (t : ℝ) (j : Fin 2) : KZMat3 :=
  kzHeckeRep 2 c t (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j)

theorem kzGen3_eq (c : ℂ) (t : ℝ) (j : Fin 2) :
    kzGen3 c t j = kzScale c t • ((kzBraidRep permRep (kappa t) c (σ j) :
      (Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) ℂ)ˣ) :
      Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) ℂ) :=
  kzHeckeRep_σ c t j

end QOU.Mass.KZPullbackKZ
