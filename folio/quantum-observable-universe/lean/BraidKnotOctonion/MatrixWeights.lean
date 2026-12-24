import BraidKnotOctonion.MatrixFock
import MathlibExt.QuantumCasimir.TypeA
import MathlibExt.QuantumCasimir.PreModule

/-!
# Weights on polynomials in a matrix

Let `d_a` be the degree of a monomial in the column `a`. Its weight is `μ_i = d_i − d_{i+1}`, a weight of `𝔰𝔩_{m+1}`.

* `wtP μ`: the projection to the monomials of weight `μ`.
* `Shift X β`: the operator `X` adds `β` to the weights.
* `rowsPre`: operators `E_i`, `F_i` that preserve the row degrees, shift the weights by `±α_i` and satisfy the relation for `[E_i, F_j]`
  make `rows ν` a weight module without Serre relations (`QPre`).

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- The degree of a column. -/
def cdeg (M : Exps m n) (a : Fin (m + 1)) : ℕ := ∑ p, M a p

/-- The weight of a monomial. -/
def wt (M : Exps m n) (i : Fin m) : ℤ := cdeg M i.castSucc - cdeg M i.succ

/-- The projection to weight `μ`. -/
noncomputable def wtP (R : Type*) [CommRing R] (m n : ℕ) (μ : Fin m → ℤ) : Module.End R (MFock R m n) :=
  mop id fun M => if wt M = μ then 1 else 0

theorem wtP_mon (μ : Fin m → ℤ) (M : Exps m n) :
    wtP R m n μ (Finsupp.single M 1) = if wt M = μ then Finsupp.single M 1 else 0 := by
  rw [wtP, mop_mon, id]; split_ifs
  · exact one_smul _ _
  · exact zero_smul _ _

theorem wtP_mul (μ ν : Fin m → ℤ) : wtP R m n μ * wtP R m n ν = if μ = ν then wtP R m n μ else 0 := ext_M fun M => by
  rw [Module.End.mul_apply, wtP_mon]
  by_cases h : wt M = ν
  · by_cases h2 : μ = ν
    · rw [if_pos h, if_pos h2]
    · rw [if_pos h, if_neg h2, wtP_mon, if_neg fun e => h2 (e.symm.trans h)]; rfl
  · rw [if_neg h, map_zero]
    split_ifs with h2
    · rw [wtP_mon, if_neg (h2 ▸ h)]
    · rfl

/-- `X` adds `β` to the weights. -/
def Shift (X : Module.End R (MFock R m n)) (β : Fin m → ℤ) : Prop := ∀ μ, X * wtP R m n μ = wtP R m n (μ + β) * X

theorem Shift.sum {ι : Type*} {s : Finset ι} {X : ι → Module.End R (MFock R m n)} {β : Fin m → ℤ} (h : ∀ i ∈ s, Shift (X i) β) :
    Shift (∑ i ∈ s, X i) β := fun μ => by
  rw [Finset.sum_mul, Finset.mul_sum]; exact Finset.sum_congr rfl fun i hi => h i hi μ

/-- An operator that carries monomials to multiples of monomials. -/
theorem shift_of_mon {X : Module.End R (MFock R m n)} {β : Fin m → ℤ}
    (h : ∀ M, ∃ (c : R) (M' : Exps m n), X (Finsupp.single M 1) = c • Finsupp.single M' 1 ∧ (c = 0 ∨ wt M' = wt M + β)) : Shift X β := fun μ =>
  ext_M fun M => by
    obtain ⟨c, M', e, hc⟩ := h M
    rw [Module.End.mul_apply, Module.End.mul_apply, wtP_mon, e, map_smul, wtP_mon]
    rcases hc with rfl | hc
    · rw [zero_smul]; split_ifs
      · rw [e, zero_smul]
      · rw [map_zero]
    · by_cases h1 : wt M = μ
      · rw [if_pos h1, if_pos (by rw [hc, h1]), e]
      · rw [if_neg h1, if_neg fun h2 => h1 (add_right_cancel (hc.symm.trans h2)), map_zero, smul_zero]

theorem cdeg_move {p : Fin (n + 1)} {a b : Fin (m + 1)} {M : Exps m n} (h : M b p ≠ 0) (c : Fin (m + 1)) :
    (cdeg (inc p a (dec p b M)) c : ℤ) = cdeg M c + (if c = a then 1 else 0) - if c = b then 1 else 0 := by
  have h1 : ∀ (N : Exps m n) (e : Fin (m + 1)), cdeg (inc p e N) c = cdeg N c + if c = e then 1 else 0 := fun N e => by
    have h2 : ∀ l, inc p e N c l = N c l + if l = p then (if c = e then 1 else 0) else 0 := fun l => by
      simp only [inc]
      by_cases h1 : c = e <;> by_cases h2 : l = p <;> simp [h1, h2]
    rw [cdeg, Finset.sum_congr rfl fun l _ => h2 l, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ p, if_pos (Finset.mem_univ _)]; rfl
  have h3 := h1 (dec p b M) b
  rw [inc_dec_self h] at h3
  rw [h1, h3]; push_cast; ring

theorem wt_raise {i : Fin m} {p : Fin (n + 1)} {M : Exps m n} (h : M i.succ p ≠ 0) :
    wt (inc p i.castSucc (dec p i.succ M)) = wt M + root (cartanA m) i := funext fun j => by
  rw [wt, Pi.add_apply, wt, root, cartanA_eq, cdeg_move h, cdeg_move h]
  simp only [rootCoord]; ring

theorem wt_lower {i : Fin m} {p : Fin (n + 1)} {M : Exps m n} (h : M i.castSucc p ≠ 0) :
    wt (inc p i.succ (dec p i.castSucc M)) = wt M - root (cartanA m) i := funext fun j => by
  rw [wt, Pi.sub_apply, wt, root, cartanA_eq, cdeg_move h, cdeg_move h]
  simp only [rootCoord]; ring

theorem wtP_stable (μ : Fin m → ℤ) (ν : Fin (n + 1) → ℕ) : ∀ f ∈ rows R m ν, wtP R m n μ f ∈ rows R m ν := rows_stable fun M hM => by
  rw [wtP_mon]; split_ifs
  · exact mon_mem_rows hM
  · exact Submodule.zero_mem _

/-- The weights of `rows ν`. -/
noncomputable def rowWts (m : ℕ) (ν : Fin (n + 1) → ℕ) : Finset (Fin m → ℤ) := (finite_rowSet (m := m) ν).toFinset.image wt

theorem sum_wtP {ν : Fin (n + 1) → ℕ} {M : Exps m n} (hM : M ∈ rowSet m ν) :
    ∑ μ ∈ rowWts m ν, wtP R m n μ (Finsupp.single M 1) = Finsupp.single M 1 := by
  simp only [wtP_mon]
  rw [Finset.sum_ite_eq, if_pos (show wt M ∈ rowWts m ν from Finset.mem_image_of_mem wt ((finite_rowSet ν).mem_toFinset.2 hM))]

theorem restrict_mul {V : Type*} [AddCommGroup V] [Module R V] {S : Submodule R V} {X Y Z : Module.End R V} (hX : ∀ f ∈ S, X f ∈ S)
    (hY : ∀ f ∈ S, Y f ∈ S) (hZ : ∀ f ∈ S, Z f ∈ S) (h : X * Y = Z) : X.restrict hX * Y.restrict hY = Z.restrict hZ :=
  LinearMap.ext fun f => Subtype.ext (LinearMap.congr_fun h f)

/-- **The polynomials with row degrees `ν` as a weight module.** -/
noncomputable def rowsPre (q : Rˣ) (ν : Fin (n + 1) → ℕ) (E F : Fin m → Module.End R (MFock R m n))
    (hE : ∀ i, ∀ f ∈ rows R m ν, E i f ∈ rows R m ν) (hF : ∀ i, ∀ f ∈ rows R m ν, F i f ∈ rows R m ν)
    (sE : ∀ i, Shift (E i) (root (cartanA m) i)) (sF : ∀ i, Shift (F i) (-root (cartanA m) i))
    (hEF : ∀ i j (M : Exps m n), (E i * F j - F j * E i) (Finsupp.single M 1) =
      if i = j then qIntZ q (wt M i) • Finsupp.single M 1 else 0) : QPre q (cartanA m) (fun _ => 1) (Module.End R (rows R m ν)) where
  E i := (E i).restrict (hE i)
  F i := (F i).restrict (hF i)
  S := rowWts m ν
  P μ := (wtP R m n μ).restrict (wtP_stable μ ν)
  P_mul μ μ' := LinearMap.ext fun f => Subtype.ext (by
    have h := LinearMap.congr_fun (wtP_mul (R := R) (m := m) (n := n) μ μ') f
    by_cases h1 : μ = μ' <;> simp only [h1, if_true, if_false] at h ⊢ <;> exact h)
  P_sum := LinearMap.ext fun f => Subtype.ext (by
    have h : ∀ f ∈ rows R m ν, (∑ μ ∈ rowWts m ν, wtP R m n μ) f = f := fun f hf => by
      rw [← Finsupp.sum_single f, Finsupp.sum, map_sum]
      refine Finset.sum_congr rfl fun M hM => ?_
      rw [← mul_one (f M), ← smul_eq_mul, ← Finsupp.smul_single, map_smul, LinearMap.sum_apply, sum_wtP (hf hM)]
    rw [LinearMap.sum_apply, AddSubmonoidClass.coe_finset_sum]
    refine Eq.trans ?_ (h f f.2)
    rw [LinearMap.sum_apply]; rfl)
  E_P i μ := LinearMap.ext fun f => Subtype.ext (LinearMap.congr_fun (sE i μ) f)
  F_P i μ := LinearMap.ext fun f => Subtype.ext (by
    have h := sF i μ
    rw [← sub_eq_add_neg] at h
    exact LinearMap.congr_fun h f)
  EF i j μ := LinearMap.ext fun f => Subtype.ext (by
    have h : (E i * F j - F j * E i) * wtP R m n μ = if i = j then qIntZ q (μ i) • wtP R m n μ else 0 := ext_M fun M => by
      rw [Module.End.mul_apply, wtP_mon]
      by_cases h1 : wt M = μ
      · rw [if_pos h1, hEF, h1]
        split_ifs
        · rw [LinearMap.smul_apply, wtP_mon, if_pos h1]
        · rfl
      · rw [if_neg h1, map_zero]
        split_ifs
        · rw [LinearMap.smul_apply, wtP_mon, if_neg h1, smul_zero]
        · rfl
    have h2 := LinearMap.congr_fun h f
    rw [pow_one]
    by_cases h1 : i = j <;> simp only [h1, if_true, if_false] at h2 ⊢ <;> exact h2)

end QOU.SchurWeyl.MatrixFock
