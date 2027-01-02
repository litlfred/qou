import QOU.MassTheory.BridgeAAssembly


/-!
# Bridge A: a two-eigenvalue model of the one-postulate assembly

Non-vacuity witness for `QOU.MassTheory.BridgeAAssembly`: a concrete fibre algebra with a
non-scalar generator satisfying the postulate `BridgeAFactorizableAction`, both cited inputs and
hence `HeckeMonodromy`. Kept in its own module because the upstream `MarkovTrace` structure takes
its trace as an `R`-linear map, so the model's trace (the first projection) is a linear map.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BridgeAAssembly

open QOU.MathlibExt.OcneanuTrace
open QOU.MassTheory.BridgeAHeckeFromLocalResidue


/-! ## Non-vacuity: a two-eigenvalue model over `ℤ[q, q⁻¹]`

`A = A₂ = ℤ[q, q⁻¹] × ℤ[q, q⁻¹]` (the swap's two eigenlines), generator `g = (q, −q⁻¹)`, trace
the first projection (Markov parameter `q`), `Γ = ℤ` (the abelianised braid group; every `s i`
is the generator), `ρ(1) = g`, `ι = id`, transport `1`, `c = 1`. Every field of the postulate,
both cited inputs and hence `HeckeMonodromy` hold; the generator is not scalar. A model of the
axioms, not the substrate. -/

namespace TwoEigenModel

open LaurentPolynomial

/-- The Laurent ring `ℤ[q, q⁻¹]`. -/
abbrev R : Type := LaurentPolynomial ℤ

/-- The fibre algebra: the two eigenlines of the swap. -/
abbrev A : Type := R × R

/-- `q = T 1`, a unit. -/
noncomputable def qU : Rˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- The generator `(q, −q⁻¹)`. -/
noncomputable def gen : A := (T 1, -T (-1))

/-- Its inverse `(q⁻¹, −q)`. -/
noncomputable def genInv : A := (T (-1), -T 1)

theorem genInv_mul : genInv * gen = 1 := by
  simp only [genInv, gen, Prod.mk_mul_mk, neg_mul_neg, ← T_add]
  simp

theorem gen_mul_inv : gen * genInv = 1 := by
  simp only [genInv, gen, Prod.mk_mul_mk, neg_mul_neg, ← T_add]
  simp

/-- The generator as a unit. -/
noncomputable def genU : Aˣ := ⟨gen, genInv, gen_mul_inv, genInv_mul⟩

/-- The tower: every level is the whole algebra, trace the first projection. -/
noncomputable def tower : MarkovTrace R A where
  H := fun _ => ⊤
  H_mono := fun _ _ _ => le_rfl
  g := fun _ => gen
  g_mem := fun _ => trivial
  ginv := fun _ => genInv
  ginv_mem := fun _ => trivial
  ginv_mul := fun _ => genInv_mul
  mul_ginv := fun _ => gen_mul_inv
  tr := LinearMap.fst R R R
  tr_mul_comm := fun a b => mul_comm a.1 b.1
  tr_one := rfl
  z := T 1
  zinv := T (-1)
  markov := fun _ a _ => mul_comm a.1 _
  markov_inv := fun _ a _ => mul_comm a.1 _

/-- The model of the postulate. -/
noncomputable def factorizable :
    BridgeAFactorizableAction tower qU (Multiplicative ℤ) (fun _ => Multiplicative.ofAdd 1) A where
  monodromy := zpowersHom Aˣ genU
  pairEmbed := fun _ => AlgHom.id R A
  twoBody := gen
  transport := fun _ => 1
  local_factor := fun _ => by simp [genU]
  scalar := 1
  tower_gen := fun _ => by simp [tower, genU]

theorem artin : ArtinBraidRelations (fun _ : ℕ => Multiplicative.ofAdd (1 : ℤ)) :=
  ⟨fun _ => rfl, fun _ _ _ => rfl⟩

theorem levelt : LeveltDeligneNormalForm (factorizable.twoBody) (factorizable.scalar) qU := by
  refine ⟨(1, 0), (0, 1), ?_, ?_, ?_⟩
  · simp
  · simp
  · show gen = (((1 : Rˣ) : R) * ↑qU) • ((1 : R), (0 : R)) - (((1 : Rˣ) : R) * ↑qU⁻¹) • ((0 : R), (1 : R))
    simp [gen, qU]

/-- Evaluation at `q = 1` on the first eigenline. -/
noncomputable def shadow : A →+* ℤ := (eval₂ (RingHom.id ℤ) 1).comp (RingHom.fst R R)

theorem shadow_at_one : shadow (algebraMap R A qU) = 1 := by
  simp [shadow, qU, eval₂_T]

/-- **The postulate class is consistent with a non-scalar generator**: the model satisfies the
assembled Hecke presentation. -/
theorem heckeMonodromy : QOU.Mass.HeckeMonodromy tower qU shadow :=
  heckeMonodromy_of_factorizable (F := factorizable) artin levelt shadow shadow_at_one

/-- The generator has two distinct eigenvalues: it is not a scalar `k • 1`. -/
theorem gen_not_scalar : ∀ k : R, gen ≠ algebraMap R A k := by
  intro k h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [gen, Prod.algebraMap_apply, Algebra.algebraMap_self_apply] at h1 h2
  have h3 := congrArg (eval₂ (RingHom.id ℤ) 1) (h1.trans h2.symm)
  simp [eval₂_T] at h3

end TwoEigenModel

end QOU.MassTheory.BridgeAAssembly
