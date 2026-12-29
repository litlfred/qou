import BraidKnotOctonion.QuantumSl2LinkDiagramRing
import QOU.MassTheory.ColouredJonesQHolonomic
import MathlibExt.QHolonomic.Multisum

/-!
# The coloured Jones function of a link diagram is q-holonomic

Garoufalidis and Lê (2005), Theorem 1. Let `K` be a field and `s ∈ K^×` not a root of unity, and let
`q = s²`. For every link diagram code `D`, the coloured state sum of the `U_q(sl₂)` model
`rModelOf`, with its framing factor and divided by `[N]`, satisfies a nonzero linear q-difference
equation in the colour (`isQHolonomic_normValue`, `isQHolonomic_reduced`).

The entries of the R-matrix are products of q-factorials and powers of `s` with exponents of degree
two in the labels (`ent_rCheck_eq`). So the state sum is a multisum of a proper q-hypergeometric
term, where the constraints `0 ≤ label ≤ d` and `a + b = x + y` are part of the term. The theorem on
multisums (`QHolonomic.IsProper.sum_isQHolonomic`) then applies.

No braid presentation is used: the statement is for the state sum of any code.

-- Ref: [garoufalidis-le-2005] Garoufalidis, Lê, "The colored Jones function is q-holonomic", Thm 1
-- Block: prop:coloured-jones-q-holonomic
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.StateSumHolonomic

open QHolonomic
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open QOU.Mass.QuantumSl2.LinkDiagramRing
open QOU.MassTheory.ColouredJonesQHolonomic
open PLDiagram
open scoped TensorProduct

variable {K : Type*} [Field K] {σ : Type*} [Fintype σ]

/-! ### Affine forms -/

/-- An affine integer form on `ℤ^σ`. -/
def IsAff (φ : (σ → ℤ) → ℤ) : Prop := ∃ (l : σ → ℤ) (a : ℤ), ∀ x, φ x = ∑ i, l i * x i + a

lemma IsAff.coord [DecidableEq σ] (i : σ) : IsAff fun x : σ → ℤ => x i :=
  ⟨Pi.single i 1, 0, fun x => by
    rw [add_zero, Finset.sum_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, zero_mul])
      (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same, one_mul]⟩

lemma IsAff.const (c : ℤ) : IsAff fun _ : σ → ℤ => c := ⟨0, c, fun x => by simp⟩

lemma IsAff.add {φ ψ : (σ → ℤ) → ℤ} (h : IsAff φ) (h' : IsAff ψ) : IsAff fun x => φ x + ψ x := by
  obtain ⟨l, a, e⟩ := h
  obtain ⟨l', a', e'⟩ := h'
  exact ⟨l + l', a + a', fun x => by
    simp only [e, e', Pi.add_apply, add_mul, Finset.sum_add_distrib]; ring⟩

lemma IsAff.smul (c : ℤ) {φ : (σ → ℤ) → ℤ} (h : IsAff φ) : IsAff fun x => c * φ x := by
  obtain ⟨l, a, e⟩ := h
  exact ⟨c • l, c * a, fun x => by
    simp only [e, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum]; ring⟩

lemma IsAff.sub {φ ψ : (σ → ℤ) → ℤ} (h : IsAff φ) (h' : IsAff ψ) : IsAff fun x => φ x - ψ x := by
  have := h.add (h'.smul (-1))
  convert this using 2 with x
  ring

/-! ### q-factorials as proper terms -/

variable {s : K}

/-- `s` is not a root of unity. -/
def NR (s : K) : Prop := s ≠ 0 ∧ ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1

/-- `s² − s⁻²`. -/
def dq (s : K) : K := s ^ 2 - s⁻¹ ^ 2

lemma dq_ne_zero (h : NR s) : dq s ≠ 0 := by
  intro h0
  refine h.2 4 (by norm_num) ?_
  have h1 : s ^ 2 = s⁻¹ ^ 2 := sub_eq_zero.1 h0
  have h2 : s ^ 2 * s ^ 2 = 1 := by
    nth_rw 2 [h1]; rw [← mul_pow, mul_inv_cancel₀ h.1, one_pow]
  rw [show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, zpow_natCast]
  linear_combination h2

lemma qintOf_eq (h : NR s) (k : ℕ) :
    qintOf (s ^ 2) (s⁻¹ ^ 2) k = -(dq s)⁻¹ * s ^ (-(2 * (k : ℤ))) * (1 - (s ^ 4) ^ k) := by
  have h1 := qintOf_mul_sub (s ^ 2) (s⁻¹ ^ 2) k
  have h2 := dq_ne_zero h
  rw [← dq] at h1
  rw [← mul_left_inj' h2, h1]
  have h3 : s ^ (-(2 * (k : ℤ))) = (s⁻¹ ^ 2) ^ k := by
    rw [zpow_neg, ← inv_zpow, ← pow_mul, ← zpow_natCast]; push_cast; rfl
  have h4 : (s⁻¹ ^ 2) ^ k * (s ^ 4) ^ k = (s ^ 2) ^ k := by
    rw [← mul_pow]; congr 1
    rw [show s ^ 4 = s ^ 2 * s ^ 2 by ring, ← mul_assoc, ← mul_pow, inv_mul_cancel₀ h.1, one_pow,
      one_mul]
  rw [h3]
  have h5 : (dq s)⁻¹ * dq s = 1 := inv_mul_cancel₀ h2
  linear_combination ((s⁻¹ ^ 2) ^ k - (s⁻¹ ^ 2) ^ k * (s ^ 4) ^ k) * h5 - h4

lemma qfactOf_eq (h : NR s) (m : ℕ) :
    qfactOf (s ^ 2) (s⁻¹ ^ 2) m
      = (-(dq s)⁻¹) ^ m * (s ^ (-tri ((m : ℤ) + 1)) * s ^ (-tri ((m : ℤ) + 1)))
        * qpoch (s ^ 4) m := by
  induction m with
  | zero => simp [qfactOf, qpoch, tri]
  | succ m ih =>
    rw [qfactOf_succ, ih, qintOf_eq h, qpoch, qpoch, Finset.prod_range_succ, pow_succ]
    have e : s ^ (-tri (((m + 1 : ℕ) : ℤ) + 1)) * s ^ (-tri (((m + 1 : ℕ) : ℤ) + 1))
        = s ^ (-tri ((m : ℤ) + 1)) * s ^ (-tri ((m : ℤ) + 1)) * s ^ (-(2 * ((m + 1 : ℕ) : ℤ))) := by
      rw [← zpow_add₀ h.1, ← zpow_add₀ h.1, ← zpow_add₀ h.1, Nat.cast_succ, tri_add_one ((m : ℤ) + 1)]
      congr 1; ring
    rw [e]; ring

lemma qfactOf_ne_zero (h : NR s) (m : ℕ) : qfactOf (s ^ 2) (s⁻¹ ^ 2) m ≠ 0 := by
  rw [qfactOf_eq h]
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ (neg_ne_zero.2 (inv_ne_zero (dq_ne_zero h))))
    (mul_ne_zero (zpow_ne_zero _ h.1) (zpow_ne_zero _ h.1)))
    (qpoch_ne_zero (zpow_pow_ne_one h.2 (by norm_num)) m)

/-- `[m]!`, read as `0` for `m < 0`. -/
def qf (s : K) (m : ℤ) : K := if 0 ≤ m then qfactOf (s ^ 2) (s⁻¹ ^ 2) m.toNat else 0

/-- `1/[m]!`, read as `0` for `m < 0`. -/
def iqf (s : K) (m : ℤ) : K := if 0 ≤ m then (qfactOf (s ^ 2) (s⁻¹ ^ 2) m.toNat)⁻¹ else 0

lemma qf_natCast (s : K) (m : ℕ) : qf s m = qfactOf (s ^ 2) (s⁻¹ ^ 2) m := by simp [qf]

lemma iqf_natCast (s : K) (m : ℕ) : iqf s m = (qfactOf (s ^ 2) (s⁻¹ ^ 2) m)⁻¹ := by simp [iqf]

section Terms

variable {φ ψ : (σ → ℤ) → ℤ}

lemma pr_zpow (h : NR s) {c : K} (hc : c ≠ 0) (hφ : IsAff φ) : IsProper s fun x => c ^ φ x := by
  obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_zpow h.1 hc l a

lemma pr_tri_neg (h : NR s) (hφ : IsAff φ) : IsProper s fun x => s ^ (-tri (φ x)) := by
  obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_tri_neg h.1 l a

lemma pr_tri (h : NR s) (hφ : IsAff φ) : IsProper s fun x => s ^ tri (φ x) := by
  obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_tri h.1 l a

lemma pr_zpow_mul (h : NR s) (hφ : IsAff φ) (hψ : IsAff ψ) :
    IsProper s fun x => s ^ (φ x * ψ x) := by
  obtain ⟨l, a, e⟩ := hφ
  obtain ⟨l', a', e'⟩ := hψ
  simp only [e, e']; exact isProper_zpow_mul h.1 l l' a a'

lemma pr_step (h : NR s) (hφ : IsAff φ) :
    IsProper s fun x => if 0 ≤ φ x then (1 : K) else 0 := by
  obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_step h.1 h.2 l a

lemma pr_eq (h : NR s) (hφ : IsAff φ) (hψ : IsAff ψ) :
    IsProper s fun x => if φ x = ψ x then (1 : K) else 0 := by
  obtain ⟨l, a, e⟩ := hφ.sub hψ
  have := isProper_eq_zero h.1 h.2 l a
  simp only [← e, sub_eq_zero] at this
  exact this

lemma pr_qf (h : NR s) (hφ : IsAff φ) : IsProper s fun x => qf s (φ x) := by
  have h1 := pr_tri_neg h (hφ.add (IsAff.const 1))
  have h2 : IsProper s fun x => if 0 ≤ φ x then qpoch (s ^ 4) (φ x).toNat else 0 := by
    obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_qfacStep h.1 h.2 (by norm_num) l a
  have h3 := ((pr_zpow h (neg_ne_zero.2 (inv_ne_zero (dq_ne_zero h))) hφ).mul h.1
    (h1.mul h.1 h1)).mul h.1 h2
  convert h3 using 2 with x
  unfold qf
  split_ifs with hx
  · obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le hx
    rw [hm, Int.toNat_natCast, qfactOf_eq h, zpow_natCast]
  · rw [mul_zero]

lemma pr_iqf (h : NR s) (hφ : IsAff φ) : IsProper s fun x => iqf s (φ x) := by
  have h1 := pr_tri h (hφ.add (IsAff.const 1))
  have h2 : IsProper s fun x => if 0 ≤ φ x then (qpoch (s ^ 4) (φ x).toNat)⁻¹ else 0 := by
    obtain ⟨l, a, e⟩ := hφ; simp only [e]; exact isProper_invQfac h.1 h.2 (by norm_num) l a
  have h3 := ((pr_zpow h (neg_ne_zero.2 (dq_ne_zero h)) hφ).mul h.1 (h1.mul h.1 h1)).mul h.1 h2
  convert h3 using 2 with x
  unfold iqf
  split_ifs with hx
  · obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le hx
    rw [hm, Int.toNat_natCast, qfactOf_eq h, zpow_natCast, mul_inv, mul_inv, mul_inv, ← inv_pow,
      ← zpow_neg, neg_neg, inv_neg, inv_inv]
  · rw [mul_zero]

end Terms

/-! ### The entries of the R-matrix -/

/-- The entry of `Ř` from `v_x ⊗ v_y` to `v_a ⊗ v_b`, as a function of integers. -/
noncomputable def rz (s : K) (d a b x y : ℤ) : K :=
  (if a + b = x + y then 1 else 0) * s ^ ((d - 2 * b) * (d - 2 * a))
    * (s ^ tri (a - y) * s ^ tri (a - y) * dq s ^ (a - y) * iqf s (a - y))
    * (qf s (d - b) * iqf s (d - x)) * (qf s a * iqf s y)

/-- The cup coefficient `a_p`. -/
noncomputable def cz (s : K) (d p : ℤ) : K :=
  (-1) ^ p * s ^ (2 * p * (d - p - 1)) * qf s p * qf s (d - p)

/-- The inverse cup coefficient. -/
noncomputable def icz (s : K) (d p : ℤ) : K :=
  (-1) ^ p * s ^ (-2 * p * (d - p - 1)) * iqf s p * iqf s (d - p)

/-- The entry of `Ř⁻¹` from `v_x ⊗ v_y` to `v_a ⊗ v_b`. -/
noncomputable def rzi (s : K) (d a b x y : ℤ) : K :=
  icz s d (d - x) * cz s d (d - b) * rz s d (d - x) a y (d - b)

section ProperEntries

variable {δ α β ξ η : (σ → ℤ) → ℤ}

lemma pr_rz (h : NR s) (hd : IsAff δ) (ha : IsAff α) (hb : IsAff β) (hx : IsAff ξ) (hy : IsAff η) :
    IsProper s fun x => rz s (δ x) (α x) (β x) (ξ x) (η x) := by
  have ht := pr_tri h (ha.sub hy)
  exact ((((pr_eq h (ha.add hb) (hx.add hy)).mul h.1
    (pr_zpow_mul h (hd.sub (hb.smul 2)) (hd.sub (ha.smul 2)))).mul h.1
    (((ht.mul h.1 ht).mul h.1 (pr_zpow h (dq_ne_zero h) (ha.sub hy))).mul h.1
      (pr_iqf h (ha.sub hy)))).mul h.1 ((pr_qf h (hd.sub hb)).mul h.1 (pr_iqf h (hd.sub hx)))).mul
    h.1 ((pr_qf h ha).mul h.1 (pr_iqf h hy))

lemma pr_cz (h : NR s) (hd : IsAff δ) (ha : IsAff α) : IsProper s fun x => cz s (δ x) (α x) :=
  (((pr_zpow h (neg_ne_zero.2 one_ne_zero) ha).mul h.1
    (pr_zpow_mul h (ha.smul 2) ((hd.sub ha).sub (IsAff.const 1)))).mul h.1 (pr_qf h ha)).mul h.1
    (pr_qf h (hd.sub ha))

lemma pr_icz (h : NR s) (hd : IsAff δ) (ha : IsAff α) : IsProper s fun x => icz s (δ x) (α x) :=
  (((pr_zpow h (neg_ne_zero.2 one_ne_zero) ha).mul h.1
    (pr_zpow_mul h (ha.smul (-2)) ((hd.sub ha).sub (IsAff.const 1)))).mul h.1 (pr_iqf h ha)).mul h.1
    (pr_iqf h (hd.sub ha))

lemma pr_rzi (h : NR s) (hd : IsAff δ) (ha : IsAff α) (hb : IsAff β) (hx : IsAff ξ)
    (hy : IsAff η) : IsProper s fun x => rzi s (δ x) (α x) (β x) (ξ x) (η x) :=
  ((pr_icz h hd (hd.sub hx)).mul h.1 (pr_cz h hd (hd.sub hb))).mul h.1
    (pr_rz h hd (hd.sub hx) ha hy (hd.sub hb))

end ProperEntries

/-- `Eⁿ v_x = [d−x+n]!/[d−x]! v_{x−n}`. -/
lemma irrepE_pow (h : NR s) (d n : ℕ) (x : Fin (d + 1)) (i : Fin (d + 1)) :
    (irrepE (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d x) i
      = if (i : ℤ) + n = x then qf s (d - i) * iqf s (d - x) else 0 := by
  induction n generalizing i with
  | zero =>
    rw [pow_zero, Module.End.one_apply, vb_apply]
    by_cases hi : i = x
    · subst hi
      have : (d : ℤ) - i = ((d - i : ℕ) : ℤ) := by have := i.2; omega
      rw [if_pos rfl, if_pos (by simp), this, qf_natCast, iqf_natCast,
        mul_inv_cancel₀ (qfactOf_ne_zero h _)]
    · rw [if_neg hi, if_neg]
      intro h0; exact hi (Fin.ext (by push_cast at h0; omega))
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply]
    by_cases hx : n ≤ (x : ℕ)
    · have e : (irrepE (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d x)
          = (qf s (d - ((x : ℕ) - n : ℕ)) * iqf s (d - x)) • vb d ⟨(x : ℕ) - n, by omega⟩ := by
        funext j
        rw [ih, Pi.smul_apply, vb_apply, smul_eq_mul]
        by_cases hj : (j : ℤ) + n = x
        · have hj' : (j : ℕ) = (x : ℕ) - n := by omega
          rw [if_pos hj, if_pos (Fin.ext hj'), mul_one, hj']
        · rw [if_neg hj, if_neg, mul_zero]
          intro h0; exact hj (by have := congrArg Fin.val h0; simp at this; omega)
      rw [e, map_smul, irrepE_vb]
      by_cases h0 : (x : ℕ) - n = 0
      · rw [dif_pos h0, smul_zero, Pi.zero_apply, if_neg (by push_cast; omega)]
      · rw [dif_neg h0, Pi.smul_apply, Pi.smul_apply, vb_apply, smul_eq_mul, smul_eq_mul]
        by_cases hi : (i : ℤ) + (n + 1 : ℕ) = x
        · have hi' : (i : ℕ) = (x : ℕ) - n - 1 := by push_cast at hi; omega
          have h1 : (d : ℤ) - ((x : ℕ) - n : ℕ) = ((d - ((x : ℕ) - n) : ℕ) : ℤ) := by omega
          have h2 : (d : ℤ) - i = ((d - ((x : ℕ) - n) + 1 : ℕ) : ℤ) := by push_cast at hi ⊢; omega
          rw [if_pos (Fin.ext hi'), if_pos hi, mul_one, h1, h2, qf_natCast, qf_natCast,
            qfactOf_succ]
          ring
        · rw [if_neg, if_neg hi, mul_zero, mul_zero]
          intro hh; refine hi ?_
          have := congrArg Fin.val hh; simp at this; push_cast; omega
    · have e : (irrepE (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d x) = 0 := by
        funext j
        rw [ih, if_neg (by omega)]; rfl
      rw [e, map_zero, if_neg (by push_cast; omega)]; rfl

/-- `Fⁿ v_y = [y+n]!/[y]! v_{y+n}`. -/
lemma irrepF_pow (h : NR s) (d n : ℕ) (y : Fin (d + 1)) (i : Fin (d + 1)) :
    (irrepF (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d y) i
      = if (y : ℤ) + n = i then qf s i * iqf s y else 0 := by
  induction n generalizing i with
  | zero =>
    rw [pow_zero, Module.End.one_apply, vb_apply]
    by_cases hi : i = y
    · subst hi
      rw [if_pos rfl, if_pos (by simp), qf_natCast, iqf_natCast,
        mul_inv_cancel₀ (qfactOf_ne_zero h _)]
    · rw [if_neg hi, if_neg]
      intro h0; exact hi (Fin.ext (by push_cast at h0; omega))
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply]
    by_cases hy : (y : ℕ) + n < d + 1
    · have e : (irrepF (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d y)
          = (qf s ((y + n : ℕ) : ℤ) * iqf s y) • vb d ⟨(y : ℕ) + n, hy⟩ := by
        funext j
        rw [ih, Pi.smul_apply, vb_apply, smul_eq_mul]
        by_cases hj : (y : ℤ) + n = j
        · have hj' : (j : ℕ) = (y : ℕ) + n := by omega
          rw [if_pos hj, if_pos (Fin.ext hj'), mul_one, hj']
        · rw [if_neg hj, if_neg, mul_zero]
          intro h0; exact hj (by have := congrArg Fin.val h0; simp at this; omega)
      rw [e, map_smul, irrepF_vb]
      by_cases h0 : (y : ℕ) + n < d
      · rw [dif_pos h0, Pi.smul_apply, Pi.smul_apply, vb_apply, smul_eq_mul, smul_eq_mul]
        by_cases hi : (y : ℤ) + (n + 1 : ℕ) = i
        · have hi' : (i : ℕ) = (y : ℕ) + n + 1 := by push_cast at hi; omega
          rw [if_pos (Fin.ext hi'), if_pos hi, mul_one, hi', qf_natCast, qf_natCast, qfactOf_succ]
          ring
        · rw [if_neg, if_neg hi, mul_zero, mul_zero]
          intro hh; refine hi ?_
          have := congrArg Fin.val hh; simp at this; push_cast; omega
      · rw [dif_neg h0, smul_zero, Pi.zero_apply, if_neg]
        have := i.2; push_cast; omega
    · have e : (irrepF (s ^ 2) (s⁻¹ ^ 2) d ^ n) (vb d y) = 0 := by
        funext j
        rw [ih, if_neg (by have := j.2; omega)]; rfl
      rw [e, map_zero, if_neg (by have := i.2; push_cast; omega)]; rfl

lemma zpowOf_eq (hsi : s * s⁻¹ = 1) (n : ℤ) : zpowOf s s⁻¹ hsi n = s ^ n := by
  rw [zpowOf, Units.val_zpow_eq_zpow_val]; rfl

lemma ent_emb_tmul (d : ℕ) (f g : Module.End K (V K d)) (i j : Fin (d + 1) × Fin (d + 1)) :
    ent (emb d d (f ⊗ₜ g)) i j = f (vb d j.1) i.1 * g (vb d j.2) i.2 := by
  unfold ent
  rw [tbasis_apply, emb_tmul_apply, tbasis_repr_tmul]

/-- `c_n = s^{n(n−1)} (s² − s⁻²)ⁿ / [n]!`. -/
lemma rcoefOf_eq (h : NR s) (n : ℕ) :
    rcoefOf s s⁻¹ n = s ^ tri n * s ^ tri n * dq s ^ (n : ℤ) * iqf s n := by
  rw [rcoefOf, Ring.inverse_eq_inv', iqf_natCast, ← zpow_add₀ h.1, ← two_mul, two_mul_tri, dq,
    zpow_natCast, ← zpow_natCast]
  congr 3
  rcases n with _ | n
  · simp
  · push_cast [Nat.add_sub_cancel]; ring

/-- **The entries of `Ř`.** -/
theorem ent_rCheck_eq (h : NR s) (hsi : s * s⁻¹ = 1) (d : ℕ) (a b x y : Fin (d + 1)) :
    ent (rCheck s s⁻¹ hsi d) (a, b) (x, y) = rz s d a b x y := by
  have hfl : ∀ k l : Fin (d + 1) × Fin (d + 1),
      ent (flip (R := K) d d : Module.End K (V K d ⊗[K] V K d)) l k
        = if l = k.swap then 1 else 0 := fun k l =>
    ent_of_apply d (j := k) (k := k.swap) (by rw [one_smul]; rfl) l
  have hth : ∀ k l : Fin (d + 1) × Fin (d + 1),
      ent (cartanTheta s s⁻¹ hsi d d) l k
        = if l = k then zpowOf s s⁻¹ hsi (wt d k.1 * wt d k.2) else 0 := fun k l =>
    ent_of_apply d (j := k) (k := k) (cartanTheta_tb s s⁻¹ hsi d d k.1 k.2) l
  have hS : ent (emb d d (rSum s s⁻¹ (irrepE (s ^ 2) (s⁻¹ ^ 2) d) (irrepF (s ^ 2) (s⁻¹ ^ 2) d) d))
      (b, a) (x, y) = ∑ n ∈ Finset.range (d + 1), rcoefOf s s⁻¹ n *
        ((if (b : ℤ) + n = x then qf s (d - b) * iqf s (d - x) else 0)
          * (if (y : ℤ) + n = a then qf s a * iqf s y else 0)) := by
    unfold rSum
    simp only [map_sum, map_smul]
    unfold ent
    (try simp only [FunLike.coe_sum, Finset.sum_apply, LinearMap.sum_apply, LinearMap.smul_apply, map_sum,
      LinearEquiv.map_smul, Finsupp.coe_finset_sum, Finsupp.smul_apply, smul_eq_mul])
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← ent, ent_emb_tmul, irrepE_pow h, irrepF_pow h]
  rw [rCheck, rMat_eq hsi d, ent_mul]
  simp only [ent_mul, hfl, hth, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ,
    if_true]
  rw [Finset.sum_eq_single (b, a) (fun k _ hk => if_neg fun h0 => hk (Prod.swap_injective h0.symm))
    (fun h => absurd (Finset.mem_univ _) h), if_pos (by simp), zpowOf_eq, hS, rz]
  by_cases h1 : (a : ℤ) + b = x + y
  · rw [if_pos h1, one_mul]
    by_cases h2 : (y : ℕ) ≤ a
    · rw [Finset.sum_eq_single ((a : ℕ) - y)
        (fun n _ hn => by rw [if_neg (fun h0 : (y : ℤ) + n = a => hn (by omega)), mul_zero, mul_zero])
        (fun h0 => absurd (Finset.mem_range.2 (by have := a.2; omega)) h0),
        if_pos (by omega), if_pos (by omega), rcoefOf_eq h,
        show (((a : ℕ) - y : ℕ) : ℤ) = (a : ℤ) - y by omega]
      simp only [wt]
      ring
    · rw [Finset.sum_eq_zero fun n _ => by rw [if_neg (by omega : ¬ (y : ℤ) + n = a), mul_zero, mul_zero]]
      rw [show iqf s ((a : ℤ) - y) = 0 from if_neg (by omega)]
      ring
  · rw [if_neg h1, Finset.sum_eq_zero fun n _ => ?_]
    · ring
    · by_cases h3 : (b : ℤ) + n = x
      · rw [if_neg (by omega : ¬ (y : ℤ) + n = a), mul_zero, mul_zero]
      · rw [if_neg h3, zero_mul, mul_zero]

lemma cupA_eq (hsi : s * s⁻¹ = 1) (d p : ℕ) (hp : p ≤ d) : cupA hsi d p = cz s d p := by
  rw [cupA, zpowOf_eq, cz, zpow_natCast, ← Nat.cast_sub hp, qf_natCast, qf_natCast, Nat.cast_sub hp]
  congr 4; ring

lemma capB_eq (hsi : s * s⁻¹ = 1) (d x : ℕ) (hx : x ≤ d) : capB hsi d x = icz s d (d - x) := by
  have hp : d - x ≤ d := Nat.sub_le _ _
  rw [capB, Ring.inverse_eq_inv', cupA, zpowOf_eq, icz, ← Nat.cast_sub hx, zpow_natCast,
    ← Nat.cast_sub hp, iqf_natCast, iqf_natCast, mul_inv, mul_inv, mul_inv, ← zpow_neg, ← inv_pow,
    inv_neg, inv_one, Nat.cast_sub hp]
  congr 4; ring

lemma genericUnits (h : NR s) : QOU.SchurWeyl.GenericParameter.GenericUnits s := by
  intro m hm
  refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)
  rw [QOU.SchurWeyl.GenericParameter.rzpow, Ring.inverse_eq_inv']
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩
  · simpa using (h.2 _ hm).symm
  · have := h.2 _ hm
    rw [zpow_neg, zpow_natCast, ← inv_pow] at this
    simpa using this.symm

/-- **The entries of `Ř⁻¹`.** -/
theorem ent_rCheckInv_eq (h : NR s) (hsi : s * s⁻¹ = 1) (d : ℕ) (a b x y : Fin (d + 1)) :
    ent (Ring.inverse (rCheck s s⁻¹ hsi d)) (a, b) (x, y) = rzi s d a b x y := by
  rw [ent_rCheckInv hsi d (isUnit_hu hsi (genericUnits h)) (isUnit_qfactOf hsi (genericUnits h) _),
    ent_rCheck_eq h, capB_eq hsi d x (Nat.lt_succ_iff.1 x.2),
    cupA_eq hsi d _ (Nat.lt_succ_iff.1 (Fin.is_lt _)), rzi]
  have h1 := x.2
  have h2 := b.2
  simp only [val_rev_eq, Nat.cast_sub (Nat.lt_succ_iff.1 h1), Nat.cast_sub (Nat.lt_succ_iff.1 h2)]

/-! ### The state sum -/

section StateSum

universe u

variable {E : Type u} [Fintype E] [DecidableEq E]

/-- The crossing entry at integer labels. -/
noncomputable def xz (s : K) (d : ℤ) (x : Crossing E) (L : E → ℤ) : K :=
  if x.pos then rz s d (L x.oin) (L x.uin) (L x.uout) (L x.oout)
  else rzi s d (L x.uin) (L x.oin) (L x.oout) (L x.uout)

/-- The join weight at integer labels. -/
noncomputable def jz (s : K) (d : ℤ) (j : E × E × ℤ) (L : E → ℤ) : K :=
  (if L j.1 = L j.2.1 then 1 else 0) * s ^ (2 * (d - 2 * L j.1) * j.2.2)

/-- The factor of an edge at integer labels: `0 ≤ L e ≤ d`, and `L e = 0` if `e` does not occur
(the factor `uf` of the state sum, with base label `0 ∈ ℤ`). -/
noncomputable def ez (d : ℤ) (D : Code E) (e : E) (L : E → ℤ) : K :=
  uf (⟨fun _ _ _ _ _ => 0, fun _ => 1, 0⟩ : Model K ℤ) D e L
    * ((if 0 ≤ L e then 1 else 0) * (if 0 ≤ d - L e then 1 else 0))

/-- The weight of the code at integer labels. -/
noncomputable def wz (s : K) (d : ℤ) (D : Code E) (L : E → ℤ) : K :=
  (D.xs.map fun x => xz s d x L).prod * (D.js.map fun j => jz s d j L).prod
    * ∏ e, ez d D e L

omit [DecidableEq E] in
/-- At admissible labels, `wz` is the weight of the model. -/
lemma wz_eq_weight (h : NR s) (hsi : s * s⁻¹ = 1) (d : ℕ) (D : Code E) (L : E → Fin (d + 1)) :
    wz s d D (fun e => (L e : ℤ)) = weight (rModelOf s s⁻¹ hsi d) D L := by
  unfold wz weight xw jw
  congr 1
  · congr 1
    · refine congrArg _ (Multiset.map_congr rfl fun x _ => ?_)
      rcases x with ⟨ui, uo, oi, oo, pos⟩
      cases pos
      · simp only [xz, rModelOf, rCheckInvOf, Bool.false_eq_true, if_false]
        exact (ent_rCheckInv_eq h hsi d _ _ _ _).symm
      · simp only [xz, rModelOf, if_true]
        exact (ent_rCheck_eq h hsi d _ _ _ _).symm
    · refine congrArg _ (Multiset.map_congr rfl fun j _ => ?_)
      simp only [jz, rModelOf]
      by_cases hj : L j.1 = L j.2.1
      · rw [if_pos hj, if_pos (by rw [hj]), one_mul, coe_qWtUOf_zpow, zpowOf_eq]; rfl
      · rw [if_neg hj, if_neg (fun h0 => hj (Fin.ext (by exact_mod_cast h0))), zero_mul]
  · refine Finset.prod_congr rfl fun e _ => ?_
    have h1 := (L e).2
    unfold ez uf
    beta_reduce
    rw [if_pos (show (0 : ℤ) ≤ ((L e : ℕ) : ℤ) from Int.natCast_nonneg _),
      if_pos (show (0 : ℤ) ≤ (d : ℤ) - ((L e : ℕ) : ℤ) by omega), mul_one, mul_one]
    by_cases ho : D.Occurs e
    · rw [if_pos ho, if_pos ho]
    · rw [if_neg ho, if_neg ho]
      refine if_congr ⟨fun h0 => Fin.ext ?_, fun h0 => ?_⟩ rfl rfl
      · simpa [rModelOf] using h0
      · rw [h0]; simp [rModelOf]

omit [DecidableEq E] in
/-- If `wz` is not `0`, the labels are admissible. -/
lemma range_of_wz_ne_zero {d : ℤ} {D : Code E} {L : E → ℤ} (h : wz s d D L ≠ 0) (e : E) :
    0 ≤ L e ∧ L e ≤ d := by
  have h1 := Finset.prod_ne_zero_iff.1 (right_ne_zero_of_mul h) e (Finset.mem_univ e)
  have h2 := right_ne_zero_of_mul h1
  refine ⟨?_, ?_⟩
  · by_contra h3; exact left_ne_zero_of_mul h2 (if_neg h3)
  · by_contra h3; exact right_ne_zero_of_mul h2 (if_neg (by omega))

omit [DecidableEq E] in
/-- `wz` is a proper term in the colour and the labels. -/
lemma pr_wz (h : NR s) (D : Code E) {δ : (σ → ℤ) → ℤ} (hd : IsAff δ) {l : E → (σ → ℤ) → ℤ}
    (hl : ∀ e, IsAff (l e)) : IsProper s fun x => wz s (δ x) D (fun e => l e x) := by
  refine ((isProper_multiset_prod h.1 D.xs _ fun x _ => ?_).mul h.1
    (isProper_multiset_prod h.1 D.js _ fun j _ => ?_)).mul h.1
    (isProper_multiset_prod h.1 (Finset.univ : Finset E).val _ fun e _ => ?_)
  · unfold xz
    cases x.pos
    · simp only [Bool.false_eq_true, if_false]
      exact pr_rzi h hd (hl _) (hl _) (hl _) (hl _)
    · simp only [if_true]
      exact pr_rz h hd (hl _) (hl _) (hl _) (hl _)
  · unfold jz
    refine (pr_eq h (hl _) (hl _)).mul h.1 (pr_zpow h h.1 ?_)
    have := ((hd.sub ((hl j.1).smul 2)).smul 2).smul j.2.2
    convert this using 2 with x
    ring
  · unfold ez uf
    refine IsProper.mul h.1 ?_ ((pr_step h (hl e)).mul h.1 (pr_step h (hd.sub (hl e))))
    by_cases ho : D.Occurs e
    · simp only [if_pos ho]; exact isProper_const s 1
    · simp only [if_neg ho]; exact pr_eq h (hl e) (IsAff.const 0)

/-- A sum over all colours and labels of a proper term is q-holonomic, in the vocabulary of
`ColouredJonesQHolonomic`. -/
theorem isQHolonomic_of_isProper (h : s ≠ 0) {r : ℕ} {f : (Fin (r + 1) → ℤ) → K}
    (hf : IsProper s f) (hfin : ∀ n : ℤ, {k : Fin r → ℤ | f (Fin.cons n k) ≠ 0}.Finite) (κ : ℤ) :
    IsQHolonomic K (s ^ κ) fun n : ℕ => ∑ᶠ k : Fin r → ℤ, f (Fin.cons (n : ℤ) k) := by
  obtain ⟨P, hP, h0⟩ := hf.sum_isQHolonomic h hfin κ
  refine ⟨⟨P.natDegree + 1, Nat.succ_pos _, fun j => P.coeff j, ?_⟩, fun n => ?_⟩
  · exact ⟨⟨P.natDegree, by omega⟩, by simpa using hP⟩
  · have h1 := h0 n
    rw [opAct_apply, P.sum_over_range' (fun j => by simp only [Polynomial.eval_zero, zero_mul])
      (P.natDegree + 1 + 1) (by omega), ← Fin.sum_univ_eq_sum_range (fun j =>
        (P.coeff j).eval (s ^ (κ * (n : ℤ))) * ∑ᶠ k : Fin r → ℤ, f (Fin.cons ((n : ℤ) + (j : ℤ)) k))]
      at h1
    rw [← h1]
    unfold QDiffOp.act
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← zpow_natCast (s ^ κ), ← zpow_mul]
    simp only [Nat.cast_add]

/-- **The coloured state sum is q-holonomic.** For a proper factor `g` of the colour, the function
`d ↦ g(d) ⟨D⟩_{d+1}` satisfies a nonzero linear q-difference equation, for every code `D`. -/
theorem isQHolonomic_mul_value (h : NR s) (hsi : s * s⁻¹ = 1) (D : Code E) {g : ℤ → K}
    (hg : ∀ r : ℕ, IsProper s fun x : Fin (r + 1) → ℤ => g (x 0)) (κ : ℤ) :
    IsQHolonomic K (s ^ κ) fun d : ℕ => g d * value (rModelOf s s⁻¹ hsi d) D := by
  let e : E ≃ Fin (Fintype.card E) := Fintype.equivFin E
  let f : (Fin (Fintype.card E + 1) → ℤ) → K := fun x =>
    g (x 0) * wz s (x 0) D (fun a => x (e a).succ)
  have hf : IsProper s f :=
    (hg _).mul h.1 (pr_wz h D (IsAff.coord 0) fun a => IsAff.coord (e a).succ)
  have hne : ∀ (n : ℤ) (k : Fin (Fintype.card E) → ℤ), f (Fin.cons n k) ≠ 0 →
      ∀ i, 0 ≤ k i ∧ k i ≤ n := by
    intro n k hk i
    have h1 := range_of_wz_ne_zero (right_ne_zero_of_mul hk) (e.symm i)
    simpa using h1
  have hfin : ∀ n : ℤ, {k | f (Fin.cons n k) ≠ 0}.Finite := fun n =>
    (Set.Finite.pi' (fun _ : Fin (Fintype.card E) => Set.finite_Icc (0 : ℤ) n)).subset
      fun k hk i => hne n k hk i
  convert isQHolonomic_of_isProper h.1 hf hfin κ using 2 with d
  let ι : (E → Fin (d + 1)) → (Fin (Fintype.card E) → ℤ) := fun L i => (L (e.symm i) : ℤ)
  have hι : Function.Injective ι := fun L L' hL => funext fun a => Fin.ext (by
    have := congrFun hL (e a)
    simpa [ι] using this)
  have hsup : (Function.support fun k => f (Fin.cons (d : ℤ) k))
      ⊆ ((Finset.univ.map ⟨ι, hι⟩ : Finset _) : Set _) := by
    intro k hk
    have h1 := hne d k hk
    rw [Finset.coe_map]
    refine ⟨fun a => ⟨(k (e a)).toNat, by have := h1 (e a); omega⟩, by simp, funext fun i => ?_⟩
    have := (h1 i).1
    simp [ι, this]
  rw [finsum_eq_sum_of_support_subset _ hsup, Finset.sum_map, value, Finset.mul_sum]
  refine Finset.sum_congr rfl fun L _ => ?_
  rw [← wz_eq_weight h hsi]
  simp [f, ι]

/-- **The framing-corrected coloured Jones function of every link diagram code is q-holonomic**
(Garoufalidis–Lê, Theorem 1), over a field and for `s` not a root of unity. -/
theorem isQHolonomic_normValue (h : NR s) {si : K} (hsi : s * si = 1) (D : Bundled.{u}) (κ : ℤ) :
    IsQHolonomic K (s ^ κ) fun d : ℕ =>
      normValue (rModelOf s si hsi d) (thetaUOf s si hsi d) D := by
  obtain rfl : si = s⁻¹ := eq_inv_of_mul_eq_one_right hsi
  have hg : ∀ r : ℕ, IsProper s fun x : Fin (r + 1) → ℤ =>
      s ^ ((-(writhe D.code) * x 0) * (x 0 + 2)) := fun r =>
    pr_zpow_mul h ((IsAff.coord 0).smul _) ((IsAff.coord 0).add (IsAff.const 2))
  convert isQHolonomic_mul_value h hsi D.code (g := fun n => s ^ ((-(writhe D.code) * n) * (n + 2)))
    hg κ using 2 with d
  rw [normValue, thetaUOf, ← zpow_neg, ← zpow_mul, coe_sUnit_zpow, zpowOf_eq]
  congr 2; ring

/-- **The coloured Jones function normalised to `1` at the unknot is q-holonomic.**

Cited result: 0309214v3#theorem:1 -/
theorem isQHolonomic_reduced (h : NR s) {si : K} (hsi : s * si = 1) (D : Bundled.{u}) (κ : ℤ) :
    IsQHolonomic K (s ^ κ) fun d : ℕ =>
      Ring.inverse (qintOf (s ^ 2) (si ^ 2) (d + 1)) *
        normValue (rModelOf s si hsi d) (thetaUOf s si hsi d) D := by
  obtain rfl : si = s⁻¹ := eq_inv_of_mul_eq_one_right hsi
  have hg : ∀ r : ℕ, IsProper s fun x : Fin (r + 1) → ℤ =>
      (qf s (x 0) * iqf s (x 0 + 1)) * s ^ ((-(writhe D.code) * x 0) * (x 0 + 2)) := fun r =>
    ((pr_qf h (IsAff.coord 0)).mul h.1 (pr_iqf h ((IsAff.coord 0).add (IsAff.const 1)))).mul h.1
      (pr_zpow_mul h ((IsAff.coord 0).smul _) ((IsAff.coord 0).add (IsAff.const 2)))
  convert isQHolonomic_mul_value h hsi D.code
    (g := fun n => (qf s n * iqf s (n + 1)) * s ^ ((-(writhe D.code) * n) * (n + 2)))
    hg κ using 2 with d
  have h1 : qf s (d : ℤ) * iqf s ((d : ℤ) + 1) = Ring.inverse (qintOf (s ^ 2) (s⁻¹ ^ 2) (d + 1)) := by
    rw [show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; rfl, qf_natCast, iqf_natCast,
      qfactOf_succ, mul_inv, ← mul_assoc, mul_inv_cancel₀ (qfactOf_ne_zero h d), one_mul,
      Ring.inverse_eq_inv']
  rw [h1, normValue, thetaUOf, ← zpow_neg, ← zpow_mul, coe_sUnit_zpow, zpowOf_eq, mul_assoc]
  congr 3; ring

end StateSum

end QOU.Mass.QuantumSl2.StateSumHolonomic
