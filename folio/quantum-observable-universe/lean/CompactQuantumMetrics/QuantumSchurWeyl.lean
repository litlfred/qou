import CompactQuantumMetrics.OqSLCrossingKernel
import CompactQuantumMetrics.OqSLVacuumRing
import CompactQuantumMetrics.SchurWeylTableaux
import HeckeTemperleyLieb.HeckeDirectedSystem

/-!
# Quantum Schur-Weyl duality over every commutative ring

`R` is a commutative ring, `q` a unit of `R`, `V` the free module on the letters `0, …, n - 1`. `Op R n (M + 1)` is the algebra of the
endomorphisms of `V^{⊗(M + 1)}`, and `ker X c d` is the coefficient of the word `c` in `X (e_d)`. No `q`-integer has to be a unit, or
nonzero.

* `cross q p`: the crossing of the factors `p` and `p + 1`, given by its matrix.
* `heckeAct n q M`: the Hecke algebra of `M + 1` strands acts on `V^{⊗(M + 1)}`, the generator `σ_p` by `cross q p`.
* `antisym q M`: the antisymmetriser `∑ (-q)^(-ℓ(w)) T_w` of the Hecke algebra of `M + 1` strands.
* `schur_weyl`: **quantum Schur-Weyl duality**. The maps that commute with the coaction of `O_q(SL_n)` are the combinations of
  products of crossings; they are free of rank `∑ (number of standard tableaux of shape λ)²`; they are compatible with every change of
  the ring; and the kernel of the Hecke algebra is the two-sided ideal of the antisymmetriser on the first `n + 1` strands.
* `loop_value`: **the loop value is enough**. Over a subring that contains `q + q⁻¹` the operators `q - cross q p` generate a free
  algebra, which gives the algebra above over `R`, with quantum traces in the subring. A crossing lies in it exactly when `q` lies in
  the subring.
* `schur_weyl_and_loop_value`: both together.
-/

set_option autoImplicit false

namespace QuantumSchurWeyl

open Finset Function TensorProduct QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeDirectedSystem
open QOU.AlgebraicSubstrate.OqMat QOU.AlgebraicSubstrate.OqMat.WordTower QOU.Mathlib

variable {n M k : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### The crossings -/

/-- The crossing of the factors `p` and `p + 1`. It maps `e_a ⊗ e_a` to `q e_a ⊗ e_a`, and for `a ≠ b` it maps `e_a ⊗ e_b` to
`e_b ⊗ e_a`, plus `(q - q⁻¹) e_a ⊗ e_b` if `a < b`. -/
def cross (q : Rˣ) (p : Fin M) : Op R n (M + 1) := ofKer fun c d =>
  if d p.castSucc = d p.succ then (if c = d then (q : R) else 0)
  else (if c = exch p d then 1 else 0) + if d p.castSucc < d p.succ ∧ c = d then (q : R) - ((q⁻¹ : Rˣ) : R) else 0

theorem exch_con_zero (i j : Fin n) (J : W n M) : exch 0 (con i (con j J)) = con j (con i J) := by
  funext x
  refine Fin.cases ?_ (fun x => ?_) x
  · exact exch_left 0 _
  · refine Fin.cases ?_ (fun x => ?_) x
    · exact exch_right 0 _
    · exact exch_of_ne _ (Fin.succ_ne_zero _) fun h => Fin.succ_ne_zero _ (Fin.succ_injective _ h)

theorem exch_con_succ (p : Fin M) (i : Fin n) (J : W n (M + 1)) : exch p.succ (con i J) = con i (exch p J) := by
  funext x
  refine Fin.cases ?_ (fun x => ?_) x
  · exact exch_of_ne _ (Fin.succ_ne_zero p.castSucc).symm (Fin.succ_ne_zero _).symm
  · rw [con_succ]
    by_cases h1 : x = p.castSucc
    · rw [h1, exch_left]; exact exch_left p.succ (con i J)
    · by_cases h2 : x = p.succ
      · rw [h2]; exact (exch_right p.succ (con i J)).trans (exch_right p J).symm
      · rw [exch_of_ne J h1 h2]
        exact exch_of_ne _ (fun h => h1 (Fin.succ_injective _ h)) fun h => h2 (Fin.succ_injective _ h)

/-- The matrix of `g`, which is the negative of the inverse of the crossing. -/
theorem ker_g_apply (q : Rˣ) : ∀ {M : ℕ} (p : Fin M) (c d : W n (M + 1)), ker (g q M p) c d =
    if d p.castSucc = d p.succ then (if c = d then -((q⁻¹ : Rˣ) : R) else 0)
    else -(if c = exch p d then 1 else 0) + if d p.succ < d p.castSucc ∧ c = d then (q : R) - ((q⁻¹ : Rˣ) : R) else 0
  | 0, p, _, _ => p.elim0
  | M + 1, p, c, d => by
    revert c d
    refine Fin.cases ?_ (fun p => ?_) p
    · refine forall_con.2 fun i => forall_con.2 fun k J => forall_con.2 fun j => forall_con.2 fun l K => ?_
      rw [exch_con_zero]
      change ker (tw q) _ _ = if j = l then _ else _ + if l < j ∧ _ then _ else _
      rw [tw_con]
      simp only [con_inj, braidDiag, braidSwap]
      by_cases hJ : J = K
      · rcases lt_trichotomy j l with h | rfl | h
        · by_cases h1 : i = j <;> by_cases h2 : k = l <;> by_cases h3 : i = l <;> by_cases h4 : k = j <;> subst_vars <;>
            simp_all [h.ne, h.ne', h.not_gt]
        · by_cases h1 : i = j <;> by_cases h2 : k = j <;> subst_vars <;> simp_all
        · by_cases h1 : i = j <;> by_cases h2 : k = l <;> by_cases h3 : i = l <;> by_cases h4 : k = j <;> subst_vars <;>
            simp_all [h.ne, h.ne']
      · simp [hJ]
    · refine forall_con.2 fun i J => forall_con.2 fun j K => ?_
      change ker (up (g q M p)) _ _ = _
      rw [up_con, ker_g_apply q p, exch_con_succ, ← Fin.succ_castSucc, con_succ, con_succ]
      simp only [con_inj]
      by_cases h : i = j <;> simp [h]

theorem cross_eq (q : Rˣ) (p : Fin M) : cross (n := n) q p = ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1 - g q M p := ker_ext fun c d => by
  have h : ker (((q : R) - ((q⁻¹ : Rˣ) : R)) • 1 - g q M p) c d =
      ((q : R) - ((q⁻¹ : Rˣ) : R)) * (if c = d then 1 else 0) - ker (g q M p) c d := by rw [← ker_one, ← ker_smul]; rfl
  rw [h, ker_g_apply, cross, ker_ofKer]
  rcases lt_trichotomy (d p.castSucc) (d p.succ) with h1 | h1 | h1
  · have h3 : ¬(d p.succ < d p.castSucc ∧ c = d) := fun h2 => h1.not_gt h2.1
    rw [ite_eq_right h1.ne, ite_eq_right h1.ne, ite_eq_right h3]
    by_cases h2 : c = d
    · simp [h1, h2]; ring
    · simp [h1, h2]
  · rw [ite_eq_left h1, ite_eq_left h1]
    split_ifs <;> ring
  · have h3 : ¬(d p.castSucc < d p.succ ∧ c = d) := fun h2 => h1.not_gt h2.1
    rw [ite_eq_right h1.ne', ite_eq_right h1.ne', ite_eq_right h3]
    by_cases h2 : c = d <;> simp [h1, h2]

theorem hook_eq (q : Rˣ) (p : Fin M) : hook (n := n) q M p = (q : R) • 1 - cross q p := by
  rw [hook, cross_eq]; module

/-! ### The Hecke algebra -/

section Flip

variable {A : Type*} [Ring A] [Algebra R A] (r : R) {s t : A}

theorem flip_sq (h : t * t = r • t + 1) : (r • 1 - t) * (r • 1 - t) = r • (r • 1 - t) + 1 := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h, smul_sub]; abel

theorem flip_comm (h : s * t = t * s) : (r • 1 - s) * (r • 1 - t) = (r • 1 - t) * (r • 1 - s) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h, smul_sub]; abel

theorem flip_braid (hs : s * s = r • s + 1) (ht : t * t = r • t + 1) (h : s * t * s = t * s * t) :
    (r • 1 - s) * (r • 1 - t) * (r • 1 - s) = (r • 1 - t) * (r • 1 - s) * (r • 1 - t) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, hs, ht, h, smul_add]; abel

end Flip

variable (n M) in
/-- **The Hecke algebra of `M + 1` strands acts on `V^{⊗(M + 1)}`**: the generator `σ_p` acts by the crossing of the factors `p`
and `p + 1`. -/
noncomputable def heckeAct (q : Rˣ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M →ₐ[R] Op R n (M + 1) :=
  Hecke.lift R _ _ M (cross q)
    (fun i => by rw [cross_eq, flip_sq _ (g_sq q i.2), q.mul_inv, one_smul])
    (fun i hi => by rw [cross_eq, cross_eq]; exact flip_braid _ (g_sq q i.2) (g_sq q hi) (g_braid q hi))
    (fun i j hij => by rw [cross_eq, cross_eq]; exact flip_comm _ (g_comm q hij).symm)

theorem heckeAct_σ (q : Rˣ) (i : Fin M) : heckeAct n M q (Hecke.σ R _ _ M i) = cross q i := Hecke.lift_σ ..

variable (M) in
/-- The automorphism `σ_i ↦ (q - q⁻¹) - σ_i = -σ_i⁻¹` of the Hecke algebra. -/
noncomputable def flip (q : Rˣ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M →ₐ[R] Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M :=
  have h : ∀ i, Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) M i * Hecke.σ R _ _ M i =
      ((q : R) - ((q⁻¹ : Rˣ) : R)) • Hecke.σ R _ _ M i + 1 := fun i => by
    rw [Hecke.σ_quadratic, q.mul_inv, one_smul]
  Hecke.lift R _ _ M (fun i => ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1 - Hecke.σ R _ _ M i)
    (fun i => by rw [flip_sq _ (h i), q.mul_inv, one_smul])
    (fun i hi => flip_braid _ (h i) (h _) (Hecke.σ_braid R _ _ M i hi))
    (fun i j hij => flip_comm _ (Hecke.σ_commute R _ _ M i j hij))

theorem flip_σ (q : Rˣ) (i : Fin M) : flip M q (Hecke.σ R _ _ M i) = ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1 - Hecke.σ R _ _ M i := by
  rw [flip, Hecke.lift_σ]

theorem flip_flip (q : Rˣ) (a) : flip M q (flip M q a) = a := by
  have h : (flip M q).comp (flip M q) = AlgHom.id R _ := Hecke.hom_ext _ _ _ _ fun i => by
    rw [AlgHom.comp_apply, flip_σ, map_sub, map_smul, map_one, flip_σ, sub_sub_cancel]; rfl
  exact DFunLike.congr_fun h a

theorem rho_flip (q : Rˣ) (a) : rho n q (le_refl M) (flip M q a) = heckeAct n M q a := by
  have h : (rho n q (le_refl M)).comp (flip M q) = heckeAct n M q := Hecke.hom_ext _ _ _ _ fun i => by
    rw [AlgHom.comp_apply, flip_σ, map_sub, map_smul, map_one, rho_σ, heckeAct_σ, cross_eq]
  exact DFunLike.congr_fun h a

theorem range_heckeAct (q : Rˣ) : (heckeAct n M q).range = B n q M := by
  rw [← range_rho]
  ext X
  constructor
  · rintro ⟨a, rfl⟩; exact ⟨flip M q a, rho_flip q a⟩
  · rintro ⟨a, rfl⟩; exact ⟨flip M q a, by change heckeAct n M q _ = rho n q _ a; rw [← rho_flip, flip_flip]⟩

/-- The crossings generate the algebra `B n q M`. -/
theorem adjoin_cross (q : Rˣ) : Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)) = B n q M := by
  refine le_antisymm (Algebra.adjoin_le ?_) (Algebra.adjoin_le ?_)
  · rintro _ ⟨p, rfl⟩; rw [cross_eq]; exact sub_mem (Subalgebra.smul_mem _ (one_mem _) _) (g_mem q p.2)
  · rintro _ ⟨p, hp, rfl⟩
    have h : g (n := n) q M p = ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1 - cross q ⟨p, hp⟩ := by rw [cross_eq, sub_sub_cancel]
    rw [h]
    exact sub_mem (Subalgebra.smul_mem _ (one_mem _) _) (Algebra.subset_adjoin ⟨_, rfl⟩)

/-- With at least as many letters as strands the Hecke algebra acts faithfully. -/
theorem heckeAct_injective (q : Rˣ) (h : M + 1 ≤ n) : Injective (heckeAct n M q) := fun a b hab => by
  rw [← rho_flip, ← rho_flip] at hab
  have h1 := congrArg (flip M q) (rho_injective q h hab)
  rwa [flip_flip, flip_flip] at h1

/-! ### The antisymmetriser -/

variable (M) in
/-- The antisymmetriser `∑ (-q)^(-ℓ(w)) T_w` of the Hecke algebra of `M + 1` strands. -/
noncomputable def antisym (q : Rˣ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M :=
  ∑ w : Equiv.Perm (Fin (M + 1)), (-((q⁻¹ : Rˣ) : R)) ^ ninv w • stdElt M w

/-- The word of the first letters in decreasing order. -/
def dec (h : M + 1 ≤ n) : W n (M + 1) := mir (Fin.castLE h)

theorem dec_lt (h : M + 1 ≤ n) {s t : Fin (M + 1)} : dec h s < dec h t ↔ t < s := by
  change Fin.rev (Fin.castLE h s) < Fin.rev (Fin.castLE h t) ↔ _
  rw [Fin.rev_lt_rev, Fin.castLE_lt_castLE_iff]

theorem dec_injective (h : M + 1 ≤ n) : Injective (dec h) := mir_injective.2 (Fin.castLE_injective h)

/-- A permutation other than the identity has a left descent. -/
theorem exists_descent {w : Equiv.Perm (Fin (M + 1))} (h : w ≠ 1) : ∃ i : Fin M, w⁻¹ i.succ < w⁻¹ i.castSucc := by
  by_contra h2
  push Not at h2
  have h3 : StrictMono (w⁻¹ : Equiv.Perm (Fin (M + 1))) := Fin.strictMono_iff_lt_succ.2 fun i =>
    lt_of_le_of_ne (h2 i) (w⁻¹.injective.ne (Fin.castSucc_lt_succ (i := i)).ne)
  have h4 : ⇑(w⁻¹) = id := (h3.range_inj_of_wellFoundedLT strictMono_id).1 (by
    rw [w⁻¹.surjective.range_eq, Set.range_id])
  exact h (inv_eq_one.1 (Equiv.ext fun x => congrFun h4 x))

/-- **On the decreasing word `T_w` only permutes the letters.** -/
theorem ker_heckeAct_stdElt (q : Rˣ) (h : M + 1 ≤ n) (w : Equiv.Perm (Fin (M + 1))) (c : W n (M + 1)) :
    ker (heckeAct n M q (stdElt M w)) c (dec h) = if c = dec h ∘ ⇑w⁻¹ then 1 else 0 := by
  induction hl : ninv w generalizing w c with
  | zero =>
    have h1 : w = 1 := by
      by_contra h1
      obtain ⟨i, hi⟩ := exists_descent h1
      have h2 := ninv_adjT_mul_of_lt (adjT i * w) i (by
        simpa [mul_inv_rev, adjT, Equiv.Perm.mul_apply] using hi)
      rw [← mul_assoc, adjT_mul_self, one_mul] at h2
      omega
    rw [h1, stdElt_one, map_one, ker_one, inv_one]; rfl
  | succ l ih =>
    obtain ⟨i, hi⟩ := exists_descent (w := w) fun h4 => by rw [h4, ninv_one] at hl; omega
    set v := adjT i * w with hv
    have hv' : v⁻¹ i.castSucc < v⁻¹ i.succ := by simpa [hv, mul_inv_rev, adjT, Equiv.Perm.mul_apply] using hi
    have hw : adjT i * v = w := by rw [hv, ← mul_assoc, adjT_mul_self, one_mul]
    have h2 := ninv_adjT_mul_of_lt v i hv'
    rw [hw, hl] at h2
    rw [← hw, ← σ_mul_stdElt_of_lt M v i hv', map_mul, heckeAct_σ, ker_mul]
    simp only [fun e => ih v e (by omega)]
    rw [sum_eq_single (dec h ∘ ⇑v⁻¹) (fun e _ he => by rw [ite_eq_right he, mul_zero]) fun h => absurd (mem_univ _) h,
      ite_eq_left rfl, mul_one, cross, ker_ofKer]
    have h3 : (dec h ∘ ⇑v⁻¹) i.succ < (dec h ∘ ⇑v⁻¹) i.castSucc := (dec_lt h).2 hv'
    have h5 : ¬((dec h ∘ ⇑v⁻¹) i.castSucc < (dec h ∘ ⇑v⁻¹) i.succ ∧ c = dec h ∘ ⇑v⁻¹) := fun h4 => h3.not_gt h4.1
    rw [ite_eq_right h3.ne', ite_eq_right h5, add_zero]
    have h4 : exch i (dec h ∘ ⇑v⁻¹) = dec h ∘ ⇑(adjT i * v)⁻¹ := by
      rw [mul_inv_rev]; rfl
    rw [h4]

theorem inversions_dec (h : M + 1 ≤ n) (w : Equiv.Perm (Fin (M + 1))) : inversions (dec h ∘ ⇑w⁻¹) + ninv w = npairs (M + 1) := by
  rw [← ninv_inv w]
  exact inversions_mir (c := Fin.castLE h ∘ ⇑w⁻¹) ((Fin.castLE_injective h).comp w⁻¹.injective)

/-- **The antisymmetriser of the Hecke algebra acts as the antisymmetriser of the words**, up to a unit. -/
theorem heckeAct_antisym (q : Rˣ) (h : M + 1 ≤ n) : heckeAct n M q (antisym M q) =
    (-((q⁻¹ : Rˣ) : R)) ^ (npairs (M + 1) + npairs (M + 1)) • asym q n (M + 1) := by
  have hmem : heckeAct n M q (antisym M q) ∈ BB n q (M + 1) := by
    change _ ∈ B n q M; rw [← range_heckeAct]; exact ⟨_, rfl⟩
  refine (comm_of_mem_BB hmem).eq_of_column
    (comm_of_mem_BB (Subalgebra.smul_mem _ ((comm_asym _).mem_BB h) _)) (dec_injective h) fun c => ?_
  have h1 : ker (heckeAct n M q (antisym M q)) c (dec h) =
      ∑ w : Equiv.Perm (Fin (M + 1)), (-((q⁻¹ : Rˣ) : R)) ^ ninv w * if c = dec h ∘ ⇑w⁻¹ then 1 else 0 := by
    simp only [antisym, map_sum, map_smul, ← ker_heckeAct_stdElt q h]
    simp only [ker, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul]
  rw [h1, ker_smul, ker_asym]
  have hq : (-((q⁻¹ : Rˣ) : R)) * -(q : R) = 1 := by rw [neg_mul_neg, q.inv_mul]
  by_cases hc : ∃ w : Equiv.Perm (Fin (M + 1)), c = dec h ∘ ⇑w⁻¹
  · obtain ⟨w, rfl⟩ := hc
    rw [sum_eq_single w]
    · have h2 : univ.image (dec h ∘ ⇑w⁻¹) = univ.image (dec h) := by
        rw [← image_image, image_univ_of_surjective w⁻¹.surjective]
      rw [ite_eq_left rfl, mul_one, ite_eq_left ⟨(dec_injective h).comp w⁻¹.injective, dec_injective h, h2⟩]
      have h3 := inversions_dec h w
      have h4 : inversions (dec h) = npairs (M + 1) := by
        have := inversions_dec h 1
        rwa [ninv_one, inv_one] at this
      rw [h4]
      have h5 : npairs (M + 1) + npairs (M + 1) = ninv w + (inversions (dec h ∘ ⇑w⁻¹) + npairs (M + 1)) := by omega
      conv_rhs => rw [h5, pow_add, mul_assoc, ← mul_pow, hq, one_pow, mul_one]
    · intro v _ hv
      rw [ite_eq_right fun e => hv ?_, mul_zero]
      have h2 : ∀ x, w⁻¹ x = v⁻¹ x := fun x => dec_injective h (congrFun e x)
      exact (inv_injective (Equiv.ext h2)).symm
    · exact fun h => absurd (mem_univ _) h
  · rw [sum_eq_zero fun w _ => by rw [ite_eq_right fun e => hc ⟨w, e⟩, mul_zero], ite_eq_right, mul_zero]
    rintro ⟨h2, -, h3⟩
    have h4 : ∀ s, ∃ t, dec h t = c s := fun s => by
      obtain ⟨t, -, ht⟩ := mem_image.1 (h3 ▸ mem_image_of_mem c (mem_univ s)); exact ⟨t, ht⟩
    choose f hf using h4
    have h5 : Injective f := fun s t hst => h2 (by rw [← hf s, ← hf t, hst])
    refine hc ⟨(Equiv.ofBijective f (Finite.injective_iff_bijective.1 h5))⁻¹, funext fun s => ?_⟩
    rw [inv_inv]; exact (hf s).symm

/-- On the first `k + 1` strands the Hecke algebra of `k + 1` strands acts on the first `k + 1` factors. -/
theorem heckeAct_incl (q : Rˣ) (h : k ≤ M) (a) :
    heckeAct n M q (heckeInclLE R _ _ k M h a) = frst (Nat.succ_le_succ h) (heckeAct n k q a) := by
  obtain ⟨m, rfl⟩ : ∃ m, M = m + k := ⟨M - k, by omega⟩
  have h1 : (heckeAct n (m + k) q).comp (heckeInclLE R _ _ k (m + k) h) = (emb m (k + 1)).comp (heckeAct n k q) :=
    Hecke.hom_ext _ _ _ _ fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, heckeAct_σ]
      refine (congrArg _ (heckeInclLE_σ R _ _ k (m + k) h i i.2)).trans ?_
      rw [heckeAct_σ, cross_eq, cross_eq, map_sub, map_smul, map_one, emb_g q m i.2]
  rw [frst_eq_emb (m := m)]
  exact DFunLike.congr_fun h1 a

/-- **The kernel.** With fewer letters than strands, an element of the Hecke algebra acts as zero exactly when it lies in the two-sided
ideal of the antisymmetriser on the first `n + 1` strands. -/
theorem heckeAct_eq_zero_iff (q : Rˣ) (h : n ≤ M) (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M) :
    heckeAct n M q a = 0 ↔ a ∈ TwoSidedIdeal.span {heckeInclLE R _ _ n M h (antisym n q)} := by
  have hN : n ≤ M + 1 := by omega
  have hz : ∀ b, heckeAct n M q b = 0 ↔ heckeAct (M + 1) M q b ∈ asymIdeal (M + 1) (M + 1) (n + 1) q := fun b => by
    rw [← rho_flip, ← rho_flip, rho_eq_zero_iff hN]
  have hu : (-((q⁻¹ : Rˣ) : R)) ^ (npairs (n + 1) + npairs (n + 1)) * (-(q : R)) ^ (npairs (n + 1) + npairs (n + 1)) = 1 := by
    rw [← mul_pow, neg_mul_neg, q.inv_mul, one_pow]
  have hfs : ∀ (r : R) (X : Op R (M + 1) (n + 1)), frst (Nat.succ_le_succ h) (r • X) = r • frst (Nat.succ_le_succ h) X := fun r X =>
    ker_ext fun c d => by
      rw [ker_smul, frst, frst, ker_ofKer, ker_ofKer]; split_ifs
      · exact ker_smul _ _ _ _
      · rw [mul_zero]
  have hgen : heckeAct (M + 1) M q (heckeInclLE R _ _ n M h (antisym n q)) =
      (-((q⁻¹ : Rˣ) : R)) ^ (npairs (n + 1) + npairs (n + 1)) • frst (Nat.succ_le_succ h) (asym q (M + 1) (n + 1)) := by
    rw [heckeAct_incl, heckeAct_antisym q (Nat.succ_le_succ h), hfs]
  constructor
  · intro ha
    rw [hz] at ha
    -- the ideal is the image of the ideal of the Hecke algebra, which acts faithfully on `M + 1` letters
    have h1 : ∀ Z ∈ asymIdeal (M + 1) (M + 1) (n + 1) q,
        ∃ z ∈ TwoSidedIdeal.span {heckeInclLE R (q : R) ((q⁻¹ : Rˣ) : R) n M h (antisym n q)}, heckeAct (M + 1) M q z = Z := by
      intro Z hZ
      induction hZ using Submodule.span_induction with
      | mem Z h' =>
        obtain ⟨h1, A, hA, C, hC, rfl⟩ := h'
        change A ∈ B (M + 1) q M at hA
        change C ∈ B (M + 1) q M at hC
        rw [← range_heckeAct] at hA hC
        obtain ⟨x, rfl⟩ := hA
        obtain ⟨y, rfl⟩ := hC
        refine ⟨(-(q : R)) ^ (npairs (n + 1) + npairs (n + 1)) • x * heckeInclLE R _ _ n M h (antisym n q) * y,
          TwoSidedIdeal.mul_mem_right _ _ _ (TwoSidedIdeal.mul_mem_left _ _ _ (TwoSidedIdeal.subset_span rfl)), ?_⟩
        rw [map_mul, map_mul, map_smul, hgen, smul_mul_smul_comm, mul_comm, hu, one_smul]; rfl
      | zero => exact ⟨0, zero_mem _, map_zero _⟩
      | add X Y _ _ hX hY =>
        obtain ⟨x, hx, rfl⟩ := hX
        obtain ⟨y, hy, rfl⟩ := hY
        exact ⟨x + y, add_mem hx hy, map_add _ _ _⟩
      | smul r X _ hX =>
        obtain ⟨x, hx, rfl⟩ := hX
        refine ⟨r • x, ?_, map_smul _ _ _⟩
        rw [Algebra.smul_def]; exact TwoSidedIdeal.mul_mem_left _ _ _ hx
    obtain ⟨z, hz1, hz2⟩ := h1 _ ha
    rwa [← heckeAct_injective q le_rfl hz2]
  · intro ha
    have h1 : TwoSidedIdeal.span {heckeInclLE R (q : R) ((q⁻¹ : Rˣ) : R) n M h (antisym n q)} ≤ TwoSidedIdeal.ker (heckeAct n M q) := by
      refine TwoSidedIdeal.span_le.2 ?_
      rintro _ rfl
      refine (TwoSidedIdeal.mem_ker _).2 ((hz _).2 ?_)
      rw [hgen]
      refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨Nat.succ_le_succ h, 1, one_mem _, 1, one_mem _, ?_⟩)
      rw [one_mul, mul_one]
    exact (TwoSidedIdeal.mem_ker _).1 (h1 ha)

/-! ### The duality -/

/-- The number of pairs of standard tableaux of the same shape with `M` cells and at most `n` rows. -/
noncomputable def rank (n M : ℕ) : ℕ := ∑ p : Nat.Partition M with p.parts.card ≤ n, numStandardYoungTableaux (partitionShape p) ^ 2

theorem nonempty_equiv (n M : ℕ) : Nonempty (LatPair n M ≃ Fin (rank n M)) :=
  ⟨(Finite.equivFin _).trans (finCongr (card_latPair n M))⟩

/-- **Quantum Schur-Weyl duality over every commutative ring.** `q` is a unit of the commutative ring `R`; nothing else is assumed.

1. An endomorphism of `V^{⊗(M + 1)}` commutes with the coaction of `O_q(SL_n)` exactly when it is a combination of products of
   crossings.
2. These endomorphisms are a free module. Its rank is the sum of the squares of the numbers of standard tableaux of shape `λ`, over
   the partitions `λ` of `M + 1` with at most `n` parts.
3. Over a commutative `R`-algebra `R'` the endomorphisms are `R'` tensored with the endomorphisms over `R`.
4. An element of the Hecke algebra acts as zero exactly when it lies in the two-sided ideal of the antisymmetriser on the first
   `n + 1` strands, if there are so many.
5. If there are at most `n` strands, the Hecke algebra acts faithfully. -/
theorem schur_weyl (n M : ℕ) (q : Rˣ) :
    (∀ X : Op R n (M + 1), MathlibExt.HopfIntegral.IsHom (strandPow q n (M + 1)).coaction (strandPow q n (M + 1)).coaction X ↔
      X ∈ Algebra.adjoin R (Set.range (cross (n := n) (M := M) q))) ∧
    Nonempty (Module.Basis (Fin (rank n (M + 1))) R (Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)))) ∧
    (∀ (R' : Type*) [CommRing R'] [Algebra R R'],
      ∃ f : R' ⊗[R] Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)) ≃ₐ[R']
          Algebra.adjoin R' (Set.range (cross (n := n) (M := M) (Units.map (algebraMap R R').toMonoidHom q))),
        ∀ X c d, ker (f (1 ⊗ₜ X) : Op R' n (M + 1)) c d = algebraMap R R' (ker (X : Op R n (M + 1)) c d)) ∧
    (∀ (h : n ≤ M) (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M),
      heckeAct n M q a = 0 ↔ a ∈ TwoSidedIdeal.span {heckeInclLE R _ _ n M h (antisym n q)}) ∧
    (M + 1 ≤ n → Injective (heckeAct n M q)) := by
  refine ⟨fun X => ?_, ?_, fun R' _ _ => ?_, heckeAct_eq_zero_iff q, heckeAct_injective q⟩
  · rw [adjoin_cross]; exact isHom_iff_mem_crossings
  · rw [adjoin_cross]
    obtain ⟨b, -⟩ := exists_basis_bc.{_, 0} n (M + 1) q
    obtain ⟨e⟩ := nonempty_equiv n (M + 1)
    exact ⟨b.reindex e⟩
  · rw [adjoin_cross, adjoin_cross]
    refine ⟨AlgEquiv.ofBijective (baseChange R' n q (M + 1)) (bijective_baseChange n q (M + 1)), fun X c d => ?_⟩
    have e : baseChange R' n q (M + 1) (1 ⊗ₜ X) = bcAlg n q (M + 1) X :=
      (Algebra.TensorProduct.lift_tmul _ _ _ _ _).trans (by rw [map_one, one_mul])
    exact (congrArg (fun Z : BB n _ (M + 1) => ker (Z : Op R' n (M + 1)) c d) e).trans (ker_bc _ _ _ _)

/-- The operators `q - cross q p` are the generators of `hookAlg`. -/
theorem adjoin_hook (q : Rˣ) (R₀ : Subring R) :
    Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p) = hookAlg R₀ n q (M + 1) := by
  refine congrArg _ (Set.ext fun X => ⟨?_, ?_⟩)
  · rintro ⟨p, rfl⟩; exact ⟨p, p.2, (hook_eq q p).symm⟩
  · rintro ⟨p, hp, rfl⟩; exact ⟨⟨p, hp⟩, (hook_eq q ⟨p, hp⟩).symm⟩

theorem cross_mem_hookAlg_iff {R₀ : Subring R} (hδ : (q : R) + ((q⁻¹ : Rˣ) : R) ∈ R₀) (hn : 0 < n) (p : Fin M) :
    cross q p ∈ hookAlg R₀ n q (M + 1) ↔ (q : R) ∈ R₀ := by
  have hδ' : algebraMap R₀ R ⟨_, hδ⟩ = q + ((q⁻¹ : Rˣ) : R) := rfl
  have hk : hook (n := n) q M p ∈ hookAlg R₀ n q (M + 1) := Algebra.subset_adjoin ⟨p, p.2, rfl⟩
  have h0 : (⟨_, hδ⟩ : R₀) • (1 : Op R n (M + 1)) = (q : R) • 1 + ((q⁻¹ : Rˣ) : R) • 1 := by
    rw [← algebraMap_smul R (⟨_, hδ⟩ : R₀), hδ', add_smul]
  have hd : (⟨_, hδ⟩ : R₀) • (1 : Op R n (M + 1)) ∈ hookAlg R₀ n q (M + 1) := Subalgebra.smul_mem _ (one_mem _) _
  have h1 : cross (n := n) q p = (⟨_, hδ⟩ : R₀) • 1 - hook q M p - hook q M p + g q M p := by
    rw [h0, cross_eq, hook]; module
  have h2 : g (n := n) q M p = cross q p - ((⟨_, hδ⟩ : R₀) • 1 - hook q M p - hook q M p) := by rw [h1]; abel
  have h3 : cross q p ∈ hookAlg R₀ n q (M + 1) ↔ g q M p ∈ hookAlg R₀ n q (M + 1) :=
    ⟨fun h => by rw [h2]; exact sub_mem h (sub_mem (sub_mem hd hk) hk), fun h => by rw [h1]; exact add_mem (sub_mem (sub_mem hd hk) hk) h⟩
  rw [h3, g_mem_hookAlg_iff hδ' hn p.2]
  exact ⟨fun ⟨r, hr⟩ => hr ▸ r.2, fun h => ⟨⟨_, h⟩, rfl⟩⟩

/-- The change of ring for `hookAlg`, for every injective map of rings `k → K` whose image contains `q + q⁻¹`. -/
theorem exists_extend {k K : Type*} [CommRing k] [CommRing K] [Algebra k K] {q : Kˣ} {δ : k}
    (hδ : algebraMap k K δ = q + ((q⁻¹ : Kˣ) : K)) (hi : Injective (algebraMap k K)) (n M : ℕ) :
    ∃ f : K ⊗[k] hookAlg k n q M ≃ₐ[K] BB n q M, ∀ X, (f (1 ⊗ₜ X) : Op K n M) = X := by
  refine ⟨AlgEquiv.ofBijective (WordTower.extend hδ n M) (bijective_extend hδ hi n M), fun X => ?_⟩
  have e : WordTower.extend hδ n M (1 ⊗ₜ X) = hookIncl hδ n M X :=
    (Algebra.TensorProduct.lift_tmul _ _ _ _ _).trans (by rw [map_one, one_mul])
  rw [AlgEquiv.ofBijective_apply, e]; rfl

/-- **The loop value is enough.** `R₀` is a subring of `R` that contains `q + q⁻¹`, but not necessarily `q`. The `R₀`-algebra
generated by the operators `q - cross q p` has these properties.

1. It is a free `R₀`-module, of the rank of `schur_weyl`.
2. `R` tensored with it is the algebra of the combinations of products of crossings.
3. The quantum traces `Tr (K^{⊗(M + 1)} X)`, `K = diag (q^(n - 1), q^(n - 3), …, q^(1 - n))`, of its elements lie in `R₀`.
4. A crossing lies in it exactly when `q` lies in `R₀`. -/
theorem loop_value (n M : ℕ) (q : Rˣ) (R₀ : Subring R) (hδ : (q : R) + ((q⁻¹ : Rˣ) : R) ∈ R₀) :
    Nonempty (Module.Basis (Fin (rank n (M + 1))) R₀
      (Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p))) ∧
    (∃ f : R ⊗[R₀] Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p) ≃ₐ[R]
        Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)),
      ∀ X, (f (1 ⊗ₜ X) : Op R n (M + 1)) = X) ∧
    (∀ X ∈ Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p),
      ∑ c, ((∏ s, q ^ ((n : ℤ) - 1 - 2 * (c s : ℕ)) : Rˣ) : R) * ker X c c ∈ R₀) ∧
    (0 < n → ∀ p : Fin M, cross q p ∈
      Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p) ↔ (q : R) ∈ R₀) := by
  have hδ' : algebraMap R₀ R ⟨_, hδ⟩ = q + ((q⁻¹ : Rˣ) : R) := rfl
  have hi : Injective (algebraMap R₀ R) := Subtype.val_injective
  rw [adjoin_hook]
  refine ⟨?_, ?_, fun X hX => ?_, fun hn p => ?_⟩
  · obtain ⟨b⟩ := nonempty_basis_hookAlg hδ' hi n (M + 1)
    obtain ⟨e⟩ := nonempty_equiv n (M + 1)
    exact ⟨b.reindex e⟩
  · rw [adjoin_cross]; exact exists_extend hδ' hi n (M + 1)
  · obtain ⟨r, hr⟩ := qtr_mem hδ' hX
    change qtr q X ∈ R₀
    rw [hr]; exact r.2
  · exact cross_mem_hookAlg_iff hδ hn p

/-- **Quantum Schur-Weyl duality over every commutative ring, and the loop value.** The two theorems `schur_weyl` and `loop_value`
together: the same crossings, the same rank, over the same ring. -/
theorem schur_weyl_and_loop_value (n M : ℕ) (q : Rˣ) :
    ((∀ X : Op R n (M + 1), MathlibExt.HopfIntegral.IsHom (strandPow q n (M + 1)).coaction (strandPow q n (M + 1)).coaction X ↔
      X ∈ Algebra.adjoin R (Set.range (cross (n := n) (M := M) q))) ∧
    Nonempty (Module.Basis (Fin (rank n (M + 1))) R (Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)))) ∧
    (∀ (R' : Type*) [CommRing R'] [Algebra R R'],
      ∃ f : R' ⊗[R] Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)) ≃ₐ[R']
          Algebra.adjoin R' (Set.range (cross (n := n) (M := M) (Units.map (algebraMap R R').toMonoidHom q))),
        ∀ X c d, ker (f (1 ⊗ₜ X) : Op R' n (M + 1)) c d = algebraMap R R' (ker (X : Op R n (M + 1)) c d)) ∧
    (∀ (h : n ≤ M) (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) M),
      heckeAct n M q a = 0 ↔ a ∈ TwoSidedIdeal.span {heckeInclLE R _ _ n M h (antisym n q)}) ∧
    (M + 1 ≤ n → Injective (heckeAct n M q))) ∧
    ∀ R₀ : Subring R, (q : R) + ((q⁻¹ : Rˣ) : R) ∈ R₀ →
    Nonempty (Module.Basis (Fin (rank n (M + 1))) R₀
      (Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p))) ∧
    (∃ f : R ⊗[R₀] Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p) ≃ₐ[R]
        Algebra.adjoin R (Set.range (cross (n := n) (M := M) q)),
      ∀ X, (f (1 ⊗ₜ X) : Op R n (M + 1)) = X) ∧
    (∀ X ∈ Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p),
      ∑ c, ((∏ s, q ^ ((n : ℤ) - 1 - 2 * (c s : ℕ)) : Rˣ) : R) * ker X c c ∈ R₀) ∧
    (0 < n → ∀ p : Fin M, cross q p ∈
      Algebra.adjoin R₀ (Set.range fun p : Fin M => (q : R) • (1 : Op R n (M + 1)) - cross q p) ↔ (q : R) ∈ R₀) :=
  ⟨schur_weyl n M q, loop_value n M q⟩

end QuantumSchurWeyl
