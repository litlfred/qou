import MathlibExt.BringSchottkyRelation
import MathlibExt.BringSchottkyPolynomial

/-!
# Coefficients of theta constants by truncated lists

`RepN n f l`: the first `n` coefficients of the power series `f` are the list `l`. The operations on
lists follow those on power series, so an identity between coefficients is decided by computation.
-/

set_option autoImplicit false
open PowerSeries BringSchottkyRelation MathlibExt.BringSchottkyPolynomial

namespace MathlibExt.BringSchottkyCoefficients

/-- `f` has the coefficients `l` up to the exponent `n - 1`. -/
def RepN (n : ℕ) (f : PowerSeries ℤ) (l : List ℤ) : Prop := X ^ n ∣ f - ofL l

variable {n : ℕ} {f g : PowerSeries ℤ} {l k : List ℤ}

theorem repN_iff : RepN n f l ↔ ∀ N < n, coeff N f = l.getD N 0 := by
  rw [RepN, X_pow_dvd_iff]
  exact forall₂_congr fun N _ => by rw [map_sub, coeff_ofL, sub_eq_zero]

theorem RepN.cut (h : RepN n f l) : RepN n f (l.take n) := by
  rw [repN_iff] at h ⊢
  intro N hN
  rw [h N hN, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_take_of_lt hN]

theorem RepN.add (hf : RepN n f l) (hg : RepN n g k) : RepN n (f + g) (addL l k) := by
  rw [RepN, ofL_add]
  convert dvd_add hf hg using 1
  ring

/-- The product of two lists, without the coefficients from `n` on. -/
def mulT : ℕ → List ℤ → List ℤ → List ℤ
  | 0, _, _ => []
  | _ + 1, [], _ => []
  | n + 1, a :: l, k => if a = 0 then 0 :: mulT n l k
      else addL (((k.take (n + 1)).map (a * ·))) (0 :: mulT n l k)

theorem mulT_rep (n : ℕ) (l k : List ℤ) : RepN n (ofL l * ofL k) (mulT n l k) := by
  induction n generalizing l with
  | zero => rw [RepN, pow_zero]; exact one_dvd _
  | succ n ih =>
    cases l with
    | nil => simp [RepN, mulT, ofL]
    | cons a l =>
      have h1 : X ^ (n + 1) ∣ X * (ofL l * ofL k - ofL (mulT n l k)) := by
        rw [pow_succ']; exact mul_dvd_mul_left _ (ih l)
      have h2 : RepN (n + 1) (ofL k) (k.take (n + 1)) :=
        RepN.cut (by rw [RepN, sub_self]; exact dvd_zero _)
      rw [mulT]
      split_ifs with h
      · rw [RepN]
        convert h1 using 1
        simp only [ofL, h, map_zero]; ring
      · rw [RepN]
        convert dvd_add h1 (h2.mul_left (C a)) using 1
        simp only [ofL_add, ofL_smul, ofL, map_zero]; ring

theorem RepN.mul (hf : RepN n f l) (hg : RepN n g k) : RepN n (f * g) (mulT n l k) := by
  rw [RepN]
  convert dvd_add (dvd_add (hf.mul_right g) (hg.mul_left (ofL l))) (mulT_rep n l k) using 1
  ring

theorem RepN.smul (c : ℤ) (hf : RepN n f l) : RepN n (C c * f) (l.map (c * ·)) := by
  rw [RepN, ofL_smul, ← mul_sub]
  exact hf.mul_left _

theorem RepN.sub (hf : RepN n f l) (hg : RepN n g k) :
    RepN n (f - g) (addL l (k.map (-1 * ·))) := by
  convert hf.add (hg.smul (-1)) using 1
  rw [map_neg, map_one]; ring

/-- The power of a list by repeated squaring. -/
def powT (n : ℕ) (l : List ℤ) : ℕ → List ℤ
  | 0 => [1]
  | m + 1 => mulT n l (powT n l m)

theorem RepN.pow (hf : RepN n f l) (m : ℕ) : RepN n (f ^ m) (powT n l m) := by
  induction m with
  | zero => rw [pow_zero, RepN, powT, ofL, ofL]; simp
  | succ m ih => rw [pow_succ']; exact hf.mul ih

/-- The first `n` coefficients of a theta constant. -/
def thN (n : ℕ) (ε δ m : ℤ) : List ℤ :=
  (List.range n).map fun N : ℕ => ∑ y ∈ Finset.Icc (-13 : ℤ) 13, if m *
      y ^ 2 = N then wt ε δ y else 0

theorem repN_theta1 (hn : n ≤ 169) (ε δ : ℤ) {m : ℤ} (hm : 0 < m) :
    RepN n (theta1 ε δ m) (thN n ε δ m) := by
  rw [repN_iff]
  intro N hN
  have e1 : (thN n ε δ m).getD N 0 =
      ∑ y ∈ Finset.Icc (-13 : ℤ) 13, if m * y ^ 2 = N then wt ε δ y else 0 := by
    simp [thN, List.getD_eq_getElem?_getD, hN]
  rw [e1, theta1_eq, coeff_qs, ← Finset.sum_filter, ← finsum_mem_coe_finset]
  refine congrArg (fun A : Set ℤ => ∑ᶠ y ∈ A, wt ε δ y) (Set.ext fun y => ?_)
  have h2 : 0 ≤ m * y ^ 2 := by positivity
  simp only [Set.mem_setOf_eq, Finset.coe_filter, Finset.mem_Icc]
  constructor
  · intro h
    have h1 : m * y ^ 2 = N := by omega
    have h4 : y ^ 2 ≤ 168 := by nlinarith [sq_nonneg y]
    exact ⟨⟨by nlinarith, by nlinarith⟩, h1⟩
  · rintro ⟨-, h⟩
    omega

end MathlibExt.BringSchottkyCoefficients
