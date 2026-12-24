import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Sign.Basic
import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The signed count of the faces of a simplex that contain a point

Let `K` be a linearly ordered commutative ring, `V` a `K`-module, and `ω` a **volume form**: an
alternating form in `n + 1` arguments on `V`, where `V` has no nonzero alternating maps in `n + 2`
arguments (`TopDegree K V n`). For example, `V` is free of rank `n + 1` (`topDegree_of_basis`). No
basis is chosen. For `n + 1` vectors `X₀, …, Xₙ` of `V` (the lifted vertices of an `n`-simplex) and
`y ∈ V`, the **degree** `deg ω X y` is the sign of `ω X` if `y` lies in the closed cone on the
`Xᵢ`, and `0` otherwise.

**The degree is a cocycle** (`sum_deg_faces`). Let `X₀, …, Xₙ₊₁` be `n + 2` vectors on which some
linear functional is positive, and let `y` be generic: no nonzero multiple of `y` is a combination
of the `Xₖ` with two of them left out. Then `Σⱼ (-1)ʲ deg (X without Xⱼ) y = 0`.

**Why.** With `lⱼ = (-1)ʲ ω (X without Xⱼ)` one has `Σ lⱼ Xⱼ = 0` (`plucker`: the left side is
alternating in `n + 2` arguments), so if the `lⱼ` are not all zero, some are positive and some
negative. Write `M y = Σ mₖ Xₖ` with `M > 0`. The representations of multiples of `y` form the
pencil spanned by `m` and `l`, and `y` is in the cone that omits `Xⱼ` exactly when the member of
the pencil that vanishes at `j` is nonnegative. Moving along the pencil, the nonnegative members
form a segment; one end is a facet with `lⱼ > 0`, the other a facet with `lⱼ < 0`. So the count is
`1 - 1` or `0`.

No division is used: every statement is over a linearly ordered commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrderedConeCocycle

open Finset Module

section commRing

variable {K : Type*} [CommRing K] {V : Type*} [AddCommGroup V] [Module K V] {n : ℕ}

variable (K V n) in
/-- `V` has no nonzero alternating maps in more than `n + 1` arguments. -/
def TopDegree : Prop := ∀ g : V [⋀^Fin (n + 2)]→ₗ[K] V, g = 0

/-- A free module of rank `n + 1` has no nonzero alternating maps in `n + 2` arguments. -/
theorem topDegree_of_basis (b : Basis (Fin (n + 1)) K V) : TopDegree K V n := fun g =>
  b.ext_alternating fun v hv => by
    have := Fintype.card_le_of_injective v hv
    simp at this

/-- **The Plücker relation**: `Σⱼ (-1)ʲ ω (X without Xⱼ) Xⱼ = 0`. -/
theorem plucker (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 2) → V) :
    ∑ j : Fin (n + 2), ((-1 : K) ^ (j : ℕ) * ω (X ∘ j.succAbove)) • X j = 0 := by
  let f : V →ₗ[K] V [⋀^Fin (n + 1)]→ₗ[K] V :=
    { toFun := fun v => (LinearMap.toSpanSingleton K V v).compAlternatingMap ω
      map_add' := fun v w => by ext u; simp
      map_smul' := fun c v => by ext u; simp [smul_comm c] }
  have h := congrArg (fun g => g X) (hV (AlternatingMap.alternatizeUncurryFin f))
  simp only [AlternatingMap.zero_apply, AlternatingMap.alternatizeUncurryFin_apply] at h
  rw [← h]
  refine Finset.sum_congr rfl fun j _ => ?_
  show _ = (-1 : ℤ) ^ (j : ℕ) • ω (X ∘ j.succAbove) • X j
  rw [MulAction.mul_smul]
  rcases neg_one_pow_eq_or K (j : ℕ) with h | h <;> rcases Nat.even_or_odd (j : ℕ) with h' | h' <;>
    simp [h'.neg_one_pow]

/-- The Cramer coordinates of `y`: `ω X` times its coordinates in terms of the `Xᵢ`. -/
def coord (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 1) → V) (y : V) (i : Fin (n + 1)) : K :=
  ω (Function.update X i y)

/-- **Cramer's rule**: `ω X • y` is the combination of the `Xᵢ` with the Cramer coordinates. -/
theorem smul_eq_sum_coord (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K)
    (X : Fin (n + 1) → V) (y : V) : ω X • y = ∑ i, coord ω X y i • X i := by
  have h := plucker hV ω (Fin.cons y X : Fin (n + 2) → V)
  rw [Fin.sum_univ_succ] at h
  have h0 : (Fin.cons y X : Fin (n + 2) → V) ∘ (0 : Fin (n + 2)).succAbove = X := by
    funext a; simp
  have h1 : ∀ i : Fin (n + 1), (-1 : K) ^ ((i.succ : Fin (n + 2)) : ℕ) *
      ω ((Fin.cons y X : Fin (n + 2) → V) ∘ i.succ.succAbove) = -coord ω X y i := fun i => by
    have e : (Fin.cons y X : Fin (n + 2) → V) ∘ i.succ.succAbove = Fin.cons y (i.removeNth X) := by
      funext a
      refine Fin.cases ?_ (fun a => ?_) a <;> simp [Fin.removeNth]
    have e2 : Function.update X i y = i.insertNth y (i.removeNth X) := by
      rw [Fin.insertNth_removeNth]
    rw [coord, e2, AlternatingMap.map_insertNth, e, Fin.val_succ, pow_succ]
    show _ = -((-1 : ℤ) ^ (i : ℕ) • ω (Fin.cons y (i.removeNth X)))
    rcases neg_one_pow_eq_or K (i : ℕ) with h | h <;>
      rcases Nat.even_or_odd (i : ℕ) with h' | h' <;>
      simp [h'.neg_one_pow]
  rw [h0, Fin.val_zero, pow_zero, one_mul, Fin.cons_zero, Finset.sum_congr rfl fun i _ => by
    rw [h1 i, Fin.cons_succ, neg_smul], Finset.sum_neg_distrib, add_neg_eq_zero] at h
  exact h

/-- A relation among the `Xᵢ` is killed by `ω X`. -/
theorem apply_mul_eq_zero (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) {X : Fin (n + 1) → V}
    {c : Fin (n + 1) → K} (hc : ∑ i, c i • X i = 0) (i : Fin (n + 1)) : ω X * c i = 0 := by
  have h : coord ω X (∑ j, c j • X j) i = 0 := by
    rw [hc]; exact ω.map_coord_zero i (Function.update_self _ _ _)
  rw [coord, ω.map_update_sum, Finset.sum_eq_single i] at h
  · rw [ω.map_update_smul, Function.update_eq_self, smul_eq_mul, mul_comm] at h; exact h
  · intro j _ hj
    rw [ω.map_update_smul, ω.map_update_self _ hj.symm, smul_zero]
  · simp

/-- `n + 1` vectors in the span of `n` vectors, up to a multiple each, have volume `0` up to the
product of the multiples. -/
theorem prod_mul_apply_eq_zero (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) {W : Fin n → V} {X : Fin (n + 1) → V}
    {r : Fin (n + 1) → K} {c : Fin (n + 1) → Fin n → K}
    (h : ∀ i, r i • X i = ∑ j, c i j • W j) : (∏ i, r i) * ω X = 0 := by
  have h0 : ω.compLinearMap (Fintype.linearCombination K W) = 0 :=
    (Pi.basisFun K (Fin n)).ext_alternating fun v hv => by
      have := Fintype.card_le_of_injective v hv
      simp at this
  have h1 := congrArg (fun g => g c) h0
  simp only [AlternatingMap.compLinearMap_apply, AlternatingMap.zero_apply,
    Fintype.linearCombination_apply, ← h] at h1
  exact (ω.toMultilinearMap.map_smul_univ r X).symm.trans h1

end commRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

section pencil

variable {ι : Type*}

/-- The member of the pencil of `m` and `l` that vanishes at `j`, with the sign that makes its
leading coefficient positive, is nonnegative. -/
def OnFacet (m l : ι → K) (j : ι) : Prop := ∀ k, 0 ≤ l j * (m k * l j - m j * l k)

omit [IsStrictOrderedRing K] in
theorem onFacet_neg {m l : ι → K} {j : ι} : OnFacet m (-l) j ↔ OnFacet m l j := by
  refine forall_congr' fun k => ?_
  rw [show (-l) j * (m k * (-l) j - m j * (-l) k) = l j * (m k * l j - m j * l k) by
    simp only [Pi.neg_apply]; ring]

theorem onFacet_unique {m l : ι → K}
    (hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0)
    {j j' : ι} (hj : 0 < l j) (hj' : 0 < l j') (F : OnFacet m l j) (F' : OnFacet m l j') :
    j = j' := by
  by_contra hne
  have h1 := nonneg_of_mul_nonneg_right (F j') hj
  have h2 := nonneg_of_mul_nonneg_right (F' j) hj'
  exact hgen j' j (Ne.symm hne) hj.ne' (le_antisymm (by linarith) h1)

theorem exists_onFacet_neg [Fintype ι] [DecidableEq ι] {m l : ι → K} (hneg : ∃ k, l k < 0)
    {j : ι} (hj : 0 < l j)
    (F : OnFacet m l j) : ∃ k, l k < 0 ∧ OnFacet m l k := by
  set N := univ.filter fun k => l k < 0 with hNdef
  have mem : ∀ k, k ∈ N ↔ l k < 0 := fun k => by simp [hNdef]
  have hN : N.Nonempty := hneg.imp fun k hk => (mem k).2 hk
  let f : ι → K := fun k => m k * ∏ i ∈ N.erase k, -l i
  obtain ⟨k, hkN, hmin⟩ := N.exists_min_image f hN
  have hk := (mem k).1 hkN
  have hprod : ∀ i ∈ N, ∀ s ⊆ N, 0 < ∏ i ∈ s, -l i := fun _ _ s hs =>
    Finset.prod_pos fun i hi => neg_pos.2 ((mem i).1 (hs hi))
  -- cross-multiplied form of the minimality
  have key : ∀ i, l i < 0 → m k * -l i ≤ m i * -l k := by
    intro i hi
    have hiN := (mem i).2 hi
    have hP := hprod k hkN N subset_rfl
    have e : ∀ a ∈ N, f a * -l a = m a * ∏ i ∈ N, -l i := fun a ha => by
      simp only [f]; rw [mul_assoc, Finset.prod_erase_mul _ _ ha]
    have h1 := mul_le_mul_of_nonneg_right (hmin i hiN)
      (mul_pos (neg_pos.2 hk) (neg_pos.2 hi)).le
    have h2 : (∏ i ∈ N, -l i) * (m k * -l i) ≤ (∏ i ∈ N, -l i) * (m i * -l k) := by
      calc _ = f k * -l k * -l i := by rw [e k hkN]; ring
        _ = f k * (-l k * -l i) := by ring
        _ ≤ f i * (-l k * -l i) := h1
        _ = f i * -l i * -l k := by ring
        _ = _ := by rw [e i hiN]; ring
    exact le_of_mul_le_mul_left h2 hP
  refine ⟨k, hk, fun i => mul_nonneg_of_nonpos_of_nonpos hk.le ?_⟩
  have hF : ∀ i, 0 ≤ m i * l j - m j * l i := fun i => nonneg_of_mul_nonneg_right (F i) hj
  rcases le_or_gt 0 (l i) with hi | hi
  · -- `m i l j ≥ m j l i` and `m k l j ≥ m j l k`
    have h1 := hF i
    have h2 := hF k
    refine nonpos_of_mul_nonpos_right (a := l j) ?_ hj
    nlinarith [mul_nonneg h1 (neg_pos.2 hk).le, mul_nonneg h2 hi]
  · nlinarith [key i hi]

/-- **The signed count of the facets that contain a generic point is zero.** -/
theorem sum_sign_onFacet [Fintype ι] [DecidableEq ι] {m l : ι → K}
    (hpos : ∃ i, 0 < l i) (hneg : ∃ i, l i < 0)
    (hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0) :
    ∑ j, {j | OnFacet m l j}.indicator (fun j => ((SignType.sign (l j) : SignType) : ℤ)) j = 0 := by
  have hgen' : ∀ i j, i ≠ j → (-l) j ≠ 0 → m i * (-l) j - m j * (-l) i ≠ 0 := by
    intro i j hij hj h
    refine hgen i j hij (by simpa using hj) ?_
    simp only [Pi.neg_apply] at h; linear_combination -h
  -- the facet with `l > 0`, if any, and the one with `l < 0`
  by_cases h : ∃ j, 0 < l j ∧ OnFacet m l j
  · obtain ⟨a, ha, Fa⟩ := h
    obtain ⟨b, hb, Fb⟩ := exists_onFacet_neg hneg ha Fa
    have hab : a ≠ b := fun e => by rw [e] at ha; exact absurd ha hb.not_gt
    rw [← Finset.add_sum_erase _ _ (mem_univ a),
      ← Finset.add_sum_erase _ _ (mem_erase.2 ⟨hab.symm, mem_univ b⟩),
      Set.indicator_of_mem (show a ∈ {j | OnFacet m l j} from Fa),
      Set.indicator_of_mem (show b ∈ {j | OnFacet m l j} from Fb), sign_pos ha, sign_neg hb,
      Finset.sum_eq_zero]
    · simp
    · intro c hc
      have hcb := (mem_erase.1 hc).1
      have hca := (mem_erase.1 (mem_erase.1 hc).2).1
      by_cases Fc : OnFacet m l c
      · rw [Set.indicator_of_mem (show c ∈ {j | OnFacet m l j} from Fc)]
        rcases lt_trichotomy (l c) 0 with h | h | h
        · exact absurd (onFacet_unique hgen' (by simpa using h) (by simpa using hb)
            (onFacet_neg.2 Fc) (onFacet_neg.2 Fb)) hcb
        · simp [h]
        · exact absurd (onFacet_unique hgen h ha Fc Fa) hca
      · exact Set.indicator_of_notMem Fc _
  · refine Finset.sum_eq_zero fun c _ => ?_
    by_cases Fc : OnFacet m l c
    · rw [Set.indicator_of_mem (show c ∈ {j | OnFacet m l j} from Fc)]
      rcases lt_trichotomy (l c) 0 with hc | hc | hc
      · obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg (l := -l) (hpos.imp fun i hi => by simpa using hi)
          (show 0 < (-l) c by simpa using hc) (onFacet_neg.2 Fc)
        exact absurd ⟨k, by simpa using hk, onFacet_neg.1 Fk⟩ h
      · simp [hc]
      · exact absurd ⟨c, hc, Fc⟩ h
    · exact Set.indicator_of_notMem Fc _

end pencil

variable {n : ℕ} {V : Type*} [AddCommGroup V] [Module K V]

/-- The closed cone on the vectors `Xᵢ`: some positive multiple of `y` is a nonnegative
combination. -/
def cone {ι : Type*} [Fintype ι] {V : Type*} [AddCommGroup V] [Module K V] (X : ι → V) : Set V :=
  {y | ∃ r : K, 0 < r ∧ ∃ c : ι → K, (∀ i, 0 ≤ c i) ∧ r • y = ∑ i, c i • X i}

/-- When `ω X ≠ 0`, the cone is cut out by the signs of the Cramer coordinates. -/
theorem mem_cone_iff (hV : TopDegree K V n) {ω : V [⋀^Fin (n + 1)]→ₗ[K] K} {X : Fin (n + 1) → V}
    (hX : ω X ≠ 0) {y : V} : y ∈ cone (K := K) X ↔ ∀ i, 0 ≤ ω X * coord ω X y i := by
  constructor
  · rintro ⟨r, hr, c, hc, h⟩ i
    have h0 : ∑ i, (r * coord ω X y i - ω X * c i) • X i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, MulAction.mul_smul, ← Finset.smul_sum]
      rw [← smul_eq_sum_coord hV, ← h, smul_comm, sub_self]
    have h1 := (mul_eq_zero.1 (apply_mul_eq_zero ω h0 i)).resolve_left hX
    refine nonneg_of_mul_nonneg_right (a := r) ?_ hr
    have : r * (ω X * coord ω X y i) = ω X * ω X * c i := by linear_combination ω X * h1
    rw [this]
    exact mul_nonneg (mul_self_nonneg _) (hc i)
  · intro h
    refine ⟨_, mul_self_pos.2 hX, _, h, ?_⟩
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← smul_eq_sum_coord hV]

/-- If a Cramer coordinate of a point of the cone vanishes, the point is in the cone of a face. -/
theorem mem_cone_face (hV : TopDegree K V n) {ω : V [⋀^Fin (n + 1)]→ₗ[K] K} {X : Fin (n + 1) → V}
    (hX : ω X ≠ 0) {y : V} (hy : y ∈ cone (K := K) X) {i : Fin (n + 1)} (hi : coord ω X y i = 0) :
    y ∈ cone (K := K) (X ∘ i.succAbove) := by
  have h := (mem_cone_iff hV hX).1 hy
  refine ⟨_, mul_self_pos.2 hX, _, fun a => h (i.succAbove a), ?_⟩
  simp only [MulAction.mul_smul, ← Finset.smul_sum]
  congr 1
  rw [smul_eq_sum_coord hV, Fin.sum_univ_succAbove _ i, hi, zero_smul, zero_add]
  rfl

/-- Vectors in the cone on `n` vectors have volume `0`. -/
theorem apply_eq_zero_of_mem_cone (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) {W : Fin n → V}
    {X : Fin (n + 1) → V} (h : ∀ i, X i ∈ cone (K := K) W) : ω X = 0 := by
  choose r hr c _ hrc using h
  exact (mul_eq_zero.1 (prod_mul_apply_eq_zero ω hrc)).resolve_left
    (Finset.prod_pos fun i _ => hr i).ne'

/-- **The degree** of the simplex with lifted vertices `X` at `y`: the sign of `ω X` on the cone
of `X`, and `0` off it. -/
def deg (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 1) → V) : V → ℤ :=
  (cone (K := K) X).indicator fun _ => ((SignType.sign (ω X) : SignType) : ℤ)

section

omit [IsStrictOrderedRing K]

variable {ω : V [⋀^Fin (n + 1)]→ₗ[K] K} {X : Fin (n + 1) → V} {y : V}

theorem deg_of_apply_eq_zero (h : ω X = 0) : deg ω X = 0 := by
  funext y; simp [deg, h]

theorem deg_of_notMem (h : y ∉ cone (K := K) X) : deg ω X y = 0 := Set.indicator_of_notMem h _

theorem deg_of_mem (h : y ∈ cone (K := K) X) :
    deg ω X y = ((SignType.sign (ω X) : SignType) : ℤ) := Set.indicator_of_mem h _

end

/-- `y` is special for `X` at `i`, `j`: a nonzero multiple of `y` is a combination of the `Xₖ`
with `Xᵢ` and `Xⱼ` left out. -/
def Special (X : Fin (n + 2) → V) (i j : Fin (n + 2)) (y : V) : Prop :=
  ∃ r : K, r ≠ 0 ∧ ∃ c : Fin (n + 2) → K, c i = 0 ∧ c j = 0 ∧ r • y = ∑ k, c k • X k

/-- The special points lie in a finite union of hyperplanes: some nonzero `ψ` kills every special
point of `X` at `i`, `j`. -/
theorem exists_kill_special [Module.Free K V] [Module.Finite K V] (hr : finrank K V = n + 1)
    (X : Fin (n + 2) → V) {i j : Fin (n + 2)} (hij : i ≠ j) :
    ∃ ψ : V →ₗ[K] K, ψ ≠ 0 ∧ ∀ y, Special (K := K) X i j y → ψ y = 0 := by
  obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hij.symm
  -- the functionals on `V` have rank `n + 1`; ask that they vanish at the other `n` vectors
  let ev : (V →ₗ[K] K) →ₗ[K] ({b : Fin (n + 1) // b ≠ a} → K) :=
    LinearMap.pi fun b => LinearMap.applyₗ (X (i.succAbove b.1))
  obtain ⟨ψ, hψ0, hψ⟩ : ∃ ψ, ψ ≠ 0 ∧ ev ψ = 0 := by
    by_contra hn
    push_neg at hn
    have hinj : Function.Injective ev := (injective_iff_map_eq_zero ev).2 fun ψ h =>
      by_contra fun h0 => hn ψ h0 h
    have := LinearMap.finrank_le_finrank_of_injective hinj
    rw [Module.finrank_linearMap_self, hr, Module.finrank_fintype_fun_eq_card,
      Fintype.card_subtype_compl, Fintype.card_fin, Fintype.card_subtype_eq] at this
    omega
  have hk : ∀ b, b ≠ a → ψ (X (i.succAbove b)) = 0 := fun b hb => congrFun hψ ⟨b, hb⟩
  refine ⟨ψ, hψ0, fun y ⟨r, hr, c, hi, hj, hc⟩ => ?_⟩
  have h1 : ψ (r • y) = 0 := by
    rw [hc, Fin.sum_univ_succAbove _ i, hi, zero_smul, zero_add, map_sum]
    refine Finset.sum_eq_zero fun b _ => ?_
    rw [map_smul]
    by_cases hb : b = a
    · rw [hb, hj, zero_smul]
    · rw [hk b hb, smul_zero]
  rw [map_smul, smul_eq_mul] at h1
  exact (mul_eq_zero.1 h1).resolve_left hr

theorem sign_coe_neg_one_pow_mul (j : ℕ) (d : K) :
    ((SignType.sign ((-1 : K) ^ j * d) : SignType) : ℤ) =
      (-1) ^ j * ((SignType.sign d : SignType) : ℤ) := by
  rw [sign_mul, SignType.coe_mul, sign_pow, SignType.coe_pow,
    sign_neg (neg_one_lt_zero : (-1 : K) < 0)]
  simp

/-- **The degree is a cocycle.** For `n + 2` vectors on which a linear functional is positive and
a generic `y`, the alternating sum of the degrees of the faces is zero. -/
theorem sum_deg_faces (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 2) → V)
    (φ : V →ₗ[K] K) (hφ : ∀ k, 0 < φ (X k)) {y : V}
    (hy : ∀ i j, i ≠ j → ¬ Special (K := K) X i j y) :
    ∑ j : Fin (n + 2), (-1) ^ (j : ℕ) * deg ω (X ∘ j.succAbove) y = 0 := by
  by_cases hall : ∀ j : Fin (n + 2), ω (X ∘ j.succAbove) = 0
  · exact Finset.sum_eq_zero fun j _ => by simp [deg_of_apply_eq_zero (hall j)]
  push_neg at hall
  obtain ⟨j₀, hD⟩ := hall
  set l : Fin (n + 2) → K := fun j => (-1) ^ (j : ℕ) * ω (X ∘ j.succAbove) with hl
  have hrel : ∑ k, l k • X k = 0 := plucker hV ω X
  have hl0 : ∀ j, l j = 0 ↔ ω (X ∘ j.succAbove) = 0 := fun j => by
    simp [hl]
  -- signs of both kinds occur
  have hsum : ∑ k, l k * φ (X k) = 0 := by
    have := congrArg φ hrel
    simpa using this
  have hne : l j₀ ≠ 0 := (hl0 j₀).not.2 hD
  have hpos : ∃ i, 0 < l i := by
    by_contra hc; push_neg at hc
    have := (Finset.sum_eq_zero_iff_of_nonpos fun i _ =>
      mul_nonpos_of_nonpos_of_nonneg (hc i) (hφ i).le).1 hsum j₀ (mem_univ _)
    exact (mul_ne_zero hne (hφ j₀).ne') this
  have hneg : ∃ i, l i < 0 := by
    by_contra hc; push_neg at hc
    have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ =>
      mul_nonneg (hc i) (hφ i).le).1 hsum j₀ (mem_univ _)
    exact (mul_ne_zero hne (hφ j₀).ne') this
  -- a positive multiple of `y` in terms of all the `X k`
  obtain ⟨M, hM, m, hm⟩ : ∃ M : K, 0 < M ∧ ∃ m : Fin (n + 2) → K, M • y = ∑ k, m k • X k := by
    have hc := smul_eq_sum_coord hV ω (X ∘ j₀.succAbove) y
    set c := coord ω (X ∘ j₀.succAbove) y
    refine ⟨_, mul_self_pos.2 hD, Fin.insertNth j₀ 0
      fun a => ω (X ∘ j₀.succAbove) * c a, ?_⟩
    rw [Fin.sum_univ_succAbove _ j₀]
    simp only [Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove,
      MulAction.mul_smul, ← Finset.smul_sum]
    exact congrArg _ hc
  -- the member of the pencil that vanishes at `j`
  have hpen : ∀ j, (l j * M) • y = ∑ k, (m k * l j - m j * l k) • X k := fun j => by
    simp only [sub_smul, Finset.sum_sub_distrib, MulAction.mul_smul, ← Finset.smul_sum, hrel,
      smul_zero,
      sub_zero]
    rw [hm, Finset.smul_sum]
    exact Finset.sum_congr rfl fun k _ => smul_comm _ _ _
  have hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0 := fun i j hij hj h =>
    hy i j hij ⟨l j * M, mul_ne_zero hj hM.ne', _, h, by ring, hpen j⟩
  rw [← sum_sign_onFacet hpos hneg hgen]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : l j = 0
  · rw [deg_of_apply_eq_zero ((hl0 j).1 hj)]
    by_cases Fj : OnFacet m l j
    · rw [Set.indicator_of_mem (show j ∈ {j | OnFacet m l j} from Fj)]; simp [hj]
    · rw [Set.indicator_of_notMem (show j ∉ {j | OnFacet m l j} from Fj)]; simp
  have hmem : y ∈ cone (K := K) (X ∘ j.succAbove) ↔ OnFacet m l j := by
    constructor
    · rintro ⟨r, hr, c, hc, hrc⟩
      let ν : Fin (n + 2) → K := Fin.insertNth j 0 c
      have hνj : ν j = 0 := by simp [ν]
      have hν0 : ∀ k, 0 ≤ ν k := fun k => by
        rcases Fin.eq_self_or_eq_succAbove j k with rfl | ⟨a, rfl⟩
        · exact hνj.ge
        · simpa [ν] using hc a
      have hν : r • y = ∑ k, ν k • X k := by
        rw [Fin.sum_univ_succAbove _ j, hνj, zero_smul, zero_add, hrc]
        simp [ν]
      -- a relation that vanishes at `j`
      let ρ : Fin (n + 2) → K := fun k => M * l j * ν k - r * (m k * l j - m j * l k)
      have hρj : ρ j = 0 := by simp only [ρ, hνj]; ring
      have hρ : ∑ k, ρ k • X k = 0 := by
        have h1 : ∑ k, (M * l j * ν k) • X k = (M * l j * r) • y := by
          rw [MulAction.mul_smul, hν, Finset.smul_sum]
          exact Finset.sum_congr rfl fun k _ => MulAction.mul_smul _ _ _
        have h2 : ∑ k, (r * (m k * l j - m j * l k)) • X k = (r * (l j * M)) • y := by
          rw [MulAction.mul_smul, hpen j, Finset.smul_sum]
          exact Finset.sum_congr rfl fun k _ => MulAction.mul_smul _ _ _
        simp only [ρ, sub_smul, Finset.sum_sub_distrib]
        rw [h1, h2, ← sub_smul, show M * l j * r - r * (l j * M) = 0 by ring, zero_smul]
      have hρ0 : ∀ k, ρ k = 0 := fun k => by
        rcases Fin.eq_self_or_eq_succAbove j k with rfl | ⟨a, rfl⟩
        · exact hρj
        · rw [Fin.sum_univ_succAbove _ j, hρj, zero_smul, zero_add] at hρ
          have := apply_mul_eq_zero ω (X := X ∘ j.succAbove) (c := ρ ∘ j.succAbove) hρ a
          exact (mul_eq_zero.1 this).resolve_left ((hl0 j).not.1 hj)
      intro k
      refine nonneg_of_mul_nonneg_right (a := r) ?_ hr
      have : r * (l j * (m k * l j - m j * l k)) = M * (l j * l j) * ν k := by
        have := hρ0 k; simp only [ρ] at this; linear_combination -(l j) * this
      rw [this]
      exact mul_nonneg (mul_nonneg hM.le (mul_self_nonneg _)) (hν0 k)
    · intro F
      refine ⟨l j * (l j * M), ?_,
        fun a => l j * (m (j.succAbove a) * l j - m j * l (j.succAbove a)),
        fun a => F _, ?_⟩
      · rw [← mul_assoc]; exact mul_pos (mul_self_pos.2 hj) hM
      · rw [MulAction.mul_smul, hpen j, Fin.sum_univ_succAbove _ j,
          show m j * l j - m j * l j = 0 by ring, zero_smul, zero_add, Finset.smul_sum]
        simp only [smul_smul, Function.comp_apply]
  by_cases Fj : OnFacet m l j
  · rw [Set.indicator_of_mem (show j ∈ {j | OnFacet m l j} from Fj), deg_of_mem (hmem.2 Fj)]
    exact (sign_coe_neg_one_pow_mul _ _).symm
  · rw [Set.indicator_of_notMem (show j ∉ {j | OnFacet m l j} from Fj),
      deg_of_notMem (hmem.not.2 Fj), mul_zero]

end MathlibExt.OrderedConeCocycle
