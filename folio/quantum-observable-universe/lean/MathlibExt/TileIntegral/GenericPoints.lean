import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Order.Filter.Finite
import Mathlib.LinearAlgebra.Dual.Lemmas
import MathlibExt.TileIntegral.Elimination

/-!
# Generic points, and a vector and a covector in a good position

Over an infinite field a property of points is generic if it holds where some nonzero polynomial does not vanish. Finitely many generic properties
hold at a common point (`generic`, a filter). `exists_equiv` moves a nonzero vector and a nonzero covector to any other such pair with the same value.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.GenericPoints

variable {σ K : Type*} [Field K]

/-- The properties that hold where some nonzero polynomial does not vanish. -/
def generic (σ K : Type*) [Field K] : Filter (σ → K) where
  sets := {s | ∃ F : MvPolynomial σ K, F ≠ 0 ∧ ∀ x, MvPolynomial.eval x F ≠ 0 → x ∈ s}
  univ_sets := ⟨1, one_ne_zero, fun _ _ => trivial⟩
  sets_of_superset := fun ⟨F, h, h'⟩ hs => ⟨F, h, fun x hx => hs (h' x hx)⟩
  inter_sets := fun ⟨F, h, h'⟩ ⟨G, g, g'⟩ => ⟨F * G, mul_ne_zero h g, fun x hx => by
    rw [map_mul] at hx; exact ⟨h' x (left_ne_zero_of_mul hx), g' x (right_ne_zero_of_mul hx)⟩⟩

instance [Infinite K] : (generic σ K).NeBot := by
  refine ⟨fun h => ?_⟩
  obtain ⟨F, h1, h2⟩ : (∅ : Set (σ → K)) ∈ generic σ K := by rw [h]; trivial
  exact h1 (MvPolynomial.funext fun x => by rw [map_zero]; by_contra hx; exact h2 x hx)

/-- The function `f` is given on the set `S` by a polynomial. -/
def PolyOn (S : Set (σ → K)) (f : (σ → K) → K) : Prop := ∃ F : MvPolynomial σ K, ∀ x ∈ S, MvPolynomial.eval x F = f x

namespace PolyOn

variable {S : Set (σ → K)} {f g : (σ → K) → K}

theorem const (c : K) : PolyOn S fun _ => c := ⟨MvPolynomial.C c, fun x _ => by simp⟩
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
theorem sum {ι : Type*} (s : Finset ι) {f : ι → (σ → K) → K} (h : ∀ i ∈ s, PolyOn S (f i)) : PolyOn S fun x => ∑ i ∈ s, f i x := by
  choose F hF using fun i : s => h i i.2
  exact ⟨∑ i : s, F i, fun x hx => by
    rw [map_sum]; exact (sum_congr rfl fun i _ => hF i x hx).trans (s.sum_coe_sort fun i => f i x)⟩
theorem prod {ι : Type*} (s : Finset ι) {f : ι → (σ → K) → K} (h : ∀ i ∈ s, PolyOn S (f i)) : PolyOn S fun x => ∏ i ∈ s, f i x := by
  choose F hF using fun i : s => h i i.2
  exact ⟨∏ i : s, F i, fun x hx => by
    rw [map_prod]; exact (prod_congr rfl fun i _ => hF i x hx).trans (s.prod_coe_sort fun i => f i x)⟩
theorem congr (hf : PolyOn S f) (h : ∀ x ∈ S, f x = g x) : PolyOn S g := by
  obtain ⟨F, hF⟩ := hf
  exact ⟨F, fun x hx => (hF x hx).trans (h x hx)⟩
theorem mono {T : Set (σ → K)} (hf : PolyOn T f) (h : S ⊆ T) : PolyOn S f := by
  obtain ⟨F, hF⟩ := hf
  exact ⟨F, fun x hx => hF x (h hx)⟩

/-- A leading minor is a polynomial in the coefficients. -/
theorem lead {g : (σ → K) → ℕ → ℕ → K} {a : ℕ} (h : ∀ i < a, ∀ j < a, PolyOn S fun x => g x i j) :
    PolyOn S fun x => Elimination.lead (g x) a := by
  refine sum _ fun π _ => ?_
  have := (const (S := S) (((Equiv.Perm.sign π : ℤˣ) : ℤ) : K)).mul (prod univ fun i _ => h (π i) (π i).2 i i.2)
  refine this.congr fun x _ => ?_
  rw [Units.smul_def, zsmul_eq_mul]

/-- **A polynomial that is not zero at one point of a generic set is not zero at a generic point.** -/
theorem eventually_ne (hf : PolyOn S f) (hS : S ∈ generic σ K) {x : σ → K} (hx : x ∈ S) (h : f x ≠ 0) : ∀ᶠ y in generic σ K, f y ≠ 0 := by
  obtain ⟨F, hF⟩ := hf
  have : ∀ᶠ y in generic σ K, MvPolynomial.eval y F ≠ 0 :=
    ⟨F, fun e => h (by rw [← hF x hx, e, map_zero]), fun _ hy => hy⟩
  filter_upwards [hS, this] with y h1 h2
  rwa [← hF y h1]

end PolyOn

/-! ## A vector and a covector -/

section Pairs

variable {V : Type*} [AddCommGroup V] [Module K V]

/-- The invertible map `1 + v θ`. -/
def oneAdd (v : V) (θ : Module.Dual K V) (h : 1 + θ v ≠ 0) : V ≃ₗ[K] V :=
  LinearEquiv.ofLinearMap (LinearMap.transvection θ v) (LinearMap.transvection θ (-(1 + θ v)⁻¹ • v))
    (LinearMap.ext fun w => by
      simp only [LinearMap.comp_apply, LinearMap.transvection.apply, map_add, map_smul, LinearMap.id_apply]
      have hu := mul_inv_cancel₀ h
      match_scalars
      · ring
      · linear_combination -θ w * hu)
    (LinearMap.ext fun w => by
      simp only [LinearMap.comp_apply, LinearMap.transvection.apply, map_add, map_smul, LinearMap.id_apply]
      have hu := mul_inv_cancel₀ h
      match_scalars
      · ring
      · linear_combination -θ w * hu)

theorem oneAdd_apply (v w : V) (θ : Module.Dual K V) (h : 1 + θ v ≠ 0) : oneAdd v θ h w = w + θ w • v := rfl

/-- Two nonzero covectors have a common vector where both are not zero. -/
theorem exists_common {α β : Module.Dual K V} (ha : α ≠ 0) (hb : β ≠ 0) : ∃ v, α v = 1 ∧ β v ≠ 0 := by
  obtain ⟨a, ha⟩ : ∃ a, α a ≠ 0 := by by_contra h; push Not at h; exact ha (LinearMap.ext h)
  obtain ⟨b, hb⟩ : ∃ b, β b ≠ 0 := by by_contra h; push Not at h; exact hb (LinearMap.ext h)
  have : ∃ v, α v ≠ 0 ∧ β v ≠ 0 := by
    by_cases h1 : β a = 0
    · by_cases h2 : α b = 0
      · exact ⟨a + b, by rwa [map_add, h2, add_zero], by rwa [map_add, h1, zero_add]⟩
      · exact ⟨b, h2, hb⟩
    · exact ⟨a, ha, h1⟩
  obtain ⟨v, h1, h2⟩ := this
  exact ⟨(α v)⁻¹ • v, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ h1], by rw [map_smul, smul_eq_mul]; exact mul_ne_zero (inv_ne_zero h1) h2⟩

/-- **All pairs of a nonzero vector and a nonzero covector with the same value are equivalent.** -/
theorem exists_equiv {z z' : V} {ζ ζ' : Module.Dual K V} (hz : z ≠ 0) (hz' : z' ≠ 0) (hζ : ζ ≠ 0) (hζ' : ζ' ≠ 0) (h : ζ z = ζ' z') :
    ∃ f : V ≃ₗ[K] V, f z' = z ∧ ∀ w, ζ (f w) = ζ' w := by
  have ne : ∀ {u : V}, u ≠ 0 → Module.Dual.eval K V u ≠ 0 := fun {u} hu e =>
    hu ((Module.forall_dual_apply_eq_zero_iff K u).1 fun φ => LinearMap.congr_fun e φ)
  obtain ⟨θ, h1, h2⟩ := exists_common (ne hz') (ne hz)
  simp only [Module.Dual.eval_apply] at h1 h2
  have u : 1 + θ (z - z') ≠ 0 := by rwa [map_sub, h1, add_sub_cancel]
  let f := oneAdd (z - z') θ u
  have hf : f z' = z := by rw [oneAdd_apply, h1, one_smul, add_sub_cancel]
  let ζ₁ : Module.Dual K V := ζ' ∘ₗ f.symm.toLinearMap
  have h3 : ζ₁ z = ζ z := by rw [h, ← hf]; simp [ζ₁]
  have h4 : ζ₁ ≠ 0 := fun e => hζ' (LinearMap.ext fun w => by simpa [ζ₁] using LinearMap.congr_fun e (f w))
  obtain ⟨v, h5, h6⟩ := exists_common hζ h4
  have u' : 1 + (ζ₁ - ζ) v ≠ 0 := by rwa [LinearMap.sub_apply, h5, add_sub_cancel]
  refine ⟨f.trans (oneAdd v (ζ₁ - ζ) u'), ?_, fun w => ?_⟩
  · rw [LinearEquiv.trans_apply, hf, oneAdd_apply, LinearMap.sub_apply, h3, sub_self, zero_smul, add_zero]
  · rw [LinearEquiv.trans_apply, oneAdd_apply, map_add, map_smul, h5, LinearMap.sub_apply, smul_eq_mul, mul_one, add_sub_cancel]
    simp [ζ₁]

variable {k : ℕ} {z : Fin k → K} {ζ : Module.Dual K (Fin k → K)}

/-- A basis that contains the vector and has only one member outside the kernel of the covector, at a given place. -/
theorem exists_basis (hk : 2 ≤ k) (hz : z ≠ 0) (hζ : ζ ≠ 0) (a : Fin k) :
    ∃ (f : (Fin k → K) ≃ₗ[K] (Fin k → K)) (m : Fin k), f (Pi.single m 1) = z ∧ (∀ i, i ≠ a → ζ (f (Pi.single i 1)) = 0) ∧ ζ (f (Pi.single a 1)) ≠ 0 := by
  have hs : ∀ m : Fin k, (Pi.single m 1 : Fin k → K) ≠ 0 := fun m e => one_ne_zero (α := K) (by simpa using congrFun e m)
  have hp : ∀ c : K, c ≠ 0 → (c • LinearMap.proj a : Module.Dual K (Fin k → K)) ≠ 0 := fun c hc e => hc (by simpa using LinearMap.congr_fun e (Pi.single a 1))
  by_cases h : ζ z = 0
  · have : Nontrivial (Fin k) := Fin.nontrivial_iff_two_le.2 hk
    obtain ⟨m, hm⟩ := exists_ne a
    obtain ⟨f, h1, h2⟩ := exists_equiv hz (hs m) hζ (hp 1 one_ne_zero) (by simp [h, hm.symm])
    exact ⟨f, m, h1, fun i hi => by rw [h2]; simp [hi.symm], by rw [h2]; simp⟩
  · obtain ⟨f, h1, h2⟩ := exists_equiv hz (hs a) hζ (hp _ h) (by simp)
    exact ⟨f, a, h1, fun i hi => by rw [h2]; simp [hi.symm], by rw [h2]; simpa using h⟩

/-- A basis with the vector at a given place and only one other member outside the kernel of the covector, also at a given place. -/
theorem exists_basis' (hz : z ≠ 0) (hζ : ζ ≠ 0) {a n : Fin k} (hn : n ≠ a) :
    ∃ f : (Fin k → K) ≃ₗ[K] (Fin k → K), f (Pi.single a 1) = z ∧ ∀ i, i ≠ a → i ≠ n → ζ (f (Pi.single i 1)) = 0 := by
  have hs : ∀ m : Fin k, (Pi.single m 1 : Fin k → K) ≠ 0 := fun m e => one_ne_zero (α := K) (by simpa using congrFun e m)
  have hp : ∀ (b : Fin k) (c : K), c ≠ 0 → (c • LinearMap.proj b : Module.Dual K (Fin k → K)) ≠ 0 := fun b c hc e => hc (by simpa using LinearMap.congr_fun e (Pi.single b 1))
  by_cases h : ζ z = 0
  · obtain ⟨f, h1, h2⟩ := exists_equiv hz (hs a) hζ (hp n 1 one_ne_zero) (by simp [h, hn])
    exact ⟨f, h1, fun i _ hi => by rw [h2]; simp [hi.symm]⟩
  · obtain ⟨f, h1, h2⟩ := exists_equiv hz (hs a) hζ (hp a _ h) (by simp)
    exact ⟨f, h1, fun i hi _ => by rw [h2]; simp [hi.symm]⟩

end Pairs

end MathlibExt.GenericPoints
