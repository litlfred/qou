import BraidKnotOctonion.QuantumPairForm
import BraidKnotOctonion.QuantumVandermonde

/-!
# Weights and the commutators of the generators on two quantum symmetric algebras

* `colAct_commutator`: `Δ(E_p) Δ(F_r) - Δ(F_r) Δ(E_p) = [E_p, F_r] ⊗ K_p + K_r⁻¹ ⊗ [E_p, F_r]`.
* `colActE_colActF_of_ne`: this is zero for `p ≠ r`.
* `commutator_weight`: for `p = r` it is a scalar on every weight space.

-- Ref: [toledano-laredo2000] §6
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {q qi : R} {n : ℕ}

/-! ### One row -/

theorem monOp_one : (monOp id fun _ => 1 : Module.End R (Fock R n)) = 1 :=
  Finsupp.lhom_ext' fun a => LinearMap.ext_ring (by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Finsupp.lsingle_apply, monOp_single,
      one_smul]; rfl)

theorem fock_ext {f g : Module.End R (Fock R n)}
    (h : ∀ a, f (Finsupp.single a 1) = g (Finsupp.single a 1)) : f = g :=
  Finsupp.lhom_ext' fun a => LinearMap.ext_ring (h a)

/-- To compare two multiples of monomials it is enough to do so where the coefficients do not
vanish. -/
theorem smul_single_congr {c c' : R} {a a' : Fin (n + 1) → ℕ} (h : c = c')
    (h' : c = 0 ∨ a = a') : c • (Finsupp.single a 1 : Fock R n) = c' • Finsupp.single a' 1 := by
  subst h
  rcases h' with h' | rfl
  · rw [h', zero_smul, zero_smul]
  · rfl

theorem rootE_single (p : ℕ) (a : Fin (n + 1) → ℕ) :
    rootVec q qi q n p (p + 1) (Finsupp.single a 1) =
      qintOf q qi (ev (p + 1) a) • Finsupp.single (up p (dn (p + 1) a)) 1 := by
  rw [rootVec, monOp_single, between_succ, pow_zero, mul_one]

theorem rootF_single (p : ℕ) (a : Fin (n + 1) → ℕ) :
    rootVec q qi qi n (p + 1) p (Finsupp.single a 1) =
      qintOf q qi (ev p a) • Finsupp.single (up (p + 1) (dn p a)) 1 := by
  rw [rootVec, monOp_single, between_comm, between_succ, pow_zero, mul_one]

theorem colK_single (q qi : R) (p : ℕ) (a : Fin (n + 1) → ℕ) :
    colK q qi n p (Finsupp.single a 1) =
      (q ^ ev p a * qi ^ ev (p + 1) a) • Finsupp.single a 1 := by
  rw [colK, monOp_single]; rfl

theorem rootE_rootF_of_ne {p r : ℕ} (hp : p + 1 < n + 1) (hr : r + 1 < n + 1) (h : p ≠ r) :
    rootVec q qi q n p (p + 1) * rootVec q qi qi n (r + 1) r =
      rootVec q qi qi n (r + 1) r * rootVec q qi q n p (p + 1) := fock_ext fun a => by
  rw [Module.End.mul_apply, Module.End.mul_apply, rootF_single, rootE_single, map_smul, map_smul,
    rootF_single, rootE_single, smul_smul, smul_smul, ev_right _ hr, ev_left _ hp,
    if_neg (by omega : p + 1 ≠ r + 1), if_neg (Ne.symm h)]
  have e1 : p + 1 = r → ev (p + 1) a = ev r a := fun h => by rw [h]
  by_cases h1 : p + 1 = r
  · rw [if_pos h1, if_pos h1.symm, e1 h1]
    refine smul_single_congr rfl ?_
    by_cases h2 : ev r a ≤ 1
    · exact Or.inl (by rw [show ev r a - 1 = 0 by omega, qintOf_zero, mul_zero])
    · refine Or.inr (funext fun l => ?_)
      have h3 : (l : ℕ) = r → ev r a = a l := fun e => by
        rw [ev_eq a (by omega : r < n + 1)]; congr 1; exact Fin.ext e.symm
      simp only [up, dn]; split_ifs <;> omega
  · rw [if_neg h1, if_neg (Ne.symm h1)]
    refine smul_single_congr (mul_comm _ _) ?_
    by_cases h2 : ev r a = 0
    · exact Or.inl (by rw [h2, qintOf_zero, zero_mul])
    by_cases h3 : ev (p + 1) a = 0
    · exact Or.inl (by rw [h3, qintOf_zero, mul_zero])
    refine Or.inr (funext fun l => ?_)
    have h4 : (l : ℕ) = r → ev r a = a l := fun e => by
      rw [ev_eq a (by omega : r < n + 1)]; congr 1; exact Fin.ext e.symm
    have h5 : (l : ℕ) = p + 1 → ev (p + 1) a = a l := fun e => by
      rw [ev_eq a hp]; congr 1; exact Fin.ext e.symm
    simp only [up, dn]; split_ifs <;> omega

/-- The commutator of `E_p` and `F_p` on one row is diagonal. -/
theorem rootE_rootF {p : ℕ} (hp : p + 1 < n + 1) (a : Fin (n + 1) → ℕ) :
    (rootVec q qi q n p (p + 1) * rootVec q qi qi n (p + 1) p -
      rootVec q qi qi n (p + 1) p * rootVec q qi q n p (p + 1)) (Finsupp.single a 1) =
      (qintOf q qi (ev p a) * qintOf q qi (ev (p + 1) a + 1) -
        qintOf q qi (ev (p + 1) a) * qintOf q qi (ev p a + 1)) • Finsupp.single a 1 := by
  have hp0 : p < n + 1 := by omega
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, rootF_single, rootE_single,
    map_smul, map_smul, rootF_single, rootE_single, smul_smul, smul_smul, ev_right _ hp,
    ev_left _ hp, if_pos rfl, if_pos rfl, sub_smul]
  congr 1
  · refine smul_single_congr rfl ?_
    by_cases h : ev p a = 0
    · exact Or.inl (by rw [h, qintOf_zero, zero_mul])
    · exact Or.inr (by rw [dn_up_self, up_dn_self _ hp0 h])
  · refine smul_single_congr rfl ?_
    by_cases h : ev (p + 1) a = 0
    · exact Or.inl (by rw [h, qintOf_zero, zero_mul])
    · exact Or.inr (by rw [dn_up_self, up_dn_self _ hp h])

/-- `K_p F_r = c F_r K_p` and `K_r⁻¹ E_p = c E_p K_r⁻¹` with the same scalar `c`. -/
theorem exists_colK_comm (hq : q * qi = 1) {p r : ℕ} (hp : p + 1 < n + 1) (hr : r + 1 < n + 1) :
    ∃ c : R, colK q qi n p * rootVec q qi qi n (r + 1) r =
        c • (rootVec q qi qi n (r + 1) r * colK q qi n p) ∧
      colK qi q n r * rootVec q qi q n p (p + 1) =
        c • (rootVec q qi q n p (p + 1) * colK qi q n r) := by
  have key : ∀ c : R,
      (∀ a : Fin (n + 1) → ℕ, ev r a ≠ 0 → q ^ ev p (up (r + 1) (dn r a)) *
        qi ^ ev (p + 1) (up (r + 1) (dn r a)) = c * (q ^ ev p a * qi ^ ev (p + 1) a)) →
      (∀ a : Fin (n + 1) → ℕ, ev (p + 1) a ≠ 0 → qi ^ ev r (up p (dn (p + 1) a)) *
        q ^ ev (r + 1) (up p (dn (p + 1) a)) = c * (qi ^ ev r a * q ^ ev (r + 1) a)) →
      colK q qi n p * rootVec q qi qi n (r + 1) r =
        c • (rootVec q qi qi n (r + 1) r * colK q qi n p) ∧
      colK qi q n r * rootVec q qi q n p (p + 1) =
        c • (rootVec q qi q n p (p + 1) * colK qi q n r) := fun c h1 h2 => by
    constructor <;> refine fock_ext fun a => ?_
    · rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, rootF_single, map_smul,
        colK_single, colK_single, map_smul, rootF_single, smul_smul, smul_smul, smul_smul]
      by_cases h : ev r a = 0
      · rw [h, qintOf_zero, zero_mul, mul_zero]
      · rw [h1 a h]; congr 1; ring
    · rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, rootE_single, map_smul,
        colK_single, colK_single, map_smul, rootE_single, smul_smul, smul_smul, smul_smul]
      by_cases h : ev (p + 1) a = 0
      · rw [h, qintOf_zero, zero_mul, mul_zero]
      · rw [h2 a h]; congr 1; ring
  have pred : ∀ m, m ≠ 0 → q ^ m = q * q ^ (m - 1) ∧ qi ^ m = qi * qi ^ (m - 1) := fun m hm => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
    exact ⟨pow_succ' _ _, pow_succ' _ _⟩
  have hq2 : ∀ x : R, q * (qi * x) = x := fun x => by rw [← mul_assoc, hq, one_mul]
  have hq3 : ∀ x : R, qi * (q * x) = x := fun x => by rw [← mul_assoc, mul_comm qi, hq, one_mul]
  rcases eq_or_ne p r with rfl | h
  · refine ⟨qi * qi, key _ (fun a ha => ?_) fun a ha => ?_⟩
    · obtain ⟨e1, -⟩ := pred _ ha
      rw [ev_right _ hp, ev_right _ hp, if_neg (by omega), if_pos rfl, if_pos rfl, e1, pow_succ']
      linear_combination (-(qi * q ^ (ev p a - 1) * qi ^ ev (p + 1) a)) * hq
    · obtain ⟨e1, -⟩ := pred _ ha
      rw [ev_left _ hp, ev_left _ hp, if_pos rfl, if_neg (by omega), if_pos rfl, e1, pow_succ']
      linear_combination (-(qi * q ^ (ev (p + 1) a - 1) * qi ^ ev p a)) * hq
  · by_cases h1 : p = r + 1 <;> by_cases h2 : p + 1 = r
    · omega
    · refine ⟨q, key _ (fun a ha => ?_) fun a ha => ?_⟩
      · rw [ev_right _ hr, ev_right _ hr, if_pos h1, if_neg (by omega),
          if_neg (by omega), pow_succ']
        ring
      · rw [ev_left _ hp, ev_left _ hp, if_neg (Ne.symm h), if_neg (by omega), if_pos h1.symm,
          pow_succ']; ring
    · subst h2
      refine ⟨q, key _ (fun a ha => ?_) fun a ha => ?_⟩
      · obtain ⟨-, e2⟩ := pred _ ha
        rw [ev_right _ hr, ev_right _ hr, if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_pos rfl, e2]
        linear_combination (-(q ^ ev p a * qi ^ (ev (p + 1) a - 1))) * hq
      · obtain ⟨-, e2⟩ := pred _ ha
        rw [ev_left _ hp, ev_left _ hp, if_neg (by omega), if_pos rfl, if_neg (by omega),
          if_neg (by omega), e2]
        linear_combination (-(q ^ ev (p + 1 + 1) a * qi ^ (ev (p + 1) a - 1))) * hq
    · refine ⟨1, key _ (fun a _ => ?_) fun a _ => ?_⟩
      · rw [ev_right _ hr, ev_right _ hr, if_neg h1, if_neg h,
          if_neg (by omega), if_neg h2, one_mul]
      · rw [ev_left _ hp, ev_left _ hp, if_neg (Ne.symm h), if_neg (Ne.symm h2),
          if_neg (Ne.symm h1), if_neg (by omega), one_mul]

/-! ### Two rows -/

/-- **The commutator of `Δ(E_p)` and `Δ(F_r)`.** -/
theorem colAct_commutator (hq : q * qi = 1) {p r : ℕ} (hp : p + 1 < n + 1) (hr : r + 1 < n + 1) :
    colActE q qi n p * colActF q qi n r - colActF q qi n r * colActE q qi n p =
      opT _ _ ((rootVec q qi q n p (p + 1) * rootVec q qi qi n (r + 1) r -
          rootVec q qi qi n (r + 1) r * rootVec q qi q n p (p + 1)) ⊗ₜ[R] colK q qi n p) +
        opT _ _ (colK qi q n r ⊗ₜ[R] (rootVec q qi q n p (p + 1) * rootVec q qi qi n (r + 1) r -
          rootVec q qi qi n (r + 1) r * rootVec q qi q n p (p + 1))) := by
  obtain ⟨c, h1, h2⟩ := exists_colK_comm (n := n) hq hp hr
  rw [colActE, colActF, monOp_one, ← map_add, ← map_add, ← map_mul, ← map_mul]
  refine ((map_sub (opT (Fock R n) (Fock R n)) _ _).symm.trans ?_).trans (map_add _ _ _)
  congr 1
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, h1, h2,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', TensorProduct.sub_tmul,
    TensorProduct.tmul_sub]
  abel

theorem colActE_colActF_of_ne (hq : q * qi = 1) {p r : ℕ} (hp : p + 1 < n + 1) (hr : r + 1 < n + 1)
    (h : p ≠ r) : colActE q qi n p * colActF q qi n r = colActF q qi n r * colActE q qi n p := by
  rw [← sub_eq_zero, colAct_commutator hq hp hr, rootE_rootF_of_ne hp hr h, sub_self,
    TensorProduct.zero_tmul, TensorProduct.tmul_zero, map_zero, add_zero]

/-! ### Weight spaces -/

/-- The combinations of the monomials `x^a ⊗ x^b` with `S a b`. -/
noncomputable def monSpan (R : Type u) [CommRing R] {n : ℕ}
    (S : (Fin (n + 1) → ℕ) → (Fin (n + 1) → ℕ) → Prop) : Submodule R (Fock R n ⊗[R] Fock R n) :=
  Submodule.span R {w | ∃ a b : Fin (n + 1) → ℕ, S a b ∧ w = rowMon R a b}

theorem mem_monSpan_iff {S : (Fin (n + 1) → ℕ) → (Fin (n + 1) → ℕ) → Prop}
    {w : Fock R n ⊗[R] Fock R n} :
    w ∈ monSpan R S ↔ ∀ a b, (rowBasis R n).repr w (a, b) ≠ 0 → S a b := by
  constructor
  · intro h
    induction h using Submodule.span_induction with
    | mem w h =>
      obtain ⟨a, b, h, rfl⟩ := h
      intro c d h1
      rw [repr_rowMon] at h1
      by_cases h2 : a = c <;> by_cases h3 : b = d
      · subst h2; subst h3; exact h
      all_goals simp [h2, h3] at h1
    | zero => intro a b h; simp at h
    | add x y _ _ hx hy =>
      intro a b h
      rw [map_add, Finsupp.add_apply] at h
      by_cases h1 : (rowBasis R n).repr x (a, b) = 0
      · exact hy a b fun h2 => h (by rw [h1, h2, add_zero])
      · exact hx a b h1
    | smul r x _ hx =>
      intro a b h
      rw [map_smul, Finsupp.smul_apply] at h
      exact hx a b fun h2 => h (by rw [h2, smul_zero])
  · intro h
    rw [← (rowBasis R n).linearCombination_repr w, Finsupp.linearCombination_apply]
    refine Submodule.sum_mem _ fun p hp => Submodule.smul_mem _ _ ?_
    rw [show p = (p.1, p.2) from rfl, rowBasis_apply]
    exact Submodule.subset_span ⟨_, _, h _ _ (Finsupp.mem_support_iff.1 hp), rfl⟩

/-- The vectors of weight `ν`: the combinations of the monomials `x^a ⊗ x^b` with `a + b = ν`. -/
noncomputable def wtSpace (R : Type u) [CommRing R] {n : ℕ} (ν : Fin (n + 1) → ℕ) :
    Submodule R (Fock R n ⊗[R] Fock R n) := monSpan R fun a b => ∀ l, a l + b l = ν l

theorem rowMon_mem_wtSpace {a b ν : Fin (n + 1) → ℕ} (h : ∀ l, a l + b l = ν l) :
    rowMon R a b ∈ wtSpace R ν := Submodule.subset_span ⟨a, b, h, rfl⟩

theorem ev_add_ev {a b ν : Fin (n + 1) → ℕ} (h : ∀ l, a l + b l = ν l) (l : ℕ) :
    ev l a + ev l b = ev l ν := by
  rw [ev, ev, ev, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by split_ifs; exacts [h i, rfl]

theorem colActD_wtSpace {u : R} {l : ℕ} {ν : Fin (n + 1) → ℕ} {w : Fock R n ⊗[R] Fock R n}
    (h : w ∈ wtSpace R ν) : colActD u n l w = u ^ ev l ν • w := by
  induction h using Submodule.span_induction with
  | mem w h => obtain ⟨a, b, h, rfl⟩ := h; rw [colActD_rowMon, ev_add_ev h]
  | zero => rw [map_zero, smul_zero]
  | add x y _ _ hx hy => rw [map_add, hx, hy, smul_add]
  | smul r x _ hx => rw [map_smul, hx, smul_comm]

theorem colActH_wtSpace {χ : ℕ → R} {l : ℕ} {ν : Fin (n + 1) → ℕ} {w : Fock R n ⊗[R] Fock R n}
    (h : w ∈ wtSpace R ν) : colActH χ n l w = χ (ev l ν) • w := by
  induction h using Submodule.span_induction with
  | mem w h => obtain ⟨a, b, h, rfl⟩ := h; rw [colActH_rowMon, ev_add_ev h]
  | zero => rw [map_zero, smul_zero]
  | add x y _ _ hx hy => rw [map_add, hx, hy, smul_add]
  | smul r x _ hx => rw [map_smul, hx, smul_comm]

theorem colActE_wtSpace {p : ℕ} (hp : p + 1 < n + 1) {ν : Fin (n + 1) → ℕ}
    {w : Fock R n ⊗[R] Fock R n} (h : w ∈ wtSpace R ν) :
    colActE q qi n p w ∈ wtSpace R (up p (dn (p + 1) ν)) := by
  induction h using Submodule.span_induction with
  | mem w h =>
    obtain ⟨a, b, h, rfl⟩ := h
    rw [colActE_rowMon]
    refine Submodule.add_mem _ ?_ ?_
    · by_cases h0 : ev (p + 1) a = 0
      · rw [h0, qintOf_zero, zero_mul, zero_smul]; exact Submodule.zero_mem _
      · refine Submodule.smul_mem _ _ (rowMon_mem_wtSpace fun l => ?_)
        have h1 := h l
        have h5 : (l : ℕ) = p + 1 → ev (p + 1) a = a l := fun e => by
          rw [ev_eq a hp]; congr 1; exact Fin.ext e.symm
        simp only [up, dn]; split_ifs <;> omega
    · by_cases h0 : ev (p + 1) b = 0
      · rw [h0, qintOf_zero, zero_smul]; exact Submodule.zero_mem _
      · refine Submodule.smul_mem _ _ (rowMon_mem_wtSpace fun l => ?_)
        have h1 := h l
        have h5 : (l : ℕ) = p + 1 → ev (p + 1) b = b l := fun e => by
          rw [ev_eq b hp]; congr 1; exact Fin.ext e.symm
        simp only [up, dn]; split_ifs <;> omega
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx

theorem colActF_wtSpace {p : ℕ} (hp : p + 1 < n + 1) {ν : Fin (n + 1) → ℕ}
    {w : Fock R n ⊗[R] Fock R n} (h : w ∈ wtSpace R ν) :
    colActF q qi n p w ∈ wtSpace R (up (p + 1) (dn p ν)) := by
  have hp0 : p < n + 1 := by omega
  induction h using Submodule.span_induction with
  | mem w h =>
    obtain ⟨a, b, h, rfl⟩ := h
    rw [colActF_rowMon]
    refine Submodule.add_mem _ ?_ ?_
    · by_cases h0 : ev p a = 0
      · rw [h0, qintOf_zero, zero_smul]; exact Submodule.zero_mem _
      · refine Submodule.smul_mem _ _ (rowMon_mem_wtSpace fun l => ?_)
        have h1 := h l
        have h5 : (l : ℕ) = p → ev p a = a l := fun e => by
          rw [ev_eq a hp0]; congr 1; exact Fin.ext e.symm
        simp only [up, dn]; split_ifs <;> omega
    · by_cases h0 : ev p b = 0
      · rw [h0, qintOf_zero, mul_zero, zero_smul]; exact Submodule.zero_mem _
      · refine Submodule.smul_mem _ _ (rowMon_mem_wtSpace fun l => ?_)
        have h1 := h l
        have h5 : (l : ℕ) = p → ev p b = b l := fun e => by
          rw [ev_eq b hp0]; congr 1; exact Fin.ext e.symm
        simp only [up, dn]; split_ifs <;> omega
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx

/-- `[m] q^k - [k] q^m`, which is `[m - k]`, is additive for the coproduct. -/
theorem qintOf_sub_add (q qi : R) (m k m' k' : ℕ) :
    (qintOf q qi m * qintOf q qi (k + 1) - qintOf q qi k * qintOf q qi (m + 1)) *
          (q ^ m' * qi ^ k') +
        qi ^ m * q ^ k *
          (qintOf q qi m' * qintOf q qi (k' + 1) - qintOf q qi k' * qintOf q qi (m' + 1)) =
      qintOf q qi (m + m') * q ^ (k + k') - qintOf q qi (k + k') * q ^ (m + m') := by
  have e := qintOf_mul_sub q qi m
  have e1 := qintOf_mul_sub q qi m'
  have e2 := qintOf_mul_sub q qi k'
  rw [qintOf_add m m', qintOf_add k k', pow_add, pow_add, qintOf_succ q qi k, qintOf_succ q qi m,
    qintOf_succ q qi k', qintOf_succ q qi m']
  linear_combination (qintOf q qi m' * q ^ k * q ^ k' - qintOf q qi k' * q ^ k * q ^ m') * e -
    (qintOf q qi m * q ^ k * q ^ k') * e1 + (qintOf q qi m * q ^ k * q ^ m') * e2

/-- **The commutator of `Δ(E_p)` and `Δ(F_p)` is a scalar on a weight space**: the quantum integer
`[ν_p - ν_{p+1}]`. -/
theorem commutator_weight (hq : q * qi = 1) {p : ℕ} (hp : p + 1 < n + 1) {ν : Fin (n + 1) → ℕ}
    {w : Fock R n ⊗[R] Fock R n} (h : w ∈ wtSpace R ν) :
    colActE q qi n p (colActF q qi n p w) - colActF q qi n p (colActE q qi n p w) =
      (qintOf q qi (ev p ν) * q ^ ev (p + 1) ν - qintOf q qi (ev (p + 1) ν) * q ^ ev p ν) • w := by
  rw [← Module.End.mul_apply, ← Module.End.mul_apply, ← LinearMap.sub_apply,
    colAct_commutator hq hp hp]
  induction h using Submodule.span_induction with
  | mem w h =>
    obtain ⟨a, b, h, rfl⟩ := h
    rw [LinearMap.add_apply, rowMon]
    change (_ ⊗ₜ[R] _ + _ ⊗ₜ[R] _) = _
    rw [rootE_rootF hp, rootE_rootF hp, colK_single, colK_single, ← ev_add_ev h, ← ev_add_ev h]
    simp only [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, ← add_smul]
    congr 1
    rw [← qintOf_sub_add]
    ring
  | zero => rw [map_zero, smul_zero]
  | add x y _ _ hx hy => rw [map_add, hx, hy, smul_add]
  | smul r x _ hx => rw [map_smul, hx, smul_comm]

end QOU.Mass.QuantumSl2.Alg
