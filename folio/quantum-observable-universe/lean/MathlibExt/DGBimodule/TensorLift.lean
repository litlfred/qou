import Mathlib.Order.Filter.AtTopBot.Finite
import MathlibExt.DGBimodule.TensorFamily

/-!
# Lifting families to maps into a tensor product

`normT` sends an element of `X ⊗ Y` to `X₁ ⊗ Y₁`, where `X₁` and `Y₁` are `X` and `Y` with the degree one elements set equal
to `1`.

* `exists_pow_of_normT`: an element with all components zero is killed by a power of the degree one elements.
* `exists_normT`: every element of `X₁ ⊗ Y₁` lifts, after a twist by the automorphism that compares the two ways to
  normalise a degree.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

/-- The weight that selects degree zero. -/
def dlt (R : Type u) [CommRing R] (j : ℤ) : R := if j = 0 then 1 else 0

section Weight

variable {R S T : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : ℤ → Submodule R S}
  {𝒯 : ℤ → Submodule R T}

theorem wt_dlt {Y : BiCpx 𝒮 𝒯} {g : ℤ} {i : ℤ × ℤ} {y : Y.X} (hy : y ∈ Y.gr i) :
    wt Y (dlt R) g y = if i.2 = g then y else 0 := by
  rw [wt_apply _ hy, dlt]
  by_cases h : i.2 = g
  · rw [if_pos (by omega), if_pos h, one_smul]
  · rw [if_neg (by omega), if_neg h, zero_smul]

theorem wt_dlt_int {Y : BiCpx 𝒮 𝒯} {g b : ℤ} {y : Y.X} (hy : y ∈ Y.intGr b) :
    wt Y (dlt R) g y = if b = g then y else 0 := by
  refine Y.intGr_induction (p := fun y => wt Y (dlt R) g y = if b = g then y else 0) (by simp) (fun x y hx hy => ?_)
    (fun q x hx => wt_dlt hx) hy
  beta_reduce
  rw [map_add, hx, hy]; split_ifs
  · rfl
  · exact add_zero 0

/-- An element is the sum of its components. -/
theorem exists_sum_wt {Y : BiCpx 𝒮 𝒯} (y : Y.X) :
    ∃ F : Finset ℤ, ∀ F' : Finset ℤ, F ⊆ F' → ∑ b ∈ F', wt Y (dlt R) b y = y := by
  classical
  refine induction Y.internal (p := fun y => ∃ F : Finset ℤ, ∀ F' : Finset ℤ, F ⊆ F' → ∑ b ∈ F', wt Y (dlt R) b y = y)
    ⟨∅, fun F' _ => by simp⟩ ?_ (fun i y hy => ⟨{i.2}, fun F' hF => ?_⟩) y
  · rintro x y ⟨F, hF⟩ ⟨F', hF'⟩
    exact ⟨F ∪ F', fun G hG => by
      simp only [map_add, Finset.sum_add_distrib]
      rw [hF G (Finset.union_subset_left hG), hF' G (Finset.union_subset_right hG)]⟩
  · simp only [wt_dlt hy]
    rw [Finset.sum_ite_eq, if_pos (hF (Finset.mem_singleton_self _))]

end Weight

section Lift

variable {R S T A B S' T' A' B' : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] [Ring A'] [Algebra R A'] [Ring B'] [Algebra R B']
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A} {ℬ : Unit → Submodule R B}
  {𝒮' : ℤ → Submodule R S'} {𝒯' : ℤ → Submodule R T'} {𝒜' : Unit → Submodule R A'} {ℬ' : Unit → Submodule R B'}
  {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {s' : S'} {t' : T'} {πS' : S' →ₐ[R] A'} {πT' : T' →ₐ[R] B'}
  {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {X₁ : BiCpx 𝒜 ℬ'} {Y₁ : BiCpx 𝒜' ℬ} {κ : ℤ → X.X →ₗ[R] X₁.X} {κ' : ℤ → Y.X →ₗ[R] Y₁.X}

/-- The component of an element of `X ⊗ Y` of degree `b` in `Y`. -/
def comp2 (X : BiCpx 𝒮 𝒯') (Y : BiCpx 𝒮' 𝒯) (b : ℤ) : TenX X Y →ₗ[R] TenX X Y := tmap LinearMap.id (wt Y (dlt R) b)

theorem exists_sum_comp2 (z : TenX X Y) :
    ∃ F : Finset ℤ, ∀ F' : Finset ℤ, F ⊆ F' → ∑ b ∈ F', comp2 X Y b z = z := by
  classical
  refine ten_induction (p := fun z => ∃ F : Finset ℤ, ∀ F' : Finset ℤ, F ⊆ F' → ∑ b ∈ F', comp2 X Y b z = z)
    ⟨∅, fun F' _ => by simp⟩ (fun x y => ?_) ?_ z
  · obtain ⟨F, hF⟩ := exists_sum_wt y
    exact ⟨F, fun F' h => (TensorProduct.tmul_sum x _ _).symm.trans (congrArg (tn x) (hF F' h))⟩
  · rintro x y ⟨F, hF⟩ ⟨F', hF'⟩
    exact ⟨F ∪ F', fun G hG => by
      simp only [map_add, Finset.sum_add_distrib]
      rw [hF G (Finset.union_subset_left hG), hF' G (Finset.union_subset_right hG)]⟩

/-- The product of the actions of all four elements of degree one, to the power `l`. -/
def stst (s : S) (t' : T') (s' : S') (t : T) (X : BiCpx 𝒮 𝒯') (Y : BiCpx 𝒮' 𝒯) (l : ℕ) : TenX X Y →ₗ[R] TenX X Y :=
  tmap (Dehom.st X s t' ^ l) (Dehom.st Y s' t ^ l)

variable (hκ : IsNormal s t' πS πT' X X₁ κ) (hκ' : IsNormal t s' πT πS' Y.swap Y₁.swap κ')
include hκ hκ'

/-- **An element with all components zero at `s = t = 1` is torsion.** -/
theorem exists_pow_of_normT [Module.Flat R X₁.X] [Module.Flat R Y.X] (n : ℤ) {j : ℤ × ℤ} {z : TenX X Y} (hz : z ∈ tenGr X Y j)
    (h0 : ∀ g, normT κ κ' (dlt R) n g z = 0) : ∃ l₀ : ℕ, ∀ l ≥ l₀, stst s t' s' t X Y l z = 0 := by
  have key : ∀ b, ∃ l₀ : ℕ, ∀ l ≥ l₀, stst s t' s' t X Y l (comp2 X Y b z) = 0 := fun b => by
    let ι : X.intGr (j.2 - b) →ₗ[R] X.X := (X.intGr (j.2 - b)).subtype
    let ι' : Y.intGr b →ₗ[R] Y.X := (Y.intGr b).subtype
    let J : X.intGr (j.2 - b) ⊗[R] Y.intGr b →ₗ[R] TenX X Y := TensorProduct.map ι ι'
    have h1 : comp2 X Y b z ∈ LinearMap.range J := tenGr_induction (f := comp2 X Y b) (fun a c hac x hx y hy => by
      change tn x (wt Y (dlt R) b y) ∈ _
      rw [wt_dlt hy]
      split_ifs with h
      · subst h
        have : a.2 = j.2 - c.2 := by rw [← hac]; exact (add_sub_cancel_right _ _).symm
        exact ⟨(⟨x, by rw [← this]; exact BiCpx.mem_intGr (p := a.1) hx⟩ : X.intGr _) ⊗ₜ
          (⟨y, BiCpx.mem_intGr (p := c.1) hy⟩ : Y.intGr _), rfl⟩
      · rw [tn_zero]; exact zero_mem _) hz
    obtain ⟨w, hw⟩ := h1
    have h2 : TensorProduct.map (κ n ∘ₗ ι) (κ' n ∘ₗ ι') w = 0 := by
      have : normT κ κ' (dlt R) n b z = TensorProduct.map (κ n) (κ' n) (comp2 X Y b z) :=
        LinearMap.congr_fun (ten_ext (f := normT κ κ' (dlt R) n b)
          (g := (TensorProduct.map (κ n) (κ' n) : TenX X Y →ₗ[R] TenX X₁ Y₁) ∘ₗ comp2 X Y b) fun x y => rfl) z
      rw [h0, ← hw] at this
      rw [this, TensorProduct.map_comp]; rfl
    obtain ⟨l₀, hl⟩ := exists_pow_tensor_eq_zero (ι := ι) (ι' := ι') (τ := Dehom.st X s t') (τ' := Dehom.st Y s' t)
      (fun x hx => hκ.zero n _ x.1 x.2 hx) (fun y hy => by
        obtain ⟨k, hk⟩ := hκ'.zero n b y.1 y.2 hy
        refine ⟨k, ?_⟩
        rw [st_pow_eq] at hk ⊢
        exact (smul_comm _ _ _).trans hk) w h2
    refine ⟨l₀, fun l hl' => ?_⟩
    rw [← hw]
    have := hl l hl'
    rw [TensorProduct.map_comp] at this; exact this
  choose l₀ hl using key
  obtain ⟨F, hF⟩ := exists_sum_comp2 z
  refine ⟨F.sup l₀, fun l hl' => ?_⟩
  rw [← hF F subset_rfl, map_sum]
  exact Finset.sum_eq_zero fun b hb => hl b l (le_trans (Finset.le_sup hb) hl')

open Filter in
/-- **Every element lifts, after a twist.** The maps `ρ` and `ρ'` compare `κ n` with `κ (n + 1)`. -/
theorem exists_normT {ρ : X₁.X →ₗ[R] X₁.X} {ρ' : Y₁.X →ₗ[R] Y₁.X} (hρ : ∀ n x, ρ (κ n x) = κ (n + 1) x)
    (hρ' : ∀ n y, ρ' (κ' n y) = κ' (n + 1) y) (g k p : ℤ) {u : TenX X₁ Y₁} (hu : u ∈ tenGr X₁ Y₁ (p, ())) :
    ∀ᶠ j : ℕ in atTop, ∀ᶠ n : ℤ in atTop, ∃ z ∈ tenGr X Y (p, g + 2 * n), ∀ k', normT κ κ' (dlt R) n (k' + n) z =
      if k' = k then tmap (ρ ^ j) (ρ' ^ j) u else 0 := by
  have hpow : ∀ (j : ℕ) n x, (ρ ^ j) (κ (n - j) x) = κ n x := fun j => by
    induction j with
    | zero => intro n x; rw [pow_zero, Nat.cast_zero, sub_zero]; rfl
    | succ j ih =>
      intro n x
      rw [pow_succ, Module.End.mul_apply, hρ, Nat.cast_succ, show n - (j + 1 : ℤ) + 1 = n - j by ring, ih]
  have hpow' : ∀ (j : ℕ) n x, (ρ' ^ j) (κ' (n - j) x) = κ' n x := fun j => by
    induction j with
    | zero => intro n x; rw [pow_zero, Nat.cast_zero, sub_zero]; rfl
    | succ j ih =>
      intro n x
      rw [pow_succ, Module.End.mul_apply, hρ', Nat.cast_succ, show n - (j + 1 : ℤ) + 1 = n - j by ring, ih]
  refine Submodule.span_induction (p := fun u _ => ∀ᶠ j : ℕ in atTop, ∀ᶠ n : ℤ in atTop, ∃ z ∈ tenGr X Y (p, g + 2 * n),
    ∀ k', normT κ κ' (dlt R) n (k' + n) z = if k' = k then tmap (ρ ^ j) (ρ' ^ j) u else 0) ?_ ?_ ?_ ?_ hu
  · rintro _ ⟨a, c, hac, x₁, hx₁, y₁, hy₁, rfl⟩
    obtain ⟨N₁, h1⟩ := hκ.surj a.1 x₁ hx₁
    obtain ⟨N₂, h2⟩ := hκ'.surj c.1 y₁ hy₁
    filter_upwards [eventually_ge_atTop (|N₁ - (g - k)| + |N₂ - k|).toNat] with j hj
    filter_upwards [eventually_ge_atTop (|N₁| + |N₂| + j)] with n hn
    have b1 := le_abs_self (N₁ - (g - k)); have b2 := le_abs_self (N₂ - k)
    have b3 := abs_nonneg (N₁ - (g - k)); have b4 := abs_nonneg (N₂ - k)
    have b5 := le_abs_self N₁; have b6 := le_abs_self N₂; have b7 := abs_nonneg N₁; have b8 := abs_nonneg N₂
    obtain ⟨x, hx, hx'⟩ := h1 (n - j) (g - k + n) (by omega) (by omega)
    obtain ⟨(y : Y.X), hy, hy'⟩ := h2 (n - j) (k + n) (by omega) (by omega)
    refine ⟨tn x y, tn_mem (i := (a.1, g - k + n)) (j := (c.1, k + n)) (Prod.ext (show a.1 + c.1 = p from (Prod.ext_iff.1 hac).1)
      (show g - k + n + (k + n) = g + 2 * n by ring)) hx hy, fun k' => ?_⟩
    rw [normT_tn, wt_dlt (Y := Y) (i := (c.1, k + n)) hy]
    by_cases h : k' = k
    · subst h
      rw [if_pos rfl, if_pos rfl]
      change _ = tn ((ρ ^ j) x₁) ((ρ' ^ j) y₁)
      have hy'' : κ' (n - j) y = y₁ := hy'
      rw [← hpow j n x, hx', ← hpow' j n y, hy'']
    · rw [if_neg (by change ¬ k + n = k' + n; omega), if_neg h, map_zero, tn_zero]
  · filter_upwards with j
    filter_upwards with n
    exact ⟨0, zero_mem _, fun k' => by rw [map_zero, map_zero, ite_self]⟩
  · intro u v _ _ hu hv
    filter_upwards [hu, hv] with j hu hv
    filter_upwards [hu, hv] with n ⟨z, hz, h⟩ ⟨z', hz', h'⟩
    refine ⟨z + z', add_mem hz hz', fun k' => ?_⟩
    rw [map_add, h, h', map_add]; split_ifs
    · rfl
    · exact add_zero 0
  · intro r u _ hu
    filter_upwards [hu] with j hu
    filter_upwards [hu] with n ⟨z, hz, h⟩
    refine ⟨r • z, Submodule.smul_mem _ r hz, fun k' => ?_⟩
    rw [map_smul, h, map_smul]; split_ifs
    · rfl
    · exact smul_zero r

end Lift

end MathlibExt.DGBimodule
