import HeckeTemperleyLieb.HeckeGroebnerShirshovNormalWords

/-!
# The three-nucleon build with one proton loses the generator `σ₁`

Part 1 of `conj:optimal-normal-form-valley-coefficients` says that the normal form of the
sequentially built nucleus contains every generator, for every `(Z, N)` with `N ≥ Z - 1` and
`Z + N ≥ 2`. The build multiplies one crossing factor per pair of nucleons: `σ` for two protons,
`σ - h` for two neutrons and `σ - h/2` for a mixed pair, with `h = q - q⁻¹`.

For one proton and two neutrons the two mixed factors stand on the same generator, and
`(σ - h/2)² = q q' + h²/4` is a scalar. So the build is a multiple of `σ₂ - h`, and its normal form
has no `σ₁` term (`triton_eq`, `triton_repr_first`). The half is written as a ring element `a` with
`2 a = h`, so the statement holds over every commutative ring that has one.

The generators are numbered from `0` here: the block's `σ₁`, `σ₂` are `σ 0`, `σ 1`.
-/

set_option autoImplicit false

namespace QOU.Molecular.NucleusTriton

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS

variable {K : Type*} [CommRing K] (q qi a : K)

/-- The mixed factor `σ - h/2` squares to a scalar. -/
theorem mixed_sq {m : ℕ} (ha : 2 * a = q - qi) (i : Fin m) :
    (σ K q qi m i - a • 1) ^ 2 = (q * qi + a ^ 2) • (1 : Hecke K q qi m) := by
  have hs := σ_quadratic K q qi m i
  rw [pow_two, sub_mul, mul_sub, mul_sub, hs, ← ha]
  simp only [smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_smul]
  module

/-- The sequential build for one proton and two neutrons, proton first. -/
noncomputable def triton : Hecke K q qi 2 :=
  (σ K q qi 2 0 - a • 1) * ((σ K q qi 2 0 - a • 1) * (σ K q qi 2 1 - (q - qi) • 1))

/-- **The build is a scalar multiple of the neutron pair factor.** -/
theorem triton_eq (ha : 2 * a = q - qi) :
    triton q qi a = (q * qi + a ^ 2) • (σ K q qi 2 1 - (q - qi) • 1) := by
  rw [triton, ← mul_assoc, ← pow_two, mixed_sq q qi a ha, smul_one_mul]

theorem isNormalWord_single {m : ℕ} (i : Fin m) : IsNormalWord [i] :=
  isNormal_of_isChain (by simp)

theorem isNormalWord_nil {m : ℕ} : IsNormalWord ([] : List (Fin m)) :=
  isNormal_of_isChain (by simp)

/-- The one-letter normal word. -/
def letter {m : ℕ} (i : Fin m) : NormalWord m := ⟨[i], isNormalWord_single i⟩

/-- The empty normal word. -/
def emptyWord (m : ℕ) : NormalWord m := ⟨[], isNormalWord_nil⟩

/-- **No `σ₁` term.** The coefficient of the first generator in the normal form is `0`, so the
normal form does not contain every generator. -/
theorem triton_repr_first (ha : 2 * a = q - qi) :
    (gsBasis q qi 2).repr (triton q qi a) (letter 0) = 0 := by
  have h1 : σ K q qi 2 1 = gsBasis q qi 2 (letter 1) := by
    rw [gsBasis_apply]; simp [letter, wordElt]
  have h0 : (1 : Hecke K q qi 2) = gsBasis q qi 2 (emptyWord 2) := by
    rw [gsBasis_apply]; simp [emptyWord, wordElt]
  have n1 : letter (0 : Fin 2) ≠ letter 1 := fun h => by
    simpa [letter] using congrArg Subtype.val h
  have n0 : letter (0 : Fin 2) ≠ emptyWord 2 := fun h => by
    simpa [letter, emptyWord] using congrArg Subtype.val h
  rw [triton_eq q qi a ha, h1, h0]
  simp [Finsupp.single_eq_of_ne n1, Finsupp.single_eq_of_ne n0]

end QOU.Molecular.NucleusTriton
