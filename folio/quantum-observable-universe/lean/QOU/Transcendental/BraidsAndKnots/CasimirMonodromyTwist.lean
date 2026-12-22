import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy
import QOU.BraidsAndKnots.TitsLift
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# Shifting the residues by weights twists the monodromy by an explicit factor

Replace the residues `Ω_ab` by `Ω_ab + w_a + w_b`, where the `w_a` commute with each other and with
the residues, and are relabelled by the lifts `S_j`. **`gen_addWeights`:** there is a unit `G`,
the same for every `j`, with

  `S_j T'_j = G (S_j T_j · exp(2πi κ (w_j + w_{j+1}))) G⁻¹`.

With `Ω_ab` the Casimir residues of `𝔤𝔩_n` and `w_a = −x_aa` this compares the monodromy of the
Casimir connection with that of the Knizhnik–Zamolodchikov connection of `𝔤𝔩_k`
(`CasimirKZDuality.casimirK_eq`): Toledano Laredo, Corollary 3.6.

Why. The added form `κ Σ_{a,b} (w_a + w_b) d log(z_a − z_b)` has commuting coefficients, so its
transport is the exponential of its integral, and the integral is a difference of logarithms
(`logSum`). On the region that carries the braid generators `−i(z_b − z_a)`, `a < b`, avoids the
negative real axis, so the principal logarithm is a branch there. The values at the two ends of the
half-turn `γ_j` agree after relabelling by `s_j`, except for the pair `{j, j+1}`, whose logarithm
grows by `iπ`. The common part is `G = exp(logSum(p_1))`.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 3.5, Cor. 3.6.

Archimedean step: T3 `gen_addWeights` (the logarithm turns by `iπ` along a half-turn).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The exponential of a combination of commuting elements solves the linear equation. -/
lemma hasDerivWithinAt_exp_sum {P : Type*} [DecidableEq P] (s : Finset P) (v : P → A)
    (hv : ∀ p q, Commute (v p) (v q)) {c : P → ℝ → ℂ} {c' : P → ℂ} {I : Set ℝ} {t : ℝ}
    (hc : ∀ p, HasDerivWithinAt (c p) (c' p) I t) :
    HasDerivWithinAt (fun t => NormedSpace.exp ℂ (∑ p ∈ s, c p t • v p))
      ((∑ p ∈ s, c' p • v p) * NormedSpace.exp ℂ (∑ p ∈ s, c p t • v p)) I t := by
  induction s using Finset.induction_on with
  | empty => simpa using hasDerivWithinAt_const t I (1 : A)
  | insert q s hq ih =>
    have hcomm : ∀ u, Commute (c q u • v q) (∑ p ∈ s, c p u • v p) := fun u =>
      Commute.sum_right _ _ _ fun p _ => ((hv q p).smul_left _).smul_right _
    have hq' := (hasDerivAt_exp_smul_const' (𝕂 := ℂ) (v q) (c q t)).scomp_hasDerivWithinAt t (hc q)
    have h := hq'.mul ih
    simp only [Finset.sum_insert hq]
    have e : ∀ u, NormedSpace.exp ℂ (c q u • v q + ∑ p ∈ s, c p u • v p) =
        NormedSpace.exp ℂ (c q u • v q) * NormedSpace.exp ℂ (∑ p ∈ s, c p u • v p) :=
      fun u => NormedSpace.exp_add_of_commute (hcomm u)
    simp only [e]
    refine h.congr_deriv ?_
    have hx : Commute (NormedSpace.exp ℂ (c q t • v q)) (∑ p ∈ s, c' p • v p) :=
      ((Commute.sum_right _ _ _ fun p _ =>
        ((hv q p).smul_left (c q t)).smul_right (c' p))).exp_left ℂ
    simp only [Function.comp_apply]
    rw [← mul_assoc (NormedSpace.exp ℂ (c q t • v q)), hx.eq, add_mul, smul_mul_assoc,
      smul_mul_assoc]
    simp only [mul_assoc]

variable {m : ℕ}

/-- The branch of `log(z_a − z_b)` on the region, up to a constant: the principal logarithm of
`−i(z_b − z_a)` for `a < b`. -/
noncomputable def logDiff (z : Fin (m + 1) → ℂ) (a b : Fin (m + 1)) : ℂ :=
  if a < b then Complex.log (-I * (z b - z a)) else Complex.log (-I * (z a - z b))

lemma mem_slitPlane_of_goodDiff {w : ℂ} (h : GoodDiff w) : -I * w ∈ slitPlane := by
  rw [mem_slitPlane_iff]
  rcases h with h | h
  · right; simpa using h
  · left; simpa using h

lemma hasDerivWithinAt_logDiff {γ : ℝ → Fin (m + 1) → ℂ} {γ' : Fin (m + 1) → ℂ} {t : ℝ}
    {I' : Set ℝ} (hγ : HasDerivWithinAt γ γ' I' t) (hmem : γ t ∈ kzRegion (m + 1))
    (a b : Fin (m + 1)) :
    HasDerivWithinAt (fun t => logDiff (γ t) a b) (dlogPair (γ t) γ' a b) I' t := by
  have key : ∀ a b : Fin (m + 1), a < b →
      HasDerivWithinAt (fun t => Complex.log (-I * (γ t b - γ t a)))
        ((γ' b - γ' a) / (γ t b - γ t a)) I' t := fun a b hab => by
    have hγ' := hasDerivWithinAt_pi.1 hγ
    have h := (((hγ' b).sub (hγ' a)).const_mul (-I)).clog_real
      (mem_slitPlane_of_goodDiff (hmem a b hab))
    refine h.congr_deriv ?_
    rw [mul_div_mul_left _ _ (neg_ne_zero.2 I_ne_zero)]
    rfl
  unfold logDiff dlogPair
  rcases lt_trichotomy a b with h | h | h
  · simp only [h, if_true]
    refine (key a b h).congr_deriv ?_
    rw [← neg_sub (γ' a), ← neg_sub (γ t a), neg_div_neg_eq]
  · subst h
    simpa using hasDerivWithinAt_const t I' (Complex.log (-I * 0))
  · simp only [h.not_gt, if_false]
    exact key b a h

/-- `κ Σ_{a,b} log(z_a − z_b) (w_a + w_b)`. -/
noncomputable def logSum (κ : ℂ) (w : Fin (m + 1) → A) (z : Fin (m + 1) → ℂ) : A :=
  ∑ p : Fin (m + 1) × Fin (m + 1), (κ * logDiff z p.1 p.2) • (w p.1 + w p.2)

/-- The logarithms at the two ends of the half-turn. -/
lemma logDiff_basePt_swap (j : Fin m) (a b : Fin (m + 1)) :
    logDiff (basePt (adjSwap j)) (adjSwap j a) (adjSwap j b) = logDiff (basePt 1) a b +
      if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then Real.pi * I
      else 0 := by
  have hinv : ∀ c, basePt (adjSwap j) (adjSwap j c) = ((c : ℕ) : ℂ) := fun c => by
    simp [basePt, adjSwap]
  have h1 : ∀ c : Fin (m + 1), basePt 1 c = ((c : ℕ) : ℂ) := fun c => rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have e1 : Complex.log (-I * (((j : ℕ) : ℂ) + 1 - ((j : ℕ) : ℂ))) = -(Real.pi / 2) * I := by
    rw [add_sub_cancel_left, mul_one, log_neg_I]
  have e2 : Complex.log (-I * (((j : ℕ) : ℂ) - (((j : ℕ) : ℂ) + 1))) = Real.pi / 2 * I := by
    rw [show -I * (((j : ℕ) : ℂ) - (((j : ℕ) : ℂ) + 1)) = I by ring, log_I]
  unfold logDiff
  simp only [hinv, h1]
  by_cases hp : (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc)
  · rw [if_pos hp]
    rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have hlt : j.castSucc < j.succ := Fin.castSucc_lt_succ j
      have hs : ¬ adjSwap j j.castSucc < adjSwap j j.succ := by
        rw [adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right]; exact hlt.not_gt
      rw [if_neg hs, if_pos hlt, hcj, hsj]
      push_cast
      rw [e1, e2]; ring
    · have hlt : j.castSucc < j.succ := Fin.castSucc_lt_succ j
      have hs : adjSwap j j.succ < adjSwap j j.castSucc := by
        rw [adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right]; exact hlt
      rw [if_pos hs, if_neg hlt.not_gt, hcj, hsj]
      push_cast
      rw [e1, e2]; ring
  · rw [if_neg hp, add_zero]
    have hiff : adjSwap j a < adjSwap j b ↔ a < b := by
      simp only [Fin.ext_iff, hcj, hsj] at hp
      rw [Fin.lt_def, Fin.lt_def, adjSwap_val, adjSwap_val]
      split_ifs <;> omega
    simp only [hiff]

namespace BraidedResidues

variable (D : BraidedResidues m A) (κ : ℂ) {w : Fin (m + 1) → A}

omit [CompleteSpace A] in
lemma commute_logSum {c : A} (hc : ∀ a, Commute c (w a)) (z : Fin (m + 1) → ℂ) :
    Commute c (logSum κ w z) :=
  Commute.sum_right _ _ _ fun p _ => ((hc p.1).add_right (hc p.2)).smul_right _

/-- The transport of the shifted connection is the transport of the original one times the
exponential of the logarithms. -/
theorem halfTurn_addWeights (h : D.Weights w) (j : Fin m) :
    ((D.addWeights h).halfTurn κ j : A) = NormedSpace.exp ℂ
      (logSum κ w (basePt (adjSwap j)) - logSum κ w (basePt 1)) * D.halfTurn κ j := by
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_coeffOf κ D.fourT j)
  set v : Fin (m + 1) × Fin (m + 1) → A := fun p => w p.1 + w p.2 with hv
  set c : Fin (m + 1) × Fin (m + 1) → ℝ → ℂ := fun p t =>
    κ * logDiff (genPath j t) p.1 p.2 - κ * logDiff (genPath j 0) p.1 p.2 with hc
  have hvv : ∀ p q, Commute (v p) (v q) := fun p q =>
    ((h.comm _ _).add_right (h.comm _ _)).add_left ((h.comm _ _).add_right (h.comm _ _))
  have hsum : ∀ t, ∑ p, c p t • v p =
      logSum κ w (genPath j t) - logSum κ w (genPath j 0) := fun t => by
    simp only [logSum, ← Finset.sum_sub_distrib, hc, hv, sub_smul]
  have hT : IsTransport (kzFormOf (D.addWeights h).Ω κ) (genPath j) (genPath' j)
      (fun t => NormedSpace.exp ℂ (∑ p, c p t • v p) * U t) := by
    refine ⟨by simp [hc, hU.1], fun t ht => ?_⟩
    have hd := hasDerivWithinAt_exp_sum Finset.univ v hvv (c := c) (I := Icc 0 1) (t := t)
      (c' := fun p => κ * dlogPair (genPath j t) (genPath' j t) p.1 p.2) fun p =>
        ((hasDerivWithinAt_logDiff (hasDerivAt_genPath j t).hasDerivWithinAt
          (genPath_mem j ht) p.1 p.2).const_mul κ).sub_const _
    refine (hd.mul (hU.2 t ht)).congr_deriv ?_
    have hform : kzFormOf (D.addWeights h).Ω κ (genPath j t) (genPath' j t) =
        ∑ p, (κ * dlogPair (genPath j t) (genPath' j t) p.1 p.2) • v p +
          kzFormOf D.Ω κ (genPath j t) (genPath' j t) := by
      rw [kzFormOf_apply, kzFormOf_apply, Fintype.sum_prod_type]
      simp only [General.kzOpOf, addWeights, smul_add, Finset.sum_add_distrib, Finset.smul_sum,
        smul_smul, hv]
      abel
    have hcomm : Commute (NormedSpace.exp ℂ (∑ p, c p t • v p))
        (kzFormOf D.Ω κ (genPath j t) (genPath' j t)) := by
      refine Commute.exp_left ℂ (Commute.sum_left _ _ _ fun p _ => Commute.smul_left ?_ _)
      rw [kzFormOf_apply]
      exact (Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ =>
        ((h.res p.1 a b).add_left (h.res p.2 a b)).smul_right _).smul_right _
    beta_reduce
    rw [hform, add_mul, ← mul_assoc, hcomm.eq, ← mul_assoc, ← mul_assoc, ← add_mul]
  rw [← (D.addWeights h).halfTurn_eq κ j hT, hsum, D.halfTurn_eq κ j hU, genPath_one, genPath_zero]
  rfl

omit [CompleteSpace A] in
/-- `S_j` carries the logarithms at the end of the half-turn to those at the start, plus the turn
of the pair `{j, j+1}`. -/
lemma lift_mul_logSum (h : D.Weights w) (j : Fin m) :
    (D.S j : A) * logSum κ w (basePt (adjSwap j)) =
      (logSum κ w (basePt 1) + (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ)) * D.S j := by
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have hS : ∀ p : Fin (m + 1) × Fin (m + 1),
      (D.S j : A) * (w p.1 + w p.2) = (w (adjSwap j p.1) + w (adjSwap j p.2)) * D.S j := fun p => by
    rw [mul_add, add_mul, h.carries, h.carries]
  have hinv : ∀ a, adjSwap j (adjSwap j a) = a := fun a => by simp [adjSwap]
  have hturn : ∑ p : Fin (m + 1) × Fin (m + 1),
      (κ * if (p.1 = j.castSucc ∧ p.2 = j.succ) ∨ (p.1 = j.succ ∧ p.2 = j.castSucc)
        then Real.pi * I else 0) • (w p.1 + w p.2) =
      (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ) := by
    rw [Finset.sum_eq_add (j.castSucc, j.succ) (j.succ, j.castSucc)
      (fun e => hne (congrArg Prod.fst e))]
    · simp only [and_self, true_or, or_true, if_true]
      rw [add_comm (w j.succ), ← add_smul]; congr 1; ring
    · rintro ⟨a, b⟩ - ⟨h1, h2⟩
      rw [if_neg (by rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> simp at h1 h2), mul_zero, zero_smul]
    · simp
    · simp
  rw [← hturn, logSum, logSum, ← Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_mul,
    ← ((adjSwap j).prodCongr (adjSwap j)).sum_comp]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [mul_smul_comm, hS, ← add_smul, ← mul_add, ← logDiff_basePt_swap, smul_mul_assoc]
  simp only [Equiv.prodCongr_apply, Prod.map_fst, Prod.map_snd, hinv]

/-- **Twisting the monodromy.** Adding `w_a + w_b` to the residues conjugates the monodromy by a
fixed unit and multiplies `σ_j` by `exp(2πi κ (w_j + w_{j+1}))`. -/
theorem gen_addWeights (h : D.Weights w) :
    ∃ G : Aˣ, ∀ j : Fin m, ((D.addWeights h).gen κ j : A) =
      G * (D.gen κ j * NormedSpace.exp ℂ ((2 * Real.pi * I * κ) • (w j.castSucc + w j.succ))) *
        ↑G⁻¹ := by
  refine ⟨(NormedSpace.isUnit_exp ℂ (logSum κ w (basePt 1))).unit, fun j => ?_⟩
  set e : A := (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ) with he
  have hw : ∀ z, ∀ a, Commute (logSum κ w z) (w a) := fun z a =>
    (commute_logSum κ (fun b => h.comm a b) z).symm
  have hTw : ∀ a, Commute (w a) (D.halfTurn κ j : A) := fun a =>
    D.commute_halfTurn κ (h.res a) j
  have hTl : Commute (logSum κ w (basePt 1)) (D.halfTurn κ j : A) :=
    (commute_logSum κ (fun a => (hTw a).symm) _).symm
  have hTe : Commute (D.halfTurn κ j : A) e :=
    ((hTw _).symm.add_right (hTw _).symm).smul_right _
  have hSe : Commute (D.S j : A) e := by
    refine Commute.smul_right ?_ _
    show (D.S j : A) * _ = _ * _
    rw [mul_add, h.carries, h.carries, adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right,
      add_mul, add_comm]
  have hle : Commute (logSum κ w (basePt 1)) e := ((hw _ _).add_right (hw _ _)).smul_right _
  -- `S_j` carries the exponentials as it carries the logarithms
  have hexp : (D.S j : A) * NormedSpace.exp ℂ (logSum κ w (basePt (adjSwap j))) =
      NormedSpace.exp ℂ (logSum κ w (basePt 1)) * NormedSpace.exp ℂ e * D.S j := by
    rw [← NormedSpace.exp_add_of_commute hle, ← Units.mul_inv_eq_iff_eq_mul,
      ← NormedSpace.exp_units_conj, (Units.mul_inv_eq_iff_eq_mul _).2 (D.lift_mul_logSum κ h j)]
  have hG : NormedSpace.exp ℂ (logSum κ w (basePt (adjSwap j)) - logSum κ w (basePt 1)) *
      NormedSpace.exp ℂ (logSum κ w (basePt 1)) =
        NormedSpace.exp ℂ (logSum κ w (basePt (adjSwap j))) := by
    rw [← NormedSpace.exp_add_of_commute, sub_add_cancel]
    exact ((commute_logSum κ (fun a => hw _ a) _).symm).sub_left (Commute.refl _)
  rw [Units.eq_mul_inv_iff_mul_eq, IsUnit.unit_spec, gen_val, halfTurn_addWeights, gen_val]
  calc _ = (D.S j : A) * (NormedSpace.exp ℂ (logSum κ w (basePt (adjSwap j)) -
        logSum κ w (basePt 1)) * NormedSpace.exp ℂ (logSum κ w (basePt 1))) * D.halfTurn κ j := by
        show (D.S j : A) * (_ * (D.halfTurn κ j : A)) * _ = _
        rw [mul_assoc, mul_assoc, ← (hTl.exp_left ℂ).eq]; simp only [mul_assoc]
    _ = NormedSpace.exp ℂ (logSum κ w (basePt 1)) *
        (NormedSpace.exp ℂ e * (D.S j * D.halfTurn κ j)) := by
        rw [hG, hexp]; simp only [mul_assoc]
    _ = _ := by rw [((hSe.symm.mul_right hTe.symm).exp_left ℂ).eq]

end BraidedResidues

omit [NormedAlgebra ℂ A] [CompleteSpace A] in
open QOU.BraidsAndKnots.CasimirFlatness in
/-- The negatives of the diagonal elements are weights for the Casimir residues with the Tits
lifts. The shifted residues are `x_ab x_ba + x_ba x_ab − x_aa − x_bb`; on polynomials in a `k × n`
matrix this is twice the split Casimir of `𝔤𝔩_k` (`MatrixWeyl.casimirK_eq`). -/
theorem titsResidues_weights [Algebra ℚ A] {x : Fin (m + 1) → Fin (m + 1) → A}
    (hx : GLRelations x) (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) :
    (titsResidues hx hnil).Weights (fun a => -x a a) := by
  have h : (titsResidues hx hnil).Weights (fun a => x a a) :=
    casimirResidues_weights hx _ _ _ _ _
  exact ⟨fun a b => (h.comm a b).neg_left.neg_right, fun c a b => (h.res c a b).neg_left,
    fun j a => by rw [mul_neg, h.carries, neg_mul]⟩

open QOU.BraidsAndKnots.CasimirFlatness in
/-- **Toledano Laredo, Corollary 3.6.** The monodromy with residues
`x_ab x_ba + x_ba x_ab − x_aa − x_bb` is, up to conjugation by one unit, the Casimir monodromy
with `σ_j` multiplied by `exp(−2πi κ (x_jj + x_{j+1,j+1}))`. -/
theorem casimir_gen_twist [Algebra ℚ A] {x : Fin (m + 1) → Fin (m + 1) → A}
    (hx : GLRelations x) (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) (κ : ℂ) :
    ∃ G : Aˣ, ∀ j : Fin m,
      (((titsResidues hx hnil).addWeights (titsResidues_weights hx hnil)).gen κ j : A) =
        G * ((titsResidues hx hnil).gen κ j * NormedSpace.exp ℂ ((2 * Real.pi * I * κ) •
          (-x j.castSucc j.castSucc + -x j.succ j.succ))) * ↑G⁻¹ :=
  (titsResidues hx hnil).gen_addWeights κ (titsResidues_weights hx hnil)

end KZHolonomy
