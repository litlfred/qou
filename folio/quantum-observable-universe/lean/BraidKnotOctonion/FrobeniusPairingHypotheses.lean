import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination

/-!
# Both hypotheses of the uniqueness of the Frobenius pairing are needed

The endomorphisms of `Rⁿ`, that is the square arrays of size `n`,
  form a central algebra but have non-symmetric Frobenius forms. The ring `R × R` is commutative but not central, and
has two symmetric Frobenius forms that are not proportional. A functional `l` on `B` is non-degenerate when each functional on `B` is
`x ↦ l (a x)` for exactly one `a`.
-/

namespace QOU.BraidKnot.FrobeniusPairingHypotheses

open scoped TensorProduct
open Finset

/-- An additive `R`-homogeneous functional. -/
def IsFunctional (R : Type*) {B : Type*} [CommRing R] [Ring B] [Algebra R B] (l : B → R) : Prop :=
  (∀ x y, l (x + y) = l x + l y) ∧ ∀ (r : R) x, l (r • x) = r * l x

/-- Each functional on `B` is `x ↦ l (a x)` for exactly one `a`. -/
def IsNondegenerate (R : Type*) {B : Type*} [CommRing R] [Ring B] [Algebra R B] (l : B → R) : Prop :=
  ∀ m : B → R, IsFunctional R m → ∃! a : B, ∀ x, l (a * x) = m x

/-- `l (x y) = l (y x)`. -/
def IsSymmetric {R B : Type*} [Ring B] (l : B → R) : Prop := ∀ x y, l (x * y) = l (y * x)

/-- The centre of `B` is the ring `R`: each central element is `r · 1` for exactly one `r`. -/
def IsCentralOver (R B : Type*) [CommRing R] [Ring B] [Algebra R B] : Prop :=
  ∀ z : B, (∀ x, z * x = x * z) → ∃! r : R, z = r • (1 : B)

section Arrays

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The endomorphisms of `Rⁿ`. -/
abbrev Sq (R : Type*) [CommRing R] (n : ℕ) := Module.End R (Fin n → R)

/-- The endomorphism `v ↦ v_j e_i`, the array with one entry `1`. -/
def unit (i j : Fin n) : Sq R n := (LinearMap.proj j).smulRight (Pi.single i 1)

theorem unit_apply (i j : Fin n) (v : Fin n → R) : unit i j v = v j • (Pi.single i 1 : Fin n → R) := rfl

theorem trace_smulRight (f : (Fin n → R) →ₗ[R] R) (x : Fin n → R) : LinearMap.trace R _ (f.smulRight x) = f x := by
  rw [show f.smulRight x = dualTensorHom R _ _ (f ⊗ₜ[R] x) from LinearMap.ext fun v => by simp, LinearMap.trace_eq_contract_apply]
  simp

theorem trace_mul_unit (a : Sq R n) (i j : Fin n) : LinearMap.trace R _ (a * unit i j) = a (Pi.single i 1) j := by
  rw [show a * unit i j = (LinearMap.proj j).smulRight (a (Pi.single i 1)) from LinearMap.ext fun v => by simp [unit_apply],
    trace_smulRight]
  rfl

theorem sum_units (x : Sq R n) : x = ∑ i, ∑ j, x (Pi.single j 1) i • unit i j := by
  refine LinearMap.pi_ext' fun k => LinearMap.ext_ring (funext fun l => ?_)
  simp only [LinearMap.comp_apply, LinearMap.single_apply, LinearMap.sum_apply, LinearMap.smul_apply, unit_apply, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul]
  rw [sum_eq_single l (fun i _ hi => sum_eq_zero fun j _ => by simp [hi.symm]) (by simp),
    sum_eq_single k (fun j _ hj => by simp [hj]) (by simp)]
  simp

theorem functional_sum {B ι : Type*} [Ring B] [Algebra R B] {l : B → R} (h : IsFunctional R l) (s : Finset ι) (f : ι → B) :
    l (∑ i ∈ s, f i) = ∑ i ∈ s, l (f i) := by
  have h0 : l 0 = 0 := by simpa using h.2 0 0
  induction s using Finset.cons_induction with
  | empty => simpa using h0
  | cons i s hi ih => rw [sum_cons, sum_cons, h.1, ih]

theorem functional_ext {l m : Sq R n → R} (hl : IsFunctional R l) (hm : IsFunctional R m) (h : ∀ i j, l (unit i j) = m (unit i j))
    (x : Sq R n) : l x = m x := by
  rw [sum_units x, functional_sum hl, functional_sum hm]
  refine sum_congr rfl fun i _ => ?_
  rw [functional_sum hl, functional_sum hm]
  exact sum_congr rfl fun j _ => by rw [hl.2, hm.2, h]

/-- The functional `x ↦ tr (a x)`. -/
noncomputable def tr (a x : Sq R n) : R := LinearMap.trace R _ (a * x)

theorem tr_functional (a : Sq R n) : IsFunctional R (tr a) :=
  ⟨fun x y => by rw [tr, mul_add, map_add]; rfl, fun r x => by rw [tr, mul_smul_comm, map_smul]; rfl⟩

/-- Two arrays with the same trace functional are equal. -/
theorem tr_injective {a b : Sq R n} (h : ∀ x, tr a x = tr b x) : a = b := by
  refine LinearMap.pi_ext' fun k => LinearMap.ext_ring (funext fun l => ?_)
  have := h (unit k l)
  rw [tr, tr, trace_mul_unit, trace_mul_unit] at this
  exact this

theorem tr_nondegenerate {a : Sq R n} (ha : IsUnit a) : IsNondegenerate R (tr a) := fun m hm => by
  obtain ⟨u, rfl⟩ := ha
  let c : Sq R n := ∑ i, ∑ j, m (unit j i) • unit i j
  have hc : ∀ x, tr c x = m x := functional_ext (tr_functional c) hm fun i j => by
    rw [tr, trace_mul_unit]
    simp only [c, LinearMap.sum_apply, LinearMap.smul_apply, unit_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    rw [sum_eq_single j (fun k _ hk => sum_eq_zero fun l _ => by simp [hk.symm]) (by simp),
      sum_eq_single i (fun l _ hl => by simp [hl]) (by simp)]
    simp
  refine ⟨↑u⁻¹ * c, fun x => ?_, fun b hb => ?_⟩
  · rw [← hc x, tr, tr, ← mul_assoc, ← mul_assoc, u.mul_inv, one_mul]
  · have : (u : Sq R n) * b = c := tr_injective fun x => by rw [hc x, ← hb x, tr, tr, mul_assoc]
    rw [← this, ← mul_assoc, u.inv_mul, one_mul]

theorem tr_symmetric_iff (a : Sq R n) : IsSymmetric (tr a) ↔ ∀ y, a * y = y * a := by
  refine ⟨fun h y => tr_injective fun x => ?_, fun h x y => ?_⟩
  · have := h y x
    rw [tr, tr, ← mul_assoc, ← mul_assoc, mul_assoc a x y, ← mul_assoc, LinearMap.trace_mul_comm R (a * x) y, ← mul_assoc] at this
    exact this
  · rw [tr, tr, ← mul_assoc, h x, mul_assoc, LinearMap.trace_mul_comm R, mul_assoc]

theorem arrays_central [NeZero n] : IsCentralOver R (Sq R n) := fun z hz => by
  have key : ∀ v, z v = z (Pi.single 0 1) 0 • v := fun v => funext fun l => by
    have h := congrFun (LinearMap.congr_fun (hz ((LinearMap.proj 0).smulRight v)) (Pi.single 0 1)) l
    simpa using h
  refine ⟨z (Pi.single 0 1) 0, LinearMap.ext fun v => key v, fun s hs => ?_⟩
  rw [hs]; simp

/-- An invertible array that is not a multiple of `1`. -/
theorem exists_nonscalar [Nontrivial R] (hn : 2 ≤ n) : ∃ a : Sq R n, IsUnit a ∧ ∀ c : R, a ≠ c • 1 := by
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  have ij : i ≠ j := by simp [i, j]
  have sq : unit i j * unit i j = (0 : Sq R n) := by
    refine LinearMap.ext fun v => ?_
    rw [Module.End.mul_apply, unit_apply, unit_apply]; simp [ij.symm]
  refine ⟨1 + unit i j, ⟨⟨1 + unit i j, 1 - unit i j, ?_, ?_⟩, rfl⟩, fun c h => ?_⟩
  · rw [mul_sub, mul_one, add_mul, one_mul, sq]; simp
  · rw [sub_mul, mul_add, mul_one, one_mul, mul_add, sq]; simp
  · have := congrFun (LinearMap.congr_fun h (Pi.single j 1)) i
    simp [unit_apply, ij] at this

end Arrays

/-- **Every item of the page.** `R` is a commutative ring with `1 ≠ 0`.

1. For `n ≥ 2` the algebra `M_n(R)`, as the endomorphisms of `Rⁿ`,
  is central. For an invertible `a` that is not a multiple of `1` the form `x ↦ tr (a x)` is
   non-degenerate, not symmetric, and not proportional to the trace; such `a` exist. The trace is symmetric and non-degenerate.
2. If `2` is invertible, the forms `(x, y) ↦ x + y` and `(x, y) ↦ x + 2 y` on `R × R` are non-degenerate and symmetric, the second is the
   first after multiplication by the unit `(1, 2)`, they are not proportional, and `R × R` is commutative but not central. -/
theorem pairing_hypotheses_every_item {R : Type*} [CommRing R] [Nontrivial R] :
    (∀ n : ℕ, 2 ≤ n → IsCentralOver R (Sq R n) ∧
      (∀ a : Sq R n, IsUnit a → (∀ c : R, a ≠ c • 1) → IsFunctional R (tr a) ∧ IsNondegenerate R (tr a) ∧ ¬ IsSymmetric (tr a) ∧
        ¬ ∃ c : R, ∀ x : Sq R n, LinearMap.trace R _ (a * x) = c * LinearMap.trace R _ x) ∧
      (∃ a : Sq R n, IsUnit a ∧ ∀ c : R, a ≠ c • 1) ∧
      IsFunctional R (tr (1 : Sq R n)) ∧ IsNondegenerate R (tr (1 : Sq R n)) ∧ IsSymmetric (tr (1 : Sq R n))) ∧
    (IsUnit (2 : R) →
      (IsFunctional R (fun x : R × R => x.1 + x.2) ∧ IsNondegenerate R (fun x : R × R => x.1 + x.2) ∧ IsSymmetric fun x : R × R => x.1
        + x.2) ∧
      (IsFunctional R (fun x : R × R => x.1 + 2 * x.2) ∧ IsNondegenerate R (fun x : R × R => x.1 + 2 * x.2) ∧
        IsSymmetric fun x : R × R => x.1 + 2 * x.2) ∧
      (IsUnit ((1, 2) : R × R) ∧ ∀ x : R × R, x.1 + 2 * x.2 = (((1, 2) : R × R) * x).1 + (((1, 2) : R × R) * x).2) ∧
      (¬ ∃ c : R, ∀ x : R × R, x.1 + 2 * x.2 = c * (x.1 + x.2)) ∧ (∀ x y : R × R, x * y = y * x) ∧ ¬ IsCentralOver R (R × R)) := by
  refine ⟨fun n hn => ?_, fun h2 => ?_⟩
  · haveI : NeZero n := ⟨by omega⟩
    have hz := arrays_central (R := R) (n := n)
    refine ⟨hz, fun a ha hs => ⟨tr_functional a, tr_nondegenerate ha, fun h => ?_, fun ⟨c, h⟩ => hs c (tr_injective fun x => ?_)⟩,
      exists_nonscalar hn, tr_functional 1, tr_nondegenerate isUnit_one, (tr_symmetric_iff 1).2 fun y => by simp⟩
    · obtain ⟨r, hr, _⟩ := hz a ((tr_symmetric_iff a).1 h)
      exact hs r hr
    · rw [tr, tr, h x, smul_mul_assoc, one_mul, map_smul, smul_eq_mul]
  · obtain ⟨u, hu⟩ := h2
    have hi : (2 : R) * ↑u⁻¹ = 1 := by rw [← hu, u.mul_inv]
    have split : ∀ m : R × R → R, IsFunctional R m → ∀ x : R × R, m x = x.1 * m (1, 0) + x.2 * m (0, 1) := fun m hm x => by
      rw [← hm.2, ← hm.2, ← hm.1]; congr 1; ext <;> simp
    refine ⟨⟨⟨fun x y => by simp; ring, fun r x => by simp; ring⟩, fun m hm => ⟨(m (1, 0), m (0, 1)), fun x => ?_, fun b hb => ?_⟩,
        fun x y => by simp only [mul_comm x y]⟩,
      ⟨⟨fun x y => by simp; ring, fun r x => by simp; ring⟩, fun m hm => ⟨(m (1, 0), ↑u⁻¹ * m (0, 1)), fun x => ?_, fun b hb => ?_⟩,
        fun x y => by simp only [mul_comm x y]⟩,
      ⟨⟨⟨(1, 2), (1, ↑u⁻¹), ?_, ?_⟩, rfl⟩, fun x => by simp⟩, fun ⟨c, h⟩ => ?_, fun x y => mul_comm x y, fun h => ?_⟩
    · rw [split m hm x]; simp; ring
    · have e1 := hb (1, 0); have e2 := hb (0, 1)
      simp at e1 e2
      exact Prod.ext e1 e2
    · rw [split m hm x]; simp only [Prod.fst_mul, Prod.snd_mul]; linear_combination x.2 * m (0, 1) * hi
    · have e1 := hb (1, 0); have e2 := hb (0, 1)
      simp at e1 e2
      refine Prod.ext e1 ?_
      simp only
      linear_combination ↑u⁻¹ * e2 - b.2 * hi
    · ext <;> simp [hi]
    · ext <;> simp [← hu]
    · have e1 := h (1, 0); have e2 := h (0, 1)
      simp at e1 e2
      exact one_ne_zero (α := R) (by linear_combination e2 - e1)
    · obtain ⟨r, hr, _⟩ := h (1, 0) fun x => mul_comm _ _
      have e1 := congrArg Prod.fst hr; have e2 := congrArg Prod.snd hr
      simp at e1 e2
      exact one_ne_zero (α := R) (by rw [e1, ← e2])

end QOU.BraidKnot.FrobeniusPairingHypotheses
