import BraidKnotOctonion.SchurWeylSeparatedRing
import BraidKnotOctonion.QuantumTensorReducible
import BraidKnotOctonion.TemperleyLiebDimCatalan
import MathlibExt.UqSl2Modules

/-!
# The multiplicity spaces of two-row shapes over a commutative ring
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.SemisimpleCriterion
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL rhoGL_σ raiseEnd lowerEnd weightEnd)
open QOU.SchurWeyl.SeparatedRing
open QOU.SchurWeyl.QuantumGL (braidEnd_apply_word)

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

/-- The tensors on which `σ_a` acts by `-q⁻¹` for `a = 0, 2, …, 2l - 2` and by `q` for `a ≥ 2l`. -/
def cupSpace (q : Rˣ) (m l : ℕ) : Submodule R (Tensor R 2 (m + 1)) where
  carrier := {x | ∀ a : Fin m,
    ((a : ℕ) < 2 * l → (a : ℕ) % 2 = 0 →
      braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x = -((q⁻¹ : Rˣ) : R) • x) ∧
    (2 * l ≤ (a : ℕ) → braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x = (q : R) • x)}
  add_mem' hx hy a := ⟨fun h1 h2 => by rw [map_add, (hx a).1 h1 h2, (hy a).1 h1 h2, smul_add],
    fun h => by rw [map_add, (hx a).2 h, (hy a).2 h, smul_add]⟩
  zero_mem' a := by simp
  smul_mem' c x hx a := ⟨fun h1 h2 => by rw [map_smul, (hx a).1 h1 h2, smul_comm],
    fun h => by rw [map_smul, (hx a).2 h, smul_comm]⟩

/-- The word `(10)^l 1…1 0…0` with `k` zeros at the end. -/
def stdWord (m l k : ℕ) : Fin (m + 1) → Fin 2 := fun i =>
  if (i : ℕ) < 2 * l then (if (i : ℕ) % 2 = 0 then 1 else 0)
  else if (i : ℕ) + k < m + 1 then 1 else 0

theorem swap_sum_lt (w : Fin (m + 1) → Fin 2) (a : Fin m) (h0 : w a.castSucc = 0)
    (h1 : w a.succ = 1) :
    ∑ k : Fin (m + 1), (k : ℕ) * ((w ∘ Equiv.swap a.castSucc a.succ) k : ℕ)
      < ∑ k : Fin (m + 1), (k : ℕ) * (w k : ℕ) := by
  have hij : a.castSucc ≠ a.succ := (Fin.castSucc_lt_succ a).ne
  zify
  rw [← sub_pos, ← Finset.sum_sub_distrib,
    Fintype.sum_eq_add a.castSucc a.succ hij (fun k hk => ?_)]
  · simp [h0, h1]
  · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hk.1 hk.2, sub_self]

/-- **A tensor in `cupSpace` is determined by its coordinates at the standard words**, modulo any
ideal. -/
theorem coord_mem (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {l : ℕ} (hl : 2 * l ≤ m + 1)
    (I : Ideal R) {x : Tensor R 2 (m + 1)} (hx : x ∈ cupSpace q m l)
    (h : ∀ k, k + 2 * l ≤ m + 1 → x (stdWord m l k) ∈ I) (w : Fin (m + 1) → Fin 2) : x w ∈ I := by
  obtain ⟨n, hn⟩ : ∃ n, ∑ k : Fin (m + 1), (k : ℕ) * (w k : ℕ) = n := ⟨_, rfl⟩
  induction n using Nat.strong_induction_on generalizing w with
  | _ n ih =>
  have hcup : ∀ a : Fin m, (a : ℕ) < 2 * l → (a : ℕ) % 2 = 0 →
      w a.castSucc = w a.succ → x w ∈ I := fun a h1 h3 hw => by
    have e := congrFun ((hx a).1 h1 h3) w
    rw [braidEnd_apply_word, if_pos hw, Pi.smul_apply, smul_eq_mul] at e
    have : ((q : R) + ((q⁻¹ : Rˣ) : R)) * x w = 0 := by linear_combination e
    rw [(h2.mul_right_eq_zero).1 this]; exact I.zero_mem
  have hswap : ∀ a : Fin m, ((a : ℕ) < 2 * l ∧ (a : ℕ) % 2 = 0 ∨ 2 * l ≤ (a : ℕ)) →
      w a.castSucc = 0 → w a.succ = 1 → x w ∈ I := fun a ha h0 h1 => by
    have hlt := swap_sum_lt w a h0 h1
    have hm := ih _ (hn ▸ hlt) (w ∘ Equiv.swap a.castSucc a.succ) rfl
    have hss : (w ∘ Equiv.swap a.castSucc a.succ) ∘ Equiv.swap a.castSucc a.succ = w := by
      funext i; simp
    have key : ∀ c : R, braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x = c • x → x w ∈ I := fun c hc => by
      have e := congrFun hc (w ∘ Equiv.swap a.castSucc a.succ)
      rw [braidEnd_apply_word, hss] at e
      simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, h0, h1] at e
      simp only [one_ne_zero, if_false, Fin.not_lt_zero, zero_add, Pi.smul_apply, smul_eq_mul] at e
      rw [e]; exact I.mul_mem_left _ hm
    rcases ha with ⟨h3, h4⟩ | h3
    · exact key _ ((hx a).1 h3 h4)
    · exact key _ ((hx a).2 h3)
  have h01 : ∀ u : Fin 2, u ≠ 0 → u = 1 := by decide
  by_cases hA : ∃ a : Fin m, ((a : ℕ) < 2 * l ∧ (a : ℕ) % 2 = 0) ∧
      ¬ (w a.castSucc = 1 ∧ w a.succ = 0)
  · obtain ⟨a, ⟨h3, h4⟩, h5⟩ := hA
    by_cases h6 : w a.castSucc = w a.succ
    · exact hcup a h3 h4 h6
    · by_cases h7 : w a.castSucc = 0
      · exact hswap a (Or.inl ⟨h3, h4⟩) h7 (h01 _ fun h8 => h6 (h7.trans h8.symm))
      · exact absurd ⟨h01 _ h7, by
          by_contra h8; exact h6 ((h01 _ h7).trans (h01 _ h8).symm)⟩ h5
  by_cases hB : ∃ a : Fin m, 2 * l ≤ (a : ℕ) ∧ w a.castSucc = 0 ∧ w a.succ = 1
  · obtain ⟨a, h3, h4, h5⟩ := hB
    exact hswap a (Or.inr h3) h4 h5
  push_neg at hA hB
  -- the word is standard
  have hz : ∀ (n : ℕ) (i j : Fin (m + 1)), (j : ℕ) = i + n → 2 * l ≤ (i : ℕ) → w i = 0 → w j = 0 := by
    intro n
    induction n with
    | zero => intro i j hj _ hi; rwa [show j = i from Fin.ext (by simpa using hj)]
    | succ n ihn =>
      intro i j hj hi hw
      have hjl := j.isLt
      have h3 := ihn i ⟨i + n, by omega⟩ rfl hi hw
      have h4 := hB ⟨i + n, by omega⟩ (by simp; omega) h3
      by_contra h5
      exact h4 (by rw [show Fin.succ ⟨(i : ℕ) + n, by omega⟩ = j from Fin.ext (by simp; omega)]
                   exact h01 _ h5)
  have hex : ∃ k, 2 * l + k ≤ m + 1 ∧ ∀ i : Fin (m + 1), 2 * l + k ≤ (i : ℕ) → w i = 0 :=
    ⟨m + 1 - 2 * l, by omega, fun i hi => absurd i.isLt (by omega)⟩
  let k := Nat.find hex
  obtain ⟨hk1, hk2⟩ := Nat.find_spec hex
  have hw : w = stdWord m l (m + 1 - 2 * l - k) := by
    funext i
    unfold stdWord
    split_ifs with h3 h4 h5
    · have hi : (i : ℕ) < m := by omega
      exact (hA ⟨i, hi⟩ ⟨h3, h4⟩).1
    · have hi := i.isLt
      have := (hA ⟨i - 1, by omega⟩ ⟨by simp; omega, by simp; omega⟩).2
      rwa [show Fin.succ ⟨(i : ℕ) - 1, _⟩ = i from Fin.ext (by simp; omega)] at this
    · refine h01 _ fun h6 => ?_
      have := Nat.find_min' hex (m := (i : ℕ) - 2 * l) ⟨by omega, fun j hj =>
        hz ((j : ℕ) - i) i j (by omega) (by omega) h6⟩
      omega
    · exact hk2 i (by omega)
  rw [hw]
  exact h _ (by omega)

/-! ## The Temperley–Lieb generators and the Jucys–Murphy elements -/

/-- `e_a = q - σ_a`. -/
def eEnd (q : Rˣ) (a : Fin m) : Module.End R (Tensor R 2 (m + 1)) :=
  algebraMap R _ (q : R) - braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a

theorem eEnd_eq (a : Fin m) : eEnd q a = QuantumGLRing.endOf R 2 (m + 1)
    (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q)
      (QOU.MathlibExt.TemperleyLieb.e R _ QOU.MathlibExt.TemperleyLieb.adjFin a)) := by
  have h : braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a = QuantumGLRing.endOf R 2 (m + 1)
      (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q)
        (algebraMap R _ (q : R) + (-1 : R) •
          QOU.MathlibExt.TemperleyLieb.e R _ QOU.MathlibExt.TemperleyLieb.adjFin a)) := by
    rw [← QOU.MathlibExt.TemperleyLiebDimCatalan.strandBraid_eq]
    rfl
  rw [eEnd, h, map_add, map_add, map_smul, map_smul, AlgHom.commutes, AlgEquiv.commutes]
  refine LinearMap.ext fun v => ?_
  simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply]
  module

theorem eEnd_apply (a : Fin m) (x : Tensor R 2 (m + 1)) :
    eEnd q a x = (q : R) • x - braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x := rfl

theorem eEnd_adj {a b : Fin m} (h : (a : ℕ) + 1 = b ∨ (b : ℕ) + 1 = a) (x : Tensor R 2 (m + 1)) :
    eEnd q a (eEnd q b (eEnd q a x)) = eEnd q a x := by
  have e := QOU.MathlibExt.TemperleyLieb.e_adjacent_fin
    (δ := (q : R) + ((q⁻¹ : Rˣ) : R)) h
  have e' := congrArg (fun y => QuantumGLRing.endOf R 2 (m + 1)
    (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q) y) x) e
  simp only [map_mul, ← eEnd_eq] at e'
  exact e'

/-- The image of `σ_a - q` is killed by `σ_a + q⁻¹`. -/
theorem braidEnd_eEnd (a : Fin m) (x : Tensor R 2 (m + 1)) :
    braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (eEnd q a x) = -((q⁻¹ : Rˣ) : R) • eEnd q a x := by
  have e := QOU.MathlibExt.TemperleyLieb.e_sq_fin (δ := (q : R) + ((q⁻¹ : Rˣ) : R)) a
  have e' := congrArg (fun y => QuantumGLRing.endOf R 2 (m + 1)
    (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q) y) x) e
  simp only [map_mul, ← eEnd_eq, AlgHom.commutes, AlgEquiv.commutes] at e'
  have e2 : eEnd q a (eEnd q a x) = ((q : R) + ((q⁻¹ : Rˣ) : R)) • eEnd q a x := e'
  rw [eEnd_apply a (eEnd q a x)] at e2
  have : braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (eEnd q a x)
      = (q : R) • eEnd q a x - ((q : R) + ((q⁻¹ : Rˣ) : R)) • eEnd q a x := by
    rw [← e2]; abel
  rw [this]; module

/-- Sliding a cup: if `σ_a x = -q⁻¹ x` and `y = e_b x` with `b = a + 1`, then `σ_a σ_b x = -q y`
and `σ_b σ_a y = -q x`. -/
theorem slide (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {a b : Fin m} (h : (a : ℕ) + 1 = b)
    {x : Tensor R 2 (m + 1)}
    (hx : braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x = -((q⁻¹ : Rˣ) : R) • x) :
    braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) b x)
        = -(q : R) • eEnd q b x ∧
      braidEnd (q : R) ((q⁻¹ : Rˣ) : R) b (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (eEnd q b x))
        = -(q : R) • x := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h1 : eEnd q a x = ((q : R) + ((q⁻¹ : Rˣ) : R)) • x := by
    rw [eEnd_apply, hx]; module
  have h3 : eEnd q a (eEnd q b x) = x := by
    have e := eEnd_adj (q := q) (Or.inl h) x
    rw [h1, map_smul, map_smul] at e
    exact h2.smul_left_cancel.1 e
  have h4 : braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (eEnd q b x) = (q : R) • eEnd q b x - x := by
    rw [eq_sub_iff_add_eq', ← eq_sub_iff_add_eq, ← eEnd_apply, h3]
  have h5 : braidEnd (q : R) ((q⁻¹ : Rˣ) : R) b x = (q : R) • x - eEnd q b x := by
    rw [eEnd_apply]; abel
  constructor
  · rw [h5, map_sub, map_smul, hx, h4, smul_smul, mul_neg, hq]; module
  · rw [h4, map_sub, map_smul, braidEnd_eEnd, h5, smul_smul, mul_neg, hq]; module

theorem braidEnd_comm {a b : Fin m} (h : (a : ℕ) + 2 ≤ b ∨ (b : ℕ) + 2 ≤ a)
    (x : Tensor R 2 (m + 1)) :
    braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (eEnd q b x)
      = eEnd q b (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x) := by
  have e := QOU.MathlibExt.TemperleyLieb.e_commute_fin
    (δ := (q : R) + ((q⁻¹ : Rˣ) : R)) h
  have e' := congrArg (fun y => QuantumGLRing.endOf R 2 (m + 1)
    (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q) y) x) e
  simp only [map_mul, ← eEnd_eq] at e'
  have e2 : eEnd q a (eEnd q b x) = eEnd q b (eEnd q a x) := e'
  rw [eEnd_apply a (eEnd q b x), eEnd_apply a x, map_sub, map_smul] at e2
  exact sub_right_injective e2

/-- The Jucys–Murphy element of strand `2j` is `q^{2j}` on tensors with cups on the first `2j`
strands. -/
theorem jm_cups (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) : ∀ (j : ℕ), 2 * j ≤ m →
    ∀ x : Tensor R 2 (m + 1), (∀ a : Fin m, (a : ℕ) < 2 * j → (a : ℕ) % 2 = 0 →
      braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x = -((q⁻¹ : Rˣ) : R) • x) →
    act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m (2 * j)) x = qpow2 q j • x := by
  intro j
  induction j with
  | zero => intro _ x _; rw [Nat.mul_zero, qJM_zero, map_one]; simp [qpow2]
  | succ j ih =>
    intro hj x hx
    have ha : 2 * j < m := by omega
    have hb : 2 * j + 1 < m := by omega
    obtain ⟨s1, s2⟩ := slide h2 (a := ⟨2 * j, ha⟩) (b := ⟨2 * j + 1, hb⟩) rfl
      (hx ⟨2 * j, ha⟩ (by simp) (by simp))
    have hy := ih (by omega) (eEnd q ⟨2 * j + 1, hb⟩ x) fun a h3 h4 => by
      rw [braidEnd_comm (Or.inl (by simp; omega)), hx a (by omega) h4, map_smul]
    have hσ : ∀ a : Fin m, act 2 m q (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a)
        = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a := fun a => by rw [act, rhoGL_σ]
    rw [show 2 * (j + 1) = 2 * j + 1 + 1 by ring, qJM_succ R _ _ m hb, qJM_succ R _ _ m ha]
    simp only [map_mul, hσ, Module.End.mul_apply]
    rw [s1]
    simp only [map_smul, hy]
    rw [s2, smul_smul, smul_smul]
    congr 1
    push_cast
    rw [qpow2_add, qpow2_one]; ring

/-- The contents of the row-reading tableau `1 3 5 … / 2 4 6 …` with `l` columns of height two. -/
def colContent (l k : ℕ) : ℤ :=
  if k < 2 * l then (if k % 2 = 0 then (k / 2 : ℕ) else ((k / 2 : ℕ) : ℤ) - 1) else (k : ℤ) - l

/-- **The Jucys–Murphy elements are scalars on `cupSpace`.** -/
theorem jm_cupSpace (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {l : ℕ}
    {x : Tensor R 2 (m + 1)} (hx : x ∈ cupSpace q m l) : ∀ k, k ≤ m →
    act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m k) x = qpow2 q (colContent l k) • x := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hσ : ∀ a : Fin m, act 2 m q (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a := fun a => by rw [act, rhoGL_σ]
  have hc : ∀ j, 2 * j ≤ m → j ≤ l →
      act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m (2 * j)) x = qpow2 q j • x := fun j hj hjl =>
    jm_cups h2 j hj x fun a h3 h4 => (hx a).1 (by omega) h4
  have ht : ∀ n, 2 * l + n ≤ m →
      act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m (2 * l + n)) x = qpow2 q ((l : ℤ) + n) • x := by
    intro n
    induction n with
    | zero => intro h; simpa using hc l h le_rfl
    | succ n ih =>
      intro h
      have hn : 2 * l + n < m := by omega
      have hs := (hx ⟨2 * l + n, hn⟩).2 (by simp)
      rw [show 2 * l + (n + 1) = 2 * l + n + 1 by ring, qJM_succ R _ _ m hn]
      simp only [map_mul, hσ, Module.End.mul_apply]
      rw [hs, map_smul, ih (by omega), map_smul, map_smul, hs, smul_smul, smul_smul]
      congr 1
      push_cast
      rw [← add_assoc, qpow2_add q ((l : ℤ) + n) 1, qpow2_one]; ring
  intro k hk
  unfold colContent
  split_ifs with h3 h4
  · have := hc (k / 2) (by omega) (by omega)
    rwa [show 2 * (k / 2) = k by omega] at this
  · obtain ⟨j, rfl⟩ : ∃ j, k = 2 * j + 1 := ⟨k / 2, by omega⟩
    have hj : 2 * j < m := by omega
    have hs := (hx ⟨2 * j, hj⟩).1 (by simp; omega) (by simp)
    rw [qJM_succ R _ _ m hj]
    simp only [map_mul, hσ, Module.End.mul_apply]
    rw [hs, map_smul, hc j (by omega) (by omega), map_smul, map_smul, hs, smul_smul, smul_smul]
    congr 1
    rw [show (2 * j + 1) / 2 = j by omega]
    have e : qpow2 q (j : ℤ) = qpow2 q ((j : ℤ) - 1) * ((q : R) * q) := by
      rw [← qpow2_one, ← qpow2_add]; congr 1; ring
    rw [e]
    linear_combination qpow2 q ((j : ℤ) - 1) * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * hq
  · have := ht (k - 2 * l) (by omega)
    rw [show 2 * l + (k - 2 * l) = k by omega] at this
    rw [this]; congr 2; push_cast [show 2 * l ≤ k by omega]; ring

/-! ## The multiplicity space of a two-row shape is `cupSpace` -/

/-- The cell of entry `k` in the tableau `0 2 4 … / 1 3 5 …` with `l` columns of height two. -/
def cupCell (l k : ℕ) : ℕ × ℕ := if k < 2 * l then (k % 2, k / 2) else (0, k - l)

theorem cont_cupCell (l k : ℕ) : cont (cupCell l k) = colContent l k := by
  unfold cupCell colContent cont
  split_ifs with h1 h2
  · simp [h2]
  · have : k % 2 = 1 := by omega
    simp [this]
  · simp only; omega

/-- The cells of a shape with rows of lengths `l + d` and `l`. -/
structure TwoRows (μ : YoungDiagram) (m l d : ℕ) : Prop where
  mem : ∀ c : ℕ × ℕ, c ∈ μ.cells ↔ c.1 = 0 ∧ c.2 < l + d ∨ c.1 = 1 ∧ c.2 < l
  card : 2 * l + d = m + 1

variable {μ : YoungDiagram} {l d : ℕ}

theorem TwoRows.le (h : TwoRows μ m l d) : 2 * l ≤ m + 1 := by have := h.card; omega

/-- The tableau with cells `cupCell`. -/
def cupTab (h : TwoRows μ m l d) : SeminormalGeneral.SYT μ (m + 1) :=
  ⟨fun k => ⟨cupCell l k, (h.mem _).2 (by
      have := k.isLt; have := h.card
      unfold cupCell; split_ifs with h1
      · rcases Nat.mod_two_eq_zero_or_one (k : ℕ) with h2 | h2
        · exact Or.inl ⟨h2, by simp only; omega⟩
        · exact Or.inr ⟨h2, by simp only; omega⟩
      · exact Or.inl ⟨rfl, by simp only; omega⟩)⟩, by
    have hc := h.card
    refine ⟨fun c => ?_, fun k j h1 h2 => ?_⟩
    · obtain ⟨⟨r, s⟩, hrs⟩ := c
      rcases (h.mem _).1 hrs with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · simp only at h1 h2
        subst h1
        by_cases h3 : s < l
        · refine ⟨⟨2 * s, by omega⟩, Subtype.ext ?_⟩
          simp only [cupCell, if_pos (show 2 * s < 2 * l by omega)]
          exact Prod.ext (by simp) (by simp)
        · refine ⟨⟨s + l, by omega⟩, Subtype.ext ?_⟩
          simp only [cupCell, if_neg (show ¬ s + l < 2 * l by omega)]
          exact Prod.ext rfl (by simp)
      · simp only at h1 h2
        subst h1
        refine ⟨⟨2 * s + 1, by omega⟩, Subtype.ext ?_⟩
        simp only [cupCell, if_pos (show 2 * s + 1 < 2 * l by omega)]
        exact Prod.ext (by simp only; omega) (by simp only; omega)
    · refine Fin.le_iff_val_le_val.2 ?_
      simp only [cupCell] at h1 h2
      split_ifs at h1 h2 <;> simp only at h1 h2 <;> omega⟩

theorem cupTab_apply (h : TwoRows μ m l d) (k : Fin (m + 1)) :
    ((cupTab h).1 k).1 = cupCell l k := rfl

theorem wed_σ (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1))
    (S T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (a : Fin m) :
    wed h (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a) lam S T
      = gen (partitionShape lam) (hoefsmitScalars q fun x => Ring.inverse (qpow2 q x - 1))
          a.castSucc a.succ (Pi.single T 1) S := by
  rw [wed_apply, rep_σ, genLin_apply]

/-- If the entries `a, a + 1` of `T` are next to each other in a row or a column, `σ_a` multiplies
the vector of `T` by the diagonal entry. -/
theorem braidEnd_E_of_not_swap (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1))
    (T b : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (a : Fin m)
    (hs : ¬ IsStd (partitionShape lam) (m + 1) (T.1 ∘ Equiv.swap a.castSucc a.succ))
    (x : Tensor R 2 (m + 1)) :
    braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (Module.SplitIsotypic.E (wed h) (act 2 m q) lam T b x)
      = aR q (fun x => Ring.inverse (qpow2 q x - 1)) (rho T.1 a.castSucc a.succ) •
        Module.SplitIsotypic.E (wed h) (act 2 m q) lam T b x := by
  have e := Module.SplitIsotypic.rep_E (wed h) (act 2 m q)
    (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a) lam T b x
  rw [act, rhoGL_σ] at e
  refine e.trans ?_
  rw [Finset.sum_eq_single T]
  · rw [wed_σ]; unfold gen; rw [Pi.single_eq_same, mul_one, dif_neg hs, add_zero]; rfl
  · intro S _ hS
    rw [wed_σ]; unfold gen; rw [Pi.single_eq_of_ne hS, mul_zero, zero_add]
    split_ifs with hs'
    · have hST : (⟨_, hs'⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) ≠ T := by
        intro hST
        have h1 : T.1 = S.1 ∘ Equiv.swap a.castSucc a.succ := by rw [← hST]
        exact hs (by rw [h1, comp_swap_swap]; exact S.2)
      rw [Pi.single_eq_of_ne hST, mul_zero, zero_smul]
    · rw [zero_smul]
  · exact fun hn => absurd (Finset.mem_univ _) hn

theorem isUnit_qpow2_one (h : SeparatedUpTo (R := R) q (m + 1)) :
    IsUnit (qpow2 q 1 - 1 : R) := h 1 (by decide) (by simp)

theorem isUnit_qpow2_neg_one (h : SeparatedUpTo (R := R) q (m + 1)) :
    IsUnit (qpow2 q (-1) - 1 : R) := h (-1) (by decide) (by simp)

/-- The vectors of the tableau `cupTab` lie in `cupSpace`. -/
theorem E_mem_cupSpace (h : SeparatedUpTo (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hT : TwoRows (partitionShape lam) m l d)
    (b : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (x : Tensor R 2 (m + 1)) :
    Module.SplitIsotypic.E (wed h) (act 2 m q) lam (cupTab hT) b x ∈ cupSpace q m l := by
  intro a
  have ha := a.isLt
  have hrho : rho (cupTab hT).1 a.castSucc a.succ = colContent l (a + 1) - colContent l a := by
    unfold rho; rw [cupTab_apply, cupTab_apply, cont_cupCell, cont_cupCell]; simp
  constructor
  · intro h1 h3
    have hr : rho (cupTab hT).1 a.castSucc a.succ = -1 := by
      rw [hrho]; unfold colContent
      rw [if_pos (by omega), if_pos h1, if_neg (by omega), if_pos h3]; omega
    rw [braidEnd_E_of_not_swap h lam _ b a (fun hs =>
        (SeminormalBridge.rho_ne_of_isStd_swap (cupTab hT).2 (by simp) hs).2.2.2 hr) x, hr,
      aR_neg_one q (Ring.mul_inverse_cancel _ (isUnit_qpow2_one h))
        (Ring.mul_inverse_cancel _ (isUnit_qpow2_neg_one h))]
  · intro h1
    have hr : rho (cupTab hT).1 a.castSucc a.succ = 1 := by
      rw [hrho]; unfold colContent
      rw [if_neg (by omega), if_neg (by omega)]; push_cast; ring
    rw [braidEnd_E_of_not_swap h lam _ b a (fun hs =>
        (SeminormalBridge.rho_ne_of_isStd_swap (cupTab hT).2 (by simp) hs).2.2.1 hr) x, hr,
      aR_one q (Ring.mul_inverse_cancel _ (isUnit_qpow2_one h))]

theorem isUnit_two (h : SeparatedUpTo (R := R) q (m + 1)) (hm : 1 ≤ m) :
    IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  have h2 := h 2 (by decide) (by simp; omega)
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have e : (qpow2 q 2 - 1 : R)
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) * ((q : R) * (qpow2 q 1 - 1)) := by
    rw [show (2 : ℤ) = 1 + 1 by norm_num, qpow2_add, qpow2_one]
    linear_combination (-((q : R) * q - 1)) * hq
  exact isUnit_of_mul_isUnit_left (e ▸ h2)

/-- **`cupSpace` is the multiplicity space `M_λ`**: the idempotent of `cupTab` fixes it. -/
theorem E_cupTab_eq_self (h : SeparatedUpTo (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hT : TwoRows (partitionShape lam) m l d) {x : Tensor R 2 (m + 1)}
    (hx : x ∈ cupSpace q m l) :
    Module.SplitIsotypic.E (wed h) (act 2 m q) lam (cupTab hT) (cupTab hT) x = x := by
  have hE : ∀ (nu : Nat.Partition (m + 1)) (T : SeminormalGeneral.SYT (partitionShape nu) (m + 1)),
      (⟨nu, T⟩ : Σ nu, SeminormalGeneral.SYT (partitionShape nu) (m + 1)) ≠ ⟨lam, cupTab hT⟩ →
      Module.SplitIsotypic.E (wed h) (act 2 m q) nu T T x = 0 := by
    intro nu T hne
    obtain ⟨k0, hk0⟩ := exists_cell_ne (partitionShape_injective (n := m + 1)) hne
    obtain ⟨k, hk1, hk2⟩ := exists_cont_ne T.2 (cupTab hT).2 ⟨k0, hk0⟩
    have hu := h _ hk1 hk2
    have hkm : (k : ℕ) ≤ m := by have := k.isLt; omega
    have hJ : ∀ (rho' : Nat.Partition (m + 1))
        (S : SeminormalGeneral.SYT (partitionShape rho') (m + 1)) (y : Tensor R 2 (m + 1)),
        act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m k)
          (Module.SplitIsotypic.E (wed h) (act 2 m q) rho' S S y)
        = qpow2 q (cont (S.1 k).1) • Module.SplitIsotypic.E (wed h) (act 2 m q) rho' S S y := by
      intro rho' S y
      rw [Module.SplitIsotypic.rep_E, Finset.sum_eq_single S]
      · rw [wed_apply, rep_qJM h _ k k.isLt, Pi.single_eq_same, mul_one]
      · intro U _ hU
        rw [wed_apply, rep_qJM h _ k k.isLt, Pi.single_eq_of_ne hU, mul_zero, zero_smul]
      · exact fun hn => absurd (Finset.mem_univ _) hn
    have hm : m ≠ 0 ∨ m = 0 := (ne_or_eq m 0)
    have e1 : act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m k) x
        = qpow2 q (cont ((cupTab hT).1 k).1) • x := by
      rw [cupTab_apply, cont_cupCell]
      rcases hm with hm | rfl
      · exact jm_cupSpace (isUnit_two h (by omega)) hx k hkm
      · have : (k : ℕ) = 0 := by omega
        have hl : l = 0 := by have := hT.card; omega
        rw [this, hl, qJM_zero, map_one]; simp [colContent, qpow2]
    -- apply the idempotent of `T` to both expansions
    have hcomm : Module.SplitIsotypic.E (wed h) (act 2 m q) nu T T
          (act 2 m q (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m k) x)
        = qpow2 q (cont (T.1 k).1) • Module.SplitIsotypic.E (wed h) (act 2 m q) nu T T x := by
      conv_lhs => rw [← Module.SplitIsotypic.sum_E_diag (wed h) (act 2 m q) x]
      simp only [map_sum, hJ, map_smul]
      rw [Finset.sum_eq_single nu, Finset.sum_eq_single T, Module.SplitIsotypic.E_E_same]
      · intro U _ hU
        rw [Module.SplitIsotypic.E_E_of_ne (wed h) (act 2 m q) nu T T U U hU.symm, smul_zero]
      · exact fun hn => absurd (Finset.mem_univ _) hn
      · intro rho' _ hr
        refine Finset.sum_eq_zero fun U _ => ?_
        rw [Module.SplitIsotypic.E_E_of_ne_block _ _ hr.symm, smul_zero]
      · exact fun hn => absurd (Finset.mem_univ _) hn
    rw [e1, map_smul] at hcomm
    set y := Module.SplitIsotypic.E (wed h) (act 2 m q) nu T T x
    have e2 : (qpow2 q (cont ((cupTab hT).1 k).1) *
        (qpow2 q (cont (T.1 k).1 - cont ((cupTab hT).1 k).1) - 1)) • y = 0 := by
      rw [mul_sub, ← qpow2_add, mul_one, sub_smul, hcomm]
      rw [show cont ((cupTab hT).1 k).1 + (cont (T.1 k).1 - cont ((cupTab hT).1 k).1)
        = cont (T.1 k).1 by ring, sub_self]
    have hu2 : IsUnit (qpow2 q (cont ((cupTab hT).1 k).1) : R) := Units.isUnit _
    exact (hu2.mul hu).smul_eq_zero.1 e2
  conv_rhs => rw [← Module.SplitIsotypic.sum_E_diag (wed h) (act 2 m q) x]
  rw [Finset.sum_eq_single lam, Finset.sum_eq_single (cupTab hT)]
  · intro T _ hT'
    exact hE lam T fun e => hT' (by simpa using e)
  · exact fun hn => absurd (Finset.mem_univ _) hn
  · intro nu _ hn
    exact Finset.sum_eq_zero fun T _ => hE nu T fun e => hn (congrArg Sigma.fst e)
  · exact fun hn => absurd (Finset.mem_univ _) hn

/-- **`M_λ = cupSpace`** for a shape with rows `l + d` and `l`. -/
theorem range_E_cupTab (h : SeparatedUpTo (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hT : TwoRows (partitionShape lam) m l d) :
    LinearMap.range (Module.SplitIsotypic.E (wed h) (act 2 m q) lam (cupTab hT) (cupTab hT))
      = cupSpace q m l := by
  refine le_antisymm ?_ fun x hx => ⟨x, E_cupTab_eq_self h hT hx⟩
  rintro _ ⟨x, rfl⟩
  exact E_mem_cupSpace h hT _ x

/-! ## A weight basis of `cupSpace` -/

/-- An operator that commutes with every `σ_a` preserves `cupSpace`. -/
theorem mem_cupSpace_of_commute {Y : Module.End R (Tensor R 2 (m + 1))}
    (hY : ∀ (a : Fin m) x, Y (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (Y x)) {l : ℕ} {x : Tensor R 2 (m + 1)}
    (hx : x ∈ cupSpace q m l) : Y x ∈ cupSpace q m l := fun a =>
  ⟨fun h1 h2 => by rw [← hY, (hx a).1 h1 h2, map_smul],
    fun h => by rw [← hY, (hx a).2 h, map_smul]⟩

open QuantumWeight QuantumWeight.QWt in
theorem comm_P (ν : Fin 1 → ℤ) (a : Fin m) (x : Tensor R 2 (m + 1)) :
    (tens 1 q (m + 1)).P ν (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a ((tens 1 q (m + 1)).P ν x) := by
  rcases tens_P_eq q (m + 1) ν with ⟨μ, -, h⟩ | h
  · rw [h]
    have := QuantumGLRing.rhoGL_mem_commutant (d := 2) (q : R) ((q⁻¹ : Rˣ) : R)
      (Units.mul_inv q) m (Hecke.σ R _ _ m a) (weightEnd μ) (Or.inr (Or.inr ⟨μ, rfl⟩))
    rw [rhoGL_σ] at this
    exact (LinearMap.congr_fun this x).symm
  · rw [h]; simp

open QuantumWeight QuantumWeight.QWt in
theorem comm_E (a : Fin m) (x : Tensor R 2 (m + 1)) :
    (tens 1 q (m + 1)).E 0 (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a ((tens 1 q (m + 1)).E 0 x) := by
  have := QuantumGLRing.rhoGL_commute_raise (d := 2) (q : R) ((q⁻¹ : Rˣ) : R)
    (Units.mul_inv q) m (i := 0) (j := 1) rfl (Hecke.σ R _ _ m a)
  rw [rhoGL_σ] at this
  rw [tens_E]
  exact (LinearMap.congr_fun this x).symm

open QuantumWeight QuantumWeight.QWt in
theorem comm_F (a : Fin m) (x : Tensor R 2 (m + 1)) :
    (tens 1 q (m + 1)).F 0 (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a x)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a ((tens 1 q (m + 1)).F 0 x) := by
  have := QuantumGLRing.rhoGL_commute_lower (d := 2) (q : R) ((q⁻¹ : Rˣ) : R)
    (Units.mul_inv q) m (i := 0) (j := 1) rfl (Hecke.σ R _ _ m a)
  rw [rhoGL_σ] at this
  have hK : ∀ y, (tens 1 q (m + 1)).Kz 0 (-1) (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a y)
      = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a ((tens 1 q (m + 1)).Kz 0 (-1) y) := fun y => by
    simp only [Kz, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul, comm_P]
  rw [tens_F]
  simp only [LinearMap.smul_apply, Module.End.mul_apply, hK, map_smul]
  congr 1
  exact (LinearMap.congr_fun this _).symm

/-- The operator `e_0 e_2 ⋯ e_{2j-2}` applied to a basis tensor. -/
def cupVec (q : Rˣ) (m : ℕ) (w : Fin (m + 1) → Fin 2) : ℕ → Tensor R 2 (m + 1)
  | 0 => Pi.single w 1
  | j + 1 => if h : 2 * j < m then eEnd q ⟨2 * j, h⟩ (cupVec q m w j) else cupVec q m w j

theorem eEnd_apply_word (a : Fin m) (x : Tensor R 2 (m + 1)) (w : Fin (m + 1) → Fin 2)
    (h1 : w a.castSucc = 1) (h0 : w a.succ = 0) :
    eEnd q a x w = (q : R) * x w - x (w ∘ Equiv.swap a.castSucc a.succ) := by
  rw [eEnd_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, braidEnd_apply_word, h1, h0]
  simp

theorem eEnd_apply_eq_zero (a : Fin m) (x : Tensor R 2 (m + 1)) (w : Fin (m + 1) → Fin 2)
    (h1 : x w = 0) (h2 : x (w ∘ Equiv.swap a.castSucc a.succ) = 0) : eEnd q a x w = 0 := by
  rw [eEnd_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, braidEnd_apply_word, h1, h2]
  simp

theorem cupVec_apply_of_ne (w : Fin (m + 1) → Fin 2) : ∀ (j : ℕ) (u : Fin (m + 1) → Fin 2),
    (∃ i : Fin (m + 1), 2 * j ≤ (i : ℕ) ∧ u i ≠ w i) → cupVec q m w j u = (0 : R)
  | 0, u, ⟨i, _, hi⟩ => Pi.single_eq_of_ne (fun h => hi (by rw [h])) _
  | j + 1, u, ⟨i, hij, hi⟩ => by
    unfold cupVec
    split_ifs with h
    · refine eEnd_apply_eq_zero _ _ _ (cupVec_apply_of_ne w j u ⟨i, by omega, hi⟩)
        (cupVec_apply_of_ne w j _ ⟨i, by omega, ?_⟩)
      rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne]
      · exact hi
      · intro e; rw [e] at hij; simp at hij
      · intro e; rw [e] at hij; simp at hij; omega
    · exact cupVec_apply_of_ne w j u ⟨i, by omega, hi⟩

theorem cupVec_apply_self {l : ℕ} (hl : 2 * l ≤ m + 1) : ∀ j, j ≤ l →
    cupVec q m (stdWord m l 0) j (stdWord m l 0) = ((q : R)) ^ j
  | 0, _ => by simp [cupVec]
  | j + 1, hj => by
    have h : 2 * j < m := by omega
    have h1 : stdWord m l 0 (Fin.castSucc ⟨2 * j, h⟩) = 1 := by
      simp only [stdWord, Fin.coe_castSucc]
      rw [if_pos (by omega), if_pos (by omega)]
    have h0 : stdWord m l 0 (Fin.succ ⟨2 * j, h⟩) = 0 := by
      simp only [stdWord, Fin.val_succ]
      rw [if_pos (by omega), if_neg (by omega)]
    rw [cupVec, dif_pos h, eEnd_apply_word _ _ _ h1 h0, cupVec_apply_self hl j (by omega),
      cupVec_apply_of_ne _ j _ ⟨Fin.castSucc ⟨2 * j, h⟩, by simp, ?_⟩, sub_zero, pow_succ']
    rw [Function.comp_apply, Equiv.swap_apply_left, h0, h1]; decide

theorem cupVec_mem {l : ℕ} (hl : 2 * l ≤ m + 1) :
    cupVec q m (stdWord m l 0) l ∈ cupSpace (R := R) q m l := by
  have hcup : ∀ j, j ≤ l → ∀ a : Fin m, (a : ℕ) < 2 * j → (a : ℕ) % 2 = 0 →
      braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (cupVec q m (stdWord m l 0) j)
        = -((q⁻¹ : Rˣ) : R) • cupVec q m (stdWord m l 0) j := by
    intro j
    induction j with
    | zero => intro _ a h; omega
    | succ j ih =>
      intro hj a h1 h2
      have h : 2 * j < m := by omega
      rw [cupVec, dif_pos h]
      rcases Nat.lt_or_ge (a : ℕ) (2 * j) with h3 | h3
      · rw [braidEnd_comm (Or.inl (by simp; omega)), ih (by omega) a h3 h2, map_smul]
      · obtain rfl : a = ⟨2 * j, h⟩ := Fin.ext (by simp; omega)
        exact braidEnd_eEnd _ _
  have htail : ∀ j, j ≤ l → ∀ a : Fin m, 2 * l ≤ (a : ℕ) →
      braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (cupVec q m (stdWord m l 0) j)
        = (q : R) • cupVec q m (stdWord m l 0) j := by
    intro j
    induction j with
    | zero =>
      intro _ a ha
      have h1 : stdWord m l 0 a.castSucc = 1 := by
        have := a.isLt
        simp only [stdWord, Fin.coe_castSucc]; rw [if_neg (by omega), if_pos (by omega)]
      have h2 : stdWord m l 0 a.succ = 1 := by
        have := a.isLt
        simp only [stdWord, Fin.val_succ]; rw [if_neg (by omega), if_pos (by omega)]
      funext u
      rw [braidEnd_apply_word, Pi.smul_apply, smul_eq_mul]
      split_ifs with h3 h4
      · rfl
      · have e1 : u ≠ stdWord m l 0 := fun e => h3 (by rw [e, h1, h2])
        have e2 : u ∘ Equiv.swap a.castSucc a.succ ≠ stdWord m l 0 := fun e => h3 (by
          have e3 := congrFun e a.castSucc
          have e4 := congrFun e a.succ
          simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, h1, h2]
            at e3 e4
          rw [e3, e4])
        simp only [cupVec, Pi.single_eq_of_ne e1, Pi.single_eq_of_ne e2]; ring
      · have e1 : u ≠ stdWord m l 0 := fun e => h3 (by rw [e, h1, h2])
        have e2 : u ∘ Equiv.swap a.castSucc a.succ ≠ stdWord m l 0 := fun e => h3 (by
          have e3 := congrFun e a.castSucc
          have e4 := congrFun e a.succ
          simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, h1, h2]
            at e3 e4
          rw [e3, e4])
        simp only [cupVec, Pi.single_eq_of_ne e1, Pi.single_eq_of_ne e2]; ring
    | succ j ih =>
      intro hj a ha
      have h : 2 * j < m := by omega
      rw [cupVec, dif_pos h, braidEnd_comm (Or.inr (by simp; omega)), ih (by omega) a ha, map_smul]
  exact fun a => ⟨hcup l le_rfl a, htail l le_rfl a⟩

/-! ## The weight vectors `F^k v` -/

open QuantumWeight QuantumWeight.QWt

/-- The number of ones minus the number of zeros in the standard word `k` is `d - 2k`. -/
theorem slWt_stdWord {l d k : ℕ} (hc : 2 * l + d = m + 1) (hk : k ≤ d) :
    slWt (QuantumGL.content (stdWord m l k)) 0 = (d : ℤ) - 2 * k := by
  have e : ∀ w : Fin (m + 1) → Fin 2, slWt (QuantumGL.content w) 0
      = ∑ i, (if w i = 1 then (1 : ℤ) else -1) := fun w => by
    show ((QuantumGL.content w 1 : ℕ) : ℤ) - (QuantumGL.content w 0 : ℕ) = _
    rw [QuantumGL.content_eq_sum, QuantumGL.content_eq_sum]
    push_cast
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    generalize w i = y
    fin_cases y <;> simp
  let f : ℕ → ℤ := fun i =>
    if i < 2 * l then (if i % 2 = 0 then 1 else -1) else if i + k < m + 1 then 1 else -1
  have h1 : slWt (QuantumGL.content (stdWord m l k)) 0 = ∑ i ∈ Finset.range (m + 1), f i := by
    rw [e, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [f, stdWord]
    split_ifs <;> simp_all
  have h2 : ∀ j, j ≤ l → ∑ i ∈ Finset.range (2 * j), f i = 0 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro hj
      rw [show 2 * (j + 1) = 2 * j + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ,
        ih (by omega)]
      simp only [f]
      rw [if_pos (by omega), if_pos (by omega), if_pos (by omega), if_neg (by omega)]; norm_num
  have h3 : ∀ i, i ∈ Finset.range (d - k) → f (2 * l + i) = 1 := fun i hi => by
    have := Finset.mem_range.1 hi
    simp only [f]; rw [if_neg (by omega), if_pos (by omega)]
  have h4 : ∀ i, i ∈ Finset.range k → f (2 * l + (d - k) + i) = -1 := fun i hi => by
    have := Finset.mem_range.1 hi
    simp only [f]; rw [if_neg (by omega), if_neg (by omega)]
  rw [h1, show m + 1 = 2 * l + (d - k) + k by omega, Finset.sum_range_add, Finset.sum_range_add,
    h2 l le_rfl, Finset.sum_congr rfl h3, Finset.sum_congr rfl h4]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  push_cast [hk]; ring

/-- `(q - q⁻¹)[z] = q^z - q^{-z}`. -/
theorem sub_mul_qIntZ (z : ℤ) : ((q : R) - ((q⁻¹ : Rˣ) : R)) * qIntZ q z
    = ((q ^ z : Rˣ) : R) - ((q ^ (-z) : Rˣ) : R) := by
  obtain ⟨n, rfl | rfl⟩ := z.eq_nat_or_neg
  · rw [qIntZ_natCast, UqSl2Mod.sub_mul_qInt]; simp
  · rw [qIntZ_neg_natCast, mul_neg, UqSl2Mod.sub_mul_qInt]; simp

theorem isUnit_sub (h : SeparatedUpTo (R := R) q (m + 1)) :
    IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
  have e : (qpow2 q 1 - 1 : R) = q * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
    rw [qpow2_one, mul_sub, Units.mul_inv]
  exact isUnit_of_mul_isUnit_right (e ▸ isUnit_qpow2_one h)

/-- `[n]` is a unit for `0 < n ≤ m + 1`. -/
theorem isUnit_qInt (h : SeparatedUpTo (R := R) q (m + 1)) {n : ℕ} (h0 : n ≠ 0) (hn : n ≤ m + 1) :
    IsUnit (UqSl2Mod.qInt q n : R) := by
  have e := UqSl2Mod.sub_mul_qInt q n
  have e2 : (qpow2 q n - 1 : R) = (q : R) ^ n * ((q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n) := by
    rw [mul_sub, ← mul_pow, ← mul_pow, Units.mul_inv, one_pow, mul_pow]
    unfold qpow2
    rw [show (2 * (n : ℤ)) = ((n + n : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
      Units.val_pow_eq_pow_val, pow_add]
  have hu := h n (by exact_mod_cast h0) (by simpa using hn)
  rw [e2, ← e] at hu
  exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right hu)

/-- The generator of `M_λ`, scaled so that its coordinate at the standard word is `1`. -/
def hwVec (q : Rˣ) (m l : ℕ) : Tensor R 2 (m + 1) :=
  ((q⁻¹ : Rˣ) : R) ^ l • cupVec q m (stdWord m l 0) l

theorem hwVec_mem (hl : 2 * l ≤ m + 1) : hwVec q m l ∈ cupSpace (R := R) q m l :=
  Submodule.smul_mem _ _ (cupVec_mem hl)

theorem hwVec_zero (hl : 2 * l ≤ m + 1) : hwVec q m l (stdWord m l 0) = (1 : R) := by
  rw [hwVec, Pi.smul_apply, smul_eq_mul, cupVec_apply_self hl l le_rfl, ← mul_pow, Units.inv_mul,
    one_pow]

theorem hwVec_pos {k : ℕ} (hk0 : 0 < k) (hk : k + 2 * l ≤ m + 1) :
    hwVec q m l (stdWord m l k) = (0 : R) := by
  rw [hwVec, Pi.smul_apply, cupVec_apply_of_ne _ _ _ ⟨⟨m, by omega⟩, by simp only; omega, ?_⟩,
    smul_zero]
  simp only [stdWord]
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]; decide

/-- `d - 2k` as a weight of `𝔰𝔩₂`. -/
def wtv (d k : ℕ) : Fin 1 → ℤ := fun _ => (d : ℤ) - 2 * k

/-- **A tensor of `cupSpace` of weight `d - 2k`** has only the coordinate `k`. -/
theorem coord_of_weight (hc : 2 * l + d = m + 1) {k : ℕ} {x : Tensor R 2 (m + 1)}
    {ν : Fin 1 → ℤ} (hν : (tens 1 q (m + 1)).P ν x = x) (hk : k ≤ d) (hne : ν 0 ≠ d - 2 * k) :
    x (stdWord m l k) = 0 := by
  rw [← hν, tens_P, if_neg]
  intro h
  exact hne (by rw [← h, slWt_stdWord hc hk])

/-- The vector `F^k v`. -/
def fVec (q : Rˣ) (m l k : ℕ) : Tensor R 2 (m + 1) :=
  (tens 1 q (m + 1)).word (hwVec q m l) (List.replicate k 0)

theorem fVec_zero : fVec q m l 0 = (hwVec q m l : Tensor R 2 (m + 1)) := rfl

theorem fVec_succ (k : ℕ) : fVec q m l (k + 1) = (tens 1 q (m + 1)).F 0 (fVec (R := R) q m l k) :=
  rfl

theorem fVec_mem (hl : 2 * l ≤ m + 1) : ∀ k, fVec q m l k ∈ cupSpace (R := R) q m l
  | 0 => hwVec_mem hl
  | k + 1 => mem_cupSpace_of_commute comm_F (fVec_mem hl k)

theorem P_hwVec (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) :
    (tens 1 q (m + 1)).P (wtv d 0) (hwVec q m l) = (hwVec q m l : Tensor R 2 (m + 1)) := by
  have hl : 2 * l ≤ m + 1 := by omega
  rw [← sub_eq_zero]
  funext w
  refine coord_mem h2 hl ⊥ (Submodule.sub_mem _ (mem_cupSpace_of_commute (comm_P _)
    (hwVec_mem hl)) (hwVec_mem hl)) (fun k hk => ?_) w
  rw [Ideal.mem_bot, Pi.sub_apply, tens_P]
  rcases Nat.eq_zero_or_pos k with rfl | h0
  · rw [if_pos, sub_self]
    funext i; rw [Subsingleton.elim i 0, slWt_stdWord hc (by omega)]; rfl
  · rw [hwVec_pos h0 hk]; simp

theorem wtOf_replicate (d k : ℕ) :
    wtOf (cartanA 1) (wtv d 0) (List.replicate k 0) = wtv d k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ, wtOf, ih]
    funext i
    rw [Subsingleton.elim i 0]
    show (d : ℤ) - 2 * k - cartanA 1 0 0 = (d : ℤ) - 2 * ((k + 1 : ℕ) : ℤ)
    rw [cartanA_diag]; push_cast; ring

theorem P_fVec (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) (k : ℕ) :
    (tens 1 q (m + 1)).P (wtv d k) (fVec q m l k) = (fVec q m l k : Tensor R 2 (m + 1)) := by
  have := P_word (P_hwVec (R := R) h2 hc) (List.replicate k 0)
  rwa [wtOf_replicate] at this

/-- **`v` is a highest-weight vector**: `E v = 0`. -/
theorem E_hwVec (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) :
    (tens 1 q (m + 1)).E 0 (hwVec q m l) = (0 : Tensor R 2 (m + 1)) := by
  have hl : 2 * l ≤ m + 1 := by omega
  have hw : (tens 1 q (m + 1)).P (wtv d 0 + root (cartanA 1) 0)
      ((tens 1 q (m + 1)).E 0 (hwVec q m l)) = (tens 1 q (m + 1)).E 0 (hwVec (R := R) q m l) := by
    have := LinearMap.congr_fun ((tens (A := R) 1 q (m + 1)).E_P 0 (wtv d 0)) (hwVec q m l)
    rw [Module.End.mul_apply, Module.End.mul_apply, P_hwVec h2 hc] at this
    exact this.symm
  funext w
  refine coord_mem h2 hl ⊥ (mem_cupSpace_of_commute comm_E (hwVec_mem hl)) (fun k hk => ?_) w
  rw [Ideal.mem_bot]
  refine coord_of_weight hc hw (by omega) ?_
  show (d : ℤ) - 2 * ((0 : ℕ) : ℤ) + cartanA 1 0 0 ≠ _
  rw [cartanA_diag]; push_cast; omega

/-- `E F^{k+1} v = [k+1][d-k] F^k v`. -/
theorem E_fVec_succ (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) : ∀ k, k ≤ d →
    (tens 1 q (m + 1)).E 0 (fVec q m l (k + 1))
      = (UqSl2Mod.qInt q (k + 1) * UqSl2Mod.qInt q (d - k) : R) • fVec q m l k := by
  have key : ∀ k, (tens 1 q (m + 1)).E 0 (fVec q m l (k + 1))
      = (tens 1 q (m + 1)).F 0 ((tens 1 q (m + 1)).E 0 (fVec q m l k))
        + (qIntZ q ((d : ℤ) - 2 * k) : R) • fVec q m l k := fun k => by
    have := E_F_word (P_hwVec (R := R) h2 hc) 0 0 (List.replicate k 0)
    rw [if_pos rfl, wtOf_replicate, pow_one] at this
    exact this
  intro k
  induction k with
  | zero =>
    intro _
    rw [key, fVec_zero, E_hwVec h2 hc, map_zero, zero_add]
    congr 1
    simp [qIntZ_natCast]
  | succ k ih =>
    intro hk
    rw [key, ih (by omega), map_smul, ← fVec_succ, ← add_smul]
    congr 1
    refine (isUnit_sub h).mul_left_cancel ((isUnit_sub h).mul_left_cancel ?_)
    have e1 := UqSl2Mod.sub_mul_qInt q (k + 1)
    have e2 := UqSl2Mod.sub_mul_qInt q (d - k)
    have e3 := UqSl2Mod.sub_mul_qInt q (k + 1 + 1)
    have e4 := UqSl2Mod.sub_mul_qInt q (d - (k + 1))
    have e5 := sub_mul_qIntZ (R := R) (q := q) ((d : ℤ) - 2 * ((k + 1 : ℕ) : ℤ))
    obtain ⟨j, rfl⟩ : ∃ j, d = k + 1 + j := ⟨d - (k + 1), by omega⟩
    rw [show k + 1 + j - k = j + 1 by omega] at e2 ⊢
    rw [show k + 1 + j - (k + 1) = j by omega] at e4 ⊢
    have e6 : ((q ^ (((k + 1 + j : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ)) : Rˣ) : R)
        = (q : R) ^ j * ((q⁻¹ : Rˣ) : R) ^ (k + 1) := by
      rw [show ((k + 1 + j : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ) = (j : ℤ) + -((k + 1 : ℕ) : ℤ) by
        push_cast; ring, zpow_add, zpow_neg, zpow_natCast, zpow_natCast, ← inv_pow]
      push_cast; rfl
    have e7 : ((q ^ (-(((k + 1 + j : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ))) : Rˣ) : R)
        = (q : R) ^ (k + 1) * ((q⁻¹ : Rˣ) : R) ^ j := by
      rw [show -(((k + 1 + j : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ)) = ((k + 1 : ℕ) : ℤ) + -(j : ℤ) by
        push_cast; ring, zpow_add, zpow_neg, zpow_natCast, zpow_natCast, ← inv_pow]
      push_cast; rfl
    rw [e6, e7] at e5
    set D : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    calc _ = (D * UqSl2Mod.qInt q (k + 1)) * (D * UqSl2Mod.qInt q (j + 1))
          + D * (D * qIntZ q (((k + 1 + j : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ))) := by ring
      _ = (D * UqSl2Mod.qInt q (k + 1 + 1)) * (D * UqSl2Mod.qInt q j) := by
        rw [e1, e2, e3, e4, e5]; ring
      _ = _ := by ring

/-! ## The basis `v, F v, …, F^d v` -/

theorem apply_mem_ideal {n : ℕ} (I : Ideal R) (Y : Module.End R (Tensor R 2 n)) {x : Tensor R 2 n}
    (hx : ∀ w, x w ∈ I) (w : Fin n → Fin 2) : Y x w ∈ I := by
  rw [LinearMap.pi_apply_eq_sum_univ Y x, Finset.sum_apply]
  exact I.sum_mem fun u _ => I.mul_mem_right _ (hx u)

theorem fVec_stdWord_of_ne (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1)
    {k j : ℕ} (hj : j ≤ d) (hkj : k ≠ j) : fVec q m l k (stdWord m l j) = (0 : R) :=
  coord_of_weight hc (P_fVec h2 hc k) hj (by simp only [wtv]; omega)

/-- The coordinate of `F^k v` at the standard word `k` is a unit. -/
theorem isUnit_fVec (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) : ∀ k, k ≤ d →
    IsUnit (fVec q m l k (stdWord m l k) : R) := by
  have hl : 2 * l ≤ m + 1 := by omega
  intro k
  induction k with
  | zero => intro _; rw [fVec_zero, hwVec_zero hl]; exact isUnit_one
  | succ k ih =>
    intro hk
    set r : R := fVec q m l (k + 1) (stdWord m l (k + 1))
    have h3 : ∀ w, fVec q m l (k + 1) w ∈ Ideal.span {r} := fun w =>
      coord_mem h2 hl _ (fVec_mem hl (k + 1)) (fun j hj => by
        rcases eq_or_ne (k + 1) j with rfl | hne
        · exact Ideal.mem_span_singleton_self _
        · rw [fVec_stdWord_of_ne h2 hc (by omega) hne]; exact Ideal.zero_mem _) w
    have h4 := apply_mem_ideal _ ((tens 1 q (m + 1)).E 0) h3 (stdWord m l k)
    rw [E_fVec_succ h h2 hc k (by omega), Pi.smul_apply, smul_eq_mul,
      Ideal.mem_span_singleton] at h4
    exact isUnit_of_dvd_unit h4 (((isUnit_qInt h (by omega) (by omega)).mul
      (isUnit_qInt h (by omega) (by omega))).mul (ih (by omega)))

/-- `F^k v` as an element of `cupSpace`. -/
def fSub (hl : 2 * l ≤ m + 1) (k : ℕ) : cupSpace (R := R) q m l := ⟨fVec q m l k, fVec_mem hl k⟩

theorem linearIndependent_fSub (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) (hl : 2 * l ≤ m + 1) :
    LinearIndependent R (fun k : Fin (d + 1) => fSub (R := R) (q := q) hl k) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg k
  have e := congrFun (congrArg Subtype.val hg) (stdWord m l k)
  simp only [AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul, Submodule.coe_zero, Pi.zero_apply, fSub] at e
  rw [Finset.sum_eq_single k (fun j _ hj => by
    rw [fVec_stdWord_of_ne h2 hc (by omega) (fun e => hj (Fin.ext e)), mul_zero])
    (fun hn => absurd (Finset.mem_univ _) hn)] at e
  exact (isUnit_fVec h h2 hc k (by omega)).mul_left_eq_zero.1 e

theorem span_fSub (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) (hl : 2 * l ≤ m + 1) :
    ⊤ ≤ Submodule.span R (Set.range fun k : Fin (d + 1) => fSub (R := R) (q := q) hl k) := by
  intro x _
  have hx : x = ∑ k : Fin (d + 1), (x.1 (stdWord m l k) *
      Ring.inverse (fVec q m l k (stdWord m l k))) • fSub (R := R) (q := q) hl k := by
    rw [← sub_eq_zero]
    refine Subtype.ext (funext fun w => ?_)
    refine coord_mem h2 hl ⊥ (Subtype.property _) (fun k hk => ?_) w
    have hkd : k < d + 1 := by omega
    rw [Ideal.mem_bot]
    simp only [Submodule.coe_sub, AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul,
      Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, fSub]
    rw [Finset.sum_eq_single ⟨k, hkd⟩ (fun j _ hj => by
      rw [fVec_stdWord_of_ne h2 hc (by omega) (fun e => hj (Fin.ext e)), mul_zero])
      (fun hn => absurd (Finset.mem_univ _) hn)]
    simp only
    rw [mul_assoc, Ring.inverse_mul_cancel _ (isUnit_fVec h h2 hc k (by omega)), mul_one,
      sub_self]
  rw [hx]
  exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)

/-- **`cupSpace` is free with basis `v, F v, …, F^d v`.** -/
def cupBasis (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) (hl : 2 * l ≤ m + 1) :
    Module.Basis (Fin (d + 1)) R (cupSpace (R := R) q m l) :=
  Module.Basis.mk (linearIndependent_fSub h h2 hc hl) (span_fSub h h2 hc hl)

theorem cupBasis_apply (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) (hl : 2 * l ≤ m + 1)
    (k : Fin (d + 1)) :
    (cupBasis h h2 hc hl k : Tensor R 2 (m + 1)) = fVec q m l k := by
  rw [cupBasis, Module.Basis.mk_apply]; rfl

/-- Two operators that agree on `v, F v, …, F^d v` agree on `cupSpace`. -/
theorem eq_on_cupSpace (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1)
    {Y Z : Module.End R (Tensor R 2 (m + 1))}
    (hYZ : ∀ k, k ≤ d → Y (fVec q m l k) = Z (fVec q m l k)) {x : Tensor R 2 (m + 1)}
    (hx : x ∈ cupSpace q m l) : Y x = Z x := by
  have hl : 2 * l ≤ m + 1 := by omega
  have := (cupBasis h h2 hc hl).sum_repr ⟨x, hx⟩
  have e := congrArg Subtype.val this
  simp only [AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul, cupBasis_apply] at e
  rw [← e]
  simp only [map_sum, map_smul]
  exact Finset.sum_congr rfl fun k _ => by rw [hYZ k (by omega)]

/-! ## The operators of `U_q(sl₂)` -/

/-- The algebra generated by `E`, `F` and the weight projections. -/
def opAlg (q : Rˣ) (m : ℕ) : Subalgebra R (Module.End R (Tensor R 2 (m + 1))) :=
  Algebra.adjoin R ({(tens 1 q (m + 1)).E 0, (tens 1 q (m + 1)).F 0} ∪
    Set.range (tens 1 q (m + 1)).P)

theorem E_mem : (tens 1 q (m + 1)).E 0 ∈ opAlg (R := R) q m :=
  Algebra.subset_adjoin (Or.inl (Or.inl rfl))

theorem F_mem : (tens 1 q (m + 1)).F 0 ∈ opAlg (R := R) q m :=
  Algebra.subset_adjoin (Or.inl (Or.inr rfl))

theorem P_mem (ν : Fin 1 → ℤ) : (tens 1 q (m + 1)).P ν ∈ opAlg (R := R) q m :=
  Algebra.subset_adjoin (Or.inr ⟨ν, rfl⟩)

/-- `F E` acts on `F^k v` by `[k][d - k + 1]`. -/
theorem FE_fVec (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) {k : ℕ} (hk : k ≤ d) :
    (tens 1 q (m + 1)).F 0 ((tens 1 q (m + 1)).E 0 (fVec q m l k))
      = (UqSl2Mod.qInt q k * UqSl2Mod.qInt q (d - k + 1) : R) • fVec q m l k := by
  cases k with
  | zero => rw [fVec_zero, E_hwVec h2 hc, map_zero]; simp
  | succ k =>
    rw [E_fVec_succ h h2 hc k (by omega), map_smul, ← fVec_succ,
      show d - (k + 1) + 1 = d - k by omega]

/-- The product of `1 - F E / ([i][d + i + 1])` for `i = 1, …, j`. -/
def topProd (q : Rˣ) (m d : ℕ) : ℕ → Module.End R (Tensor R 2 (m + 1))
  | 0 => 1
  | j + 1 => (1 - Ring.inverse (UqSl2Mod.qInt q (j + 1) * UqSl2Mod.qInt q (d + (j + 1) + 1) : R) •
      ((tens 1 q (m + 1)).F 0 * (tens 1 q (m + 1)).E 0)) * topProd q m d j

theorem topProd_mem (d : ℕ) : ∀ j, topProd q m d j ∈ opAlg (R := R) q m
  | 0 => one_mem _
  | j + 1 => mul_mem (sub_mem (one_mem _) (Subalgebra.smul_mem _ (mul_mem F_mem E_mem) _))
      (topProd_mem d j)

theorem topProd_hwVec (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1)
    (d' : ℕ) : ∀ j, topProd q m d' j (hwVec q m l) = (hwVec q m l : Tensor R 2 (m + 1))
  | 0 => rfl
  | j + 1 => by
    rw [topProd, Module.End.mul_apply, topProd_hwVec h2 hc d' j]
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      Module.End.one_apply]
    rw [E_hwVec h2 hc, map_zero, smul_zero, sub_zero]

/-- `topProd` kills the vectors of weight `d` in the other multiplicity spaces. -/
theorem topProd_fVec (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {i : ℕ} (hi : 0 < i)
    (hc : 2 * l + (d + 2 * i) = m + 1) : ∀ j,
    ∃ c : R, topProd q m d j (fVec q m l i) = c • fVec q m l i ∧ (i ≤ j → c = 0)
  | 0 => ⟨1, by simp [topProd], fun h => by omega⟩
  | j + 1 => by
    obtain ⟨c, hc1, hc2⟩ := topProd_fVec h h2 hi hc j
    have hFE := FE_fVec h h2 hc (k := i) (by omega)
    rw [show d + 2 * i - i + 1 = d + i + 1 by omega] at hFE
    refine ⟨c * (1 - Ring.inverse (UqSl2Mod.qInt q (j + 1) * UqSl2Mod.qInt q (d + (j + 1) + 1) : R)
      * (UqSl2Mod.qInt q i * UqSl2Mod.qInt q (d + i + 1))), ?_, fun hij => ?_⟩
    · rw [topProd, Module.End.mul_apply, hc1, map_smul]
      simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
        Module.End.one_apply]
      rw [hFE]; module
    · rcases Nat.lt_or_ge j i with h3 | h3
      · obtain rfl : i = j + 1 := by omega
        rw [Ring.inverse_mul_cancel _ ((isUnit_qInt h (by omega) (by omega)).mul
          (isUnit_qInt h (by omega) (by omega))), sub_self, mul_zero]
      · rw [hc2 h3, zero_mul]

/-- The projection to the highest-weight line of `M_λ`, `λ = (l + d, l)`. -/
def topProj (q : Rˣ) (m l d : ℕ) : Module.End R (Tensor R 2 (m + 1)) :=
  topProd q m d l * (tens 1 q (m + 1)).P (wtv d 0)

theorem topProj_mem (l d : ℕ) : topProj q m l d ∈ opAlg (R := R) q m :=
  mul_mem (topProd_mem d l) (P_mem _)

theorem topProj_fVec (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) {l' d' : ℕ}
    (hc' : 2 * l' + d' = m + 1) (k : ℕ) (hk : k ≤ d') :
    topProj q m l d (fVec q m l' k)
      = if l' = l ∧ k = 0 then (fVec q m l' k : Tensor R 2 (m + 1)) else 0 := by
  rw [topProj, Module.End.mul_apply, P_self (P_fVec h2 hc' k)]
  by_cases h3 : wtv d 0 = wtv d' k
  · have h4 : (d : ℤ) = d' - 2 * k := by simpa [wtv] using congrFun h3 0
    rw [if_pos h3]
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · obtain rfl : l' = l := by omega
      rw [if_pos ⟨rfl, rfl⟩, fVec_zero, topProd_hwVec h2 hc']
    · rw [if_neg (by omega)]
      obtain rfl : d' = d + 2 * k := by omega
      obtain ⟨c, h5, h6⟩ := topProd_fVec h h2 hk0 hc' l
      rw [h5, h6 (by omega), zero_smul]
  · rw [if_neg h3, map_zero, if_neg]
    rintro ⟨rfl, rfl⟩
    exact h3 (by rw [show d' = d by omega])

/-- `E^k F^k v` is a unit times `v`. -/
theorem E_pow_fVec (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) : ∀ k, k ≤ d →
    ∃ c : R, IsUnit c ∧ ((tens 1 q (m + 1)).E 0 ^ k) (fVec q m l k) = c • hwVec q m l
  | 0, _ => ⟨1, isUnit_one, by simp [fVec_zero]⟩
  | k + 1, hk => by
    obtain ⟨c, hc1, hc2⟩ := E_pow_fVec h h2 hc k (by omega)
    refine ⟨_, ((isUnit_qInt h (n := k + 1) (by omega) (by omega)).mul
      (isUnit_qInt h (n := d - k) (by omega) (by omega))).mul hc1, ?_⟩
    rw [pow_succ, Module.End.mul_apply, E_fVec_succ h h2 hc k (by omega), map_smul, hc2, smul_smul]

theorem F_pow_fVec (j : ℕ) : ((tens 1 q (m + 1)).F 0 ^ j) (hwVec q m l)
    = (fVec q m l j : Tensor R 2 (m + 1)) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, fVec_succ]

/-- **`U_q(sl₂)` acts on `M_λ` by all endomorphisms**, and the other multiplicity spaces can be killed
at the same time. -/
theorem exists_act (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1)
    (f : Module.End R (cupSpace (R := R) q m l)) :
    ∃ u ∈ opAlg (R := R) q m, (∀ x : cupSpace (R := R) q m l, u x = f x) ∧
      ∀ l', 2 * l' ≤ m + 1 → l' ≠ l → ∀ x ∈ cupSpace (R := R) q m l', u x = 0 := by
  have hl : 2 * l ≤ m + 1 := by omega
  have htop : ∀ l', 2 * l' ≤ m + 1 → l' ≠ l → ∀ x ∈ cupSpace (R := R) q m l',
      topProj q m l d x = 0 := fun l' hl' hne x hx => by
    have hc' : 2 * l' + (m + 1 - 2 * l') = m + 1 := by omega
    refine (eq_on_cupSpace h h2 hc' (Z := 0) (fun k hk => ?_) hx).trans rfl
    rw [topProj_fVec h h2 hc hc' k hk, if_neg (fun e => hne e.1)]; rfl
  have hEpow : ∀ l' k, ∀ x ∈ cupSpace (R := R) q m l',
      ((tens 1 q (m + 1)).E 0 ^ k) x ∈ cupSpace (R := R) q m l' := by
    intro l' k
    induction k with
    | zero => exact fun x hx => hx
    | succ k ih =>
      intro x hx
      rw [pow_succ', Module.End.mul_apply]
      exact mem_cupSpace_of_commute comm_E (ih x hx)
  have hunit : ∀ k : Fin (d + 1), ∃ e ∈ opAlg (R := R) q m,
      (∀ i, i ≤ d → e (fVec q m l i) = if i = k then hwVec q m l else (0 : Tensor R 2 (m + 1))) ∧
      ∀ l', 2 * l' ≤ m + 1 → l' ≠ l → ∀ x ∈ cupSpace (R := R) q m l', e x = 0 := by
    intro k
    obtain ⟨c, hu, hcE⟩ := E_pow_fVec h h2 hc k (by omega)
    refine ⟨Ring.inverse c • (topProj q m l d * ((tens 1 q (m + 1)).E 0 ^ (k : ℕ) *
        (tens 1 q (m + 1)).P (wtv d k))),
      Subalgebra.smul_mem _ (mul_mem (topProj_mem l d) (mul_mem (pow_mem E_mem _) (P_mem _))) _,
      fun i hi => ?_, fun l' hl' hne x hx => ?_⟩
    · simp only [LinearMap.smul_apply, Module.End.mul_apply]
      rw [P_self (P_fVec h2 hc i)]
      by_cases hik : i = k
      · subst hik
        have h3 := topProj_fVec h h2 hc hc 0 (Nat.zero_le d)
        rw [if_pos ⟨rfl, rfl⟩, fVec_zero] at h3
        rw [if_pos rfl, if_pos rfl, hcE, map_smul, h3, smul_smul, Ring.inverse_mul_cancel _ hu,
          one_smul]
      · rw [if_neg hik, if_neg, map_zero, map_zero, smul_zero]
        intro e
        have : (d : ℤ) - 2 * ((k : ℕ) : ℤ) = d - 2 * i := congrFun e 0
        omega
    · simp only [LinearMap.smul_apply, Module.End.mul_apply]
      rw [htop l' hl' hne _ (hEpow l' _ _ (mem_cupSpace_of_commute (comm_P _) hx)), smul_zero]
  choose e he1 he2 he3 using hunit
  let B := cupBasis h h2 hc hl
  refine ⟨∑ k, (∑ j, B.repr (f (B k)) j • (tens 1 q (m + 1)).F 0 ^ (j : ℕ)) * e k,
    sum_mem fun k _ => mul_mem (sum_mem fun j _ => Subalgebra.smul_mem _ (pow_mem F_mem _) _)
      (he1 k), fun x => ?_, fun l' hl' hne x hx => ?_⟩
  · have hB : ∀ i : Fin (d + 1), (∑ k, (∑ j, B.repr (f (B k)) j •
        (tens 1 q (m + 1)).F 0 ^ (j : ℕ)) * e k) (B i : Tensor R 2 (m + 1)) = f (B i) := by
      intro i
      rw [LinearMap.sum_apply, Finset.sum_eq_single i]
      · rw [Module.End.mul_apply, cupBasis_apply, he2 i i (by omega), if_pos rfl,
          LinearMap.sum_apply]
        conv_rhs => rw [← B.sum_repr (f (B i))]
        simp only [AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul, LinearMap.smul_apply,
          F_pow_fVec]
        exact Finset.sum_congr rfl fun j _ => by rw [cupBasis_apply]
      · intro k _ hk
        rw [Module.End.mul_apply, cupBasis_apply, he2 k i (by omega),
          if_neg (fun e => hk (Fin.ext e.symm)), map_zero]
      · exact fun hn => absurd (Finset.mem_univ _) hn
    conv_lhs => rw [← B.sum_repr x]
    conv_rhs => rw [← B.sum_repr x]
    simp only [AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul, map_sum, map_smul]
    exact Finset.sum_congr rfl fun i _ => by rw [hB i]
  · rw [LinearMap.sum_apply]
    exact Finset.sum_eq_zero fun k _ => by
      rw [Module.End.mul_apply, he3 k l' hl' hne x hx, map_zero]

end

end QOU.SchurWeyl.TwoRow
