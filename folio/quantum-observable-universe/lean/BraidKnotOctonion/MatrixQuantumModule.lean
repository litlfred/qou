import BraidKnotOctonion.MatrixQuantum
import BraidKnotOctonion.MatrixWeights
import MathlibExt.QuantumCasimir.Existence

/-!
# The action of `U_q(𝔰𝔩_{m+1})` on polynomials in a matrix

`E_i`, `F_i` act on the columns `i`, `i+1` (`pairRep`). On the polynomials with row degrees `ν` this is a weight module of
`U_q(𝔰𝔩_{m+1})` (`rowsQuantum`).

*Proof.* `[E_i, F_i]` is the relation for two columns. For `i ≠ j` the operators `E_i`, `F_j` are sums of products of operators on one
column. Such operators commute if the columns differ, and `commute_AB`, `commute_BA` treat a common column. The Serre relations follow
from the other relations (`QPre.serre_F`). ∎

Base ring: any commutative ring in which `q − q⁻¹` and the quantum integers are units.

-- Ref: [toledano-laredo2000] §6.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QuantumWeight QuantumWeight.QWt

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- Mathlib no longer finds this instance through the `MFock` abbreviation inside `Module.End`. -/
noncomputable local instance instAddCommGroupMFock : AddCommGroup (MFock R m n) := Finsupp.instAddCommGroup

/-- An operator on the column `c`. -/
noncomputable def col1 (c : Fin (m + 1)) (X : Module.End R (Fock R n)) : Module.End R (MFock R m n) :=
  Finsupp.lsum R fun M => LinearMap.toSpanSingleton R _ (Finsupp.lmapDomain R R (Function.update M c) (X (Finsupp.single (M c) 1)))

theorem col1_mon (c : Fin (m + 1)) (X : Module.End R (Fock R n)) (M : Exps m n) : col1 c X (Finsupp.single M 1) =
    Finsupp.lmapDomain R R (Function.update M c) (X (Finsupp.single (M c) 1)) := by
  rw [col1, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]

theorem lmap_mon (M : Exps m n) (c : Fin (m + 1)) (e : Fin (n + 1) → ℕ) :
    Finsupp.lmapDomain R R (Function.update M c) (Finsupp.single e 1) = Finsupp.single (Function.update M c e) 1 :=
  Finsupp.mapDomain_single

theorem col1_lmap (c : Fin (m + 1)) (X : Module.End R (Fock R n)) (M : Exps m n) (f : Fock R n) :
    col1 c X (Finsupp.lmapDomain R R (Function.update M c) f) = Finsupp.lmapDomain R R (Function.update M c) (X f) :=
  LinearMap.congr_fun (show col1 c X ∘ₗ Finsupp.lmapDomain R R (Function.update M c) = Finsupp.lmapDomain R R (Function.update M c) ∘ₗ X from
    SymWords.ext_mon fun e => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, lmap_mon, col1_mon, Function.update_self]
      exact congrArg (fun g => Finsupp.lmapDomain R R g _) (funext fun e' => Function.update_idem _ _ _)) f

theorem col1_mul (c : Fin (m + 1)) (X Y : Module.End R (Fock R n)) : col1 c (X * Y) = (col1 c X * col1 c Y : Module.End R (MFock R m n)) :=
  ext_M fun M => by rw [Module.End.mul_apply, col1_mon, col1_mon, col1_lmap, Module.End.mul_apply]

theorem col1_monOp (c : Fin (m + 1)) (f : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (g : (Fin (n + 1) → ℕ) → R) (M : Exps m n) :
    col1 c (monOp f g) (Finsupp.single M 1) = g (M c) • Finsupp.single (Function.update M c (f (M c))) 1 := by
  rw [col1_mon, monOp_single, map_smul, lmap_mon]

theorem col1_commute {c c' : Fin (m + 1)} (f f' : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (g g' : (Fin (n + 1) → ℕ) → R)
    (h : c = c' → Commute (monOp f g : Module.End R (Fock R n)) (monOp f' g')) :
    Commute (col1 c (monOp f g) : Module.End R (MFock R m n)) (col1 c' (monOp f' g')) := by
  by_cases hc : c = c'
  · subst hc
    change _ * _ = _ * _
    rw [← col1_mul, ← col1_mul, (h rfl).eq]
  · refine ext_M fun M => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, col1_monOp, col1_monOp, map_smul, map_smul, col1_monOp, col1_monOp,
      Function.update_of_ne hc, Function.update_of_ne (Ne.symm hc), smul_smul, smul_smul, mul_comm, Function.update_comm hc]

section Pieces

variable (q qi : R)

/-- The factors of `E` and `F`. -/
noncomputable def eA (p : ℕ) : Module.End R (Fock R n) := monOp (up p) fun a => q ^ above p a
noncomputable def eB (p : ℕ) : Module.End R (Fock R n) := monOp (dn p) fun b => qintOf q qi (ev p b) * qi ^ above p b
noncomputable def fA (p : ℕ) : Module.End R (Fock R n) := monOp (dn p) fun a => qintOf q qi (ev p a) * qi ^ below p a
noncomputable def fB (p : ℕ) : Module.End R (Fock R n) := monOp (up p) fun b => q ^ below p b

variable {q qi}

theorem commute_AB {p l : ℕ} (hp : p < n + 1) (hl : l < n + 1) : Commute (eA q p : Module.End R (Fock R n)) (fB q l) :=
  SymWords.ext_mon fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply, eA, fB, monOp_single, monOp_single, map_smul, map_smul, monOp_single, monOp_single,
      smul_smul, smul_smul, up_up_comm]
    refine congrArg (· • _) ?_
    rw [above_up a hl, below_up a hp]
    split_ifs <;> ring

theorem commute_BA {p l : ℕ} (hp : p < n + 1) (hl : l < n + 1) : Commute (eB q qi p : Module.End R (Fock R n)) (fA q qi l) :=
  SymWords.ext_mon fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply, eB, fA, monOp_single, monOp_single, map_smul, map_smul, monOp_single, monOp_single,
      smul_smul, smul_smul, dn_dn_comm]
    refine congrArg (· • _) ?_
    by_cases h0 : ev l a = 0
    · rw [h0, qintOf_zero, ev_dn _ hp, h0, Nat.zero_sub, qintOf_zero]; ring
    by_cases h1 : ev p a = 0
    · rw [h1, qintOf_zero, ev_dn _ hl, h1, Nat.zero_sub, qintOf_zero]; ring
    rw [ev_dn a hl, ev_dn a hp, ← above_dn a hl p h0, ← below_dn a hp l h1]
    by_cases h : p = l
    · subst h
      simp only [lt_irrefl, if_false, add_zero]; ring
    · rw [if_neg h, if_neg (Ne.symm h), Nat.sub_zero, Nat.sub_zero]
      split_ifs <;> ring

end Pieces

/-! ### The module -/

theorem lift2_opT {j j' : Fin (m + 1)} (h : j ≠ j') (f f' : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (g g' : (Fin (n + 1) → ℕ) → R) :
    lift2 h (opT _ _ (monOp f g ⊗ₜ[R] monOp f' g')) = (col1 j (monOp f g) * col1 j' (monOp f' g') : Module.End R (MFock R m n)) :=
  ext_M fun M => by
    rw [lift2_mon, opT_rowMon, map_smul, mslot_mon, Module.End.mul_apply, col1_monOp, map_smul, col1_monOp, Function.update_of_ne h, smul_smul,
      mul_comm]
    refine congrArg (fun N => _ • Finsupp.single N 1) (funext fun c => ?_)
    simp only [put, Function.update_apply]

variable {s si : R} (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)))

/-- `E_i`. -/
noncomputable def qE (s si : R) (i : Fin m) : Module.End R (MFock R m n) :=
  lift2 (Fin.castSucc_lt_succ (i := i)).ne (rowE (s ^ 2) (si ^ 2) n)

/-- `F_i`. -/
noncomputable def qF (s si : R) (i : Fin m) : Module.End R (MFock R m n) :=
  lift2 (Fin.castSucc_lt_succ (i := i)).ne (rowF (s ^ 2) (si ^ 2) n)

theorem qE_eq (i : Fin m) : (qE s si i : Module.End R (MFock R m n)) =
    ∑ p ∈ Finset.range (n + 1), col1 i.castSucc (eA (s ^ 2) p) * col1 i.succ (eB (s ^ 2) (si ^ 2) p) := by
  rw [qE, rowE, map_sum]; exact Finset.sum_congr rfl fun p _ => lift2_opT _ _ _ _ _

theorem qF_eq (i : Fin m) : (qF s si i : Module.End R (MFock R m n)) =
    ∑ p ∈ Finset.range (n + 1), col1 i.castSucc (fA (s ^ 2) (si ^ 2) p) * col1 i.succ (fB (s ^ 2) p) := by
  rw [qF, rowF, map_sum]; exact Finset.sum_congr rfl fun p _ => lift2_opT _ _ _ _ _

theorem qE_qF_commute {i j : Fin m} (h : i ≠ j) : Commute (qE s si i : Module.End R (MFock R m n)) (qF s si j) := by
  rw [qE_eq, qF_eq]
  refine Commute.sum_left _ _ _ fun p hp => Commute.sum_right _ _ _ fun l hl => ?_
  rw [Finset.mem_range] at hp hl
  have h1 : i.castSucc ≠ j.castSucc := fun e => h (Fin.castSucc_injective _ e)
  have h2 : i.succ ≠ j.succ := fun e => h (Fin.succ_injective _ e)
  exact ((col1_commute _ _ _ _ fun e => absurd e h1).mul_right (col1_commute _ _ _ _ fun _ => commute_AB hp hl)).mul_left
    ((col1_commute _ _ _ _ fun _ => commute_BA hp hl).mul_right (col1_commute _ _ _ _ fun e => absurd e h2))

theorem update_move {a b : Fin (m + 1)} (hab : a ≠ b) (p : Fin (n + 1)) (M : Exps m n) :
    Function.update (Function.update M b (dn p (M b))) a (up p (M a)) = inc p a (dec p b M) := funext fun c => funext fun l => by
  by_cases h1 : c = a
  · subst h1
    simp only [Function.update_self, inc, dec, Alg.up, true_and, hab, false_and, if_false, Fin.ext_iff]
  · rw [Function.update_of_ne h1]
    by_cases h2 : c = b
    · subst h2
      simp only [Function.update_self, inc, dec, Alg.dn, h1, false_and, if_false, true_and, Fin.ext_iff]
    · rw [Function.update_of_ne h2]
      simp only [inc, dec, h1, h2, false_and, if_false]

/-- `E_i` moves one factor from the column `i+1` to the column `i`. -/
theorem qE_mon (i : Fin m) (M : Exps m n) : ∃ c : Fin (n + 1) → R, (∀ p, M i.succ p = 0 → c p = 0) ∧
    qE s si i (Finsupp.single M 1) = ∑ p, c p • (Finsupp.single (inc p i.castSucc (dec p i.succ M)) 1 : MFock R m n) := by
  have hne := (Fin.castSucc_lt_succ (i := i)).ne
  refine ⟨fun p => qintOf (s ^ 2) (si ^ 2) (M i.succ p) * (si ^ 2) ^ above p (M i.succ) * (s ^ 2) ^ above p (M i.castSucc),
    fun p h => by simp only [h, qintOf_zero, zero_mul], ?_⟩
  rw [qE_eq, LinearMap.sum_apply, Finset.sum_range]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Module.End.mul_apply, eA, eB, col1_monOp, map_smul, col1_monOp, Function.update_of_ne hne, smul_smul, update_move hne, ev_eq _ p.2]

theorem qF_mon (i : Fin m) (M : Exps m n) : ∃ c : Fin (n + 1) → R, (∀ p, M i.castSucc p = 0 → c p = 0) ∧
    qF s si i (Finsupp.single M 1) = ∑ p, c p • (Finsupp.single (inc p i.succ (dec p i.castSucc M)) 1 : MFock R m n) := by
  have hne := (Fin.castSucc_lt_succ (i := i)).ne
  refine ⟨fun p => (s ^ 2) ^ below p (M i.succ) * (qintOf (s ^ 2) (si ^ 2) (M i.castSucc p) * (si ^ 2) ^ below p (M i.castSucc)),
    fun p h => by simp only [h, qintOf_zero, zero_mul, mul_zero], ?_⟩
  rw [qF_eq, LinearMap.sum_apply, Finset.sum_range]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Module.End.mul_apply, fA, fB, col1_monOp, map_smul, col1_monOp, Function.update_of_ne hne, smul_smul, Function.update_comm hne.symm,
    update_move hne.symm, ev_eq _ p.2]

/-- Operators that move one factor between two columns. -/
theorem move_stable {X : Module.End R (MFock R m n)} {a b : Fin (m + 1)} (h : ∀ M : Exps m n, ∃ c : Fin (n + 1) → R,
    (∀ p, M b p = 0 → c p = 0) ∧ X (Finsupp.single M 1) = ∑ p, c p • (Finsupp.single (inc p a (dec p b M)) 1 : MFock R m n))
    (ν : Fin (n + 1) → ℕ) : ∀ f ∈ rows R m ν, X f ∈ rows R m ν := rows_stable fun M hM => by
  obtain ⟨c, hc, e⟩ := h M
  rw [e]
  refine Submodule.sum_mem _ fun p _ => ?_
  by_cases h0 : M b p = 0
  · rw [hc p h0, zero_smul]; exact Submodule.zero_mem _
  · exact Submodule.smul_mem _ _ (mon_mem_rows fun l => (sum_inc_dec h0 l).trans (hM l))

theorem move_shift {X : Module.End R (MFock R m n)} {a b : Fin (m + 1)} (h : ∀ M : Exps m n, ∃ c : Fin (n + 1) → R,
    (∀ p, M b p = 0 → c p = 0) ∧ X (Finsupp.single M 1) = ∑ p, c p • (Finsupp.single (inc p a (dec p b M)) 1 : MFock R m n))
    {β : Fin m → ℤ} (hβ : ∀ (M : Exps m n) p, M b p ≠ 0 → wt (inc p a (dec p b M)) = wt M + β) : Shift X β := fun μ => ext_M fun M => by
  obtain ⟨c, hc, e⟩ := h M
  rw [Module.End.mul_apply, Module.End.mul_apply, wtP_mon, e, map_sum]
  have h1 : ∀ p, wtP R m n (μ + β) (c p • Finsupp.single (inc p a (dec p b M)) 1) =
      if wt M = μ then c p • Finsupp.single (inc p a (dec p b M)) 1 else 0 := fun p => by
    by_cases h0 : M b p = 0
    · rw [hc p h0, zero_smul, map_zero, ite_self]
    · rw [map_smul, wtP_mon, hβ M p h0]
      by_cases h1 : wt M = μ
      · rw [if_pos h1, if_pos (by rw [h1])]
      · rw [if_neg h1, if_neg fun h2 => h1 (add_right_cancel h2), smul_zero]
  simp only [h1]
  split_ifs
  · exact e
  · rw [map_zero, Finset.sum_const_zero]

include hsi hu' hu in
/-- `[E_i, F_i]` on a monomial. -/
theorem qE_qF_self (q : Rˣ) (hq : (q : R) = s ^ 2) (hqi : ((q⁻¹ : Rˣ) : R) = si ^ 2) (i : Fin m) (M : Exps m n) :
    (qE s si i * qF s si i - qF s si i * qE s si i : Module.End R (MFock R m n)) (Finsupp.single M 1) = qIntZ q (wt M i) • (Finsupp.single M 1 : MFock R m n) := by
  have hne := (Fin.castSucc_lt_succ (i := i)).ne
  have h := LinearMap.congr_fun (pairRep (m := m) (n := n) hsi hu' hu hne).EF (Finsupp.single M 1)
  have hK : ∀ x y : R, lift2 hne (rowK x y n) (Finsupp.single M 1) =
      (x ^ cdeg M i.castSucc * y ^ cdeg M i.succ) • (Finsupp.single M 1 : MFock R m n) := fun x y => by
    rw [lift2_mon, rowK, diagOp_rowMon, map_smul, mslot_mon, put_self]; rfl
  have h2 : ((s ^ 2 - si ^ 2) * qIntZ q (wt M i) : R) = (s ^ 2) ^ cdeg M i.castSucc * (si ^ 2) ^ cdeg M i.succ -
      (si ^ 2) ^ cdeg M i.castSucc * (s ^ 2) ^ cdeg M i.succ := by
    rw [← hq, ← hqi, sub_mul_qIntZ, wt, zpow_sub, zpow_natCast, zpow_natCast, neg_sub, zpow_sub, zpow_natCast, zpow_natCast, ← inv_pow,
      ← inv_pow]
    simp only [Units.val_mul, Units.val_pow_eq_pow_val]
    ring
  obtain ⟨w, hw⟩ := hu'
  have h3 : (s ^ 2 - si ^ 2) • ((qE s si i * qF s si i - qF s si i * qE s si i : Module.End R (MFock R m n)) (Finsupp.single M 1)) =
      (s ^ 2 - si ^ 2) • qIntZ q (wt M i) • (Finsupp.single M 1 : MFock R m n) := by
    refine Eq.trans h ?_
    rw [smul_smul, h2]
    exact (congrArg₂ _ (hK _ _) (hK _ _)).trans (sub_smul _ _ _).symm
  rw [← hw] at h3
  exact smul_left_cancel w h3

/-- The operators of `U_q(𝔰𝔩_{m+1})` on `rows ν`, without the Serre relations. -/
noncomputable def rowsQuantumPre (q : Rˣ) (hq : (q : R) = s ^ 2) (hqi : ((q⁻¹ : Rˣ) : R) = si ^ 2) (ν : Fin (n + 1) → ℕ) :
    QPre q (cartanA m) (fun _ => 1) (Module.End R (rows R m ν)) :=
  rowsPre q ν (qE s si) (qF s si) (fun i => move_stable (qE_mon i) ν) (fun i => move_stable (qF_mon i) ν)
    (fun i => move_shift (qE_mon i) fun _ _ h => wt_raise h)
    (fun i => move_shift (qF_mon i) fun _ _ h => (wt_lower h).trans (sub_eq_add_neg _ _)) fun i j M => by
      by_cases h : i = j
      · subst h; rw [if_pos rfl]; exact qE_qF_self hsi hu' hu q hq hqi i M
      · rw [if_neg h, (qE_qF_commute h).eq, sub_self]; rfl

/-- **`U_q(𝔰𝔩_{m+1})` on the polynomials with row degrees `ν`.** -/
noncomputable def rowsQuantum (q : Rˣ) (hq : (q : R) = s ^ 2) (hqi : ((q⁻¹ : Rˣ) : R) = si ^ 2)
    (hU : ∀ r : ℤ, r ≠ 0 → IsUnit (qIntZ (A := R) q r)) (ν : Fin (n + 1) → ℕ) :
    QWt q (cartanA m) (fun _ => 1) (Module.End R (rows R m ν)) :=
  have hδ : ∀ _ : Fin m, IsUnit (((q ^ 1 : Rˣ) : R) - (((q ^ 1)⁻¹ : Rˣ) : R)) := fun _ => by rw [pow_one, hq, hqi]; exact hu'
  have hU' : ∀ (_ : Fin m) (r : ℤ), r ≠ 0 → IsUnit (qIntZ (A := R) (q ^ 1) r) := fun _ r hr => by rw [pow_one]; exact hU r hr
  let ρ := rowsQuantumPre (m := m) hsi hu' hu q hq hqi ν
  { E := ρ.E
    F := ρ.F
    S := ρ.S
    P := ρ.P
    P_mul := ρ.P_mul
    P_sum := ρ.P_sum
    E_P := ρ.E_P
    F_P := ρ.F_P
    EF := ρ.EF
    serre_E := fun _ _ h => ρ.serre_E (finType_cartanA m) cartanA_nonpos hδ hU' h
    serre_F := fun _ _ h => ρ.serre_F (finType_cartanA m) cartanA_nonpos hδ hU' h }

/-! ### The classical module -/

theorem mE_move (a b : Fin (m + 1)) (M : Exps m n) : ∃ c : Fin (n + 1) → R, (∀ p, M b p = 0 → c p = 0) ∧
    mE R m n a b (Finsupp.single M 1) = ∑ p, c p • (Finsupp.single (inc p a (dec p b M)) 1 : MFock R m n) :=
  ⟨fun p => (M b p : R), fun p h => by simp only [h, Nat.cast_zero], mE_mon a b M⟩

/-- The Serre relation at `q = 1`, from `[X, Y] = 0` or from `[X, [X, Y]] = 0`. -/
theorem serre_one {A : Type*} [Ring A] [Algebra R A] (i j : Fin m) (h : i ≠ j) {X Y : A}
    (h0 : cartanA m i j = 0 → X * Y = Y * X) (h1 : cartanA m i j = -1 → X * (X * Y - Y * X) = (X * Y - Y * X) * X) :
    serre ((1 : Rˣ) ^ 1) (1 - cartanA m i j).toNat X Y = 0 := by
  rcases show cartanA m i j = 0 ∨ cartanA m i j = -1 from by
    rw [cartanA, if_neg fun e => h (Fin.ext e)]; split_ifs <;> simp with e | e
  · have := h0 e
    rw [e, show ((1 : ℤ) - 0).toNat = 1 from rfl, serre, Finset.sum_range_succ, Finset.sum_range_one, one_pow]
    simp [qBinom_one, this]
  · have := h1 e
    rw [e, show ((1 : ℤ) - -1).toNat = 2 from rfl, serre, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one, one_pow]
    simp only [qBinom_one, Nat.choose_zero_right, Nat.choose_one_right, Nat.choose_self, pow_zero, pow_one, Nat.cast_one, Nat.cast_ofNat,
      one_smul, mul_one, one_mul, neg_mul, neg_smul, even_two, Even.neg_pow, one_pow, Nat.sub_zero, Nat.sub_self]
    rw [show 2 - 1 = 1 from rfl, pow_one, two_smul, ← sub_eq_zero.2 this]
    noncomm_ring

open QOU.BraidsAndKnots.CasimirFlatness in
/-- The Serre relations of `𝔤𝔩_{m+1}`, for `x_ab` and `x_cd` with `(a, b) = (i, i+1)`, `(c, d) = (j, j+1)` or both transposed. -/
theorem gl_serre {A : Type*} [Ring A] [Algebra R A] {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) {i j : Fin m} (h : i ≠ j) :
    serre ((1 : Rˣ) ^ 1) (1 - cartanA m i j).toNat (x i.castSucc i.succ) (x j.castSucc j.succ) = 0 ∧
      serre ((1 : Rˣ) ^ 1) (1 - cartanA m i j).toNat (x i.succ i.castSucc) (x j.succ j.castSucc) = 0 := by
  have h1 : ∀ {a b c d : Fin (m + 1)}, a ≠ b → ¬(b = c ∧ d = a) → x a b * (x a b * x c d - x c d * x a b) =
      (x a b * x c d - x c d * x a b) * x a b := fun {a b c d} hab hno => by
    rw [← sub_eq_zero, hx]
    by_cases hb : b = c
    · have hd : d ≠ a := fun e => hno ⟨hb, e⟩
      rw [if_pos hb, if_neg hd, sub_zero, hx, if_neg hab.symm, if_neg hd, sub_zero]
    · by_cases hd : d = a
      · have e := hx a b c b
        rw [if_neg hb, if_neg hab.symm, sub_zero] at e
        rw [if_neg hb, if_pos hd, zero_sub, mul_neg, neg_mul, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub, e, neg_zero]
      · rw [if_neg hb, if_neg hd, sub_zero, mul_zero, zero_mul, sub_zero]
  have h2 : ¬(i.succ = j.castSucc ∧ j.succ = i.castSucc) := fun e => by
    have e1 := congrArg Fin.val e.1
    have e2 := congrArg Fin.val e.2
    simp only [Fin.val_succ, Fin.coe_castSucc] at e1 e2
    omega
  have hc : cartanA m i j = 0 → i.succ ≠ j.castSucc ∧ j.succ ≠ i.castSucc := fun h => by
    simp only [cartanA] at h
    simp only [ne_eq, Fin.ext_iff, Fin.val_succ, Fin.coe_castSucc]
    split_ifs at h <;> omega
  have hne := (Fin.castSucc_lt_succ (i := i)).ne
  exact ⟨serre_one i j h (fun h0 => (commute_of_ne hx (hc h0).1 (hc h0).2).eq) fun _ => h1 hne h2,
    serre_one i j h (fun h0 => (commute_of_ne hx (hc h0).2.symm (hc h0).1.symm).eq) fun _ => h1 hne.symm fun e => h2 ⟨e.2.symm, e.1.symm⟩⟩

/-- **`𝔰𝔩_{m+1}` on the polynomials with row degrees `ν`.** -/
noncomputable def rowsClassical (R : Type*) [CommRing R] (m : ℕ) (ν : Fin (n + 1) → ℕ) :
    QWt (1 : Rˣ) (cartanA m) (fun _ => 1) (Module.End R (rows R m ν)) :=
  let ρ : QPre (1 : Rˣ) (cartanA m) (fun _ => 1) (Module.End R (rows R m ν)) :=
    rowsPre 1 ν (fun i => mE R m n i.castSucc i.succ) (fun i => mE R m n i.succ i.castSucc) (fun i => mE_stable ν _ _) (fun i => mE_stable ν _ _)
      (fun i => move_shift (mE_move _ _) fun _ _ h => wt_raise h)
      (fun i => move_shift (mE_move _ _) fun _ _ h => (wt_lower h).trans (sub_eq_add_neg _ _)) fun i j M => by
        rw [mE_relations]
        by_cases h : i = j
        · subst h
          rw [if_pos rfl, if_pos rfl, if_pos rfl, LinearMap.sub_apply, mE_self, mE_self, qIntZ_one, wt, ← sub_smul]
          refine congrArg (· • _) ?_
          push_cast [cdeg]; rfl
        · rw [if_neg fun e => h (Fin.succ_injective _ e), if_neg fun e => h (Fin.castSucc_injective _ e).symm, if_neg h, sub_zero]; rfl
  { E := ρ.E
    F := ρ.F
    S := ρ.S
    P := ρ.P
    P_mul := ρ.P_mul
    P_sum := ρ.P_sum
    E_P := ρ.E_P
    F_P := ρ.F_P
    EF := ρ.EF
    serre_E := fun _ _ h => (gl_serre (rE_relations (R := R) (m := m) ν) h).1
    serre_F := fun _ _ h => (gl_serre (rE_relations (R := R) (m := m) ν) h).2 }

end QOU.SchurWeyl.MatrixFock
