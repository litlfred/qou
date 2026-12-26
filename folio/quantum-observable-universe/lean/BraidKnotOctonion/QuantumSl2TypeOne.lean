import BraidKnotOctonion.QuantumSl2CompletionEmbedding
import Mathlib.Algebra.Polynomial.Div

/-!
# Weight decompositions of `U_q(sl₂)`-modules over a commutative ring

Let `R` be a commutative ring, `q = s²` with `s ∈ Rˣ`, and suppose that `qⁿ − 1` is a unit for every
`n ≥ 1` (`UnitGeneric`). Over a field this says that `q` is not a root of unity. Then `q − q⁻¹` and
all quantum factorials are units.

A representation of `U_q(sl₂)` in an `R`-algebra `A` is *of type 1* (`IsTypeOneRing`) when
`∏_{a ∈ S} (K − q^a) = 0` for some finite `S ⊂ ℤ`. No finiteness of `A` over `R` is assumed.

* `exists_wtRep_of_typeOne`: a representation of type 1 is a weight representation. The projection
  `P_a` is the Lagrange polynomial of `q^a` on the nodes `q^b`, `b ∈ S`, evaluated at `K`; it exists
  because the differences `q^a − q^b` are units.
* `WtRep.isTypeOneRing`: every weight representation is of type 1, so the two notions agree.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 QOU.UqSl2 Polynomial

variable {R : Type*} [CommRing R] {s si : R}

/-- Every `qⁿ − 1`, `n ≥ 1`, is a unit, for `q = s²`. -/
def UnitGeneric (s : R) : Prop := ∀ n : ℕ, 0 < n → IsUnit ((s ^ 2) ^ n - 1)

lemma UnitGeneric.genericOn (hs : UnitGeneric s) (hsi : s * si = 1) : GenericOn (sqUnit hsi) R :=
  fun k hk => by
    obtain ⟨u, hu⟩ := hs k hk
    change IsSMulRegular R ((s ^ 2) ^ k - 1)
    rw [← hu]
    exact isSMulRegular_unit u

lemma UnitGeneric.pow_sub (hs : UnitGeneric s) (hsi : s * si = 1) {n : ℕ} (hn : 0 < n) :
    IsUnit ((s ^ 2) ^ n - (si ^ 2) ^ n) := by
  have h1 : IsUnit ((si ^ 2) ^ n) := by
    have : IsUnit si := (Units.mkOfMulEqOne s si hsi)⁻¹.isUnit
    exact (this.pow 2).pow n
  have h2 := h1.mul (hs (2 * n) (by omega))
  convert h2 using 1
  have h3 : (si ^ 2) ^ n * (s ^ 2) ^ n = 1 := by
    rw [← mul_pow, ← mul_pow, mul_comm si s, hsi, one_pow, one_pow]
  calc (s ^ 2) ^ n - (si ^ 2) ^ n
      = ((si ^ 2) ^ n * (s ^ 2) ^ n) * (s ^ 2) ^ n - (si ^ 2) ^ n := by rw [h3, one_mul]
    _ = _ := by ring

/-- `q − q⁻¹` is a unit. -/
lemma UnitGeneric.sub (hs : UnitGeneric s) (hsi : s * si = 1) : IsUnit (s ^ 2 - si ^ 2) := by
  simpa using hs.pow_sub hsi one_pos

/-- The quantum factorials are units. -/
lemma UnitGeneric.qfactOf (hs : UnitGeneric s) (hsi : s * si = 1) (n : ℕ) :
    IsUnit (qfactOf (s ^ 2) (si ^ 2) n) := by
  refine (IsUnit.prod_iff (s := Finset.range n)).mpr fun k _ => ?_
  refine isUnit_of_mul_isUnit_left (y := s ^ 2 - si ^ 2) ?_
  rw [qintOf_mul_sub]
  exact hs.pow_sub hsi k.succ_pos

/-- Distinct powers of `q` differ by a unit. -/
lemma UnitGeneric.zpow_sub (hs : UnitGeneric s) (hsi : s * si = 1) {a b : ℤ} (hab : a ≠ b) :
    IsUnit (zpowOf s si hsi (2 * a) - zpowOf s si hsi (2 * b)) := by
  have key : ∀ {a b : ℤ}, b < a →
      IsUnit (zpowOf s si hsi (2 * a) - zpowOf s si hsi (2 * b)) := by
    intro a b hab
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ a - b by omega)
    have h1 : IsUnit (zpowOf s si hsi (2 * b)) := Units.isUnit _
    have h2 := h1.mul (hs n (by omega))
    convert h2 using 1
    rw [mul_sub, mul_one, ← pow_mul, ← zpowOf_natCast s si hsi, zpowOf_mul]
    congr 2
    push_cast; omega
  rcases lt_or_gt_of_ne hab with h | h
  · rw [← neg_sub]; exact (key h).neg
  · exact key h

section TypeOne

variable {A : Type*} [Ring A] [Algebra R A]

/-- **Type 1**: `∏_{a ∈ S} (K − q^a) = 0` for some finite set `S` of integers. -/
def IsTypeOneRing (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) A) : Prop :=
  ∃ S : Finset ℤ, aeval ρ.Kp (∏ a ∈ S, (X - C (zpowOf s si hsi (2 * a)))) = 0

lemma aeval_mul_eigen {k x : A} {c : R} (hc : k * x = c • x) (f : R[X]) :
    aeval k f * x = f.eval c • x := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => rw [map_add, add_mul, hf, hg, eval_add, add_smul]
  | monomial n a =>
    have hpow : ∀ n : ℕ, k ^ n * x = c ^ n • x := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ', mul_assoc, ih, mul_smul_comm, hc, smul_smul, pow_succ]
    rw [aeval_monomial, eval_monomial, mul_assoc, hpow, ← Algebra.smul_def, smul_smul]

/-- An element killed by `∏ (k − v_a)`, the differences of the `v_a` being units, is a sum of
eigenvectors of `k`. -/
lemma mem_span_eigen {ι : Type*} [DecidableEq ι] {v : ι → R} (k : A) (S : Finset ι)
    (hv : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → IsUnit (v a - v b)) :
    ∀ x : A, aeval k (∏ a ∈ S, (X - C (v a))) * x = 0 →
      x ∈ Submodule.span R {y : A | ∃ a ∈ S, k * y = v a • y} := by
  induction S using Finset.induction_on with
  | empty => intro x hx; rw [Finset.prod_empty, map_one, one_mul] at hx; rw [hx]; exact zero_mem _
  | insert a S ha ih =>
    intro x hx
    set p : R[X] := ∏ b ∈ S, (X - C (v b)) with hp
    rw [Finset.prod_insert ha, ← hp] at hx
    obtain ⟨u, hu⟩ : IsUnit (p.eval (v a)) := by
      rw [hp, eval_prod]
      refine (IsUnit.prod_iff (s := S)).mpr fun b hb => ?_
      rw [eval_sub, eval_X, eval_C]
      exact hv a (Finset.mem_insert_self _ _) b (Finset.mem_insert_of_mem hb)
        (by rintro rfl; exact ha hb)
    obtain ⟨g, hg⟩ : (X - C (v a)) ∣ p - C (p.eval (v a)) := 
      dvd_iff_isRoot.mpr (by rw [IsRoot.def, eval_sub, eval_C, sub_self])
    have h1 : aeval k p * x ∈
        Submodule.span R {y : A | ∃ b ∈ insert a S, k * y = v b • y} := by
      refine Submodule.subset_span ⟨a, Finset.mem_insert_self _ _, ?_⟩
      rw [map_mul, map_sub, aeval_X, aeval_C, mul_assoc, sub_mul, ← Algebra.smul_def,
        sub_eq_zero] at hx
      exact hx
    have h2 : aeval k ((X - C (v a)) * g) * x ∈
        Submodule.span R {y : A | ∃ b ∈ insert a S, k * y = v b • y} := by
      refine Submodule.span_mono ?_ (ih (fun b hb c hc => hv b (Finset.mem_insert_of_mem hb) c
        (Finset.mem_insert_of_mem hc)) _ ?_)
      · rintro y ⟨b, hb, hy⟩
        exact ⟨b, Finset.mem_insert_of_mem hb, hy⟩
      · rw [← mul_assoc, ← map_mul, show p * ((X - C (v a)) * g) = g * ((X - C (v a)) * p) by ring,
          map_mul, mul_assoc, hx, mul_zero]
    have h3 : p.eval (v a) • x = aeval k p * x - aeval k ((X - C (v a)) * g) * x := by
      rw [← sub_mul, ← map_sub, ← hg, sub_sub_cancel, aeval_C, Algebra.smul_def]
    have h4 : x = ((u⁻¹ : Rˣ) : R) • (p.eval (v a) • x) := by
      rw [← hu, smul_smul, Units.inv_mul, one_smul]
    rw [h4, h3]
    exact Submodule.smul_mem _ _ (sub_mem h1 h2)

/-- **A representation of type 1 is a weight representation**, over any commutative ring in which
every `qⁿ − 1` is a unit. -/
theorem exists_wtRep_of_typeOne (hs : UnitGeneric s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) A) (h1 : IsTypeOneRing hsi ρ) :
    ∃ ρ' : WtRep hsi A, ρ'.toRepIn = ρ := by
  obtain ⟨S, hS⟩ := h1
  set v : ℤ → R := fun a => zpowOf s si hsi (2 * a)
  have hv : ∀ a b, a ≠ b → IsUnit (v a - v b) := fun a b h => hs.zpow_sub hsi h
  have hspan : (1 : A) ∈ Submodule.span R {y : A | ∃ a ∈ S, ρ.Kp * y = v a • y} :=
    mem_span_eigen ρ.Kp S (fun a _ b _ => hv a b) 1 (by rw [mul_one]; exact hS)
  have hext : ∀ {Y Z : A}, (∀ c x, ρ.Kp * x = v c • x → Y * x = Z * x) → Y = Z := by
    intro Y Z h
    have h2 : ∀ x ∈ Submodule.span R {y : A | ∃ a ∈ S, ρ.Kp * y = v a • y}, Y * x = Z * x := by
      intro x hx
      induction hx using Submodule.span_induction with
      | mem x hx => obtain ⟨c, -, hc⟩ := hx; exact h c x hc
      | zero => rw [mul_zero, mul_zero]
      | add x y _ _ hx hy => rw [mul_add, mul_add, hx, hy]
      | smul r x _ hx => rw [mul_smul_comm, mul_smul_comm, hx]
    simpa using h2 1 hspan
  have hout : ∀ c x, ρ.Kp * x = v c • x → c ∉ S → x = 0 := by
    intro c x hc hcS
    have h3 := aeval_mul_eigen hc (∏ a ∈ S, (X - C (v a)))
    rw [hS, zero_mul, eval_prod] at h3
    obtain ⟨u, hu⟩ : IsUnit (∏ a ∈ S, (X - C (v a)).eval (v c)) := by
      refine (IsUnit.prod_iff (s := S)).mpr fun b hb => ?_
      rw [eval_sub, eval_X, eval_C]
      exact hv c b (by rintro rfl; exact hcS hb)
    rw [← hu] at h3
    calc x = ((u⁻¹ : Rˣ) : R) • ((u : R) • x) := by rw [smul_smul, Units.inv_mul, one_smul]
      _ = 0 := by rw [← h3, smul_zero]
  -- the Lagrange polynomial of `v a`
  have hf : ∀ a, ∃ f : R[X], ∀ c ∈ S, f.eval (v c) = if a = c then 1 else 0 := by
    intro a
    obtain ⟨u, hu⟩ : IsUnit (∏ b ∈ S.erase a, (v a - v b)) :=
      (IsUnit.prod_iff (s := S.erase a)).mpr fun b hb => hv a b (Finset.ne_of_mem_erase hb).symm
    refine ⟨C ((u⁻¹ : Rˣ) : R) * ∏ b ∈ S.erase a, (X - C (v b)), fun c hc => ?_⟩
    rw [eval_mul, eval_C, eval_prod]
    simp only [eval_sub, eval_X, eval_C]
    by_cases hac : a = c
    · subst hac; rw [if_pos rfl, ← hu, Units.inv_mul]
    · rw [if_neg hac, Finset.prod_eq_zero (f := fun b => v c - v b)
        (Finset.mem_erase.mpr ⟨Ne.symm hac, hc⟩) (sub_self _), mul_zero]
  choose f hf using hf
  set P : ℤ → A := fun a => aeval ρ.Kp (f a)
  have hP : ∀ a c x, ρ.Kp * x = v c • x → P a * x = if a = c then x else 0 := by
    intro a c x hc
    by_cases hcS : c ∈ S
    · rw [aeval_mul_eigen hc, hf a c hcS, ite_smul, one_smul, zero_smul]
    · rw [hout c x hc hcS, mul_zero, ite_self]
  have hE : ∀ c x, ρ.Kp * x = v c • x → ρ.Kp * (ρ.E * x) = v (c + 2) • (ρ.E * x) := by
    intro c x hc
    have h3 : ρ.Kp * ρ.E = (s ^ 2) ^ 2 • (ρ.E * ρ.Kp) := by
      rw [← smul_mul_assoc, ← ρ.KE, mul_assoc, ρ.Km_Kp, mul_one]
    rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc, hc, mul_smul_comm, smul_smul]
    congr 1
    change _ * zpowOf s si hsi (2 * c) = zpowOf s si hsi (2 * (c + 2))
    rw [show 2 * (c + 2) = ((4 : ℕ) : ℤ) + 2 * c by push_cast; ring, ← zpowOf_mul, zpowOf_natCast,
      ← pow_mul]
  have hF : ∀ c x, ρ.Kp * x = v c • x → ρ.Kp * (ρ.F * x) = v (c - 2) • (ρ.F * x) := by
    intro c x hc
    rw [← mul_assoc, ρ.Kp_F, smul_mul_assoc, mul_assoc, hc, mul_smul_comm, smul_smul]
    congr 1
    change _ * zpowOf s si hsi (2 * c) = zpowOf s si hsi (2 * (c - 2))
    rw [show 2 * (c - 2) = -((4 : ℕ) : ℤ) + 2 * c by push_cast; ring, ← zpowOf_mul,
      zpowOf_neg_natCast, ← pow_mul]
  refine ⟨{ toRepIn := ρ, S := S, P := P, P_mul := ?_, P_sum := ?_, Kp_P := ?_, E_P := ?_,
            F_P := ?_ }, rfl⟩
  · intro a b
    refine hext fun c x hc => ?_
    rw [mul_assoc, hP b c x hc]
    by_cases hb : b = c
    · subst hb
      rw [if_pos rfl]
      split_ifs with hab
      · rfl
      · rw [hP a b x hc, if_neg hab, zero_mul]
    · rw [if_neg hb, mul_zero]
      split_ifs with hab
      · subst hab; rw [hP a c x hc, if_neg hb]
      · rw [zero_mul]
  · refine hext fun c x hc => ?_
    rw [Finset.sum_mul, Finset.sum_congr rfl fun a _ => hP a c x hc, Finset.sum_ite_eq', one_mul]
    split_ifs with hcS
    · rfl
    · exact (hout c x hc hcS).symm
  · intro a
    refine hext fun c x hc => ?_
    rw [mul_assoc, smul_mul_assoc, hP a c x hc]
    split_ifs with ha
    · rw [hc, ha]
    · rw [mul_zero, smul_zero]
  · intro a
    refine hext fun c x hc => ?_
    rw [mul_assoc, mul_assoc, hP a c x hc, hP _ _ _ (hE c x hc)]
    by_cases ha : a = c
    · rw [if_pos ha, if_pos (by omega)]
    · rw [if_neg ha, if_neg (by omega), mul_zero]
  · intro a
    refine hext fun c x hc => ?_
    rw [mul_assoc, mul_assoc, hP a c x hc, hP _ _ _ (hF c x hc)]
    by_cases ha : a = c
    · rw [if_pos ha, if_pos (by omega)]
    · rw [if_neg ha, if_neg (by omega), mul_zero]

/-- Every weight representation is of type 1. No hypothesis on `q` is needed. -/
theorem WtRep.isTypeOneRing {hsi : s * si = 1} (ρ : WtRep hsi A) :
    IsTypeOneRing hsi ρ.toRepIn := by
  refine ⟨ρ.S, ?_⟩
  rw [← mul_one (aeval _ _), ← ρ.P_sum, Finset.mul_sum]
  refine Finset.sum_eq_zero fun a ha => ?_
  rw [aeval_mul_eigen (ρ.Kp_P a), eval_prod, Finset.prod_eq_zero ha (by simp), zero_smul]

end TypeOne

end QOU.Mass.QuantumSl2.Alg
