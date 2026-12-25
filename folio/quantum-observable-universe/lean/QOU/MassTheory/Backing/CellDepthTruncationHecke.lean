import BraidKnotOctonion.HeckeWedderburnGeneral
import HeckeTemperleyLieb.SytRowSuperstandard
import QOU.MassTheory.Backing.PauliFactorWedderburn
import QOU.StandardModel.OpenStrandTraceUniqueness

/-!
# Backing for `prop:cell-depth-truncation`, items 1–4, on the Hecke algebra itself

`A = H_{m+1}(q)` is the Hecke algebra `Hecke R q qi m` over a commutative ring `R`, split by the
ring Wedderburn isomorphism `heckeWedderburnOf : A ≃ ∏_{λ ⊢ m+1} M_{d_λ}(R)`. From it:

* `blockIdem λ` is the central idempotent `e_λ`, the preimage of the identity of block `λ`;
* `blockChar λ x = χ_λ(x)` is the trace of `x` on block `λ`;
* `aFun λ = Σ_i C(λ_i, 2)` is the GB-depth, Lusztig's `a`-function in the labelling where `(n)`
  is the index representation;
* `depthIdem k = E_k` is the sum of the `e_λ` of depth `k`, and
  `kStar x = k⋆(x) = max {a(λ) : χ_λ(x) ≠ 0}` (`0` when there is no such `λ`).

The input is that a trace sees a block only through its character: `trace_blockIdem_mul` says
`τ(e_λ x) = y_λ χ_λ(x)` for a scalar `y_λ` that depends on `τ` and `λ` alone, because a trace on a
full matrix algebra is a multiple of the matrix trace. A trace is an additive map `τ : A → R` with
`τ(c x) = c τ(x)` and `τ(xy) = τ(yx)`. Items 1–3 follow. For item 4, block `(n)`
has dimension one (`subsingleton_syt_oneRow`: a one-row shape has a single standard tableau), so
`x ↦ χ_{(n)}(x)` is multiplicative and sends units to units. Every braid word is a unit of `A`,
hence `(n)` lies in its support, and `(n)` has the largest depth, `C(n, 2)`.

The hypotheses on `q` hold at every nonzero `q` that is not a root of unity in a field of
characteristic zero: `GenericParameter.notRootOfUnity_iff_genericUnits` gives `GenericUnits q`, and
`contentPowSum_separates` gives the separation `hsep`.

No Kazhdan–Lusztig cell theory is used: `a` enters only as the function `λ ↦ Σ_i C(λ_i, 2)`.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/cell-depth-truncation.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.CellDepthTruncationHecke

open QOU.SchurWeyl QOU.Mathlib
open TableauCells SeminormalRep
open QOU.MassTheory.Backing.PauliFactorWedderburn (gen genInv wordVal gen_mul_genInv
  genInv_mul_gen)

/-! ### The depth function -/

/-- `a(λ) = Σ_i C(λ_i, 2)`. -/
def aFun {n : ℕ} (lam : Partition n) : ℕ := (lam.parts.map (fun p => p.choose 2)).sum

theorem choose_two_add_le (a b : ℕ) : a.choose 2 + b.choose 2 ≤ (a + b).choose 2 := by
  have hs : ∀ k : ℕ, (k + 1).choose 2 = k + k.choose 2 := fun k => by
    rw [Nat.choose_succ_succ' k 1, Nat.choose_one_right]
  induction b with
  | zero => simp
  | succ b ih =>
      rw [hs b, ← Nat.add_assoc a b 1, hs (a + b)]
      omega

theorem sum_choose_two_le (s : Multiset ℕ) :
    (s.map (fun p => p.choose 2)).sum ≤ s.sum.choose 2 := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
      rw [Multiset.map_cons, Multiset.sum_cons, Multiset.sum_cons]
      exact (Nat.add_le_add_left ih _).trans (choose_two_add_le a s.sum)

/-- `a(λ) ≤ C(n, 2)` for every `λ ⊢ n`. -/
theorem aFun_le {n : ℕ} (lam : Partition n) : aFun lam ≤ n.choose 2 := by
  have h := sum_choose_two_le lam.parts
  rwa [lam.parts_sum] at h

/-- The one-row partition `(n)`. -/
def oneRow (m : ℕ) : Partition (m + 1) := Nat.Partition.indiscrete (m + 1)

theorem oneRow_parts (m : ℕ) : (oneRow m).parts = {m + 1} :=
  Nat.Partition.indiscrete_parts (Nat.succ_ne_zero m)

/-- `a((n)) = C(n, 2)`. -/
theorem aFun_oneRow (m : ℕ) : aFun (oneRow m) = (m + 1).choose 2 := by
  rw [aFun, oneRow_parts, Multiset.map_singleton, Multiset.sum_singleton]

/-! ### The one-row block has dimension one -/

theorem mem_shape_oneRow {m i j : ℕ} :
    (i, j) ∈ partitionShape (oneRow m) ↔ i = 0 ∧ j < m + 1 := by
  rw [partitionShape, YoungDiagram.mem_ofRowLens]
  simp only [oneRow_parts, Multiset.sort_singleton]
  constructor
  · rintro ⟨hi, hj⟩
    have h0 : i = 0 := by simpa using hi
    subst h0
    exact ⟨rfl, by simpa using hj⟩
  · rintro ⟨rfl, hj⟩
    exact ⟨by simp, by simpa using hj⟩

theorem entry_oneRow {m : ℕ} (T : StandardYoungTableau (partitionShape (oneRow m))) :
    ∀ j, j < m + 1 → T.entry 0 j = j + 1 := by
  have hcard := partitionShape_card (oneRow m)
  have hmem : ∀ {j}, j < m + 1 → (0, j) ∈ partitionShape (oneRow m) := fun h =>
    mem_shape_oneRow.mpr ⟨rfl, h⟩
  have hrange : ∀ {j}, j < m + 1 → 1 ≤ T.entry 0 j ∧ T.entry 0 j ≤ m + 1 := fun {j} h => by
    have := T.mapsTo_cells (StandardYoungTableau.mem_coe_cells (hmem h))
    rw [hcard] at this
    exact this
  have hlow : ∀ j, j < m + 1 → j + 1 ≤ T.entry 0 j := by
    intro j
    induction j with
    | zero => intro h; exact (hrange h).1
    | succ j ih =>
        intro h
        have h1 := ih (by omega)
        have h2 := T.row_strict (Nat.lt_add_one j) (hmem h)
        omega
  have hhigh : ∀ d j, j + d = m → T.entry 0 j ≤ j + 1 := by
    intro d
    induction d with
    | zero => intro j hj; have := (hrange (j := j) (by omega)).2; omega
    | succ d ih =>
        intro j hj
        have h1 := ih (j + 1) (by omega)
        have h2 := T.row_strict (Nat.lt_add_one j) (hmem (j := j + 1) (by omega))
        omega
  intro j hj
  exact le_antisymm (hhigh (m - j) j (by omega)) (hlow j hj)

/-- A one-row shape has a single standard tableau. -/
theorem subsingleton_syt_oneRow (m : ℕ) :
    Subsingleton (StandardYoungTableau (partitionShape (oneRow m))) := by
  refine ⟨fun T S => StandardYoungTableau.encode_injective (funext fun c => Fin.ext ?_)⟩
  obtain ⟨⟨i, j⟩, hc⟩ := c
  obtain ⟨rfl, hj⟩ := mem_shape_oneRow.mp ((YoungDiagram.mem_cells _).mp hc)
  show T.entry 0 j = S.entry 0 j
  rw [entry_oneRow T j hj, entry_oneRow S j hj]

/-! ### Blocks, characters and depth strata of `H_{m+1}(q)` -/

variable {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
  (hq2 : GenericParameter.GenericUnits q) (m : ℕ)

/-- `χ_λ(x)`, the character of block `λ`. -/
noncomputable def blockChar (lam : Partition (m + 1)) (x : Hecke R q qi m) : R :=
  (heckeProductOf q qi hqi hq2 m x lam).trace

/-- `k⋆(x)`, the largest depth of a block on which `x` has nonzero character. -/
noncomputable def kStar [DecidableEq R] (x : Hecke R q qi m) : ℕ :=
  (Finset.univ.filter (fun lam => blockChar q qi hqi hq2 m lam x ≠ 0)).sup aFun

/-- **Item 4, on units.** If `x` is a unit of `H_n(q)` then `k⋆(x) = C(n, 2)`. -/
theorem kStar_eq_of_isUnit [DecidableEq R] [Nontrivial R] {x : Hecke R q qi m} (hx : IsUnit x) :
    kStar q qi hqi hq2 m x = (m + 1).choose 2 := by
  haveI := subsingleton_syt_oneRow m
  obtain ⟨T⟩ : Nonempty (StandardYoungTableau (partitionShape (oneRow m))) := inferInstance
  have hsum : ∀ g : StandardYoungTableau (partitionShape (oneRow m)) → R, ∑ S, g S = g T :=
    fun g => Fintype.sum_eq_single T fun S hS => absurd (Subsingleton.elim S T) hS
  have hentry : ∀ z, blockChar q qi hqi hq2 m (oneRow m) z
      = heckeProductOf q qi hqi hq2 m z (oneRow m) T T := fun z =>
    hsum fun S => heckeProductOf q qi hqi hq2 m z (oneRow m) S S
  have hχ : IsUnit (blockChar q qi hqi hq2 m (oneRow m) x) := by
    obtain ⟨y, hxy, -⟩ := isUnit_iff_exists.mp hx
    refine IsUnit.of_mul_eq_one (a := _) (blockChar q qi hqi hq2 m (oneRow m) y) ?_
    have hmul : heckeProductOf q qi hqi hq2 m (x * y) (oneRow m) T T
        = heckeProductOf q qi hqi hq2 m x (oneRow m) T T
          * heckeProductOf q qi hqi hq2 m y (oneRow m) T T := by
      rw [map_mul]
      exact hsum fun S => heckeProductOf q qi hqi hq2 m x (oneRow m) T S
        * heckeProductOf q qi hqi hq2 m y (oneRow m) S T
    rw [hentry, hentry, ← hmul, hxy, map_one]
    exact if_pos rfl
  refine le_antisymm (Finset.sup_le fun lam _ => aFun_le lam) ?_
  rw [← aFun_oneRow m]
  exact Finset.le_sup (f := aFun)
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hχ.ne_zero⟩)

include hqi in
/-- Every braid word is a unit of `H_n(q)`. -/
theorem isUnit_wordVal : ∀ w : List (Fin m × Bool), IsUnit (wordVal (q := q) (q' := qi) w)
  | [] => isUnit_one
  | (i, true) :: w =>
      (isUnit_iff_exists.mpr ⟨_, gen_mul_genInv hqi i, genInv_mul_gen hqi i⟩).mul
        (isUnit_wordVal w)
  | (i, false) :: w =>
      (isUnit_iff_exists.mpr ⟨_, genInv_mul_gen hqi i, gen_mul_genInv hqi i⟩).mul
        (isUnit_wordVal w)

variable (hsep : ∀ lam lam' : Partition (m + 1), lam ≠ lam' →
  ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k))

/-- `e_λ`, the central idempotent of block `λ`. -/
noncomputable def blockIdem (lam : Partition (m + 1)) : Hecke R q qi m :=
  (heckeWedderburnOf q qi hqi hq2 m hsep).symm (Pi.single lam 1)

/-- `E_k`, the sum of the block idempotents of depth `k`. -/
noncomputable def depthIdem (k : ℕ) : Hecke R q qi m :=
  ∑ lam ∈ Finset.univ.filter (fun lam => aFun lam = k), blockIdem q qi hqi hq2 m hsep lam

/-- The block idempotents add up to `1`. -/
theorem sum_blockIdem : ∑ lam, blockIdem q qi hqi hq2 m hsep lam = 1 := by
  simp only [blockIdem]
  rw [← map_sum, Finset.univ_sum_single (fun _ => 1)]
  exact map_one _

/-- **A trace sees a block only through its character**: `τ(e_λ x) = y_λ χ_λ(x)`. -/
theorem trace_blockIdem_mul (τ : Hecke R q qi m →+ R)
    (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (lam : Partition (m + 1)) :
    ∃ y : R, ∀ x, τ (blockIdem q qi hqi hq2 m hsep lam * x)
      = y * blockChar q qi hqi hq2 m lam x := by
  set e := heckeWedderburnOf q qi hqi hq2 m hsep with he
  obtain ⟨T⟩ : Nonempty (StandardYoungTableau (partitionShape lam)) := inferInstance
  have key := QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace
    { toFun := fun M => τ (e.symm (Pi.single lam M))
      map_add' := fun M N => by rw [Pi.single_add, map_add, map_add]
      map_smul' := fun c M => by rw [Pi.single_smul, map_smul, hsmul]; rfl }
    (fun M N => by
      show τ (e.symm (Pi.single lam (M * N))) = τ (e.symm (Pi.single lam (N * M)))
      rw [Pi.single_mul, Pi.single_mul, map_mul e.symm, map_mul e.symm, hτ]) T
  obtain ⟨y, hy⟩ : ∃ y, ∀ M, τ (e.symm (Pi.single lam M)) = y * M.trace := ⟨_, key⟩
  refine ⟨y, fun x => ?_⟩
  have hx : blockIdem q qi hqi hq2 m hsep lam * x = e.symm (Pi.single lam (e x lam)) := by
    apply e.injective
    rw [map_mul, AlgEquiv.apply_symm_apply, blockIdem, AlgEquiv.apply_symm_apply]
    funext mu
    by_cases h : mu = lam
    · subst h; simp
    · simp [Pi.single_eq_of_ne h]
  rw [hx]
  exact hy (e x lam)

variable [DecidableEq R]

/-- **Item 1.** `τ(E_k x) = 0` for every `k > k⋆(x)`. -/
theorem depth_part_eq_zero (τ : Hecke R q qi m →+ R)
    (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (x : Hecke R q qi m) {k : ℕ} (hk : kStar q qi hqi hq2 m x < k) :
    τ (depthIdem q qi hqi hq2 m hsep k * x) = 0 := by
  rw [depthIdem, Finset.sum_mul, map_sum]
  refine Finset.sum_eq_zero fun lam hlam => ?_
  obtain ⟨y, hy⟩ := trace_blockIdem_mul q qi hqi hq2 m hsep τ hsmul hτ lam
  rw [hy]
  by_cases h : blockChar q qi hqi hq2 m lam x = 0
  · rw [h, mul_zero]
  · have h1 : aFun lam ≤ kStar q qi hqi hq2 m x :=
      Finset.le_sup (f := aFun) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
    have h2 := (Finset.mem_filter.mp hlam).2
    omega

/-- **Item 2.** A weighted sum of depth parts is unchanged by raising the cut-off above
`k⋆(x)`. -/
theorem depth_sum_stable (τ : Hecke R q qi m →+ R)
    (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (x : Hecke R q qi m) (α : ℕ → R) {K : ℕ} (hK : kStar q qi hqi hq2 m x ≤ K) :
    ∑ k ∈ Finset.range (K + 1), α k * τ (depthIdem q qi hqi hq2 m hsep k * x)
      = ∑ k ∈ Finset.range (kStar q qi hqi hq2 m x + 1),
          α k * τ (depthIdem q qi hqi hq2 m hsep k * x) := by
  refine (Finset.sum_subset (Finset.range_mono (by omega)) fun k _ hk => ?_).symm
  rw [depth_part_eq_zero q qi hqi hq2 m hsep τ hsmul hτ x (by simpa using hk), mul_zero]

/-- **Item 3.** The depth parts up to `k⋆(x)` add up to `τ(x)`. -/
theorem depth_sum_eq_trace (τ : Hecke R q qi m →+ R)
    (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (x : Hecke R q qi m) :
    ∑ k ∈ Finset.range (kStar q qi hqi hq2 m x + 1), τ (depthIdem q qi hqi hq2 m hsep k * x)
      = τ x := by
  have hle : kStar q qi hqi hq2 m x ≤ (m + 1).choose 2 := Finset.sup_le fun lam _ => aFun_le lam
  have h2 := depth_sum_stable q qi hqi hq2 m hsep τ hsmul hτ x (fun _ => 1) hle
  simp only [one_mul] at h2
  rw [← h2, ← map_sum, ← Finset.sum_mul]
  have hE : ∑ k ∈ Finset.range ((m + 1).choose 2 + 1), depthIdem q qi hqi hq2 m hsep k = 1 := by
    simp only [depthIdem]
    rw [Finset.sum_fiberwise_of_maps_to
      (fun lam _ => Finset.mem_range.mpr (Nat.lt_succ_of_le (aFun_le lam))),
      sum_blockIdem]
  rw [hE, one_mul]

/-- **`prop:cell-depth-truncation`, items 1–4, on `H_n(q)`, `n = m + 1`.** For every trace `τ`,
every `x` and all weights `α`: the depth-`k` part `τ(E_k x)` vanishes for `k > k⋆(x)`; weighted
sums of depth parts are constant from the cut-off `k⋆(x)` on; with unit weights they give `τ(x)`;
and on the image of a braid word (in particular on `T_w`, a positive word)
`k⋆ = C(n, 2)`. -/
theorem cell_depth_truncation_hecke [Nontrivial R] (τ : Hecke R q qi m →+ R)
    (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x : Hecke R q qi m) (α : ℕ → R) :
    (∀ k, kStar q qi hqi hq2 m x < k → τ (depthIdem q qi hqi hq2 m hsep k * x) = 0) ∧
    (∀ K, kStar q qi hqi hq2 m x ≤ K →
      ∑ k ∈ Finset.range (K + 1), α k * τ (depthIdem q qi hqi hq2 m hsep k * x)
        = ∑ k ∈ Finset.range (kStar q qi hqi hq2 m x + 1),
            α k * τ (depthIdem q qi hqi hq2 m hsep k * x)) ∧
    ∑ k ∈ Finset.range (kStar q qi hqi hq2 m x + 1), τ (depthIdem q qi hqi hq2 m hsep k * x)
      = τ x ∧
    ∀ w : List (Fin m × Bool),
      kStar q qi hqi hq2 m (wordVal (q := q) (q' := qi) w) = (m + 1).choose 2 :=
  ⟨fun _ hk => depth_part_eq_zero q qi hqi hq2 m hsep τ hsmul hτ x hk,
    fun _ hK => depth_sum_stable q qi hqi hq2 m hsep τ hsmul hτ x α hK,
    depth_sum_eq_trace q qi hqi hq2 m hsep τ hsmul hτ x,
    fun w => kStar_eq_of_isUnit q qi hqi hq2 m (isUnit_wordVal q qi hqi m w)⟩

end QOU.MassTheory.Backing.CellDepthTruncationHecke
