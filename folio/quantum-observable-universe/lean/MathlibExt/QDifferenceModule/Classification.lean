/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.Isomorphic
import MathlibExt.QDifferenceModule.Solution
import Mathlib.Algebra.Polynomial.Roots

/-!
# The irreducible `q`-difference modules

`exists_isIso_ramOp`: every irreducible `q`-difference module over the convergent Laurent series is
isomorphic to a module `E(c z^{t/n})`.

## Why

Take a vector `e ≠ 0` of the irreducible module `M` and its shortest relation `Σ_{i≤m} a_i Φ^i e =
0`, `a_m = 1`. Then `e, Φ e, …, Φ^{m-1} e` is a basis and `a_0 ≠ 0`. A linear map `M → E(c z^{t/n})`
that respects the operators is the same as a series `y` with `Σ a_i Φ^i y = 0`. Let `t/n` be the
largest of the numbers `(ord a_0 - ord a_i)/i`, the slope of the first edge of the Newton polygon.
After division by a monomial the equation has convergent coefficients, and their constant terms are
those of a polynomial in `c` with at least two terms. For a root `c` of the least absolute value
there is a convergent solution `y ≠ 0`. The map is then not zero, and since both modules are
irreducible, it is an isomorphism.

-- Ref: [vanderput2006] Theorem 3.4.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k] [IsDomain k] {v : AbsoluteValue k ℝ}

section Module

variable {M M' : Type*} [AddCommGroup M] [Module (ConvLaurent v) M] [AddCommGroup M']
    [Module (ConvLaurent v) M']

theorem IsDifferenceModule.map_zero {q : kˣ} {Φ : M → M} (h : IsDifferenceModule v q Φ) :
    Φ 0 = 0 := by
  have := h.map_add 0 0
  rw [add_zero] at this
  exact left_eq_add.1 this

theorem IsDifferenceModule.map_sum {q : kˣ} {Φ : M → M} (h : IsDifferenceModule v q Φ) {ι : Type*}
    (s : Finset ι) (f : ι → M) : Φ (∑ i ∈ s, f i) = ∑ i ∈ s, Φ (f i) :=
  _root_.map_sum ({ toFun := Φ, map_zero' := h.map_zero, map_add' := h.map_add } : M →+ M) f s

/-- **Schur's lemma**: a nonzero map between irreducible difference modules is an isomorphism. -/
theorem isIso_of_ne_zero {q : kˣ} {Φ : M → M} {Φ' : M' → M'} (h : IsDifferenceModule v q Φ)
    (h' : IsDifferenceModule v q Φ') (hi : IsIrreducible v Φ) (hi' : IsIrreducible v Φ')
    (F : M →ₗ[ConvLaurent v] M') (hF : ∀ m, F (Φ m) = Φ' (F m)) (h0 : F ≠ 0) : IsIso v Φ Φ' := by
  have hker : LinearMap.ker F = ⊥ := by
    refine (hi.2 _ fun m => ?_).resolve_right fun ht => h0 (LinearMap.ker_eq_top.1 ht)
    rw [LinearMap.mem_ker, LinearMap.mem_ker, hF]
    exact ⟨fun hz => h'.bijective.1 (hz.trans h'.map_zero.symm), fun hz => by rw [hz, h'.map_zero]⟩
  have hran : LinearMap.range F = ⊤ := by
    refine (hi'.2 _ fun m => ⟨?_, ?_⟩).resolve_left fun hb => h0 (LinearMap.range_eq_bot.1 hb)
    · rintro ⟨x, hx⟩
      obtain ⟨y, rfl⟩ := h.bijective.2 x
      exact ⟨y, h'.bijective.1 (by rw [← hF, hx])⟩
    · rintro ⟨x, rfl⟩
      exact ⟨Φ x, hF x⟩
  exact ⟨LinearEquiv.ofBijective F ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩, hF⟩

/-- An irreducible difference module has a cyclic vector, and the constant term of its operator is
not zero. -/
theorem exists_cyclicVector (hk : IsField k) {q : kˣ} {Φ : M → M} (h : IsDifferenceModule v q Φ)
    (hi : IsIrreducible v Φ) : ∃ (e : M) (m : ℕ) (a : ℕ → ConvLaurent v), 0 < m ∧ a 0 ≠ 0 ∧
        IsCyclicVector Φ e m a := by
  letI := (isField (v := v) hk).toField
  haveI := h.finite
  obtain ⟨e, he⟩ := @exists_ne M hi.1 0
  have hdep : ∃ m, ¬ LinearIndependent (ConvLaurent v) fun i : Fin m => Φ^[i] e :=
    ⟨Module.finrank (ConvLaurent v) M + 1, fun hl => by
      have := hl.fintype_card_le_finrank
      rw [Fintype.card_fin] at this
      omega⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m, (¬ LinearIndependent (ConvLaurent v) fun i : Fin (m + 1) => Φ^[i] e) ∧
      LinearIndependent (ConvLaurent v) fun i : Fin m => Φ^[i] e := by
    obtain ⟨N, hN⟩ := hdep
    induction N with
    | zero => exact absurd (linearIndependent_empty_type (R := ConvLaurent v)) hN
    | succ N ih =>
      by_cases hl : LinearIndependent (ConvLaurent v) fun i : Fin N => Φ^[i] e
      · exact ⟨N, hN, hl⟩
      · exact ih hl
  have hm0 : 0 < m := by
    rcases Nat.eq_zero_or_pos m with rfl | hm0
    · refine absurd ?_ hm
      show LinearIndependent (ConvLaurent v) fun i : Fin 1 => Φ^[i] e
      exact LinearIndependent.of_subsingleton (R := ConvLaurent v) (v := fun i : Fin 1 => Φ^[i] e) 0 he
    · exact hm0
  -- the relation
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ConvLaurent v, Φ^[m] e + ∑ i ∈ Finset.range m, a i • Φ^[i] e = 0 := by
    have hmem : Φ^[m] e ∈ Submodule.span (ConvLaurent v) (Set.range fun i : Fin m => Φ^[i] e) := by
      by_contra hn
      refine hm ?_
      rw [linearIndependent_fin_succ']
      exact ⟨hmin, hn⟩
    obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun _).1 hmem
    refine ⟨fun i => if h : i < m then -a ⟨i, h⟩ else 0, ?_⟩
    rw [Finset.sum_range, ← ha, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun i _ => ?_
    beta_reduce
    rw [dif_pos i.2, neg_smul, add_neg_cancel]
  have ha0 : a 0 ≠ 0 := fun h0 => by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm0.ne'
    choose b hb using fun i => (sigma_bijective (v := v) q).2 (a i)
    have h1 : Φ (Φ^[m] e + ∑ i ∈ Finset.range m, b (i + 1) • Φ^[i] e) = Φ 0 := by
      rw [h.map_add, h.map_sum, h.map_zero, ← ha, Finset.sum_range_succ', h0, zero_smul, add_zero,
        Function.iterate_succ_apply']
      refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
      rw [h.map_smul, hb, Function.iterate_succ_apply']
    have h2 := h.bijective.1 h1
    have h3 := Fintype.linearIndependent_iff.1 hmin (fun i => if (i : ℕ) = m then 1 else b (i + 1))
        (by
      rw [Fin.sum_univ_castSucc]
      simp only [Fin.coe_castSucc, Fin.val_last, if_true, one_smul]
      rw [add_comm, ← h2, Finset.sum_range]
      exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [if_neg i.2.ne])) (Fin.last m)
    simp at h3
  refine ⟨e, m, a, hm0, ha0, hmin, ?_, ha⟩
  -- the span is stable
  set N := Submodule.span (ConvLaurent v) (Set.range fun i : Fin m => Φ^[i] e) with hNdef
  have hmemN : ∀ i < m, Φ^[i] e ∈ N := fun i hi => Submodule.subset_span ⟨⟨i, hi⟩, rfl⟩
  have hmN : Φ^[m] e ∈ N := by
    rw [eq_neg_of_add_eq_zero_left ha]
    exact N.neg_mem (Submodule.sum_mem _ fun i hi => N.smul_mem _ (hmemN i (Finset.mem_range.1 hi)))
  have hup : ∀ x ∈ N, Φ x ∈ N := fun x hx => by
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨i, rfl⟩
      show Φ (Φ^[i] e) ∈ N
      rw [← Function.iterate_succ_apply' Φ]
      rcases Nat.lt_or_eq_of_le (Nat.succ_le_of_lt i.2) with hlt | heq
      · exact hmemN _ hlt
      · rw [heq]; exact hmN
    · rw [h.map_zero]; exact N.zero_mem
    · intro x y _ _ hx hy; rw [h.map_add]; exact N.add_mem hx hy
    · intro s x _ hx; rw [h.map_smul]; exact N.smul_mem _ hx
  -- the preimages of the generators are in the span
  have hpre : ∀ x ∈ N, ∃ y ∈ N, Φ y = x := fun x hx => by
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨⟨i, hi⟩, rfl⟩
      rcases i with - | i
      · choose b hb using fun i => (sigma_bijective (v := v) q).2 (a i)
        obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm0.ne'
        have hb0 : b 0 ≠ 0 := fun h => ha0 (by rw [← hb, h, _root_.map_zero])
        obtain ⟨u, hu⟩ := (isField (v := v) hk).mul_inv_cancel ha0
        obtain ⟨w, hw⟩ := (sigma_bijective (v := v) q).2 (-u)
        refine ⟨w • (Φ^[m] e + ∑ i ∈ Finset.range m, b (i + 1) • Φ^[i] e), N.smul_mem _ (N.add_mem
          (hmemN m m.lt_succ_self) (Submodule.sum_mem _ fun i hi => N.smul_mem _ (hmemN i
          ((Finset.mem_range.1 hi).trans m.lt_succ_self)))), ?_⟩
        rw [h.map_smul, hw, h.map_add, h.map_sum]
        have h1 : Φ (Φ^[m] e) + ∑ i ∈ Finset.range m, Φ (b (i + 1) • Φ^[i] e) = -(a 0 • e) := by
          rw [Finset.sum_range_succ', ← add_assoc] at ha
          rw [show a 0 • e = a 0 • Φ^[0] e from rfl, ← eq_neg_of_add_eq_zero_left ha,
              Function.iterate_succ_apply']
          refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
          rw [h.map_smul, hb, Function.iterate_succ_apply']
        rw [h1, neg_smul, smul_neg, neg_neg, smul_smul, mul_comm, hu, one_smul]
        rfl
      · exact ⟨Φ^[i] e, hmemN i (Nat.lt_of_succ_lt hi), (Function.iterate_succ_apply' Φ i e).symm⟩
    · exact ⟨0, N.zero_mem, h.map_zero⟩
    · rintro x y _ _ ⟨x', hx', rfl⟩ ⟨y', hy', rfl⟩
      exact ⟨x' + y', N.add_mem hx' hy', h.map_add _ _⟩
    · rintro s x _ ⟨x', hx', rfl⟩
      obtain ⟨w, rfl⟩ := (sigma_bijective (v := v) q).2 s
      exact ⟨w • x', N.smul_mem _ hx', h.map_smul _ _⟩
  refine (hi.2 N fun x => ⟨fun hx => ?_, hup x⟩).resolve_left fun hb => he ?_
  · obtain ⟨y, hy, hyx⟩ := hpre _ hx
    rwa [← h.bijective.1 hyx]
  · have := hmemN 0 hm0
    rw [hb] at this
    exact (Submodule.mem_bot _).1 this

/-- A series that satisfies the equation of a cyclic vector gives a map of difference modules. -/
theorem exists_map {q r c : kˣ} {n : ℕ} [NeZero n] (hr : r ^ n = q) {t : ℤ} {Φ : M → M}
    (h : IsDifferenceModule v q Φ) {e : M} {m : ℕ} {a : ℕ → ConvLaurent v} (hm : 0 < m)
    (he : IsCyclicVector Φ e m a) (y : Ramified v n)
    (hy : (ramOp n r c t)^[m] y + ∑ i ∈ Finset.range m, a i • (ramOp n r c t)^[i] y = 0) :
    ∃ F : M →ₗ[ConvLaurent v] Ramified v n, F e = y ∧ ∀ x, F (Φ x) = ramOp n r c t (F x) := by
  have h' := isDifferenceModule_ramOp (v := v) hr c t
  let b := Module.Basis.mk he.1 he.2.1.ge
  let F := b.constr ℕ fun i : Fin m => (ramOp (v := v) n r c t)^[i] y
  have hF : ∀ i < m, F (Φ^[i] e) = (ramOp n r c t)^[i] y := fun i hi => by
    have := b.constr_basis ℕ (fun i : Fin m => (ramOp (v := v) n r c t)^[i] y) ⟨i, hi⟩
    rwa [Module.Basis.mk_apply] at this
  have hFm : F (Φ^[m] e) = (ramOp n r c t)^[m] y := by
    rw [eq_neg_of_add_eq_zero_left he.2.2, eq_neg_of_add_eq_zero_left hy, map_neg, map_sum]
    refine congrArg Neg.neg (Finset.sum_congr rfl fun i hi => ?_)
    rw [map_smul, hF i (Finset.mem_range.1 hi)]
  refine ⟨F, hF 0 hm, fun x => ?_⟩
  have hx : x ∈ Submodule.span (ConvLaurent v) (Set.range fun i : Fin m => Φ^[i] e) := by
    rw [he.2.1]; trivial
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨i, rfl⟩
    show F (Φ (Φ^[i] e)) = ramOp n r c t (F (Φ^[i] e))
    rw [hF i i.2, ← Function.iterate_succ_apply' Φ, ← Function.iterate_succ_apply' (ramOp n r c t)]
    rcases Nat.lt_or_eq_of_le (Nat.succ_le_of_lt i.2) with hlt | heq
    · exact hF _ hlt
    · rw [heq]; exact hFm
  · rw [h.map_zero, map_zero, h'.map_zero]
  · intro x y _ _ hx hy
    rw [h.map_add, map_add, map_add, h'.map_add, hx, hy]
  · intro s x _ hx
    rw [h.map_smul, map_smul, map_smul, h'.map_smul, hx]

end Module

/-! ## The first edge of the Newton polygon -/

/-- The slope of the first edge: a rational number `s` with `ord a_0 ≤ ord a_i + i s` for all `i`
with `a_i ≠ 0`, and with equality for some `i ≥ 1`. -/
theorem exists_slope (m : ℕ) (hm : 0 < m) (a : ℕ → ConvLaurent v) (ham : a m ≠ 0) :
    ∃ s : ℚ, (∀ i ≤ m, a i ≠ 0 → (ord (a 0) : ℚ) ≤ ord (a i) + i * s) ∧
      ∃ i ≤ m, 0 < i ∧ a i ≠ 0 ∧ (ord (a 0) : ℚ) = ord (a i) + i * s := by
  have hfin : {i | i ≤ m ∧ 0 < i ∧ a i ≠ 0}.Finite := (Set.finite_Iic m).subset fun i h => h.1
  obtain ⟨j, ⟨hj, hj0, hja⟩, hmax⟩ := Set.exists_max_image _
    (fun i : ℕ => ((ord (a 0) : ℚ) - ord (a i)) / i) hfin ⟨m, le_rfl, hm, ham⟩
  have hj0' : (0 : ℚ) < j := by exact_mod_cast hj0
  refine ⟨((ord (a 0) : ℚ) - ord (a j)) / j, fun i hi hia => ?_, j, hj, hj0, hja, ?_⟩
  · rcases Nat.eq_zero_or_pos i with rfl | hi0
    · simp
    · have hi0' : (0 : ℚ) < i := by exact_mod_cast hi0
      have := hmax i ⟨hi, hi0, hia⟩
      rw [div_le_iff₀ hi0'] at this
      linarith
  · rw [mul_div_cancel₀ _ hj0'.ne']; ring

/-- A polynomial with nonzero constant term and another nonzero term has a root of the least
absolute value: a unit `c` such that no `c r^j`, `j ≥ 1`, is a root, if `|r| < 1`. -/
theorem exists_least_root (hk : ∀ p : Polynomial k, p.natDegree ≠ 0 → ∃ x, p.eval x = 0)
    (hf : IsField k) (m : ℕ)
    (g : ℕ → k) (h0 : g 0 ≠ 0) {i₁ : ℕ} (hi₁ : i₁ ≤ m) (hpos : 0 < i₁) (h1 : g i₁ ≠ 0) (r : kˣ)
        (hr : v r < 1) :
    ∃ c : kˣ, ∑ i ∈ Finset.range (m + 1), g i * (c : k) ^ i = 0 ∧
      ∀ j, 0 < j → ∑ i ∈ Finset.range (m + 1), g i * ((c : k) * (r : k) ^ j) ^ i ≠ 0 := by
  let p : Polynomial k := ∑ i ∈ Finset.range (m + 1), Polynomial.monomial i (g i)
  have hco : ∀ i ≤ m, p.coeff i = g i := fun i hi => by
    rw [Polynomial.finset_sum_coeff]
    simp only [Polynomial.coeff_monomial]
    rw [Finset.sum_ite_eq' (Finset.range (m + 1)) i g,
        if_pos (Finset.mem_range.2 (Nat.lt_succ_of_le hi))]
  have hev : ∀ x, p.eval x = ∑ i ∈ Finset.range (m + 1), g i * x ^ i := fun x => by
    rw [Polynomial.eval_finset_sum]
    exact Finset.sum_congr rfl fun i _ => Polynomial.eval_monomial
  have hdeg : p.natDegree ≠ 0 := by
    have := Polynomial.le_natDegree_of_ne_zero (p := p) (n := i₁) (by rwa [hco i₁ hi₁])
    omega
  have hp0 : p ≠ 0 := fun h => hdeg (by rw [h, Polynomial.natDegree_zero])
  obtain ⟨c, hc, hmin⟩ := Set.exists_min_image {x | p.eval x = 0} (fun x => v x)
    ((Polynomial.finite_setOf_isRoot hp0)) (hk p hdeg)
  have hc' : p.eval c = 0 := hc
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [← Polynomial.coeff_zero_eq_eval_zero, hco 0 (Nat.zero_le m)] at hc'
    exact h0 hc'
  obtain ⟨u, hu⟩ := hf.mul_inv_cancel hc0
  refine ⟨⟨c, u, hu, by rw [mul_comm]; exact hu⟩, by rw [← hev]; exact hc', fun j hj hz => ?_⟩
  rw [← hev] at hz
  have h2 : v c ≤ v (c * (r : k) ^ j) := hmin _ hz
  rw [v.map_mul, map_pow] at h2
  exact absurd h2 (not_le.2 (mul_lt_of_lt_one_right (v.pos hc0)
      (pow_lt_one₀ (v.nonneg _) hr hj.ne')))

/-- A convergent Laurent series without negative exponents is a convergent power series. -/
theorem exists_powerSeries (f : ConvLaurent v) (h : ∀ i < 0, cf f i = 0) :
    ∃ p : PowerSeries k, IsConv v p ∧ f.1 = HahnSeries.ofPowerSeries ℤ k p ∧
      ∀ n : ℕ, PowerSeries.coeff n p = cf f n := by
  obtain ⟨m, -, C, R, hC, hR, hb⟩ := mem_iff.1 f.2
  refine ⟨PowerSeries.mk fun n => cf f n, ⟨C * R ^ m, R, by positivity, hR, fun n => ?_⟩, ?_,
      fun n =>
    PowerSeries.coeff_mk _ _⟩
  · have := hb (n + m)
    rw [PowerSeries.coeff_mk] at this ⊢
    rw [Nat.cast_add, add_sub_cancel_right] at this
    exact this.trans_eq (by rw [pow_add]; ring)
  · ext i
    rcases lt_or_ge i 0 with hi | hi
    · rw [coeff_ofPowerSeries_neg _ hi]; exact h i hi
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hi
      rw [HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk]; rfl

/-- **The equation of a cyclic vector has a solution** in a module `E(c z^{t/n})` with `t` prime to
`n`. -/
theorem exists_ramified_solution (hk : ∀ p : Polynomial k, p.natDegree ≠ 0 → ∃ x, p.eval x = 0)
    (hf : IsField k)
    (r : ℕ → kˣ) (hr : ∀ n, 0 < n → v (r n : k) < 1) (m : ℕ) (hm : 0 < m) (a : ℕ → ConvLaurent v)
        (ha0 : a 0 ≠ 0)
    (ham : a m = 1) : ∃ (n : ℕ) (_ : NeZero n) (t : ℤ) (c : kˣ) (y : Ramified v n),
        IsCoprime t (n : ℤ) ∧ y ≠ 0 ∧
      ∑ i ∈ Finset.range (m + 1), a i • (ramOp n (r n) c t)^[i] y = 0 := by
  obtain ⟨s, hs, i₁, hi₁, hi₁0, hai₁, hs₁⟩ := exists_slope m hm a (by rw [ham]; exact one_ne_zero)
  have hn0 : 0 < s.den := s.den_pos
  haveI : NeZero s.den := ⟨hn0.ne'⟩
  set n := s.den with hn
  set t := s.num with ht
  have hnQ : (0 : ℚ) < n := by exact_mod_cast hn0
  have hst : s * n = t := Rat.mul_den_eq_num s
  set l : ℤ := n * ord (a 0) with hl
  have hs' : ∀ i ≤ m, a i ≠ 0 → l ≤ n * ord (a i) + i * t := fun i hi h => by
    have h1 := mul_le_mul_of_nonneg_left (hs i hi h) hnQ.le
    have h2 : ((l : ℤ) : ℚ) ≤ ((n * ord (a i) + i * t : ℤ) : ℚ) := by
      rw [hl]; push_cast; rw [← hst]; linarith
    exact_mod_cast h2
  have hs₁' : l = n * ord (a i₁) + i₁ * t := by
    have h2 : ((l : ℤ) : ℚ) = ((n * ord (a i₁) + i₁ * t : ℤ) : ℚ) := by
      rw [hl]; push_cast; rw [← hst, hs₁]; ring
    exact_mod_cast h2
  -- the polynomial of the edge
  let ρ : ℕ → kˣ := fun i => r n ^ (t * (i.choose 2 : ℕ))
  let g : ℕ → k := fun i => (ρ i : k) * cf (iota v n (a i)) (l - i * t)
  have hg0 : g 0 ≠ 0 := by
    refine mul_ne_zero (ρ 0).ne_zero ?_
    rw [show l - ((0 : ℕ) : ℤ) * t = n * ord (a 0) by rw [hl]; push_cast; ring, cf_iota]
    exact cf_ord_ne ha0
  have hg1 : g i₁ ≠ 0 := by
    refine mul_ne_zero (ρ i₁).ne_zero ?_
    rw [show l - (i₁ : ℤ) * t = n * ord (a i₁) by rw [hs₁']; ring, cf_iota]
    exact cf_ord_ne hai₁
  obtain ⟨c, hc, hc'⟩ := exists_least_root hk hf m g hg0 hi₁ hi₁0 hg1 (r n) (hr n hn0)
  -- the coefficients of the equation, divided by `x^l`
  let B : ℕ → ConvLaurent v := fun i => mono v (i * t - l) ((c ^ i * ρ i : kˣ) : k) * iota v n (a i)
  have hB0 : ∀ i ≤ m, ∀ j < 0, cf (B i) j = 0 := fun i hi j hj => by
    show cf (mono v _ _ * _) j = 0
    rw [cf_mono_mul]
    by_cases h : a i = 0
    · rw [h, map_zero, show cf (0 : ConvLaurent v) _ = 0 from rfl, mul_zero]
    · rw [cf_of_lt_ord (by rw [ord_iota]; have := hs' i hi h; omega), mul_zero]
  have hBc : ∀ i, cf (B i) 0 = g i * (c : k) ^ i := fun i => by
    show cf (mono v _ _ * _) 0 = _ * cf _ _ * _
    rw [cf_mono_mul, zero_sub, neg_sub, Units.val_mul, Units.val_pow_eq_pow_val]; ring
  have hex : ∀ i, ∃ p : PowerSeries k, IsConv v p ∧
      (i ≤ m → (B i).1 = HahnSeries.ofPowerSeries ℤ k p ∧
      ∀ n : ℕ, PowerSeries.coeff n p = cf (B i) n) := fun i => by
    by_cases hi : i ≤ m
    · obtain ⟨p, h1, h2⟩ := exists_powerSeries (B i) (hB0 i hi)
      exact ⟨p, h1, fun _ => h2⟩
    · exact ⟨0, by simpa using isConv_C (v := v) 0, fun h => absurd h hi⟩
  choose P hP hPB using hex
  have hP0 : ∀ i ≤ m, PowerSeries.coeff 0 (P i) = g i * (c : k) ^ i := fun i hi => by
    rw [(hPB i hi).2 0]; exact hBc i
  have hle : ∀ {i}, i ∈ Finset.range (m + 1) → i ≤ m :=
      fun hi => Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  obtain ⟨Y, hY, hY0, hYs⟩ := exists_solution hf m P hP (r n : k) (hr n hn0)
    (by rw [hP0 0 (Nat.zero_le m), pow_zero, mul_one]; exact hg0)
    (by rw [← hc]; exact Finset.sum_congr rfl fun i hi => hP0 i (hle hi))
    (fun j hj => by
      convert hc' j hj using 2
      rename_i i hi
      rw [hP0 i (hle hi), mul_pow, ← pow_mul, mul_comm i j]; ring)
  let y : ConvLaurent v := ⟨HahnSeries.ofPowerSeries ℤ k Y, 0, Y, hY, by simp⟩
  have hy0 : cf y 0 = 1 := by
    have := HahnSeries.ofPowerSeries_apply_coeff (Γ := ℤ) Y 0
    rw [hY0] at this
    exact this
  have hsig : ∀ i : ℕ, (sigma v (r n ^ i) y).1 = HahnSeries.ofPowerSeries ℤ k
      (PowerSeries.mk fun l => (r n : k) ^ (i * l) * PowerSeries.coeff l Y) := fun i => by
    ext j
    show ((((r n) ^ i) ^ j : kˣ) : k) * (HahnSeries.ofPowerSeries ℤ k Y).coeff j = _
    rcases lt_or_ge j 0 with hj | hj
    · rw [coeff_ofPowerSeries_neg _ hj, coeff_ofPowerSeries_neg _ hj, mul_zero]
    · obtain ⟨j, rfl⟩ := Int.eq_ofNat_of_zero_le hj
      rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff,
          PowerSeries.coeff_mk,
        zpow_natCast, ← pow_mul, Units.val_pow_eq_pow_val]
  have hsum : ∑ i ∈ Finset.range (m + 1), B i * sigma v (r n ^ i) y = 0 := by
    refine Subtype.ext ?_
    rw [AddSubmonoidClass.coe_finset_sum]
    show _ = (0 : HahnSeries ℤ k)
    rw [← map_zero (HahnSeries.ofPowerSeries ℤ k), ← hYs, map_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [map_mul, ← (hPB i (hle hi)).1, ← hsig]; rfl
  refine ⟨n, inferInstance, t, c, ram n y, ?_, fun h => ?_, ?_⟩
  · exact Int.isCoprime_iff_gcd_eq_one.2 s.reduced
  · have h1 : cf y 0 = 0 := by rw [show y = 0 from h]; rfl
    exact one_ne_zero (hy0.symm.trans h1)
  · have h1 : ser (∑ i ∈ Finset.range (m + 1), a i • (ramOp n (r n) c t)^[i] (ram n y)) =
        mono v l 1 * ∑ i ∈ Finset.range (m + 1), B i * sigma v (r n ^ i) y := by
      rw [ser_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [ser_smul, iterate_ramOp]
      have hm : mono v l 1 * mono v (i * t - l) ((c ^ i * ρ i : kˣ) : k) =
          mono v (i * t) ((c ^ i * ρ i : kˣ) : k) := by rw [mono_mul_mono, one_mul, add_sub_cancel]
      show iota v n (a i) * (mono v (i * t) ((c ^ i * ρ i : kˣ) : k) * sigma v (r n ^ i) y) =
        mono v l 1 * (mono v (i * t - l) ((c ^ i * ρ i : kˣ) : k) * iota v n (a i) * sigma v
            (r n ^ i) y)
      rw [← hm]; ring
    rw [hsum, mul_zero] at h1
    exact h1

/-- **Every irreducible `q`-difference module is an `E(c z^{t/n})`**, with `t` prime to `n` and `|q|
< |c|^n ≤ 1`. -/
theorem exists_isIso_ramOp (hk : ∀ p : Polynomial k, p.natDegree ≠ 0 → ∃ x, p.eval x = 0)
    (hf : IsField k)
    {q : kˣ} (hq : v q < 1) (r : ℕ → kˣ) (hr : ∀ n, 0 < n → r n ^ n = q)
    {M : Type*} [AddCommGroup M] [Module (ConvLaurent v) M] {Φ : M → M}
        (h : IsDifferenceModule v q Φ)
    (hi : IsIrreducible v Φ) : ∃ (n : ℕ) (_ : NeZero n) (t : ℤ) (c : kˣ), IsCoprime t (n : ℤ) ∧
      v q < v (c : k) ^ n ∧ v (c : k) ≤ 1 ∧ IsIso v Φ (ramOp (v := v) n (r n) c t) := by
  have hr1 : ∀ n, 0 < n → v (r n : k) < 1 := fun n hn => by
    refine (pow_lt_one_iff_of_nonneg (v.nonneg _) hn.ne').1 ?_
    rwa [← map_pow, ← Units.val_pow_eq_pow_val, hr n hn]
  obtain ⟨e, m, a, hm, ha0, he⟩ := exists_cyclicVector hf h hi
  obtain ⟨n, hn, t, c, y, htn, hy0, hy⟩ := exists_ramified_solution hk hf r hr1 m hm
    (fun i => if i = m then 1 else a i) (by beta_reduce; rw [if_neg hm.ne]; exact ha0) (if_pos rfl)
  have hy' : (ramOp n (r n) c t)^[m] y + ∑ i ∈ Finset.range m, a i • (ramOp n (r n) c t)^[i] y =
      0 := by
    rw [← hy, Finset.sum_range_succ, if_pos rfl, one_smul, add_comm]
    refine congrArg (· + _) (Finset.sum_congr rfl fun i hi => ?_)
    rw [if_neg (Finset.mem_range.1 hi).ne]
  have hrn := hr n (Nat.pos_of_neZero n)
  obtain ⟨F, hFe, hF⟩ := exists_map hrn h hm he y hy'
  obtain ⟨G, hG⟩ := isIso_of_ne_zero h (isDifferenceModule_ramOp hrn c t) hi
      (isIrreducible_ramOp (r n) c htn hf) F hF
    fun h0 => hy0 (by rw [← hFe, h0]; rfl)
  -- the normalisation of the constant
  obtain ⟨l, hl1, hl2⟩ := exists_normalised (v := v) hrn hq c
  let S : Ramified v n →ₗ[ConvLaurent v] Ramified v n :=
    { toFun := fun f => ram n (mono v (-l) 1 * ser f)
      map_add' := fun f g => mul_add (mono v (-l) 1) (ser f) (ser g)
      map_smul' := fun s f => by
        show mono v (-l) 1 * (iota v n s * ser f) = iota v n s * (mono v (-l) 1 * ser f)
        ring }
  have hS : ∀ f, S (ramOp n (r n) c t f) = ramOp n (r n) (c * r n ^ l) t (S f) := fun f => by
    have := ramOp_shift (r n) (c * r n ^ l) t (-l) f
    rwa [zpow_neg, mul_inv_cancel_right] at this
  refine ⟨n, hn, t, c * r n ^ l, htn, hl1, hl2, ?_⟩
  refine isIso_of_ne_zero h (isDifferenceModule_ramOp hrn _ t) hi
      (isIrreducible_ramOp (r n) _ htn hf)
    (S ∘ₗ G.toLinearMap) (fun x => ?_) fun h0 => ?_
  · show S (G (Φ x)) = _
    rw [hG, hS]; rfl
  · obtain ⟨x, hx⟩ := G.surjective (ram n 1)
    have h1 := LinearMap.congr_fun h0 x
    have h2 : mono v (-l) 1 * ser (G x) = 0 := h1
    rw [hx, show ser (ram n (1 : ConvLaurent v)) = 1 from rfl, mul_one] at h2
    exact mono_ne_zero (-l) one_ne_zero h2

end MathlibExt.QDifferenceModule
