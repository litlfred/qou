import QOU.MathlibExt.RiemannHurwitz.FourPointCover

/-!
# Bring's curve from the symmetry of four branch points

See `FourPointCover`. Main results:

* `IsFourPoint.isBringModel_or_quadratic`
* `exists_fourPoint`
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction IntermediateField

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {σ : E ≃ₐ[k] E}
  {ν₀ : curvePoints k E} {x y : E} {μ : Fin 3 → curvePoints k E} {c : Fin 3 → k} {n : Fin 3 → ℕ}

theorem IsFourPoint.reindex (h : IsFourPoint σ ν₀ x y μ c n) (e : Equiv.Perm (Fin 3)) :
    IsFourPoint σ ν₀ x y (μ ∘ e) (c ∘ e) (n ∘ e) where
  trans := h.trans
  ne_zero := h.ne_zero
  rel := h.rel.trans (Equiv.prod_comp e fun i => (x - algebraMap k E (c i)) ^ n i).symm
  gen := h.gen
  inj := h.inj.comp e.injective
  pos i := h.pos _
  lt i := h.lt _
  sum := by
    have := Equiv.sum_comp e n
    simp only [Function.comp]
    rw [this]; exact h.sum
  fix₀ := h.fix₀
  fix i := h.fix _
  all ν hν := (h.all ν hν).imp id fun ⟨i, hi⟩ => ⟨e.symm i, by simp [hi]⟩
  ne i := h.ne _
  inj' := h.inj'.comp e.injective
  ord_y i := h.ord_y _
  ord_y₀ := by
    have := Equiv.sum_comp e n
    simp only [Function.comp]
    rw [this]; exact h.ord_y₀
  ord₀ i := h.ord₀ _
  ord i := h.ord _
  ord' i := h.ord' _
  symm := h.symm

/-- The four fixed points. -/
def fourPts (ν₀ : curvePoints k E) (μ : Fin 3 → curvePoints k E) : Fin 4 → curvePoints k E :=
  ![ν₀, μ 0, μ 1, μ 2]

theorem IsFourPoint.pts_injective (h : IsFourPoint σ ν₀ x y μ c n) :
    Function.Injective (fourPts ν₀ μ) := by
  have h0 := h.ne
  have h1 := h.inj'
  have h01 := h1.ne (show (0 : Fin 3) ≠ 1 by decide)
  have h02 := h1.ne (show (0 : Fin 3) ≠ 2 by decide)
  have h12 := h1.ne (show (1 : Fin 3) ≠ 2 by decide)
  intro i j hij
  fin_cases i <;> fin_cases j <;>
    first
    | rfl
    | exact absurd hij (h0 _).symm
    | exact absurd hij (h0 _)
    | exact absurd hij h01
    | exact absurd hij h02
    | exact absurd hij h12
    | exact absurd hij.symm h01
    | exact absurd hij.symm h02
    | exact absurd hij.symm h12

theorem IsFourPoint.pts_fix (h : IsFourPoint σ ν₀ x y μ c n) (l : Fin 4) :
    σ • fourPts ν₀ μ l = fourPts ν₀ μ l := by
  fin_cases l
  · exact h.fix₀
  · exact h.fix 0
  · exact h.fix 1
  · exact h.fix 2

theorem IsFourPoint.exists_pts (h : IsFourPoint σ ν₀ x y μ c n) {ν : curvePoints k E}
    (hν : σ • ν = ν) : ∃ l, fourPts ν₀ μ l = ν := by
  rcases h.all ν hν with rfl | ⟨i, rfl⟩
  · exact ⟨0, rfl⟩
  · fin_cases i
    · exact ⟨1, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨3, rfl⟩

/-- Automorphisms that normalise the group of `σ` move each fixed point to each other one. -/
def IsSymmetric (σ : E ≃ₐ[k] E) : Prop :=
  ∀ ν ν' : curvePoints k E, σ • ν = ν → σ • ν' = ν' →
    ∃ (τ : E ≃ₐ[k] E) (a : ℕ), σ * τ = τ * σ ^ a ∧ τ • ν = ν'

/-- Up to order and a power of `y`, the exponents are `1, 1, -1, -1` or `2, 1, -1, -2`. -/
theorem IsFourPoint.exponents (h : IsFourPoint σ ν₀ x y μ c n) (hs : IsSymmetric σ) :
    ∃ e : Equiv.Perm (Fin 3), ∃ u v : ZMod 5, u * v = 1 ∧ u * n (e 0) = 1 ∧ u * n (e 1) = 4 ∧
      (u * n (e 2) = 4 ∨ u * n (e 2) = 3) := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have hn0 : ∀ i, (n i : ZMod 5) ≠ 0 := fun i h0 => by
    rw [ZMod.natCast_eq_zero_iff] at h0
    have := Nat.le_of_dvd (h.pos i) h0
    have := h.lt i
    omega
  have hs0 : (n 0 : ZMod 5) + n 1 + n 2 ≠ 0 := fun h0 => h.sum (by
    rw [Fin.sum_univ_three, ← ZMod.natCast_eq_zero_iff]
    exact_mod_cast h0)
  refine exponents_mod_five (fun i => (n i : ZMod 5)) hn0 hs0 ?_
  set A : Fin 4 → ZMod 5 := ![-(n 0 + n 1 + n 2 : ZMod 5), n 0, n 1, n 2] with hA
  have hA0 : ∀ l, A l ≠ 0 := fun l => by
    fin_cases l
    · exact neg_ne_zero.2 hs0
    · exact hn0 0
    · exact hn0 1
    · exact hn0 2
  have hAy : ∀ l, (((fourPts ν₀ μ l).1 y : ℤ) : ZMod 5) = A l := fun l => by
    fin_cases l
    · change ((ν₀.1 y : ℤ) : ZMod 5) = -(n 0 + n 1 + n 2 : ZMod 5)
      rw [h.ord_y₀, Fin.sum_univ_three]; push_cast; ring
    · change (((μ 0).1 y : ℤ) : ZMod 5) = n 0
      rw [h.ord_y]; push_cast; rfl
    · change (((μ 1).1 y : ℤ) : ZMod 5) = n 1
      rw [h.ord_y]; push_cast; rfl
    · change (((μ 2).1 y : ℤ) : ZMod 5) = n 2
      rw [h.ord_y]; push_cast; rfl
  have key : ∀ i j, (Finset.univ.filter fun l => A l = A i).card ≤
      (Finset.univ.filter fun l => A l = A j).card := fun i j => by
    obtain ⟨τ, a, h1, h2⟩ := hs _ _ (h.pts_fix i) (h.pts_fix j)
    have h3 := fun l => h.symm τ a h1 _ (h.pts_fix l)
    choose π hπ using fun l => h.exists_pts (h3 l).1
    have h4 : ∀ l, A l = a * A (π l) := fun l => by
      have h5 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 5).2 (h3 l).2
      rw [← hπ l] at h5
      push_cast at h5
      rw [hAy, hAy] at h5
      exact sub_eq_zero.1 h5
    have h6 : π i = j := h.pts_injective ((hπ i).trans h2)
    refine Finset.card_le_card_of_injOn π (fun l hl => ?_) fun l _ l' _ hll => ?_
    · simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hl ⊢
      rw [h4 l, h4 i, h6] at hl
      exact mul_left_cancel₀ (fun h0 => hA0 i (by rw [h4 i, h0, zero_mul])) hl
    · have := (hπ l).symm.trans ((congrArg _ hll).trans (hπ l'))
      exact h.pts_injective (smul_left_cancel τ this)
  exact fun i j => le_antisymm (key i j) (key j i)

theorem exponents_cases : ∀ a ∈ Finset.Ico (1 : ℕ) 5, ∀ b ∈ Finset.Ico (1 : ℕ) 5,
    ∀ d ∈ Finset.Ico (1 : ℕ) 5,
    ∀ u v : ZMod 5, u * v = 1 → u * a = 1 → u * b = 4 → u * d = 3 →
      (a = 1 ∧ b = 4 ∧ d = 3) ∨ (a = 2 ∧ b = 3 ∧ d = 1) ∨ (a = 3 ∧ b = 2 ∧ d = 4) ∨
        (a = 4 ∧ b = 1 ∧ d = 2) := by decide +kernel

section symmetry

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- For the exponents `2, 1, -1, -2`, the branch points are harmonic: `c₀ + c₁ = 2 c₂`. -/
theorem IsFourPoint.midpoint (h : IsFourPoint σ ν₀ x y μ c n) (hs : IsSymmetric σ) {u v : ZMod 5}
    (huv : u * v = 1) (h0 : u * n 0 = 1) (h1 : u * n 1 = 4) (h2 : u * n 2 = 3) :
    c 0 + c 1 = 2 * c 2 := by
  have hn := exponents_cases (n 0) (Finset.mem_Ico.2 ⟨h.pos 0, h.lt 0⟩) (n 1)
    (Finset.mem_Ico.2 ⟨h.pos 1, h.lt 1⟩) (n 2) (Finset.mem_Ico.2 ⟨h.pos 2, h.lt 2⟩) u v huv h0 h1 h2
  obtain ⟨τ, a, hτ, t0⟩ := hs _ _ h.fix₀ (h.fix 1)
  have e0 := (h.symm τ a hτ _ h.fix₀).2
  rw [t0, h.ord_y₀, h.ord_y, Fin.sum_univ_three] at e0
  -- the 4-cycle
  have hstep : ∀ i, τ • μ i = ν₀ ∧ (5 : ℤ) ∣ n i + a * (n 0 + n 1 + n 2) ∨
      ∃ j, τ • μ i = μ j ∧ (5 : ℤ) ∣ n i - a * n j := fun i => by
    obtain ⟨h3, h4⟩ := h.symm τ a hτ _ (h.fix i)
    rcases h.all _ h3 with h5 | ⟨j, h5⟩
    · refine .inl ⟨h5, ?_⟩
      rw [h5, h.ord_y, h.ord_y₀, Fin.sum_univ_three] at h4
      push_cast at h4
      rwa [mul_neg, sub_neg_eq_add] at h4
    · exact .inr ⟨j, h5, by rwa [h5, h.ord_y, h.ord_y] at h4⟩
  push_cast at e0
  have t1 : τ • μ 1 = μ 2 := by
    rcases hstep 1 with ⟨-, h4⟩ | ⟨j, h5, h4⟩
    · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
        rw [a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
    · fin_cases j
      · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
          simp only [Fin.zero_eta, a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
      · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
          simp only [Fin.mk_one, a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
      · exact h5
  have t2 : τ • μ 2 = μ 0 := by
    rcases hstep 2 with ⟨-, h4⟩ | ⟨j, h5, h4⟩
    · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
        rw [a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
    · fin_cases j
      · exact h5
      · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
          simp only [Fin.mk_one, a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
      · rcases hn with ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ | ⟨a0, a1, a2⟩ <;>
          simp only [Fin.reduceFinMk, a0, a1, a2] at e0 h4 <;> push_cast at e0 h4 <;> omega
  have hinj : ∀ i j : Fin 3, i ≠ j → μ i ≠ μ j := fun i j => h.inj'.ne
  have h01 := hinj 0 1 (by decide)
  have h02 := hinj 0 2 (by decide)
  have h12 := hinj 1 2 (by decide)
  have t3 : τ • μ 0 = ν₀ := by
    rcases hstep 0 with ⟨h5, -⟩ | ⟨j, h5, -⟩
    · exact h5
    · exfalso
      fin_cases j
      · exact h02 (smul_left_cancel τ (h5.trans t2.symm))
      · exact h.ne 0 (smul_left_cancel τ (h5.trans t0.symm))
      · exact h01 (smul_left_cancel τ (h5.trans t1.symm))
  -- the divisors
  have hx := h.trans
  have hne : ∀ i, x - algebraMap k E (c i) ≠ 0 := fun i => sub_const_ne_zero hx _
  have hτne : ∀ i, τ (x - algebraMap k E (c i)) ≠ 0 := fun i => (_root_.map_ne_zero τ).2 (hne i)
  have hout : ∀ i j, i ≠ j → (μ j).1 (x - algebraMap k E (c i)) = 0 := fun i j hij =>
    h.ord' i _ (hinj j i hij.symm) (h.ne j)
  have o01 := hout 0 1 (by decide)
  have o02 := hout 0 2 (by decide)
  have o10 := hout 1 0 (by decide)
  have o12 := hout 1 2 (by decide)
  have o20 := hout 2 0 (by decide)
  have o21 := hout 2 1 (by decide)
  have hpts : ∀ f : E, (∀ ν : curvePoints k E, 0 ≤ (τ • ν).1 f) →
      ∃ c : k, f = algebraMap k E c := fun f hf => exists_eq_const fun ν => by
    have := hf (τ⁻¹ • ν)
    rwa [smul_inv_smul] at this
  have hoth : ∀ ν : curvePoints k E, ν ≠ ν₀ → ν ≠ μ 0 → ν ≠ μ 1 → ν ≠ μ 2 → ∀ i,
      ν.1 (x - algebraMap k E (c i)) = 0 ∧ (τ • ν).1 (x - algebraMap k E (c i)) = 0 := by
    intro ν g0 g1 g2 g3 i
    constructor
    · refine h.ord' i _ ?_ g0
      fin_cases i
      · exact g1
      · exact g2
      · exact g3
    · refine h.ord' i _ ?_ fun h' => g1 (smul_left_cancel τ (h'.trans t3.symm))
      fin_cases i
      · exact fun h' => g3 (smul_left_cancel τ (h'.trans t2.symm))
      · exact fun h' => g0 (smul_left_cancel τ (h'.trans t0.symm))
      · exact fun h' => g2 (smul_left_cancel τ (h'.trans t1.symm))
  have hprod : ∀ (i j l : Fin 3) (ν : curvePoints k E),
      (τ • ν).1 (τ (x - algebraMap k E (c i)) * (x - algebraMap k E (c j)) *
        (x - algebraMap k E (c l))⁻¹) = ν.1 (x - algebraMap k E (c i)) +
        (τ • ν).1 (x - algebraMap k E (c j)) - (τ • ν).1 (x - algebraMap k E (c l)) := by
    intro i j l ν
    rw [(τ • ν).2.1.mul _ _ (mul_ne_zero (hτne i) (hne j)) (inv_ne_zero (hne l)),
      (τ • ν).2.1.mul _ _ (hτne i) (hne j), (τ • ν).2.1.inv (hne l), smul_apply_apply]
    ring
  have hcases : ∀ P : curvePoints k E → Prop, P ν₀ → P (μ 0) → P (μ 1) → P (μ 2) →
      (∀ ν, ν ≠ ν₀ → ν ≠ μ 0 → ν ≠ μ 1 → ν ≠ μ 2 → P ν) → ∀ ν, P ν := by
    intro P p0 p1 p2 p3 p4 ν
    by_cases g0 : ν = ν₀
    · exact g0 ▸ p0
    by_cases g1 : ν = μ 0
    · exact g1 ▸ p1
    by_cases g2 : ν = μ 1
    · exact g2 ▸ p2
    by_cases g3 : ν = μ 2
    · exact g3 ▸ p3
    exact p4 ν g0 g1 g2 g3
  obtain ⟨α, hα⟩ := hpts _ (hcases (fun ν => 0 ≤ (τ • ν).1 (τ (x - algebraMap k E (c 2)) *
      (x - algebraMap k E (c 1)) * (x - algebraMap k E (c 0))⁻¹))
    (by beta_reduce; rw [hprod, t0, h.ord₀, h.ord, o01]; norm_num)
    (by beta_reduce; rw [hprod, t3, h.ord₀, h.ord₀, o20]; norm_num)
    (by beta_reduce; rw [hprod, t1, o21, o12, o02]; norm_num)
    (by beta_reduce; rw [hprod, t2, h.ord, o10, h.ord]; norm_num)
    (fun ν g0 g1 g2 g3 => by
      have := hoth ν g0 g1 g2 g3
      beta_reduce; rw [hprod, (this _).1, (this _).2, (this _).2]; norm_num))
  obtain ⟨γ, hγ⟩ := hpts _ (hcases (fun ν => 0 ≤ (τ • ν).1 (τ (x - algebraMap k E (c 1)) *
      (x - algebraMap k E (c 1)) * (x - algebraMap k E (c 2))⁻¹))
    (by beta_reduce; rw [hprod, t0, h.ord₀, h.ord, o21]; norm_num)
    (by beta_reduce; rw [hprod, t3, h.ord₀, h.ord₀, o10]; norm_num)
    (by beta_reduce; rw [hprod, t1, h.ord, o12, h.ord]; norm_num)
    (by beta_reduce; rw [hprod, t2, o12, o10, o20]; norm_num)
    (fun ν g0 g1 g2 g3 => by
      have := hoth ν g0 g1 g2 g3
      beta_reduce; rw [hprod, (this _).1, (this _).2, (this _).2]; norm_num))
  have hprod' : ∀ ν : curvePoints k E, (τ • ν).1 (τ (x - algebraMap k E (c 0)) *
      (x - algebraMap k E (c 1))) = ν.1 (x - algebraMap k E (c 0)) +
        (τ • ν).1 (x - algebraMap k E (c 1)) := fun ν => by
    rw [(τ • ν).2.1.mul _ _ (hτne 0) (hne 1), smul_apply_apply]
  obtain ⟨β, hβ⟩ := hpts _ (hcases (fun ν => 0 ≤ (τ • ν).1 (τ (x - algebraMap k E (c 0)) *
      (x - algebraMap k E (c 1))))
    (by beta_reduce; rw [hprod', t0, h.ord₀, h.ord]; norm_num)
    (by beta_reduce; rw [hprod', t3, h.ord, h.ord₀]; norm_num)
    (by beta_reduce; rw [hprod', t1, o01, o12]; norm_num)
    (by beta_reduce; rw [hprod', t2, o02, o10]; norm_num)
    (fun ν g0 g1 g2 g3 => by
      have := hoth ν g0 g1 g2 g3
      beta_reduce; rw [hprod', (this _).1, (this _).2]; norm_num))
  -- comparison of coefficients
  rw [← div_eq_mul_inv, div_eq_iff (hne _), map_sub, τ.commutes] at hα hγ
  rw [map_sub, τ.commutes] at hβ
  obtain ⟨r1, r2⟩ := linear_eq_zero hx (a := c 0 - c 2 - α)
    (b := -(c 0 - c 2) * c 1 + α * c 0 + β) (by
      simp only [map_sub, map_add, map_mul, map_neg]
      linear_combination hα - hβ)
  obtain ⟨r3, r4⟩ := linear_eq_zero hx (a := c 0 - c 1 - γ)
    (b := -(c 0 - c 1) * c 1 + γ * c 2 + β) (by
      simp only [map_sub, map_add, map_mul, map_neg]
      linear_combination hγ - hβ)
  have hc : c 0 - c 1 ≠ 0 := sub_ne_zero.2 (h.inj.ne (by decide))
  refine mul_left_cancel₀ hc ?_
  linear_combination r2 - r4 + c 0 * r1 - c 2 * r3

end symmetry

end RiemannRoch
