import BraidKnotOctonion.TorusKnotColouredJones.TorusTrace
import MathlibExt.TorusJones.Morton

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coloured Jones polynomial of a torus knot: the formula of Rosso-Jones and Morton

`J_N` is the coloured Jones polynomial of a closed braid from the `R`-matrix of the `N`-dimensional module, `N = d + 1`, with value `1`
at the unknot, in `ℤ[T, T⁻¹]`, `q = T^4`. Let `p, t` be coprime and let `b = (σ_0 ⋯ σ_{p-2})^t` on `p` strands; its closure is the torus
knot `T(p, t)`.

* **`jonesPoly_torus`**: `(T^{2N} - T^{-2N}) J_N(b) = ∑_y T^{t (y (p y - 2) - p (N² - 1))} (T^{2 - 2 p y} - T^{2 p y - 2})`, over the
  weights `y = d, d - 2, …, -d`.
* **`jonesPoly_eq_torusJones`**: for `1 < p < t` and for `1 < t < p`, `J_N(b)(T)` is Morton's polynomial `torusJones` at `q = T^4`, with
  the smaller of `p, t` first. **`colouredJones_torus`**: the same for the value at a unit `r` of any commutative ring, `q = r^4`.

*Proof.* `J_N(b)` times the quantum dimension is the trace of `b` with the turn weights, times the framing factor
`T^{-(N² - 1) (p - 1) t}`. The trace is the sum over highest weights `c` of the trace of `b` on the part of highest weight `c`
(`tau_eq`) times the quantum dimension `[c + 1]`. The terms with `p y = -c` and with `p y = -c - 2` together run over all weights `y` of
the colour once. Substituting `y = 2 j - N + 1` gives the exponents of Morton; the change `y ↦ -y` exchanges `p` and `t`. ∎

-- Ref: [rosso-jones1993]; H. R. Morton, *The coloured Jones function and Alexander polynomial for torus knots*, Math. Proc. Cambridge
-- Philos. Soc. 117 (1995), 129-135.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset LaurentPolynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones
open Finsupp (single)
open QOU.Mass.QuantumSl2.StateSumHolonomic
open scoped TensorProduct

/-! ### The turn weights on words -/

theorem Kp_wb (d n : ℕ) (w : Wrd d n) :
    (pwQ d n).rep.Kp (wb d n w) = zpowOf sq sq⁻¹ sq_mul_inv (2 * wts (lw d) (n + 1) w) • wb d n w := by
  have h1 := P_wb d n w (wts (lw d) (n + 1) w)
  rw [if_pos rfl] at h1
  have h2 := LinearMap.congr_fun ((pwQ d n).rep.Kp_P (wts (lw d) (n + 1) w)) (wb d n w)
  rw [Module.End.mul_apply, h1, LinearMap.smul_apply, h1] at h2
  exact h2

theorem tens_mu_single (d : ℕ) : ∀ (n : ℕ) (w : Strand (Fin (d + 1)) n),
    tens (slEnh d).mu n (single w 1) = zp sU (2 * wts (lw d) n w) • single w 1
  | 0, w => by
    rw [wts, mul_zero, zp, zpow_zero, Units.val_one, one_smul]; rfl
  | n + 1, (a, x) => by
    have h1 : (slEnh d).mu (single x 1) = zp sU (2 * lw d x) • single x 1 := by
      change (Finsupp.linearCombination Qs fun i : Fin (d + 1) => single i (zp sU (2 * ((d : ℤ) - 2 * i)))) (single x 1) = _
      rw [Finsupp.linearCombination_single, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]; rfl
    change (up (tens (slEnh d).mu n)) (ampR (slEnh d).mu (single (a, x) 1)) = _
    rw [ampR_single, h1, Finsupp.mapDomain_smul, Finsupp.mapDomain_single, map_smul]
    change _ • (ampL (tens (slEnh d).mu n)) (single (a, x) 1) = _
    rw [ampL_single, tens_mu_single d n a, Finsupp.mapDomain_smul, Finsupp.mapDomain_single, smul_smul, wts, mul_add, add_comm (2 * _),
        zp_add]

theorem op_Kp (d n : ℕ) : op d n (pwQ d n).rep.Kp = tens (slEnh d).mu (n + 1) := by
  refine op_ext fun w => ?_
  rw [op_single, Kp_wb, map_smul, Module.Basis.repr_self, tens_mu_single]
  rfl

theorem trace_eq_tr (d n : ℕ) (f : Module.End Qs (pwQ d n).M) : LinearMap.trace Qs (pwQ d n).M f = tr (op d n f) := trace_wb d n f

/-! ### The sum over highest weights -/

/-- `[c + 1]`. -/
noncomputable def qd (c : ℕ) : ℤ[T;T⁻¹] := ∑ j : Fin (c + 1), T (2 * wt c j)

theorem qd_mul (c : ℕ) : qd c * (T 2 - T (-2)) = T (2 * (c + 1)) - T (-(2 * (c + 1))) := by
  have h := sum_range_sub' (fun i : ℕ => (T (2 * (c + 1) - 4 * i) : ℤ[T;T⁻¹])) (c + 1)
  rw [show (2 * ((c : ℤ) + 1) - 4 * ((c + 1 : ℕ) : ℤ)) = -(2 * (c + 1)) by push_cast; ring,
    show (2 * ((c : ℤ) + 1) - 4 * ((0 : ℕ) : ℤ)) = 2 * (c + 1) by push_cast; ring] at h
  rw [← h, qd, sum_mul, ← Fin.sum_univ_eq_sum_range (fun i : ℕ => (T (2 * (c + 1) - 4 * i) : ℤ[T;T⁻¹]) - T (2 * (c + 1) - 4 * ((i + 1 : ℕ)
      : ℤ)))]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sub, ← T_add, ← T_add]
  congr 2 <;> simp only [wt] <;> push_cast <;> ring

/-- The summand of the formula of Rosso-Jones at the weight `y`. -/
noncomputable def rj (d n t : ℕ) (y : ℤ) : ℤ[T;T⁻¹] := T (ex d n t y) * (T (2 - 2 * (n + 1) * y) - T (2 * (n + 1) * y - 2))

theorem sum_tau {d n t : ℕ} (hn : 1 ≤ n) (hc : t.Coprime (n + 1)) {N : ℕ} (hN : (n + 1) * d + 1 ≤ N) :
    (∑ c ∈ range N, tau d n t c * qd c) * (T 2 - T (-2)) = ∑ x : Fin (d + 1), rj d n t (lw d x) := by
  rw [sum_mul]
  have h1 : ∀ c ∈ range N, tau d n t c * qd c * (T 2 - T (-2)) =
      ∑ x : Fin (d + 1), ((if (c : ℤ) = -((n + 1) * lw d x) then rj d n t (lw d x) else 0) +
        if (c : ℤ) = -((n + 1) * lw d x) - 2 then rj d n t (-lw d x) else 0) := fun c _ => by
    rw [mul_assoc, qd_mul, tau_eq hc, sum_mul]
    refine sum_congr rfl fun x _ => ?_
    rw [sub_mul, sub_eq_add_neg]
    congr 1
    · by_cases h : (c : ℤ) = -((n + 1) * lw d x)
      · rw [if_pos (by omega), if_pos h, h, rj]; congr 3 <;> ring
      · rw [if_neg (by omega), if_neg h, zero_mul]
    · by_cases h : (c : ℤ) = -((n + 1) * lw d x) - 2
      · rw [if_pos (by omega), if_pos h, h, rj, ← mul_neg, neg_sub]; congr 3 <;> ring
      · rw [if_neg (by omega), if_neg h, zero_mul, neg_zero]
  have hb : ∀ x : Fin (d + 1), -(d : ℤ) ≤ lw d x ∧ lw d x ≤ d := fun x => by have := x.2; simp only [lw]; omega
  have hN' : ((n : ℤ) + 1) * d + 1 ≤ N := by exact_mod_cast hN
  have h2 : ∀ (e : ℤ) (F : ℤ[T;T⁻¹]), e < N → (∑ c ∈ range N, if (c : ℤ) = e then F else 0) = if 0 ≤ e then F else 0 := fun e F he => by
    split_ifs with h
    · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h
      rw [sum_eq_single_of_mem m (mem_range.2 (by omega)) fun c _ hcm => if_neg (by omega), if_pos rfl]
    · exact sum_eq_zero fun c _ => if_neg (by omega)
  rw [sum_congr rfl h1, sum_comm]
  simp only [sum_add_distrib]
  rw [sum_congr rfl fun x _ => h2 _ _ (by have := hb x; nlinarith), sum_congr rfl fun x _ => h2 _ _ (by have := hb x; nlinarith),
    ← Equiv.sum_comp Fin.revPerm (fun x : Fin (d + 1) => if 0 ≤ -(((n : ℤ) + 1) * lw d x) - 2 then rj d n t (-lw d x) else 0),
        ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  have h3 : lw d (Fin.revPerm x) = -lw d x := by
    have := x.2
    rw [Fin.revPerm_apply]; simp only [lw, Fin.val_rev]; omega
  rw [h3, neg_neg]
  rcases le_or_gt (lw d x) 0 with h | h
  · rw [if_pos (by nlinarith), if_neg (by nlinarith), add_zero]
  · rw [if_neg (by nlinarith), if_pos (by nlinarith), zero_add]

/-! ### The formula -/

/-- The trace of the torus braid with the turn weights. -/
theorem tr_torus {d n t : ℕ} (hn : 1 ≤ n) (hc : t.Coprime (n + 1)) :
    tr ((rp d n (torusBraid n t)).1 * tens (slEnh d).mu (n + 1)) * spec sU (T 2 - T (-2)) =
      spec sU (∑ x : Fin (d + 1), rj d n t (lw d x)) := by
  obtain ⟨G, K, _, a, A, h1, h2, -, h4⟩ := exists_parts d n t
  obtain ⟨N, hN, hN'⟩ : ∃ N, (∀ k, a k < N) ∧ (n + 1) * d + 1 ≤ N :=
    ⟨∑ k, a k + ((n + 1) * d + 1), fun k => by have := single_le_sum (fun i _ => Nat.zero_le (a i)) (mem_univ k); omega, by omega⟩
  rw [← h1, ← op_Kp, ← map_mul, ← trace_eq_tr, h4 N hN, ← sum_tau hn hc hN', map_mul, map_sum]
  congr 1
  refine sum_congr rfl fun c _ => ?_
  rw [h2, map_mul, qd, map_sum]
  exact congrArg _ (sum_congr rfl fun j _ => (spec_zp _).symm)

theorem slEnh_al (d : ℕ) : (slEnh d).al = sU ^ (((d + 1 : ℕ) : ℤ) ^ 2 - 1) := by
  change 1 * (jonesEnh (d + 1) sU).al = _
  rw [one_mul, jonesEnh_al]

/-- The coloured Jones polynomial times the quantum dimension is the trace with the turn weights and the framing factor. -/
theorem jonesPoly_mul_qdim (d n : ℕ) (b : BraidGroup n) :
    spec sU (jonesPoly (d + 1) ⟨n, b⟩ * qdim (d + 1)) =
      spec sU (T (-(cas d * writhe n b))) * tr ((rp d n b).1 * tens (slEnh d).mu (n + 1)) := by
  have h1 := congrArg (fun f => tr (f * tens (slEnh d).mu 1)) (slEnh_openInv d n b)
  rw [smul_mul_assoc, one_mul, map_smul, tr_slMu, smul_eq_mul, Enhanced.openInv, smul_mul_assoc, map_smul, smul_eq_mul, ← tr_openTr] at h1
  rw [map_mul]
  refine Eq.trans ?_ (h1.symm.trans ?_)
  · rfl
  · congr 1
    rw [show (slEnh d).be = 1 from jonesEnh_be (d + 1) sU, one_zpow, mul_one, slEnh_al, ← zpow_mul, spec_T, zp]
    congr 2
    rw [cas]; push_cast; ring

/-- **The coloured Jones polynomial of a torus knot**, for every coprime pair `n + 1 ≥ 2` and `t`, and every colour `d + 1`. -/
theorem jonesPoly_torus {d n t : ℕ} (hn : 1 ≤ n) (hc : t.Coprime (n + 1)) :
    jonesPoly (d + 1) ⟨n, torusBraid n t⟩ * (T (2 * ((d + 1 : ℕ) : ℤ)) - T (-(2 * ((d + 1 : ℕ) : ℤ)))) =
      T (-(cas d * (t * n))) * ∑ x : Fin (d + 1), rj d n t (lw d x) := by
  refine spec_injective ?_
  rw [← qdim_mul, ← mul_assoc, map_mul, jonesPoly_mul_qdim, writhe_torusBraid, mul_assoc, tr_torus hn hc, ← map_mul]

/-! ### Morton's polynomial -/

open MathlibExt.TorusJones

/-- The substitution `q = T^4`. -/
noncomputable def qT4 : ℤ[T;T⁻¹] →+* ℤ[T;T⁻¹] := lev (tU ^ 4)

theorem qT4_T (k : ℤ) : qT4 (T k) = T (4 * k) := by
  rw [qT4, lev_T, ← zpow_natCast, ← zpow_mul]; exact tU_zpow _

/-- The sum of Rosso-Jones, in terms of the exponents of Morton. -/
theorem sum_exp {s t : ℕ} (h : Good s t) (d : ℕ) (E : ℤ → ℤ) (F : ℤ → ℤ) (e : ℤ)
    (hE : ∀ y, e + E y = s * t * (y ^ 2 - cas d) - 2 * (s + t) * y + 2)
    (hF : (∀ y, e + F y = s * t * (y ^ 2 - cas d) + 2 * (s - t) * y - 2) ∨
      ∀ y, e + F (-y) = s * t * (y ^ 2 - cas d) + 2 * (s - t) * y - 2) :
    T e * ∑ x : Fin (d + 1), ((T (E (lw d x)) : ℤ[T;T⁻¹]) - T (F (lw d x))) =
      T (-(2 * ((d + 1 : ℕ) : ℤ))) * ∑ j ∈ range (d + 1), (T (4 * exp₁ s t (d + 1 : ℕ) j) - T (4 * exp₂ s t (d + 1 : ℕ) j)) := by
  have hg := h.genus_cast
  have h3 : ∀ x : Fin (d + 1), lw d (Fin.revPerm x) = -lw d x := fun x => by
    have := x.2
    rw [Fin.revPerm_apply]; simp only [lw, Fin.val_rev]; omega
  rw [sum_sub_distrib, sum_sub_distrib, mul_sub, mul_sub, ← Fin.sum_univ_eq_sum_range (fun j : ℕ => (T (4 * exp₁ s t (d + 1 : ℕ) j) :
      ℤ[T;T⁻¹])),
    ← Fin.sum_univ_eq_sum_range (fun j : ℕ => (T (4 * exp₂ s t (d + 1 : ℕ) j) : ℤ[T;T⁻¹])),
    ← Equiv.sum_comp Fin.revPerm (fun x : Fin (d + 1) => (T (E (lw d x)) : ℤ[T;T⁻¹]))]
  simp only [mul_sum, ← T_add]
  congr 1
  · refine sum_congr rfl fun x _ => ?_
    rw [h3, hE]
    congr 1
    rw [cas, exp₁, lw]; push_cast; linear_combination (2 * d : ℤ) * hg
  · have h4 : ∀ x : Fin (d + 1), (s * t * ((-lw d x) ^ 2 - cas d) + 2 * (s - t) * -lw d x - 2 : ℤ) =
        -(2 * ((d + 1 : ℕ) : ℤ)) + 4 * exp₂ s t (d + 1 : ℕ) x := fun x => by
      rw [cas, exp₂, lw]; push_cast; linear_combination (2 * d : ℤ) * hg
    obtain hF | hF := hF
    · rw [← Equiv.sum_comp Fin.revPerm]
      exact sum_congr rfl fun x _ => by rw [h3, hF, h4]
    · exact sum_congr rfl fun x _ => by rw [← h4, ← hF, neg_neg]

theorem sum_rj {s t : ℕ} (h : Good s t) (d n m : ℕ) (hs : n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s) :
    T (-(cas d * (m * n))) * ∑ x : Fin (d + 1), rj d n m (lw d x) =
      T (-(2 * ((d + 1 : ℕ) : ℤ))) * ∑ j ∈ range (d + 1), (T (4 * exp₁ s t (d + 1 : ℕ) j) - T (4 * exp₂ s t (d + 1 : ℕ) j)) := by
  have hr : ∀ x : Fin (d + 1), rj d n m (lw d x) =
      T (ex d n m (lw d x) + (2 - 2 * (n + 1) * lw d x)) - T (ex d n m (lw d x) + (2 * (n + 1) * lw d x - 2)) := fun x => by
    rw [rj, mul_sub, ← T_add, ← T_add]
  rw [sum_congr rfl fun x _ => hr x]
  obtain ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ := hs
  · exact sum_exp h d (fun y => ex d n m y + (2 - 2 * (n + 1) * y)) (fun y => ex d n m y + (2 * (n + 1) * y - 2)) _
      (fun y => by rw [ex]; push_cast; ring) (.inl fun y => by rw [ex]; push_cast; ring)
  · exact sum_exp h d (fun y => ex d n m y + (2 - 2 * (n + 1) * y)) (fun y => ex d n m y + (2 * (n + 1) * y - 2)) _
      (fun y => by rw [ex]; push_cast; ring) (.inr fun y => by rw [ex]; push_cast; ring)

/-- **The coloured Jones polynomial of the torus knot `T(s,t)`, `1 < s < t` coprime, is Morton's polynomial at `q = T^4`**, for the
closed braid on `s` strands and for the one on `t` strands, in every colour `d + 1`. -/
theorem jonesPoly_eq_torusJones {s t : ℕ} (h : Good s t) (d n m : ℕ) (hs : n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s) :
    jonesPoly (d + 1) ⟨n, torusBraid n m⟩ = qT4 (torusJones s t (d + 1)) := by
  have h1 := h.one_lt
  have h2 := h.lt
  have hc : m.Coprime (n + 1) := by
    obtain ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ := hs
    · exact h.cop.symm
    · exact h.cop
  have h3 := jonesPoly_torus (d := d) (by omega : 1 ≤ n) hc
  have h4 := congrArg qT4 (h.sub_one_mul_torusJones d.succ_pos)
  simp only [map_mul, map_sub, map_one, map_sum, qT4_T] at h4
  rw [sum_rj h d n m hs, ← h4] at h3
  have h5 : (T (2 * ((d + 1 : ℕ) : ℤ)) : ℤ[T;T⁻¹]) - T (-(2 * ((d + 1 : ℕ) : ℤ))) =
      T (-(2 * ((d + 1 : ℕ) : ℤ))) * (T (4 * ((d + 1 : ℕ) : ℤ)) - 1) := by
    rw [mul_sub, ← T_add, mul_one]; congr 2; ring
  have h6 : (T (2 * ((d + 1 : ℕ) : ℤ)) : ℤ[T;T⁻¹]) - T (-(2 * ((d + 1 : ℕ) : ℤ))) ≠ 0 := fun h0 => by
    have h7 := AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ)) (sub_eq_zero.1 h0 : T _ = T _)
    omega
  refine spec_injective (mul_right_cancel₀ ((map_ne_zero_iff _ spec_injective).2 h6) ?_)
  rw [← map_mul, ← map_mul, h3, h5]
  congr 1; ring

/-- **The values of the coloured Jones polynomial of a torus knot**: at a unit `r` of a commutative ring, `q = r^4`. -/
theorem colouredJones_torus {R : Type*} [CommRing R] {s t : ℕ} (h : Good s t) (d n m : ℕ) (hs : n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s)
    (r : Rˣ) : colouredJones (d + 1) r ⟨n, torusBraid n m⟩ = lev (r ^ 4) (torusJones s t (d + 1)) := by
  rw [colouredJones, jonesPoly_eq_torusJones h d n m hs]
  refine DFunLike.congr_fun (f := (spec r).comp qT4) (ringHom_ext' ?_) _
  rw [RingHom.comp_apply, qT4_T, lev_T, spec_T, zp, ← zpow_natCast r 4, ← zpow_mul]
  rfl

end QOU.Mass.QuantumSl2.Alg
