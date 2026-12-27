import MathlibExt.LinkKernel
import QOU.StandardModel.TorusPlaquetteCharge

set_option autoImplicit false

/-!
# The Hermitian Wilson operator on the periodic lattice, and its integer charge (S6, `qou-f2xg`)

Fields are functions from the sites of `(ZMod L)⁴` and four spin values to the colour space `V`.
With the chiral gamma matrices `gam μ` and `g5 = diag (1, 1, -1, -1)`, the operator is

  `(H ψ)(x) = g5 ((4 - m) ψ(x) - (1 / 2) ∑ μ, ((1 - gam μ) u(x, μ) ψ(x + e μ)`
  `                                         + (1 + gam μ) u(x - e μ, μ)* ψ(x - e μ)))`

(`wilsonKernel_apply`). It is `g5` times the Wilson lattice Dirac operator of mass `-m`, with the
Wilson parameter `1`. Its charge (`LinkKernel.charge` with `Real.sign`) is `- (1 / 2) tr (sign H)`,
which is the index of the overlap operator `1 + g5 sign H` (Neuberger; Narayanan and Neuberger;
Adams, hep-lat/0001014, for the sign convention).

`m` is a parameter. One fermion species needs `0 < m < 2`; nothing here selects a value.
-/

namespace QOU.StandardModel.TorusWilsonKernel

open Finset Module QOU.StandardModel.TorusPlaquetteCharge
open LinearMap (adjoint)

/-- The gamma matrices in the chiral basis, as tables: `gam μ s t`. -/
def gam : Fin 4 → Fin 4 → Fin 4 → ℂ :=
  ![![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, 1, 0, 0], ![1, 0, 0, 0]],
    ![![0, 0, 0, -Complex.I], ![0, 0, Complex.I, 0], ![0, -Complex.I, 0, 0], ![Complex.I, 0, 0, 0]],
    ![![0, 0, 1, 0], ![0, 0, 0, -1], ![1, 0, 0, 0], ![0, -1, 0, 0]],
    ![![0, 0, Complex.I, 0], ![0, 0, 0, Complex.I], ![-Complex.I, 0, 0, 0], ![0, -Complex.I, 0, 0]]]

/-- The chirality. -/
def g5 : Fin 4 → ℂ := ![1, 1, -1, -1]

/-- The unit table. -/
def one (s t : Fin 4) : ℂ := if s = t then 1 else 0

set_option maxHeartbeats 1600000 in
/-- `gam μ gam ν + gam ν gam μ = 2 δ`. -/
theorem clifford (μ ν s t : Fin 4) :
    ∑ r, (gam μ s r * gam ν r t + gam ν s r * gam μ r t) = 2 * one μ ν * one s t := by
  fin_cases μ <;> fin_cases ν <;> fin_cases s <;> fin_cases t <;>
    simp [gam, one, Fin.sum_univ_four] <;> norm_num

/-- `g5` anticommutes with each `gam μ`. -/
theorem g5_gam (μ s t : Fin 4) : g5 s * gam μ s t = -(gam μ s t * g5 t) := by
  fin_cases μ <;> fin_cases s <;> fin_cases t <;> simp [gam, g5]

/-- The first two columns of `1 - gam μ`; they span its range. -/
def col (μ : Fin 4) (a : Fin 2) (t : Fin 4) : ℂ := one t (a.castLE (by norm_num)) - gam μ t (a.castLE (by norm_num))

theorem sum_col (μ s t : Fin 4) :
    ∑ a, col μ a s * (starRingEnd ℂ) (col μ a t) = one s t - gam μ s t := by
  fin_cases μ <;> fin_cases s <;> fin_cases t <;> simp [gam, one, col, Fin.sum_univ_two]

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] {L : ℕ} [NeZero L]

/-- Fields: a vector in `V` for every site and spin value. -/
abbrev Field (V : Type*) [NormedAddCommGroup V] (L : ℕ) := PiLp 2 fun _ : Site L × Fin 4 => V

theorem finrank_field [FiniteDimensional ℂ V] :
    finrank ℂ (Field V L) = 2 * (2 * L ^ 4 * finrank ℂ V) := by
  rw [(WithLp.linearEquiv 2 ℂ (Site L × Fin 4 → V)).finrank_eq, finrank_pi_fintype]
  simp only [sum_const, card_univ, Fintype.card_prod, Fintype.card_fun, ZMod.card, Fintype.card_fin,
    smul_eq_mul]
  ring

variable [FiniteDimensional ℂ V]

/-- Put a vector at the site `x` with spin components `c`. -/
noncomputable def put (x : Site L) (c : Fin 4 → ℂ) : V →ₗ[ℂ] Field V L :=
    { toFun := fun v => WithLp.toLp 2 fun p => if p.1 = x then c p.2 • v else 0
      map_add' := fun v w => by
        ext p
        change (if p.1 = x then c p.2 • (v + w) else 0) =
          (if p.1 = x then c p.2 • v else 0) + (if p.1 = x then c p.2 • w else 0)
        split_ifs <;> simp
      map_smul' := fun a v => by
        ext p
        change (if p.1 = x then c p.2 • (a • v) else 0) = a • (if p.1 = x then c p.2 • v else 0)
        split_ifs <;> simp [smul_comm a] }

omit [FiniteDimensional ℂ V] in
theorem put_apply (x : Site L) (c : Fin 4 → ℂ) (v : V) (p : Site L × Fin 4) :
    (put x c v : Field V L) p = if p.1 = x then c p.2 • v else 0 := rfl

theorem adjoint_put (x : Site L) (c : Fin 4 → ℂ) (ψ : Field V L) :
    adjoint (put x c) ψ = ∑ s, (starRingEnd ℂ) (c s) • ψ (x, s) := by
  refine ext_inner_left ℂ fun v => ?_
  rw [LinearMap.adjoint_inner_right, PiLp.inner_apply, Fintype.sum_prod_type,
    sum_eq_single x (fun y _ hy => sum_eq_zero fun s _ => by rw [put_apply, if_neg hy, inner_zero_left])
      (by simp), inner_sum]
  exact sum_congr rfl fun s _ => by rw [put_apply, if_pos rfl, inner_smul_left, inner_smul_right]

/-- Multiplication by `(4 - m) g5`. -/
noncomputable def massTerm (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] (L : ℕ) [NeZero L] (m : ℝ) : Field V L →ₗ[ℂ] Field V L :=
    { toFun := fun ψ => WithLp.toLp 2 fun p => (((4 - m : ℝ) : ℂ) * g5 p.2) • ψ p
      map_add' := fun v w => by ext p; simp
      map_smul' := fun a v => by ext p; simp [smul_comm a] }

theorem massTerm_apply (m : ℝ) (ψ : Field V L) (p : Site L × Fin 4) :
    massTerm V L m ψ p = (((4 - m : ℝ) : ℂ) * g5 p.2) • ψ p := rfl

theorem conj_g5 (s : Fin 4) : (starRingEnd ℂ) (g5 s) = g5 s := by fin_cases s <;> simp [g5]

/-- **The Hermitian Wilson operator** as a function of the links. -/
noncomputable def wilsonKernel (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] (L : ℕ) [NeZero L] (m : ℝ) :
    LinkKernel (Link L) V (Field V L) 2 where
  K := massTerm V L m
  isSelfAdjoint_K := by
    refine LinearMap.ext fun ψ => ext_inner_left ℂ fun χ => ?_
    rw [LinearMap.adjoint_inner_right, PiLp.inner_apply, PiLp.inner_apply]
    refine sum_congr rfl fun p _ => ?_
    rw [massTerm_apply, massTerm_apply, inner_smul_left, inner_smul_right, map_mul, conj_g5,
      Complex.conj_ofReal]
  X l a := put l.1 fun s => -(1 / 2) * (g5 s * col l.2 a s)
  Y l a := put (l.1 + e L l.2) (col l.2 a)

/-- The operator in the usual form. -/
theorem wilsonKernel_apply (m : ℝ) (u : Link L → V →ₗ[ℂ] V) (ψ : Field V L) (x : Site L)
    (s : Fin 4) : (wilsonKernel V L m).op u ψ (x, s) = (((4 - m : ℝ) : ℂ) * g5 s) • ψ (x, s) -
      (1 / 2 : ℂ) • g5 s • ∑ μ, ∑ t, ((one s t - gam μ s t) • u (x, μ) (ψ (x + e L μ, t)) +
        (one s t + gam μ s t) • adjoint (u (x - e L μ, μ)) (ψ (x - e L μ, t))) := by
  have h1 : ∀ (y : Site L) (μ : Fin 4) (A : V →ₗ[ℂ] V),
      ∑ a, (wilsonKernel V L m).hop (y, μ) a A ψ (x, s) =
      (if y = x then -(1 / 2 : ℂ) • g5 s • ∑ t, (one s t - gam μ s t) • A (ψ (y + e L μ, t)) else 0) +
      (if y = x - e L μ then
        -(1 / 2 : ℂ) • g5 s • ∑ t, (one s t + gam μ s t) • adjoint A (ψ (y, t)) else 0) := by
    intro y μ A
    have c1 : ∀ t, ∑ a, (-(1 / 2) * (g5 s * col μ a s)) * (starRingEnd ℂ) (col μ a t) =
        -(1 / 2) * (g5 s * (one s t - gam μ s t)) := fun t => by
      rw [← sum_col, mul_sum, mul_sum]; exact sum_congr rfl fun a _ => by ring
    have hc : (starRingEnd ℂ) (-(1 / 2)) = -(1 / 2) := by
      rw [map_neg, map_div₀, map_one, map_ofNat]
    have c2 : ∀ t, ∑ a, col μ a s * (starRingEnd ℂ) (-(1 / 2) * (g5 t * col μ a t)) =
        -(1 / 2) * (g5 s * (one s t + gam μ s t)) := fun t => by
      have h2 : g5 s * (one s t + gam μ s t) = g5 t * (one s t - gam μ s t) := by
        rw [mul_add, g5_gam]
        by_cases hst : s = t
        · subst hst; ring
        · simp only [one, if_neg hst]; ring
      rw [h2, ← sum_col, mul_sum, mul_sum]
      refine sum_congr rfl fun a _ => ?_
      rw [map_mul, map_mul, conj_g5, hc]; ring
    have h0 : ∀ a, (wilsonKernel V L m).hop (y, μ) a A ψ (x, s) =
        (if x = y then (-(1 / 2) * (g5 s * col μ a s)) •
          A (∑ t, (starRingEnd ℂ) (col μ a t) • ψ (y + e L μ, t)) else 0) +
        (if x = y + e L μ then col μ a s •
          adjoint A (∑ t, (starRingEnd ℂ) (-(1 / 2) * (g5 t * col μ a t)) • ψ (y, t)) else 0) :=
      fun a => by rw [← adjoint_put, ← adjoint_put]; rfl
    simp only [h0, sum_add_distrib]
    congr 1
    · by_cases hy : y = x
      · subst hy
        simp only [if_true, map_sum, map_smul, smul_sum, smul_smul]
        rw [sum_comm]
        refine sum_congr rfl fun t _ => ?_
        rw [← sum_smul, c1]
      · simp only [if_neg hy, if_neg (Ne.symm hy), sum_const_zero]
    · by_cases hy : y = x - e L μ
      · have hy' : x = y + e L μ := by rw [hy, sub_add_cancel]
        simp only [if_pos hy, if_pos hy', map_sum, map_smul, smul_sum, smul_smul]
        rw [sum_comm]
        refine sum_congr rfl fun t _ => ?_
        rw [← sum_smul, c2]
      · have hy' : ¬x = y + e L μ := fun h => hy (by rw [h, add_sub_cancel_right])
        simp only [if_neg hy, if_neg hy', sum_const_zero]
  have h2 : (wilsonKernel V L m).op u ψ (x, s) = massTerm V L m ψ (x, s) +
      ∑ l : Link L, ∑ a, (wilsonKernel V L m).hop l a (u l) ψ (x, s) := by
    let ev : Field V L →ₗ[ℂ] V := (LinearMap.proj (x, s)).comp
      (WithLp.linearEquiv 2 ℂ (Site L × Fin 4 → V)).toLinearMap
    change ev ((wilsonKernel V L m).op u ψ) = ev (massTerm V L m ψ) +
      ∑ l : Link L, ∑ a, ev ((wilsonKernel V L m).hop l a (u l) ψ)
    simp only [LinkKernel.op, LinearMap.add_apply, LinearMap.sum_apply, map_add,
      map_sum]
    rfl
  rw [h2, massTerm_apply, sub_eq_add_neg (_ • _)]
  congr 1
  rw [Fintype.sum_prod_type_right, smul_sum, smul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun μ _ => ?_
  simp only [h1]
  rw [sum_add_distrib, sum_ite_eq', sum_ite_eq', if_pos (mem_univ _), if_pos (mem_univ _),
    sum_add_distrib, smul_add, smul_add, neg_add, neg_smul, neg_smul]

/-- **The charge is an integer** for all links, unless the operator has a zero eigenvalue. -/
theorem charge_int (m : ℝ) (u : Link L → V →ₗ[ℂ] V)
    (h0 : ∀ i, ((wilsonKernel V L m).isSymmetric u).eigenvalues rfl i ≠ 0) :
    ∃ z : ℤ, (wilsonKernel V L m).charge Real.sign u = z :=
  SpectralAsymmetry.asym_sign_int _ finrank_field h0

/-- **For a three-dimensional colour space, one link changes the charge by at most `6`**, whatever
the size of the lattice. -/
theorem abs_charge_sub_le (h3 : finrank ℂ V = 3) (m : ℝ) (k : Link L)
    (u u' : Link L → V →ₗ[ℂ] V) (h : ∀ j, j ≠ k → u j = u' j) :
    |(wilsonKernel V L m).charge Real.sign u - (wilsonKernel V L m).charge Real.sign u'| ≤ 6 := by
  have := (wilsonKernel V L m).abs_charge_sub_le SpectralAsymmetry.sign_monotone
    SpectralAsymmetry.neg_one_le_sign SpectralAsymmetry.sign_le_one h
  rw [h3] at this
  exact this.trans (by norm_num)

end QOU.StandardModel.TorusWilsonKernel
