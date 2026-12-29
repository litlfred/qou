import QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA
import QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity
import QOU.BraidsAndKnots.HAdicDrinfeld.ExpTrunc

/-!
# The Drinfeld–Kohno comparison on three strands, proved

Bean `qou-tnz5` (step C). `FormalBridgeA.DrinfeldKohnoCited N` asks: for every rational
associator `Φ` modulo degree `N` (`IsAssociatorMod N Φ`), every commutative `ℚ`-algebra `K` and
every `c ∈ K` with `c ^ N = 0`, there is an invertible weight-preserving `F` with
`F · dσ_j = Ř_j(q) · F` (`DrinfeldJimboConj N Φ`). This file proves it, with no appeal to
Drinfeld 1991. The argument is rigidity of the Hecke algebra `H₃(q)`:

1. Jimbo's `Ř₁, Ř₂` satisfy the Hecke quadratic `g² = (q − q⁻¹) g + 1` and the braid relation
   (`RMatrixSl2`). So do Drinfeld's `dσ₁, dσ₂`: the quadratic from the spectral split of a flip,
   the braid relation from the two hexagons and the inversion law of `Φ`
   (`dSigma_braid`), with `q = E_N(c/2)` and `q q⁻¹ = 1` modulo `c^N` (`qh_mul_qhInv`).
2. `H₃` is a symmetric algebra, so its Casimir element gives an intertwiner
   `F = Σ_{w ∈ S₃} Ř(T_w) dσ(T_{w⁻¹})` (`HeckeRigidity.heckeCasimir`).
3. Modulo `c` all four generators are the flips, so `F ≡ 6` and `F` is invertible
   (`isUnit_heckeCasimir`). All four preserve the weight, so `F` does.

The weight condition, which `FormalBridgeA` records as an addition of its own, is therefore a
consequence. `Sl2HeckeAndMassTrace` reaches a related statement on `m` strands over
`ℚ[X]/(X^N)` by an inductive Hochschild averaging; the Casimir of `H₃` gives the intertwiner here
in closed form.

Sorry-free. No analysis, no numerical value.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA

open QOU.IwahoriHecke.RMatrix
open QOU.BraidsAndKnots.RationalAssociator (eval eval_X eval_Y DK3)
open QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity

set_option linter.unusedSectionVars false

variable {K : Type} [CommRing K] [Algebra ℚ K]

/-! ### The truncated half-exponential -/

theorem expHalfT_eq_expTrunc {R : Type*} [CommRing R] [Algebra ℚ R] (N : ℕ) (x : R) :
    expHalfT N x = expTrunc N ((1 / 2 : ℚ) • x) := by
  unfold expHalfT
  rw [expTrunc_eq_sum_smul]
  simp only [Ring.inverse_eq_inv']
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [smul_pow, smul_smul]
  congr 1
  push_cast
  rw [one_div, inv_pow, mul_inv, mul_comm]

/-- `q q⁻¹ = 1` modulo `c^N`. -/
theorem qh_mul_qhInv {N : ℕ} {c : K} (hc : c ^ N = 0) : qh N c * qhInv N c = 1 := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [pow_zero] at hc
    haveI : Subsingleton K := subsingleton_of_zero_eq_one hc.symm
    exact Subsingleton.elim _ _
  rw [qh, qhInv, expHalfT_eq_expTrunc, expHalfT_eq_expTrunc, smul_neg,
    ← neg_smul, expTrunc_mul_of_pow_eq_zero hc, add_neg_cancel, zero_smul,
    expTrunc_zero_arg hN]

/-! ### Polynomials in an element: commutation and transport -/

section Transport

variable {R : Type*} [Ring R] [Algebra ℚ R]

theorem commute_expHalfT {a X : R} (h : Commute a X) (N : ℕ) : Commute a (expHalfT N X) :=
  Commute.sum_right _ _ _ fun i _ => (h.pow_right i).smul_right _

theorem semiconj_expHalfT {g X X' : R} (h : g * X = X' * g) (N : ℕ) :
    g * expHalfT N X = expHalfT N X' * g := by
  unfold expHalfT
  rw [Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, (SemiconjBy.pow_right h i).eq]

theorem semiconj_eval {g X Y X' Y' : R} (h1 : g * X = X' * g) (h2 : g * Y = Y' * g)
    (p : FreeAlgebra ℚ (Fin 2)) : g * eval X Y p = eval X' Y' p * g := by
  induction p using FreeAlgebra.induction
  next r =>
    rw [AlgHom.commutes, AlgHom.commutes]
    exact (Algebra.commutes r g).symm
  next i =>
    fin_cases i
    · simpa [eval] using h1
    · simpa [eval] using h2
  next a b ha hb =>
    rw [map_mul, map_mul, ← mul_assoc, ha, mul_assoc, hb, ← mul_assoc]
  next a b ha hb =>
    rw [map_add, map_add, mul_add, add_mul, ha, hb]

/-- Move `g` leftwards through `X'` inside a right-nested product. -/
theorem semiconj_assoc {g X X' : R} (h : g * X = X' * g) (Z : R) :
    X' * (g * Z) = g * (X * Z) := by
  rw [← mul_assoc, ← h, mul_assoc]

end Transport

/-! ### The flips -/

set_option maxHeartbeats 4000000 in
theorem p12_p23_braid : (p12 : Matrix T T K) * p23 * p12 = p23 * p12 * p23 := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [p12, p23, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Prod.ext_iff]

/-- The flip of the outer two factors. -/
def p13 : Matrix T T K := p12 * p23 * p12

theorem ws' : (p13 : Matrix T T K) * p12 = p12 * p23 := by
  rw [p13, mul_assoc, p12_mul_self, mul_one]

theorem wu' : (p13 : Matrix T T K) * p23 = p23 * p12 := by
  rw [p13, p12_p23_braid, mul_assoc, p23_mul_self, mul_one]

theorem s_sus : (p12 : Matrix T T K) * p13 = p23 * p12 := by
  rw [p13, ← mul_assoc, ← mul_assoc, p12_mul_self, one_mul]

theorem u_sus : (p23 : Matrix T T K) * p13 = p12 * p23 := by
  rw [p13, p12_p23_braid, ← mul_assoc, ← mul_assoc, p23_mul_self, one_mul]

theorem s_u : (p12 : Matrix T T K) * p23 = p13 * p12 := ws'.symm

theorem u_s : (p23 : Matrix T T K) * p12 = p13 * p23 := wu'.symm

theorem w_s : (p13 : Matrix T T K) * p12 = p23 * p13 := by rw [ws', u_sus]

theorem w_u : (p13 : Matrix T T K) * p23 = p12 * p13 := by rw [wu', s_sus]

theorem p13_mul_self : (p13 : Matrix T T K) * p13 = 1 := by
  rw [show (p13 : Matrix T T K) * p13 = p12 * p23 * (p12 * p12) * p23 * p12 by
      simp only [p13, mul_assoc],
    p12_mul_self, mul_one, mul_assoc (p12 : Matrix T T K) p23 p23, p23_mul_self, mul_one,
    p12_mul_self]

theorem smul_semiconj {g X X' : Matrix T T K} (h : g * X = X' * g) (c : K) :
    g * (c • X) = (c • X') * g := by
  rw [mul_smul_comm, smul_mul_assoc, h]

/-- The leg copies `(t₁₂, t₁₃, t₂₃) = (c P₁₂, c P₁₃, c P₂₃)` form a Drinfeld–Kohno family. -/
theorem dk3_flips (c : K) : DK3 (c • (p12 : Matrix T T K)) (c • p13) (c • p23) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← smul_add]
    refine (Commute.smul_left ?_ c).smul_right c
    show p12 * (p13 + p23) = (p13 + p23) * p12
    rw [mul_add, add_mul, s_sus, s_u, add_comm]
  · rw [← smul_add]
    refine (Commute.smul_left ?_ c).smul_right c
    show p13 * (p12 + p23) = (p12 + p23) * p13
    rw [mul_add, add_mul, ws', wu', s_sus, u_sus, add_comm]
  · rw [← smul_add]
    refine (Commute.smul_left ?_ c).smul_right c
    show p23 * (p12 + p13) = (p12 + p13) * p23
    rw [mul_add, add_mul, u_sus, wu', add_comm]

/-! ### Words in `c`-multiples vanish -/

theorem list_prod_cmul {R : Type*} [Ring R] [Algebra K R] (c : K) (S : Set R)
    (hS : ∀ x ∈ S, ∃ m : R, x = c • m) :
    ∀ l : List R, (∀ x ∈ l, x ∈ S) → ∃ P : R, l.prod = c ^ l.length • P
  | [], _ => ⟨1, by simp⟩
  | x :: l, h => by
    obtain ⟨m, rfl⟩ := hS x (h x List.mem_cons_self)
    obtain ⟨P, hP⟩ := list_prod_cmul c S hS l (fun y hy => h y (List.mem_cons_of_mem _ hy))
    refine ⟨m * P, ?_⟩
    rw [List.prod_cons, hP, smul_mul_smul_comm, List.length_cons, pow_succ']

theorem truncWords_cmul {R : Type*} [Ring R] [Algebra K R] {N : ℕ} {c : K} (hc : c ^ N = 0)
    (S : Set R) (hS : ∀ x ∈ S, ∃ m : R, x = c • m) : TruncWords N S := by
  intro l hl hmem
  obtain ⟨P, hP⟩ := list_prod_cmul c S hS l hmem
  rw [hP, hl, hc, zero_smul]

theorem truncWords_pair {N : ℕ} {c : K} (hc : c ^ N = 0) (X Y : Matrix T T K) :
    TruncWords N ({c • X, c • Y} : Set (Matrix T T K)) :=
  truncWords_cmul hc _ fun x hx => by
    rcases hx with rfl | rfl
    · exact ⟨X, rfl⟩
    · exact ⟨Y, rfl⟩

theorem truncWords_triple {N : ℕ} {c : K} (hc : c ^ N = 0) (X Y Z : Matrix T T K) :
    TruncWords N ({c • X, c • Y, c • Z} : Set (Matrix T T K)) :=
  truncWords_cmul hc _ fun x hx => by
    rcases hx with rfl | rfl | rfl
    · exact ⟨X, rfl⟩
    · exact ⟨Y, rfl⟩
    · exact ⟨Z, rfl⟩

/-- Inversion of `Φ` at two `c`-multiples. -/
theorem phi_inv {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (hΦ : IsAssociatorMod N Φ) {c : K}
    (hc : c ^ N = 0) (X Y : Matrix T T K) :
    eval (c • X) (c • Y) Φ * eval (c • Y) (c • X) Φ = 1 :=
  hΦ.inversion _ _ _ (truncWords_pair hc X Y)

/-! ### The spectral split of a flip -/

section Spectral

variable (P : Matrix T T K)

/-- The projection onto the `+1` eigenspace of an involution `P`. -/
def projP : Matrix T T K := (1 / 2 : ℚ) • (1 + P)

/-- The projection onto the `−1` eigenspace of an involution `P`. -/
def projM : Matrix T T K := (1 / 2 : ℚ) • (1 - P)

variable {P}

theorem projP_add_projM : projP P + projM P = 1 := by
  rw [projP, projM, ← smul_add, add_add_sub_cancel, ← two_smul ℚ, smul_smul]
  norm_num

theorem projP_mul (hP : P * P = 1) : projP P * P = projP P := by
  rw [projP, smul_mul_assoc, add_mul, one_mul, hP, add_comm]

theorem projM_mul (hP : P * P = 1) : projM P * P = -projM P := by
  rw [projM, smul_mul_assoc, sub_mul, one_mul, hP, ← smul_neg, neg_sub]

theorem mul_projP (hP : P * P = 1) : P * projP P = projP P := by
  rw [projP, mul_smul_comm, mul_add, mul_one, hP, add_comm]

theorem mul_projM (hP : P * P = 1) : P * projM P = -projM P := by
  rw [projM, mul_smul_comm, mul_sub, mul_one, hP, ← smul_neg, neg_sub]

theorem projP_mul_projP (hP : P * P = 1) : projP P * projP P = projP P := by
  nth_rewrite 1 [projP]
  rw [smul_mul_assoc, add_mul, one_mul, mul_projP hP, ← two_smul ℚ, smul_smul]
  norm_num

theorem projM_mul_projM (hP : P * P = 1) : projM P * projM P = projM P := by
  nth_rewrite 1 [projM]
  rw [smul_mul_assoc, sub_mul, one_mul, mul_projM hP, sub_neg_eq_add, ← two_smul ℚ, smul_smul]
  norm_num

theorem projP_mul_projM (hP : P * P = 1) : projP P * projM P = 0 := by
  rw [projP, smul_mul_assoc, add_mul, one_mul, mul_projM hP, add_neg_cancel, smul_zero]

theorem projM_mul_projP (hP : P * P = 1) : projM P * projP P = 0 := by
  rw [projM, smul_mul_assoc, sub_mul, one_mul, mul_projP hP, sub_self, smul_zero]

theorem smul_flip_pow (hP : P * P = 1) (c : K) (i : ℕ) :
    (c • P) ^ i = c ^ i • projP P + (-c) ^ i • projM P := by
  induction i with
  | zero => simp [projP_add_projM]
  | succ i ih =>
    rw [pow_succ, ih, add_mul, smul_mul_smul_comm, smul_mul_smul_comm, projP_mul hP,
      projM_mul hP, pow_succ, pow_succ]
    module

theorem expHalfT_smul_flip (hP : P * P = 1) (N : ℕ) (c : K) :
    expHalfT N (c • P) = qh N c • projP P + qhInv N c • projM P := by
  simp only [expHalfT, qh, qhInv, smul_flip_pow hP, smul_add, Finset.sum_add_distrib,
    Finset.sum_smul, smul_assoc]

/-- **The Hecke quadratic for `P · E_N(c P)`.** -/
theorem flip_hecke (hP : P * P = 1) {N : ℕ} {c : K} (hc : c ^ N = 0) :
    (P * expHalfT N (c • P)) * (P * expHalfT N (c • P)) =
      (qh N c - qhInv N c) • (P * expHalfT N (c • P)) + 1 := by
  have hq := qh_mul_qhInv hc
  set q := qh N c
  set qi := qhInv N c
  have e : P * expHalfT N (c • P) = q • projP P - qi • projM P := by
    rw [expHalfT_smul_flip hP, mul_add, mul_smul_comm, mul_smul_comm, mul_projP hP,
      mul_projM hP, smul_neg, ← sub_eq_add_neg]
  rw [e]
  have key : (q • projP P - qi • projM P) * (q • projP P - qi • projM P) =
      (q - qi) • (q • projP P - qi • projM P) + (projP P + projM P) +
        (q * qi - 1) • (projP P + projM P) := by
    simp only [sub_mul, mul_sub, smul_mul_smul_comm, projP_mul_projP hP, projM_mul_projM hP,
      projP_mul_projM hP, projM_mul_projP hP, smul_zero]
    module
  rw [key, hq, sub_self, zero_smul, add_zero, projP_add_projM]

end Spectral

/-- **The Hecke quadratic for a conjugate.** -/
theorem conj_hecke {M : Type*} [Ring M] [Algebra K M] {z : K} {σ U V : M}
    (hσ : σ * σ = z • σ + 1) (hUV : U * V = 1) (hVU : V * U = 1) :
    (V * σ * U) * (V * σ * U) = z • (V * σ * U) + 1 := by
  calc (V * σ * U) * (V * σ * U) = V * (σ * (U * V) * σ) * U := by simp only [mul_assoc]
    _ = V * (z • σ + 1) * U := by rw [hUV, mul_one, hσ]
    _ = z • (V * σ * U) + 1 := by
        rw [mul_add, add_mul, mul_one, hVU, mul_smul_comm, smul_mul_assoc]


/-! ### The braid relation for Drinfeld's generators -/

section Braid

variable {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)}

/-- **Quasi-Yang–Baxter** at the flips, from the two hexagons. -/
theorem qybe_flips (hΦ : IsAssociatorMod N Φ) {c : K} (hc : c ^ N = 0) :
    let A := c • (p12 : Matrix T T K)
    let B := c • (p13 : Matrix T T K)
    let C := c • (p23 : Matrix T T K)
    expHalfT N A * (eval B A Φ * (expHalfT N B * (eval C B Φ * (expHalfT N C * eval A C Φ)))) =
      eval C A Φ * (expHalfT N C * (eval B C Φ * (expHalfT N B * (eval A B Φ *
        expHalfT N A)))) := by
  intro A B C
  have hdk := dk3_flips (K := K) c
  have hex1 := hΦ.hexagon _ A B C (truncWords_triple hc _ _ _) hdk
  have hex2 := hΦ.hexagon _ A C B (truncWords_triple hc _ _ _)
    ⟨by rw [add_comm]; exact hdk.n12_3, hdk.n23_1, hdk.n13_2⟩
  have hcomm : Commute (expHalfT N A) (expHalfT N (B + C)) :=
    commute_expHalfT (commute_expHalfT hdk.n12_3 N).symm N |>.symm
  calc expHalfT N A * (eval B A Φ * (expHalfT N B * (eval C B Φ * (expHalfT N C *
        eval A C Φ)))) = expHalfT N A * expHalfT N (B + C) := by
          rw [hex1]; simp only [mul_assoc]
    _ = expHalfT N (B + C) * expHalfT N A := hcomm.eq
    _ = _ := by rw [add_comm, hex2]; simp only [mul_assoc]

/-- **The braid relation** `dσ₁ dσ₂ dσ₁ = dσ₂ dσ₁ dσ₂`. -/
theorem dSigma_braid (hΦ : IsAssociatorMod N Φ) {c : K} (hc : c ^ N = 0) :
    dSigma1 N c * dSigma2 N Φ c * dSigma1 N c = dSigma2 N Φ c * dSigma1 N c * dSigma2 N Φ c := by
  set s : Matrix T T K := p12
  set u : Matrix T T K := p23
  set A := c • s
  set B := c • (p13 : Matrix T T K)
  set C := c • u
  set e := fun X : Matrix T T K => expHalfT N X
  set φ := fun X Y : Matrix T T K => eval X Y Φ
  -- the semiconjugations
  have hsA : s * A = A * s := smul_semiconj rfl c
  have hsB : s * B = C * s := smul_semiconj s_sus c
  have hsC : s * C = B * s := smul_semiconj s_u c
  have huA : u * A = B * u := smul_semiconj u_s c
  have huB : u * B = A * u := smul_semiconj u_sus c
  have huC : u * C = C * u := smul_semiconj rfl c
  have hwA : (p13 : Matrix T T K) * A = C * p13 := smul_semiconj w_s c
  have hwC : (p13 : Matrix T T K) * C = A * p13 := smul_semiconj w_u c
  have husB : (u * s) * B = C * (u * s) := by
    rw [mul_assoc, hsB, ← mul_assoc, huC, mul_assoc]
  have husC : (u * s) * C = A * (u * s) := by
    rw [mul_assoc, hsC, ← mul_assoc, huB, mul_assoc]
  -- moving the flips to the left
  have R1 : ∀ Z, φ A C * (s * Z) = s * (φ A B * Z) :=
    semiconj_assoc (semiconj_eval hsA hsB Φ)
  have R2 : ∀ Z, e C * (s * Z) = s * (e B * Z) := semiconj_assoc (semiconj_expHalfT hsB N)
  have R3 : ∀ Z, φ C A * (u * (s * Z)) = u * (s * (φ B C * Z)) := fun Z => by
    have := semiconj_assoc (semiconj_eval husB husC Φ) Z
    simpa only [mul_assoc] using this
  have R4 : ∀ Z, e A * (u * (s * Z)) = u * (s * (e C * Z)) := fun Z => by
    have := semiconj_assoc (semiconj_expHalfT husC N) Z
    simpa only [mul_assoc] using this
  have U1 : ∀ Z, φ C A * (u * Z) = u * (φ C B * Z) :=
    semiconj_assoc (semiconj_eval huC huB Φ)
  have U2 : ∀ Z, e A * (u * Z) = u * (e B * Z) := semiconj_assoc (semiconj_expHalfT huB N)
  have U3 : ∀ Z, φ A B * (u * Z) = u * (φ B A * Z) :=
    semiconj_assoc (semiconj_eval huB huA Φ)
  have U4 : ∀ Z, e B * (u * Z) = u * (e A * Z) := semiconj_assoc (semiconj_expHalfT huA N)
  have W : ∀ Z, φ A C * ((p13 : Matrix T T K) * Z) = p13 * (φ C A * Z) :=
    semiconj_assoc (semiconj_eval hwC hwA Φ)
  have hinv : φ C A * φ A C = 1 := phi_inv hΦ hc u s
  have hq := qybe_flips (K := K) hΦ hc
  set X := e C * (φ B C * (e B * (φ A B * e A)))
  have hw : (p13 : Matrix T T K) = s * (u * s) := by rw [p13, mul_assoc]
  have hw' : (p13 : Matrix T T K) = u * (s * u) := by rw [p13, p12_p23_braid, mul_assoc]
  have lhs : dSigma1 N c * dSigma2 N Φ c * dSigma1 N c = p13 * X := by
    show s * e A * (φ C A * (u * e C) * φ A C) * (s * e A) = p13 * X
    simp only [mul_assoc]
    rw [R1, R2, R3, R4, hw]
    simp only [mul_assoc]
    rfl
  have rhs : dSigma2 N Φ c * dSigma1 N c * dSigma2 N Φ c = p13 * X := by
    show φ C A * (u * e C) * φ A C * (s * e A) * (φ C A * (u * e C) * φ A C) = p13 * X
    simp only [mul_assoc]
    rw [R1 (e A * (φ C A * (u * (e C * φ A C)))), R2, U1 (e C * φ A C), U2, U3, U4, hq]
    show φ C A * (u * (s * (u * (φ C A * X)))) = p13 * X
    rw [show u * (s * (u * (φ C A * X))) = p13 * (φ C A * X) by rw [hw', mul_assoc, mul_assoc],
      ← W, ← mul_assoc, hinv, one_mul]
  rw [lhs, rhs]

end Braid

/-! ### Weight preservation -/

section Weight

theorem wp_mul {F G : Matrix T T K} (hF : WeightPreserving F) (hG : WeightPreserving G) :
    WeightPreserving (F * G) := by
  intro a b hab
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun d _ => ?_
  by_cases h : wt a = wt d
  · rw [hG d b fun e => hab (h.trans e), mul_zero]
  · rw [hF a d h, zero_mul]

theorem wp_add {F G : Matrix T T K} (hF : WeightPreserving F) (hG : WeightPreserving G) :
    WeightPreserving (F + G) := fun a b h => by rw [Matrix.add_apply, hF a b h, hG a b h, add_zero]

theorem wp_smul {S : Type*} [SMulZeroClass S K] (r : S) {F : Matrix T T K}
    (hF : WeightPreserving F) : WeightPreserving (r • F) := fun a b h => by
  rw [Matrix.smul_apply, hF a b h, smul_zero]

theorem wp_algebraMap (r : ℚ) : WeightPreserving (algebraMap ℚ (Matrix T T K) r) :=
  fun a b h => by
    rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_ne
      (fun e => h (congrArg wt e)), smul_zero]

theorem wp_one : WeightPreserving (1 : Matrix T T K) := by
  simpa using wp_algebraMap (K := K) 1

theorem wp_pow {F : Matrix T T K} (hF : WeightPreserving F) (i : ℕ) :
    WeightPreserving (F ^ i) := by
  induction i with
  | zero => exact pow_zero F ▸ wp_one
  | succ i ih => exact (pow_succ F i).symm ▸ wp_mul ih hF

theorem wp_sum {ι : Type*} (s : Finset ι) {F : ι → Matrix T T K}
    (hF : ∀ i ∈ s, WeightPreserving (F i)) : WeightPreserving (∑ i ∈ s, F i) := fun a b h => by
  rw [Matrix.sum_apply]
  exact Finset.sum_eq_zero fun i hi => hF i hi a b h

theorem wp_expHalfT {X : Matrix T T K} (hX : WeightPreserving X) (N : ℕ) :
    WeightPreserving (expHalfT N X) :=
  wp_sum _ fun i _ => wp_smul _ (wp_pow hX i)

theorem wp_eval {X Y : Matrix T T K} (hX : WeightPreserving X) (hY : WeightPreserving Y)
    (p : FreeAlgebra ℚ (Fin 2)) : WeightPreserving (eval X Y p) := by
  induction p using FreeAlgebra.induction
  next r => rw [AlgHom.commutes]; exact wp_algebraMap r
  next i => fin_cases i
            · simpa using hX
            · simpa using hY
  next a b ha hb => rw [map_mul]; exact wp_mul ha hb
  next a b ha hb => rw [map_add]; exact wp_add ha hb

theorem wp_p12 : WeightPreserving (p12 : Matrix T T K) := fun a b h => by
  simp only [p12, Matrix.of_apply]
  rw [if_neg]
  intro e
  apply h
  rw [e]
  simp only [wt]
  omega

theorem wp_p23 : WeightPreserving (p23 : Matrix T T K) := fun a b h => by
  simp only [p23, Matrix.of_apply]
  rw [if_neg]
  intro e
  apply h
  rw [e]
  simp only [wt]
  omega

set_option maxHeartbeats 2000000 in
theorem wp_rc1 (q qi : K) : WeightPreserving (rc1 q qi) := by
  intro a b h
  fin_cases a <;> fin_cases b <;> simp_all [rc1, rCheck, wt]

set_option maxHeartbeats 2000000 in
theorem wp_rc2 (q qi : K) : WeightPreserving (rc2 q qi) := by
  intro a b h
  fin_cases a <;> fin_cases b <;> simp_all [rc2, rCheck, wt]

end Weight

/-! ### Reduction modulo `c` -/

section ModC

variable {R : Type*} [Ring R] [Algebra K R] (c : K)

/-- `X ≡ Y` modulo `c`. -/
def CongC (X Y : R) : Prop := ∃ G : R, X = Y + c • G

variable {c}

theorem congC_refl (X : R) : CongC c X X := ⟨0, by rw [smul_zero, add_zero]⟩

theorem congC_cmul (X : R) : CongC c (c • X) 0 := ⟨X, by rw [zero_add]⟩

theorem CongC.add {X Y X' Y' : R} (h : CongC c X X') (h' : CongC c Y Y') :
    CongC c (X + Y) (X' + Y') := by
  obtain ⟨G, rfl⟩ := h
  obtain ⟨H, rfl⟩ := h'
  exact ⟨G + H, by rw [smul_add]; abel⟩

theorem CongC.mul {X Y X' Y' : R} (h : CongC c X X') (h' : CongC c Y Y') :
    CongC c (X * Y) (X' * Y') := by
  obtain ⟨G, rfl⟩ := h
  obtain ⟨H, rfl⟩ := h'
  refine ⟨G * Y' + X' * H + c • (G * H), ?_⟩
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
  abel

theorem CongC.smul_rat (r : ℚ) [Algebra ℚ R] [IsScalarTower ℚ K R] {X X' : R}
    (h : CongC c X X') : CongC c (r • X) (r • X') := by
  obtain ⟨G, rfl⟩ := h
  exact ⟨r • G, by rw [smul_add, smul_comm]⟩

theorem CongC.pow {X X' : R} (h : CongC c X X') (i : ℕ) : CongC c (X ^ i) (X' ^ i) := by
  induction i with
  | zero => simpa using congC_refl (c := c) (1 : R)
  | succ i ih => simpa [pow_succ] using ih.mul h

theorem congC_sum {ι : Type*} (s : Finset ι) {F F' : ι → R}
    (h : ∀ i ∈ s, CongC c (F i) (F' i)) : CongC c (∑ i ∈ s, F i) (∑ i ∈ s, F' i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using congC_refl (c := c) (0 : R)
  | insert j s hj ih =>
    rw [Finset.sum_insert hj, Finset.sum_insert hj]
    exact (h j (Finset.mem_insert_self _ _)).add
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem CongC.expHalfT [Algebra ℚ R] [IsScalarTower ℚ K R] {X X' : R} (h : CongC c X X')
    (N : ℕ) : CongC c (expHalfT N X) (expHalfT N X') :=
  congC_sum _ fun i _ => (h.pow i).smul_rat _

theorem CongC.eval [Algebra ℚ R] {X Y X' Y' : R} (hX : CongC c X X') (hY : CongC c Y Y')
    (p : FreeAlgebra ℚ (Fin 2)) : CongC c (eval X Y p) (eval X' Y' p) := by
  induction p using FreeAlgebra.induction
  next r => rw [AlgHom.commutes, AlgHom.commutes]; exact congC_refl _
  next i => fin_cases i
            · simpa using hX
            · simpa using hY
  next a b ha hb => rw [map_mul, map_mul]; exact ha.mul hb
  next a b ha hb => rw [map_add, map_add]; exact ha.add hb

end ModC

theorem expHalfT_zero_arg {R : Type*} [Ring R] [Algebra ℚ R] {N : ℕ} (hN : 0 < N) :
    expHalfT N (0 : R) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, N = m + 1 := ⟨N - 1, by omega⟩
  rw [expHalfT, Finset.sum_range_succ', Finset.sum_eq_zero fun i _ => by simp]
  simp

/-- At `0`, `eval` is the constant term. -/
theorem eval_zero_zero {R : Type*} [Ring R] [Algebra ℚ R] (p : FreeAlgebra ℚ (Fin 2)) :
    eval (0 : R) 0 p = algebraMap ℚ R (eval (0 : ℚ) 0 p) := by
  have : (eval (0 : R) 0) = (Algebra.ofId ℚ R).comp (eval (0 : ℚ) 0) :=
    FreeAlgebra.hom_ext (funext fun i => by fin_cases i <;> simp)
  rw [this]
  rfl

/-- The constant term `ε` of an associator squares to `1`. -/
theorem const_sq {N : ℕ} (hN : 0 < N) {Φ : FreeAlgebra ℚ (Fin 2)} (hΦ : IsAssociatorMod N Φ) :
    eval (0 : ℚ) 0 Φ * eval (0 : ℚ) 0 Φ = 1 := by
  refine hΦ.inversion ℚ 0 0 ?_
  intro l hl hmem
  cases l with
  | nil => simp at hl; omega
  | cons x l =>
    have hx : x = 0 := by simpa using hmem x List.mem_cons_self
    rw [List.prod_cons, hx, zero_mul]

theorem qh_congC {N : ℕ} (hN : 0 < N) (c : K) : CongC c (qh N c) 1 := by
  have h := (congC_cmul (c := c) (1 : K)).expHalfT N
  rw [smul_eq_mul, mul_one, expHalfT_zero_arg hN] at h
  exact h

theorem qhInv_congC {N : ℕ} (hN : 0 < N) (c : K) : CongC c (qhInv N c) 1 := by
  have h := (congC_cmul (c := c) (-1 : K)).expHalfT N
  rw [smul_eq_mul, mul_neg_one, expHalfT_zero_arg hN] at h
  exact h

set_option maxHeartbeats 4000000 in
theorem rc1_affine (q qi : K) :
    rc1 q qi = rc1 1 1 + (q - 1) • (rc1 1 0 - rc1 0 0) + (qi - 1) • (rc1 0 1 - rc1 0 0) := by
  ext a b
  fin_cases a <;> fin_cases b <;> simp [rc1, rCheck]

set_option maxHeartbeats 4000000 in
theorem rc2_affine (q qi : K) :
    rc2 q qi = rc2 1 1 + (q - 1) • (rc2 1 0 - rc2 0 0) + (qi - 1) • (rc2 0 1 - rc2 0 0) := by
  ext a b
  fin_cases a <;> fin_cases b <;> simp [rc2, rCheck]

theorem congC_of_affine {c q qi : K} (hq : CongC c q 1) (hqi : CongC c qi 1)
    {M M₀ D₁ D₂ : Matrix T T K} (h : M = M₀ + (q - 1) • D₁ + (qi - 1) • D₂) : CongC c M M₀ := by
  obtain ⟨g, hg⟩ := hq
  obtain ⟨g', hg'⟩ := hqi
  refine ⟨g • D₁ + g' • D₂, ?_⟩
  rw [h, hg, hg', add_sub_cancel_left, add_sub_cancel_left, smul_eq_mul, smul_eq_mul, mul_smul,
    mul_smul, smul_add, add_assoc]

/-! ### The comparison -/

/-- **The Drinfeld–Kohno comparison on three strands, for one associator.** -/
theorem drinfeldJimboConj_of_isAssociatorMod {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)}
    (hΦ : IsAssociatorMod N Φ) : DrinfeldJimboConj N Φ := by
  intro K _ _ c hc
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [pow_zero] at hc
    haveI : Subsingleton K := subsingleton_of_zero_eq_one hc.symm
    exact ⟨1, 1, Subsingleton.elim _ _, Subsingleton.elim _ _, fun _ _ _ => Subsingleton.elim _ _,
      Subsingleton.elim _ _, Subsingleton.elim _ _⟩
  set q := qh N c
  set qi := qhInv N c
  have hqqi : q * qi = 1 := qh_mul_qhInv hc
  set a := rc1 q qi
  set b := rc2 q qi
  set x := dSigma1 N c
  set y := dSigma2 N Φ c
  set F := heckeCasimir a b x y
  -- the four generators are Hecke generators for the same `z = q − q⁻¹`
  have ha : a * a = (q - qi) • a + 1 := rc1_sq q qi hqqi
  have hb : b * b = (q - qi) • b + 1 := rc2_sq q qi hqqi
  have hx : x * x = (q - qi) • x + 1 := flip_hecke p12_mul_self hc
  have hy : y * y = (q - qi) • y + 1 := by
    exact conj_hecke (flip_hecke (P := p23) p23_mul_self hc)
      (phi_inv hΦ hc p12 p23) (phi_inv hΦ hc p23 p12)
  have hab : a * b * a = b * a * b := yangBaxter q qi hqqi
  have hxy : x * y * x = y * x * y := dSigma_braid hΦ hc
  -- `F` intertwines
  have h1 : a * F = F * x := heckeCasimir_intertwine₁ (q - qi) ha hx
  have h2 : b * F = F * y := heckeCasimir_intertwine₂ (q - qi) hb hy hab hxy
  -- `F ≡ 6` modulo `c`
  have ε2 := const_sq hN hΦ
  set ε := eval (0 : ℚ) 0 Φ
  have ca : CongC c a p12 :=
    rc1_one_one (k := K) ▸ congC_of_affine (qh_congC hN c) (qhInv_congC hN c) (rc1_affine q qi)
  have cb : CongC c b p23 :=
    rc2_one_one (k := K) ▸ congC_of_affine (qh_congC hN c) (qhInv_congC hN c) (rc2_affine q qi)
  have cE : ∀ P : Matrix T T K, CongC c (expHalfT N (c • P)) 1 := fun P => by
    simpa [expHalfT_zero_arg hN] using (congC_cmul (c := c) P).expHalfT N
  have cx : CongC c x p12 := by
    have h := (congC_refl (c := c) (p12 : Matrix T T K)).mul (cE p12)
    rw [mul_one] at h
    exact h
  have cφ : ∀ P Q : Matrix T T K, CongC c (eval (c • P) (c • Q) Φ) (algebraMap ℚ _ ε) :=
    fun P Q => by
      have := (congC_cmul (c := c) P).eval (congC_cmul (c := c) Q) Φ
      rwa [eval_zero_zero] at this
  have cy : CongC c y p23 := by
    have h := ((cφ p23 p12).mul ((congC_refl (c := c) (p23 : Matrix T T K)).mul (cE p23))).mul
      (cφ p12 p23)
    have e : algebraMap ℚ (Matrix T T K) ε * (p23 * 1) * algebraMap ℚ _ ε = p23 := by
      rw [mul_one, mul_assoc, ← Algebra.commutes, ← mul_assoc, ← map_mul, ε2, map_one, one_mul]
    rw [e] at h
    exact h
  have cF : CongC c F ((6 : K) • (1 : Matrix T T K)) := by
    have h := (((((congC_refl (c := c) (1 : Matrix T T K)).add (ca.mul cx)).add (cb.mul cy)).add
      ((ca.mul cb).mul (cy.mul cx))).add ((cb.mul ca).mul (cx.mul cy))).add
      (((ca.mul cb).mul ca).mul ((cx.mul cy).mul cx))
    have e6 : (1 : Matrix T T K) + p12 * p12 + p23 * p23 + p12 * p23 * (p23 * p12) +
        p23 * p12 * (p12 * p23) + p12 * p23 * p12 * (p12 * p23 * p12) = (6 : K) • 1 := by
      have h13 : (p12 : Matrix T T K) * p23 * p12 * (p12 * p23 * p12) = 1 := p13_mul_self
      rw [h13, p12_mul_self, p23_mul_self, mul_assoc, ← mul_assoc p23 p23, p23_mul_self,
        one_mul, p12_mul_self, mul_assoc, ← mul_assoc p12 p12, p12_mul_self, one_mul,
        p23_mul_self]
      module
    rw [e6] at h
    exact h
  have h6 : IsUnit (6 : K) := by
    have := (isUnit_iff_ne_zero.mpr (by norm_num : (6 : ℚ) ≠ 0)).map (algebraMap ℚ K)
    rwa [map_ofNat] at this
  obtain ⟨G, hG⟩ := cF
  obtain ⟨U, hU⟩ := isUnit_six_add hc h6 hG
  refine ⟨F, ↑U⁻¹, by rw [← hU, Units.mul_inv], by rw [← hU, Units.inv_mul], ?_, h1.symm,
    h2.symm⟩
  -- weight
  have wa : WeightPreserving a := wp_rc1 q qi
  have wb : WeightPreserving b := wp_rc2 q qi
  have wE : ∀ P : Matrix T T K, WeightPreserving P → WeightPreserving (expHalfT N (c • P)) :=
    fun P hP => wp_expHalfT (wp_smul c hP) N
  have wx : WeightPreserving x := wp_mul wp_p12 (wE _ wp_p12)
  have wφ : ∀ P Q : Matrix T T K, WeightPreserving P → WeightPreserving Q →
      WeightPreserving (eval (c • P) (c • Q) Φ) :=
    fun P Q hP hQ => wp_eval (wp_smul c hP) (wp_smul c hQ) Φ
  have wy : WeightPreserving y :=
    wp_mul (wp_mul (wφ _ _ wp_p23 wp_p12) (wp_mul wp_p23 (wE _ wp_p23))) (wφ _ _ wp_p12 wp_p23)
  exact wp_add (wp_add (wp_add (wp_add (wp_add wp_one (wp_mul wa wx)) (wp_mul wb wy))
    (wp_mul (wp_mul wa wb) (wp_mul wy wx))) (wp_mul (wp_mul wb wa) (wp_mul wx wy)))
    (wp_mul (wp_mul (wp_mul wa wb) wa) (wp_mul (wp_mul wx wy) wx))

/-- **The cited Drinfeld–Kohno comparison holds**, at every truncation degree `N`. -/
theorem drinfeldKohnoCited (N : ℕ) : DrinfeldKohnoCited N :=
  fun _ hΦ => drinfeldJimboConj_of_isAssociatorMod hΦ

/-- **Bridge A, formal form, three strands, unconditional**: for every rational associator
modulo degree `N`, every braid word and every site weight, the Jimbo trace equals the trace of
the Drinfeld braiding. -/
theorem formalBridgeA_unconditional {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)}
    (hΦ : IsAssociatorMod N Φ) (K : Type) [CommRing K] [Algebra ℚ K] (c : K) (hc : c ^ N = 0)
    (w : Fin 2 → K) (p : FreeAlgebra ℚ (Fin 2)) :
    Matrix.trace (siteWeight3 w * eval (rc1 (qh N c) (qhInv N c)) (rc2 (qh N c) (qhInv N c)) p) =
      Matrix.trace (siteWeight3 w * eval (dSigma1 N c) (dSigma2 N Φ c) p) :=
  formalBridgeA (drinfeldJimboConj_of_isAssociatorMod hΦ) K c hc w p

end QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA
