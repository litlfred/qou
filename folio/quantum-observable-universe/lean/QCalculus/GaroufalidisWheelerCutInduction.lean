import QCalculus.GaroufalidisWheelerModularCocycle
import QCalculus.GaroufalidisWheelerSlash
import Mathlib.Tactic.LinearCombination

/-!
# The reduction behind Garoufalidis–Wheeler, Theorem 1.2(c)

-- Ref: [garoufalidis-wheeler-modular] §2.4, steps 2–4, pp. 18–20.

Two algebraic facts, with no analysis.

* `cocycle_T_zpow_mul`: a cocycle that is trivial at `T` does not change when `γ` is multiplied on
  the left by a power of `T`. This holds for any group acting on a set.
* `cut_induction`: every `γ ∈ SL(2, ℤ)`, except those with lower row `(0, −1)`, is reached from `1`
  by left multiplication by powers of `T` and by steps `γ' ↦ S^ε γ'`, `ε = ±1`, in which the lower
  left entries of `γ'` and `S^ε γ'` have the sign `ε` (the first may be `0`). Changing `γ` by a power
  of `T` puts its upper left entry in `(−|c|, 0]`; then `S^{−ε} γ` has a smaller lower left entry.
  The paper writes this with negative continued fractions.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open scoped MatrixGroups

section Cocycle

variable {G X A : Type*} [Group G] [Monoid A] {act : G → X → X} {dom : X → Prop} {Ω : G → X → A}
  {t : G}

/-- A cocycle that is trivial at `t` is trivial at every power of `t`. -/
theorem cocycle_zpow (hd : ∀ g x, dom x → dom (act g x))
    (hc : ∀ a b x, dom x → Ω (a * b) x = Ω a (act b x) * Ω b x) (ht : ∀ x, dom x → Ω t x = 1)
    (n : ℤ) : ∀ x, dom x → Ω (t ^ n) x = 1 := by
  have h1 : ∀ x, dom x → Ω 1 x = 1 := fun x hx => by
    have h := hc t 1 x hx
    rwa [mul_one, ht _ (hd 1 x hx), ht x hx, one_mul, eq_comm] at h
  induction n using Int.induction_on with
  | zero => simpa using h1
  | succ n ih =>
    intro x hx
    rw [zpow_add_one, hc _ _ _ hx, ht x hx, mul_one]; exact ih _ (hd _ _ hx)
  | pred n ih =>
    intro x hx
    have h := hc t (t ^ (-(n : ℤ) - 1)) x hx
    rw [ht _ (hd _ _ hx), one_mul, ← zpow_one_add, show (1 : ℤ) + (-n - 1) = -n by ring,
      ih x hx] at h
    exact h.symm

/-- Left multiplication by a power of `t` does not change such a cocycle. -/
theorem cocycle_zpow_mul (hd : ∀ g x, dom x → dom (act g x))
    (hc : ∀ a b x, dom x → Ω (a * b) x = Ω a (act b x) * Ω b x) (ht : ∀ x, dom x → Ω t x = 1)
    (n : ℤ) (g : G) (x : X) (hx : dom x) : Ω (t ^ n * g) x = Ω g x := by
  rw [hc _ _ _ hx, cocycle_zpow hd hc ht n _ (hd _ _ hx), one_mul]

end Cocycle

/-- The entries of a product in `SL(2, ℤ)`. -/
theorem mul_entry (a b : SL(2, ℤ)) (i j : Fin 2) :
    (a * b) i j = a i 0 * b 0 j + a i 1 * b 1 j := by
  have h : (a * b) i j = ∑ k, a i k * b k j := rfl
  rw [h, Fin.sum_univ_two]

theorem S_entries : ModularGroup.S 0 0 = 0 ∧ ModularGroup.S 0 1 = -1 ∧ ModularGroup.S 1 0 = 1 ∧
    ModularGroup.S 1 1 = 0 := ⟨rfl, rfl, rfl, rfl⟩

theorem S_inv_entries : ModularGroup.S⁻¹ 0 0 = 0 ∧ ModularGroup.S⁻¹ 0 1 = 1 ∧
    ModularGroup.S⁻¹ 1 0 = -1 ∧ ModularGroup.S⁻¹ 1 1 = 0 := by decide

theorem T_zpow_entries (n : ℤ) : (ModularGroup.T ^ n) 0 0 = 1 ∧ (ModularGroup.T ^ n) 0 1 = n ∧
    (ModularGroup.T ^ n) 1 0 = 0 ∧ (ModularGroup.T ^ n) 1 1 = 1 := by
  rw [ModularGroup.coe_T_zpow]; exact ⟨rfl, rfl, rfl, rfl⟩

/-- An element with lower row `(0, 1)` is a power of `T`. -/
theorem eq_T_zpow {γ : SL(2, ℤ)} (h0 : γ 1 0 = 0) (h1 : γ 1 1 = 1) :
    γ = ModularGroup.T ^ (γ 0 1) := by
  have hdet := entries_det γ
  rw [h0, h1] at hdet
  obtain ⟨t1, t2, t3, t4⟩ := T_zpow_entries (γ 0 1)
  ext i j
  fin_cases i <;> fin_cases j
  exacts [(by linarith : γ 0 0 = 1).trans t1.symm, t2.symm, h0.trans t3.symm, h1.trans t4.symm]

/-- `α = S^ε` with `ε = ±1`. -/
def IsSignedS (ε : ℤ) (α : SL(2, ℤ)) : Prop :=
  (α = ModularGroup.S ∧ ε = 1) ∨ (α = ModularGroup.S⁻¹ ∧ ε = -1)

/-- The lower row of `S^ε γ` is `ε` times the upper row of `γ`. -/
theorem IsSignedS.lower {ε : ℤ} {α : SL(2, ℤ)} (h : IsSignedS ε α) (γ : SL(2, ℤ)) (j : Fin 2) :
    (α * γ) 1 j = ε * γ 0 j := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [mul_entry, S_entries.2.2.1, S_entries.2.2.2]; ring
  · rw [mul_entry, S_inv_entries.2.2.1, S_inv_entries.2.2.2]; ring

/-- **The induction.** A property of `SL(2, ℤ)` that holds at `1`, is invariant under left
multiplication by powers of `T`, and passes from `γ` to `S^ε γ` when the lower left entries have
sign `ε`, holds at every `γ` whose lower row is not `(0, −1)`. -/
theorem cut_induction {E : SL(2, ℤ) → Prop} (h1 : E 1)
    (hT : ∀ (n : ℤ) γ, E γ → E (ModularGroup.T ^ n * γ))
    (hS : ∀ (ε : ℤ) (α γ : SL(2, ℤ)), IsSignedS ε α → E γ → 0 ≤ ε * γ 1 0 →
      0 < ε * (α * γ) 1 0 → (γ 1 0 = 0 → γ 1 1 = 1) → E (α * γ)) :
    ∀ γ : SL(2, ℤ), (γ 1 0 = 0 → γ 1 1 = 1) → E γ := by
  suffices H : ∀ (n : ℕ) (γ : SL(2, ℤ)), (γ 1 0).natAbs = n → (γ 1 0 = 0 → γ 1 1 = 1) → E γ from
    fun γ h => H _ γ rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro γ hn h0
  by_cases hc : γ 1 0 = 0
  · rw [eq_T_zpow hc (h0 hc), ← mul_one (ModularGroup.T ^ _)]; exact hT _ _ h1
  -- the upper left entry becomes `−m`, `0 ≤ m < |c|`
  set k := (-γ 0 0) / γ 1 0
  set m := (-γ 0 0) % γ 1 0 with hm
  have hm0 : 0 ≤ m := Int.emod_nonneg _ hc
  have hmc : m < |γ 1 0| := Int.emod_lt_abs _ hc
  set δ := ModularGroup.T ^ k * γ with hδ
  obtain ⟨t1, t2, t3, t4⟩ := T_zpow_entries k
  have d00 : δ 0 0 = -m := by
    rw [hδ, mul_entry, t1, t2]; linear_combination Int.emod_add_mul_ediv (-γ 0 0) (γ 1 0)
  have d10 : δ 1 0 = γ 1 0 := by rw [hδ, mul_entry, t3, t4]; ring
  have hγ : γ = ModularGroup.T ^ (-k) * δ := by rw [hδ, zpow_neg, inv_mul_cancel_left]
  rw [hγ]; refine hT _ _ ?_
  have hdet := entries_det δ
  rw [d00, d10] at hdet
  -- one step, for the sign of `c`
  have step : ∀ (ε : ℤ) (α β : SL(2, ℤ)), IsSignedS ε α → α * β = 1 →
      (∀ j, (β * δ) 1 j = -ε * δ 0 j) → 0 < ε * γ 1 0 → ε * ε = 1 → E δ := by
    intro ε α β hα hαβ hlow hpos hεε
    have hprod : α * (β * δ) = δ := by rw [← mul_assoc, hαβ, one_mul]
    have habs : |γ 1 0| = ε * γ 1 0 := by
      rw [← abs_of_pos hpos, abs_mul,
        show |ε| = 1 from by rcases hα with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> rfl, one_mul]
    have e10 : (β * δ) 1 0 = ε * m := by rw [hlow, d00]; ring
    have hrow : (β * δ) 1 0 = 0 → (β * δ) 1 1 = 1 := by
      intro h
      have hm' : m = 0 := by
        have : ε * (ε * m) = 0 := by rw [← e10, h, mul_zero]
        rwa [← mul_assoc, hεε, one_mul] at this
      rw [hm', neg_zero, zero_mul, zero_sub] at hdet
      -- `−δ₀₁ c = 1` with `ε c > 0` gives `c = ε`
      have h2 : (ε * γ 1 0) * (-(ε * δ 0 1)) = 1 := by
        linear_combination hdet - δ 0 1 * γ 1 0 * hεε
      have h3 := Int.eq_one_or_neg_one_of_mul_eq_one' h2
      rw [hlow]
      rcases h3 with ⟨-, h⟩ | ⟨h, -⟩
      · linarith
      · omega
    have hE : E (β * δ) := by
      refine ih _ ?_ _ rfl hrow
      rw [← hn, e10, Int.natAbs_mul,
        show ε.natAbs = 1 from by rcases hα with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> rfl, one_mul]
      rw [Int.abs_eq_natAbs] at hmc; omega
    have := hS ε α (β * δ) hα hE (by rw [e10, ← mul_assoc, hεε, one_mul]; exact hm0)
      (by rw [hprod, d10]; exact hpos) hrow
    rwa [hprod] at this
  rcases lt_or_gt_of_ne hc with hneg | hpos
  · refine step (-1) ModularGroup.S⁻¹ ModularGroup.S (Or.inr ⟨rfl, rfl⟩) (inv_mul_cancel _)
      (fun j => ?_) (by linarith) (by norm_num)
    rw [mul_entry, S_entries.2.2.1, S_entries.2.2.2]; ring
  · refine step 1 ModularGroup.S ModularGroup.S⁻¹ (Or.inl ⟨rfl, rfl⟩) (mul_inv_cancel _)
      (fun j => ?_) (by linarith) (by norm_num)
    rw [mul_entry, S_inv_entries.2.2.1, S_inv_entries.2.2.2]; ring

/-- In one step of the induction, `γ₀₀ j_γ = (ε γ₁₀) j_{S^ε γ} + 1`. -/
theorem jfac_step {R : Type*} [CommRing R] {ε : ℤ} {α : SL(2, ℤ)} (h : IsSignedS ε α)
    (γ : SL(2, ℤ)) (τ : R) :
    (γ 0 0 : R) * jfac γ τ = ((ε * γ 1 0 : ℤ) : R) * jfac (α * γ) τ + 1 := by
  have hdet : ((γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 : ℤ) : R) = 1 := by rw [entries_det]; simp
  have hεε : ((ε * ε : ℤ) : R) = 1 := by rcases h with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> simp
  simp only [jfac, h.lower]
  push_cast at hdet hεε ⊢
  linear_combination hdet - (γ 1 0 : R) * ((γ 0 0 : R) * τ + (γ 0 1 : R)) * hεε

/-- **Theorem 1.2(c), the algebra.** Points `x : X` with an action of `SL(2, ℤ)`, a cocycle `Ω` on
an invariant set `dom` with `Ω_T = 1`, a region `cut γ` for each `γ`, and a local regularity
property `R` that passes to products and to compositions with the action. If `Ω_S` agrees on `dom`
with a function `F` that is regular on `cut S`, and `G` is a regular inverse of `F`, then every
`Ω_γ` agrees on `dom` with a function regular on `cut γ`, provided the lower row of `γ` is not
`(0, −1)`. The regions enter only through `hcut`. -/
theorem regular_extension {X A : Type*} [Monoid A] {act : SL(2, ℤ) → X → X} {dom : X → Prop}
    {Ω : SL(2, ℤ) → X → A} {cut : SL(2, ℤ) → X → Prop} {R : (X → A) → X → Prop}
    (hd : ∀ g x, dom x → dom (act g x))
    (hc : ∀ a b x, dom x → Ω (a * b) x = Ω a (act b x) * Ω b x)
    (hT : ∀ x, dom x → Ω ModularGroup.T x = 1)
    (hcT : ∀ (n : ℤ) γ x, cut (ModularGroup.T ^ n * γ) x → cut γ x)
    (hcut : ∀ (ε : ℤ) (α γ : SL(2, ℤ)), IsSignedS ε α → 0 ≤ ε * γ 1 0 → 0 < ε * (α * γ) 1 0 →
      (γ 1 0 = 0 → γ 1 1 = 1) → ∀ x, cut (α * γ) x → cut γ x ∧ cut α (act γ x))
    (hcS : ∀ x, cut ModularGroup.S⁻¹ x → cut ModularGroup.S (act ModularGroup.S⁻¹ x))
    (R1 : ∀ x, R (fun _ => 1) x)
    (Rm : ∀ F G x, R F x → R G x → R (fun y => F y * G y) x)
    (Ra : ∀ F γ x, cut γ x → R F (act γ x) → R (fun y => F (act γ y)) x)
    {F G : X → A} (hF : ∀ x, dom x → F x = Ω ModularGroup.S x)
    (hG : ∀ x, dom x → G x * F x = 1)
    (RF : ∀ x, cut ModularGroup.S x → R F x) (RG : ∀ x, cut ModularGroup.S x → R G x)
    (γ : SL(2, ℤ)) (hγ : γ 1 0 = 0 → γ 1 1 = 1) :
    ∃ H : X → A, (∀ x, dom x → H x = Ω γ x) ∧ ∀ x, cut γ x → R H x := by
  have one : ∀ x, dom x → Ω 1 x = 1 := fun x hx => by
    simpa using cocycle_zpow hd hc hT 0 x hx
  have hSs : ∀ (ε : ℤ) (α : SL(2, ℤ)), IsSignedS ε α →
      ∃ H : X → A, (∀ x, dom x → H x = Ω α x) ∧ ∀ x, cut α x → R H x := by
    rintro ε α (⟨rfl, -⟩ | ⟨rfl, -⟩)
    · exact ⟨F, hF, RF⟩
    · refine ⟨fun x => G (act ModularGroup.S⁻¹ x), fun x hx => ?_, fun x hx =>
        Ra G _ x hx (RG _ (hcS x hx))⟩
      have h1 := hc ModularGroup.S ModularGroup.S⁻¹ x hx
      rw [mul_inv_cancel, one x hx, ← hF _ (hd _ x hx)] at h1
      have h2 := congrArg (G (act ModularGroup.S⁻¹ x) * ·) h1
      simpa only [mul_one, ← mul_assoc, hG _ (hd _ x hx), one_mul] using h2
  refine cut_induction (E := fun γ => ∃ H : X → A, (∀ x, dom x → H x = Ω γ x) ∧
    ∀ x, cut γ x → R H x) ⟨fun _ => 1, fun x hx => (one x hx).symm, fun x _ => R1 x⟩ ?_ ?_ γ hγ
  · rintro n γ ⟨H, h1, h2⟩
    exact ⟨H, fun x hx => (h1 x hx).trans (cocycle_zpow_mul hd hc hT n γ x hx).symm,
      fun x hx => h2 x (hcT n γ x hx)⟩
  · rintro ε α γ hα ⟨H, h1, h2⟩ p1 p2 p3
    obtain ⟨K, k1, k2⟩ := hSs ε α hα
    refine ⟨fun x => K (act γ x) * H x, fun x hx => ?_, fun x hx => ?_⟩
    · simp only [hc α γ x hx, k1 _ (hd γ x hx), h1 x hx]
    · obtain ⟨q1, q2⟩ := hcut ε α γ hα p1 p2 p3 x hx
      exact Rm _ _ x (Ra K γ x q1 (k2 _ q2)) (h2 x q1)

open QCalculus.ModularCocycle ModularGroup in
/-- **Modularity on generators, and the extension of a cocycle that is trivial at `T`**, every item of
`prop:garoufalidis-wheeler-modularity-on-generators`. (1) The modularity relation holds on a group if it holds on a generating
set. For `SL(2, ℤ)` it is enough to check `S` and `T`. (2) Under the listed inclusions of the regions `cut γ`, the cocycle `Ω γ`
has an extension that is regular on `cut γ`, for every `γ` whose lower row is not `(0, -1)`. -/
theorem modularity_on_generators :
    (∀ {G P H : Type*} [Group G] [MulAction G P] [Group H] {DU DV : G → P → H}, IsCocycle DU → IsCocycle DV →
      ∀ (U V : P → H) (s : Set G), Subgroup.closure s = ⊤ → (∀ g ∈ s, ModularRel DU DV U V g) → ∀ γ, ModularRel DU DV U V γ) ∧
    (∀ {P H : Type*} [MulAction SL(2, ℤ) P] [Group H] {DU DV : SL(2, ℤ) → P → H}, IsCocycle DU → IsCocycle DV →
      ∀ U V : P → H, ModularRel DU DV U V S → ModularRel DU DV U V T → ∀ γ, ModularRel DU DV U V γ) ∧
    ∀ {X A : Type*} [MulAction SL(2, ℤ) X] [Monoid A] (dom : X → Prop) (Ω : SL(2, ℤ) → X → A) (cut : SL(2, ℤ) → X → Prop)
      (Reg : (X → A) → X → Prop),
      (∀ (g : SL(2, ℤ)) x, dom x → dom (g • x)) → (∀ a b x, dom x → Ω (a * b) x = Ω a (b • x) * Ω b x) →
      (∀ x, dom x → Ω T x = 1) → (∀ (k : ℤ) γ x, cut (T ^ k * γ) x → cut γ x) →
      (∀ (ε : ℤ) (γ : SL(2, ℤ)), ε = 1 ∨ ε = -1 → 0 ≤ ε * γ 1 0 → 0 < ε * (S ^ ε * γ) 1 0 → ¬ (γ 1 0 = 0 ∧ γ 1 1 = -1) →
        ∀ x, cut (S ^ ε * γ) x → cut γ x ∧ cut (S ^ ε) (γ • x)) →
      (∀ x, cut S⁻¹ x → cut S (S⁻¹ • x)) → (∀ x, Reg (fun _ => 1) x) →
      (∀ F F' x, Reg F x → Reg F' x → Reg (fun y => F y * F' y) x) →
      (∀ F (γ : SL(2, ℤ)) x, cut γ x → Reg F (γ • x) → Reg (fun y => F (γ • y)) x) →
      ∀ F F' : X → A, (∀ x, dom x → F x = Ω S x) → (∀ x, dom x → F' x * F x = 1) → (∀ x, cut S x → Reg F x) →
        (∀ x, cut S x → Reg F' x) → ∀ γ : SL(2, ℤ), ¬ (γ 1 0 = 0 ∧ γ 1 1 = -1) →
          ∃ H : X → A, (∀ x, dom x → H x = Ω γ x) ∧ ∀ x, cut γ x → Reg H x := by
  have low : ∀ γ : SL(2, ℤ), ¬ (γ 1 0 = 0 ∧ γ 1 1 = -1) → γ 1 0 = 0 → γ 1 1 = 1 := fun γ h h0 => by
    have hd := γ.det_coe
    rw [Matrix.det_fin_two, h0, mul_zero, sub_zero] at hd
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hd with h1 | h1
    · exact h1.2
    · exact absurd ⟨h0, h1.2⟩ h
  refine ⟨fun hU hV U V s hs h γ => modularRel_of_generators hU hV U V hs h γ,
    fun hU hV U V hS hT γ => gw_theorem_1_2_a hU hV U V hS hT γ,
    fun dom Ω cut Reg h1 h2 h3 h4 h5 h6 h7 h8 h9 F F' f1 f2 f3 f4 γ hγ =>
      regular_extension (act := fun g x => g • x) h1 h2 h3 h4 (fun ε α γ hα p1 p2 p3 x hx => ?_) h6 h7 h8 h9 f1 f2 f3 f4 γ (low γ hγ)⟩
  have hn : ¬ (γ 1 0 = 0 ∧ γ 1 1 = -1) := fun h => by have := p3 h.1; omega
  rcases hα with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · simpa using h5 1 γ (Or.inl rfl) p1 (by simpa using p2) hn x (by simpa using hx)
  · simpa using h5 (-1) γ (Or.inr rfl) p1 (by simpa using p2) hn x (by simpa using hx)

end QOU.QCalculus.GaroufalidisWheelerSlash
