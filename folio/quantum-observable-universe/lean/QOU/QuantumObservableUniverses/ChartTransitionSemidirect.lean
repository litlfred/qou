import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The chart-transition group is the internal semidirect product `⟨q⟩ ⋊ ⟨ι⟩`

Setting of `prop:categorical-chart-transition-semidirect`, ring-first. The overlap
coordinate `z` ranges over a commutative group `M` (the units of the overlap's
coordinate ring). The scaling `s : z ↦ q z` and the chart swap `ι : z ↦ z⁻¹` are
permutations of `M`; `H` is the subgroup they generate.

* `swap_conj_scale` — `ι s ι = s⁻¹` (the bar relation), and `ι² = 1`.
* `zpowers_normal` — `⟨s⟩` is normalised by `H`.
* `mem_closure_iff` — every element of `H` is `sᵏ` or `sᵏ ι`, so `H = ⟨s⟩ ⊔ ⟨ι⟩`.
* `swap_not_mem` — if some `z` has `z⁻¹ ≠ qᵏ z` for every `k`, then `ι ∉ ⟨s⟩`, so
  `⟨s⟩ ⊓ ⟨ι⟩ = ⊥`.
* `not_commute` — if `q² ≠ 1`, `s ι ≠ ι s`: the product is not direct.
* `laurent_witness` — on the Laurent ring `S[T, T⁻¹]` over a non-trivial commutative
  ring, `z = T` is such a witness, for every unit `q` of `S`.
-/

set_option autoImplicit false

namespace QOU.ChartTransition

variable {M : Type*} [CommGroup M]

/-- The scaling `z ↦ q z`. -/
def scale (q : M) : Equiv.Perm M := Equiv.mulLeft q

/-- The chart swap `z ↦ z⁻¹`. -/
def swap : Equiv.Perm M := Equiv.inv M

@[simp] theorem scale_apply (q z : M) : scale q z = q * z := rfl
@[simp] theorem swap_apply (z : M) : (swap : Equiv.Perm M) z = z⁻¹ := rfl

theorem scale_eq (q : M) : scale q = MulAction.toPermHom M M q := by
  ext z; simp [scale, smul_eq_mul]

theorem scale_zpow_apply (q : M) (k : ℤ) (z : M) : (scale q ^ k) z = q ^ k * z := by
  rw [scale_eq, ← map_zpow]; simp [smul_eq_mul]

/-- **The bar relation:** `ι s ι = s⁻¹`, and `ι` is an involution. -/
theorem swap_conj_scale (q : M) :
    swap * scale q * swap = (scale q)⁻¹ ∧ (swap : Equiv.Perm M) * swap = 1 := by
  refine ⟨?_, ?_⟩
  · ext z
    have := scale_zpow_apply q (-1) z
    rw [zpow_neg_one, zpow_neg_one] at this
    rw [this]; show (q * z⁻¹)⁻¹ = q⁻¹ * z; simp [mul_comm]
  · ext z; show z⁻¹⁻¹ = z; simp

theorem swap_mul_swap : (swap : Equiv.Perm M) * swap = 1 := (swap_conj_scale (1 : M)).2

theorem swap_inv : (swap : Equiv.Perm M)⁻¹ = swap := by
  rw [inv_eq_iff_mul_eq_one]; exact swap_mul_swap

/-- Conjugating a power of the scaling by the swap inverts it. -/
theorem swap_conj_zpow (q : M) (k : ℤ) :
    swap * scale q ^ k * swap = scale q ^ (-k) := by
  ext z
  show ((scale q ^ k) z⁻¹)⁻¹ = (scale q ^ (-k)) z
  rw [scale_zpow_apply, scale_zpow_apply, zpow_neg]; simp [mul_comm]

/-- The chart-transition group. -/
def H (q : M) : Subgroup (Equiv.Perm M) := Subgroup.closure {scale q, swap}

/-- **`⟨s⟩` is normalised by both generators, hence by `H`.** -/
theorem zpowers_normal (q : M) :
    H q ≤ (Subgroup.zpowers (scale q)).normalizer := by
  unfold H
  rw [Subgroup.closure_le]
  intro g hg
  rcases hg with rfl | rfl
  · exact Subgroup.le_normalizer (Subgroup.mem_zpowers _)
  · show swap ∈ (Subgroup.zpowers (scale q)).normalizer
    rw [Subgroup.mem_normalizer_iff]
    intro x
    rw [swap_inv]
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨-k, (swap_conj_zpow q k).symm⟩
    · rintro ⟨k, hk⟩
      refine ⟨-k, ?_⟩
      have hx : x = swap * (swap * x * swap) * swap := by
        simp only [← mul_assoc, swap_mul_swap, one_mul]
        rw [mul_assoc, swap_mul_swap, mul_one]
      show scale q ^ (-k) = x
      rw [hx, ← hk, swap_conj_zpow]

/-- The two shapes `sᵏ` and `sᵏ ι`. -/
def Shapes (q : M) : Set (Equiv.Perm M) :=
  {g | ∃ k : ℤ, g = scale q ^ k ∨ g = scale q ^ k * swap}

/-- **Every element of `H` is `sᵏ` or `sᵏ ι`.** -/
theorem mem_H_iff (q : M) (g : Equiv.Perm M) : g ∈ H q ↔ g ∈ Shapes q := by
  constructor
  · intro hg
    unfold H at hg
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
      rcases hx with rfl | rfl
      · exact ⟨1, Or.inl (zpow_one _).symm⟩
      · exact ⟨0, Or.inr (by simp)⟩
    | one => exact ⟨0, Or.inl (by simp)⟩
    | mul x y _ _ hx hy =>
      obtain ⟨a, ha | ha⟩ := hx <;> obtain ⟨b, hb | hb⟩ := hy <;> subst ha <;> subst hb
      · exact ⟨a + b, Or.inl (zpow_add _ _ _).symm⟩
      · exact ⟨a + b, Or.inr (by rw [zpow_add, mul_assoc])⟩
      · refine ⟨a - b, Or.inr ?_⟩
        have := swap_conj_zpow q b
        calc scale q ^ a * swap * scale q ^ b
            = scale q ^ a * (swap * scale q ^ b * swap) * swap := by
              simp only [mul_assoc, swap_mul_swap, mul_one]
          _ = scale q ^ (a - b) * swap := by rw [this, ← zpow_add, sub_eq_add_neg]
      · refine ⟨a - b, Or.inl ?_⟩
        have := swap_conj_zpow q b
        calc scale q ^ a * swap * (scale q ^ b * swap)
            = scale q ^ a * (swap * scale q ^ b * swap) := by simp only [mul_assoc]
          _ = scale q ^ (a - b) := by rw [this, ← zpow_add, sub_eq_add_neg]
    | inv x _ hx =>
      obtain ⟨a, ha | ha⟩ := hx <;> subst ha
      · exact ⟨-a, Or.inl (zpow_neg _ _).symm⟩
      · refine ⟨a, Or.inr ?_⟩
        rw [mul_inv_rev, swap_inv]
        have := swap_conj_zpow q (-a)
        calc swap * (scale q ^ a)⁻¹
            = (swap * scale q ^ (-a) * swap) * swap := by
              rw [zpow_neg, mul_assoc, swap_mul_swap, mul_one]
          _ = scale q ^ a * swap := by rw [this, neg_neg]
  · rintro ⟨k, rfl | rfl⟩
    · exact zpow_mem (Subgroup.subset_closure (by simp : scale q ∈ ({scale q, swap} : Set _))) k
    · exact mul_mem
        (zpow_mem (Subgroup.subset_closure (by simp : scale q ∈ ({scale q, swap} : Set _))) k)
        (Subgroup.subset_closure (by simp : swap ∈ ({scale q, swap} : Set (Equiv.Perm M))))

/-- **`H = ⟨s⟩ ⊔ ⟨ι⟩`.** -/
theorem H_eq_sup (q : M) :
    H q = Subgroup.zpowers (scale q) ⊔ Subgroup.zpowers swap := by
  apply le_antisymm
  · intro g hg
    obtain ⟨k, rfl | rfl⟩ := (mem_H_iff q g).1 hg
    · exact Subgroup.mem_sup_left (Subgroup.zpow_mem_zpowers _ _)
    · exact mul_mem (Subgroup.mem_sup_left (Subgroup.zpow_mem_zpowers _ _))
        (Subgroup.mem_sup_right (Subgroup.mem_zpowers _))
  · rw [sup_le_iff, Subgroup.zpowers_le, Subgroup.zpowers_le]
    exact ⟨Subgroup.subset_closure (by simp), Subgroup.subset_closure (by simp)⟩

/-- **The swap is not a power of the scaling** when some `z` has `z⁻¹ ≠ qᵏ z` for all `k`;
then `⟨s⟩ ⊓ ⟨ι⟩ = ⊥`. -/
theorem inf_eq_bot (q z : M) (hz : ∀ k : ℤ, z⁻¹ ≠ q ^ k * z) :
    Subgroup.zpowers (scale q) ⊓ Subgroup.zpowers swap = ⊥ := by
  have hpow : ∀ k : ℤ, (swap : Equiv.Perm M) ^ k = 1 ∨ (swap : Equiv.Perm M) ^ k = swap := by
    intro k
    obtain ⟨m, rfl | rfl⟩ := Int.even_or_odd' k
    · left; rw [zpow_mul, zpow_two, swap_mul_swap, one_zpow]
    · right; rw [zpow_add_one, zpow_mul, zpow_two, swap_mul_swap, one_zpow, one_mul]
  rw [eq_bot_iff]
  rintro g ⟨⟨k, rfl⟩, ⟨j, hj⟩⟩
  simp only at hj ⊢
  rcases hpow j with h | h <;> rw [h] at hj
  · exact hj.symm
  · exfalso; apply hz k
    have := congrArg (fun f : Equiv.Perm M => f z) hj
    simp only [swap_apply] at this
    rw [this, scale_zpow_apply]

/-- **Not a direct product** when `q² ≠ 1`: `s ι ≠ ι s`. -/
theorem not_commute (q : M) (hq : q ^ 2 ≠ 1) : scale q * swap ≠ swap * scale q := by
  intro h
  have := congrArg (fun f : Equiv.Perm M => f 1) h
  simp only [Equiv.Perm.mul_apply, swap_apply, scale_apply, inv_one, mul_one] at this
  apply hq
  rw [sq]; nth_rewrite 1 [this]; simp

/-- **The Laurent overlap.** On `S[T, T⁻¹]` over a non-trivial commutative ring, with
`q` a unit of `S` and `z = T`, `z⁻¹ ≠ qᵏ z` for every `k`. -/
theorem laurent_witness {S : Type*} [CommRing S] [Nontrivial S] (q : Sˣ) (k : ℤ) :
    (LaurentPolynomial.T (-1) : LaurentPolynomial S) ≠
      LaurentPolynomial.C ((q ^ k : Sˣ) : S) * LaurentPolynomial.T 1 := by
  intro h
  rw [← LaurentPolynomial.single_eq_C_mul_T] at h
  have h1 : (LaurentPolynomial.T (-1) : LaurentPolynomial S) = Finsupp.single (-1) 1 := rfl
  rw [h1] at h
  rcases (Finsupp.single_eq_single_iff _ _ _ _).1 h with ⟨h2, _⟩ | ⟨h2, _⟩
  · exact absurd h2 (by decide)
  · exact one_ne_zero h2

/-- The generic point of the overlap: `T` as a unit of `S[T, T⁻¹]`. -/
noncomputable def zUnit (S : Type*) [CommRing S] : (LaurentPolynomial S)ˣ where
  val := LaurentPolynomial.T 1
  inv := LaurentPolynomial.T (-1)
  val_inv := by rw [← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← LaurentPolynomial.T_add]; simp

/-- **The chart-transition group on the Laurent overlap is `⟨s⟩ ⋊ ⟨ι⟩`**: `⟨s⟩` is normal in
`H`, meets `⟨ι⟩` trivially, and together they generate `H`. -/
theorem semidirect_laurent {S : Type*} [CommRing S] [Nontrivial S] (q : Sˣ) :
    let Q : (LaurentPolynomial S)ˣ := Units.map (LaurentPolynomial.C : S →+* _).toMonoidHom q
    H Q ≤ (Subgroup.zpowers (scale Q)).normalizer ∧
      Subgroup.zpowers (scale Q) ⊓ Subgroup.zpowers swap = ⊥ ∧
      H Q = Subgroup.zpowers (scale Q) ⊔ Subgroup.zpowers swap := by
  intro Q
  refine ⟨zpowers_normal Q, inf_eq_bot Q (zUnit S) ?_, H_eq_sup Q⟩
  intro k hk
  apply laurent_witness q k
  have := congrArg (fun u : (LaurentPolynomial S)ˣ => (u : LaurentPolynomial S)) hk
  have e : ((Q ^ k : (LaurentPolynomial S)ˣ) : LaurentPolynomial S) =
      LaurentPolynomial.C ((q ^ k : Sˣ) : S) := by
    simp only [Q, ← map_zpow]; rfl
  simpa [zUnit, e] using this

end QOU.ChartTransition
