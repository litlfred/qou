import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Order.Filter.Finite
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import MathlibExt.TileIntegral.Elimination

/-!
# Generic points, and a vector and a covector in a good position

Over a local ring with infinite residue field a property of points is generic if it holds where some polynomial, not zero over the residue field, is a
unit. Finitely many generic properties hold at a common point (`generic`, a filter). `exists_equiv` moves a vector and a covector, both with a unit
among their values, to any other such pair with the same value. An infinite field is a special case: there a unit is an element that is not zero.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.GenericPoints

variable {σ R : Type*} [CommRing R]

theorem unit_add [IsLocalRing R] {a b : R} (ha : IsUnit a) (hb : ¬ IsUnit b) : IsUnit (a + b) := by
  by_contra h
  have := (IsLocalRing.mem_maximalIdeal _).2 h
  have hb := (IsLocalRing.mem_maximalIdeal _).2 hb
  exact (IsLocalRing.mem_maximalIdeal _).1 (by simpa using Ideal.sub_mem _ this hb) ha

/-- The properties that hold where some polynomial, not zero over the residue field, is a unit. -/
def generic (σ R : Type*) [CommRing R] [IsLocalRing R] : Filter (σ → R) where
  sets := {s | ∃ F : MvPolynomial σ R, F.map (IsLocalRing.residue R) ≠ 0 ∧ ∀ x, IsUnit (MvPolynomial.eval x F) → x ∈ s}
  univ_sets := ⟨1, by rw [map_one]; exact one_ne_zero, fun _ _ => trivial⟩
  sets_of_superset := fun ⟨F, h, h'⟩ hs => ⟨F, h, fun x hx => hs (h' x hx)⟩
  inter_sets := fun ⟨F, h, h'⟩ ⟨G, g, g'⟩ => ⟨F * G, by rw [map_mul]; exact mul_ne_zero h g, fun x hx => by
    rw [map_mul] at hx; exact ⟨h' x (isUnit_of_mul_isUnit_left hx), g' x (isUnit_of_mul_isUnit_right hx)⟩⟩

theorem residue_eval [IsLocalRing R] (F : MvPolynomial σ R) (x : σ → R) :
    MvPolynomial.eval (IsLocalRing.residue R ∘ x) (F.map (IsLocalRing.residue R)) = IsLocalRing.residue R (MvPolynomial.eval x F) := by
  rw [MvPolynomial.eval_map, MvPolynomial.eval₂_comp]

instance [IsLocalRing R] [Infinite (IsLocalRing.ResidueField R)] : (generic σ R).NeBot := by
  refine ⟨fun h => ?_⟩
  obtain ⟨F, h1, h2⟩ : (∅ : Set (σ → R)) ∈ generic σ R := by rw [h]; trivial
  refine h1 (MvPolynomial.funext fun x => ?_)
  rw [map_zero]; by_contra hx
  choose y hy using fun i => IsLocalRing.residue_surjective (x i)
  obtain rfl : IsLocalRing.residue R ∘ y = x := funext hy
  rw [residue_eval] at hx
  exact h2 y ((IsLocalRing.residue_ne_zero_iff_isUnit _).1 hx)

/-- The function `f` is given on the set `S` by a polynomial. -/
def PolyOn (S : Set (σ → R)) (f : (σ → R) → R) : Prop := ∃ F : MvPolynomial σ R, ∀ x ∈ S, MvPolynomial.eval x F = f x

namespace PolyOn

variable {S : Set (σ → R)} {f g : (σ → R) → R}

theorem const (c : R) : PolyOn S fun _ => c := ⟨MvPolynomial.C c, fun x _ => by simp⟩
theorem coord (i : σ) : PolyOn S fun x => x i := ⟨MvPolynomial.X i, fun x _ => by simp⟩
theorem add (hf : PolyOn S f) (hg : PolyOn S g) : PolyOn S fun x => f x + g x := by
  obtain ⟨F, hF⟩ := hf; obtain ⟨G, hG⟩ := hg
  exact ⟨F + G, fun x hx => by rw [map_add, hF x hx, hG x hx]⟩
theorem mul (hf : PolyOn S f) (hg : PolyOn S g) : PolyOn S fun x => f x * g x := by
  obtain ⟨F, hF⟩ := hf; obtain ⟨G, hG⟩ := hg
  exact ⟨F * G, fun x hx => by rw [map_mul, hF x hx, hG x hx]⟩
theorem neg (hf : PolyOn S f) : PolyOn S fun x => -f x := by
  obtain ⟨F, hF⟩ := hf
  exact ⟨-F, fun x hx => by rw [map_neg, hF x hx]⟩
theorem sub (hf : PolyOn S f) (hg : PolyOn S g) : PolyOn S fun x => f x - g x := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg
theorem sum {ι : Type*} (s : Finset ι) {f : ι → (σ → R) → R} (h : ∀ i ∈ s, PolyOn S (f i)) : PolyOn S fun x => ∑ i ∈ s, f i x := by
  choose F hF using fun i : s => h i i.2
  exact ⟨∑ i : s, F i, fun x hx => by
    rw [map_sum]; exact (sum_congr rfl fun i _ => hF i x hx).trans (s.sum_coe_sort fun i => f i x)⟩
theorem prod {ι : Type*} (s : Finset ι) {f : ι → (σ → R) → R} (h : ∀ i ∈ s, PolyOn S (f i)) : PolyOn S fun x => ∏ i ∈ s, f i x := by
  choose F hF using fun i : s => h i i.2
  exact ⟨∏ i : s, F i, fun x hx => by
    rw [map_prod]; exact (prod_congr rfl fun i _ => hF i x hx).trans (s.prod_coe_sort fun i => f i x)⟩
theorem congr (hf : PolyOn S f) (h : ∀ x ∈ S, f x = g x) : PolyOn S g := by
  obtain ⟨F, hF⟩ := hf
  exact ⟨F, fun x hx => (hF x hx).trans (h x hx)⟩
theorem mono {T : Set (σ → R)} (hf : PolyOn T f) (h : S ⊆ T) : PolyOn S f := by
  obtain ⟨F, hF⟩ := hf
  exact ⟨F, fun x hx => hF x (h hx)⟩

/-- A leading minor is a polynomial in the coefficients. -/
theorem lead {g : (σ → R) → ℕ → ℕ → R} {a : ℕ} (h : ∀ i < a, ∀ j < a, PolyOn S fun x => g x i j) :
    PolyOn S fun x => Elimination.lead (g x) a := by
  refine sum _ fun π _ => ?_
  have := (const (S := S) (((Equiv.Perm.sign π : ℤˣ) : ℤ) : R)).mul (prod univ fun i _ => h (π i) (π i).2 i i.2)
  refine this.congr fun x _ => ?_
  rw [Units.smul_def, zsmul_eq_mul]

/-- **A polynomial that is a unit at one point of a generic set is a unit at a generic point.** -/
theorem eventually_unit [IsLocalRing R] (hf : PolyOn S f) (hS : S ∈ generic σ R) {x : σ → R} (hx : x ∈ S) (h : IsUnit (f x)) :
    ∀ᶠ y in generic σ R, IsUnit (f y) := by
  obtain ⟨F, hF⟩ := hf
  have : ∀ᶠ y in generic σ R, IsUnit (MvPolynomial.eval y F) :=
    ⟨F, fun e => (IsLocalRing.residue_ne_zero_iff_isUnit _).2 h (by rw [← hF x hx, ← residue_eval, e, map_zero]), fun _ hy => hy⟩
  filter_upwards [hS, this] with y h1 h2
  rwa [← hF y h1]

end PolyOn

/-! ## A vector and a covector -/

section Pairs

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- The invertible map `1 + v θ`. -/
def oneAdd (v : V) (θ : Module.Dual R V) (u : Rˣ) (h : 1 + θ v = u) : V ≃ₗ[R] V :=
  have hu : (1 + θ v) * (u⁻¹ : Rˣ) = 1 := by rw [h, Units.mul_inv]
  LinearEquiv.ofLinearMap (LinearMap.transvection θ v) (LinearMap.transvection θ (-((u⁻¹ : Rˣ) : R) • v))
    (LinearMap.ext fun w => by
      simp only [LinearMap.comp_apply, LinearMap.transvection.apply, map_add, map_smul, LinearMap.id_apply]
      match_scalars
      · ring
      · linear_combination -θ w * hu)
    (LinearMap.ext fun w => by
      simp only [LinearMap.comp_apply, LinearMap.transvection.apply, map_add, map_smul, LinearMap.id_apply]
      match_scalars
      · ring
      · linear_combination -θ w * hu)

theorem oneAdd_apply (v w : V) (θ : Module.Dual R V) (u : Rˣ) (h : 1 + θ v = u) : oneAdd v θ u h w = w + θ w • v := rfl

variable [IsLocalRing R]

/-- Two covectors that have a unit as a value have a common vector where both are units. -/
theorem exists_common {α β : Module.Dual R V} (ha : ∃ v, IsUnit (α v)) (hb : ∃ v, IsUnit (β v)) : ∃ v, α v = 1 ∧ IsUnit (β v) := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := hb
  have : ∃ v, IsUnit (α v) ∧ IsUnit (β v) := by
    by_cases h1 : IsUnit (β a)
    · exact ⟨a, ha, h1⟩
    · by_cases h2 : IsUnit (α b)
      · exact ⟨b, h2, hb⟩
      · exact ⟨a + b, by rw [map_add]; exact unit_add ha h2, by rw [map_add, add_comm]; exact unit_add hb h1⟩
  obtain ⟨v, ⟨u, h1⟩, h2⟩ := this
  exact ⟨((u⁻¹ : Rˣ) : R) • v, by rw [map_smul, smul_eq_mul, ← h1, Units.inv_mul], by rw [map_smul, smul_eq_mul]; exact (Units.isUnit _).mul h2⟩

/-- **All pairs of a vector and a covector with the same value are equivalent**, if the covectors have a unit as a value and the vectors have a unit as
the value of some covector. -/
theorem exists_equiv {z z' : V} {ζ ζ' : Module.Dual R V} (hz : ∃ θ : Module.Dual R V, IsUnit (θ z)) (hz' : ∃ θ : Module.Dual R V, IsUnit (θ z'))
    (hζ : ∃ v, IsUnit (ζ v)) (hζ' : ∃ v, IsUnit (ζ' v)) (h : ζ z = ζ' z') : ∃ f : V ≃ₗ[R] V, f z' = z ∧ ∀ w, ζ (f w) = ζ' w := by
  obtain ⟨θ, h1, u, h2⟩ := exists_common (α := Module.Dual.eval R V z') (β := Module.Dual.eval R V z) hz' hz
  simp only [Module.Dual.eval_apply] at h1 h2
  let f := oneAdd (z - z') θ u (by rw [map_sub, h1, h2, add_sub_cancel])
  have hf : f z' = z := by rw [oneAdd_apply, h1, one_smul, add_sub_cancel]
  let ζ₁ : Module.Dual R V := ζ' ∘ₗ f.symm.toLinearMap
  have h3 : ζ₁ z = ζ z := by rw [h, ← hf]; simp [ζ₁]
  obtain ⟨v, h5, u', h6⟩ := exists_common (β := ζ₁) hζ (by obtain ⟨v, hv⟩ := hζ'; exact ⟨f v, by simpa [ζ₁] using hv⟩)
  refine ⟨f.trans (oneAdd v (ζ₁ - ζ) u' (by rw [LinearMap.sub_apply, h5, h6, add_sub_cancel])), ?_, fun w => ?_⟩
  · rw [LinearEquiv.trans_apply, hf, oneAdd_apply, LinearMap.sub_apply, h3, sub_self, zero_smul, add_zero]
  · rw [LinearEquiv.trans_apply, oneAdd_apply, map_add, map_smul, h5, LinearMap.sub_apply, smul_eq_mul, mul_one, add_sub_cancel]
    simp [ζ₁]

variable {k : ℕ} {z : Fin k → R} {ζ : Module.Dual R (Fin k → R)}

/-- A basis that has only one member outside the kernel of the covector, at a given place `a`. The vector is a member `m`, or a member `m` plus a
multiple of the member `a` by an element that is not a unit. -/
theorem exists_basis (hk : 2 ≤ k) (hz : ∃ θ : Module.Dual R (Fin k → R), IsUnit (θ z)) (hζ : ∃ v, IsUnit (ζ v)) (a : Fin k) :
    ∃ (f : (Fin k → R) ≃ₗ[R] (Fin k → R)) (m : Fin k) (e : R), f (Pi.single m 1 + e • Pi.single a 1) = z ∧ ¬ IsUnit e ∧ (m = a → e = 0) ∧
      (∀ i, i ≠ a → ζ (f (Pi.single i 1)) = 0) ∧ IsUnit (ζ (f (Pi.single a 1))) := by
  by_cases h : IsUnit (ζ z)
  · obtain ⟨f, h1, h2⟩ := exists_equiv (z' := Pi.single a 1) (ζ' := ζ z • LinearMap.proj a) hz ⟨LinearMap.proj a, by simp⟩ hζ
      ⟨Pi.single a 1, by simpa using h⟩ (by simp)
    exact ⟨f, a, 0, by rw [zero_smul, add_zero, h1], not_isUnit_zero, fun _ => rfl, fun i hi => by rw [h2]; simp [hi.symm], by rw [h2]; simpa using h⟩
  · have : Nontrivial (Fin k) := Fin.nontrivial_iff_two_le.2 hk
    obtain ⟨m, hm⟩ := exists_ne a
    obtain ⟨f, h1, h2⟩ := exists_equiv (z' := Pi.single m 1 + ζ z • Pi.single a 1) (ζ' := LinearMap.proj a) hz
      ⟨LinearMap.proj m, by simp [hm]⟩ hζ ⟨Pi.single a 1, by simp⟩ (by simp [hm.symm])
    exact ⟨f, m, ζ z, h1, h, fun e => absurd e hm, fun i hi => by rw [h2]; simp [hi.symm], by rw [h2]; simp⟩

/-- A basis with the vector at a given place and only one other member outside the kernel of the covector, also at a given place. -/
theorem exists_basis' (hz : ∃ θ : Module.Dual R (Fin k → R), IsUnit (θ z)) (hζ : ∃ v, IsUnit (ζ v)) {a n : Fin k} (hn : n ≠ a) :
    ∃ f : (Fin k → R) ≃ₗ[R] (Fin k → R), f (Pi.single a 1) = z ∧ ∀ i, i ≠ a → i ≠ n → ζ (f (Pi.single i 1)) = 0 := by
  obtain ⟨f, h1, h2⟩ := exists_equiv (z' := Pi.single a 1) (ζ' := ζ z • LinearMap.proj a + LinearMap.proj n) hz ⟨LinearMap.proj a, by simp⟩ hζ
    ⟨Pi.single n 1, by simp [hn.symm]⟩ (by simp [hn])
  exact ⟨f, h1, fun i hi hi' => by rw [h2]; simp [hi.symm, hi'.symm]⟩

end Pairs

end MathlibExt.GenericPoints
