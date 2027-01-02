import BraidKnotOctonion.MatrixTits
import BraidKnotOctonion.PolynomialDegree

/-!
# A polynomial in a matrix as a tensor with one factor for each column

`colL mon` cuts a polynomial in the entries of a matrix with `m+1` columns to degree at most `N` in every column, and reads it as
a tensor of `m+1` polynomials in `n+1` variables.

* `colL_injective_rows`: it is injective on the polynomials with row degrees `ν`, `Σ ν ≤ N`.
* `siteEnd_colL`: an operator of one column is an operator at one factor.
* `colL_splitCasimir`: the split Casimir of the rows on two columns is the Casimir tensor `glR` at two factors.
* `colL_casimirK`: `x_{ab} x_{ba} + x_{ba} x_{ab} − x_{aa} − x_{bb}` is twice this tensor.
* `degS mon a g`: multiplication by `g(d)` at the factor `a`, `d` the degree there. It commutes with the Casimir tensors.
* `colL_titsM`: the Tits lift is the exchange of two factors, times `(−1)^d`.

Base ring: any commutative ring.

-- Ref: [toledano-laredo2000] Prop. 3.3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.SchurWeyl.SymWords QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteEmbedding
  QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.PolyR QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyBraid
  QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.CasimirSites QOU.BraidsAndKnots.CasimirFlatness

variable {R : Type*} [CommRing R] {m n N k D : ℕ}

/-- A polynomial in a matrix as a tensor with one factor for each column, cut to degree at most `N` in each. -/
def colL (R : Type*) [CommRing R] (m : ℕ) (mon : Num n N D) : MFock R m n →ₗ[R] Tensor R D (m + 1) where
  toFun f w := f fun a => (mon (w a)).1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem colL_apply (mon : Num n N D) (f : MFock R m n) (w : Fin (m + 1) → Fin D) : colL R m mon f w = f fun a => (mon (w a)).1 := rfl

/-- `f` is determined by `colL mon f`, if its column degrees are at most `N`. -/
theorem colL_eq_zero (mon : Num n N D) {f : MFock R m n} (hf : ∀ M, f M ≠ 0 → ∀ a, ∑ p, M a p ≤ N) (h : colL R m mon f = 0) : f = 0 :=
  Finsupp.ext fun M => by
    by_contra e
    refine e ?_
    have := congrFun h fun a => mon.symm ⟨M a, hf M e a⟩
    simp only [colL_apply, Equiv.apply_symm_apply] at this
    exact this

theorem colL_injective_rows (mon : Num n N D) {ν : Fin (n + 1) → ℕ} (hν : ∑ p, ν p ≤ N) :
    Function.Injective (colL R m mon ∘ₗ (rows R m ν).subtype) :=
  (injective_iff_map_eq_zero _).2 fun f hf => Subtype.ext (colL_eq_zero mon (fun M hM a => by
    have h1 : M ∈ rowSet m ν := f.2 (Finsupp.mem_support_iff.2 hM)
    refine le_trans (Finset.sum_le_sum fun p _ => ?_) hν
    exact (Finset.single_le_sum (f := fun a => M a p) (fun _ _ => Nat.zero_le _) (Finset.mem_univ a)).trans_eq (h1 p)) hf)

/-- An operator on one column. -/
theorem siteEnd_colL (mon : Num n N D) (a : Fin (m + 1)) {X : Module.End R (Tensor R D 1)} {Y : Module.End R (Fock R n)}
    (h : X ∘ₗ trunc R mon = trunc R mon ∘ₗ Y) {M : Exps m n} {c : R} {e : Fin (n + 1) → ℕ}
    (hY : Y (Finsupp.single (M a) 1) = c • Finsupp.single e 1) :
    siteEnd (one a) X (colL R m mon (Finsupp.single M 1)) = c • colL R m mon (Finsupp.single (Function.update M a e) 1) := by
  funext w
  have h1 : slice (one a) w (colL R m mon (Finsupp.single M 1)) =
      (if ∀ b, b ≠ a → M b = (mon (w b)).1 then (1 : R) else 0) • trunc R mon (Finsupp.single (M a) 1) := funext fun b => by
    change (Finsupp.single M 1 : MFock R m n) (fun x => (mon (repl (one a) w b x)).1) = _ * (Finsupp.single (M a) 1 : Fock R n) (mon (b 0)).1
    have ha : repl (one a) w b a = b 0 := repl_site (one a) w b 0
    have hb : ∀ x, x ≠ a → repl (one a) w b x = w x := fun x hx => repl_off _ _ _ fun _ => hx.symm
    rw [Finsupp.single_apply, Finsupp.single_apply, ite_zero_mul_ite_zero, one_mul]
    refine if_congr ⟨fun e => ⟨fun x hx => ?_, ?_⟩, fun e => funext fun x => ?_⟩ rfl rfl
    · rw [← hb x hx]; exact congrFun e x
    · rw [← ha]; exact congrFun e a
    · by_cases hx : x = a
      · subst hx; rw [ha]; exact e.2
      · rw [hb x hx]; exact e.1 x hx
  rw [siteEnd_apply, h1, map_smul, ← LinearMap.comp_apply, h, LinearMap.comp_apply, hY, map_smul, Pi.smul_apply, Pi.smul_apply,
    Pi.smul_apply, smul_eq_mul, smul_eq_mul, smul_eq_mul, mul_left_comm]
  refine congrArg _ ?_
  change _ * (Finsupp.single e 1 : Fock R n) (mon (w a)).1 = (Finsupp.single (Function.update M a e) 1 : MFock R m n) fun x => (mon (w x)).1
  rw [Finsupp.single_apply, Finsupp.single_apply, ite_zero_mul_ite_zero, one_mul]
  refine if_congr ⟨fun h => funext fun x => ?_, fun h => ⟨fun x hx => ?_, ?_⟩⟩ rfl rfl
  · by_cases hx : x = a
    · subst hx; rw [Function.update_self]; exact h.2
    · rw [Function.update_of_ne hx]; exact h.1 x hx
  · have := congrFun h x; rwa [Function.update_of_ne hx] at this
  · have := congrFun h a; rwa [Function.update_self] at this

theorem up_dn_eq (p q : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) :
    inc p a (dec q a M) = Function.update M a (up p (dn q (M a))) := funext fun b => funext fun l => by
  by_cases h : b = a
  · subst h
    rw [Function.update_self]
    simp only [inc, dec, up, dn, true_and, Fin.ext_iff]
  · rw [Function.update_of_ne h]
    simp only [inc, dec, h, false_and, if_false]

/-- `x_{pa} ∂_{qa}` is `x_p ∂_q` at the factor `a`. -/
theorem colL_mX_mD (mon : Num n (k + 1) D) (p q : Fin (n + 1)) (a : Fin (m + 1)) :
    colL R m mon ∘ₗ (mX R m n p a * mD R m n q a) = siteEnd (one a) (polyX mon p q) ∘ₗ colL R m mon := ext_M fun M => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, Module.End.mul_apply, mD_mon, map_smul, map_smul, mX_mon,
    siteEnd_colL (X := polyX mon p q) mon a (polyOp_trunc mon (homog_diffOp p.2 q.2)) (diffOp_mon _ _ _), ev_eq (M a) q.2, up_dn_eq]

/-- **The split Casimir of the rows**, on two columns. -/
theorem colL_splitCasimir (mon : Num n (k + 1) D) {a b : Fin (m + 1)} (hab : a ≠ b) :
    colL R m mon ∘ₗ splitCasimir (mX R m n) (mD R m n) a b = glR (polyX mon) (m + 1) a b ∘ₗ colL R m mon := by
  refine LinearMap.ext fun f => ?_
  have h := fun p q c => LinearMap.congr_fun (colL_mX_mD (R := R) (m := m) mon p q c)
  simp only [LinearMap.comp_apply] at h
  rw [LinearMap.comp_apply, LinearMap.comp_apply, glR, if_neg hab, splitCasimir]
  simp only [LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
  rw [Module.End.mul_apply, h, h, Module.End.mul_apply]

/-- Multiplication by `g(d)` at the factor `a`, with `d` the degree there. -/
noncomputable def degS (mon : Num n N D) (a : Fin (m + 1)) (g : ℕ → R) : Module.End R (Tensor R D (m + 1)) :=
  siteEnd (one a) (dg 0 fun c => g (∑ l, (mon c).1 l))

theorem colL_degS (mon : Num n N D) (a : Fin (m + 1)) (g : ℕ → R) :
    colL R m mon ∘ₗ mop id (fun M => g (∑ p, M a p)) = degS mon a g ∘ₗ colL R m mon := ext_M fun M => by
  let Y : Module.End R (Fock R n) := monOp id fun e => g (∑ l, e l)
  have hY : (dg 0 fun c => g (∑ l, (mon c).1 l)) ∘ₗ trunc R mon = trunc R mon ∘ₗ Y := ext_mon fun e => funext fun w => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, dg_apply, monOp_single, map_smul, Pi.smul_apply, smul_eq_mul, id, trunc_apply]
    by_cases h : e = (mon (w 0)).1
    · rw [h]
    · rw [Finsupp.single_eq_of_ne (Ne.symm h), mul_zero, mul_zero]
  rw [LinearMap.comp_apply, LinearMap.comp_apply, mop_mon, map_smul, degS, siteEnd_colL mon a hY (monOp_single _ _ _), id, id,
    Function.update_eq_self]

theorem sum_up_dn {p q : Fin (n + 1)} {e : Fin (n + 1) → ℕ} (h : e q ≠ 0) : ∑ l, up p (dn q e) l = ∑ l, e l := by
  have h1 : ∀ l, up (p : ℕ) (dn (q : ℕ) e) l + (if l = q then 1 else 0) = e l + if l = p then 1 else 0 := fun l => by
    simp only [up, dn, ← Fin.ext_iff]
    by_cases hq : l = q
    · subst hq; split_ifs <;> omega
    · split_ifs <;> omega
  have h2 := Finset.sum_congr (rfl : Finset.univ = Finset.univ) fun l _ => h1 l
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ q, Finset.sum_ite_eq' Finset.univ p,
    if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _)] at h2
  omega

theorem commute_polyX_deg (mon : Num n (k + 1) D) (p q : Fin (n + 1)) (g : ℕ → R) :
    Commute (polyX mon p q) (dg 0 fun c => g (∑ l, (mon c).1 l) : Module.End R (Tensor R D 1)) := by
  have hY : ∀ e : Fin (n + 1) → ℕ, (dg 0 fun c => g (∑ l, (mon c).1 l) : Module.End R (Tensor R D 1)) (trunc R mon (Finsupp.single e 1)) =
      g (∑ l, e l) • trunc R mon (Finsupp.single e 1) := fun e => funext fun w => by
    rw [dg_apply, Pi.smul_apply, smul_eq_mul, trunc_apply]
    by_cases h : e = (mon (w 0)).1
    · rw [h]
    · rw [Finsupp.single_eq_of_ne (Ne.symm h), mul_zero, mul_zero]
  refine ext_trunc mon fun e _ => ?_
  have h := LinearMap.congr_fun (polyOp_trunc mon (homog_diffOp (R := R) p.2 q.2)) (Finsupp.single e 1)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, diffOp_mon, map_smul, ev_eq e q.2] at h
  rw [Module.End.mul_apply, Module.End.mul_apply, hY, map_smul, polyX, h, map_smul, hY]
  by_cases h0 : e q = 0
  · simp only [Fin.eta, h0, Nat.cast_zero, zero_smul, smul_zero]
  · rw [sum_up_dn h0, smul_comm]

theorem commute_glR_degS (mon : Num n (k + 1) D) (a b c : Fin (m + 1)) (g : ℕ → R) :
    Commute (glR (polyX mon) (m + 1) a b) (degS mon c g) := by
  have h : ∀ (a : Fin (m + 1)) p q, Commute (siteEnd (one a) (polyX mon p q)) (degS mon c g) := fun a p q => by
    by_cases hac : a = c
    · subst hac; exact (commute_polyX_deg mon p q g).map (siteEnd (one a))
    · exact siteEnd_commute (disj_one hac) _ _
  rw [glR]
  split_ifs
  · exact Commute.zero_left _
  · exact Commute.sum_left _ _ _ fun p _ => Commute.sum_left _ _ _ fun q _ => (h a p q).mul_left (h b q p)

/-- **The Casimir residues**, without their weight part, are twice the Casimir tensors. -/
theorem colL_casimirK (mon : Num n (k + 1) D) {a b : Fin (m + 1)} (hab : a ≠ b) :
    colL R m mon ∘ₗ (casimirK (mE R m n) a b + (-mE R m n a a + -mE R m n b b)) =
      ((2 : R) • glR (polyX mon) (m + 1) a b) ∘ₗ colL R m mon := by
  have h : casimirK (mE R m n) a b + (-mE R m n a a + -mE R m n b b) = (2 : R) • splitCasimir (mX R m n) (mD R m n) a b := by
    rw [show casimirK (mE R m n) a b = 2 * splitCasimir (mX R m n) (mD R m n) a b + mE R m n a a + mE R m n b b from
      matrixWeyl.casimirK_eq hab, two_smul, two_mul]
    abel
  rw [h, LinearMap.comp_smul, colL_splitCasimir mon hab, LinearMap.smul_comp]

/-- **The Tits lift** is the exchange of two factors, times `(−1)^d`. -/
theorem colL_titsM (mon : Num n N D) (a b : Fin (m + 1)) :
    colL R m mon ∘ₗ titsM R m n a b = (permE R D (Equiv.swap a b) * degS mon a fun d => (-1) ^ d) ∘ₗ colL R m mon := by
  have h : titsM R m n a b = mop (fun M => M ∘ Equiv.swap a b) (fun _ => 1) * mop id fun M => (-1) ^ ∑ p, M a p := ext_M fun M => by
    rw [titsM_mon, Module.End.mul_apply, mop_mon, map_smul, mop_mon, one_smul, id]
  have h2 : colL R m mon ∘ₗ mop (fun M => M ∘ Equiv.swap a b) (fun _ => (1 : R)) = permE R D (Equiv.swap a b) ∘ₗ colL R m mon :=
    ext_M fun M => funext fun w => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, mop_mon, one_smul]
      change (Finsupp.single (M ∘ Equiv.swap a b) 1 : MFock R m n) (fun x => (mon (w x)).1) =
        (Finsupp.single M 1 : MFock R m n) fun x => (mon (w (Equiv.swap a b x))).1
      rw [Finsupp.single_apply, Finsupp.single_apply]
      refine if_congr ⟨fun h => funext fun x => ?_, fun h => funext fun x => ?_⟩ rfl rfl
      · have := congrFun h (Equiv.swap a b x)
        rwa [Function.comp_apply, Equiv.swap_apply_self] at this
      · exact (congrFun h (Equiv.swap a b x)).trans (by rw [Equiv.swap_apply_self])
  rw [h, Module.End.mul_eq_comp, ← LinearMap.comp_assoc, h2, LinearMap.comp_assoc, colL_degS, Module.End.mul_eq_comp,
    LinearMap.comp_assoc]

end QOU.SchurWeyl.MatrixFock
