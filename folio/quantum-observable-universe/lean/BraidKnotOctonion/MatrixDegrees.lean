import BraidKnotOctonion.MatrixSites
import BraidKnotOctonion.SymmetricTransfer
import Mathlib.Algebra.Algebra.Rat

/-!
# Diagonal operators by the degrees of the factors

* `dgT mon g`: multiplication of a basis tensor by `g(d₀, …, d_m)`, with `d_a` the degree at the factor `a`.
* `commute_dgT`: an operator that commutes with the degree at every factor commutes with every product `∏_a g_a(d_a)`.
* `permE_dgT`: the exchange of factors.
* `exists_rows_unit`: an operator that commutes with the total exponent of each `x_l` acts on the polynomials with row degrees `ν`.

Base ring: a commutative `ℚ`-algebra where degrees are compared.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.QuantumGLRing
  QOU.SchurWeyl.PolyR QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.PolyBraid QOU.SchurWeyl.CasimirSites

variable {R : Type*} [CommRing R] {m n N D : ℕ}

/-- The degrees at the factors. -/
def degs (mon : Num n N D) (w : Fin (m + 1) → Fin D) (a : Fin (m + 1)) : ℕ := ∑ l, (mon (w a)).1 l

/-- Multiplication by a function of the degrees at the factors. -/
def dgT (mon : Num n N D) : ((Fin (m + 1) → ℕ) → R) →* Module.End R (Tensor R D (m + 1)) where
  toFun g := { toFun := fun ψ w => g (degs mon w) * ψ w
               map_add' := fun _ _ => funext fun _ => mul_add _ _ _
               map_smul' := fun _ _ => funext fun _ => mul_left_comm _ _ _ }
  map_one' := LinearMap.ext fun _ => funext fun _ => one_mul _
  map_mul' _ _ := LinearMap.ext fun _ => funext fun _ => mul_assoc _ _ _

theorem dgT_apply (mon : Num n N D) (g : (Fin (m + 1) → ℕ) → R) (ψ : Tensor R D (m + 1)) (w : Fin (m + 1) → Fin D) :
    dgT mon g ψ w = g (degs mon w) * ψ w := rfl

theorem degS_eq (mon : Num n N D) (a : Fin (m + 1)) (g : ℕ → R) : degS mon a g = dgT mon fun d => g (d a) :=
  LinearMap.ext fun ψ => funext fun w => by
    rw [degS, siteEnd_apply, dg_apply, dgT_apply]
    refine congrArg (_ * ψ ·) (funext fun x => ?_)
    by_cases h : x = a
    · subst h; exact repl_site (one x) w _ 0
    · exact repl_off _ _ _ fun _ => Ne.symm h

/-- The exchange of factors. -/
theorem permE_dgT (mon : Num n N D) (π : Equiv.Perm (Fin (m + 1))) (g : (Fin (m + 1) → ℕ) → R) :
    dgT mon g * permE R D π = permE R D π * dgT mon fun d => g (d ∘ π.symm) := LinearMap.ext fun ψ => funext fun w => by
  change g (degs mon w) * ψ (w ∘ π) = g (degs mon (w ∘ π) ∘ π.symm) * ψ (w ∘ π)
  refine congrArg (g · * _) (funext fun a => ?_)
  simp only [degs, Function.comp_apply, Equiv.apply_symm_apply]

theorem dgT_prod (mon : Num n N D) (g : Fin (m + 1) → ℕ → R) :
    (dgT mon fun d => ∏ a, g a (d a) : Module.End R (Tensor R D (m + 1))) = (List.ofFn fun a => degS mon a (g a)).prod := by
  rw [show (List.ofFn fun a => degS mon a (g a)) = (List.ofFn fun a (d : Fin (m + 1) → ℕ) => g a (d a)).map (dgT mon) from by
    rw [List.map_ofFn]; exact congrArg _ (funext fun a => degS_eq mon a (g a)), ← map_list_prod, List.prod_ofFn]
  exact congrArg _ (funext fun d => (Finset.prod_apply d _ fun a (d : Fin (m + 1) → ℕ) => g a (d a)).symm)

theorem commute_dgT (mon : Num n N D) {X : Module.End R (Tensor R D (m + 1))} (h : ∀ a g, Commute X (degS mon a g))
    (g : Fin (m + 1) → ℕ → R) : Commute X (dgT mon fun d => ∏ a, g a (d a)) := by
  rw [dgT_prod]
  refine Commute.list_prod_right _ _ fun Y hY => ?_
  obtain ⟨a, rfl⟩ := (List.mem_ofFn' _ _).1 hY
  exact h a _

theorem sum_swap_mul (j : Fin m) (d : Fin (m + 1) → ℕ) : (∑ a, (Equiv.swap j.castSucc j.succ a : ℕ) * d a) + d j.succ =
    (∑ a : Fin (m + 1), (a : ℕ) * d a) + d j.castSucc := by
  have h : ∀ a : Fin (m + 1), (Equiv.swap j.castSucc j.succ a : ℕ) * d a + (if a = j.succ then d a else 0) =
      (a : ℕ) * d a + if a = j.castSucc then d a else 0 := fun a => by
    have hne := (Fin.castSucc_lt_succ (i := j)).ne
    by_cases h1 : a = j.castSucc
    · subst h1
      rw [Equiv.swap_apply_left, if_neg hne, if_pos rfl, add_zero, Fin.val_succ, Fin.coe_castSucc, Nat.succ_mul]
    · by_cases h2 : a = j.succ
      · subst h2
        rw [Equiv.swap_apply_right, if_neg h1, if_pos rfl, add_zero, Fin.val_succ, Fin.coe_castSucc, Nat.succ_mul]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, if_neg h1, if_neg h2]
  have h2 := Finset.sum_congr (rfl : Finset.univ = Finset.univ) fun a _ => h a
  rwa [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ, Finset.sum_ite_eq' Finset.univ,
    if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _)] at h2

/-- `∏_a s^{a d_a}`. -/
def ramp (mon : Num n N D) (s : R) : Module.End R (Tensor R D (m + 1)) := dgT mon fun d => ∏ a : Fin (m + 1), s ^ ((a : ℕ) * d a)

theorem move_past {A : Type*} [Monoid A] {u p t h : A} (h1 : u * p = p * t) (h2 : h * t = t * h) (x : A) :
    u * (p * h * x) = p * (h * (t * x)) := by
  rw [mul_assoc p, ← mul_assoc u, h1, mul_assoc p t, ← mul_assoc t h, ← h2, mul_assoc h]

/-- **Two twists of a braiding agree up to conjugation.** Let `H` commute with the degrees at all factors. Conjugation by `∏_a s^{a d_a}`
carries `P_j H (−1)^{d_j} s^{d_j + d_{j+1}}` to `P_j H (−s²)^{d_j}`. -/
theorem ramp_twist (mon : Num n N D) (s : R) (j : Fin m) {H : Module.End R (Tensor R D (m + 1))} (hH : ∀ a g, Commute H (degS mon a g)) :
    ramp mon s * (permE R D (Equiv.swap j.castSucc j.succ) * H * (degS mon j.castSucc (fun d => (-1) ^ d) *
      (degS mon j.castSucc (fun d => s ^ d) * degS mon j.succ fun d => s ^ d))) =
      permE R D (Equiv.swap j.castSucc j.succ) * H * degS mon j.castSucc (fun d => (-s ^ 2) ^ d) * ramp mon s := by
  have h1 : ramp mon s * permE R D (Equiv.swap j.castSucc j.succ) =
      permE R D (Equiv.swap j.castSucc j.succ) * dgT mon fun d => ∏ a : Fin (m + 1), s ^ ((Equiv.swap j.castSucc j.succ a : ℕ) * d a) := by
    rw [ramp, permE_dgT]
    refine congrArg (_ * dgT mon ·) (funext fun d => ?_)
    rw [← Equiv.prod_comp (Equiv.swap j.castSucc j.succ)]
    refine Finset.prod_congr rfl fun a _ => ?_
    rw [Equiv.symm_swap, Function.comp_apply, Equiv.swap_apply_self]
  have h2 := commute_dgT mon hH fun a d => s ^ ((Equiv.swap j.castSucc j.succ a : ℕ) * d)
  refine Eq.trans (b := permE R D (Equiv.swap j.castSucc j.succ) * (H * ((dgT mon fun d => ∏ a : Fin (m + 1),
    s ^ ((Equiv.swap j.castSucc j.succ a : ℕ) * d a)) * (degS mon j.castSucc (fun d => (-1) ^ d) *
      (degS mon j.castSucc (fun d => s ^ d) * degS mon j.succ fun d => s ^ d))))) ?_ ?_
  · exact move_past h1 h2.eq _
  rw [mul_assoc (permE R D _), mul_assoc (permE R D _), mul_assoc H, ramp, degS_eq, degS_eq, degS_eq, degS_eq, ← map_mul, ← map_mul,
    ← map_mul, ← map_mul]
  refine congrArg (fun g => _ * (H * dgT mon g)) (funext fun d => ?_)
  have h3 := congrArg (s ^ ·) (sum_swap_mul j d)
  simp only [pow_add, ← Finset.prod_pow_eq_pow_sum] at h3
  change _ * ((-1) ^ d j.castSucc * (s ^ d j.castSucc * s ^ d j.succ)) = (-s ^ 2) ^ d j.castSucc * _
  rw [neg_pow (s ^ 2), ← pow_mul, two_mul, pow_add]
  linear_combination ((-1) ^ d j.castSucc * s ^ d j.castSucc) * h3

theorem ramp_unit (mon : Num n N D) {s si : R} (h : s * si = 1) :
    (ramp mon s * ramp mon si : Module.End R (Tensor R D (m + 1))) = 1 := by
  rw [ramp, ramp, ← map_mul, ← map_one (dgT mon)]
  refine congrArg _ (funext fun d => ?_)
  change (∏ a : Fin (m + 1), s ^ ((a : ℕ) * d a)) * (∏ a : Fin (m + 1), si ^ ((a : ℕ) * d a)) = 1
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_eq_one fun a _ => by rw [← mul_pow, h, one_pow]

theorem ramp_commute (mon : Num n N D) (s : R) (l : Fin (n + 1)) :
    Commute (ramp mon s : Module.End R (Tensor R D (m + 1))) (∑ a : Fin (m + 1), siteEnd (one a) (numP R mon l)) := by
  refine (commute_dgT mon (fun a g => Commute.sum_left _ _ _ fun b _ => ?_) fun a d => s ^ ((a : ℕ) * d)).symm
  by_cases h : b = a
  · subst h
    have h0 : Commute (numP R mon l) (dg 0 fun c => g (∑ l, (mon c).1 l) : Module.End R (Tensor R D 1)) :=
      LinearMap.ext fun ψ => funext fun w => by
        rw [Module.End.mul_apply, Module.End.mul_apply, numP, dg_apply, dg_apply, dg_apply, dg_apply]; ring
    exact h0.map (siteEnd (one b))
  · exact siteEnd_commute (disj_one h) _ _

/-- Multiplication by a function. -/
def mulD {W : Type*} (f : W → R) : Module.End R (W → R) where
  toFun ψ w := f w * ψ w
  map_add' _ _ := funext fun _ => mul_add _ _ _
  map_smul' _ _ := funext fun _ => mul_left_comm _ _ _

/-- An operator that commutes with multiplication by an integer function `c` commutes with every function of `c`. -/
theorem commute_mulD [Algebra ℚ R] {W : Type*} [Finite W] [DecidableEq W] {X : Module.End R (W → R)} {c : W → ℕ}
    (h : Commute X (mulD fun w => (c w : R))) (g : ℕ → R) : Commute X (mulD fun w => g (c w)) := by
  have he : ∀ (f : W → R) w, mulD f (Pi.single w 1) = f w • (Pi.single w 1 : W → R) := fun f w => funext fun w' => by
    change f w' * (Pi.single w 1 : W → R) w' = f w * (Pi.single w 1 : W → R) w'
    by_cases e : w' = w
    · rw [e]
    · rw [Pi.single_eq_of_ne e, mul_zero, mul_zero]
  refine LinearMap.pi_ext' fun w => LinearMap.ext_ring ?_
  change X (mulD _ (Pi.single w 1)) = mulD _ (X (Pi.single w 1))
  rw [he, map_smul]
  funext w'
  change g (c w) * X (Pi.single w 1) w' = g (c w') * X (Pi.single w 1) w'
  by_cases e : c w' = c w
  · rw [e]
  · have h2 := congrFun (LinearMap.congr_fun h.eq (Pi.single w 1)) w'
    change X (mulD _ (Pi.single w 1)) w' = (c w' : R) * X (Pi.single w 1) w' at h2
    rw [he, map_smul, Pi.smul_apply, smul_eq_mul, ← sub_eq_zero, ← sub_mul] at h2
    have hu : IsUnit ((c w : R) - (c w' : R)) := by
      have : (c w : R) - (c w' : R) = algebraMap ℚ R (c w - c w') := by rw [map_sub, map_natCast, map_natCast]
      rw [this]
      exact (isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun e' => e (by exact_mod_cast e'.symm))).map _
    rw [hu.mul_right_eq_zero.1 h2, mul_zero, mul_zero]

/-- An operator that commutes with the degree at a factor commutes with every function of it. -/
theorem commute_degS_of [Algebra ℚ R] (mon : Num n N D) {X : Module.End R (Tensor R D (m + 1))} {a : Fin (m + 1)}
    (h : Commute X (siteEnd (one a) (degP R mon))) (g : ℕ → R) : Commute X (degS mon a g) := by
  have h1 : siteEnd (one a) (degP R mon) = degS mon a fun d => (d : R) := rfl
  rw [h1, degS_eq] at h
  rw [degS_eq]
  exact commute_mulD (c := fun w => degs mon w a) h g

instance (ν : Fin (n + 1) → ℕ) (M : Exps m n) : Decidable (M ∈ rowSet m ν) := decidable_of_iff (∀ p, ∑ a, M a p = ν p) Iff.rfl

/-- **Operators on `rows ν` from operators on tensors.** If `Φ` commutes with the total exponent of each `x_l`, it carries the image of
`rows ν` to itself. -/
theorem exists_rows_unit [Algebra ℚ R] (mon : Num n N D) {ν : Fin (n + 1) → ℕ} (hν : ∑ l, ν l ≤ N)
    (Φ : (Module.End R (Tensor R D (m + 1)))ˣ)
    (h : ∀ l, Commute (Φ : Module.End R (Tensor R D (m + 1))) (∑ a : Fin (m + 1), siteEnd (one a) (numP R mon l))) :
    ∃ u : (Module.End R (rows R m ν))ˣ, (colL R m mon ∘ₗ (rows R m ν).subtype) ∘ₗ (u : Module.End R (rows R m ν)) =
      (Φ : Module.End R (Tensor R D (m + 1))) ∘ₗ (colL R m mon ∘ₗ (rows R m ν).subtype) := by
  have hdeg : ∀ {M : Exps m n}, M ∈ rowSet m ν → ∀ a, ∑ l, M a l ≤ N := fun hM a =>
    (Finset.sum_le_sum fun l _ => (Finset.single_le_sum (f := fun a => _) (fun _ _ => Nat.zero_le _) (Finset.mem_univ a)).trans_eq (hM l)).trans hν
  let word : rowSet m ν → Fin (m + 1) → Fin D := fun M a => mon.symm ⟨M.1 a, hdeg M.2 a⟩
  let ex : (Fin (m + 1) → Fin D) → Exps m n := fun w a => (mon (w a)).1
  let cnt : Fin (n + 1) → (Fin (m + 1) → Fin D) → ℕ := fun l w => ∑ a, (mon (w a)).1 l
  let L := colL R m mon ∘ₗ (rows R m ν).subtype
  let I : Tensor R D (m + 1) →ₗ[R] rows R m ν :=
    ∑ M : rowSet m ν, (LinearMap.toSpanSingleton R _ (⟨Finsupp.single M.1 1, mon_mem_rows M.2⟩ : rows R m ν)) ∘ₗ LinearMap.proj (word M)
  have hword : ∀ M : rowSet m ν, ex (word M) = M.1 := fun M => funext fun a => by
    change (mon (mon.symm _)).1 = _
    rw [Equiv.apply_symm_apply]
  have hI : ∀ ψ (M : Exps m n), (I ψ : MFock R m n) M = if h : M ∈ rowSet m ν then ψ (word ⟨M, h⟩) else 0 := fun ψ M => by
    rw [LinearMap.sum_apply, AddSubmonoidClass.coe_finset_sum, Finsupp.finset_sum_apply]
    have e : ∀ M' : rowSet m ν, (((LinearMap.toSpanSingleton R _ (⟨Finsupp.single M'.1 1, mon_mem_rows M'.2⟩ : rows R m ν)) ∘ₗ
        LinearMap.proj (word M')) ψ : MFock R m n) M = if M'.1 = M then ψ (word M') else 0 := fun M' => by
      change ψ (word M') * (Finsupp.single M'.1 1 : MFock R m n) M = _
      rw [Finsupp.single_apply, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_congr rfl fun M' _ => e M']
    split_ifs with h
    · rw [Finset.sum_eq_single_of_mem ⟨M, h⟩ (Finset.mem_univ _) fun M' _ hne => if_neg fun e => hne (Subtype.ext e), if_pos rfl]
    · exact Finset.sum_eq_zero fun M' _ => if_neg fun (e : M'.1 = M) => h (e ▸ M'.2)
  have hIL : I ∘ₗ L = LinearMap.id := LinearMap.ext fun f => Subtype.ext (Finsupp.ext fun M => by
    change (I (L f) : MFock R m n) M = (f : MFock R m n) M
    rw [hI]
    split_ifs with h
    · exact congrArg (f : MFock R m n) (hword ⟨M, h⟩)
    · by_contra e
      exact h (f.2 (Finsupp.mem_support_iff.2 (Ne.symm e))))
  have hLI : L ∘ₗ I = mulD fun w => if ex w ∈ rowSet m ν then 1 else 0 := LinearMap.ext fun ψ => funext fun w => by
    change (I ψ : MFock R m n) (ex w) = (if _ then (1 : R) else 0) * ψ w
    rw [hI]
    split_ifs with h
    · rw [one_mul]
      refine congrArg ψ (funext fun a => mon.injective (Subtype.ext ?_))
      exact congrFun (hword ⟨ex w, h⟩) a
    · rw [zero_mul]
  have hc : Commute (Φ : Module.End R (Tensor R D (m + 1))) (mulD fun w => if ex w ∈ rowSet m ν then 1 else 0) := by
    have h1 : ∀ l, Commute (Φ : Module.End R (Tensor R D (m + 1))) (mulD fun w => if cnt l w = ν l then 1 else 0) := fun l => by
      refine commute_mulD (c := cnt l) ?_ fun c => if c = ν l then 1 else 0
      have e : (∑ a : Fin (m + 1), siteEnd (one a) (numP R mon l)) = mulD fun w => (cnt l w : R) := LinearMap.ext fun ψ => funext fun w => by
        rw [LinearMap.sum_apply, Finset.sum_apply]
        change _ = ((∑ a, (mon (w a)).1 l : ℕ) : R) * ψ w
        rw [Nat.cast_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [siteEnd_apply, numP, dg_apply]
        refine congrArg (_ * ψ ·) (funext fun x => ?_)
        by_cases h : x = a
        · subst h; exact repl_site (one x) w _ 0
        · exact repl_off _ _ _ fun _ => Ne.symm h
      rw [← e]; exact h l
    have h2 : (mulD fun w => if ex w ∈ rowSet m ν then (1 : R) else 0) =
        (List.ofFn fun l => mulD fun w : Fin (m + 1) → Fin D => if cnt l w = ν l then (1 : R) else 0).prod := by
      have h3 : ∀ (r : ℕ) (f : Fin r → (Fin (m + 1) → Fin D) → R), (List.ofFn fun l => mulD (f l)).prod = mulD fun w => ∏ l, f l w := fun r => by
        induction r with
        | zero => intro f; exact LinearMap.ext fun ψ => funext fun w => (one_mul _).symm
        | succ r ih =>
          intro f
          rw [List.ofFn_succ, List.prod_cons, ih]
          refine LinearMap.ext fun ψ => funext fun w => ?_
          change f 0 w * ((∏ l : Fin r, f l.succ w) * ψ w) = (∏ l, f l w) * ψ w
          rw [Fin.prod_univ_succ, mul_assoc]
      rw [h3]
      refine congrArg mulD (funext fun w => ?_)
      by_cases hw : ex w ∈ rowSet m ν
      · rw [if_pos hw]
        exact (Finset.prod_eq_one fun l _ => if_pos (hw l)).symm
      · rw [if_neg hw]
        obtain ⟨l, hl⟩ := not_forall.1 hw
        exact (Finset.prod_eq_zero (Finset.mem_univ l) (if_neg hl)).symm
    rw [h2]
    refine Commute.list_prod_right _ _ fun Y hY => ?_
    obtain ⟨l, rfl⟩ := (List.mem_ofFn' _ _).1 hY
    exact h1 l
  exact SymmetricTransfer.exists_transfer Φ hIL hIL (by rw [hLI]; exact hc.eq)

end QOU.SchurWeyl.MatrixFock
