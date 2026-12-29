/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.Monoidal
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Fibre functors of every rank

Let `q` be a unit of a commutative ring `K`. The orthogonal sum of the form of the quantum plane and of the unit form on `n` letters
has loop value `n - (q + q⁻¹)`. Its functor is a faithful monoidal linear functor from the Temperley–Lieb category to the modules, and
the object with one strand goes to a free module of rank `n + 2` (`exists_fibre`). Over the complex numbers
every loop value has a faithful fibre functor of every rank at least two (`exists_fibre_complex`).

Over every commutative ring and for every loop value there is a monoidal linear functor of every rank at least three
(`exists_fibre_three_le`): the form with rows `(0, 1, 0)`, `(0, 0, 1)`, `(1, 0, -δ)` has loop value `δ`. If the form is unitary, the
rank is at most the absolute value of the loop value (`card_sq_le_normSq_loop`).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.FormFibre

open CategoryTheory MonoidalCategory RTL TLRect
open TLRectFibre (coeff coeff_rhoM rhoM_injective)

universe u

variable {K : Type u} [CommRing K]

section CapCup

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] {E X : ι → ι → K} {δ : K}

/-- The cap goes to the form, and the cup to the coform. -/
theorem formFunctor_cap_cup (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ) (a b : ι) :
    coeff ((formFunctor h1 h2 hδ).map (dg (TLRect.Cap 0))).hom ![] ![a, b] = E a b ∧
      coeff ((formFunctor h1 h2 hδ).map (dg (TLRect.Cup 0))).hom ![a, b] ![] = X a b := by
  have p1 : partner (TLRect.Cap 0).w 0 = 1 ∧ partner (TLRect.Cap 0).w 1 = 0 := by decide +kernel
  have p2 : partner (TLRect.Cup 0).w 0 = 1 ∧ partner (TLRect.Cup 0).w 1 = 0 := by decide +kernel
  constructor
  · refine (congrArg (fun F => coeff F _ _) (rhoM_dg E X (δ := δ) _)).trans ?_
    rw [coeff_rhoL]
    simp [wt, Wt, arcW, lab, wordAt, Finset.prod_range_succ, p1]
  · refine (congrArg (fun F => coeff F _ _) (rhoM_dg E X (δ := δ) _)).trans ?_
    rw [coeff_rhoL]
    simp [wt, Wt, arcW, lab, wordAt, Finset.prod_range_succ, p2]

end CapCup

/-- The letters: two for the quantum plane, `n` for the unit form. -/
abbrev Letter (n : ℕ) : Type := Fin 2 ⊕ Fin n

instance (n : ℕ) : Inhabited (Letter n) := ⟨Sum.inl 0⟩

/-- The orthogonal sum of a form and the unit form on `n` letters. -/
def sumForm {α : Type*} (n : ℕ) (E : α → α → K) : α ⊕ Fin n → α ⊕ Fin n → K
  | Sum.inl a, Sum.inl b => E a b
  | Sum.inr a, Sum.inr b => if a = b then 1 else 0
  | _, _ => 0

theorem sumForm_snake {α : Type*} [Fintype α] [DecidableEq α] (n : ℕ) {E X : α → α → K}
    (h : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0) (u b : α ⊕ Fin n) :
    ∑ a, sumForm n E u a * sumForm n X a b = if u = b then 1 else 0 := by
  rw [Fintype.sum_sum_type]
  rcases u with u | u <;> rcases b with b | b <;> simp [sumForm, h]

theorem sumForm_loop {α : Type*} [Fintype α] (n : ℕ) (E X : α → α → K) :
    ∑ a, ∑ b, sumForm n X a b * sumForm n E a b = n + ∑ a, ∑ b, X a b * E a b := by
  rw [Fintype.sum_sum_type]
  simp only [Fintype.sum_sum_type, sumForm, mul_zero, Finset.sum_const_zero, add_zero, zero_add]
  simp [add_comm]

theorem lab_inl {n : ℕ} {r s : ℕ} (x : Fin s → Fin 2) (y : Fin r → Fin 2) (p : ℕ) :
    lab (fun i => (Sum.inl (x i) : Letter n)) (fun i => Sum.inl (y i)) p = Sum.inl (TLRectFibre.lab x y p) := by
  have h : ∀ {t : ℕ} (z : Fin t → Fin 2) (k : ℕ), wordAt (fun i => (Sum.inl (z i) : Letter n)) k = Sum.inl (RTL.wordAt z k) := by
    intro t z k
    unfold wordAt RTL.wordAt
    split_ifs <;> rfl
  unfold lab TLRectFibre.lab
  split_ifs <;> exact h _ _

/-- On words in the first two letters the weight is the weight of the quantum plane. -/
theorem wt_inl (q : K) (n : ℕ) {r s : ℕ} (d : TLDiagram r s) (x : Fin s → Fin 2) (y : Fin r → Fin 2) :
    wt (sumForm n (capE q)) (sumForm n (cupX q)) d (fun i => Sum.inl (x i)) (fun i => Sum.inl (y i)) = rho q d x y := by
  rw [TLRectFibre.rho_eq_Wt, rho_eq_Wt, Wt, TLRectFibre.Wt]
  refine Finset.prod_congr rfl fun p _ => ?_
  split_ifs with h
  · unfold arcW TLRectFibre.arcW
    simp only [lab_inl, sumForm, Sum.inl.injEq]
  · rfl

/-- **Fibre functors of every rank.** For a unit `q` of a commutative ring and `δ = n - (q + q⁻¹)`, the Temperley–Lieb category with
loop value `δ` has a faithful monoidal linear functor to the modules that sends one strand to a free module of rank `n + 2`. -/
theorem exists_fibre {q δ : K} (hq : IsUnit q) (n : ℕ) (hδ : δ = n - (q + Ring.inverse q)) :
    ∃ F : TLCat K δ ⥤ ModuleCat.{u} K, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear K ∧ F.Faithful ∧
      Nonempty (Module.Basis (Fin (n + 2)) K (F.obj (obj δ 1))) := by
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have s1 : ∀ u b : Fin 2, ∑ a, capE q u a * cupX q a b = if u = b then 1 else 0 := by
    intro u b
    fin_cases u <;> fin_cases b <;> simp [Fin.sum_univ_two, capE, cupX, mul_comm, hqq]
  have s2 : ∀ a w : Fin 2, ∑ b, cupX q a b * capE q b w = if a = w then 1 else 0 := by
    intro u b
    fin_cases u <;> fin_cases b <;> simp [Fin.sum_univ_two, capE, cupX, hqq]
  have h1 := sumForm_snake n s1
  have h2 := sumForm_snake n s2
  have h3 : ∑ a, ∑ b, sumForm n (cupX q) a b * sumForm n (capE q) a b = δ := by
    rw [sumForm_loop, TLRectFibre.loop_val, hδ]; ring
  refine ⟨formFunctor h1 h2 h3, ⟨inferInstance⟩, inferInstance, inferInstance, ⟨fun {S T} f g h => ?_⟩, ⟨?_⟩⟩
  · have h4 : rhoM (sumForm n (capE q)) (sumForm n (cupX q)) f = rhoM (sumForm n (capE q)) (sumForm n (cupX q)) g :=
      congrArg ModuleCat.Hom.hom h
    -- the morphisms do not depend on the loop value, only their composition does
    let δ' : K := -(q + Ring.inverse q)
    let f' : obj δ' S.n ⟶ obj δ' T.n := (f : TLDiagram S.n T.n → K)
    let g' : obj δ' S.n ⟶ obj δ' T.n := (g : TLDiagram S.n T.n → K)
    refine rhoM_injective (q := q) (δ := δ') hq rfl S.n T.n (a₁ := f') (a₂ := g') (TLRectFibre.ext_coeff fun x y => ?_)
    have h5 := congrArg (fun F => coeff F (fun i => (Sum.inl (x i) : Letter n)) fun i => Sum.inl (y i)) h4
    simp only [FormFibre.coeff_rhoM, wt_inl] at h5
    rw [TLRectFibre.coeff_rhoM, TLRectFibre.coeff_rhoM]
    exact h5
  · exact (Pi.basisFun K (Fin 1 → Letter n)).reindex ((Equiv.funUnique (Fin 1) (Letter n)).trans
      (finSumFinEquiv.trans (finCongr (Nat.add_comm 2 n))))

/-- **Every rank at least two**, as soon as `q² + (δ - n) q + 1 = 0` has a solution in `K`. This holds for every `δ` and `n` over an
algebraically closed field. -/
theorem exists_fibre_of_root {q δ : K} (n : ℕ) (h : q ^ 2 + (δ - n) * q + 1 = 0) :
    ∃ F : TLCat K δ ⥤ ModuleCat.{u} K, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear K ∧ F.Faithful ∧
      Nonempty (Module.Basis (Fin (n + 2)) K (F.obj (obj δ 1))) := by
  have h1 : q * (n - δ - q) = 1 := by linear_combination -h
  have hq : IsUnit q := isUnit_iff_exists_inv.2 ⟨_, h1⟩
  refine exists_fibre hq n ?_
  have h2 : Ring.inverse q = n - δ - q := hq.mul_left_cancel (by rw [Ring.mul_inverse_cancel q hq, h1])
  rw [h2]; ring

/-- A form of rank three with entries `0`, `1` and `-δ`. -/
def threeForm (δ : K) : Fin 3 → Fin 3 → K := ![![0, 1, 0], ![0, 0, 1], ![1, 0, -δ]]

/-- The inverse of `threeForm`. -/
def threeCoform (δ : K) : Fin 3 → Fin 3 → K := ![![0, δ, 1], ![1, 0, 0], ![0, 1, 0]]

/-- **Every rank at least three, over every commutative ring and for every loop value.** -/
theorem exists_fibre_three_le (δ : K) (n : ℕ) :
    ∃ F : TLCat K δ ⥤ ModuleCat.{u} K, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear K ∧
      Nonempty (Module.Basis (Fin (n + 3)) K (F.obj (obj δ 1))) := by
  have s1 : ∀ u b : Fin 3, ∑ a, threeForm (δ - n) u a * threeCoform (δ - n) a b = if u = b then 1 else 0 := by
    intro u b
    fin_cases u <;> fin_cases b <;> simp [Fin.sum_univ_three, threeForm, threeCoform]
  have s2 : ∀ a w : Fin 3, ∑ b, threeCoform (δ - n) a b * threeForm (δ - n) b w = if a = w then 1 else 0 := by
    intro u b
    fin_cases u <;> fin_cases b <;> simp [Fin.sum_univ_three, threeForm, threeCoform]
  have h3 : ∑ a, ∑ b, sumForm n (threeCoform (δ - n)) a b * sumForm n (threeForm (δ - n)) a b = δ := by
    rw [sumForm_loop]; simp [Fin.sum_univ_three, threeForm, threeCoform]
  haveI : Inhabited (Fin 3 ⊕ Fin n) := ⟨Sum.inl 0⟩
  exact ⟨formFunctor (sumForm_snake n s1) (sumForm_snake n s2) h3, ⟨inferInstance⟩, inferInstance, inferInstance,
    ⟨(Pi.basisFun K (Fin 1 → Fin 3 ⊕ Fin n)).reindex ((Equiv.funUnique (Fin 1) (Fin 3 ⊕ Fin n)).trans
      (finSumFinEquiv.trans (finCongr (Nat.add_comm 3 n))))⟩⟩

/-- **Unitary forms have large loop value.** If the coform of a complex form of rank `n` is a multiple of its adjoint, then the loop
value has absolute value at least `n`. -/
theorem card_sq_le_normSq_loop {ι : Type*} [Fintype ι] [DecidableEq ι] {E X : ι → ι → ℂ} {δ ε : ℂ}
    (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ)
    (hX : ∀ a b, X a b = ε * star (E a b)) : (Fintype.card ι : ℝ) ^ 2 ≤ Complex.normSq δ := by
  let N : ℝ := ∑ a, ∑ b, Complex.normSq (E a b)
  have h2 : δ = ε * (N : ℂ) := by
    rw [← hδ]
    simp only [N, Complex.ofReal_sum, Finset.mul_sum, hX, mul_assoc]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [Complex.normSq_eq_conj_mul_self]; rfl
  -- the trace of `E X = 1`
  have h3 : ε * ∑ u, ∑ a, E u a * star (E a u) = Fintype.card ι := by
    have h : ∀ u, ε * ∑ a, E u a * star (E a u) = 1 := fun u => by
      rw [← (h1 u u).trans (if_pos rfl), Finset.mul_sum]
      exact Finset.sum_congr rfl fun a _ => by rw [hX]; ring
    rw [Finset.mul_sum, Finset.sum_congr rfl fun u _ => h u]; simp
  let z : ℂ := ∑ u, ∑ a, E u a * star (E a u)
  have hz : star z = z := by
    simp only [z, star_sum, star_mul', star_star]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => mul_comm _ _
  have him : z.im = 0 := Complex.conj_eq_iff_im.1 hz
  have hre : z.re ^ 2 ≤ N ^ 2 := by
    have hs : N = ∑ u, ∑ a, Complex.normSq (E a u) := Finset.sum_comm
    have e1 : z.re = ∑ u, ∑ a, ((E u a).re * (E a u).re + (E u a).im * (E a u).im) := by
      simp [z, Complex.mul_re]
    have h : ∀ s : ℝ, s ^ 2 = 1 → s * z.re ≤ N := fun s hs1 => by
      have e2 : 2 * N - 2 * (s * z.re) = ∑ u, ∑ a, (((E u a).re - s * (E a u).re) ^ 2 + ((E u a).im - s * (E a u).im) ^ 2) := by
        rw [two_mul N]
        nth_rewrite 2 [hs]
        rw [e1]
        simp only [N, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun a _ => ?_
        rw [Complex.normSq_apply, Complex.normSq_apply]
        linear_combination (-(E a u).re ^ 2 - (E a u).im ^ 2) * hs1
      have e3 : (0 : ℝ) ≤ 2 * N - 2 * (s * z.re) := by rw [e2]; positivity
      linarith
    exact sq_le_sq' (by linarith [h (-1) (by norm_num)]) (by linarith [h 1 (by norm_num)])
  have h4 : (Fintype.card ι : ℝ) ^ 2 = Complex.normSq ε * z.re ^ 2 := by
    have h := congrArg Complex.normSq h3
    rw [Complex.normSq_mul, Complex.normSq_natCast, Complex.normSq_apply z, him] at h
    linear_combination -h
  rw [h4, h2, Complex.normSq_mul, Complex.normSq_ofReal, ← sq]
  exact mul_le_mul_of_nonneg_left hre (Complex.normSq_nonneg ε)

/-- Over the complex numbers every loop value has a faithful fibre functor of every rank at least two. -/
theorem exists_fibre_complex (δ : ℂ) (n : ℕ) :
    ∃ F : TLCat ℂ δ ⥤ ModuleCat.{0} ℂ, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear ℂ ∧ F.Faithful ∧
      Nonempty (Module.Basis (Fin (n + 2)) ℂ (F.obj (obj δ 1))) := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq ((δ - n) ^ 2 - 4) (n := 2) (by norm_num)
  exact exists_fibre_of_root (q := (z - (δ - n)) / 2) n (by linear_combination hz / 4)

/-- Over the real numbers the same holds for `δ ≤ n - 2`, in particular for `δ = -(q + q⁻¹)` with `q > 0`. -/
theorem exists_fibre_real {δ : ℝ} {n : ℕ} (h : δ ≤ n - 2) :
    ∃ F : TLCat ℝ δ ⥤ ModuleCat.{0} ℝ, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear ℝ ∧ F.Faithful ∧
      Nonempty (Module.Basis (Fin (n + 2)) ℝ (F.obj (obj δ 1))) := by
  obtain ⟨z, hz⟩ := Real.isSquare_iff.2 (show 0 ≤ (δ - n) ^ 2 - 4 by nlinarith)
  exact exists_fibre_of_root (q := (z - (δ - n)) / 2) n (by linear_combination -hz / 4)

end QOU.HeckeTemperleyLieb.FormFibre
