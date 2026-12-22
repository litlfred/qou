/-
Copyright (c) 2026. Released under Apache 2.0 license as described in the file LICENSE.
-/
import CompactQuantumMetrics.OqSL3Hopf
import CompactQuantumMetrics.OqSU3FundamentalWeights

/-!
# The Haar weights of the fundamental representation of `O_q(SL₃)`

Over any commutative ring `R` and any unit `q`.

* `coeff r s`: a linear functional with `coeff r s (u i j) = 1` if `(i, j) = (r, s)` and `0`
  otherwise. So the nine generators are linearly independent. For neighbouring `r, s` it is a
  matrix entry of an explicit two-dimensional representation; the others are convolutions, since
  `coeff r k * coeff k s = coeff r s`.
* `IsHaar h`: the linear functional `h` is left and right invariant and `h 1 = 1`.
* `haar_pairing`: for such an `h`, `h (u_ij S(u_kl)) = 0` unless `i = l` and `j = k`, the value at
  `i = l`, `j = k` depends on `j` only, and the values satisfy `w_b = q^(2(b-j)) w_j`.
* `fundamentalWeights`: every invariant functional gives an instance of `SU3FundamentalWeights`.
  The ratio `q²`, which that class takes as a hypothesis, is here a theorem. The existence of an
  invariant functional is not proved in this file.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqSL3

open OqMat MulOpposite

variable {R : Type*} [CommRing R] {q : Rˣ}

/-! ### Functionals dual to the generators -/

/-- `(x, y) ↦ (c x, y)`. -/
def scaleFst (c : R) : Module.End R (R × R) :=
  LinearMap.prodMap (c • LinearMap.id) LinearMap.id

/-- `(x, y) ↦ (y, 0)`. -/
def shift (R : Type*) [CommRing R] : Module.End R (R × R) :=
  (LinearMap.inl R R R) ∘ₗ (LinearMap.snd R R R)

/-- The two-dimensional representation attached to the neighbouring rows `p, p + 1`, with the
nilpotent in position `(r, s)`. -/
def rep (q : Rˣ) (p : Fin 2) (r s i j : Fin 3) : Module.End R (R × R) :=
  if i = j then
    if i = p.castSucc then scaleFst (q : R)
    else if i = p.succ then scaleFst ((q⁻¹ : Rˣ) : R) else 1
  else if i = r ∧ j = s then shift R else 0

/-- `(r, s)` is one of the two off-diagonal positions of the block `p`. -/
def InBlock (p : Fin 2) (r s : Fin 3) : Prop :=
  (r = p.castSucc ∧ s = p.succ) ∨ (r = p.succ ∧ s = p.castSucc)

theorem rep_eq_zero {p : Fin 2} {r s i j : Fin 3} (h : ¬ i = j) (h' : ¬ (i = r ∧ j = s)) :
    rep q p r s i j = 0 := by rw [rep, if_neg h, if_neg h']

/-- Check one instance of an FRT relation for `rep`: most products vanish; the rest are checked
on the two coordinates. -/
macro "rep_tac" hq:ident : tactic => `(tactic| first
  | (simp (disch := decide) only [rep_eq_zero, zero_mul, mul_zero, smul_zero, add_zero]; done)
  | (ext <;> simp [rep, scaleFst, shift, $hq:ident, mul_comm]))

set_option maxHeartbeats 800000 in
-- the FRT relations are checked entry by entry, for four representations
theorem rep_isFRT {p : Fin 2} {r s : Fin 3} (h : InBlock p r s) :
    IsFRT (R := R) (q := q) (rep q p r s) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · intro i j l hjl
    fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> fin_cases j <;> fin_cases l <;>
      first | exact absurd hjl (by decide) | (fin_cases i <;> rep_tac hq)
  · intro i k j hik
    fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> fin_cases i <;> fin_cases k <;>
      first | exact absurd hik (by decide) | (fin_cases j <;> rep_tac hq)
  · intro i k j l hik hjl
    fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> fin_cases i <;> fin_cases k <;>
      first
      | exact absurd hik (by decide)
      | (fin_cases j <;> fin_cases l <;> first | exact absurd hjl (by decide) | rep_tac hq)
  · intro i k j l hik hjl
    fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> fin_cases i <;> fin_cases k <;>
      first
      | exact absurd hik (by decide)
      | (fin_cases j <;> fin_cases l <;> first | exact absurd hjl (by decide) | rep_tac hq)

theorem rep_det {p : Fin 2} {r s : Fin 3} (h : InBlock p r s) :
    OqMat.lift (rep q p r s) (rep_isFRT h) (qdet3 q) = 1 := by
  fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> ext <;>
    simp [qdet3, lift_x, rep, scaleFst, shift]

/-- A matrix entry of `rep`, as a functional on `O_q(SL₃)`. -/
noncomputable def step {p : Fin 2} {r s : Fin 3} (h : InBlock p r s) : OqSL3 R q →ₗ[R] R :=
  LinearMap.fst R R R ∘ₗ LinearMap.applyₗ (R := R) ((0, 1) : R × R) ∘ₗ
    (lift (rep q p r s) (rep_isFRT h) (rep_det h)).toLinearMap

theorem step_u {p : Fin 2} {r s : Fin 3} (h : InBlock p r s) (i j : Fin 3) :
    step h (u (R := R) (q := q) i j) = if i = r ∧ j = s then 1 else 0 := by
  have e : step h (u (R := R) (q := q) i j) = (rep q p r s i j (0, 1)).1 := by
    change (lift (rep q p r s) (rep_isFRT h) (rep_det h) (u i j) (0, 1)).1 = _
    rw [lift_u]
  rw [e]
  fin_cases p <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> fin_cases i <;> fin_cases j <;>
    simp [rep, scaleFst, shift]

/-- A functional is dual to the generator `(r, s)`. -/
def IsDual (f : OqSL3 R q →ₗ[R] R) (r s : Fin 3) : Prop :=
  ∀ i j, f (u i j) = if i = r ∧ j = s then 1 else 0

theorem IsDual.conv {f g : OqSL3 R q →ₗ[R] R} {r k s : Fin 3} (hf : IsDual f r k)
    (hg : IsDual g k s) :
    IsDual (LinearMap.mul' R R ∘ₗ TensorProduct.map f g ∘ₗ comul.toLinearMap) r s := by
  intro i j
  change LinearMap.mul' R R (TensorProduct.map f g (comul (u i j))) = _
  simp only [comul_u, map_sum, TensorProduct.map_tmul, LinearMap.mul'_apply, hf i, hg _ j]
  by_cases h1 : i = r <;> by_cases h2 : j = s <;> simp [h1, h2]

theorem exists_isDual (r s : Fin 3) : ∃ f : OqSL3 R q →ₗ[R] R, IsDual f r s := by
  have h01 : ∃ f : OqSL3 R q →ₗ[R] R, IsDual f 0 1 := ⟨step (p := 0) (.inl ⟨rfl, rfl⟩), step_u _⟩
  have h10 : ∃ f : OqSL3 R q →ₗ[R] R, IsDual f 1 0 := ⟨step (p := 0) (.inr ⟨rfl, rfl⟩), step_u _⟩
  have h12 : ∃ f : OqSL3 R q →ₗ[R] R, IsDual f 1 2 := ⟨step (p := 1) (.inl ⟨rfl, rfl⟩), step_u _⟩
  have h21 : ∃ f : OqSL3 R q →ₗ[R] R, IsDual f 2 1 := ⟨step (p := 1) (.inr ⟨rfl, rfl⟩), step_u _⟩
  have c : ∀ {r k s : Fin 3}, (∃ f : OqSL3 R q →ₗ[R] R, IsDual f r k) →
      (∃ f : OqSL3 R q →ₗ[R] R, IsDual f k s) → ∃ f : OqSL3 R q →ₗ[R] R, IsDual f r s :=
    fun ⟨_, hf⟩ ⟨_, hg⟩ => ⟨_, hf.conv hg⟩
  fin_cases r <;> fin_cases s
  exacts [c h01 h10, h01, c h01 h12, h10, c h10 h01, h12, c h21 h10, h21, c h21 h12]

/-- The functional dual to the generator `u r s`. -/
noncomputable def coeff (r s : Fin 3) : OqSL3 R q →ₗ[R] R := (exists_isDual r s).choose

theorem coeff_u (r s i j : Fin 3) :
    coeff r s (u (R := R) (q := q) i j) = if i = r ∧ j = s then 1 else 0 :=
  (exists_isDual r s).choose_spec i j

/-! ### The coproduct of the inverse matrix -/

theorem left_inv_eq_right_inv {B : Type*} [Semiring B] {L M N : Fin 3 → Fin 3 → B}
    (hL : ∀ a b, ∑ l, L a l * M l b = if a = b then 1 else 0)
    (hN : ∀ a b, ∑ l, M a l * N l b = if a = b then 1 else 0) (i j : Fin 3) : L i j = N i j := by
  calc L i j = ∑ k, L i k * (if k = j then 1 else 0) := by simp
    _ = ∑ k, L i k * ∑ l, M k l * N l j := by simp only [hN]
    _ = ∑ l, (∑ k, L i k * M k l) * N l j := by
        simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
        exact Finset.sum_comm
    _ = N i j := by simp [hL]

theorem comul_v (k l : Fin 3) :
    comul (R := R) (q := q) (v k l) = ∑ m, v m l ⊗ₜ[R] v k m := by
  refine left_inv_eq_right_inv (L := fun k l => comul (R := R) (q := q) (v k l))
    (M := fun k l => comul (R := R) (q := q) (u k l)) (N := fun k l => ∑ m, v m l ⊗ₜ[R] v k m)
    (fun a b => ?_) (fun a b => ?_) k l
  · have h := congrArg (comul (R := R) (q := q)) (v_mul_u a b)
    simp only [map_sum, map_mul] at h
    refine h.trans ?_
    split_ifs <;> simp
  · simp only [comul_u, Finset.sum_mul, Finset.mul_sum, Algebra.TensorProduct.tmul_mul_tmul]
    calc ∑ l, ∑ m, ∑ n, (u (R := R) (q := q) a n * v m b) ⊗ₜ[R] (u (R := R) (q := q) n l * v l m)
        = ∑ m, ∑ n, (u (R := R) (q := q) a n * v m b) ⊗ₜ[R] ∑ l, u (R := R) (q := q) n l * v l m := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun m _ => ?_
          rw [Finset.sum_comm]
          simp only [tmul_sum]
      _ = (∑ m, u (R := R) (q := q) a m * v m b) ⊗ₜ[R] (1 : OqSL3 R q) := by
          rw [sum_tmul]
          refine Finset.sum_congr rfl fun m _ => ?_
          simp only [u_mul_v]
          rw [Finset.sum_eq_single m (fun n _ hn => by rw [if_neg hn]; exact tmul_zero _ _)
            (fun hm => absurd (Finset.mem_univ m) hm), if_pos rfl]
      _ = if a = b then 1 else 0 := by
          rw [u_mul_v]
          split_ifs
          · rfl
          · exact zero_tmul _ _

/-! ### Invariant functionals -/

/-- `h` is a normalised, left and right invariant linear functional. -/
structure IsHaar (h : OqSL3 R q →ₗ[R] R) : Prop where
  one : h 1 = 1
  left : ∀ a, TensorProduct.rid R _ (LinearMap.lTensor _ h (comul a)) = h a • (1 : OqSL3 R q)
  right : ∀ a, TensorProduct.lid R _ (LinearMap.rTensor _ h (comul a)) = h a • (1 : OqSL3 R q)

variable {h : OqSL3 R q →ₗ[R] R}

theorem comul_u_mul_v (i j k l : Fin 3) :
    comul (R := R) (q := q) (u i j * v k l) =
      ∑ a, ∑ m, (u i a * v m l) ⊗ₜ[R] (u a j * v k m) := by
  simp only [map_mul, comul_u, comul_v, Finset.sum_mul, Finset.mul_sum,
    Algebra.TensorProduct.tmul_mul_tmul]
  exact Finset.sum_comm

theorem IsHaar.left_u_mul_v (H : IsHaar h) (i j k l : Fin 3) :
    ∑ a, ∑ m, h (u a j * v k m) • (u i a * v m l) = h (u i j * v k l) • (1 : OqSL3 R q) := by
  rw [← H.left, comul_u_mul_v]
  simp only [map_sum, LinearMap.lTensor_tmul, TensorProduct.rid_tmul]

theorem IsHaar.right_u_mul_v (H : IsHaar h) (i j k l : Fin 3) :
    ∑ a, ∑ m, h (u i a * v m l) • (u a j * v k m) = h (u i j * v k l) • (1 : OqSL3 R q) := by
  rw [← H.right, comul_u_mul_v]
  simp only [map_sum, LinearMap.rTensor_tmul, TensorProduct.lid_tmul]

/-- Left invariance: the pairing vanishes unless `i = l`, and then does not depend on `i`. -/
theorem IsHaar.pair_left (H : IsHaar h) (i s j k b : Fin 3) :
    h (u s j * v k b) = if s = b then h (u i j * v k i) else 0 := by
  have e : ∑ a, h (u a j * v k b) • u (R := R) (q := q) i a =
      ∑ l, h (u i j * v k l) • u l b := by
    calc ∑ a, h (u a j * v k b) • u (R := R) (q := q) i a
        = ∑ a, ∑ m, h (u a j * v k m) • (u i a * ∑ l, v m l * u l b) := by
          simp [v_mul_u, mul_ite, smul_ite]
      _ = ∑ l, (∑ a, ∑ m, h (u a j * v k m) • (u i a * v m l)) * u l b := by
          simp only [Finset.mul_sum, Finset.smul_sum, Finset.sum_mul, smul_mul_assoc, mul_assoc]
          rw [Finset.sum_comm' (t' := Finset.univ) (s' := fun _ => Finset.univ) (by simp)]
          rw [Finset.sum_comm]
          conv_rhs => rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun a _ => ?_
          first | rfl | exact Finset.sum_comm
      _ = _ := by simp only [H.left_u_mul_v, smul_mul_assoc, one_mul]
  have e' := congrArg (coeff i s) e
  simpa [coeff_u, ite_and, eq_comm] using e'

/-- Right invariance: the weights are proportional to `q^(2b)`. -/
theorem IsHaar.pair_right (H : IsHaar h) (i r b j : Fin 3) :
    h (u i r * v b i) =
      if r = b then ((q ^ (2 * ((b : ℤ) - (j : ℤ))) : Rˣ) : R) * h (u i j * v j i) else 0 := by
  have hT : ∀ b k : Fin 3, (antipodeOp (v (R := R) (q := q) b k)).unop =
      ((q ^ (2 * ((b : ℤ) - (k : ℤ))) : Rˣ) : R) • u b k := fun b k => by
    rw [← antipode_antipode_u, antipode_u]; rfl
  have e : ∑ a, h (u i a * v b i) • u (R := R) (q := q) a j =
      ∑ k, h (u i j * v k i) • ((q ^ (2 * ((b : ℤ) - (k : ℤ))) : Rˣ) : R) • u b k := by
    calc ∑ a, h (u i a * v b i) • u (R := R) (q := q) a j
        = ∑ a, ∑ m, h (u i a * v m i) • (u a j * ∑ k, v k m * (antipodeOp (v b k)).unop) := by
          simp [sum_v_mul_antipode_v, mul_ite, smul_ite]
      _ = ∑ k, (∑ a, ∑ m, h (u i a * v m i) • (u a j * v k m)) * (antipodeOp (v b k)).unop := by
          simp only [Finset.mul_sum, Finset.smul_sum, Finset.sum_mul, smul_mul_assoc, mul_assoc]
          conv_rhs => rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun a _ => ?_
          exact Finset.sum_comm
      _ = _ := by simp only [H.right_u_mul_v, smul_mul_assoc, one_mul, hT]
  have e' := congrArg (coeff r j) e
  simpa [coeff_u, ite_and, eq_comm, mul_comm] using e'

/-- The pairing of the generators with the inverse matrix, for an invariant functional. -/
theorem haar_pairing (H : IsHaar h) (i j k l : Fin 3) :
    h (u i j * v k l) = if i = l ∧ j = k then h (u 0 j * v j 0) else 0 := by
  rw [H.pair_left 0 i j k l, H.pair_right 0 j k j]
  by_cases h1 : i = l <;> by_cases h2 : j = k <;> simp [h1, h2]

/-- Every invariant functional satisfies the hypotheses of `SU3FundamentalWeights`. -/
noncomputable def fundamentalWeights (H : IsHaar h) :
    OqSU3.SU3FundamentalWeights R q (OqSL3 R q) h u (HopfAlgebra.antipode R) where
  w j := h (u 0 j * v j 0)
  w_sum := by
    have e := congrArg h (u_mul_v (R := R) (q := q) 0 0)
    rw [map_sum, Fin.sum_univ_three, if_pos rfl, H.one] at e
    exact e
  ratio01 := by
    refine (H.pair_right 0 1 1 0).trans ?_
    rw [if_pos rfl, ← Units.val_pow_eq_pow_val, ← zpow_natCast]
    rfl
  ratio12 := by
    refine (H.pair_right 0 2 2 1).trans ?_
    rw [if_pos rfl, ← Units.val_pow_eq_pow_val, ← zpow_natCast]
    rfl
  state_pair i j k l := by rw [antipode_u, haar_pairing H]

end QOU.AlgebraicSubstrate.OqSL3
#print axioms QOU.AlgebraicSubstrate.OqSL3.fundamentalWeights
