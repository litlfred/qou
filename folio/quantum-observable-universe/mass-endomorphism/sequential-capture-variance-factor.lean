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

end QOU.SequentialCapture
