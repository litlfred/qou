import MathlibExt.SpectralAsymmetryNeg
import QOU.StandardModel.TorusWilsonKernel

set_option autoImplicit false

/-!
# Exchanging two axes changes the sign of the integer charge (S6, `qou-f2xg`)

`relabel` exchanges the axes `0` and `1` of the periodic lattice, on links. The spin map
`c s • ψ (x with axes exchanged, 3 - s)` is an isometry up to the factor `2`, exchanges the first two
gamma matrices, and anticommutes with `g5`. So it turns the Hermitian Wilson operator into minus the
operator for the relabelled links (`op_exchange`), and the charge changes sign (`charge_relabel`), for
every lattice size, every mass parameter and all links.
-/

namespace QOU.StandardModel.WilsonAxisExchange

open Finset Module QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.TorusWilsonKernel
open LinearMap (adjoint)

/-- The exchange of the axes `0` and `1`. -/
def τ : Equiv.Perm (Fin 4) := Equiv.swap 0 1

theorem τ_τ (μ : Fin 4) : τ (τ μ) = μ := Equiv.swap_apply_self _ _ _

variable {L : ℕ}

/-- The exchange on sites. -/
def ex : Site L ≃ Site L where
  toFun x := fun i => x (τ i)
  invFun x := fun i => x (τ i)
  left_inv x := funext fun i => congrArg x (τ_τ i)
  right_inv x := funext fun i => congrArg x (τ_τ i)

theorem ex_ex (x : Site L) : ex (ex x) = x := funext fun i => congrArg x (τ_τ i)
theorem ex_add (x y : Site L) : ex (x + y) = ex x + ex y := rfl
theorem ex_sub (x y : Site L) : ex (x - y) = ex x - ex y := rfl
theorem ex_e (μ : Fin 4) : ex (e L μ) = e L (τ μ) := funext fun i => by
  change (Pi.single μ (1 : ZMod L) : Site L) (τ i) = (Pi.single (τ μ) (1 : ZMod L) : Site L) i
  rw [Pi.single_apply, Pi.single_apply]
  exact if_congr ⟨fun h => by rw [← h, τ_τ], fun h => by rw [h, τ_τ]⟩ rfl rfl

/-- The exchange on links. -/
def relabel : Link L ≃ Link L := ex.prodCongr τ

theorem relabel_apply (x : Site L) (μ : Fin 4) : relabel (x, μ) = (ex x, τ μ) := rfl
theorem relabel_relabel (l : Link L) : relabel (relabel l) = l :=
  Prod.ext (ex_ex l.1) (τ_τ l.2)

/-- The entries of the spin map. -/
def c : Fin 4 → ℂ := ![1 + Complex.I, 1 - Complex.I, -1 - Complex.I, -1 + Complex.I]

theorem c_c (s : Fin 4) : (starRingEnd ℂ) (c s) * c s = 2 := by
  fin_cases s <;> simp [c] <;> ring_nf <;> simp <;> norm_num
theorem g5_rev (s : Fin 4) : g5 s.rev = -g5 s := by fin_cases s <;> simp [g5, Fin.rev]
theorem one_rev (s t : Fin 4) : c t * one s t = c s * one s.rev t.rev := by
  simp only [one, Fin.rev_inj]; split_ifs with h <;> simp [h]
theorem gam_rev (μ s t : Fin 4) : c t * gam μ s t = c s * gam (τ μ) s.rev t.rev := by
  fin_cases μ <;> fin_cases s <;> fin_cases t <;>
    simp [gam, c, τ, Fin.rev, Equiv.swap_apply_def] <;> ring_nf <;> simp <;> ring

variable [NeZero L] {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
  [FiniteDimensional ℂ V]

/-- The spin map together with the exchange of sites. -/
noncomputable def W (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V] (L : ℕ) [NeZero L] :
    Field V L →ₗ[ℂ] Field V L where
  toFun ψ := WithLp.toLp 2 fun p => c p.2 • ψ (ex p.1, p.2.rev)
  map_add' ψ χ := by ext p; simp
  map_smul' a ψ := by ext p; simp [smul_comm a]

omit [FiniteDimensional ℂ V] in
theorem W_apply (ψ : Field V L) (x : Site L) (s : Fin 4) :
    W V L ψ (x, s) = c s • ψ (ex x, s.rev) := rfl

omit [FiniteDimensional ℂ V] in
theorem inner_W (ψ χ : Field V L) :
    inner ℂ (W V L ψ) (W V L χ) = ((2 : ℝ) : ℂ) * inner ℂ ψ χ := by
  rw [PiLp.inner_apply, PiLp.inner_apply, mul_sum,
    ← (ex.prodCongr Fin.revPerm : Site L × Fin 4 ≃ Site L × Fin 4).sum_comp]
  refine sum_congr rfl fun p _ => ?_
  obtain ⟨x, s⟩ := p
  rw [W_apply, W_apply, inner_smul_left, inner_smul_right, ← mul_assoc, c_c]
  have h1 : ex (ex x) = x := ex_ex x
  have h2 : s.rev.rev = s := Fin.rev_rev s
  change (2 : ℂ) * inner ℂ (ψ (ex (ex x), s.rev.rev)) (χ (ex (ex x), s.rev.rev)) = _
  rw [h1, h2, Complex.ofReal_ofNat]

/-- **The operator for the relabelled links.** -/
theorem op_exchange (m : ℝ) (u : Link L → V →ₗ[ℂ] V) (ψ : Field V L) :
    (wilsonKernel V L m).op (fun l => u (relabel l)) (W V L ψ) =
      -W V L ((wilsonKernel V L m).op u ψ) := by
  ext p
  obtain ⟨x, s⟩ := p
  rw [PiLp.neg_apply, W_apply, wilsonKernel_apply, wilsonKernel_apply]
  have h1 : ∀ μ t, (one s t - gam μ s t) • u (relabel (x, μ)) (W V L ψ (x + e L μ, t)) =
      c s • (one s.rev t.rev - gam (τ μ) s.rev t.rev) • u (ex x, τ μ) (ψ (ex x + e L (τ μ), t.rev)) :=
    fun μ t => by
      rw [W_apply, ex_add, ex_e, map_smul, smul_smul, smul_smul, relabel_apply]
      congr 1
      linear_combination one_rev s t - gam_rev μ s t
  have h2 : ∀ μ t, (one s t + gam μ s t) •
        adjoint (u (relabel (x - e L μ, μ))) (W V L ψ (x - e L μ, t)) =
      c s • (one s.rev t.rev + gam (τ μ) s.rev t.rev) •
        adjoint (u (ex x - e L (τ μ), τ μ)) (ψ (ex x - e L (τ μ), t.rev)) := fun μ t => by
      rw [W_apply, ex_sub, ex_e, map_smul, smul_smul, smul_smul, relabel_apply, ex_sub, ex_e]
      congr 1
      linear_combination one_rev s t + gam_rev μ s t
  simp only [h1, h2, ← smul_add, ← smul_sum]
  have h3 : ∀ f : Fin 4 → Fin 4 → V, ∑ μ, ∑ t, f (τ μ) (Fin.rev t) = ∑ μ, ∑ t, f μ t := fun f => by
    rw [Equiv.sum_comp τ fun μ => ∑ t : Fin 4, f μ t.rev]
    exact sum_congr rfl fun μ _ => Equiv.sum_comp Fin.revPerm (f μ)
  rw [h3 fun μ t => (one s.rev t - gam μ s.rev t) • u (ex x, μ) (ψ (ex x + e L μ, t)) +
    (one s.rev t + gam μ s.rev t) • adjoint (u (ex x - e L μ, μ)) (ψ (ex x - e L μ, t)),
    W_apply, g5_rev]
  module

/-- **Exchanging two axes changes the sign of the charge.** -/
theorem charge_relabel (m : ℝ) (u : Link L → V →ₗ[ℂ] V) :
    (wilsonKernel V L m).charge Real.sign (fun l => u (relabel l)) =
      -(wilsonKernel V L m).charge Real.sign u := by
  refine SpectralAsymmetry.asym_sign_neg ((wilsonKernel V L m).isSymmetric u)
    ((wilsonKernel V L m).isSymmetric _) (W V L) two_pos inner_W (op_exchange m u) fun ψ => ?_
  have h := op_exchange m (fun l => u (relabel l)) ψ
  simp only [relabel_relabel] at h
  exact h

end QOU.StandardModel.WilsonAxisExchange
