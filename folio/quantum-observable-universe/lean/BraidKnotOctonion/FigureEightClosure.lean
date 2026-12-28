import QOU.MassTheory.TwistKnotColouredJonesExamples
import BraidKnotOctonion.JonesPolynomialClosure

/-!
# The coloured Jones polynomial of the closed braid `(σ₂σ₁⁻¹)²`

The closure of the 3-braid `(σ₂σ₁⁻¹)²` is the figure-eight knot. Here its coloured state sum is computed from the braid
word, for every colour (`cj_figureEightBraid`):

  `J(N) = [N] Σ_{i<N} {N+1}{N-1}⋯{N+i}{N-i}`,  `{k} = qᵏ - q⁻ᵏ`.

So the closed braid has the same coloured Jones polynomials as the twist knot diagram `twistKnot (-1)`, with `q ↦ q⁻¹`.

**Why.** Close the third strand first. By the loop lemma (`natE_kk_hookE`) the two crossings on that strand become a mirror
clasp `X̄`, and what is left is a trace on `V ⊗ V` of `Ř² X̄` with the weight `K⁻¹ ⊗ K` in place of `K ⊗ K`
(`trace_hook`). The two weights give the same trace on intertwiners, because a partial trace of an intertwiner is a scalar
(`trace_kInvK`). On the summands of `V ⊗ V` the operators `Ř²` and `X̄` are scalars, and they are the scalars of `Ř⁻²` and `X`
with `s` and `s⁻¹` exchanged. That is the sum already computed for the twist knot.

-- Ref: [masbaum2003] Theorem 5.1
-- Ref: [habiro2008] Section 6.2
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing QOU.Mass.QuantumSl2.TwistKnot

variable {R : Type*} [CommRing R]

/-- The braid word `(σ₂σ₁⁻¹)²` on three strands. -/
def word : List (Fin 2 × Bool) := [(1, true), (0, false), (1, true), (0, false)]

section Trace

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

/-- Three labels as a function. -/
def fun3 {ι : Type*} : (ι × ι) × ι ≃ (Fin 3 → ι) where
  toFun p := ![p.1.1, p.1.2, p.2]
  invFun f := ((f 0, f 1), f 2)
  left_inv p := rfl
  right_inv f := by funext i; fin_cases i <;> rfl

theorem levelMat_one (a c : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    levelMat (rModelOf s si hsi m) ((1, true) : Fin 2 × Bool) (fun3 a) (fun3 c)
      = if a.1.1 = c.1.1 then ent Ř (a.1.2, a.2) (c.1.2, c.2) else 0 := by
  refine if_congr ?_ rfl rfl
  constructor
  · intro h; exact h 0 (by decide) (by decide)
  · intro h p hp hp'
    fin_cases p
    · exact h
    · exact absurd rfl hp
    · exact absurd rfl hp'

theorem levelMat_zero (a c : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    levelMat (rModelOf s si hsi m) ((0, false) : Fin 2 × Bool) (fun3 a) (fun3 c)
      = if a.2 = c.2 then ent (rCheckInvOf s si hsi m) a.1 c.1 else 0 := by
  refine if_congr ?_ rfl rfl
  constructor
  · intro h; exact h 2 (by decide) (by decide)
  · intro h p hp hp'
    fin_cases p
    · exact absurd rfl hp
    · exact absurd rfl hp'
    · exact h

theorem sum_swap4' {ι M : Type*} [Fintype ι] [AddCommMonoid M] (f : ι → ι → ι → ι → M) :
    ∑ a, ∑ w, ∑ b, ∑ u, f a w b u = ∑ b, ∑ u, ∑ w, ∑ a, f a w b u := by
  calc _ = ∑ w, ∑ a, ∑ b, ∑ u, f a w b u := sum_comm
    _ = ∑ w, ∑ b, ∑ u, ∑ a, f a w b u :=
      sum_congr rfl fun _ _ => sum_comm.trans (sum_congr rfl fun _ _ => sum_comm)
    _ = _ := sum_comm.trans (sum_congr rfl fun _ _ => sum_comm)

/-- The state sum of a braid word, one crossing at a time. -/
theorem prod_level_cons {ι : Type*} [Fintype ι] [DecidableEq ι] {S : Type*} [CommRing S] (M : Model S ι) {k : ℕ} (w : Fin k × Bool)
    (ws : List (Fin k × Bool)) (a c : Fin (k + 1) → ι) :
    ((w :: ws).map (levelMat M)).prod a c = ∑ b, levelMat M w a b * (ws.map (levelMat M)).prod b c := rfl

/-- The state sum of a braid word, two crossings at a time. -/
theorem prod_level_two {ι : Type*} [Fintype ι] [DecidableEq ι] {S : Type*} [CommRing S] (M : Model S ι) {k : ℕ} (w w' : Fin k × Bool)
    (ws : List (Fin k × Bool)) (a c : Fin (k + 1) → ι) :
    ((w :: w' :: ws).map (levelMat M)).prod a c = ∑ b, ([w, w'].map (levelMat M)).prod a b * (ws.map (levelMat M)).prod b c := by
  have h : ((w :: w' :: ws).map (levelMat M)).prod = ([w, w'].map (levelMat M)).prod * (ws.map (levelMat M)).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, mul_assoc]
  rw [h]; rfl

theorem prod_level_one {ι : Type*} [Fintype ι] [DecidableEq ι] {S : Type*} [CommRing S] (M : Model S ι) {k : ℕ} (w : Fin k × Bool)
    (a c : Fin (k + 1) → ι) : ([w].map (levelMat M)).prod a c = levelMat M w a c := by
  rw [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]

/-- **The third strand closed**: the state sum of the closed braid is a trace on `V ⊗ V`. -/
theorem value_word :
    value (rModelOf s si hsi m) (braidClosure word)
      = LinearMap.trace R _ (kk s si m * hookE hsi m (rCheckInvOf s si hsi m) * rCheckInvOf s si hsi m) := by
  rw [value_braidClosure, ← fun3.sum_comp, trace_eq_sum_ent]
  have hK : ∀ a : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1),
      ∏ p, (((rModelOf s si hsi m).K (fun3 a p) : Rˣ) : R) = (Kw a.1.1) * (Kw a.1.2) * (Kw a.2) := fun a => by
    rw [Fin.prod_univ_three]; rfl
  have e2 : ∀ a c : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1),
      (([(1, true), (0, false)] : List (Fin 2 × Bool)).map (levelMat (rModelOf s si hsi m))).prod (fun3 a) (fun3 c)
        = ∑ u, ent Ř (a.1.2, a.2) (u, c.2) * ent (rCheckInvOf s si hsi m) (a.1.1, u) c.1 := fun a c => by
    rw [prod_level_cons, ← fun3.sum_comp]
    simp only [prod_level_one, levelMat_one, levelMat_zero, Fintype.sum_prod_type, mul_ite, ite_mul, zero_mul, mul_zero, sum_ite_eq,
      sum_ite_eq', sum_ite_irrel, sum_const_zero, mem_univ, if_true]
  have e4 : ∀ a : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1),
      (word.map (levelMat (rModelOf s si hsi m))).prod (fun3 a) (fun3 a)
        = ∑ x : Fin (m + 1) × Fin (m + 1), ∑ w, (∑ u, ent Ř (a.1.2, a.2) (u, w) * ent (rCheckInvOf s si hsi m) (a.1.1, u) x)
          * ∑ v, ent Ř (x.2, w) (v, a.2) * ent (rCheckInvOf s si hsi m) (x.1, v) a.1 := fun a => by
    rw [word, prod_level_two, ← fun3.sum_comp, Fintype.sum_prod_type]
    simp only [e2]
  rw [sum_congr rfl fun a _ => congrArg₂ (· * ·) (hK a) (e4 a), Fintype.sum_prod_type]
  refine sum_congr rfl fun y _ => ?_
  rw [mul_assoc, ent_kk_mul hsi m, ent_mul]
  simp only [hookE, ent_endOf, hookK, mul_sum, sum_mul]
  conv_rhs => rw [sum_comm]
  refine sum_congr rfl fun r _ => ?_
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
  refine sum_congr rfl fun x1 _ => (sum_swap4' (ι := Fin (m + 1)) (M := R) _).trans ?_
  refine sum_congr rfl fun x2 _ => sum_congr rfl fun u _ => sum_congr rfl fun w _ => sum_congr rfl fun v _ => ?_
  ring

theorem trace_kInvK (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
    {Z : Module.End R (V R m ⊗[R] V R m)} (hg : GradeP m Z) (hZ : FK.Hom (fkVV s si m) (fkVV s si m) Z) :
    LinearMap.trace R _ (kInvK hsi m * Z) = LinearMap.trace R _ (kk s si m * Z) := by
  have hm := hm_of_hfact m hu hfact
  have h := trR_hom hsi m hm hZ
  have hF := hF_of_hfact m hu hfact
  have hs := neg_one_pow_sq (R := R) m
  set c : R := trR hsi m Z (vb m 0) 0 with hc
  have h0 : ∀ x, trR hsi m Z (vb m 0) x = c * if x = 0 then 1 else 0 := fun x => by
    by_cases hx : x = 0
    · subst hx; rw [if_pos rfl, mul_one]
    · rw [trR_vb' hsi m hu hfact, if_neg hx, mul_zero, sum_eq_zero, mul_zero]
      intro i _
      rw [GradeP.ent_eq_zero m hg (x, i) (0, i) (fun e => hx (Fin.ext (by simpa using e))), zero_mul]
  have key : ∀ x, ∑ i, ent Z (x, i) (x, i) * (Kw i) = (-1) ^ m * c := fun x => by
    have h1 := apply_vb_of_hom hsi m hu hF h 0 c h0 x x
    rw [trR_vb' hsi m hu hfact, if_pos rfl, mul_one] at h1
    linear_combination (-1) ^ m * h1 - (∑ i, ent Z (x, i) (x, i) * (Kw i)) * hs
  rw [trace_eq_sum_ent, trace_eq_sum_ent, Fintype.sum_prod_type, Fintype.sum_prod_type]
  have e1 : ∀ x i : Fin (m + 1), ent (kInvK hsi m * Z) (x, i) (x, i) = (Kw x.rev) * (ent Z (x, i) (x, i) * (Kw i)) :=
    fun x i => by
      rw [ent_mul]
      simp only [kInvK, ent_endOf, ite_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
      ring
  have e2 : ∀ x i : Fin (m + 1), ent (kk s si m * Z) (x, i) (x, i) = (Kw x) * (ent Z (x, i) (x, i) * (Kw i)) :=
    fun x i => by rw [ent_kk_mul hsi m]; ring
  simp only [e1, e2, ← mul_sum, key, ← sum_mul]
  congr 1
  exact Equiv.sum_comp Fin.revPerm fun x : Fin (m + 1) => Kw x

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The loop lemma applied**: `tr((K⊗K) X(Ř⁻¹) Ř⁻¹) = (-1)ᵐ tr((K⊗K) Ř² X̄)`. -/
theorem trace_hook :
    LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř) * Ring.inverse Ř)
      = (-1) ^ m * LinearMap.trace R _ (kk s si m * (Ř * Ř * claspXbar hsi m)) := by
  have hN : FK.Hom (fkVV s si m) (fkVV s si m) (Ř * Ř * claspXbar hsi m) := by
    have hR := rCheck_hom m hsi hu (hint_of_hfact m hu hfact)
    have hX : FK.Hom (fkVV s si m) (fkVV s si m) (claspXbar hsi m) :=
      rotL_hom hsi m (hm_of_hfact m hu hfact) ((isUnit_twist_hom hsi m hu hfact).2.comp (isUnit_twist_hom hsi m hu hfact).2)
    exact (hR.comp hR).comp hX
  have hG : GradeP m (Ř * Ř * claspXbar hsi m) :=
    ((gradeP_rCheck hsi m).mul m (gradeP_rCheck hsi m)).mul m (gradeP_claspXbar hsi m hu hfact)
  rw [← trace_kInvK hsi m hu hfact hG hN]
  calc _ = LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř) * rotL hsi m Ř) := by
        rw [rotL_rCheck_eq_inv hsi m hu hfact]
    _ = (-1) ^ m * LinearMap.trace R _ (claspXbar hsi m * (Ř * kInvK hsi m) * Ř) := by
        rw [trace_mul_rotL, natE_kk_hookE hsi m hu hfact, natE_kk_graded hsi m hu hfact (gradeP_rCheckInv hsi m hu hfact),
          rotL_rCheckInv hsi m hu hfact, smul_mul_assoc, LinearMap.map_smul, smul_eq_mul]
    _ = _ := by
        have hc : claspXbar hsi m * Ř = Ř * claspXbar hsi m := by
          have h1 := (claspXbar_onStr hsi m hu hfact).mul m (rCheck_onStr hsi m hu hfact)
          have h2 := (rCheck_onStr hsi m hu hfact).mul m (claspXbar_onStr hsi m hu hfact)
          exact OnStr.eq hsi m hu hfact h1 fun j i hj => by rw [h2 j i hj, mul_comm]
        rw [show claspXbar hsi m * (Ř * kInvK hsi m) * Ř = (claspXbar hsi m * Ř) * (kInvK hsi m * Ř) by
          simp only [mul_assoc], hc, LinearMap.trace_mul_comm]
        simp only [mul_assoc]

/-- **The state sum of the closed braid**, summed over the summands of `V ⊗ V`. -/
theorem normValue_word :
    normValue (rModelOf s si hsi m) (thetaUOf s si hsi m) ⟨_, braidClosure word⟩
      = (-1) ^ m * ∑ j ∈ range (m + 1), twEig hsi m j * twEig hsi m j * claspBarEig hsi m j
          * qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hw : writhe (braidClosure word) = 0 := by
    rw [QOU.SchurWeyl.JonesPolynomialClosure.writhe_braidClosure]; rfl
  rw [normValue, hw, zpow_zero, Units.val_one, one_mul, value_word]
  refine (trace_hook hsi m hu hfact).trans ?_
  congr 1
  exact trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ =>
    (((rCheck_onStr hsi m hu hfact).mul m (rCheck_onStr hsi m hu hfact)).mul m (claspXbar_onStr hsi m hu hfact)) j i hj

/-- **The mirror image**: the state sum of the closed braid at `s` is that of `twistKnot (-1)` at `s⁻¹`. -/
theorem normValue_word_eq (hsi' : si * s = 1) (hfact' : IsUnit (qfactOf (si ^ 2) (s ^ 2) (2 * m))) :
    normValue (rModelOf s si hsi m) (thetaUOf s si hsi m) ⟨_, braidClosure word⟩
      = normValue (rModelOf si s hsi' m) (thetaUOf si s hsi' m) (twistKnot (-1)) := by
  have hu' : IsUnit (si ^ 2 - s ^ 2) := by simpa using hu.neg
  rw [normValue_word hsi m hu hfact, normValue_twistKnot hsi' m hu' hfact', mul_assoc]
  congr 1
  rw [mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hj' : j ≤ m := Nat.lt_succ_iff.1 (mem_range.1 hj)
  have hz : ∀ z : ℤ, zpowOf si s hsi' z = zpowOf s si hsi (-z) := fun z => by
    rw [zpowOf_swap hsi hsi']
  have e1 : claspBarEig hsi m j = claspEig hsi' m j := by
    rw [claspBarEig_eq hsi m hu hfact hsi' j hj', claspEig_eq hsi' m hu' hfact' j hj', ← sum_range_reflect]
    refine sum_congr rfl fun c hc => ?_
    have := mem_range.1 hc
    rw [show j + 1 - 1 - c = j - c by omega, show j - (j - c) = c by omega]
  have e2 : twEig hsi m j * twEig hsi m j = zpowOf si s hsi' (2 * (m : ℤ) * (m + 2)) * twP hsi' m (-1) j := by
    have h1 := framing_twEig hsi m j hj'
    have hs1 := neg_one_pow_sq (R := R) m
    have hs2 := neg_one_pow_sq (R := R) (m - j)
    have h2 := zpowOf_mul_neg hsi ((m : ℤ) * (m + 2))
    rw [twP, hz, hz]
    have e3 : zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2)))
        = zpowOf s si hsi (-((m : ℤ) * (m + 2))) * zpowOf s si hsi (-((m : ℤ) * (m + 2))) := by
      rw [← zpowOf_add]; congr 1; ring
    have e4 : zpowOf s si hsi (-(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * -1))
        = zpowOf s si hsi (2 * ((m - j : ℕ) : ℤ) * ((m - j : ℕ) + 1)) * zpowOf s si hsi (2 * ((m - j : ℕ) : ℤ) * ((m - j : ℕ) + 1)) := by
      rw [← zpowOf_add]; congr 1; push_cast [Nat.cast_sub hj']; ring
    rw [e3, e4]
    generalize zpowOf s si hsi (2 * ((m - j : ℕ) : ℤ) * ((m - j : ℕ) + 1)) = P at *
    generalize zpowOf s si hsi ((m : ℤ) * (m + 2)) = Q at *
    generalize zpowOf s si hsi (-((m : ℤ) * (m + 2))) = Qi at *
    generalize twEig hsi m j = t at *
    linear_combination Qi ^ 2 * ((-1) ^ m * Q * t + (-1) ^ (m - j) * P) * h1 - t ^ 2 * (Q * Qi) ^ 2 * hs1
      - t ^ 2 * (Q * Qi + 1) * h2 + Qi ^ 2 * P ^ 2 * hs2
  rw [e1, e2, qintOf_comm]
  ring

end Trace

end QOU.Mass.QuantumSl2.FigureEightClosure
