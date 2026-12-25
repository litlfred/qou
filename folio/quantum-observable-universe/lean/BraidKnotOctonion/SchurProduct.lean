import BraidKnotOctonion.SchurCauchy
import MathlibExt.LRSymmetry.Comm

/-!
# QOU.Mathlib.SchurProduct — the Littlewood–Richardson rule for Schur polynomials

For Young diagrams `μ`, `ν` with at most `N` cells each and `N` variables over a commutative ring,

`s_μ(x) s_ν(x) = ∑_λ c^λ_{μν} s_λ(x)`,

where `c^λ_{μν}` is the number of Littlewood–Richardson tableaux of shape `λ/μ` and content `ν`
(`bsum_mul_bsum`).

Proof. Write both factors by Jacobi–Trudi as signed sums of products of complete symmetric
polynomials. Each product of `2N` of them is a sum of Schur polynomials `s_λ`, with multiplicity the
number of semistandard tableaux of shape `λ` and the given weight. Hence the coefficient of `s_λ` is a
signed count of tableaux of shape `λ` with entries in two copies of `{1, …, N}`. Cutting each tableau
at the first copy, and cancelling non-lattice tableaux by Stembridge's involution in each part,
leaves the tableaux of shape `λ/μ` and content `ν` whose reverse reading word is a lattice word.

-- Ref: [macdonald1995] I.9 (9.2); Stembridge, A concise proof of the Littlewood–Richardson rule (2002).
-/

set_option autoImplicit false

namespace QOU.Mathlib.SchurProduct

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk
open QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur QOU.Mathlib.JacobiTrudi
open QOU.Mathlib.SchurCauchy LittlewoodRichardson QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R] {N : ℕ}

theorem prod_comp_eq {ι : Type*} [Fintype ι] {M : ℕ} (x : Fin M → R) (T : ι → Fin M) :
    ∏ c, x (T c) = ∏ i, x i ^ (univ.filter fun c => T c = i).card := by
  rw [← prod_fiberwise univ T]
  refine prod_congr rfl fun i _ => ?_
  rw [prod_congr rfl fun c hc => by rw [(mem_filter.1 hc).2], prod_const]

def cellEquiv (lam : YoungDiagram) : MajStandardization.Cell lam ≃ SkewCell lam ⊥ :=
  Equiv.subtypeEquivRight fun c => by simp [skewCells]

/-- The Schur polynomial as the sum over semistandard tableaux. -/
theorem bsum_eq_ssytSum (lam : YoungDiagram) (M : ℕ) (x : Fin M → R) :
    bsum lam M x = ssytSum M lam ⊥ fun v => ∏ i, x i ^ v i := by
  rw [← ssytSum_comp_perm lam ⊥ Fin.revPerm]
  unfold bsum ssytSum
  refine sum_bij' (fun T _ => fun c => Fin.rev (T ((cellEquiv lam).symm c)))
    (fun T _ => fun c => Fin.rev (T (cellEquiv lam c))) ?_ ?_ ?_ ?_ ?_
  · intro T hT
    obtain ⟨h1, h2⟩ := (mem_filter.1 hT).2
    refine mem_filter.2 ⟨mem_univ _, fun c c' h h' => ?_, fun c c' h h' => ?_⟩
    · rcases h'.eq_or_lt with e | e
      · rw [show c = c' from Subtype.ext (Prod.ext h e)]
      · exact Fin.rev_le_rev.2 (h1 ((cellEquiv lam).symm c) ((cellEquiv lam).symm c') h e)
    · exact Fin.rev_lt_rev.2 (h2 ((cellEquiv lam).symm c) ((cellEquiv lam).symm c') h h')
  · intro T hT
    obtain ⟨h1, h2⟩ := (mem_filter.1 hT).2
    exact mem_filter.2 ⟨mem_univ _,
      fun c c' h h' => Fin.rev_le_rev.2 (h1 (cellEquiv lam c) (cellEquiv lam c') h h'.le),
      fun c c' h h' => Fin.rev_lt_rev.2 (h2 (cellEquiv lam c) (cellEquiv lam c') h h')⟩
  · intro T _; funext c; simp
  · intro T _; funext c; simp
  · intro T _
    rw [prod_comp_eq]
    refine prod_congr rfl fun i _ => ?_
    congr 1
    simp only [Function.comp_apply, wt, Fin.revPerm_apply, Fin.rev_inj]
    exact card_equiv (cellEquiv lam) (by simp)

theorem coeff_bsum (lam : YoungDiagram) (M : ℕ) (ρ : Fin M → ℕ) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm ρ)
        (bsum lam M (MvPolynomial.X : Fin M → MvPolynomial (Fin M) R)) =
      ssytSum M lam ⊥ fun v => if v = ρ then 1 else 0 := by
  rw [bsum_eq_ssytSum]
  unfold ssytSum
  simp only [MvPolynomial.coeff_sum, coeff_prod_X_pow]

/-- A variable set to zero can be dropped. -/
theorem bsum_cons_zero (lam : YoungDiagram) (M : ℕ) (x : Fin M → R) :
    bsum lam (M + 1) (Fin.cons 0 x) = bsum lam M x := by
  symm
  unfold bsum
  refine sum_of_injOn (fun T c => Fin.succ (T c)) ?_ ?_ ?_ ?_
  · intro T _ T' _ h
    funext c
    exact Fin.succ_injective _ (congrFun h c)
  · intro T hT
    obtain ⟨h1, h2⟩ := (mem_filter.1 hT).2
    exact mem_filter.2 ⟨mem_univ _, fun c c' h h' => Nat.succ_le_succ (h1 c c' h h'),
      fun c c' h h' => Nat.succ_lt_succ (h2 c c' h h')⟩
  · intro T hT hn
    by_cases h0 : ∃ c, T c = 0
    · obtain ⟨c, hc⟩ := h0
      exact prod_eq_zero (mem_univ c) (by rw [hc, Fin.cons_zero])
    · push_neg at h0
      refine absurd ⟨fun c => (T c).pred (h0 c), ?_, by funext c; simp⟩ hn
      obtain ⟨h1, h2⟩ := (mem_filter.1 hT).2
      have h3 : ∀ c, 0 < (T c : ℕ) := fun c => Nat.pos_of_ne_zero fun e => h0 c (Fin.ext e)
      refine mem_filter.2 ⟨mem_univ _, fun c c' h h' => ?_, fun c c' h h' => ?_⟩
      · have h4 : (T c' : ℕ) ≤ T c := h1 c c' h h'
        show (T c' : ℕ) - 1 ≤ (T c : ℕ) - 1
        omega
      · have h4 : (T c' : ℕ) < T c := h2 c c' h h'
        have := h3 c'
        show (T c' : ℕ) - 1 < (T c : ℕ) - 1
        omega
  · intro T _
    simp

/-- Values in `N` variables are values in `N + m` variables. -/
theorem exists_pad (x : Fin N → R) (m : ℕ) : ∃ y : Fin (N + m) → R,
    (∀ r, hsym y r = hsym x r) ∧ ∀ lam, bsum lam (N + m) y = bsum lam N x := by
  induction m with
  | zero => exact ⟨x, fun _ => rfl, fun _ => rfl⟩
  | succ m ih =>
    obtain ⟨y, h1, h2⟩ := ih
    exact ⟨(Fin.cons 0 y : Fin (N + m + 1) → R), fun r => by rw [hsym_cons_zero, h1],
      fun lam => by rw [← h2]; exact bsum_cons_zero lam _ y⟩

/-- Jacobi–Trudi, summed over the decreasing staircase. -/
theorem bsum_eq_sum (x : Fin N → R) (mu : YoungDiagram) (h : mu.rowLen N = 0) :
    bsum mu N x = ∑ w : Equiv.Perm (Fin N), ((Equiv.Perm.sign w : ℤ) : R) *
      ∏ b, hz x ((shiftWt (rowVec N mu) (w b) : ℤ) - (N - 1 - (b : ℕ) : ℕ)) := by
  rw [← jt_expo x mu h, jt_eq_sum]
  symm
  refine Fintype.sum_equiv ((Equiv.inv _).trans
    ((Equiv.mulLeft Fin.revPerm).trans (Equiv.mulRight Fin.revPerm))) _ _ fun w => ?_
  have hs : Equiv.Perm.sign (Fin.revPerm * w⁻¹ * Fin.revPerm : Equiv.Perm (Fin N)) =
      Equiv.Perm.sign w := by
    rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_mul, Equiv.Perm.sign_inv, mul_right_comm,
      Int.units_mul_self, one_mul]
  simp only [Equiv.trans_apply, Equiv.inv_apply, Equiv.coe_mulLeft, Equiv.coe_mulRight, hs]
  congr 1
  refine Fintype.prod_equiv (w.trans Fin.revPerm) _ _ fun b => ?_
  have h1 := (w b).2
  simp only [Equiv.trans_apply, Fin.revPerm_apply, Equiv.Perm.mul_apply, Fin.rev_rev,
    Equiv.Perm.inv_def, Equiv.symm_apply_apply, expo_apply, shiftWt, rowVec, Fin.val_rev]
  rw [show N - 1 - (N - (((w b : Fin N) : ℕ) + 1)) = (w b : ℕ) by omega,
    show N - ((b : ℕ) + 1) = N - 1 - (b : ℕ) by omega,
    show N - (((w b : Fin N) : ℕ) + 1) = N - 1 - (w b : ℕ) by omega]

theorem sum_shiftWt (mu : YoungDiagram) (h : mu.rowLen N = 0) :
    ∑ b : Fin N, shiftWt (rowVec N mu) b = mu.cells.card + ∑ b : Fin N, (N - 1 - (b : ℕ)) := by
  have h1 := sum_expo N mu h
  have h2 : ∑ b : Fin N, (N - 1 - (b : ℕ)) = ∑ b : Fin N, (b : ℕ) :=
    Fintype.sum_equiv Fin.revPerm _ _ fun b => by simp only [Fin.revPerm_apply, Fin.val_rev]; omega
  rw [h2, ← h1]
  refine Fintype.sum_equiv Fin.revPerm _ _ fun b => ?_
  have := b.2
  simp only [Fin.revPerm_apply, expo_apply, shiftWt, rowVec, Fin.val_rev]
  rw [show N - 1 - (N - ((b : ℕ) + 1)) = (b : ℕ) by omega,
    show N - ((b : ℕ) + 1) = N - 1 - (b : ℕ) by omega]

theorem prod_hz_mul (x : Fin N → R) {d : ℕ} (α β : Fin N → ℕ)
    (hd : ∑ b, α b + ∑ b, β b = d + 2 * ∑ b : Fin N, (N - 1 - (b : ℕ))) :
    (∏ b, hz x ((α b : ℤ) - (N - 1 - (b : ℕ) : ℕ))) * ∏ b, hz x ((β b : ℤ) - (N - 1 - (b : ℕ) : ℕ)) =
      ∑ lam : {lam : YoungDiagram // lam.cells.card = d}, bsum lam.1 N x *
        ssytSum (N + N) lam.1 ⊥ fun v =>
          (if shiftWt (fun i => v (Fin.castAdd N i)) = α then (1 : R) else 0) *
            if shiftWt (fun i => v (Fin.natAdd N i)) = β then 1 else 0 := by
  have hz0 : ∀ γ : Fin N → ℕ, ¬ (∀ b : Fin N, N - 1 - (b : ℕ) ≤ γ b) →
      (∏ b, hz x ((γ b : ℤ) - (N - 1 - (b : ℕ) : ℕ)) = 0) ∧ ∀ u : Fin N → ℕ, shiftWt u ≠ γ := by
    intro γ h
    push_neg at h
    obtain ⟨b, hb⟩ := h
    refine ⟨prod_eq_zero (mem_univ b) (hz_sub_of_lt x hb), fun u e => ?_⟩
    rw [← e, shiftWt] at hb
    omega
  by_cases hα : ∀ b : Fin N, N - 1 - (b : ℕ) ≤ α b
  swap
  · rw [(hz0 α hα).1, zero_mul]
    simp [ssytSum, (hz0 α hα).2]
  by_cases hβ : ∀ b : Fin N, N - 1 - (b : ℕ) ≤ β b
  swap
  · rw [(hz0 β hβ).1, mul_zero]
    simp [ssytSum, (hz0 β hβ).2]
  obtain ⟨y, h1, h2⟩ := exists_pad x N
  set ρ : Fin (N + N) → ℕ :=
    Fin.append (fun b => α b - (N - 1 - (b : ℕ))) (fun b => β b - (N - 1 - (b : ℕ)))
  have hρ : ∑ a, ρ a = d := by
    have e1 : ∀ γ : Fin N → ℕ, (∀ b : Fin N, N - 1 - (b : ℕ) ≤ γ b) →
        ∑ b, (γ b - (N - 1 - (b : ℕ))) + ∑ b : Fin N, (N - 1 - (b : ℕ)) = ∑ b, γ b :=
      fun γ h => by rw [← sum_add_distrib]; exact sum_congr rfl fun b _ => Nat.sub_add_cancel (h b)
    have := e1 α hα
    have := e1 β hβ
    rw [Fin.sum_univ_add]
    simp only [ρ, Fin.append_left, Fin.append_right]
    omega
  have h3 := prod_hsym y ρ hρ
  rw [Fin.prod_univ_add] at h3
  simp only [ρ, Fin.append_left, Fin.append_right, h1, h2, coeff_bsum] at h3
  rw [prod_congr rfl fun b _ => hz_sub_of_le x (hα b), prod_congr rfl fun b _ => hz_sub_of_le x (hβ b),
    h3]
  refine sum_congr rfl fun lam _ => ?_
  congr 2
  funext v
  rw [ite_mul, one_mul, zero_mul, ← ite_and]
  refine if_congr ?_ rfl rfl
  constructor
  · rintro rfl
    refine ⟨funext fun b => ?_, funext fun b => ?_⟩
    · have := hα b; simp only [shiftWt, Fin.append_left]; omega
    · have := hβ b; simp only [shiftWt, Fin.append_right]; omega
  · rintro ⟨e1, e2⟩
    funext a
    refine Fin.addCases (fun b => ?_) (fun b => ?_) a
    · have := congrFun e1 b; simp only [shiftWt] at this; rw [Fin.append_left]; omega
    · have := congrFun e2 b; simp only [shiftWt] at this; rw [Fin.append_right]; omega

/-- The signed count of tableaux of shape `λ` over two copies of `{1, …, n}` is `c^λ_{μν}`. -/
theorem ssytSum_eps_mul_eps (n : ℕ) (mu nu lam : YoungDiagram) (hmu : mu.card ≤ n)
    (hnu : nu.card ≤ n) :
    ssytSum (n + n) lam ⊥ (fun v =>
      eps (shiftWt fun i => v (Fin.castAdd n i)) (shiftWt (rowVec n mu)) *
        eps (shiftWt fun i => v (Fin.natAdd n i)) (shiftWt (rowVec n nu))) = (lrCoeff mu nu lam : ℤ) := by
  rw [ssytSum_branch lam (fun v => eps (shiftWt v) (shiftWt (rowVec n mu)))
    (fun v => eps (shiftWt v) (shiftWt (rowVec n nu)))]
  have hterm : ∀ kappa ∈ subdiagrams lam,
      ssytSum n kappa ⊥ (fun v => eps (shiftWt v) (shiftWt (rowVec n mu))) *
          ssytSum n lam kappa (fun v => eps (shiftWt v) (shiftWt (rowVec n nu))) =
        if kappa = mu then (LRcount n lam mu nu : ℤ) else 0 := by
    intro kappa hk
    rw [stembridge kappa ⊥ mu bot_le hmu, stembridge lam kappa nu (mem_subdiagrams.mp hk) hnu,
      LRcount_bot kappa mu hmu]
    split_ifs with h
    · subst h; simp
    · simp
  rw [sum_congr rfl hterm, sum_ite_eq']
  split_ifs with h
  · rw [lrCoeff_eq_LRcount (mem_subdiagrams.mp h) hnu]
  · rw [lrCoeff_eq_zero_of_not_le (fun h' => h (mem_subdiagrams.mpr h'))]; simp

theorem rowLen_eq_zero_of_card_le (mu : YoungDiagram) (h : mu.card ≤ N) : mu.rowLen N = 0 := by
  by_contra h0
  have h1 : ∀ i ∈ range (N + 1), (i, 0) ∈ mu.cells := fun i hi =>
    mu.isLowerSet (show ((i, 0) : ℕ × ℕ) ≤ (N, 0) from ⟨by have := mem_range.1 hi; simp only; omega, le_rfl⟩)
      ((YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h0)))
  have h2 := card_le_card_of_injOn (fun i => ((i, 0) : ℕ × ℕ)) h1
    (fun a _ b _ e => (Prod.ext_iff.1 e).1)
  rw [card_range] at h2
  exact absurd (h2.trans h) (by omega)

/-- **The Littlewood–Richardson rule**: `s_μ s_ν = ∑_λ c^λ_{μν} s_λ` in `N ≥ |μ|, |ν|` variables. -/
theorem bsum_mul_bsum (x : Fin N → R) (mu nu : YoungDiagram) (hmu : mu.card ≤ N) (hnu : nu.card ≤ N) :
    bsum mu N x * bsum nu N x =
      ∑ lam : {lam : YoungDiagram // lam.cells.card = mu.cells.card + nu.cells.card},
        (lrCoeff mu nu lam.1 : R) * bsum lam.1 N x := by
  have hm := rowLen_eq_zero_of_card_le mu hmu
  have hn := rowLen_eq_zero_of_card_le nu hnu
  have hc : ∀ lam : YoungDiagram, (lrCoeff mu nu lam : R) =
      ∑ w : Equiv.Perm (Fin N), ∑ w' : Equiv.Perm (Fin N),
        ((Equiv.Perm.sign w : ℤ) : R) * ((Equiv.Perm.sign w' : ℤ) : R) *
          ssytSum (N + N) lam ⊥ fun v =>
            (if shiftWt (fun i => v (Fin.castAdd N i)) = shiftWt (rowVec N mu) ∘ w then (1 : R) else 0) *
              if shiftWt (fun i => v (Fin.natAdd N i)) = shiftWt (rowVec N nu) ∘ w' then 1 else 0 := by
    intro lam
    have h1 := congrArg (Int.cast : ℤ → R) (ssytSum_eps_mul_eps N mu nu lam hmu hnu)
    rw [Int.cast_natCast] at h1
    rw [← h1]
    simp only [ssytSum, eps, Int.cast_sum, Int.cast_mul, Int.cast_ite, Int.cast_zero, sum_mul_sum]
    simp only [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun w _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun w' _ => sum_congr rfl fun T _ => ?_
    split_ifs <;> simp
  rw [bsum_eq_sum x mu hm, bsum_eq_sum x nu hn, sum_mul_sum]
  simp only [hc, sum_mul]
  symm
  rw [sum_comm]
  refine sum_congr rfl fun w _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun w' _ => ?_
  have h := prod_hz_mul x (d := mu.cells.card + nu.cells.card) (shiftWt (rowVec N mu) ∘ w)
    (shiftWt (rowVec N nu) ∘ w') (by
      have h1 := sum_shiftWt mu hm
      have h2 := sum_shiftWt nu hn
      rw [← Equiv.sum_comp w] at h1
      rw [← Equiv.sum_comp w'] at h2
      simp only [Function.comp_apply]
      omega)
  simp only [Function.comp_apply] at h ⊢
  rw [mul_mul_mul_comm, h, mul_sum]
  symm
  refine sum_congr rfl fun lam _ => ?_
  ring

end QOU.Mathlib.SchurProduct
