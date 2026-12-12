import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import HeckeTemperleyLieb.HeckeMonodromy

/-!
# `KZMonodromyTower`, step 1 of 5: `localMonodromy_eq`

Split from `QOU.Transcendental.MassTheory.KZMonodromyTower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZMonodromyTower.lean`.

Archimedean step: T1 localMonodromy_eq
-/

namespace QOU.Mass.KZGeom

open QOU.Mass.KohnoAssembly _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `End(V^{⊗(m+1)})`, `V = ℂ²`. -/
abbrev Mat (m : ℕ) : Type := Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ

/-- The local monodromy read off a transport `U` along the half-turn `γ_j`: `P_{j,j+1} · U(1)`. -/
noncomputable def localMonodromy {m : ℕ} (U : ℝ → Mat m) (j : Fin m) : Mat m :=
  permRep (R := ℂ) (k := m + 1) (adjSwap j) * U 1

/-- **Uniqueness of transport.** Any transport of the KZ form along `γ_j` has local monodromy
`kzBraidRep(σ_j)`. -/
theorem localMonodromy_eq {m : ℕ} (κ c : ℂ) (j : Fin m) {U : ℝ → Mat m}
    (hU : IsTransport (kzForm (permRep (R := ℂ) (k := m + 1)) κ c) (genPath j) (genPath' j) U) :
    localMonodromy U j = ((kzBraidRep (permRep (R := ℂ) (k := m + 1)) κ c (σ j) : (Mat m)ˣ) :
      Mat m) := by
  rw [localMonodromy, kzBraidRep_σ]
  congr 1
  exact IsFundSol.eqOn (continuousOn_genCoeff (permRep (R := ℂ) (k := m + 1)) κ c j) hU
    (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j) ⟨zero_le_one, le_rfl⟩

end QOU.Mass.KZGeom
