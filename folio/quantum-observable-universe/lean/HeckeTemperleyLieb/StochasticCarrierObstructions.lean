import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Two carriers of the crossing that cannot be made stochastic

Page: `prop:stochastic-carrier-obstructions`.

*Rescaling.* Conjugation by a diagonal matrix keeps the diagonal. So if the diagonal of `M` has
sum zero and is not zero, then no rescaling of the basis and no normalisation of `M` has
nonnegative entries (`exists_neg_diag_of_sum_zero`).

*Characters.* Let a group act linearly on a module `V`, and let `ε` be a linear functional that
takes the value `1`. If each generator multiplies `ε` by a scalar, then these scalars are the
values of a character of the group (`exists_character`). A positive multiple of a
column-stochastic matrix does this for `ε` the sum of the coordinates. So the scalars of
generators that satisfy the braid relation are equal, and if the product
`x₀ x₁ ⋯ xₘ · xₘ ⋯ x₁ x₀` is a commutator, as in the braid group of the torus, the positive ones
are `1` (`carrier_scalars_eq_one`). No matrix is used.

Base ring: a commutative ring, linearly ordered where signs are used.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.StochasticCarrier

open Finset

/-- If the diagonal of `M` has sum zero and a non-zero entry, then every rescaling
`c · D M D⁻¹`, `c ≠ 0`, has a negative diagonal entry. -/
theorem exists_neg_diag_of_sum_zero {K ι : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Fintype ι] (M : ι → ι → K) (h0 : ∑ i, M i i = 0) {i₀ : ι}
    (hi : M i₀ i₀ ≠ 0) {c : K} (hc : c ≠ 0) (v : ι → Kˣ) :
    ∃ i, c * (v i * M i i * ↑(v i)⁻¹) < 0 := by
  have hv : ∀ i, c * (v i * M i i * ↑(v i)⁻¹) = c * M i i := fun i => by
    linear_combination c * M i i * (v i).mul_inv
  simp only [hv]
  by_contra! hn
  have hs : ∑ i, c * M i i = 0 := by rw [← mul_sum, h0, mul_zero]
  exact mul_ne_zero hc hi ((sum_eq_zero_iff_of_nonneg fun i _ => hn i).1 hs i₀ (mem_univ _))

section Character

variable {G K V : Type*} [Group G] [CommRing K] [AddCommGroup V] [Module K V]

/-- If every generator multiplies the functional `ε` by a scalar and `ε` takes the value `1`,
then the whole group does, and the scalars form a character. -/
theorem exists_character (ρ : G →* Module.End K V) (ε : V →ₗ[K] K) {v₀ : V} (hv : ε v₀ = 1)
    {S : Set G} (hS : Subgroup.closure S = ⊤) (h : ∀ g ∈ S, ∃ c : K, ∀ v, ε (ρ g v) = c * ε v) :
    ∃ χ : G →* Kˣ, ∀ g v, ε (ρ g v) = χ g * ε v := by
  have key : ∀ g : G, ∃ c : Kˣ, ∀ v, ε (ρ g v) = c * ε v := by
    have unit : ∀ (g : G) (c : K), (∀ v, ε (ρ g v) = c * ε v) →
        ∃ u : Kˣ, (∀ v, ε (ρ g v) = u * ε v) ∧ ∀ v, ε (ρ g⁻¹ v) = ↑u⁻¹ * ε v := by
      intro g c hc
      have hinv : ∀ v, c * ε (ρ g⁻¹ v) = ε v := fun v => by
        rw [← hc, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
      have hu : c * ε (ρ g⁻¹ v₀) = 1 := (hinv v₀).trans hv
      refine ⟨⟨c, _, hu, (mul_comm _ _).trans hu⟩, hc, fun v => ?_⟩
      change ε (ρ g⁻¹ v) = ε (ρ g⁻¹ v₀) * ε v
      linear_combination ε (ρ g⁻¹ v₀) * hinv v - ε (ρ g⁻¹ v) * hu
    intro g
    have hg : g ∈ Subgroup.closure S := hS ▸ Subgroup.mem_top g
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
        obtain ⟨c, hc⟩ := h x hx
        obtain ⟨u, hu, -⟩ := unit x c hc
        exact ⟨u, hu⟩
    | one => exact ⟨1, fun v => by simp⟩
    | mul x y _ _ hx hy =>
        obtain ⟨a, ha⟩ := hx
        obtain ⟨b, hb⟩ := hy
        exact ⟨a * b, fun v => by
          rw [map_mul, Module.End.mul_apply, ha, hb, Units.val_mul, mul_assoc]⟩
    | inv x _ hx =>
        obtain ⟨a, ha⟩ := hx
        obtain ⟨u, -, hu⟩ := unit x a ha
        exact ⟨u⁻¹, hu⟩
  choose χ hχ using key
  have huniq : ∀ (g : G) (u : Kˣ), (∀ v, ε (ρ g v) = u * ε v) → χ g = u := fun g u hu => by
    ext
    simpa [hv] using (hχ g v₀).symm.trans (hu v₀)
  refine ⟨⟨⟨χ, huniq 1 1 fun v => by simp⟩, fun x y => huniq _ _ fun v => ?_⟩, hχ⟩
  rw [map_mul, Module.End.mul_apply, hχ, hχ, Units.val_mul, mul_assoc]

/-- A character takes the same value on two elements with the braid relation. -/
theorem character_eq_of_braid (χ : G →* Kˣ) {s t : G} (h : s * t * s = t * s * t) :
    χ s = χ t := by
  have h' := congrArg χ h
  simp only [map_mul] at h'
  rw [mul_comm (χ t) (χ s)] at h'
  exact mul_left_cancel h'

/-- A character that takes the same positive value at `x₀, …, xₘ`, with
`x₀ ⋯ xₘ · xₘ ⋯ x₀` a commutator, takes the value `1` there. -/
theorem character_eq_one [LinearOrder K] [IsStrictOrderedRing K] (χ : G →* Kˣ) {m : ℕ}
    (x : Fin (m + 1) → G)
    (hbr : ∀ i : Fin m, x i.castSucc * x i.succ * x i.castSucc = x i.succ * x i.castSucc * x i.succ)
    {a b : G} (hab : (List.ofFn x).prod * (List.ofFn x).reverse.prod = a * b * a⁻¹ * b⁻¹)
    (hpos : 0 < (χ (x 0) : K)) (i : Fin (m + 1)) : χ (x i) = 1 := by
  have heq : ∀ i, χ (x i) = χ (x 0) := by
    intro i
    induction i using Fin.induction with
    | zero => rfl
    | succ i ih => rw [← character_eq_of_braid χ (hbr i), ih]
  have hprod : ∀ l : List G, (∀ g ∈ l, χ g = χ (x 0)) → χ l.prod = χ (x 0) ^ l.length := by
    intro l hl
    rw [map_list_prod, List.prod_eq_pow_card (l.map χ) (χ (x 0)) (by simpa using hl),
      List.length_map]
  have hmem : ∀ g ∈ List.ofFn x, χ g = χ (x 0) := fun g hg => by
    obtain ⟨i, rfl⟩ := (List.mem_ofFn' x g).1 hg
    exact heq i
  have h1 := congrArg χ hab
  rw [map_mul, hprod _ hmem, hprod _ fun g hg => hmem g (List.mem_reverse.1 hg), ← pow_add] at h1
  have h2 : χ (a * b * a⁻¹ * b⁻¹) = 1 := by
    simp only [map_mul, map_inv]
    rw [mul_right_comm (χ a) (χ b), mul_inv_cancel, one_mul, mul_inv_cancel]
  rw [h2, List.length_reverse, List.length_ofFn] at h1
  rw [heq i]
  ext
  have h3 := congrArg (Units.val (α := K)) h1
  rw [Units.val_pow_eq_pow_val, Units.val_one] at h3
  exact (pow_eq_one_iff_of_nonneg hpos.le (by omega)).1 h3

/-- **No such carrier on the torus.** Let a group with generators `S` act on `V`, each generator
multiplying `ε` by a scalar. Let `x₀, …, xₘ` satisfy the braid relations, with
`x₀ ⋯ xₘ · xₘ ⋯ x₀` a commutator. If `x₀` multiplies `ε` by `c > 0`, then `c = 1`, and every
`xᵢ` preserves `ε`. -/
theorem carrier_scalars_eq_one [LinearOrder K] [IsStrictOrderedRing K]
    (ρ : G →* Module.End K V) (ε : V →ₗ[K] K) {v₀ : V} (hv : ε v₀ = 1)
    {S : Set G} (hS : Subgroup.closure S = ⊤) (h : ∀ g ∈ S, ∃ c : K, ∀ v, ε (ρ g v) = c * ε v)
    {m : ℕ} (x : Fin (m + 1) → G)
    (hbr : ∀ i : Fin m, x i.castSucc * x i.succ * x i.castSucc = x i.succ * x i.castSucc * x i.succ)
    {a b : G} (hab : (List.ofFn x).prod * (List.ofFn x).reverse.prod = a * b * a⁻¹ * b⁻¹)
    {c : K} (hc : 0 < c) (hx : ∀ v, ε (ρ (x 0) v) = c * ε v) :
    c = 1 ∧ ∀ i v, ε (ρ (x i) v) = ε v := by
  obtain ⟨χ, hχ⟩ := exists_character ρ ε hv hS h
  have h0 : (χ (x 0) : K) = c := by simpa [hv] using (hχ (x 0) v₀).symm.trans (hx v₀)
  have h1 := character_eq_one χ x hbr hab (h0 ▸ hc)
  exact ⟨by rw [← h0, h1 0, Units.val_one], fun i v => by rw [hχ, h1 i, Units.val_one, one_mul]⟩

end Character

universe u v w

/-- **Two carriers of the crossing that cannot be made stochastic.** -/
theorem stochastic_carrier_obstructions {K : Type u} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] :
    (∀ (ι : Type v) [Fintype ι] (M : ι → ι → K), ∑ i, M i i = 0 → (∃ i, M i i ≠ 0) →
      ∀ c : K, c ≠ 0 → ∀ v : ι → Kˣ, ∃ i, c * (v i * M i i * ↑(v i)⁻¹) < 0) ∧
    (∀ q : K, q ≠ 0 → ∀ (z : Kˣ) (s : ℕ), ∀ c : K, c ≠ 0 → ∀ v : Fin 2 → Kˣ,
      (∃ i, c * (v i * (![![q, 1 - q ^ 2], ![1, -q]] : Fin 2 → Fin 2 → K) i i * ↑(v i)⁻¹) < 0) ∧
      ∃ i, c * (v i * (![![q * (-q) ^ s, ↑z⁻¹ * (1 - q ^ (2 * (s + 1)))],
        ![(z : K), (-q) ^ (s + 1)]] : Fin 2 → Fin 2 → K) i i * ↑(v i)⁻¹) < 0) ∧
    (∀ (G : Type v) (V : Type w) [Group G] [AddCommGroup V] [Module K V] (ρ : G →* Module.End K V)
      (ε : V →ₗ[K] K), (∃ v, ε v = 1) → ∀ S : Set G, Subgroup.closure S = ⊤ →
      (∀ g ∈ S, ∃ c : K, ∀ v, ε (ρ g v) = c * ε v) →
      (∃ χ : G →* Kˣ, ∀ g v, ε (ρ g v) = χ g * ε v) ∧
      ∀ (m : ℕ) (x : Fin (m + 1) → G) (a b : G),
        (∀ i : Fin m, x i.castSucc * x i.succ * x i.castSucc
          = x i.succ * x i.castSucc * x i.succ) →
        (List.ofFn x).prod * (List.ofFn x).reverse.prod = a * b * a⁻¹ * b⁻¹ →
        ∀ c : K, 0 < c → (∀ v, ε (ρ (x 0) v) = c * ε v) →
          c = 1 ∧ ∀ i v, ε (ρ (x i) v) = ε v) := by
  refine ⟨fun ι _ M h0 ⟨i, hi⟩ c hc v => exists_neg_diag_of_sum_zero M h0 hi hc v,
    fun q hq z s c hc v => ⟨?_, ?_⟩, fun G V _ _ _ ρ ε ⟨v₀, hv⟩ S hS h =>
      ⟨exists_character ρ ε hv hS h, fun m x a b hbr hab c hc hx =>
        carrier_scalars_eq_one ρ ε hv hS h x hbr hab hc hx⟩⟩
  · exact exists_neg_diag_of_sum_zero _ (by simp) (i₀ := 0) (by simpa using hq) hc v
  · have h1 : q * (-q) ^ s ≠ 0 := mul_ne_zero hq (pow_ne_zero s (neg_ne_zero.2 hq))
    exact exists_neg_diag_of_sum_zero _ (by simp [pow_succ]; ring) (i₀ := 0) h1 hc v

end HeckeTemperleyLieb.StochasticCarrier
