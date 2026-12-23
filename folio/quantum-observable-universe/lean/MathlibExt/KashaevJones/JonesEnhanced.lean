import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.KashaevJones.ChangeOfRing
import MathlibExt.KashaevJones.JonesBraid

/-!
# The enhanced Yang–Baxter operator `S_J` and the coloured Jones polynomial

For every commutative ring `R`, every unit `r` (`s = r²`) and every `N ≥ 1`:

* `jonesEnh r N`: `S_J = (R_J, μ_J, s^{(N²-1)/2}, 1)` is an enhanced Yang–Baxter operator (Lemma 4.5 of
  Murakami–Murakami). The source prints the constant `s^{N²-1}`; the exponent has to be `(N²-1)/2`, as
  `Sp₂(R_J (1 ⊗ μ_J)) = s^{(N²-1)/2}` shows (`N = 2`: `s^{3/2}`).
* `colouredJones r N`: a number for every braid, with `T_{S_J,1}(b) = colouredJones r N b · id` (`jonesEnh_openInv`), and
  invariant under Markov equivalence (`colouredJones_markov`). It is `1` on the trivial braid with one strand.

*Proof.* Everything is proved over `Λ = ℤ[T, T⁻¹]`, `r = T`, a domain in which the integers `s^k - s^{-k}` are not zero, and
carried to `R` by `T ↦ r`. Over `Λ` an operator on `Λ^N` that commutes with `X` and with the diagonal operator `K` is a
scalar, because the entries of `K` are distinct and those of `X` are not zero. The operator traces commute with `X` and `K`,
because `R_J` does. This gives the two Markov constants from one matrix entry each, and shows that `T_{S_J,1}(b)` is a scalar
`J(b)`. Then `J(b) · tr μ_J` is the full trace, which conjugation does not change, and `tr μ_J ≠ 0`. ∎

The invariance is stated here for Markov equivalence of braids. The passage to links in `ℝ³`, by the theorems of Alexander
and Markov, is in `QOU/BraidsAndKnots/KashaevLinkTypes.lean`.

-- Ref: [murakami-murakami2001] §2, §3, Lemma 4.5
-/

namespace MathlibExt.KashaevJones

open Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open Finsupp (single linearCombination linearCombination_single smul_single)

/-! ### Operators on one strand -/

section OneStrand

variable {R : Type*} [CommRing R] {ι : Type*}

/-- An operator on `V^{⊗ 1}` as an operator on `V`. -/
noncomputable def unl (f : Op R (Strand ι 1)) : Op R ι :=
  linearCombination R fun i => Finsupp.mapDomain Prod.snd (f (single ((PUnit.unit, i) : Strand ι 0 × ι) 1))

theorem lst_unl (f : Op R (Strand ι 1)) : lst (unl f) = f := by
  refine op_ext fun ⟨u, i⟩ => ?_
  refine (ampR_single (J := Strand ι 0) (unl f) u i).trans ?_
  rw [unl, linearCombination_single, one_smul, ← Finsupp.mapDomain_comp]
  exact Finsupp.mapDomain_id

theorem lst_injective : Function.Injective (lst (R := R) (ι := ι) (n := 0)) := by
  intro f g h
  refine op_ext fun i => ?_
  have h1 := DFunLike.congr_fun h (single ((PUnit.unit, i) : Strand ι 0 × ι) 1)
  have h2 : ∀ f : Op R ι, Finsupp.mapDomain Prod.snd (lst (n := 0) f (single ((PUnit.unit, i) : Strand ι 0 × ι) 1)) =
      f (single i 1) := fun f => by
    refine (congrArg _ (ampR_single (J := Strand ι 0) f PUnit.unit i)).trans ?_
    rw [← Finsupp.mapDomain_comp]; exact Finsupp.mapDomain_id
  rw [← h2 f, ← h2 g, h1]

end OneStrand

/-! ### Scalars -/

section Scalar

variable {R : Type*} [CommRing R] [NoZeroDivisors R] (r : Rˣ) (N : ℕ)

theorem scalar_of_comm (hz : Function.Injective (zp r)) {f : Op R (Fin N)} (hX : Commute f (raise r N))
    (hK : Commute f (wt r N 1)) (k₀ : Fin N) : f = f (single k₀ 1) k₀ • 1 := by
  have hw : ∀ (v : Fin N →₀ R) (j : Fin N), wt r N 1 v j = zp r (wx N j) * v j := by
    intro v j
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
    | single i c =>
      rw [wt, linearCombination_single, e_fin, Finsupp.smul_apply, Finsupp.smul_apply, one_mul]
      by_cases h : i = j
      · subst h; simp [mul_comm]
      · simp [h]
  have h1 : ∀ k : Fin N, f (single k 1) = f (single k 1) k • single k 1 := by
    intro k
    ext j
    by_cases h : k = j
    · subst h; simp
    rw [Finsupp.smul_apply, Finsupp.single_apply, if_neg h, smul_zero]
    have h2 := congrArg (fun v : Fin N →₀ R => v j) (LinearMap.congr_fun hK.eq (single k 1))
    dsimp only at h2
    rw [Module.End.mul_apply, Module.End.mul_apply, hw, ← e_fin, wt_e, map_smul, Finsupp.smul_apply, one_mul, smul_eq_mul,
      e_fin, ← sub_eq_zero, ← sub_mul] at h2
    refine (mul_eq_zero.mp h2).resolve_left fun h3 => h (Fin.ext ?_)
    have := hz (sub_eq_zero.mp h3)
    simp only [wx] at this; omega
  have h2 : ∀ k (hk : k + 1 < N), f (single ⟨k + 1, hk⟩ 1) ⟨k + 1, hk⟩ =
      f (single ⟨k, by omega⟩ 1) ⟨k, by omega⟩ := by
    intro k hk
    have h3 := congrArg (fun v : Fin N →₀ R => v ⟨k + 1, hk⟩)
      (LinearMap.congr_fun hX.eq (single ⟨k, by omega⟩ 1))
    dsimp only at h3
    have h4 : raise r N (single (⟨k, by omega⟩ : Fin N) 1) = wn r N k • single ⟨k + 1, hk⟩ 1 := by
      have := raise_e r N k
      rwa [e, e, dif_pos (by omega : k < N), dif_pos hk] at this
    rw [Module.End.mul_apply, Module.End.mul_apply, h4, map_smul, h1 ⟨k, _⟩, map_smul, h4, Finsupp.smul_apply,
      Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, smul_eq_mul, smul_eq_mul, mul_one,
      mul_comm (f _ _), ← sub_eq_zero, ← mul_sub] at h3
    refine sub_eq_zero.mp ((mul_eq_zero.mp h3).resolve_left fun h5 => ?_)
    have := hz (sub_eq_zero.mp h5)
    omega
  have h3 : ∀ k (hk : k < N), f (single ⟨k, hk⟩ 1) ⟨k, hk⟩ = f (single ⟨0, by omega⟩ 1) ⟨0, by omega⟩ := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ k ih => intro hk; rw [h2 k hk, ih]
  refine op_ext fun k => ?_
  rw [h1 k, h3 k k.2, h3 k₀ k₀.2]; rfl

end Scalar

/-! ### The operator traces of an operator that commutes with the action -/

section Action

variable {R : Type*} [CommRing R] (r : Rˣ) (N : ℕ)

theorem wt_mul (a b : ℤ) : wt r N a * wt r N b = wt r N (a + b) := by
  refine op_ext fun k => ?_
  rw [Module.End.mul_apply, ← e_fin, wt_e, map_smul, wt_e, wt_e, smul_smul, ← zp_add]
  congr 2; ring

theorem wt_zero : wt r N 0 = 1 := by
  refine op_ext fun k => ?_
  rw [← e_fin, wt_e, zero_mul, zp_zero, one_smul]; rfl

/-- `K^z` as a unit. -/
noncomputable def wtU (z : ℤ) : (Op R (Fin N))ˣ :=
  ⟨wt r N z, wt r N (-z), by rw [wt_mul, add_neg_cancel, wt_zero], by rw [wt_mul, neg_add_cancel, wt_zero]⟩

theorem wt_comm (a b : ℤ) : Commute (wt r N a) (wt r N b) := by
  rw [Commute, SemiconjBy, wt_mul, wt_mul, add_comm]

theorem jonesMu_eq : jonesMu r N = wt r N 2 := by
  refine op_ext fun k => ?_
  rw [← e_fin, wt_e, e_fin, jonesMu, linearCombination_single, one_smul, smul_single, smul_eq_mul, mul_one]; rfl

/-- The relation between `X`, `K` and `μ_J` that `openTr_comm` needs. -/
theorem raise_mu : raise r N * ((wtU r N 1)⁻¹).1 * wt r N 2 * (wtU r N (-1)).1 =
    (wtU r N (-1)).1 * ((wtU r N 1)⁻¹).1 * wt r N 2 * raise r N := by
  change raise r N * wt r N (-1) * wt r N 2 * wt r N (-1) = wt r N (-1) * wt r N (-1) * wt r N 2 * raise r N
  rw [mul_assoc, mul_assoc, wt_mul, wt_mul, wt_mul, wt_mul]
  simp [wt_zero]

theorem tens_one {ι : Type*} (x : Op R ι) : tens x 1 = lst (n := 0) x := by
  rw [tens, tens, map_one, one_mul]

theorem skew_one {ι : Type*} (x g h : Op R ι) : skew x g h 1 = lst (n := 0) x := by
  rw [skew, skew, tens, map_zero, map_one, zero_mul, zero_add, one_mul]

theorem one_strand_scalar [NoZeroDivisors R] (hz : Function.Injective (zp r)) (k₀ : Fin N) {F : Op R (Strand (Fin N) 1)}
    (h3 : Commute F (lst (n := 0) (wt r N (-1)))) (h4 : Commute F (lst (n := 0) (raise r N))) : ∃ c : R, F = c • 1 := by
  obtain ⟨f, rfl⟩ : ∃ f, F = lst (n := 0) f := ⟨_, (lst_unl F).symm⟩
  have h7 : Commute f (wt r N (-1)) := lst_injective (by rw [map_mul, map_mul]; exact h3.eq)
  have h8 : Commute f (raise r N) := lst_injective (by rw [map_mul, map_mul]; exact h4.eq)
  have h9 : Commute f (wt r N 1) := by
    have h : Commute f ((wtU r N (-1))⁻¹).1 := Commute.units_inv_right h7
    rwa [show ((wtU r N (-1))⁻¹).1 = wt r N 1 from congrArg (wt r N) (neg_neg 1)] at h
  have h10 := scalar_of_comm r N hz h8 h9 k₀
  generalize f (single k₀ 1) k₀ = c at h10
  refine ⟨c, ?_⟩
  rw [h10, map_smul, map_one]

theorem openTr_action (n : ℕ) {f : Op R (Strand (Fin N) (n + 1))}
    (h1 : Commute f (tens (wt r N (-1)) (n + 1)))
    (h2 : Commute f (skew (raise r N) (wt r N 1) (wt r N (-1)) (n + 1))) :
    Commute (openTr (wt r N 2) n f) (lst (n := 0) (wt r N (-1))) ∧
      Commute (openTr (wt r N 2) n f) (lst (n := 0) (raise r N)) := by
  have h := openTr_comm (g := wtU r N 1) (h := wtU r N (-1)) (x := raise r N) (μ := wt r N 2)
    (wt_comm r N 1 2) (wt_comm r N (-1) 2) (raise_mu r N) n f h1 h2
  rw [tens_one, skew_one] at h
  exact h

/-- An operator on `V^{⊗ (n+1)}` that commutes with the action of `X` and `K` has a scalar open trace. -/
theorem openTr_scalar [NoZeroDivisors R] (hz : Function.Injective (zp r)) (k₀ : Fin N) (n : ℕ)
    {f : Op R (Strand (Fin N) (n + 1))} (h1 : Commute f (tens (wt r N (-1)) (n + 1)))
    (h2 : Commute f (skew (raise r N) (wt r N 1) (wt r N (-1)) (n + 1))) :
    ∃ c : R, openTr (wt r N 2) n f = c • 1 :=
  one_strand_scalar r N hz k₀ (openTr_action r N n h1 h2).1 (openTr_action r N n h1 h2).2

theorem jones_tens (B : (Op R (Fin N × Fin N))ˣ) (hB : B.1 = jonesOp r N) (n : ℕ) : ∀ i < n,
    Commute (tens (wt r N (-1)) (n + 1)) (gen B (n + 1) i).1 :=
  tens_comm_gen B _ (by rw [hB]; exact jonesOp_comm_wt r N (-1)) n

theorem jones_skew (B : (Op R (Fin N × Fin N))ˣ) (hB : B.1 = jonesOp r N) (n : ℕ) : ∀ i < n,
    Commute (skew (raise r N) (wt r N 1) (wt r N (-1)) (n + 1)) (gen B (n + 1) i).1 :=
  skew_comm_gen B _ _ _ (by rw [hB]; exact jonesOp_comm_wt r N 1) (by rw [hB]; exact jonesOp_comm_wt r N (-1))
    (by rw [hB]; exact jonesOp_comm r N) n

variable [NoZeroDivisors R]

/-- `Sp₂(f (1 ⊗ μ_J))` is a scalar for `f = R_J` and `f = R_J⁻¹`. -/
theorem jones_pTr_scalar (hz : Function.Injective (zp r)) (k₀ : Fin N) {f : Op R (Fin N × Fin N)}
    (h1 : Commute f (ampL (wt r N (-1)) * ampR (wt r N (-1)))) (h2 : Commute f (dlt r N)) :
    pTr (f * ampR (jonesMu r N)) = pTr (f * ampR (jonesMu r N)) (single k₀ 1) k₀ • 1 := by
  have h3 : Commute (lst2 (n := 0) f) (tens (wt r N (-1)) 2) := by
    have h : tens (wt r N (-1)) 2 = lst2 (n := 0) (ampL (wt r N (-1)) * ampR (wt r N (-1))) := by
      refine (tens_two _ 0).trans ?_
      rw [tens, map_one, map_one, one_mul]
    rw [h]; exact h1.map lst2
  have h4 : Commute (lst2 (n := 0) f) (skew (raise r N) (wt r N 1) (wt r N (-1)) 2) := by
    have h : skew (raise r N) (wt r N 1) (wt r N (-1)) 2 = lst2 (n := 0) (dlt r N) := by
      refine (skew_two _ _ _ 0).trans ?_
      rw [skew, tens, map_zero, map_zero, zero_mul, map_one, map_one, one_mul]
      exact zero_add _
    rw [h]; exact h2.map lst2
  obtain ⟨c, hc⟩ := openTr_scalar r N hz k₀ 1 h3 h4
  have h5 : openTr (wt r N 2) 1 (lst2 (n := 0) f) = lst (pTr (f * ampR (jonesMu r N))) := by
    rw [openTr_succ, jonesMu_eq, ← sp_lst2, map_mul lst2, lst2_ampR]; rfl
  have h6 : pTr (f * ampR (jonesMu r N)) = c • 1 := lst_injective (by rw [← h5, hc, map_smul, map_one])
  rw [h6]
  simp

variable [NeZero N]

theorem jones_pos (hz : Function.Injective (zp r)) : pTr (jonesOp r N * ampR (jonesMu r N)) = zp r (N ^ 2 - 1) • 1 := by
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  let k : Fin N := ⟨N - 1, by omega⟩
  rw [jones_pTr_scalar r N hz k (jonesOp_comm_wt r N (-1)).symm (jonesOp_comm r N).symm]
  congr 1
  rw [pTr_single, sum_eq_single k]
  · have h0 : single (k, k) (1 : R) = tp (e R N (N - 1)) (e R N (N - 1)) := by
      rw [show N - 1 = (k : ℕ) from rfl, e_fin, tp_single, mul_one]
    rw [h0, Module.End.mul_apply, ampR_tp, jonesMu_eq, wt_e, map_smul, map_smul,
      jonesOp_tp r N (by omega) (Nat.lt_succ_self (N - 1)), sum_eq_single 0]
    · rw [Nat.sub_zero, Nat.add_zero, ← h0, Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_eq_same, jc,
        sBinom_zero, wp, range_zero, prod_empty, smul_eq_mul, smul_eq_mul, mul_one, mul_one, mul_one, ← zp_add]
      congr 1
      simp only [wx]; rw [show ((N - 1 : ℕ) : ℤ) = N - 1 by omega]; push_cast; ring
    · intro n _ hn
      rw [e_ge N (by omega : N ≤ N - 1 + n), map_zero, smul_zero]
    · simp
  · intro x _ hx
    have h0 : single (k, x) (1 : R) = tp (e R N (N - 1)) (e R N x) := by
      rw [show N - 1 = (k : ℕ) from rfl, e_fin, e_fin, tp_single, mul_one]
    rw [h0, Module.End.mul_apply, ampR_tp, jonesMu_eq, wt_e, map_smul, map_smul,
      jonesOp_tp r N x.2 (Nat.lt_succ_self x), sum_eq_single 0]
    · rw [Nat.sub_zero, Nat.add_zero, show N - 1 = (k : ℕ) from rfl, e_fin, e_fin, tp_single, mul_one,
        Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_apply, if_neg (fun h => hx (Prod.mk.inj h).1), smul_zero,
        smul_zero]
    · intro n _ hn
      rw [e_ge N (by omega : N ≤ N - 1 + n), map_zero, smul_zero]
    · simp
  · simp

theorem jones_neg (hz : Function.Injective (zp r)) (h : Commute (jonesInv r N) (ampL (wt r N (-1)) * ampR (wt r N (-1))))
    (h' : Commute (jonesInv r N) (dlt r N)) :
    pTr (jonesInv r N * ampR (jonesMu r N)) = zp r (-(N ^ 2 - 1)) • 1 := by
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  let k : Fin N := ⟨0, hN⟩
  rw [jones_pTr_scalar r N hz k h h']
  congr 1
  have h1 : ∀ x : Fin N, (jonesInv r N * ampR (jonesMu r N) : Op R (Fin N × Fin N)) (single (k, x) 1) =
      (zp r (2 * wx N x) * zp r (-(wx N 0 * wx N x))) • single (x, k) (1 : R) := by
    intro x
    have h0 : single (k, x) (1 : R) = tp (e R N 0) (e R N x) := by
      rw [show 0 = (k : ℕ) from rfl, e_fin, e_fin, tp_single, mul_one]
    rw [h0, Module.End.mul_apply, ampR_tp, jonesMu_eq, wt_e, map_smul, map_smul, jonesInv_tp r N hN x.2, zero_add,
      sum_range_one, Nat.add_zero, Nat.sub_zero, show 0 = (k : ℕ) from rfl, e_fin, e_fin, tp_single, mul_one, smul_smul]
    congr 2
    rw [jcInv, sBinom_zero, wp, range_zero, prod_empty]
    simp [k]
  rw [pTr_single, sum_eq_single k]
  · rw [h1, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one, ← zp_add]
    congr 1
    simp only [wx, k]; push_cast; ring
  · intro x _ hx
    rw [h1, Finsupp.smul_apply, Finsupp.single_apply, if_neg (fun h => hx (Prod.mk.inj h).1), smul_zero]
  · simp

end Action

end MathlibExt.KashaevJones
