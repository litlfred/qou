import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.ConfinementLevelOfBraids

/-!
# The confinement level of a braid, for the blocks of the Hecke algebra

Over a field, at a nonzero `q` that is not a root of unity, the Hecke algebra on `n + 1` strands is
the product of one block for each partition of `n + 1`. This file takes the unit elements of those
blocks and any energies `E` in a linear order, and states every item of the page on confinement
levels in one theorem.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ConfinementLevelOfBlocks

open QOU.SchurWeyl.ConfinementLevelOfBraids QOU.Mathlib

/-- **Every item of the page on the confinement level of braids.** Let `e λ` be the unit element of
the block of `λ`, and `J c = confinementIdeal e E c`. The `e λ` are nonzero, central, orthogonal
idempotents with sum `1`; the ideals increase with `c`; `J c` is the sum of the blocks of energy at
most `c`, and it is everything when `c` bounds the energies. The image of a braid lies in `J c`
exactly when `J c` is everything, and exactly when `c` bounds every energy. So for any list `ε` of
levels, the least level of a braid is the least one that bounds every energy, the same for all
braids. The block unit `e λ` lies in `J c` exactly when `E λ ≤ c`. -/
theorem confinement_every_item {K V : Type*} [CommRing K] (hK : IsField K) [LinearOrder V] (q : K)
    (n : ℕ) (E : Nat.Partition (n + 1) → V) :
    letI := hK.toField
    ∀ (hq0 : q ≠ 0) (hq : GenericParameter.NotRootOfUnity q),
    let e : Nat.Partition (n + 1) → Hecke K q q⁻¹ n := fun lam =>
      (AnyChar.heckeWedderburnF q hq0 hq n).symm (Pi.single lam 1)
    let J : V → Ideal (Hecke K q q⁻¹ n) := confinementIdeal e E
    let T : FreeGroup (Fin n) → Hecke K q q⁻¹ n := fun w =>
      (braidWord q q⁻¹ (mul_inv_cancel₀ hq0) n w : Hecke K q q⁻¹ n)
    ((∀ lam, e lam ≠ 0) ∧ (∀ lam, e lam * e lam = e lam) ∧
      (∀ lam mu, lam ≠ mu → e lam * e mu = 0) ∧ (∀ lam x, e lam * x = x * e lam) ∧
      ∑ lam, e lam = 1) ∧
    (∀ c d, c ≤ d → J c ≤ J d) ∧
    (∀ c x, x ∈ J c ↔ x = ∑ lam with E lam ≤ c, x * e lam) ∧
    (∀ c, J c = ⊤ ↔ ∀ lam, E lam ≤ c) ∧
    (∀ w c, T w ∈ J c ↔ J c = ⊤) ∧
    (∀ (ε : ℕ → V) (w : FreeGroup (Fin n)) (l : ℕ),
      IsLeast {l | T w ∈ J (ε l)} l ↔ IsLeast {l | ∀ lam, E lam ≤ ε l} l) ∧
    (∀ lam c, e lam ∈ J c ↔ E lam ≤ c) := by
  letI := hK.toField
  intro hq0 hq e J T
  have hne : ∀ lam, e lam ≠ 0 := by
    intro lam h
    have h1 := (map_eq_zero_iff _ (AnyChar.heckeWedderburnF q hq0 hq n).symm.injective).1 h
    have h2 := congrFun h1 lam
    rw [Pi.single_eq_same] at h2
    obtain ⟨t⟩ := (inferInstance : Nonempty (StandardYoungTableau (partitionShape lam)))
    have h3 := congrFun (congrFun h2 t) t
    simp at h3
  have hidem : ∀ lam, e lam * e lam = e lam := by
    intro lam
    rw [← map_mul, ← Pi.single_mul, one_mul]
  have horth : ∀ lam mu, lam ≠ mu → e lam * e mu = 0 := by
    intro lam mu h
    rw [← map_mul, ← map_zero (AnyChar.heckeWedderburnF q hq0 hq n).symm]
    congr 1
    funext nu
    by_cases h1 : nu = lam
    · subst h1
      rw [Pi.mul_apply, Pi.single_eq_of_ne h, mul_zero, Pi.zero_apply]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne h1, zero_mul, Pi.zero_apply]
  have hcent : ∀ lam x, e lam * x = x * e lam := by
    intro lam x
    obtain ⟨y, rfl⟩ := (AnyChar.heckeWedderburnF q hq0 hq n).symm.surjective x
    rw [← map_mul, ← map_mul]
    congr 1
    funext nu
    by_cases h1 : nu = lam
    · subst h1
      rw [Pi.mul_apply, Pi.mul_apply, Pi.single_eq_same, one_mul, mul_one]
    · rw [Pi.mul_apply, Pi.mul_apply, Pi.single_eq_of_ne h1, zero_mul, mul_zero]
  have hsum : ∑ lam, e lam = 1 := by
    rw [← map_sum, Finset.univ_sum_single (fun _ => 1)]
    exact map_one _
  have htop : ∀ c, J c = ⊤ ↔ ∀ lam, E lam ≤ c := fun c =>
    (Ideal.eq_top_iff_one _).trans (mem_iff_of_isUnit e E hne isUnit_one c)
  have hT : ∀ w c, T w ∈ J c ↔ ∀ lam, E lam ≤ c := fun w c =>
    mem_iff_of_isUnit e E hne (Units.isUnit _) c
  refine ⟨⟨hne, hidem, horth, hcent, hsum⟩, fun c d h => confinementIdeal_mono e E h,
    mem_iff_eq_sum e E hsum horth, htop, fun w c => (hT w c).trans (htop c).symm,
    fun ε w l => ?_, fun lam c => ⟨fun h => ?_, fun h i hi => ?_⟩⟩
  · simp only [hT]
  · by_contra hc
    exact hne lam ((hidem lam).symm.trans (h lam (not_le.1 hc)))
  · exact horth lam i fun h1 => absurd h (not_le.2 (h1 ▸ hi))

end QOU.SchurWeyl.ConfinementLevelOfBlocks
