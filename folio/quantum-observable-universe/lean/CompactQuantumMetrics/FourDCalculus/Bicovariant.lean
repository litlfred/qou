import CompactQuantumMetrics.FourDCalculus.Coaction
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `V` is a Yetter–Drinfeld module over `O_q(SL_2)`

* `IsModule`: the operators `v ↦ v ◁ u i j` satisfy the defining relations of `O_q(SL_2)`, so they
  define a right module.
* `IsYD`: the compatibility of the action with the coaction, which says that the right coaction of
  the free left module `A ⊗ V` is a map of right modules when
  `v · u i j = ∑ k, u i k (v ◁ u k j)`. Thus `A ⊗ V` is a bicovariant bimodule.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- The defining relations of `O_q(SL_2)` for a right action. -/
structure IsModule {I : Type*} (a : Act R I) : Prop where
  ab : ∀ v, a 𝟎 𝟏 (a 𝟎 𝟎 v) = (q : R) • a 𝟎 𝟎 (a 𝟎 𝟏 v)
  ag : ∀ v, a 𝟏 𝟎 (a 𝟎 𝟎 v) = (q : R) • a 𝟎 𝟎 (a 𝟏 𝟎 v)
  bg : ∀ v, a 𝟏 𝟎 (a 𝟎 𝟏 v) = a 𝟎 𝟏 (a 𝟏 𝟎 v)
  bd : ∀ v, a 𝟏 𝟏 (a 𝟎 𝟏 v) = (q : R) • a 𝟎 𝟏 (a 𝟏 𝟏 v)
  gd : ∀ v, a 𝟏 𝟏 (a 𝟏 𝟎 v) = (q : R) • a 𝟏 𝟎 (a 𝟏 𝟏 v)
  det_left : ∀ v, a 𝟏 𝟏 (a 𝟎 𝟎 v) - (q : R) • a 𝟏 𝟎 (a 𝟎 𝟏 v) = v
  det_right : ∀ v, a 𝟎 𝟎 (a 𝟏 𝟏 v) - p • a 𝟎 𝟏 (a 𝟏 𝟎 v) = v

theorem actV_isModule : IsModule q (actV q) := by
  have h : (q : R) * p = 1 := q.mul_inv
  constructor <;> intro v <;> funext ⟨a, b⟩ <;> cases a <;> cases b <;>
    simp [actV_apply] <;> grind

/-- Compatibility of a right action with a right coaction: for `v · u i j = ∑ k, u i k (v ◁ u k j)`
on `A ⊗ I`, the coefficients of `u l i` in `Δ (v · u l j) = Δ v · Δ (u l j)`. -/
def IsYD {I : Type*} [Fintype I] [DecidableEq I] (a : Act R I) (U : Corep q I) : Prop :=
  ∀ (l j : E) (x y : I),
    ∑ i, ∑ z, (a i j (sg x) z) • (u q l i * U y z) =
      ∑ m, ∑ k, (a l m (sg k) y) • (U k x * u q m j)

variable {q}

theorem IsYD.tensor {I J : Type*} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    {a : Act R I} {b : Act R J} {U : Corep q I} {W : Corep q J} (ha : IsYD q a U)
    (hb : IsYD q b W) : IsYD q (actT a b) (coT q U W) := by
  rintro l j ⟨x1, x2⟩ ⟨y1, y2⟩
  have e : ∀ (i j : E) (x1 : I) (x2 : J) (z1 : I) (z2 : J),
      actT a b i j (sg (x1, x2)) (z1, z2) = ∑ k, a i k (sg x1) z1 * b k j (sg x2) z2 := by
    intro i j x1 x2 z1 z2
    have h1 : ∀ k, tmap (a i k) (b k j) (sg (x1, x2)) (z1, z2) =
        a i k (sg x1) z1 * b k j (sg x2) z2 := by
      intro k
      rw [tmap_apply]
      have : (fun i' => b k j (fun j' => (sg (x1, x2) : I × J → R) (i', j')) z2) =
          b k j (sg x2) z2 • sg x1 := by
        funext i'
        by_cases h : i' = x1
        · subst h
          have : (fun j' => (sg (i', x2) : I × J → R) (i', j')) = sg x2 := by
            funext j'; simp [sg]
          rw [this]; simp
        · have : (fun j' => (sg (x1, x2) : I × J → R) (i', j')) = 0 := by
            funext j'; simp [sg, h]
          rw [this]; simp [sg_ne h]
      simp only [this, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
    simp only [actT, LinearMap.sum_apply, Finset.sum_apply, h1]
  simp only [e, coT, Fintype.sum_prod_type]
  calc ∑ i, ∑ z1, ∑ z2, (∑ k, a i k (sg x1) z1 * b k j (sg x2) z2) •
        (u q l i * (U y1 z1 * W y2 z2))
      = ∑ k, ∑ z2, b k j (sg x2) z2 •
          ((∑ i, ∑ z1, a i k (sg x1) z1 • (u q l i * U y1 z1)) * W y2 z2) := by
        simp only [Fintype.sum_bool, Finset.sum_mul, Finset.smul_sum, add_mul, smul_add, add_smul,
          Finset.sum_add_distrib, smul_mul_assoc, smul_smul, mul_assoc, mul_comm (b _ _ _ _)]
        simp only [Finset.sum_comm (s := (Finset.univ : Finset J))]
        abel
    _ = ∑ m, ∑ k1, a l m (sg k1) y1 •
          (U k1 x1 * ∑ k, ∑ z2, b k j (sg x2) z2 • (u q m k * W y2 z2)) := by
        simp only [ha l _ x1 y1]
        simp only [Fintype.sum_bool, Finset.sum_mul, Finset.smul_sum, Finset.mul_sum, add_mul,
          mul_add, smul_add, Finset.sum_add_distrib, smul_mul_assoc, mul_smul_comm, mul_assoc]
        simp only [Finset.sum_comm (s := (Finset.univ : Finset J)), smul_comm (b _ _ _ _)]
        abel
    _ = _ := by
        simp only [hb _ j x2 y2]
        simp only [Fintype.sum_bool, Finset.smul_sum, Finset.mul_sum,
          mul_add, smul_add, add_smul, Finset.sum_add_distrib, mul_smul_comm, smul_smul, mul_assoc]
        abel

/-- The two crossings are maps of comodules. -/
theorem colin_crA (c : R) : IsColin q (coT q (u q) (u q)) (coT q (u q) (u q)) (crA q c) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩
  have hL : ∀ x', crA q c (sg x') (a, b) = c * (sg x' : P → R) (a, b) + cup q (a, b) *
      ((sg x' : P → R) (𝟏, 𝟎) - p * (sg x' : P → R) (𝟎, 𝟏)) := by
    intro x'; rw [crA_apply]; ring
  have hR : ∀ y : P, crA q c (sg (a', b')) y =
      c * (sg (a', b') : P → R) y + cap q (sg (a', b')) * cup q y := by
    intro y; rw [crA_apply, cap_apply]
  have h1 := congrArg (cup q (a, b) • ·) (cap_inv (q := q) a' b')
  have h2 := congrArg ((cap q (sg (a', b')) : R) • ·) (cup_inv (q := q) a b)
  simp only [smul_smul] at h1 h2
  have h3 : ∀ F : P → OqSU2 R q, ∑ y : P, (cap q (sg (a', b')) * cup q y : R) • F y =
      (cap q (sg (a', b')) : R) • (F (𝟎, 𝟏) - (q : R) • F (𝟏, 𝟎)) := by
    intro F
    simp only [mul_smul, ← Finset.smul_sum]
    congr 1
    simp [Fintype.sum_prod_type, cup, sub_eq_add_neg, add_comm]
  simp only [hL, hR, add_smul, Finset.sum_add_distrib, sum_sg, h3]
  congr 1
  · simp [sg]
  · simp only [coT] at h1 h2 ⊢
    rw [h1, h2, mul_comm]

theorem yd_crA (c : R) : IsYD q (actC (crA q c)) (u q) := by
  intro l j x y
  have h := colin_crA (q := q) c (l, y) (x, j)
  have e : ∀ (i m k z : E), actC (crA q c) i m (sg k) z = crA q c (sg (k, m)) (i, z) := by
    intro i m k z
    rw [actC_apply]
    refine congrArg (fun t => crA q c t (i, z)) (funext fun x => ?_)
    obtain ⟨x1, x2⟩ := x
    by_cases h1 : x1 = k <;> by_cases h2 : x2 = m <;> simp [sg, h1, h2]
  simp only [e]
  simp only [coT, Fintype.sum_prod_type] at h
  rw [← h, Finset.sum_comm]

/-- **`V` is a Yetter–Drinfeld module**, so `A ⊗ V` is a bicovariant bimodule. -/
theorem actV_isYD : IsYD q (actV (R := R) q) (coV q) := (yd_crA _).tensor (yd_crA _)

end QOU.FourDCalculus
