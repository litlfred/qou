import MathlibExt.OrderedConeCrossing
import MathlibExt.OrbitChains
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Module.Submodule.Ker

/-!
# The signed count of the translates of a cycle is constant

A group `Γ` acts on a set `S` of vertices, and each vertex has a vector in a space `V` of dimension `n + 1`. For a
tuple `s` of `n + 1` vertices, `orbitDeg` counts with signs the translates of `s` whose cone contains `y`. Let `z` be a
chain of such tuples, with coefficients in any commutative ring, whose boundary vanishes modulo `Γ`, orientation and
tuples with a repeated vertex. Then the signed count of the translates of `z` is the same at any two generic points
`y` and `y'`, if only finitely many translates of each simplex meet the segment between them (`sum_orbitDeg_eq`).

**Why.** Along the segment, the count of a simplex changes by the crossing numbers of its faces (`deg_sub_deg`). Summed
over `Γ`, the crossing numbers give a function on the tuples of `n` vertices that is alternating, invariant under `Γ`,
and zero on a tuple with a repeated vertex. So it vanishes on the boundary of `z`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open Finsupp MathlibExt.OrderedConeCocycle

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {V : Type*} [AddCommGroup V] [Module K V] {n : ℕ}
  (Γ : Type) [Group Γ] {S : Type} [MulAction Γ S]

/-- The number of translates of `s` whose cone contains `y`, counted with orientation. -/
def orbitDeg (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (b : S → V) (s : Fin (n + 1) → S) (y : V) : ℤ :=
  ∑ᶠ γ : Γ, deg ω (b ∘ (γ • s)) y

/-- The translates of `t` whose cone meets the segment from `y'` to `y`. -/
def meets (K : Type*) [CommRing K] [LinearOrder K] {V : Type*} [AddCommGroup V] [Module K V]
    (Γ : Type*) [Group Γ] {S : Type*} [MulAction Γ S] (b : S → V) {m : ℕ} (t : Fin m → S) (y y' : V) : Set Γ :=
  {γ | ∃ r c : K, 0 ≤ r ∧ 0 ≤ c ∧ 0 < r + c ∧ r • y + c • y' ∈ cone (K := K) (b ∘ (γ • t))}

variable {Γ}

theorem smul_injective_iff {m : ℕ} {t : Fin m → S} (γ : Γ) :
    Function.Injective (γ • t) ↔ Function.Injective t :=
  (MulAction.injective γ).of_comp_iff t

omit [IsStrictOrderedRing K] in
theorem deg_support_finite (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (b : S → V) (s : Fin (n + 1) → S) {y : V}
    (hf : Function.Injective s → {γ : Γ | y ∈ cone (K := K) (b ∘ (γ • s))}.Finite) :
    (Function.support fun γ : Γ => deg ω (b ∘ (γ • s)) y).Finite := by
  by_cases hs : Function.Injective s
  · exact (hf hs).subset fun γ hγ => by_contra fun h => hγ (deg_of_notMem h)
  · convert Set.finite_empty
    refine Function.support_eq_empty_iff.2 (funext fun γ => ?_)
    have : ω (b ∘ (γ • s)) = 0 := ω.map_eq_zero_of_not_injective _ fun h =>
      hs ((smul_injective_iff γ).1 h.of_comp)
    rw [deg_of_apply_eq_zero this]; rfl

theorem cross_support_finite (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (b : S → V) (t : Fin n → S) {y y' : V}
    (hf : Function.Injective t → (meets K Γ b t y y').Finite) :
    (Function.support fun γ : Γ => cross ω y' (b ∘ (γ • t)) y).Finite := by
  by_cases ht : Function.Injective t
  · refine (hf ht).subset fun γ hγ => by_contra fun h => hγ (deg_of_notMem fun hc => h ?_)
    obtain ⟨r, hr, c, hc, a, ha, e⟩ := mem_cone_cons.1 hc
    exact ⟨r, c, hr.le, hc, add_pos_of_pos_of_nonneg hr hc, 1, one_pos, a, ha, by rw [one_smul, e]⟩
  · convert Set.finite_empty
    exact Function.support_eq_empty_iff.2 (funext fun γ =>
      cross_of_not_injective ω y' b (fun h => ht ((smul_injective_iff γ).1 h)) y)

/-- **The signed count of the translates of a cycle is the same at two generic points.** -/
theorem sum_orbitDeg_eq {R : Type} [CommRing R] (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (b : S → V)
    (φ : V →ₗ[K] K) (hφ : ∀ c, 0 < φ (b c)) {y y' : V} (hy : 0 < φ y) (hy' : 0 < φ y')
    (hf : ∀ (m : ℕ) (t : Fin m → S), Function.Injective t → (meets K Γ b t y y').Finite)
    {z : C R S (n + 1)} (hz : d R S n z ∈ rel R Γ S n)
    (hs : ∀ s ∈ z.support, ∀ (γ : Γ) (i j), i ≠ j →
      ¬ Special (K := K) (Fin.cons (-y') (b ∘ (γ • s)) : Fin (n + 2) → V) i j y)
    (hs' : ∀ s ∈ z.support, ∀ (γ : Γ) (i j), i ≠ j →
      ¬ Special (K := K) (Fin.cons (-y) (b ∘ (γ • s)) : Fin (n + 2) → V) i j y') :
    (z.sum fun s a => a * (orbitDeg Γ ω b s y : R)) = z.sum fun s a => a * (orbitDeg Γ ω b s y' : R) := by
  let B : (Fin n → S) → ℤ := fun t => ∑ᶠ γ : Γ, cross ω y' (b ∘ (γ • t)) y
  let L : C R S n →ₗ[R] R := linearCombination R fun t => (B t : R)
  have hL : ∀ t, L (single t 1) = B t := fun t => by
    rw [linearCombination_single, one_smul]
  -- the summed crossing number respects the relations
  have hrel : rel R Γ S n ≤ LinearMap.ker L := by
    refine Submodule.span_le.2 ?_
    rintro _ ((⟨t, ht, rfl⟩ | ⟨t, g, rfl⟩) | ⟨t, π, rfl⟩) <;>
      simp only [SetLike.mem_coe, LinearMap.mem_ker, map_sub, map_smul, hL]
    · have : B t = 0 := finsum_eq_zero_of_forall_eq_zero fun γ =>
        cross_of_not_injective ω y' b (fun h => ht ((smul_injective_iff γ).1 h)) y
      rw [this, Int.cast_zero]
    · have : B (g • t) = B t := by
        refine Eq.trans (finsum_congr fun γ => ?_)
          (finsum_comp_equiv (Equiv.mulRight g) (f := fun γ : Γ => cross ω y' (b ∘ (γ • t)) y))
        rw [Equiv.coe_mulRight, mul_smul]
      rw [this, sub_self]
    · have : B (t ∘ π) = (Equiv.Perm.sign π : ℤ) * B t := by
        rw [mul_finsum]
        exact finsum_congr fun γ => cross_perm ω y' (b ∘ (γ • t)) π y
      rw [this, Int.cast_mul, smul_eq_mul, sub_self]
  have h0 : L (d R S n z) = 0 := hrel hz
  -- on the boundary of a simplex it is the change of the count
  have hd : ∀ s ∈ z.support, L (dS R s) = (orbitDeg Γ ω b s y : R) - orbitDeg Γ ω b s y' := fun s h => by
    have h1 : ∀ γ : Γ, deg ω (b ∘ (γ • s)) y - deg ω (b ∘ (γ • s)) y' =
        ∑ j : Fin (n + 1), (-1) ^ (j : ℕ) * cross ω y' (b ∘ (γ • (s ∘ j.succAbove))) y := fun γ =>
      deg_sub_deg hV ω (b ∘ (γ • s)) φ (fun k => hφ _) hy hy' (hs s h γ) (hs' s h γ)
    have f1 : Function.Injective s → {γ : Γ | y ∈ cone (K := K) (b ∘ (γ • s))}.Finite := fun hi =>
      (hf _ s hi).subset fun γ hγ => ⟨1, 0, by simpa using hγ⟩
    have f2 : Function.Injective s → {γ : Γ | y' ∈ cone (K := K) (b ∘ (γ • s))}.Finite := fun hi =>
      (hf _ s hi).subset fun γ hγ => ⟨0, 1, by simpa using hγ⟩
    rw [orbitDeg, orbitDeg, ← Int.cast_sub, ← finsum_sub_distrib (deg_support_finite ω b s f1)
      (deg_support_finite ω b s f2), finsum_congr h1, finsum_sum_comm _ _ fun j _ =>
        (cross_support_finite ω b (s ∘ j.succAbove) (hf n _)).subset fun γ hγ h0 => hγ <| by
          exact mul_eq_zero_of_right _ h0, dS, map_sum, Int.cast_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, hL, smul_eq_mul, ← mul_finsum]
    push_cast; rfl
  have h1 : L (d R S n z) = z.sum fun s a => a * ((orbitDeg Γ ω b s y : R) - orbitDeg Γ ω b s y') := by
    have e : d R S n z = ∑ s ∈ z.support, z s • dS R s := linearCombination_apply R z
    rw [e, map_sum]
    exact Finset.sum_congr rfl fun s h => by rw [map_smul, hd s h, smul_eq_mul]
  rw [h0, Finsupp.sum] at h1
  simp only [mul_sub, Finset.sum_sub_distrib] at h1
  exact sub_eq_zero.1 h1.symm

end MathlibExt.OrbitChains
