import BraidKnotOctonion.ColouredJonesClosedBraid
import BraidKnotOctonion.TorusKnotColouredJones.Rotation
import MathlibExt.FiniteOrderTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The weight traces of a braid are Laurent polynomials

The crossing of `V_d ⊗ V_d` in the basis `v_i ⊗ v_j` and the crossing of Murakami–Murakami, whose entries are in `ℤ[T^{±1}]`, differ by
the change of basis `v_k ↦ g(d - k) v_{d-k}` of `V_d`.

* **`sum_diag`**: the sum of the diagonal entries of a braid at the words of weight `c` is the image in `ℚ(T)` of `wtr d n b c`, the sum
  of the diagonal entries for the crossing of Murakami–Murakami at the words of weight `-c`.
* **`one_wtr`**: for the torus braid `(σ_0 ⋯ σ_{n-1})^t` with `t` coprime to `n + 1`, the value of `wtr` at `T = 1` is the number of
  letters `x` with `(n + 1)(d - 2x) = -c`.

*Why.* A change of basis of `V_d` conjugates the braid by an operator that permutes the words up to units. At `T = 1` the crossing of
Murakami–Murakami is the flip. ∎
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Finset LaurentPolynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones MathlibExt.FiniteOrderTrace
open Finsupp (single mapDomain)
open QOU.Mass.QuantumSl2.StateSumHolonomic

/-! ### Conjugation by a permutation of the words -/

section Gauge

variable {R : Type*} [CommRing R] {N : ℕ}

/-- Reverse every letter. -/
def rv : (n : ℕ) → Strand (Fin N) n → Strand (Fin N) n
  | 0, w => w
  | n + 1, w => (rv n w.1, w.2.rev)

theorem rv_rv : ∀ (n : ℕ) (w : Strand (Fin N) n), rv n (rv n w) = w
  | 0, _ => rfl
  | n + 1, (w, x) => Prod.ext (rv_rv n w) (Fin.rev_rev x)

variable (P : (Op R (Fin N))ˣ) (c : Fin N → Rˣ) (hP : ∀ x, P.1 (single x 1) = (c x : R) • single x.rev 1)

/-- The factor of a word. -/
def wc : (n : ℕ) → Strand (Fin N) n → Rˣ
  | 0, _ => 1
  | n + 1, w => c w.2 * wc n w.1

include hP in
theorem twist_single [Fintype (Fin N)] : ∀ (n : ℕ) (w : Strand (Fin N) n),
    (twist P 1 n).1 (single w 1) = (wc c n w : R) • single (rv n w) 1
  | 0, w => by rw [twist, wc, Units.val_one, Units.val_one, one_smul]; rfl
  | n + 1, (w, x) => by
    rw [twist_succ, one_pow, mul_one, Module.End.mul_apply]
    have h1 : lst P.1 (single ((w, x) : Strand (Fin N) n × Fin N) 1) = (c x : R) • single ((w, x.rev) : Strand (Fin N) n × Fin N) 1 := by
      refine (ampR_single P.1 w x).trans ?_
      rw [hP, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]
    have h2 : up (twist P 1 n).1 (single ((w, x.rev) : Strand (Fin N) n × Fin N) 1) =
        (wc c n w : R) • single ((rv n w, x.rev) : Strand (Fin N) n × Fin N) 1 := by
      refine (ampL_single (twist P 1 n).1 w x.rev).trans ?_
      rw [twist_single n w, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]
    refine (congrArg _ h1).trans ?_
    rw [map_smul]
    refine (congrArg _ h2).trans ?_
    rw [smul_smul, wc, Units.val_mul]; rfl

include hP in
theorem twist_inv_single (n : ℕ) (w : Strand (Fin N) n) :
    ((twist P 1 n)⁻¹).1 (single w 1) = (((wc c n (rv n w))⁻¹ : Rˣ) : R) • single (rv n w) 1 := by
  have h := congrArg ((twist P 1 n)⁻¹).1 (twist_single P c hP n (rv n w))
  rw [rv_rv, ← Module.End.mul_apply, Units.inv_mul, map_smul, Module.End.one_apply] at h
  rw [h, smul_smul, Units.inv_mul, one_smul]

include hP in
theorem twist_apply (n : ℕ) (v : Strand (Fin N) n →₀ R) (w : Strand (Fin N) n) :
    (twist P 1 n).1 v w = wc c n (rv n w) * v (rv n w) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
  | single u r =>
    letI := decStrand (ι := Fin N) n
    rw [← mul_one r, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, twist_single P c hP, Finsupp.smul_apply, Finsupp.smul_apply,
      Finsupp.smul_apply, Finsupp.single_apply, Finsupp.single_apply]
    by_cases h : u = rv n w
    · subst h; rw [if_pos (rv_rv n w), if_pos rfl]; simp only [smul_eq_mul]; ring
    · rw [if_neg fun e => h (by rw [← e, rv_rv]), if_neg h]; simp

include hP in
/-- Conjugation by the change of basis moves the diagonal entries. -/
theorem diag_conj (n : ℕ) (f : Op R (Strand (Fin N) n)) (w : Strand (Fin N) n) :
    ((twist P 1 n).1 * f * ((twist P 1 n)⁻¹).1) (single w 1) w = f (single (rv n w) 1) (rv n w) := by
  rw [Module.End.mul_apply, Module.End.mul_apply, twist_inv_single P c hP, map_smul, map_smul, Finsupp.smul_apply, twist_apply P c hP,
    smul_eq_mul, ← mul_assoc, Units.inv_mul, one_mul]

end Gauge

/-! ### The two crossings -/

/-- The weight `d - 2 x` of the letter `x`. -/
def lw (d : ℕ) (x : Fin (d + 1)) : ℤ := (d : ℤ) - 2 * (x : ℕ)

theorem wts_rv (d : ℕ) : ∀ (n : ℕ) (w : Strand (Fin (d + 1)) n), wts (lw d) n (rv n w) = -wts (lw d) n w
  | 0, _ => rfl
  | n + 1, (w, x) => by
    rw [rv, wts, wts, wts_rv d n w, neg_add]
    congr 1
    rw [lw, lw, Fin.val_rev]; omega

/-- The sum of the diagonal entries at the words of weight `-c`, for the crossing of Murakami–Murakami. -/
noncomputable def wtr (d n : ℕ) (b : BraidGroup n) (c : ℤ) : ℤ[T;T⁻¹] :=
  ∑ w : Strand (Fin (d + 1)) (n + 1), if wts (lw d) (n + 1) w = -c then ((jonesGen (d + 1)).rep n b).1 (single w 1) w else 0

theorem mapE_diag {R S J : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (f : Op R J) (w : J) :
    mapE φ f (single w 1) w = φ (f (single w 1) w) := by
  rw [mapE_single, Finsupp.mapRange_apply]

theorem rep_diag (d n : ℕ) (b : BraidGroup n) (w : Strand (Fin (d + 1)) (n + 1)) :
    ((slEnh d).rep n b).1 (single w 1) w = spec sU (((jonesGen (d + 1)).rep n b).1 (single (rv (n + 1) w) 1) (rv (n + 1) w)) := by
  have h := rep_twist (S := jonesEnh (d + 1) sU) (S' := slEnh d) (P := flipU (gg d)) (D := 1) (c := 1)
    (by rw [Units.val_one, map_one, map_one, one_mul]; exact Commute.one_left _)
    (twBr_mul (jonesEnh (d + 1) sU) (flipU (gg d)) 1 1) n b
  rw [h, one_zpow, Units.val_one, one_smul, diag_conj (flipU (gg d)) (fun x => gg d x.rev) (fun x => ?_), jonesEnh, Enhanced.rep_map,
      mapE_diag]
  change Finsupp.linearCombination Qs (fun k : Fin (d + 1) => single k.rev (gg d k.rev : Qs)) (single x 1) = _
  rw [Finsupp.linearCombination_single, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- **The weight traces are Laurent polynomials.** -/
theorem sum_diag (d n : ℕ) (b : BraidGroup n) (c : ℤ) :
    (∑ w : Strand (Fin (d + 1)) (n + 1), if wts (lw d) (n + 1) w = c then ((slEnh d).rep n b).1 (single w 1) w else 0) =
      spec sU (wtr d n b c) := by
  rw [wtr, map_sum]
  refine (Equiv.sum_comp (Function.Involutive.toPerm (rv (n + 1)) (rv_rv (N := d + 1) (n + 1))) _).symm.trans ?_
  refine sum_congr rfl fun w _ => ?_
  rw [apply_ite (spec sU), map_zero, rep_diag]
  change (if wts (lw d) (n + 1) (rv (n + 1) w) = c then spec sU (((jonesGen (d + 1)).rep n b).1 (single (rv (n + 1) (rv (n + 1) w)) 1)
    (rv (n + 1) (rv (n + 1) w))) else 0) = _
  rw [rv_rv, wts_rv]
  exact if_congr (by omega) rfl rfl

/-! ### The value at `T = 1` -/

theorem jonesCoef_one (N i j n : ℕ) : jonesCoef (1 : ℤˣ) N i j n = if n = 0 then 1 else 0 := by
  have h : ∀ k : ℤ, zp (1 : ℤˣ) k = 1 := fun k => by rw [zp, one_zpow, Units.val_one]
  rw [jonesCoef, h, one_mul]
  rcases n with _ | n
  · rw [if_pos rfl, prod_range_zero, mul_one, add_zero, sBinom]; cases i <;> rfl
  · rw [if_neg n.succ_ne_zero, prod_range_succ', h, h, sub_self, mul_zero, mul_zero]

theorem jonesOp_one (N : ℕ) (x y : Fin N) : jonesOp (1 : ℤˣ) N (single (x, y) 1) = single (y, x) 1 := by
  refine Finsupp.ext fun ⟨i, j⟩ => ?_
  rw [jonesOp_entry, sum_eq_single 0]
  · rw [jonesCoef_one, if_pos rfl, Finsupp.single_apply]
    refine if_congr ?_ rfl rfl
    rw [Prod.mk.injEq, Fin.ext_iff, Fin.ext_iff]
    simp only [add_zero]
    exact and_congr Iff.rfl eq_comm
  · intro n _ hn
    rw [jonesCoef_one, if_neg hn, ite_self]
  · intro h
    exact absurd (mem_range.2 (by have := x.isLt; omega)) h

/-- **The value at `T = 1`** of the weight traces of a torus braid. -/
theorem one_wtr (d : ℕ) {n t : ℕ} (hc : t.Coprime (n + 1)) (c : ℤ) :
    one' (wtr d n (torusBraid n t) c) = ∑ x : Fin (d + 1), if (n + 1 : ℤ) * lw d x = -c then 1 else 0 := by
  have hu : Units.map one'.toMonoidHom tU = 1 := Units.ext (one'_T 1)
  have hb : ((jonesGen (d + 1)).map one').br.1 = jonesOp (1 : ℤˣ) (d + 1) := by
    rw [← hu]; exact mapE_jonesOp one' tU (d + 1)
  rw [← sum_fixed ((jonesGen (d + 1)).map one').br (fun x y => by rw [hb, jonesOp_one]) ((jonesGen (d + 1)).map one').yb hc (lw d) (-c),
    wtr, map_sum]
  refine sum_congr rfl fun w _ => ?_
  rw [apply_ite one', map_zero, ← mapE_diag, ← Enhanced.rep_map]; rfl

end QOU.Mass.QuantumSl2.Alg
