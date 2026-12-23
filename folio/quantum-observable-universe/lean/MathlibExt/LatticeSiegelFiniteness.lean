import MathlibExt.LatticeSiegelReduction
import Mathlib.Data.Pi.Interval

/-!
# The finiteness property of Siegel sets

Notation as in `MathlibExt.LatticeSiegelReduction`: `B` is a positive definite symmetric form
on a vector space `V` over an ordered field `K`, and frames are linearly independent families
`Fin n → V`.

* `abs_coord_le`: let `b` and `b'` be frames in the Siegel set with constants `t ≥ 1`, `u ≥ 0`,
  and let `m ≠ 0` be a scalar for which `m b` lies in the lattice spanned by `b'`. Then every
  coordinate of `b'` in the frame `b` is at most `|m| (1 + n u)ⁿ (1 + n u²) t²ⁿ` in absolute
  value. No Archimedean hypothesis is needed.
* `finite_isSiegel_comp`: over an Archimedean field, only finitely many integral
  endomorphisms `g` that divide a given `m ≠ 0` move the Siegel set to meet itself.
* `finite_equiv_isSiegel`: the case `m = 1`, for `g` in `GL_n(ℤ)`.

The proof compares the two orthogonalised frames `e` and `e'`. If `B(e'_k, e_j) ≠ 0`, then some
`m b_p` with `p ≤ j` involves a `b'_l` with `l ≥ k`, so it is at least as long as `e'_k` up to a
constant. Hence `d'_k` is at most a constant times `d_j`, and by Cauchy–Schwarz
`B(e'_k, e_j)` is at most a constant times `d_j`. The coordinates follow by solving a
triangular system.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §4 and §15.
-/

namespace LatticeReduction

open Finset
open LinearMap (BilinForm)

variable {K V : Type*} [Field K] [LinearOrder K] [AddCommGroup V] [Module K V]
  {B : BilinForm K V} (hB : PosDef B) {n : ℕ}
include hB

/-! ## Pairings with the orthogonalised frame -/

theorem apply_orth_of_lt (b : Fin n → V) {i j : Fin n} (h : i < j) :
    B (orth B b j) (b i) = 0 := by
  rw [eq_orth_add B b i, map_add, orth_orthogonal hB b h.ne', zero_add, map_sum]
  refine Finset.sum_eq_zero fun k _ => ?_
  split_ifs with hk
  · rw [map_smul, orth_orthogonal hB b (hk.trans h).ne', smul_zero]
  · exact map_zero _

theorem apply_orth_self (b : Fin n → V) (j : Fin n) : B (orth B b j) (b j) = sqLen B b j := by
  conv_lhs => rw [eq_orth_add B b j]
  rw [map_add, map_sum, Finset.sum_eq_zero, add_zero, sqLen]
  intro k _
  split_ifs with hk
  · rw [map_smul, orth_orthogonal hB b hk.ne', smul_zero]
  · exact map_zero _

theorem apply_orth {b : Fin n → V} (hb : LinearIndependent K b) (i j : Fin n) :
    B (orth B b j) (b i) = coeff B b i j * sqLen B b j :=
  (div_mul_cancel₀ _ (sqLen_pos hB hb j).ne').symm

variable [IsStrictOrderedRing K]

/-- The Cauchy–Schwarz inequality. -/
theorem PosDef.sq_le (x y : V) : B x y ^ 2 ≤ B x x * B y y := by
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  · have h := hB.sq_smul_add hx 0 y
    have h0 := hB.pos x hx
    rw [zero_smul, zero_add, zero_add] at h
    have e : (B x y / B x x) ^ 2 * B x x * B x x = B x y ^ 2 := by
      rw [div_pow, mul_assoc, ← sq, div_mul_cancel₀ _ (pow_ne_zero 2 h0.ne')]
    rw [h, mul_add, mul_comm (B x x) (_ * _), e]
    exact le_add_of_nonneg_left (mul_nonneg h0.le (hB.nonneg _))

/-! ## Estimates in a Siegel set -/

variable {t u : K} (ht : 1 ≤ t) (hu : 0 ≤ u)

include ht in
theorem IsSiegel.sqLen_le_of_le {b : Fin n → V} (h : IsSiegel B t u b) {i j : Fin n}
    (hij : i ≤ j) : sqLen B b i ≤ t ^ n * sqLen B b j := by
  have key : ∀ (r : ℕ) (i j : Fin n), (j : ℕ) = i + r → sqLen B b i ≤ t ^ r * sqLen B b j := by
    intro r
    induction r with
    | zero =>
      intro i j h
      rw [Fin.ext (a := j) (b := i) (by simpa using h), pow_zero, one_mul]
    | succ r ih =>
      intro i j hr
      have hlt : (i : ℕ) + r < n := by have := j.2; omega
      refine (ih i ⟨i + r, hlt⟩ rfl).trans ?_
      rw [pow_succ, mul_assoc]
      exact mul_le_mul_of_nonneg_left (h.sqLen_le _ _ (by simp only; omega))
        (pow_nonneg (zero_le_one.trans ht) _)
  have h1 : (i : ℕ) ≤ j := hij
  refine (key (j - i) i j (by omega)).trans (mul_le_mul_of_nonneg_right ?_ (hB.nonneg _))
  exact pow_le_pow_right₀ ht (by have := j.2; omega)

include ht in
/-- The vectors `b_p`, `p ≤ j`, are not much longer than `e_j`. -/
theorem IsSiegel.apply_self_le {b : Fin n → V} (hb : LinearIndependent K b)
    (h : IsSiegel B t u b) {p j : Fin n} (hpj : p ≤ j) :
    B (b p) (b p) ≤ (1 + n * u ^ 2) * t ^ n * sqLen B b j := by
  have e : B (b p) (b p) =
      sqLen B b p + ∑ q, if q < p then coeff B b p q ^ 2 * sqLen B b q else 0 := by
    nth_rw 2 [eq_orth_add B b p]
    rw [map_add, map_sum, hB.symm, apply_orth_self hB]
    congr 1
    refine Finset.sum_congr rfl fun q _ => ?_
    split_ifs
    · rw [map_smul, hB.symm, apply_orth hB hb, smul_eq_mul]; ring
    · exact map_zero _
  have hd := hB.nonneg (orth B b j)
  have ht' : 0 ≤ t ^ n := pow_nonneg (zero_le_one.trans ht) _
  have h1 : ∀ q ∈ (univ : Finset (Fin n)),
      (if q < p then coeff B b p q ^ 2 * sqLen B b q else 0) ≤ u ^ 2 * (t ^ n * sqLen B b j) := by
    intro q _
    split_ifs with hq
    · refine mul_le_mul ?_ (h.sqLen_le_of_le hB ht (hq.le.trans hpj)) (hB.nonneg _) (sq_nonneg _)
      rw [← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (h.coeff_le p q hq) 2
    · exact mul_nonneg (sq_nonneg _) (mul_nonneg ht' hd)
  have h2 := Finset.sum_le_card_nsmul _ _ _ h1
  rw [card_univ, Fintype.card_fin, nsmul_eq_mul] at h2
  rw [e]
  linarith [h.sqLen_le_of_le hB ht hpj]

include ht in
/-- A lattice vector that is not orthogonal to `e_k` is not much shorter than `e_k`. -/
theorem IsSiegel.sqLen_le_apply_self {b : Fin n → V} (hb : LinearIndependent K b)
    (h : IsSiegel B t u b) (z : Fin n → ℤ) {k : Fin n}
    (hk : B (orth B b k) (∑ l, z l • b l) ≠ 0) :
    sqLen B b k ≤ t ^ n * B (∑ l, z l • b l) (∑ l, z l • b l) := by
  set x := ∑ l, z l • b l with hx
  obtain ⟨l, hkl, hl⟩ : ∃ l, k ≤ l ∧ z l ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    refine hk ?_
    rw [hx, map_sum]
    refine Finset.sum_eq_zero fun l _ => ?_
    rcases le_or_gt k l with h' | h'
    · rw [hcon l h', zero_smul, map_zero]
    · rw [map_zsmul, apply_orth_of_lt hB b h', smul_zero]
  -- the last nonzero coordinate
  obtain ⟨m, hm, hmax'⟩ := (univ.filter fun l => z l ≠ 0).exists_max_image id
    ⟨l, by simpa using hl⟩
  have hmax (l) (hl : z l ≠ 0) : l ≤ m := hmax' l (by simpa using hl)
  have hm0 : z m ≠ 0 := (Finset.mem_filter.mp hm).2
  have hkm : k ≤ m := hkl.trans (hmax l hl)
  have e : B (orth B b m) x = (z m : K) * sqLen B b m := by
    rw [hx, map_sum, Finset.sum_eq_single m]
    · rw [map_zsmul, apply_orth_self hB, zsmul_eq_mul]
    · intro l _ hl
      by_cases h0 : z l = 0
      · rw [h0, zero_smul, map_zero]
      · rw [map_zsmul, apply_orth_of_lt hB b
          (lt_of_le_of_ne (hmax l h0) hl), smul_zero]
    · exact fun h => absurd (mem_univ _) h
  have hd := sqLen_pos hB hb m
  have h1 := hB.sq_le (orth B b m) x
  rw [e] at h1
  have h2 : (1 : K) ≤ (z m : K) ^ 2 := by
    have h0 : 0 < z m ^ 2 := by positivity
    have : (1 : ℤ) ≤ z m ^ 2 := h0
    exact_mod_cast this
  have h3 : sqLen B b m ≤ B x x := by
    refine le_of_mul_le_mul_left (a := sqLen B b m) ?_ hd
    calc sqLen B b m * sqLen B b m ≤ (z m : K) ^ 2 * (sqLen B b m * sqLen B b m) :=
          le_mul_of_one_le_left (mul_nonneg hd.le hd.le) h2
      _ = ((z m : K) * sqLen B b m) ^ 2 := by ring
      _ ≤ _ := h1
  exact (h.sqLen_le_of_le hB ht hkm).trans
    (mul_le_mul_of_nonneg_left h3 (pow_nonneg (zero_le_one.trans ht) _))

/-! ## Two frames in the same Siegel set -/

omit [LinearOrder K] hB [IsStrictOrderedRing K] in
/-- If a multiple of the frame `b` lies in the span of `b'`, then `b'` is a frame. -/
theorem linearIndependent_of_smul {b b' : Fin n → V} (hb : LinearIndependent K b) {m : K}
    (hm : m ≠ 0) (h : ∀ p, m • b p ∈ Submodule.span K (Set.range b')) :
    LinearIndependent K b' := by
  have h1 : Submodule.span K (Set.range b) ≤ Submodule.span K (Set.range b') := by
    rw [Submodule.span_le]
    rintro _ ⟨p, rfl⟩
    have := Submodule.smul_mem _ m⁻¹ (h p)
    rwa [smul_smul, inv_mul_cancel₀ hm, one_smul] at this
  rw [linearIndependent_iff_card_eq_finrank_span] at hb ⊢
  haveI := Module.Finite.span_of_finite K (Set.finite_range b')
  exact le_antisymm (hb.le.trans (Submodule.finrank_mono h1)) (finrank_range_le_card _)

section Two

variable {b b' : Fin n → V} (hb : LinearIndependent K b) (hb' : LinearIndependent K b')
  (h : IsSiegel B t u b) (h' : IsSiegel B t u b') {m : K} (hm : m ≠ 0) {z : Fin n → Fin n → ℤ}
  (hz : ∀ p, m • b p = ∑ l, z p l • b' l)
include ht hu hb hb' h h' hm hz

omit hu in
theorem abs_apply_orth_orth_le (k j : Fin n) :
    |B (orth B b' k) (orth B b j)| ≤ |m| * ((1 + n * u ^ 2) * t ^ (2 * n)) * sqLen B b j := by
  set c : K := (1 + n * u ^ 2) * t ^ (2 * n) with hc
  have hd := sqLen_pos hB hb j
  have hc1 : 1 ≤ c := by
    have h1 : (0 : K) ≤ n * u ^ 2 := by positivity
    exact one_le_mul_of_one_le_of_one_le (by linarith) (one_le_pow₀ ht)
  by_cases h0 : B (orth B b' k) (orth B b j) = 0
  · rw [h0, abs_zero]; positivity
  obtain ⟨p, hp, hpk⟩ : ∃ p ≤ j, B (orth B b' k) (b p) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    refine h0 (LinearMap.mem_ker.mp ((Submodule.span_le.mpr ?_) (orth_mem_span b j)))
    rintro _ ⟨p, hp, rfl⟩
    exact LinearMap.mem_ker.mpr (hcon p hp)
  have h1 := h'.sqLen_le_apply_self hB ht hb' (z p) (k := k) (by
    rw [← hz, map_smul]; exact smul_ne_zero hm hpk)
  rw [← hz] at h1
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul] at h1
  have h2 := h.apply_self_le hB ht hb hp
  have ht0 : 0 ≤ t ^ n := pow_nonneg (zero_le_one.trans ht) _
  have h3 : sqLen B b' k ≤ m ^ 2 * c * sqLen B b j := by
    calc _ ≤ t ^ n * (m ^ 2 * B (b p) (b p)) := by rw [pow_two m, mul_assoc m]; exact h1
      _ ≤ t ^ n * (m ^ 2 * ((1 + n * u ^ 2) * t ^ n * sqLen B b j)) := by gcongr
      _ = _ := by rw [hc]; ring
  refine abs_le_of_sq_le_sq ?_ (by positivity)
  calc _ ≤ sqLen B b' k * sqLen B b j := hB.sq_le _ _
    _ ≤ m ^ 2 * c * sqLen B b j * sqLen B b j := by gcongr
    _ ≤ m ^ 2 * c * sqLen B b j * sqLen B b j * c := le_mul_of_one_le_right (by positivity) hc1
    _ = _ := by rw [← sq_abs m]; ring

theorem abs_apply_orth_le (i j : Fin n) :
    |B (orth B b j) (b' i)| ≤
      (1 + n * u) * (|m| * ((1 + n * u ^ 2) * t ^ (2 * n))) * sqLen B b j := by
  set Y : K := |m| * ((1 + n * u ^ 2) * t ^ (2 * n)) * sqLen B b j with hY
  have key (k : Fin n) : |B (orth B b j) (orth B b' k)| ≤ Y := by
    rw [hB.symm]; exact abs_apply_orth_orth_le hB ht hb hb' h h' hm hz k j
  have hY0 : 0 ≤ Y := (abs_nonneg _).trans (key i)
  rw [eq_orth_add B b' i, map_add, map_sum]
  have h1 : ∀ k ∈ (univ : Finset (Fin n)), |B (orth B b j)
      (if k < i then coeff B b' i k • orth B b' k else 0)| ≤ u * Y := by
    intro k _
    split_ifs with hk
    · rw [map_smul, smul_eq_mul, abs_mul]
      exact mul_le_mul (h'.coeff_le i k hk) (key k) (abs_nonneg _) hu
    · rw [map_zero, abs_zero]; exact mul_nonneg hu hY0
  have h2 := (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_card_nsmul _ _ _ h1)
  rw [card_univ, Fintype.card_fin, nsmul_eq_mul] at h2
  calc _ ≤ Y + n * (u * Y) := (abs_add_le _ _).trans (add_le_add (key i) h2)
    _ = _ := by rw [hY]; ring

omit hb' in
/-- **Coordinate bound.** If `b` and `b'` are frames in the Siegel set with constants `t`, `u`
and `m b` lies in the lattice of `b'`, the coordinates of `b'` in `b` are bounded. -/
theorem abs_coord_le {g : Fin n → Fin n → K} (hg : ∀ i, b' i = ∑ l, g i l • b l) (i j : Fin n) :
    |g i j| ≤ |m| * ((1 + n * u) ^ (n + 1) * (1 + n * u ^ 2) * t ^ (2 * n)) := by
  have hb' : LinearIndependent K b' := linearIndependent_of_smul hb hm fun p => by
    rw [hz]
    refine sum_mem fun l _ => ?_
    rw [← Int.cast_smul_eq_zsmul K]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l, rfl⟩)
  set Y : K := (1 + n * u) * (|m| * ((1 + n * u ^ 2) * t ^ (2 * n))) with hY
  have hnu : (0 : K) ≤ n * u := by positivity
  have hs : (1 : K) ≤ 1 + n * u := by linarith
  have hY0 : 0 ≤ Y := by positivity
  have key : ∀ (r : ℕ) (j : Fin n), n ≤ j + r + 1 → |g i j| ≤ (1 + n * u) ^ r * Y := by
    intro r
    induction r using Nat.strong_induction_on with
    | _ r ih =>
      intro j hj
      have hd := sqLen_pos hB hb j
      have e : B (orth B b j) (b' i) =
          (g i j + ∑ l, if j < l then g i l * coeff B b l j else 0) * sqLen B b j := by
        rw [hg i, map_sum, add_mul, Finset.sum_mul, ← Finset.add_sum_erase _ _ (mem_univ j),
          map_smul, apply_orth_self hB, smul_eq_mul]
        congr 1
        rw [← Finset.add_sum_erase _ _ (mem_univ j), if_neg (lt_irrefl j), zero_mul, zero_add]
        refine Finset.sum_congr rfl fun l hl => ?_
        rw [map_smul, smul_eq_mul]
        split_ifs with hjl
        · rw [apply_orth hB hb]; ring
        · rw [apply_orth_of_lt hB b
            (lt_of_le_of_ne (not_lt.mp hjl) (Finset.ne_of_mem_erase hl)), mul_zero, zero_mul]
      have h1 := abs_apply_orth_le hB ht hu hb hb' h h' hm hz i j
      rw [e, abs_mul, abs_of_pos hd, ← hY] at h1
      have h2 := le_of_mul_le_mul_right h1 hd
      cases r with
      | zero =>
        rw [Finset.sum_eq_zero, add_zero] at h2
        · simpa using h2
        · intro l _
          rw [if_neg]; rw [Fin.lt_def]; have := l.2; omega
      | succ r =>
        have h3 : ∀ l ∈ (univ : Finset (Fin n)),
            |if j < l then g i l * coeff B b l j else 0| ≤ (1 + n * u) ^ r * Y * u := by
          intro l _
          split_ifs with hjl
          · rw [abs_mul]
            refine mul_le_mul (ih r (Nat.lt_succ_self r) l ?_) (h.coeff_le l j hjl)
              (abs_nonneg _) (by positivity)
            have : (j : ℕ) < l := hjl
            omega
          · rw [abs_zero]; positivity
        have h4 := (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_card_nsmul _ _ _ h3)
        rw [card_univ, Fintype.card_fin, nsmul_eq_mul] at h4
        have h5 := abs_sub (g i j + ∑ l, if j < l then g i l * coeff B b l j else 0)
          (∑ l, if j < l then g i l * coeff B b l j else 0)
        rw [add_sub_cancel_right] at h5
        have h6 : Y ≤ (1 + n * u) ^ r * Y := le_mul_of_one_le_left hY0 (one_le_pow₀ hs)
        calc _ ≤ (1 + n * u) ^ r * Y + n * ((1 + n * u) ^ r * Y * u) := by linarith
          _ = _ := by ring
  calc _ ≤ (1 + n * u) ^ n * Y := key n j (by omega)
    _ = _ := by rw [hY]; ring

end Two

/-! ## Finiteness -/

omit hB in
/-- A Siegel set grows with its constants. -/
theorem IsSiegel.mono (hB : PosDef B) {t' u' : K} {b : Fin n → V} (h : IsSiegel B t u b)
    (htt : t ≤ t') (huu : u ≤ u') : IsSiegel B t' u' b where
  coeff_le i j hj := (h.coeff_le i j hj).trans huu
  sqLen_le i j hj := (h.sqLen_le i j hj).trans (mul_le_mul_of_nonneg_right htt (hB.nonneg _))

variable [Archimedean K]

/-- **Finiteness property of Siegel sets.** For an integer `m ≠ 0`, only finitely many integral
endomorphisms `g` of `ℤⁿ` with `g h = m` for some `h` move a frame of the Siegel set with
constants `t`, `u` to another one. -/
theorem finite_isSiegel_comp (t u : K) {m : ℤ} (hm : m ≠ 0) :
    {g : Module.End ℤ (Fin n → ℤ) | (∃ h : Module.End ℤ (Fin n → ℤ), g * h = m • 1) ∧
      ∃ b : Fin n → V, LinearIndependent K b ∧ IsSiegel B t u b ∧
        IsSiegel B t u fun i => ∑ j, g (Pi.single i 1) j • b j}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_gt (|(m : K)| *
    ((1 + n * max u 0) ^ (n + 1) * (1 + n * max u 0 ^ 2) * max t 1 ^ (2 * n)))
  have inj : Function.Injective
      fun (g : Module.End ℤ (Fin n → ℤ)) (i : Fin n) => g (Pi.single i 1) := by
    intro g g' h
    exact (Pi.basisFun ℤ (Fin n)).ext fun i => by simpa using congrFun h i
  refine ((Set.finite_Icc (fun _ _ => -(N : ℤ) : Fin n → Fin n → ℤ) fun _ _ => N).preimage
    inj.injOn).subset ?_
  rintro g ⟨⟨h, hgh⟩, b, hb, h1, h2⟩
  have key (i j : Fin n) : |g (Pi.single i 1) j| ≤ N := by
    have hz (p : Fin n) : (m : K) • b p =
        ∑ l, h (Pi.single p 1) l • ∑ j, g (Pi.single l 1) j • b j := by
      have e1 : ∀ x : Fin n → ℤ, Fintype.linearCombination ℤ b (g x) =
          ∑ l, x l • ∑ j, g (Pi.single l 1) j • b j := by
        intro x
        conv_lhs => rw [← (Pi.basisFun ℤ (Fin n)).sum_repr x]
        rw [map_sum, map_sum]
        refine Finset.sum_congr rfl fun l _ => ?_
        rw [map_smul, map_smul, Pi.basisFun_repr, Pi.basisFun_apply,
          Fintype.linearCombination_apply]
      rw [← e1, ← Module.End.mul_apply, hgh]
      simp [Fintype.linearCombination_apply, Pi.single_apply, Int.cast_smul_eq_zsmul]
    have := abs_coord_le hB (le_max_right t 1) (le_max_right u 0) hb
      (h1.mono hB (le_max_left _ _) (le_max_left _ _))
      (h2.mono hB (le_max_left _ _) (le_max_left _ _)) (Int.cast_ne_zero.mpr hm) hz
      (g := fun i l => (g (Pi.single i 1) l : K))
      (fun i => Finset.sum_congr rfl fun l _ => (Int.cast_smul_eq_zsmul K _ _).symm) i j
    exact_mod_cast this.trans hN.le
  exact ⟨fun i j => (abs_le.mp (key i j)).1, fun i j => (abs_le.mp (key i j)).2⟩

/-- **Finiteness property, in coordinates.** Only finitely many integer families `c` move a frame
`b` of the Siegel set with constants `t`, `u` to a frame `∑_j c_{ij} b_j` of the same Siegel
set, with `b` in the lattice of the new frame. -/
theorem finite_coeff_isSiegel (t u : K) :
    {c : Fin n → Fin n → ℤ | ∃ b : Fin n → V, LinearIndependent K b ∧ IsSiegel B t u b ∧
      IsSiegel B t u (fun i => ∑ j, c i j • b j) ∧
      ∃ z : Fin n → Fin n → ℤ, ∀ p, b p = ∑ l, z p l • ∑ j, c l j • b j}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_gt
    ((1 + n * max u 0) ^ (n + 1) * (1 + n * max u 0 ^ 2) * max t 1 ^ (2 * n))
  refine (Set.finite_Icc (fun _ _ => -(N : ℤ) : Fin n → Fin n → ℤ) fun _ _ => N).subset ?_
  rintro c ⟨b, hb, h1, h2, z, hz⟩
  have key (i j : Fin n) : |c i j| ≤ N := by
    have := abs_coord_le hB (le_max_right t 1) (le_max_right u 0) hb
      (h1.mono hB (le_max_left _ _) (le_max_left _ _))
      (h2.mono hB (le_max_left _ _) (le_max_left _ _)) one_ne_zero
      (z := z) (fun p => by rw [one_smul]; exact hz p)
      (g := fun i l => (c i l : K))
      (fun i => Finset.sum_congr rfl fun l _ => (Int.cast_smul_eq_zsmul K _ _).symm) i j
    rw [abs_one, one_mul] at this
    exact_mod_cast this.trans hN.le
  exact ⟨fun i j => (abs_le.mp (key i j)).1, fun i j => (abs_le.mp (key i j)).2⟩

/-- Only finitely many `g` in `GL_n(ℤ)` move the Siegel set with constants `t`, `u` to meet
itself. -/
theorem finite_equiv_isSiegel (t u : K) :
    {g : (Fin n → ℤ) ≃ₗ[ℤ] (Fin n → ℤ) | ∃ b : Fin n → V, LinearIndependent K b ∧
      IsSiegel B t u b ∧ IsSiegel B t u fun i => ∑ j, g (Pi.single i 1) j • b j}.Finite := by
  refine ((finite_isSiegel_comp hB t u one_ne_zero).preimage
    LinearEquiv.toLinearMap_injective.injOn).subset ?_
  rintro g ⟨b, hb⟩
  refine ⟨⟨g.symm.toLinearMap, ?_⟩, b, hb⟩
  rw [one_smul]
  exact LinearMap.ext fun x => g.apply_symm_apply x

end LatticeReduction
