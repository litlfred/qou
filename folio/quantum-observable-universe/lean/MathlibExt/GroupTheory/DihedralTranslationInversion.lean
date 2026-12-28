import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Data.Set.Basic

/-!
# The dihedral group made of a translation and the inversion of a commutative group

Let `G` be a commutative group and `ζ ∈ G` with `ζⁿ = 1`. The translation `u ↦ ζ u` and the
inversion `u ↦ u⁻¹` generate an action of the dihedral group of order `2n` on `G` (for `n = 0`, of
the infinite dihedral group). `dihedral_translation_inversion` says when this action is faithful,
describes the orbits, and says which orbits are free. Any commutative group is allowed; the group
of units of a commutative ring is the case used in the paper.
-/

namespace MathlibExt.DihedralUnits

universe u

variable {G : Type u} [CommGroup G]

/-- The powers of `ζ` with exponent in `ZMod n`. -/
def pw {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) : ZMod n →+ Additive G :=
  ZMod.lift n ⟨zmultiplesHom (Additive G) (Additive.ofMul ζ), by
    rw [zmultiplesHom_apply, natCast_zsmul, ← ofMul_pow, hζ, ofMul_one]⟩

theorem pw_intCast {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (k : ℤ) :
    (pw hζ (k : ZMod n)).toMul = ζ ^ k := by
  rw [pw, ZMod.lift_coe]; rfl

theorem pw_add {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (i j : ZMod n) :
    (pw hζ (i + j)).toMul = (pw hζ i).toMul * (pw hζ j).toMul := by rw [map_add]; rfl

theorem pw_neg {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (i : ZMod n) :
    (pw hζ (-i)).toMul = (pw hζ i).toMul⁻¹ := by rw [map_neg]; rfl

theorem pw_zero {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) : (pw hζ 0).toMul = 1 := by
  rw [map_zero]; rfl

/-- The action: `r i` is multiplication by `ζⁱ`, and `sr i` is `u ↦ ζ⁻ⁱ u⁻¹`. -/
def act {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) : DihedralGroup n → G → G
  | .r i, u => (pw hζ i).toMul * u
  | .sr i, u => (pw hζ (-i)).toMul * u⁻¹

theorem act_mul {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (g h : DihedralGroup n) (u : G) :
    act hζ (g * h) u = act hζ g (act hζ h u) := by
  rcases g with i | i <;> rcases h with j | j
  · rw [DihedralGroup.r_mul_r]
    simp only [act, pw_add, mul_assoc]
  · rw [DihedralGroup.r_mul_sr]
    simp only [act, neg_sub]
    rw [sub_eq_add_neg, pw_add, mul_assoc]
  · rw [DihedralGroup.sr_mul_r]
    simp only [act, neg_add, pw_add, mul_assoc, mul_inv, pw_neg]
  · rw [DihedralGroup.sr_mul_sr]
    simp only [act, sub_eq_add_neg, pw_add, mul_inv, pw_neg, inv_inv]
    rw [mul_comm (pw hζ j).toMul, mul_assoc]

theorem act_one {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (u : G) : act hζ 1 u = u := by
  rw [DihedralGroup.one_def]
  simp only [act, pw_zero, one_mul]

/-- The action as a group homomorphism. -/
def actHom {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) : DihedralGroup n →* Equiv.Perm G where
  toFun g := ⟨act hζ g, act hζ g⁻¹, fun u => by rw [← act_mul, inv_mul_cancel, act_one],
    fun u => by rw [← act_mul, mul_inv_cancel, act_one]⟩
  map_one' := Equiv.ext (act_one hζ)
  map_mul' g h := Equiv.ext (act_mul hζ g h)

theorem pw_mem {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (i : ZMod n) :
    (pw hζ i).toMul ∈ Subgroup.zpowers ζ := by
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective i
  exact ⟨k, (pw_intCast hζ k).symm⟩

theorem pw_eq_one {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) (ho : orderOf ζ = n) (i : ZMod n)
    (h : (pw hζ i).toMul = 1) : i = 0 := by
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective i
  rw [pw_intCast, ← orderOf_dvd_iff_zpow_eq_one, ho] at h
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd k n).mpr h

/-- **The dihedral group of a translation and the inversion.** Let `G` be a commutative group,
`ζ ∈ G` and `ζⁿ = 1`. There is an action of the dihedral group of order `2n` on `G` in which the
rotation acts by `u ↦ ζ u` and the reflection by `u ↦ u⁻¹`. The orbit of `x` consists of the
elements `ζᵏ x` and `ζᵏ x⁻¹`. The action is faithful exactly when `ζ` has order `n` and some element
of `G` has a square different from `1`. If `ζ` has order `n`, the orbit of `x` is free exactly when
`x²` is not a power of `ζ`. -/
theorem dihedral_translation_inversion {n : ℕ} {ζ : G} (hζ : ζ ^ n = 1) :
    ∃ ρ : DihedralGroup n →* Equiv.Perm G,
      (∀ u, ρ (.r 1) u = ζ * u) ∧ (∀ u, ρ (.sr 0) u = u⁻¹) ∧
      (∀ x y, (∃ g, ρ g x = y) ↔ ∃ k : ℤ, y = ζ ^ k * x ∨ y = ζ ^ k * x⁻¹) ∧
      (Function.Injective ρ ↔ orderOf ζ = n ∧ ∃ u : G, u ^ 2 ≠ 1) ∧
      (orderOf ζ = n → ∀ x : G,
        (Function.Injective fun g => ρ g x) ↔ x ^ 2 ∉ Subgroup.zpowers ζ) := by
  have h1 : (pw hζ 1).toMul = ζ := by
    have := pw_intCast hζ 1
    rwa [Int.cast_one, zpow_one] at this
  refine ⟨actHom hζ, fun u => ?_, fun u => ?_, fun x y => ⟨?_, ?_⟩, ⟨fun h => ?_, ?_⟩,
    fun ho x => ⟨fun h hx => ?_, fun hx => ?_⟩⟩
  · show (pw hζ 1).toMul * u = _
    rw [h1]
  · show (pw hζ (-0)).toMul * u⁻¹ = _
    rw [neg_zero, pw_zero, one_mul]
  · rintro ⟨g, rfl⟩
    rcases g with i | i
    · obtain ⟨k, hk⟩ := pw_mem hζ i
      exact ⟨k, Or.inl (congrArg (· * x) hk.symm)⟩
    · obtain ⟨k, hk⟩ := pw_mem hζ (-i)
      exact ⟨k, Or.inr (congrArg (· * x⁻¹) hk.symm)⟩
  · rintro ⟨k, rfl | rfl⟩
    · exact ⟨.r (k : ZMod n), congrArg (· * x) (pw_intCast hζ k)⟩
    · refine ⟨.sr (-(k : ZMod n)), ?_⟩
      show (pw hζ (- -(k : ZMod n))).toMul * x⁻¹ = _
      rw [neg_neg, pw_intCast]
  · constructor
    · refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one hζ) ?_
      have h0 : actHom hζ (.r ((orderOf ζ : ℤ) : ZMod n)) = actHom hζ (.r 0) := by
        refine Equiv.ext fun u => ?_
        show (pw hζ _).toMul * u = (pw hζ 0).toMul * u
        rw [pw_intCast, pw_zero, zpow_natCast, pow_orderOf_eq_one]
      have h2 := DihedralGroup.r.inj (h h0)
      exact Int.natCast_dvd_natCast.mp ((ZMod.intCast_zmod_eq_zero_iff_dvd _ n).mp h2)
    · by_contra hne
      have hall : ∀ u : G, u ^ 2 = 1 := fun u => by
        by_contra hu; exact hne ⟨u, hu⟩
      have h0 : actHom hζ (.sr 0) = actHom hζ (.r 0) := by
        refine Equiv.ext fun u => ?_
        show (pw hζ (-0)).toMul * u⁻¹ = (pw hζ 0).toMul * u
        rw [neg_zero, pw_zero, one_mul, one_mul, inv_eq_iff_mul_eq_one, ← pow_two, hall]
      cases h h0
  · rintro ⟨ho, w, hw⟩
    rw [injective_iff_map_eq_one]
    intro g hg
    have hg' : ∀ u, act hζ g u = u := fun u => DFunLike.congr_fun hg u
    rcases g with i | i
    · have := hg' 1
      simp only [act, mul_one] at this
      rw [pw_eq_one hζ ho i this, DihedralGroup.one_def]
    · exfalso
      have h3 := hg' 1
      simp only [act, inv_one, mul_one] at h3
      have h4 := hg' w
      simp only [act, h3, one_mul] at h4
      exact hw (by rw [pow_two]; exact inv_eq_iff_mul_eq_one.mp h4)
  · obtain ⟨k, hk⟩ := hx
    have h0 : actHom hζ (.sr (-(k : ZMod n))) x = actHom hζ (.r 0) x := by
      show (pw hζ (- -(k : ZMod n))).toMul * x⁻¹ = (pw hζ 0).toMul * x
      rw [neg_neg, pw_intCast, pw_zero, one_mul, mul_inv_eq_iff_eq_mul, ← pow_two]
      exact hk
    cases h h0
  · have key : ∀ g, act hζ g x = x → g = 1 := by
      intro g hg
      rcases g with i | i
      · rw [pw_eq_one hζ ho i (mul_eq_right.mp hg), DihedralGroup.one_def]
      · exfalso
        apply hx
        have := mul_inv_eq_iff_eq_mul.mp hg
        rw [pow_two, ← this]
        exact pw_mem hζ _
    intro g h hgh
    have hgh : act hζ g x = act hζ h x := hgh
    have := key (h⁻¹ * g) (by rw [act_mul, hgh, ← act_mul, inv_mul_cancel, act_one])
    exact (inv_mul_eq_one.mp this).symm

end MathlibExt.DihedralUnits
