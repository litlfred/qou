import QOU.Transcendental.MassTheory.KZMonodromyTower.LocalMonodromyEq

/-!
# `KZMonodromyTower`, step 2 of 5: `gen_eq_kzHeckeC`

Split from `QOU.Transcendental.MassTheory.KZMonodromyTower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZMonodromyTower.lean`.

Archimedean step: T1 gen_eq_kzHeckeC
-/

namespace QOU.Mass.KZGeom
open QOU.Mass.KohnoAssembly _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl
open Complex
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- **Step 2 with the connection in the fields.** See the module docstring. -/
class KZMonodromyTower {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (T : MarkovTrace R A) (q : Rˣ) {B : Type*} [Ring B] (ε : A →+* B) (χ : R →+* ℂ)
    (κ c : ℂ) (φ : ∀ m : ℕ, A →+* Mat m) (U : ∀ m : ℕ, Fin m → ℝ → Mat m) : Prop where
  /-- `U m j` is the parallel transport of the flat KZ connection along the half-turn `γ_j`. -/
  transport : ∀ m (j : Fin m),
    IsTransport (kzForm (permRep (R := ℂ) (k := m + 1)) κ c) (genPath j) (genPath' j) (U m j)
  /-- The tower generator acts at level `m` as the rescaled local monodromy. -/
  gen : ∀ m (j : Fin m),
    φ m (T.g (j : ℕ)) = Complex.exp (2 * κ * (Real.pi * I) * c) • localMonodromy (U m j) j
  /-- `φ m` is `R`-linear through `χ`. -/
  scalar : ∀ m (r : R), φ m (algebraMap R A r) = algebraMap ℂ (Mat m) (χ r)
  /-- The deformation parameter is `e^{2πiκ}`. -/
  χ_q : χ (q : R) = qC κ
  /-- The levels separate the points of `A`. -/
  separating : ∀ a b : A, (∃ N, ∀ m, N ≤ m → φ m a = φ m b) → a = b
  /-- The shadow lies over `q ↦ 1` (not geometric; as in `HeckeMonodromy`). -/
  shadow_at_one : ε (algebraMap R A q) = 1

namespace KZMonodromyTower

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, A →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

/-- The Hecke generator `σ_j ∈ H_{m+1}(e^{2πiκ})`. -/
noncomputable abbrev hσ (κ : ℂ) (m : ℕ) (j : Fin m) : Hecke ℂ (qC κ) (qC κ)⁻¹ m :=
  Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j

/-- **The generator is the KZ Hecke image.** -/
theorem gen_eq_kzHeckeC [h : KZMonodromyTower T q ε χ κ c φ U] (m : ℕ) (j : Fin m) :
    φ m (T.g (j : ℕ)) = kzHeckeC m c κ (hσ κ m j) := by
  rw [h.gen m j, localMonodromy_eq κ c j (h.transport m j), kzHeckeC_σ]

end KZMonodromyTower
end QOU.Mass.KZGeom
