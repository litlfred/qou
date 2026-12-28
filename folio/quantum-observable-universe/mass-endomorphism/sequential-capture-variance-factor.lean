import MassEndomorphism.MarkovTraceHeckeFunctional

/-!
# Sequential capture: the product-rule defect carries the generator variance

The light-nuclei bond traces obey a product rule: with several γγ bonds, the trace ratio is
the product of the single-bond ratios, except when two bonds go into the same nucleon. There
the defect `X = atom · free^(|S|-1) - ∏ single` starts at `h⁶` with coefficient
`m (1 - z²)` (light-nuclei audit §10-11, exact on 736 cells at `A = 4`).

This file proves the two facts behind that coefficient, over any commutative ring.

* `towerTr_sq_sub_sq` — **the variance of one generator**: in the Markov trace,
  `tr(σ_i σ_i) - tr(σ_i)² = 1 + h z - z²`. At `h = 0` this is `1 - z²`.
* `towerTr_mul_of_variance_zero` — **when that variance vanishes the trace is a character**:
  if `z² = h z + 1` (that is `z = q` or `z = -q⁻¹`), then `tr(X Y) = tr X · tr Y` for all
  `X, Y` in the tower. So every product-rule defect is zero there.
* `productDefect_eq_zero_of_variance_zero` — the defect of any bond set, written as
  `tr(Y g₁ ⋯ gₖ) tr(Y)^(k-1) - ∏ tr(Y gᵢ)`, vanishes when the variance vanishes.

Together: the defect, as a polynomial in `(h, z)`, vanishes on the curve `z² - h z - 1 = 0`,
which is monic in `z`; that is the divisibility by `1 + h z - z²` checked exactly in
`computations/probes/light_nuclei_a2_a3/sequential_capture_variance_probe.py`. The polynomial
divisibility itself is that probe's statement, not a Lean statement here.

Generic over `[CommRing R]` (§7c). Everything here is proved; nothing is assumed.
-/

namespace QOU.SequentialCapture

open QOU.BraidKnot QOU.BraidKnot.HeckeFunctional QOU.MathlibExt.HeckeTowerWitness

variable {R : Type*} [CommRing R] (z h : R)

/-- The trace of one generator is `z`. -/
theorem towerTr_twGen (i : ℕ) : towerTr z h (twGen h i) = z := by
  have : twGen h i = twWord (R := R) h [] * twGen h i := by simp [twWord]
  rw [this, towerTr_markov z h i (X := twWord h []) ?_]
  · have h1 : twWord (R := R) h [] = 1 := by simp [twWord]
    rw [h1, towerTr_one, mul_one]
  · have h1 : twWord (R := R) h [] = 1 := by simp [twWord]
    rw [h1]; exact (twH h i).one_mem

/-- **The variance of one generator** in the Markov trace: `tr(σ²) - tr(σ)² = 1 + h z - z²`. -/
theorem towerTr_sq_sub_sq (i : ℕ) :
    towerTr z h (twGen h i * twGen h i) - towerTr z h (twGen h i) ^ 2 = 1 + h * z - z ^ 2 := by
  rw [twGen_quad, map_add, map_smul, towerTr_one, towerTr_twGen, smul_eq_mul]
  ring

/-- The constant Markov trace `w ↦ z ^ |w|` is a Markov trace when `z² = h z + 1`. -/
theorem pow_length_isMarkovTrace (hz : z ^ 2 = h * z + 1) :
    IsMarkovTrace (fun _ (w : List ℤ) => z ^ w.length) (fun β j => β.map (· + Int.ofNat j))
      z h where
  strip n w _ := by simp [pow_succ, mul_comm]
  cyclic n u v _ _ := by simp [Nat.add_comm]
  embed_disjoint _ _ := rfl
  normalised _ := by simp
  stable _ _ _ := rfl
  hecke n u v i _ := by
    simp only [List.length_append, List.length_cons, List.length_nil]
    have e1 : u.length + (0 + 1 + 1) + v.length = (u.length + v.length) + 2 := by omega
    have e2 : u.length + (0 + 1) + v.length = (u.length + v.length) + 1 := by omega
    rw [e1, e2, pow_add, pow_add, hz]; ring
  braid n u v i _ := by simp
  far_comm n u v i j _ _ := by simp

/-- When `z² = h z + 1`, the trace of every word is `z ^ length`. -/
theorem G_eq_pow (hz : z ^ 2 = h * z + 1) (l : List ℕ) : G z h l = z ^ l.length := by
  have hs : Supp (l.sum + 1) (zw l) := supp_zw fun _ ha => lt_sum_succ ha
  have := markovTrace_unique (trWord_isMarkovTrace z h) (pow_length_isMarkovTrace z h hz)
    (l.sum + 1) (zw l) hs
  simpa [G, zw] using this

/-- **When the generator variance vanishes, the Markov trace is a character.** -/
theorem towerTr_mul_of_variance_zero (hz : z ^ 2 = h * z + 1) (X Y : HeckeTower R h) :
    towerTr z h (X * Y) = towerTr z h X * towerTr z h Y := by
  have hX := mem_allWords h X
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, rfl⟩ := hx
    have hY := mem_allWords h Y
    induction hY using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨l', rfl⟩ := hy
      rw [← twWord_append, towerTr_twWord, towerTr_twWord, towerTr_twWord,
        G_eq_pow z h hz, G_eq_pow z h hz, G_eq_pow z h hz, List.length_append, pow_add]
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add, map_add, map_add, ha, hb, mul_add]
    | smul r a _ ha =>
      rw [mul_smul_comm, map_smul, map_smul, ha, smul_eq_mul, smul_eq_mul]; ring
  | zero => simp
  | add a b _ _ ha hb => rw [add_mul, map_add, map_add, ha, hb, add_mul]
  | smul r a _ ha => rw [smul_mul_assoc, map_smul, map_smul, ha, smul_eq_mul, smul_eq_mul]; ring

/-- The trace of `Y` followed by the bond insertions `g₁ ⋯ gₖ`. -/
noncomputable def capture (Y : HeckeTower R h) (gs : List (HeckeTower R h)) : R :=
  towerTr z h (Y * gs.prod)

/-- **The product-rule defect vanishes with the variance.** For any free word `Y` and bond
    insertions `g₁, …, gₖ`, `tr(Y g₁⋯gₖ) · tr(Y)^(k-1) = ∏ tr(Y gᵢ)` when `z² = h z + 1`. -/
theorem productDefect_eq_zero_of_variance_zero (hz : z ^ 2 = h * z + 1)
    (Y : HeckeTower R h) (g : HeckeTower R h) (gs : List (HeckeTower R h)) :
    capture z h Y (g :: gs) * towerTr z h Y ^ gs.length
      = ((g :: gs).map (fun x => towerTr z h (Y * x))).prod := by
  have mul := towerTr_mul_of_variance_zero z h hz
  induction gs generalizing g with
  | nil => simp [capture]
  | cons g' gs ih =>
    have e := ih g'
    simp only [capture, List.prod_cons, List.map_cons, List.length_cons, mul] at e ⊢
    rw [pow_succ, ← e]
    ring

/-- **The pair cumulant does not see an untouched block below the bonds.** If the free word is
    `X · Y₀↑ᵐ` with `X ∈ H_m`, and each bond insertion changes only the shifted block
    (`X · Y_U↑ᵐ`), then the multiplicative pair cumulant
    `tr(X Y_ab↑) tr(X Y₀↑) / (tr(X Y_a↑) tr(X Y_b↑))` equals the same cumulant computed on the
    block alone, `tr(Y_ab) tr(Y₀) / (tr(Y_a) tr(Y_b))`. Stated division-free. -/
theorem pairCumulant_local (m : ℕ) {X : HeckeTower R h} (hX : X ∈ twH h m)
    (Y0 Ya Yb Yab : HeckeTower R h) :
    towerTr z h (X * shift h m Yab) * towerTr z h (X * shift h m Y0)
        * (towerTr z h Ya * towerTr z h Yb)
      = towerTr z h (X * shift h m Ya) * towerTr z h (X * shift h m Yb)
        * (towerTr z h Yab * towerTr z h Y0) := by
  simp only [towerTr_disjoint z h m hX]
  ring

/-- The mirror case: the untouched block sits above the bonds. With every `Y_U ∈ H_m` and the
    untouched block `X↑ᵐ`, the pair cumulant again equals the cumulant of the bond block alone.
    This is the case of a nucleon appended after the bonded ones. -/
theorem pairCumulant_local_above (m : ℕ) {Y0 Ya Yb Yab : HeckeTower R h}
    (h0 : Y0 ∈ twH h m) (ha : Ya ∈ twH h m) (hb : Yb ∈ twH h m) (hab : Yab ∈ twH h m)
    (X : HeckeTower R h) :
    towerTr z h (Yab * shift h m X) * towerTr z h (Y0 * shift h m X)
        * (towerTr z h Ya * towerTr z h Yb)
      = towerTr z h (Ya * shift h m X) * towerTr z h (Yb * shift h m X)
        * (towerTr z h Yab * towerTr z h Y0) := by
  rw [towerTr_disjoint z h m h0, towerTr_disjoint z h m ha, towerTr_disjoint z h m hb,
    towerTr_disjoint z h m hab]
  ring


/-! ### A transported bond commutes with an untouched nucleon it crosses

A bond `(i, j)` with `j > i + 1` is written `c · V↑ · c⁻¹`, where `c = σ_a ⋯ σ_b` carries the
bond across the nucleons in between. Shifted down so that `c = Q_{n+1} = σ_0 ⋯ σ_n`, an untouched
block between the two ends is `M↑¹` with `M ∈ H_n`. The two lemmas below show that the
transported bond commutes with that block. This is the algebraic half of locality with an
intermediate nucleon. It does not by itself factor the trace: that step still needs a Markov
move that slides the block out, and it is not proved here. -/

/-- `Q_{n+1}` shifts every element of `H_n` up by one: `Q_{n+1} M = M↑¹ Q_{n+1}`. -/
theorem rangeWord_mul_twH (n : ℕ) {M : HeckeTower R h} (hM : M ∈ twH h n) :
    rangeWord h (n + 1) * M = shift h 1 M * rangeWord h (n + 1) := by
  have hW := twH_le_wordSpan h n hM
  clear hM
  induction hW using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, hl, rfl⟩ := hx
    rw [shift_twWord, rangeWord_mul_twWord h (n + 1) l (fun b hb => by
      have := hl b hb; omega)]
  | zero => simp
  | add x y _ _ hx hy => rw [mul_add, hx, hy, map_add, add_mul]
  | smul r x _ hx => rw [mul_smul_comm, hx, map_smul, smul_mul_assoc]

/-- **The transported bond commutes with an untouched block it crosses.** With `Q = Q_{n+1}`,
    `Qi` its inverse, `M ∈ H_n` and any `V`, the bond `Q · V↑ⁿ⁺¹ · Qi` commutes with `M↑¹`. -/
theorem transportedBond_comm (n : ℕ) {M : HeckeTower R h} (hM : M ∈ twH h n)
    (V Qi : HeckeTower R h) (h1 : rangeWord h (n + 1) * Qi = 1)
    (h2 : Qi * rangeWord h (n + 1) = 1) :
    shift h 1 M * (rangeWord h (n + 1) * shift h (n + 1) V * Qi)
      = (rangeWord h (n + 1) * shift h (n + 1) V * Qi) * shift h 1 M := by
  set Q := rangeWord (R := R) h (n + 1)
  have hQM : Q * M = shift h 1 M * Q := rangeWord_mul_twH h n hM
  -- `M↑¹ Q = Q M` and `M Qi = Qi M↑¹`.
  have hA : shift h 1 M * Q = Q * M := hQM.symm
  have hB : M * Qi = Qi * shift h 1 M := by
    calc M * Qi = Qi * Q * M * Qi := by rw [h2, one_mul]
      _ = Qi * (Q * M) * Qi := by simp only [mul_assoc]
      _ = Qi * (shift h 1 M * Q) * Qi := by rw [hQM]
      _ = Qi * shift h 1 M * (Q * Qi) := by simp only [mul_assoc]
      _ = Qi * shift h 1 M := by rw [h1, mul_one]
  -- `M ∈ H_n` commutes with `V↑ⁿ⁺¹` (far-apart clusters).
  have hC : M * shift h (n + 1) V = shift h (n + 1) V * M := twH_comm_shift h n hM V
  calc shift h 1 M * (Q * shift h (n + 1) V * Qi)
      = (shift h 1 M * Q) * shift h (n + 1) V * Qi := by simp only [mul_assoc]
    _ = Q * (M * shift h (n + 1) V) * Qi := by rw [hA]; simp only [mul_assoc]
    _ = Q * shift h (n + 1) V * (M * Qi) := by rw [hC]; simp only [mul_assoc]
    _ = (Q * shift h (n + 1) V * Qi) * shift h 1 M := by rw [hB]; simp only [mul_assoc]


/-! ### Sliding an untouched block out from under the bonds

The pair-locality lemmas above need the untouched nucleon to sit outside every bond. When it
sits between the two ends of a bond, the bond passes over it: in the word, the bond is
`P · V↑ · P⁻¹` with `P = σ_p ⋯ σ_{p+n}`. The algebra map `insHom h p n` below makes this
precise. It fixes `σ_m` for `m < p` and sends `σ_m ↦ P σ_{m+n+1} P⁻¹` for `m ≥ p`. Applied to a
word, it opens a gap of `n + 1` strands above strand `p`, and every crossing over that gap
passes over it.

`towerTr_insHom_mul` is the Markov move that the light-nuclei locality argument needed:
for `M ∈ H_n` placed in the gap, `tr(insHom Z · M↑ᵖ⁺¹) = tr Z · tr M`.

The proof goes by induction on the top generator. It uses the decomposition
`H_{k+1} = H_k + H_k σ_k H_k` (`twH_succ_le_ocSpan`, proved here) and the Markov rule. -/

section BlockInsertion

/-- `H_k + H_k σ_k H_k`, as a span. -/
def ocSpan (k : ℕ) : Submodule R (HeckeTower R h) :=
  Submodule.span R ((twH h k : Set (HeckeTower R h)) ∪
    {x | ∃ a ∈ twH h k, ∃ b ∈ twH h k, x = a * twGen h k * b})

theorem twH_subset_ocSpan (k : ℕ) {x : HeckeTower R h} (hx : x ∈ twH h k) : x ∈ ocSpan h k :=
  Submodule.subset_span (Or.inl hx)

theorem mid_mem_ocSpan (k : ℕ) {a b : HeckeTower R h} (ha : a ∈ twH h k) (hb : b ∈ twH h k) :
    a * twGen h k * b ∈ ocSpan h k :=
  Submodule.subset_span (Or.inr ⟨a, ha, b, hb, rfl⟩)

theorem ocSpan_left_mul (k : ℕ) {a y : HeckeTower R h} (ha : a ∈ twH h k)
    (hy : y ∈ ocSpan h k) : a * y ∈ ocSpan h k := by
  unfold ocSpan at hy
  induction hy using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨c, hc, d, hd, rfl⟩
    · exact twH_subset_ocSpan h k (Subalgebra.mul_mem _ ha hx)
    · rw [← mul_assoc, ← mul_assoc]
      exact mid_mem_ocSpan h k (Subalgebra.mul_mem _ ha hc) hd
  | zero => simp
  | add x y _ _ hx hy => rw [mul_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hx

theorem twGen_mem_twH_of_lt {m k : ℕ} (hm : m < k) : twGen h m ∈ twH h k :=
  twH_mono h (by omega : m + 1 ≤ k) (twGen_mem h m)

theorem twH_zero_eq_bot : twH h 0 = (⊥ : Subalgebra R (HeckeTower R h)) := by
  have e : (twGen h '' {m : ℕ | m < 0}) = ∅ := by
    ext x; simp
  show Algebra.adjoin R (twGen h '' {m : ℕ | m < 0}) = ⊥
  rw [e, Algebra.adjoin_empty]

theorem twGen_mul_mul_twGen_zero {b : HeckeTower R h} (hb : b ∈ twH h 0) :
    twGen h 0 * b * twGen h 0 ∈ ocSpan h 0 := by
  rw [twH_zero_eq_bot, Algebra.mem_bot] at hb
  obtain ⟨r, rfl⟩ := hb
  have e : twGen h 0 * algebraMap R (HeckeTower R h) r * twGen h 0
      = r • (h • (1 * twGen h 0 * 1) + 1) := by
    rw [← Algebra.commutes, mul_assoc, twGen_quad, Algebra.algebraMap_eq_smul_one,
      smul_mul_assoc, one_mul]
    simp only [one_mul, mul_one]
  rw [e]
  refine Submodule.smul_mem _ r (Submodule.add_mem _ (Submodule.smul_mem _ h ?_) ?_)
  · exact mid_mem_ocSpan h 0 (Subalgebra.one_mem _) (Subalgebra.one_mem _)
  · exact twH_subset_ocSpan h 0 (Subalgebra.one_mem _)

theorem twH_comm_twGen_succ (k : ℕ) {x : HeckeTower R h} (hx : x ∈ twH h k) :
    x * twGen h (k + 1) = twGen h (k + 1) * x := by
  have := twH_comm_shift h k hx (twGen h 0)
  rwa [shift_twGen, zero_add] at this

theorem twGen_mul_mul_twGen_succ (k : ℕ) (hP : ∀ x ∈ twH h (k + 1), x ∈ ocSpan h k)
    {b : HeckeTower R h} (hb : b ∈ twH h (k + 1)) :
    twGen h (k + 1) * b * twGen h (k + 1) ∈ ocSpan h (k + 1) := by
  have hb' := hP b hb
  clear hb
  unfold ocSpan at hb'
  induction hb' using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨c, hc, d, hd, rfl⟩
    · have hcomm := twH_comm_twGen_succ h k hx
      have e : twGen h (k + 1) * x * twGen h (k + 1)
          = h • (x * twGen h (k + 1) * 1) + x := by
        rw [← hcomm, mul_assoc, twGen_quad, mul_add, mul_smul_comm]
        simp only [mul_one]
      have hx1 : x ∈ twH h (k + 1) := twH_mono h (Nat.le_succ k) hx
      rw [e]
      exact Submodule.add_mem _ (Submodule.smul_mem _ h
        (mid_mem_ocSpan h (k + 1) hx1 (Subalgebra.one_mem _))) (twH_subset_ocSpan h (k + 1) hx1)
    · have cc := twH_comm_twGen_succ h k hc
      have cd := twH_comm_twGen_succ h k hd
      have e : twGen h (k + 1) * (c * twGen h k * d) * twGen h (k + 1)
          = (c * twGen h k) * twGen h (k + 1) * (twGen h k * d) := by
        calc twGen h (k + 1) * (c * twGen h k * d) * twGen h (k + 1)
            = (twGen h (k + 1) * c) * twGen h k * (d * twGen h (k + 1)) := by
              simp only [mul_assoc]
          _ = c * (twGen h (k + 1) * twGen h k * twGen h (k + 1)) * d := by
              rw [← cc, cd]; simp only [mul_assoc]
          _ = c * (twGen h k * twGen h (k + 1) * twGen h k) * d := by rw [twGen_braid]
          _ = (c * twGen h k) * twGen h (k + 1) * (twGen h k * d) := by simp only [mul_assoc]
      rw [e]
      exact mid_mem_ocSpan h (k + 1)
        (Subalgebra.mul_mem _ (twH_mono h (Nat.le_succ k) hc) (twGen_mem h k))
        (Subalgebra.mul_mem _ (twGen_mem h k) (twH_mono h (Nat.le_succ k) hd))
  | zero => simp
  | add x y _ _ hx hy => rw [mul_add, add_mul]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [mul_smul_comm, smul_mul_assoc]; exact Submodule.smul_mem _ r hx

theorem twH_succ_le_ocSpan_of (k : ℕ)
    (hS : ∀ b ∈ twH h k, twGen h k * b * twGen h k ∈ ocSpan h k)
    {x : HeckeTower R h} (hx : x ∈ twH h (k + 1)) : x ∈ ocSpan h k := by
  refine mem_of_adjoin (S := twGen h '' {m | m < k + 1}) (ocSpan h k)
    (twH_subset_ocSpan h k (Subalgebra.one_mem _)) ?_ hx
  rintro y hy _ ⟨m, hm, rfl⟩
  simp only [Set.mem_setOf_eq] at hm
  unfold ocSpan at hy
  induction hy using Submodule.span_induction with
  | mem y hy =>
    rcases hy with hy | ⟨a, ha, b, hb, rfl⟩
    · rcases Nat.lt_or_ge m k with hmk | hmk
      · exact twH_subset_ocSpan h k (Subalgebra.mul_mem _ hy (twGen_mem_twH_of_lt h hmk))
      · obtain rfl : m = k := by omega
        have := mid_mem_ocSpan h m hy (Subalgebra.one_mem _)
        rwa [mul_one] at this
    · rcases Nat.lt_or_ge m k with hmk | hmk
      · rw [mul_assoc]
        exact mid_mem_ocSpan h k ha (Subalgebra.mul_mem _ hb (twGen_mem_twH_of_lt h hmk))
      · obtain rfl : m = k := by omega
        rw [show a * twGen h m * b * twGen h m = a * (twGen h m * b * twGen h m) by
          simp only [mul_assoc]]
        exact ocSpan_left_mul h m ha (hS b hb)
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ r hx

/-- **`H_{k+1} = H_k + H_k σ_k H_k`** (the inclusion that matters). -/
theorem twH_succ_le_ocSpan : ∀ k : ℕ, ∀ x ∈ twH h (k + 1), x ∈ ocSpan h k := by
  intro k
  induction k with
  | zero => intro x hx; exact twH_succ_le_ocSpan_of h 0 (fun b hb => twGen_mul_mul_twGen_zero h hb) hx
  | succ k ih =>
    intro x hx
    exact twH_succ_le_ocSpan_of h (k + 1) (fun b hb => twGen_mul_mul_twGen_succ h k ih hb) hx

end BlockInsertion

section GapMap

/-- Every word lies in some `H_K`. -/
theorem twWord_mem_twH (l : List ℕ) (K : ℕ) (hl : ∀ b ∈ l, b < K) :
    twWord h l ∈ twH h K := by
  induction l with
  | nil => simp [twWord]
  | cons b l ih =>
    have e : twWord (R := R) h (b :: l) = twGen h b * twWord h l := by simp [twWord]
    rw [e]
    exact Subalgebra.mul_mem _ (twGen_mem_twH_of_lt h (hl b (by simp)))
      (ih (fun c hc => hl c (List.mem_cons_of_mem _ hc)))

theorem exists_twH (X : HeckeTower R h) : ∃ K, X ∈ twH h K := by
  have hX := mem_allWords h X
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, rfl⟩ := hx
    refine ⟨l.sum + 1, twWord_mem_twH h l _ (fun b hb => ?_)⟩
    have := List.le_sum_of_mem hb
    omega
  | zero => exact ⟨0, Subalgebra.zero_mem _⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨max a b, Subalgebra.add_mem _ (twH_mono h (le_max_left a b) ha)
      (twH_mono h (le_max_right a b) hb)⟩
  | smul r x _ hx =>
    obtain ⟨a, ha⟩ := hx
    exact ⟨a, Subalgebra.smul_mem _ ha r⟩

theorem rangeWord_mem (k : ℕ) : rangeWord h k ∈ twH h k :=
  twWord_mem_twH h _ k (fun _ hb => List.mem_range.mp hb)

/-- `Q_k⁻¹ = σ_{k-1}⁻¹ ⋯ σ_0⁻¹`. -/
noncomputable def rangeWordInv (k : ℕ) : HeckeTower R h :=
  ((List.range k).reverse.map (twGenInv h)).prod

theorem rangeWordInv_succ (k : ℕ) :
    rangeWordInv (R := R) h (k + 1) = twGenInv h k * rangeWordInv h k := by
  simp [rangeWordInv, List.range_succ]

theorem rangeWord_mul_inv (k : ℕ) : rangeWord h k * rangeWordInv (R := R) h k = 1 := by
  induction k with
  | zero => simp [rangeWord, rangeWordInv, twWord]
  | succ k ih =>
    rw [rangeWord_succ, rangeWordInv_succ, mul_assoc, ← mul_assoc (twGen h k),
      mul_twGenInv, one_mul, ih]

theorem rangeWordInv_mul (k : ℕ) : rangeWordInv (R := R) h k * rangeWord h k = 1 := by
  induction k with
  | zero => simp [rangeWord, rangeWordInv, twWord]
  | succ k ih =>
    rw [rangeWord_succ, rangeWordInv_succ, mul_assoc, ← mul_assoc (rangeWordInv h k), ih,
      one_mul, twGenInv_mul]

theorem rangeWordInv_mem (k : ℕ) : rangeWordInv h k ∈ twH h k := by
  induction k with
  | zero => simp [rangeWordInv]
  | succ k ih =>
    rw [rangeWordInv_succ]
    exact Subalgebra.mul_mem _ (twGenInv_mem h k) (twH_mono h (Nat.le_succ k) ih)

/-- Commuting with a unit means commuting with its inverse. -/
theorem comm_inv_of_comm {A : Type*} [Ring A] {U Ui X : A} (h1 : U * Ui = 1) (h2 : Ui * U = 1)
    (hc : U * X = X * U) : Ui * X = X * Ui := by
  calc Ui * X = Ui * (X * (U * Ui)) := by rw [h1, mul_one]
    _ = Ui * (U * X) * Ui := by rw [hc]; simp only [mul_assoc]
    _ = X * Ui := by rw [← mul_assoc, h2, one_mul]

/-- The braid relation survives conjugating one of its letters by a unit that commutes
with the other letter. -/
theorem conj_braid {A : Type*} [Ring A] {U Ui X Y : A} (h1 : U * Ui = 1) (h2 : Ui * U = 1)
    (hXU : X * U = U * X) (hb : Y * X * Y = X * Y * X) :
    (Ui * Y * U) * X * (Ui * Y * U) = X * (Ui * Y * U) * X := by
  have hXUi : X * Ui = Ui * X := (comm_inv_of_comm h1 h2 hXU.symm).symm
  calc (Ui * Y * U) * X * (Ui * Y * U)
      = Ui * Y * ((U * X) * Ui) * Y * U := by simp only [mul_assoc]
    _ = Ui * (Y * X * Y) * U := by
        rw [← hXU, mul_assoc X, h1, mul_one]; simp only [mul_assoc]
    _ = Ui * (X * Y * X) * U := by rw [hb]
    _ = (Ui * X) * Y * (X * U) := by simp only [mul_assoc]
    _ = X * (Ui * Y * U) * X := by rw [← hXUi, hXU]; simp only [mul_assoc]

/-- **The crossing over a block of `n + 1` strands, two ways**:
`Q σ_{n+1} Q⁻¹ = (Q⁻¹)↑¹ σ_0 Q↑¹` with `Q = σ_0 ⋯ σ_n`. -/
theorem conj_form (n : ℕ) :
    rangeWord h (n + 1) * twGen h (n + 1) * rangeWordInv h (n + 1)
      = shift h 1 (rangeWordInv h (n + 1)) * twGen h 0 * shift h 1 (rangeWord h (n + 1)) := by
  set Q := rangeWord (R := R) h (n + 1)
  set Qi := rangeWordInv (R := R) h (n + 1)
  set S := shift h 1 Q
  set Si := shift h 1 Qi
  have hSSi : S * Si = 1 := by rw [← map_mul, rangeWord_mul_inv, map_one]
  have hSiS : Si * S = 1 := by rw [← map_mul, rangeWordInv_mul, map_one]
  have hQ : rangeWord (R := R) h (n + 2) = twGen h 0 * S := by
    have : twWord (R := R) h ((List.range (n + 1)).map (· + 1)) = S := by
      simp only [S, Q, rangeWord, shift_twWord]
    rw [← this]
    simp [rangeWord, List.range_succ_eq_map, twWord]
  have hp := rangeWord_pair_mul_twGen h (n + 1)
  rw [hQ] at hp
  -- `σ_0 S Q σ_{n+1} = σ_0 σ_0 S Q`; cancel `σ_0`.
  have hp' : S * Q * twGen h (n + 1) = twGen h 0 * (S * Q) := by
    have := congrArg (twGenInv h 0 * ·) hp
    simp only [← mul_assoc, twGenInv_mul, one_mul] at this
    rw [this, mul_assoc]
  calc Q * twGen h (n + 1) * Qi
      = Si * (S * Q * twGen h (n + 1)) * Qi := by
        rw [← mul_assoc Si, ← mul_assoc Si, hSiS, one_mul]
    _ = Si * twGen h 0 * S * (Q * Qi) := by rw [hp']; simp only [mul_assoc]
    _ = Si * twGen h 0 * S := by rw [rangeWord_mul_inv, mul_one]

/-- **A transport across a gap of `n + 1` strands.** `Q` carries a strand across the block
`σ_0, …, σ_n` (over it, or under it); `Q σ_{n+1} Q⁻¹` is the crossing over the gap, and
`U` rewrites it as `U⁻¹↑¹ σ_0 U↑¹`. `slide` and `slideU` say that both move a block in
`H_n` up by one strand. -/
structure GapTransport (n : ℕ) where
  Q : HeckeTower R h
  Qi : HeckeTower R h
  U : HeckeTower R h
  Ui : HeckeTower R h
  Q_mul : Q * Qi = 1
  Qi_mul : Qi * Q = 1
  U_mul : U * Ui = 1
  Ui_mul : Ui * U = 1
  Q_mem : Q ∈ twH h (n + 1)
  Qi_mem : Qi ∈ twH h (n + 1)
  conj : Q * twGen h (n + 1) * Qi = shift h 1 Ui * twGen h 0 * shift h 1 U
  slide : ∀ M ∈ twH h n, Q * M = shift h 1 M * Q
  slideU : ∀ M ∈ twH h n, U * M * Ui = shift h 1 M

/-- **The over transport**: `Q = σ_0 ⋯ σ_n`; the strand passes over the block. -/
noncomputable def overTransport (n : ℕ) : GapTransport h n where
  Q := rangeWord h (n + 1)
  Qi := rangeWordInv h (n + 1)
  U := rangeWord h (n + 1)
  Ui := rangeWordInv h (n + 1)
  Q_mul := rangeWord_mul_inv h (n + 1)
  Qi_mul := rangeWordInv_mul h (n + 1)
  U_mul := rangeWord_mul_inv h (n + 1)
  Ui_mul := rangeWordInv_mul h (n + 1)
  Q_mem := rangeWord_mem h (n + 1)
  Qi_mem := rangeWordInv_mem h (n + 1)
  conj := conj_form h n
  slide := fun _ hM => rangeWord_mul_twH h n hM
  slideU := fun _ hM => by rw [rangeWord_mul_twH h n hM, mul_assoc, rangeWord_mul_inv, mul_one]

/-- A bond transported by `Q` commutes with the block it crosses. -/
theorem transport_comm {n : ℕ} (t : GapTransport h n) {M : HeckeTower R h} (hM : M ∈ twH h n)
    (V : HeckeTower R h) :
    shift h 1 M * (t.Q * shift h (n + 1) V * t.Qi)
      = (t.Q * shift h (n + 1) V * t.Qi) * shift h 1 M := by
  have hA : shift h 1 M * t.Q = t.Q * M := (t.slide M hM).symm
  have hB : M * t.Qi = t.Qi * shift h 1 M := by
    calc M * t.Qi = t.Qi * (t.Q * M) * t.Qi := by
          rw [← mul_assoc, t.Qi_mul, one_mul]
      _ = t.Qi * shift h 1 M * (t.Q * t.Qi) := by rw [t.slide M hM]; simp only [mul_assoc]
      _ = t.Qi * shift h 1 M := by rw [t.Q_mul, mul_one]
  have hC : M * shift h (n + 1) V = shift h (n + 1) V * M := twH_comm_shift h n hM V
  calc shift h 1 M * (t.Q * shift h (n + 1) V * t.Qi)
      = (shift h 1 M * t.Q) * shift h (n + 1) V * t.Qi := by simp only [mul_assoc]
    _ = t.Q * (M * shift h (n + 1) V) * t.Qi := by rw [hA]; simp only [mul_assoc]
    _ = t.Q * shift h (n + 1) V * (M * t.Qi) := by rw [hC]; simp only [mul_assoc]
    _ = (t.Q * shift h (n + 1) V * t.Qi) * shift h 1 M := by rw [hB]; simp only [mul_assoc]

variable {n : ℕ} (t : GapTransport h n) (p : ℕ)

/-- `P = Q↑ᵖ`: the transport across the gap. -/
noncomputable def gapP : HeckeTower R h := shift h p t.Q

noncomputable def gapPi : HeckeTower R h := shift h p t.Qi

theorem gapP_mul_inv : gapP h t p * gapPi h t p = 1 := by
  rw [gapP, gapPi, ← map_mul, t.Q_mul, map_one]

theorem gapPi_mul : gapPi h t p * gapP h t p = 1 := by
  rw [gapP, gapPi, ← map_mul, t.Qi_mul, map_one]

theorem conjP_mul (X Y : HeckeTower R h) :
    (gapP h t p * X * gapPi h t p) * (gapP h t p * Y * gapPi h t p)
      = gapP h t p * (X * Y) * gapPi h t p := by
  calc (gapP h t p * X * gapPi h t p) * (gapP h t p * Y * gapPi h t p)
      = gapP h t p * X * (gapPi h t p * gapP h t p) * Y * gapPi h t p := by
        simp only [mul_assoc]
    _ = gapP h t p * (X * Y) * gapPi h t p := by
        rw [gapPi_mul, mul_one]; simp only [mul_assoc]

/-- `P` commutes with everything at least two strands above the gap. -/
theorem gapP_comm_high (Y : HeckeTower R h) :
    gapP h t p * shift h (p + n + 2) Y = shift h (p + n + 2) Y * gapP h t p := by
  have e : shift h (p + n + 2) Y = shift h p (shift h (n + 1 + 1) Y) := by
    rw [shift_shift, show n + 1 + 1 + p = p + n + 2 by omega]
  rw [e, gapP, ← map_mul, ← map_mul,
    twH_comm_shift h (n + 1) t.Q_mem Y]

theorem gapP_conj_high (j : ℕ) (hj : p + n + 2 ≤ j) :
    gapP h t p * twGen h j * gapPi h t p = twGen h j := by
  have e : twGen h j = shift h (p + n + 2) (twGen h (j - (p + n + 2))) := by
    rw [shift_twGen, Nat.sub_add_cancel hj]
  rw [e, gapP_comm_high, mul_assoc, gapP_mul_inv, mul_one]

/-- The image of `σ_m` under the gap-opening map. -/
noncomputable def insGen (m : ℕ) : HeckeTower R h :=
  if m < p then twGen h m else gapP h t p * twGen h (m + n + 1) * gapPi h t p

theorem insGen_of_lt {m : ℕ} (hm : m < p) : insGen h t p m = twGen h m := by
  simp [insGen, hm]

theorem insGen_of_ge {m : ℕ} (hm : p ≤ m) :
    insGen h t p m = gapP h t p * twGen h (m + n + 1) * gapPi h t p := by
  simp [insGen, Nat.not_lt.mpr hm]

/-- `σ_p ↦ Ui↑ᵖ⁺¹ σ_p U↑ᵖ⁺¹`. -/
theorem insGen_p : insGen h t p p
    = shift h (p + 1) t.Ui * twGen h p * shift h (p + 1) t.U := by
  rw [insGen_of_ge h t p le_rfl, gapP, gapPi]
  have := congrArg (shift h p) t.conj
  simp only [map_mul, shift_shift, shift_twGen] at this
  rw [show p + n + 1 = n + 1 + p by omega, this, show 1 + p = p + 1 by omega, zero_add]

/-- For `k + 2 ≤ p`, `σ_k` commutes with the image of any `σ_m`, `m ≥ p`. -/
theorem twGen_comm_insGen_ge {k m : ℕ} (hk : k + 2 ≤ p) (hm : p ≤ m) :
    twGen h k * insGen h t p m = insGen h t p m * twGen h k := by
  have e : insGen h t p m = shift h (k + 1 + 1) (shift h (p - (k + 2))
      (t.Q * twGen h (m - p + n + 1) * t.Qi)) := by
    rw [insGen_of_ge h t p hm, shift_shift, gapP, gapPi]
    simp only [map_mul, shift_twGen]
    rw [show p - (k + 2) + (k + 1 + 1) = p by omega, show m - p + n + 1 + p = m + n + 1 by omega]
  rw [e, twH_comm_shift h (k + 1) (twGen_mem h k)]

/-- **The gap-opening map**: `σ_m ↦ σ_m` for `m < p`, and `σ_m ↦ P σ_{m+n+1} P⁻¹` for
`m ≥ p`. It opens `n + 1` new strands just above strand `p`; the crossing `σ_p` passes over
all of them. -/
noncomputable def insHom : HeckeTower R h →ₐ[R] HeckeTower R h :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (insGen h t p), by
    intro x y hxy
    cases hxy with
    | quad m =>
      simp only [fgen, map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
      rcases Nat.lt_or_ge m p with hm | hm
      · rw [insGen_of_lt h t p hm, twGen_quad]
      · rw [insGen_of_ge h t p hm, conjP_mul, twGen_quad, mul_add, add_mul, mul_one,
          gapP_mul_inv, mul_smul_comm, smul_mul_assoc]
    | braid m =>
      simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
      rcases Nat.lt_or_ge (m + 1) p with hm | hm
      · rw [insGen_of_lt h t p hm, insGen_of_lt h t p (by omega : m < p), twGen_braid]
      · rcases Nat.lt_or_ge m p with hm' | hm'
        · obtain rfl : p = m + 1 := by omega
          rw [insGen_of_lt h t (m + 1) hm', insGen_p]
          refine conj_braid ?_ ?_ ?_ (twGen_braid h m)
          · rw [← map_mul, t.U_mul, map_one]
          · rw [← map_mul, t.Ui_mul, map_one]
          · exact twH_comm_shift h (m + 1) (twGen_mem h m) _
        · rw [insGen_of_ge h t p hm, insGen_of_ge h t p hm', conjP_mul, conjP_mul, conjP_mul,
            conjP_mul, show m + 1 + n + 1 = m + n + 1 + 1 by omega, twGen_braid]
    | far m k hk =>
      simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
      rcases Nat.lt_or_ge m p with hm | hm
      · rw [insGen_of_lt h t p hm, insGen_of_lt h t p (by omega : k < p), twGen_far h m k hk]
      · rcases Nat.lt_or_ge k p with hk' | hk'
        · rw [insGen_of_lt h t p hk']
          rcases Nat.lt_or_ge (k + 2) (p + 1) with hk2 | hk2
          · exact (twGen_comm_insGen_ge h t p (by omega) hm).symm
          · -- `k = p - 1`, so `m > p` and `σ_m ↦ σ_{m+n+1}`.
            rw [insGen_of_ge h t p hm, gapP_conj_high h t p _ (by omega),
              twGen_far h (m + n + 1) k (by omega)]
        · rw [insGen_of_ge h t p hm, insGen_of_ge h t p hk', conjP_mul, conjP_mul,
            twGen_far h (m + n + 1) (k + n + 1) (by omega)]⟩

theorem insHom_twGen (m : ℕ) : insHom h t p (twGen h m) = insGen h t p m := by
  simp [insHom, twGen, RingQuot.liftAlgHom_mkAlgHom_apply, fgen]

/-- (I1) The map fixes `H_p`. -/
theorem insHom_of_mem {X : HeckeTower R h} (hX : X ∈ twH h p) : insHom h t p X = X := by
  have hle : twH h p ≤ AlgHom.equalizer (insHom h t p) (AlgHom.id R _) := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨m, hm, rfl⟩
    simp only [Set.mem_setOf_eq] at hm
    show insHom h t p (twGen h m) = twGen h m
    rw [insHom_twGen, insGen_of_lt h t p hm]
  exact hle hX

/-- (I2) The map sends `H_K` into `H_{K+n+1}`. -/
theorem insHom_mem {K : ℕ} {X : HeckeTower R h} (hX : X ∈ twH h K) :
    insHom h t p X ∈ twH h (K + n + 1) := by
  have hle : twH h K ≤ (twH h (K + n + 1)).comap (insHom h t p) := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨m, hm, rfl⟩
    simp only [Set.mem_setOf_eq] at hm
    show insHom h t p (twGen h m) ∈ twH h (K + n + 1)
    rw [insHom_twGen]
    rcases Nat.lt_or_ge m p with hmp | hmp
    · rw [insGen_of_lt h t p hmp]; exact twGen_mem_twH_of_lt h (by omega)
    · rw [insGen_of_ge h t p hmp]
      have hP : gapP h t p ∈ twH h (K + n + 1) :=
        twH_mono h (by omega) (shift_mem_twH h p (n + 1) t.Q_mem)
      have hPi : gapPi h t p ∈ twH h (K + n + 1) :=
        twH_mono h (by omega) (shift_mem_twH h p (n + 1) t.Qi_mem)
      exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hP (twGen_mem_twH_of_lt h (by omega))) hPi
  exact hle hX

/-- An algebra map whose generator images lie in a subalgebra lands in it. -/
theorem algHom_mem_of_gen (f : HeckeTower R h →ₐ[R] HeckeTower R h)
    (S : Subalgebra R (HeckeTower R h)) (hS : ∀ m, f (twGen h m) ∈ S) (X : HeckeTower R h) :
    f X ∈ S := by
  have hX := mem_allWords h X
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, rfl⟩ := hx
    induction l with
    | nil => simp [twWord]
    | cons b l ih =>
      have e : twWord (R := R) h (b :: l) = twGen h b * twWord h l := by simp [twWord]
      rw [e, map_mul]
      exact Subalgebra.mul_mem _ (hS b) ih
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact Subalgebra.add_mem _ hx hy
  | smul r x _ hx => rw [map_smul]; exact Subalgebra.smul_mem _ hx r

/-- (I3) **The block in the gap commutes with the whole image.** -/
theorem insHom_comm_block {M : HeckeTower R h} (hM : M ∈ twH h n) (X : HeckeTower R h) :
    insHom h t p X * shift h (p + 1) M = shift h (p + 1) M * insHom h t p X := by
  have hS : ∀ m, insHom h t p (twGen h m) ∈
      Subalgebra.centralizer R ({shift h (p + 1) M} : Set (HeckeTower R h)) := by
    intro m
    rw [Subalgebra.mem_centralizer_iff, insHom_twGen]
    rintro _ rfl
    rcases Nat.lt_or_ge m p with hmp | hmp
    · rw [insGen_of_lt h t p hmp]
      exact (twH_comm_shift h p (twGen_mem_twH_of_lt h hmp) M).symm
    · rw [insGen_of_ge h t p hmp]
      have tb := transport_comm h t hM (twGen h (m - p))
      have := congrArg (shift h p) tb
      simp only [map_mul, shift_shift, shift_twGen] at this
      rw [show m - p + (n + 1) + p = m + n + 1 by omega, show 1 + p = p + 1 by omega] at this
      rw [gapP, gapPi]
      simpa only [mul_assoc] using this
  have := algHom_mem_of_gen h (insHom h t p) _ hS X
  rw [Subalgebra.mem_centralizer_iff] at this
  exact (this _ rfl).symm

/-- **The Markov move that slides an untouched block out**: for `M ∈ H_n` sitting in the
gap that `insHom` opens above strand `p`,
`tr(insHom Z · M↑ᵖ⁺¹) = tr Z · tr M` for every `Z`. -/
theorem towerTr_insHom_mul {M : HeckeTower R h} (hM : M ∈ twH h n) (Z : HeckeTower R h) :
    towerTr z h (insHom h t p Z * shift h (p + 1) M) = towerTr z h Z * towerTr z h M := by
  have hMmem : (shift h (p + 1) M) ∈ twH h (p + 1 + n) := shift_mem_twH h (p + 1) n hM
  -- Induction on the top level `p + d`.
  suffices H : ∀ d, ∀ Z ∈ twH h (p + d),
      towerTr z h (insHom h t p Z * (shift h (p + 1) M)) = towerTr z h Z * towerTr z h M by
    obtain ⟨K, hK⟩ := exists_twH h Z
    exact H K Z (twH_mono h (by omega) hK)
  intro d
  induction d with
  | zero =>
    intro Z hZ
    rw [add_zero] at hZ
    rw [insHom_of_mem h t p hZ]
    exact towerTr_split z h p hZ M
  | succ d ih =>
    intro Z hZ
    have hZ' := twH_succ_le_ocSpan h (p + d) Z (by rwa [← add_assoc] at hZ)
    clear hZ
    unfold ocSpan at hZ'
    induction hZ' using Submodule.span_induction with
    | mem x hx =>
      rcases hx with hx | ⟨a, ha, b, hb, rfl⟩
      · exact ih x hx
      · -- `tr(ι(a σ b) M̂) = tr(ι(b a) ι(σ) M̂)` by cyclicity, as `ι b` commutes with `M̂`.
        have hc : b * a ∈ twH h (p + d) := Subalgebra.mul_mem _ hb ha
        have cyc : towerTr z h (insHom h t p (a * twGen h (p + d) * b) * (shift h (p + 1) M))
            = towerTr z h (insHom h t p (b * a) * insHom h t p (twGen h (p + d)) * (shift h (p + 1) M)) := by
          calc towerTr z h (insHom h t p (a * twGen h (p + d) * b) * shift h (p + 1) M)
              = towerTr z h ((insHom h t p a * insHom h t p (twGen h (p + d))
                  * shift h (p + 1) M) * insHom h t p b) := by
                rw [map_mul (insHom h t p), map_mul (insHom h t p),
                  mul_assoc (insHom h t p a * insHom h t p (twGen h (p + d))) (insHom h t p b),
                  insHom_comm_block h t p hM b, ← mul_assoc]
            _ = towerTr z h (insHom h t p b * (insHom h t p a * insHom h t p (twGen h (p + d))
                  * shift h (p + 1) M)) := towerTr_mul_comm z h _ _
            _ = _ := by rw [map_mul (insHom h t p) b a]; simp only [mul_assoc]
        have rhs : towerTr z h (a * twGen h (p + d) * b) = z * towerTr z h (b * a) := by
          rw [towerTr_mul_comm, ← mul_assoc, towerTr_markov z h (p + d) hc]
        rw [cyc, rhs]
        rcases Nat.eq_zero_or_pos d with hd | hd
        · -- `K = p`: the crossing over the gap is `U⁻¹ σ_p U`; `U` commutes with `b a`.
          subst hd
          rw [add_zero] at hc
          rw [insHom_of_mem h t p hc, insHom_twGen, add_zero, insGen_p]
          set U := shift h (p + 1) t.U
          set Ui := shift h (p + 1) t.Ui
          have hUc : U * (b * a) = (b * a) * U :=
            (twH_comm_shift h p hc _).symm
          have hUic : Ui * (b * a) = (b * a) * Ui :=
            comm_inv_of_comm (by rw [← map_mul, t.U_mul, map_one])
              (by rw [← map_mul, t.Ui_mul, map_one]) hUc
          have hconj : U * (shift h (p + 1) M) * Ui = shift h (p + 2) M := by
            simp only [U, Ui, ← map_mul]
            rw [t.slideU M hM, shift_shift,
              show 1 + (p + 1) = p + 2 by omega]
          have hcs : (b * a) * twGen h p ∈ twH h (p + 1) :=
            Subalgebra.mul_mem _ (twH_mono h (Nat.le_succ p) hc) (twGen_mem h p)
          calc towerTr z h (b * a * (Ui * twGen h p * U) * (shift h (p + 1) M))
              = towerTr z h (Ui * ((b * a) * twGen h p * (U * (shift h (p + 1) M)))) := by
                rw [← mul_assoc (b * a) (Ui * twGen h p) U, ← mul_assoc (b * a) Ui (twGen h p),
                  ← hUic]
                simp only [mul_assoc]
            _ = towerTr z h ((b * a) * twGen h p * (U * (shift h (p + 1) M) * Ui)) := by
                rw [towerTr_mul_comm]; simp only [mul_assoc]
            _ = z * towerTr z h (b * a) * towerTr z h M := by
                rw [hconj, show p + 2 = p + 1 + 1 by omega, towerTr_split z h (p + 1) hcs M,
                  towerTr_markov z h p hc]
        · -- `K > p`: the image of `σ_K` is `σ_{K+n+1}`, which commutes with `M̂`.
          have hge : p ≤ p + d := by omega
          rw [insHom_twGen, insGen_of_ge h t p hge, gapP_conj_high h t p _ (by omega)]
          have hcm : insHom h t p (b * a) * (shift h (p + 1) M) ∈ twH h (p + d + n + 1) :=
            Subalgebra.mul_mem _ (insHom_mem h t p hc) (twH_mono h (by omega) hMmem)
          have hcomm : twGen h (p + d + n + 1) * (shift h (p + 1) M) = (shift h (p + 1) M) * twGen h (p + d + n + 1) := by
            have e : twGen h (p + d + n + 1)
                = shift h (p + 1 + n + 1) (twGen h (d - 1)) := by
              rw [shift_twGen, show d - 1 + (p + 1 + n + 1) = p + d + n + 1 by omega]
            rw [e, twH_comm_shift h (p + 1 + n) hMmem]
          rw [mul_assoc, hcomm, ← mul_assoc, towerTr_markov z h _ hcm, ih _ hc]
          ring
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, add_mul, map_add, hx, hy, map_add, add_mul]
    | smul r x _ hx =>
      rw [map_smul, smul_mul_assoc, map_smul, hx, map_smul, smul_eq_mul, smul_eq_mul, mul_assoc]


/-! #### The under transport

`D = σ_n ⋯ σ_0` (descending) and `D⁻¹ = σ_0⁻¹ ⋯ σ_n⁻¹`. The strand carried by `D⁻¹` passes
under the block. -/

/-- `D_k = σ_{k-1} ⋯ σ_0`. -/
noncomputable def descWord (k : ℕ) : HeckeTower R h := twWord h (List.range k).reverse

/-- `D_k⁻¹ = σ_0⁻¹ ⋯ σ_{k-1}⁻¹`. -/
noncomputable def descInv (k : ℕ) : HeckeTower R h := ((List.range k).map (twGenInv h)).prod

theorem descWord_succ (k : ℕ) : descWord (R := R) h (k + 1) = twGen h k * descWord h k := by
  simp [descWord, List.range_succ, twWord]

theorem descInv_succ (k : ℕ) : descInv (R := R) h (k + 1) = descInv h k * twGenInv h k := by
  simp [descInv, List.range_succ]

theorem descWord_mul_inv (k : ℕ) : descWord h k * descInv (R := R) h k = 1 := by
  induction k with
  | zero => simp [descWord, descInv, twWord]
  | succ k ih =>
    rw [descWord_succ, descInv_succ, mul_assoc, ← mul_assoc (descWord h k), ih, one_mul,
      mul_twGenInv]

theorem descInv_mul (k : ℕ) : descInv (R := R) h k * descWord h k = 1 := by
  induction k with
  | zero => simp [descWord, descInv, twWord]
  | succ k ih =>
    rw [descWord_succ, descInv_succ, mul_assoc, ← mul_assoc (twGenInv h k), twGenInv_mul,
      one_mul, ih]

theorem descWord_mem (k : ℕ) : descWord h k ∈ twH h k :=
  twWord_mem_twH h _ k (fun _ hb => List.mem_range.mp (List.mem_reverse.mp hb))

theorem descInv_mem (k : ℕ) : descInv h k ∈ twH h k := by
  induction k with
  | zero => simp [descInv]
  | succ k ih =>
    rw [descInv_succ]
    exact Subalgebra.mul_mem _ (twH_mono h (Nat.le_succ k) ih) (twGenInv_mem h k)

/-- **`D_k` shifts the generators up by one, from the other side**: `σ_b D_k = D_k σ_{b+1}`
for `b + 2 ≤ k`. -/
theorem twGen_mul_descWord (k b : ℕ) (hb : b + 2 ≤ k) :
    twGen h b * descWord (R := R) h k = descWord h k * twGen h (b + 1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [descWord_succ]
    rcases Nat.lt_or_ge (b + 2) (k + 1) with hlt | hge
    · rw [← mul_assoc, ← twGen_far h k b (by omega), mul_assoc, ih (by omega), ← mul_assoc]
    · obtain rfl : k = b + 1 := by omega
      have hc : twGen h (b + 1) * descWord (R := R) h b = descWord h b * twGen h (b + 1) :=
        twGen_comm_twWord_low h (b + 1) (List.range b).reverse (fun c hc => by
          simp only [List.mem_reverse, List.mem_range] at hc; omega)
      rw [descWord_succ]
      calc twGen h b * (twGen h (b + 1) * (twGen h b * descWord h b))
          = (twGen h b * twGen h (b + 1) * twGen h b) * descWord h b := by
            simp only [mul_assoc]
        _ = (twGen h (b + 1) * twGen h b * twGen h (b + 1)) * descWord h b := by
            rw [twGen_braid]
        _ = twGen h (b + 1) * (twGen h b * descWord h b) * twGen h (b + 1) := by
            simp only [mul_assoc]; rw [hc]

theorem twWord_mul_descWord (k : ℕ) (l : List ℕ) (hl : ∀ b ∈ l, b + 2 ≤ k) :
    twWord h l * descWord (R := R) h k = descWord h k * twWord h (l.map (· + 1)) := by
  induction l with
  | nil => simp [twWord]
  | cons b l ih =>
    have ih' := ih (fun c hc => hl c (List.mem_cons_of_mem _ hc))
    have e : ∀ m (l' : List ℕ), twWord (R := R) h (m :: l') = twGen h m * twWord h l' := by
      intro m l'; simp [twWord]
    rw [e, List.map_cons, e, mul_assoc, ih', ← mul_assoc,
      twGen_mul_descWord h k b (hl b (by simp)), mul_assoc]

theorem twH_mul_descWord (n : ℕ) {M : HeckeTower R h} (hM : M ∈ twH h n) :
    M * descWord h (n + 1) = descWord h (n + 1) * shift h 1 M := by
  have hW := twH_le_wordSpan h n hM
  clear hM
  induction hW using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, hl, rfl⟩ := hx
    rw [shift_twWord, twWord_mul_descWord h (n + 1) l (fun b hb => by
      have := hl b hb; omega)]
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul, hx, hy, map_add, mul_add]
  | smul r x _ hx => rw [smul_mul_assoc, hx, map_smul, mul_smul_comm]

/-- Peeling `σ_0` off the bottom: `D_{k+1} = D_k↑¹ σ_0`. -/
theorem descWord_succ_low (k : ℕ) :
    descWord (R := R) h (k + 1) = shift h 1 (descWord h k) * twGen h 0 := by
  induction k with
  | zero => simp [descWord, twWord]
  | succ k ih =>
    calc descWord (R := R) h (k + 1 + 1) = twGen h (k + 1) * descWord h (k + 1) :=
          descWord_succ h (k + 1)
      _ = twGen h (k + 1) * (shift h 1 (descWord h k) * twGen h 0) := by rw [ih]
      _ = shift h 1 (twGen h k * descWord h k) * twGen h 0 := by
          rw [map_mul, shift_twGen, mul_assoc]
      _ = shift h 1 (descWord h (k + 1)) * twGen h 0 := by rw [descWord_succ]

/-- `D_{n+1}⁻¹ σ_{n+1} D_{n+1} = D_{n+1}↑¹ σ_0 D_{n+1}⁻¹↑¹`: the strand passing under the
block, rewritten as a conjugate of `σ_0`. -/
theorem conj_form_under (n : ℕ) :
    descInv h (n + 1) * twGen h (n + 1) * descWord h (n + 1)
      = shift h 1 (descWord h (n + 1)) * twGen h 0 * shift h 1 (descInv (R := R) h (n + 1)) := by
  set D := descWord (R := R) h (n + 1)
  set Di := descInv (R := R) h (n + 1)
  set S := shift h 1 D
  set Si := shift h 1 Di
  have hSSi : S * Si = 1 := by rw [← map_mul, descWord_mul_inv, map_one]
  have hD2 : descWord (R := R) h (n + 2) = S * twGen h 0 := descWord_succ_low h (n + 1)
  have hA : D * descWord h (n + 2) = descWord h (n + 2) * S :=
    twH_mul_descWord h (n + 1) (descWord_mem h (n + 1))
  have hkey : twGen h (n + 1) * D * S = D * S * twGen h 0 := by
    calc twGen h (n + 1) * D * S = descWord h (n + 2) * S := by rw [descWord_succ]
      _ = D * descWord h (n + 2) := hA.symm
      _ = D * S * twGen h 0 := by rw [hD2, mul_assoc]
  calc Di * twGen h (n + 1) * D
      = Di * (twGen h (n + 1) * D * S) * Si := by
        rw [mul_assoc Di (twGen h (n + 1) * D * S) Si, mul_assoc (twGen h (n + 1) * D) S Si,
          hSSi, mul_one]
        simp only [mul_assoc]
    _ = (Di * D) * S * twGen h 0 * Si := by rw [hkey]; simp only [mul_assoc]
    _ = S * twGen h 0 * Si := by rw [descInv_mul, one_mul]

/-- **The under transport**: `Q = σ_0⁻¹ ⋯ σ_n⁻¹`; the strand passes under the block. -/
noncomputable def underTransport (n : ℕ) : GapTransport h n where
  Q := descInv h (n + 1)
  Qi := descWord h (n + 1)
  U := descInv h (n + 1)
  Ui := descWord h (n + 1)
  Q_mul := descInv_mul h (n + 1)
  Qi_mul := descWord_mul_inv h (n + 1)
  U_mul := descInv_mul h (n + 1)
  Ui_mul := descWord_mul_inv h (n + 1)
  Q_mem := descInv_mem h (n + 1)
  Qi_mem := descWord_mem h (n + 1)
  conj := conj_form_under h n
  slide := fun M hM => by
    calc descInv h (n + 1) * M
        = descInv h (n + 1) * (M * descWord h (n + 1)) * descInv h (n + 1) := by
          rw [mul_assoc, mul_assoc, descWord_mul_inv, mul_one]
      _ = shift h 1 M * descInv h (n + 1) := by
          rw [twH_mul_descWord h n hM, ← mul_assoc, descInv_mul, one_mul]
  slideU := fun M hM => by
    rw [mul_assoc, twH_mul_descWord h n hM, ← mul_assoc, descInv_mul, one_mul]

/-- **The Markov move, over-bonds**: a block crossed only by strands passing over it. -/
theorem towerTr_insHom_over_mul (p : ℕ) {n : ℕ} {M : HeckeTower R h} (hM : M ∈ twH h n)
    (Z : HeckeTower R h) :
    towerTr z h (insHom h (overTransport h n) p Z * shift h (p + 1) M)
      = towerTr z h Z * towerTr z h M :=
  towerTr_insHom_mul z h (overTransport h n) p hM Z

/-- **The Markov move, under-bonds**: a block crossed only by strands passing under it. -/
theorem towerTr_insHom_under_mul (p : ℕ) {n : ℕ} {M : HeckeTower R h} (hM : M ∈ twH h n)
    (Z : HeckeTower R h) :
    towerTr z h (insHom h (underTransport h n) p Z * shift h (p + 1) M)
      = towerTr z h Z * towerTr z h M :=
  towerTr_insHom_mul z h (underTransport h n) p hM Z

/-! #### The bond-word identity

A bond from nucleon `i` to nucleon `j` is a transport run `f(a) ⋯ f(a+L-1)`, a core `V` at
strand `a + L`, and the reverse run of inverse letters `g`. Opening a gap of `n + 1` strands
at a strand `p = a + j` inside the run turns the bond into the bond of length `L + n + 1`:
the transport simply runs on across the new strands. Over-bonds use `(f, g) = (σ, σ⁻¹)`,
under-bonds `(f, g) = (σ⁻¹, σ)`. -/

/-- `run f a k = f a · f (a+1) ⋯ f (a+k-1)`. -/
noncomputable def run (f : ℕ → HeckeTower R h) (a k : ℕ) : HeckeTower R h :=
  ((List.range k).map (fun i => f (a + i))).prod

/-- `runRev g a k = g (a+k-1) ⋯ g a`. -/
noncomputable def runRev (g : ℕ → HeckeTower R h) (a k : ℕ) : HeckeTower R h :=
  ((List.range k).reverse.map (fun i => g (a + i))).prod

/-- A bond: transport run, core `V` at strand `a + L`, reverse run. -/
noncomputable def bondWord (f g : ℕ → HeckeTower R h) (a L : ℕ) (V : HeckeTower R h) :
    HeckeTower R h :=
  run h f a L * shift h (a + L) V * runRev h g a L

theorem run_add (f : ℕ → HeckeTower R h) (a j k : ℕ) :
    run h f a (j + k) = run h f a j * run h f (a + j) k := by
  simp only [run, List.range_add, List.map_append, List.prod_append, List.map_map]
  simp [Function.comp_def, add_assoc]

theorem runRev_add (g : ℕ → HeckeTower R h) (a j k : ℕ) :
    runRev h g a (j + k) = runRev h g (a + j) k * runRev h g a j := by
  simp only [runRev, List.range_add, List.reverse_append, List.map_append, List.prod_append,
    List.map_reverse, List.map_map]
  simp [Function.comp_def, add_assoc]

theorem shift_run (f : ℕ → HeckeTower R h) (hf : ∀ s m, shift h s (f m) = f (m + s))
    (s a k : ℕ) : shift h s (run h f a k) = run h f (a + s) k := by
  simp only [run, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left (fun i _ => ?_)
  simp only [Function.comp, hf]
  congr 1
  omega

theorem shift_runRev (g : ℕ → HeckeTower R h) (hg : ∀ s m, shift h s (g m) = g (m + s))
    (s a k : ℕ) : shift h s (runRev h g a k) = runRev h g (a + s) k := by
  simp only [runRev, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left (fun i _ => ?_)
  simp only [Function.comp, hg]
  congr 1
  omega

theorem run_mem (f : ℕ → HeckeTower R h) (hf : ∀ m, f m ∈ twH h (m + 1)) (a k : ℕ) :
    run h f a k ∈ twH h (a + k) := by
  unfold run
  refine Subalgebra.list_prod_mem _ (fun x hx => ?_)
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  exact twH_mono h (by have := List.mem_range.mp hi; omega) (hf (a + i))

theorem runRev_mem (g : ℕ → HeckeTower R h) (hg : ∀ m, g m ∈ twH h (m + 1)) (a k : ℕ) :
    runRev h g a k ∈ twH h (a + k) := by
  unfold runRev
  refine Subalgebra.list_prod_mem _ (fun x hx => ?_)
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  exact twH_mono h (by have := List.mem_range.mp (List.mem_reverse.mp hi); omega) (hg (a + i))

/-- Everything at or above the gap is transported: `insHom (X↑ᵖ) = P · X↑ᵖ⁺ⁿ⁺¹ · P⁻¹`. -/
theorem insHom_shift (X : HeckeTower R h) :
    insHom h t p (shift h p X) = gapP h t p * shift h (p + n + 1) X * gapPi h t p := by
  have hX := mem_allWords h X
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, rfl⟩ := hx
    induction l with
    | nil => simp [twWord, gapP_mul_inv]
    | cons b l ih =>
      have e : twWord (R := R) h (b :: l) = twGen h b * twWord h l := by simp [twWord]
      rw [e, map_mul, map_mul, ih, map_mul, shift_twGen, insHom_twGen,
        insGen_of_ge h t p (by omega), shift_twGen, conjP_mul,
        show b + p + n + 1 = b + (p + n + 1) by omega]
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, map_add, mul_add, add_mul]
  | smul r x _ hx => rw [map_smul, map_smul, hx, map_smul, mul_smul_comm, smul_mul_assoc]

/-- **The bond-word identity, any transport**: a bond whose run crosses the gap at
`p = a + j` maps to the same run, then the transport across the gap, then the rest. -/
theorem insHom_split_bond (f g : ℕ → HeckeTower R h) (hf : ∀ m, f m ∈ twH h (m + 1))
    (hg : ∀ m, g m ∈ twH h (m + 1)) (a j : ℕ) (hp : a + j = p) (Y : HeckeTower R h) :
    insHom h t p (run h f a j * shift h p Y * runRev h g a j)
      = run h f a j * shift h p (t.Q * shift h (n + 1) Y * t.Qi) * runRev h g a j := by
  have h1 : insHom h t p (run h f a j) = run h f a j :=
    insHom_of_mem h t p (hp ▸ run_mem h f hf a j)
  have h2 : insHom h t p (runRev h g a j) = runRev h g a j :=
    insHom_of_mem h t p (hp ▸ runRev_mem h g hg a j)
  rw [map_mul, map_mul, h1, h2, insHom_shift, gapP, gapPi]
  simp only [map_mul, shift_shift]
  rw [show n + 1 + p = p + n + 1 by omega]

/-- A bond of length `j + k` is its first `j` letters around a shifted bond of length `k`. -/
theorem bondWord_split (f g : ℕ → HeckeTower R h) (hf : ∀ s m, shift h s (f m) = f (m + s))
    (hg : ∀ s m, shift h s (g m) = g (m + s)) (a j k : ℕ) (V : HeckeTower R h) :
    bondWord h f g a (j + k) V
      = run h f a j * shift h (a + j) (bondWord h f g 0 k V) * runRev h g a j := by
  simp only [bondWord, map_mul, shift_run h f hf, shift_runRev h g hg, shift_shift, zero_add,
    run_add, runRev_add]
  rw [show k + (a + j) = a + (j + k) by omega]
  simp only [mul_assoc]

theorem shift_twGenInv' (s m : ℕ) : shift h s (twGenInv h m) = twGenInv h (m + s) :=
  shift_twGenInv h s m

theorem shift_twGen' (s m : ℕ) : shift h s (twGen h m) = twGen h (m + s) := shift_twGen h s m

/-- **The over-bond identity**: opening a gap of `n + 1` strands at `p = a + j` inside an
over-bond of length `j + k` gives the over-bond of length `j + (n + 1) + k`. -/
theorem insHom_overBond (a j k : ℕ) (V : HeckeTower R h) :
    insHom h (overTransport h n) (a + j) (bondWord h (twGen h) (twGenInv h) a (j + k) V)
      = bondWord h (twGen h) (twGenInv h) a (j + (n + 1) + k) V := by
  rw [show j + (n + 1) + k = j + (n + 1 + k) by omega, bondWord_split h _ _ (shift_twGen' h) (shift_twGenInv' h) a j k,
    bondWord_split h _ _ (shift_twGen' h) (shift_twGenInv' h) a j (n + 1 + k),
    insHom_split_bond h (overTransport h n) (a + j) _ _ (twGen_mem h) (twGenInv_mem h) a j rfl]
  congr 3
  have hQ : rangeWord (R := R) h (n + 1) = run h (twGen h) 0 (n + 1) := by
    simp [rangeWord, run, twWord]
  have hQi : rangeWordInv (R := R) h (n + 1) = runRev h (twGenInv h) 0 (n + 1) := by
    simp [rangeWordInv, runRev]
  show rangeWord h (n + 1) * _ * rangeWordInv h (n + 1) = _
  rw [hQ, hQi, bondWord, bondWord, map_mul, map_mul, shift_run h _ (shift_twGen' h),
    shift_runRev h _ (shift_twGenInv' h), shift_shift, run_add h _ 0 (n + 1) k,
    runRev_add h _ 0 (n + 1) k]
  rw [show 0 + k + (n + 1) = 0 + (n + 1 + k) by omega]
  simp only [mul_assoc]

/-- **The under-bond identity**: the same with `(σ⁻¹, σ)` and the under transport. -/
theorem insHom_underBond (a j k : ℕ) (V : HeckeTower R h) :
    insHom h (underTransport h n) (a + j) (bondWord h (twGenInv h) (twGen h) a (j + k) V)
      = bondWord h (twGenInv h) (twGen h) a (j + (n + 1) + k) V := by
  rw [show j + (n + 1) + k = j + (n + 1 + k) by omega, bondWord_split h _ _ (shift_twGenInv' h) (shift_twGen' h) a j k,
    bondWord_split h _ _ (shift_twGenInv' h) (shift_twGen' h) a j (n + 1 + k),
    insHom_split_bond h (underTransport h n) (a + j) _ _ (twGenInv_mem h) (twGen_mem h) a j rfl]
  congr 3
  have hQ : descInv (R := R) h (n + 1) = run h (twGenInv h) 0 (n + 1) := by
    simp [descInv, run]
  have hQi : descWord (R := R) h (n + 1) = runRev h (twGen h) 0 (n + 1) := by
    simp [descWord, runRev, twWord]
  show descInv h (n + 1) * _ * descWord h (n + 1) = _
  rw [hQ, hQi, bondWord, bondWord, map_mul, map_mul, shift_run h _ (shift_twGenInv' h),
    shift_runRev h _ (shift_twGen' h), shift_shift, run_add h _ 0 (n + 1) k,
    runRev_add h _ 0 (n + 1) k]
  rw [show 0 + k + (n + 1) = 0 + (n + 1 + k) by omega]
  simp only [mul_assoc]

/-- **An over-bond across an untouched block factors the trace**: the long over-bond times the
block in its gap has trace `tr(short bond) · tr(block)`. Products of bonds and blocks factor the
same way, because `insHom` is multiplicative. -/
theorem towerTr_overBond_block (a j k : ℕ) (V : HeckeTower R h) {M : HeckeTower R h}
    (hM : M ∈ twH h n) :
    towerTr z h (bondWord h (twGen h) (twGenInv h) a (j + (n + 1) + k) V * shift h (a + j + 1) M)
      = towerTr z h (bondWord h (twGen h) (twGenInv h) a (j + k) V) * towerTr z h M := by
  rw [← insHom_overBond]
  exact towerTr_insHom_mul z h (overTransport h n) (a + j) hM _

/-- The same for an under-bond. -/
theorem towerTr_underBond_block (a j k : ℕ) (V : HeckeTower R h) {M : HeckeTower R h}
    (hM : M ∈ twH h n) :
    towerTr z h (bondWord h (twGenInv h) (twGen h) a (j + (n + 1) + k) V * shift h (a + j + 1) M)
      = towerTr z h (bondWord h (twGenInv h) (twGen h) a (j + k) V) * towerTr z h M := by
  rw [← insHom_underBond]
  exact towerTr_insHom_mul z h (underTransport h n) (a + j) hM _

end GapMap

end QOU.SequentialCapture

/-! ### The statement of `prop:sequential-capture-variance-factor`, in one declaration -/

namespace QOU.SequentialCapture

open QOU.BraidKnot QOU.BraidKnot.HeckeFunctional QOU.MathlibExt.HeckeTowerWitness

/-- **`prop:sequential-capture-variance-factor`, items 1–3.**  Over any commutative
ring, for the Markov trace `towerTr z h` on the Hecke tower:
(1) `tr(σᵢσᵢ) − tr(σᵢ)² = 1 + h z − z²` for every generator;
(2) if `z² = h z + 1`, the trace is multiplicative;
(3) if `z² = h z + 1`, then `tr(Y g₁⋯gₖ) · tr(Y)^(k−1) = ∏ᵢ tr(Y gᵢ)` for every `Y`
and every nonempty list of insertions `g₁, …, gₖ`. -/
theorem sequential_capture_variance_factor {R : Type*} [CommRing R] (z h : R) :
    (∀ i : ℕ, towerTr z h (twGen h i * twGen h i) - towerTr z h (twGen h i) ^ 2
        = 1 + h * z - z ^ 2) ∧
    (z ^ 2 = h * z + 1 → ∀ X Y : HeckeTower R h,
        towerTr z h (X * Y) = towerTr z h X * towerTr z h Y) ∧
    (z ^ 2 = h * z + 1 → ∀ (Y g : HeckeTower R h) (gs : List (HeckeTower R h)),
        capture z h Y (g :: gs) * towerTr z h Y ^ gs.length
          = ((g :: gs).map (fun x => towerTr z h (Y * x))).prod) :=
  ⟨towerTr_sq_sub_sq z h, fun hz => towerTr_mul_of_variance_zero z h hz,
    fun hz => productDefect_eq_zero_of_variance_zero z h hz⟩

/-! ### The variance divides the defect

Modulo `V = 1 + h z - z²` the equation `z² = h z + 1` holds, so modulo `V` the trace is a character
and the product rule is exact. Hence `V` divides every defect, over every commutative ring. -/

section Divides

variable {R : Type*} [CommRing R] (z h : R)

/-- Modulo `1 + h z - z²`, the trace of every word is `z ^ length`. -/
theorem mk_G_eq_pow (l : List ℕ) :
    Ideal.Quotient.mk (Ideal.span {1 + h * z - z ^ 2}) (G z h l) =
      Ideal.Quotient.mk (Ideal.span {1 + h * z - z ^ 2}) z ^ l.length := by
  set π := Ideal.Quotient.mk (Ideal.span {1 + h * z - z ^ 2})
  have hv : π z ^ 2 = π h * π z + 1 := by
    have : π (1 + h * z - z ^ 2) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span rfl)
    rw [map_sub, map_add, map_one, map_mul, map_pow, sub_eq_zero] at this
    exact this.symm.trans (add_comm _ _)
  have t := trWord_isMarkovTrace z h
  have hs : Supp (l.sum + 1) (zw l) := supp_zw fun _ ha => lt_sum_succ ha
  have hm : IsMarkovTrace (fun n (w : List ℤ) => π (trWord z h n w))
      (fun β j => β.map (· + Int.ofNat j)) (π z) (π h) :=
    { strip := fun n w hw => by rw [t.strip n w hw, map_mul]
      cyclic := fun n u v hu hv => congrArg π (t.cyclic n u v hu hv)
      embed_disjoint := fun _ _ => rfl
      normalised := fun n => by rw [t.normalised n, map_one]
      stable := fun n w hw => congrArg π (t.stable n w hw)
      hecke := fun n u v i hw => by rw [t.hecke n u v i hw, map_add, map_mul]
      braid := fun n u v i hw => congrArg π (t.braid n u v i hw)
      far_comm := fun n u v i j hij hw => congrArg π (t.far_comm n u v i j hij hw) }
  have := markovTrace_unique hm (pow_length_isMarkovTrace (π z) (π h) hv) (l.sum + 1) (zw l) hs
  simpa [G, zw] using this

/-- **The variance divides the defect of multiplicativity**: `1 + h z - z²` divides
`tr(X Y) - tr(X) tr(Y)`, for all `X`, `Y`, over every commutative ring. -/
theorem variance_dvd_mul_sub (X Y : HeckeTower R h) :
    1 + h * z - z ^ 2 ∣ towerTr z h (X * Y) - towerTr z h X * towerTr z h Y := by
  rw [← Ideal.mem_span_singleton]
  have hX := mem_allWords h X
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨l, rfl⟩ := hx
    have hY := mem_allWords h Y
    induction hY using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨l', rfl⟩ := hy
      rw [← twWord_append, towerTr_twWord, towerTr_twWord, towerTr_twWord,
        ← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_mul, mk_G_eq_pow, mk_G_eq_pow, mk_G_eq_pow,
        List.length_append, pow_add, sub_self]
    | zero => simp
    | add a b _ _ ha hb =>
      have := add_mem ha hb
      rw [mul_add, map_add, map_add, mul_add, add_sub_add_comm]; exact this
    | smul r a _ ha =>
      have := Ideal.mul_mem_left _ r ha
      rw [mul_smul_comm, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_left_comm, ← mul_sub]
      exact this
  | zero => simp
  | add a b _ _ ha hb =>
    have := add_mem ha hb
    rw [add_mul, map_add, map_add, add_mul, add_sub_add_comm]; exact this
  | smul r a _ ha =>
    have := Ideal.mul_mem_left _ r ha
    rw [smul_mul_assoc, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_assoc, ← mul_sub]
    exact this

/-- **The variance divides every product-rule defect**: `1 + h z - z²` divides
`tr(Y g₁⋯gₖ) tr(Y)^(k-1) - ∏ tr(Y gᵢ)`, over every commutative ring. -/
theorem variance_dvd_productDefect (Y g : HeckeTower R h) (gs : List (HeckeTower R h)) :
    1 + h * z - z ^ 2 ∣ capture z h Y (g :: gs) * towerTr z h Y ^ gs.length
      - ((g :: gs).map (fun x => towerTr z h (Y * x))).prod := by
  set π := Ideal.Quotient.mk (Ideal.span {1 + h * z - z ^ 2})
  have mul : ∀ X Y, π (towerTr z h (X * Y)) = π (towerTr z h X) * π (towerTr z h Y) := fun X Y => by
    rw [← map_mul, ← sub_eq_zero, ← map_sub]
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton.2 (variance_dvd_mul_sub z h X Y))
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]
  change π _ = π _
  induction gs generalizing g with
  | nil => simp [capture]
  | cons g' gs ih =>
    have e := ih g'
    simp only [capture, List.prod_cons, List.map_cons, List.length_cons, mul, map_mul, map_pow]
      at e ⊢
    linear_combination (π (towerTr z h Y) * π (towerTr z h g)) * e

end Divides

/-- **`prop:sequential-capture-variance-factor`**, every item: the variance of a generator, the trace
as a character where the variance is zero, the product rule there, and the divisibility of every
defect by the variance. -/
theorem sequential_capture_every_item {R : Type*} [CommRing R] (z h : R) :
    (∀ i : ℕ, towerTr z h (twGen h i * twGen h i) - towerTr z h (twGen h i) ^ 2
        = 1 + h * z - z ^ 2) ∧
    (z ^ 2 = h * z + 1 ↔ ∀ X Y : HeckeTower R h,
        towerTr z h (X * Y) = towerTr z h X * towerTr z h Y) ∧
    (z ^ 2 = h * z + 1 → ∀ (Y g : HeckeTower R h) (gs : List (HeckeTower R h)),
        capture z h Y (g :: gs) * towerTr z h Y ^ gs.length
          = ((g :: gs).map (fun x => towerTr z h (Y * x))).prod) ∧
    ((∀ X Y : HeckeTower R h,
        1 + h * z - z ^ 2 ∣ towerTr z h (X * Y) - towerTr z h X * towerTr z h Y) ∧
      ∀ (Y g : HeckeTower R h) (gs : List (HeckeTower R h)),
        1 + h * z - z ^ 2 ∣ capture z h Y (g :: gs) * towerTr z h Y ^ gs.length
          - ((g :: gs).map (fun x => towerTr z h (Y * x))).prod) ∧
    ∀ q p : R, q * p = 1 → h = q - p → ∀ u : R, u * (q ^ 2 + 1) = 1 → z = q ^ 3 * u →
      1 + h * z - z ^ 2 = (q ^ 4 + q ^ 2 + 1) * u ^ 2 := by
  refine ⟨towerTr_sq_sub_sq z h, ⟨fun hz => towerTr_mul_of_variance_zero z h hz, fun H => ?_⟩,
    fun hz => productDefect_eq_zero_of_variance_zero z h hz,
    ⟨variance_dvd_mul_sub z h, variance_dvd_productDefect z h⟩, ?_⟩
  · have h1 := towerTr_sq_sub_sq z h 0
    rw [H, sq, sub_self] at h1
    linear_combination h1
  · rintro q p hqp rfl u hu rfl
    have e : p * q ^ 3 = q ^ 2 := by linear_combination q ^ 2 * hqp
    linear_combination (-(u * (q ^ 2 + 1) + 1) - (q ^ 4 - q ^ 2) * u) * hu - u * e

end QOU.SequentialCapture
