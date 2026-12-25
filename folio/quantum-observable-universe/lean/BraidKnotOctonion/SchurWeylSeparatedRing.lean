import BraidKnotOctonion.HeckeSplittingUniform
import BraidKnotOctonion.QuantumGLNotRootOfUnity

/-!
# Quantum Schur–Weyl blocks over a commutative ring

`R` is a commutative ring and `q` a unit such that `1 + q² + ⋯ + q^{2(k-1)}` is a unit for
`2 ≤ k ≤ m + 1` (`QIntUnits q (m + 1)`). At `q = 1` this says that `(m + 1)!` is a unit, and `H`
is the group algebra of the symmetric group. Over a field of characteristic `0` it holds for every
`m` when `q² = 1` or `q` is not a root of unity. The seminormal splitting `H_{m+1}(q) ≅ ∏_λ
End(V_λ)` (`splitting`) then acts on `(R^d)^{⊗(m+1)}`.

* `block h lam`: the image of the central idempotent of `λ`. `sum_block`: each tensor is the sum of
  its components in the blocks.
* `block_eq_range`: `block h lam ≅ M_λ ⊗ S_λ`, as the space of functions from the standard tableaux
  of shape `λ` to the multiplicity space `M_λ`; `H_{m+1}(q)` acts on the tableaux by the seminormal
  form and trivially on `M_λ` (`Module.SplitIsotypic.rep_isotypicEquiv`).
* `block_eq_bot`: the block of `λ` is zero when `λ` has more than `d` rows.

For `block_eq_bot`, evaluate the translates `E_{T b} x` at a weakly decreasing word `w`. Suppose
that `w` has the same letter at `a` and `a + 1`, and that `a + 1` is not in a later column of `T`
than `a`. Then `σ_a` multiplies the coefficient by `q`, and by the seminormal entry `a_ρ` up to
coefficients that vanish by induction. As `q - a_ρ` is a unit, the coefficient is `0`. If there is
no such `a`, then `T` has at most `d` rows (`row_lt`).

-- Ref: [jimbo1986] M. Jimbo, *A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
--   equation*, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SeparatedRing

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL rhoGL_σ)
open Module.SplitIsotypic

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m d : ℕ}

/-- Units `q^{2k} - 1` for `1 ≤ k ≤ n` are enough. -/
theorem qIntUnits_of_isUnit_sub_one {n : ℕ}
    (h : ∀ k : ℕ, 1 ≤ k → k ≤ n → IsUnit ((q : R) ^ (2 * k) - 1)) : QIntUnits q n :=
  fun k h1 hk => by
    have := h k h1 hk
    rw [pow_mul, ← mul_geom_sum] at this
    exact isUnit_of_mul_isUnit_right this

theorem qIntUnits_of_units (h : ∀ k : ℕ, 0 < k → IsUnit ((q : R) ^ (2 * k) - 1)) (n : ℕ) :
    QIntUnits q n :=
  qIntUnits_of_isUnit_sub_one fun k hk _ => h k hk

/-- Units `q^{2x} - 1` for `0 < |x| ≤ n` are enough. -/
theorem _root_.QOU.SchurWeyl.SemisimpleCriterion.SeparatedUpTo.qIntUnits {n : ℕ}
    (h : SeparatedUpTo q n) : QIntUnits q n := fun k h1 hk => by
  have := h k (by omega) (by simpa using hk)
  rw [← sq_sub_one_mul_qz, qz_natCast] at this
  exact isUnit_of_mul_isUnit_right this

/-- At `q = 1` the condition is that `n!` is a unit. -/
theorem qIntUnits_one_iff {n : ℕ} :
    QIntUnits (1 : Rˣ) n ↔ IsUnit (n.factorial : R) := by
  simp only [QIntUnits, Units.val_one, one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
    mul_one]
  constructor
  · intro h
    rw [← Finset.prod_range_add_one_eq_factorial, Nat.cast_prod, IsUnit.prod_iff]
    intro k hk
    exact h (k + 1) (by omega) (Finset.mem_range.mp hk)
  · intro h k h1 hk
    exact isUnit_of_dvd_unit (Nat.cast_dvd_cast (Nat.dvd_factorial h1 hk)) h

/-- **The multiplicative Jucys–Murphy elements act diagonally**, by `q^{2c}` with `c` the content.
-/
theorem rep_qJM (h : QIntUnits q (m + 1)) (μ : YoungDiagram) (k : ℕ) (hk : k < m + 1)
    (f : SeminormalGeneral.SYT μ (m + 1) → R) (T : SeminormalGeneral.SYT μ (m + 1)) :
    rep h μ (qJM R (q : R) ((q⁻¹ : Rˣ) : R) m k) f T = qpow2 q (cont (T.1 ⟨k, hk⟩).1) * f T := by
  rw [QOU.SchurWeyl.HeckeSeparable.qJM_eq _ _ q.mul_inv, map_add, map_one, map_smul,
    LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply, Pi.smul_apply, rep_jm h μ k hk, Module.End.one_apply, smul_eq_mul]
  linear_combination f T * sq_sub_one_mul_qz q (cont (T.1 ⟨k, hk⟩).1)
    - qz q (cont (T.1 ⟨k, hk⟩).1) * f T * q.inv_mul

/-- The splitting, with the endomorphisms written in the basis of standard tableaux. -/
def wed (h : QIntUnits q (m + 1)) :=
  (splitting (R := R) h).trans
    (AlgEquiv.piCongrRight fun _ : Nat.Partition (m + 1) => LinearMap.toMatrixAlgEquiv')

theorem wed_apply (h : QIntUnits q (m + 1)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
    (lam : Nat.Partition (m + 1)) (S T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    wed h x lam S T = rep h (partitionShape lam) x (Pi.single T 1) S := by
  show LinearMap.toMatrixAlgEquiv' (rep h (partitionShape lam) x) S T = _
  rw [LinearMap.toMatrixAlgEquiv'_apply]
  have e : (fun U => if U = T then (1 : R) else 0) = Pi.single T 1 :=
    funext fun U => (Pi.single_apply T 1 U).symm
  rw [e]

/-- The action of `H_{m+1}(q)` on `(R^d)^{⊗(m+1)}`. -/
def act (d m : ℕ) (q : Rˣ) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Module.End R (Tensor R d (m + 1)) :=
  rhoGL (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) m

/-- The central idempotent of `λ`: the identity on `V_λ`, zero on the other `V_μ`. -/
def idem (h : QIntUnits (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  (splitting h).symm (Pi.single lam 1)

/-- The block of `λ` in `(R^d)^{⊗(m+1)}`. -/
def block (d : ℕ) (h : QIntUnits (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    Submodule R (Tensor R d (m + 1)) :=
  LinearMap.range (act d m q (idem h lam))

theorem sum_idem (h : QIntUnits (R := R) q (m + 1)) : ∑ lam, idem h lam = 1 := by
  unfold idem
  rw [← map_sum]
  have e : ∑ lam, (Pi.single lam 1 : Blocks R m) = 1 := Finset.univ_sum_single (1 : Blocks R m)
  rw [e, map_one]

/-- **Every tensor is the sum of its components in the blocks.** -/
theorem sum_block (h : QIntUnits (R := R) q (m + 1)) (x : Tensor R d (m + 1)) :
    ∑ lam, act d m q (idem h lam) x = x := by
  rw [← LinearMap.sum_apply, ← map_sum, sum_idem, map_one, Module.End.one_apply]

theorem idem_eq_sum (h : QIntUnits (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    idem h lam = ∑ T, unitA (wed h) lam T T := by
  have hr : ∀ nu, rep h (partitionShape nu) (idem h lam) =
      (Pi.single lam 1 : Blocks R m) nu := fun nu =>
    congrFun ((splitting h).apply_symm_apply (Pi.single lam 1)) nu
  rw [← mul_one (idem h lam), ← sum_unitA_diag (wed h), Finset.mul_sum,
    Finset.sum_eq_single lam]
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun T _ => ?_
    rw [mul_unitA, Finset.sum_eq_single T]
    · rw [wed_apply, hr, Pi.single_eq_same, Module.End.one_apply, Pi.single_eq_same, one_smul]
    · intro S _ hS
      rw [wed_apply, hr, Pi.single_eq_same, Module.End.one_apply, Pi.single_eq_of_ne hS, zero_smul]
    · exact fun hn => absurd (Finset.mem_univ _) hn
  · intro nu _ hn
    rw [Finset.mul_sum]
    refine Finset.sum_eq_zero fun T _ => ?_
    rw [mul_unitA]
    refine Finset.sum_eq_zero fun S _ => ?_
    rw [wed_apply, hr, Pi.single_eq_of_ne hn, LinearMap.zero_apply, Pi.zero_apply, zero_smul]
  · exact fun hn => absurd (Finset.mem_univ _) hn

/-- **The block of `λ` is `M_λ ⊗ S_λ`**: it is the image of the functions from the standard tableaux
of shape `λ` to the multiplicity space `M_λ`, under the isotypic decomposition. -/
theorem block_eq_range (h : QIntUnits (R := R) q (m + 1))
    (b : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1))
    (lam : Nat.Partition (m + 1)) :
    block d h lam = LinearMap.range ((isotypicEquiv (wed h) (act d m q) b).toLinearMap.comp
      (LinearMap.single R _ lam)) := by
  have hv : ∀ v, act d m q (idem h lam) v
      = isotypicEquiv (wed h) (act d m q) b
          (Pi.single lam ((isotypicEquiv (wed h) (act d m q) b).symm v lam)) := fun v => by
    rw [idem_eq_sum, map_sum, LinearMap.sum_apply, isotypicEquiv_apply,
      Finset.sum_eq_single lam]
    · refine Finset.sum_congr rfl fun T _ => ?_
      rw [Pi.single_eq_same, isotypicEquiv_symm_apply_coe, E_E_same]
      rfl
    · intro nu _ hn
      refine Finset.sum_eq_zero fun T _ => ?_
      rw [Pi.single_eq_of_ne hn]; simp
    · simp
  refine le_antisymm ?_ ?_
  · rintro _ ⟨v, rfl⟩
    exact ⟨_, (hv v).symm⟩
  · rintro _ ⟨f, rfl⟩
    refine ⟨isotypicEquiv (wed h) (act d m q) b (Pi.single lam f), ?_⟩
    rw [hv, LinearEquiv.symm_apply_apply, Pi.single_eq_same]
    rfl

/-! ## Blocks with more than `d` rows vanish -/

/-- `q - a_x = q [x - 1]_Q / [x]_Q` is a unit when `[x]_Q`, `[x - 1]_Q` are units. -/
theorem isUnit_sub_aU {d : ℤ → R} {x : ℤ} (h : qz q x * d x = 1) (hu : IsUnit (qz q (x - 1))) :
    IsUnit ((q : R) - aU q d x) := by
  have key : ((q : R) - aU q d x) * qz q x = (q : R) * qz q (x - 1) := by
    have e1 := qz_add_one q (x - 1)
    have e2 : qpow2 q x = qpow2 q (x - 1) * ((q : R) * q) := by
      rw [← qpow2_one, ← qpow2_add, sub_add_cancel]
    rw [sub_add_cancel] at e1
    rw [sub_mul, aU_mul h, e1, e2]
    linear_combination (-(qpow2 q (x - 1) * (q : R))) * q.inv_mul
  exact isUnit_of_mul_isUnit_left (key ▸ q.isUnit.mul hu)

/-- `q - a_x` is a unit for `x ≠ 0, 1` in the range. -/
theorem isUnit_sub_aR (h : QIntUnits (R := R) q (m + 1)) {x : ℤ} (hx0 : x ≠ 0) (hx1 : x ≠ 1)
    (hb : x.natAbs ≤ m) :
    IsUnit ((q : R) - (scal q).a x) :=
  isUnit_sub_aU (d := fun x => Ring.inverse (qz q x))
    (Ring.mul_inverse_cancel _ (h.isUnit hx0 (by omega))) (h.isUnit (by omega) (by omega))

/-- The sum of entry times column. -/
def colSum {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1)) : ℕ := ∑ k : Fin (m + 1), (k : ℕ) * (T.1 k).1.2

theorem colSum_lt {μ : YoungDiagram} (T S : SeminormalGeneral.SYT μ (m + 1)) (a : Fin m)
    (hS : S.1 = T.1 ∘ Equiv.swap a.castSucc a.succ)
    (hc : (T.1 a.succ).1.2 < (T.1 a.castSucc).1.2) : colSum T < colSum S := by
  have hij : a.castSucc ≠ a.succ := (Fin.castSucc_lt_succ (i := a)).ne
  unfold colSum
  zify
  rw [← sub_pos, ← Finset.sum_sub_distrib,
    Fintype.sum_eq_add a.castSucc a.succ hij (fun k hk => ?_)]
  · rw [hS]
    simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right,
      Fin.coe_castSucc, Fin.val_succ]
    have : (((T.1 a.succ).1.2 : ℕ) : ℤ) < ((T.1 a.castSucc).1.2 : ℕ) := by exact_mod_cast hc
    push_cast
    nlinarith
  · rw [hS, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hk.1 hk.2, sub_self]

theorem colSum_le {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1)) :
    colSum T ≤ ∑ S : SeminormalGeneral.SYT μ (m + 1), colSum S :=
  Finset.single_le_sum (f := fun S => colSum S) (fun _ _ => Nat.zero_le _) (Finset.mem_univ T)

/-- If a weakly decreasing word in `d` letters repeats a letter only where the next entry of `T`
moves to a later column, then `T` has at most `d` rows. -/
theorem row_lt {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1)) (w : Fin (m + 1) → Fin d) (hw : Antitone w)
    (hT : ∀ a : Fin m, w a.castSucc = w a.succ → (T.1 a.castSucc).1.2 < (T.1 a.succ).1.2) :
    ∀ (n : ℕ) (k : Fin (m + 1)), (k : ℕ) = n → (T.1 k).1.1 + (w k : ℕ) < d := by
  -- along a run of equal letters the column grows
  have run : ∀ (n : ℕ) (j k : Fin (m + 1)), (k : ℕ) = j + n + 1 → w j = w k →
      (T.1 j).1.2 < (T.1 k).1.2 := by
    intro n
    induction n with
    | zero =>
      intro j k hk hjk
      have hj := k.isLt
      obtain ⟨a, rfl⟩ : ∃ a : Fin m, a.castSucc = j := ⟨⟨j, by omega⟩, rfl⟩
      obtain rfl : k = a.succ := Fin.ext (by simpa using hk)
      exact hT a hjk
    | succ n ih =>
      intro j k hk hjk
      have hj := k.isLt
      set l : Fin (m + 1) := ⟨j + n + 1, by omega⟩ with hl
      have h1 : w j = w l := le_antisymm
        (hjk.le.trans (hw (Fin.le_iff_val_le_val.2 (by simp [hl]; omega))))
        (hw (Fin.le_iff_val_le_val.2 (by simp [hl]; omega)))
      refine (ih j l rfl h1).trans ?_
      obtain ⟨a, ha⟩ : ∃ a : Fin m, a.castSucc = l := ⟨⟨j + n + 1, by omega⟩, rfl⟩
      obtain rfl : k = a.succ := Fin.ext (by
        have : (a : ℕ) = l := congrArg Fin.val ha
        simp [hl] at this; simp; omega)
      rw [← ha]
      exact hT a (by rw [ha, ← h1, hjk])
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro k hk
  rcases Nat.eq_zero_or_pos (T.1 k).1.1 with h0 | h0
  · rw [h0, zero_add]; exact (w k).isLt
  -- the cell above
  have hmem : ((T.1 k).1.1 - 1, (T.1 k).1.2) ∈ μ.cells :=
    μ.up_left_mem (Nat.sub_le _ _) le_rfl (T.1 k).2
  obtain ⟨j, hj⟩ := T.2.1 ⟨_, hmem⟩
  have hj1 : (T.1 j).1.1 = (T.1 k).1.1 - 1 := by rw [hj]
  have hj2 : (T.1 j).1.2 = (T.1 k).1.2 := by rw [hj]
  have hjk : j ≤ k := T.2.2 j k (by omega) hj2.le
  have hne : j ≠ k := by rintro rfl; omega
  have hlt : (j : ℕ) < k := Fin.lt_iff_val_lt_val.1 (lt_of_le_of_ne hjk hne)
  have hwne : w j ≠ w k := fun e => by
    have := run ((k : ℕ) - j - 1) j k (by omega) e
    omega
  have hwlt : (w k : ℕ) < w j := Fin.lt_iff_val_lt_val.1 (lt_of_le_of_ne (hw hjk) hwne.symm)
  have := ih j (by omega) j rfl
  omega

/-- The diagonal entry of the seminormal operator. -/
theorem gen_single_self {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1)) {i j : Fin (m + 1)}
    (hij : (j : ℕ) = i + 1) : gen μ (scal q) i j (Pi.single T 1) T = (scal q).a (rho T.1 i j) := by
  unfold gen
  rw [Pi.single_eq_same, mul_one]
  split_ifs with hs
  · rw [Pi.single_eq_of_ne, mul_zero, add_zero]
    intro he
    have h1 := congrFun (congrArg Subtype.val he) i
    simp only [Function.comp_apply, Equiv.swap_apply_left] at h1
    have := congrArg Fin.val (T.2.injective h1)
    omega
  · rw [add_zero]

/-- **A block with more than `d` rows is zero.** -/
theorem block_eq_bot (h : QIntUnits (R := R) q (m + 1)) (lam : Nat.Partition (m + 1))
    (hd : d < (partitionShape lam).colLen 0) : block d h lam = ⊥ := by
  have key : ∀ (T b : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (x : Tensor R d (m + 1)),
      E (wed h) (act d m q) lam T b x = 0 := by
    intro T b x
    have hact : ∀ (a : Fin m) T, braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a
        (E (wed h) (act d m q) lam T b x)
        = ∑ S, gen (partitionShape lam) (scal q)
            a.castSucc a.succ (Pi.single T 1) S • E (wed h) (act d m q) lam S b x := by
      intro a T
      have e := rep_E (wed h) (act d m q) (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a) lam T b x
      rw [act, rhoGL_σ] at e
      refine e.trans (Finset.sum_congr rfl fun S _ => ?_)
      rw [wed_apply, rep_σ, genLin_apply]
      rfl
    refine QuantumGL.eq_zero_of_sorted (q : R) ((q⁻¹ : Rˣ) : R)
      (fun T => E (wed h) (act d m q) lam T b x) (fun a T => ?_) (fun T w hw => ?_) T
    · beta_reduce
      rw [hact]
      exact Submodule.sum_mem _ fun S _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨S, rfl⟩)
    -- downward induction on `colSum T`
    beta_reduce
    obtain ⟨n, hn⟩ : ∃ n, n + colSum T = ∑ S : SeminormalGeneral.SYT (partitionShape lam) (m + 1), colSum S :=
      ⟨_, Nat.sub_add_cancel (colSum_le T)⟩
    induction n using Nat.strong_induction_on generalizing T with
    | _ n ih =>
    obtain ⟨a, hwa, hca⟩ : ∃ a : Fin m, w a.castSucc = w a.succ ∧
        (T.1 a.succ).1.2 ≤ (T.1 a.castSucc).1.2 := by
      by_contra hcon
      push_neg at hcon
      have hcell : (d, 0) ∈ (partitionShape lam).cells :=
        YoungDiagram.mem_iff_lt_colLen.2 hd
      obtain ⟨k, hk⟩ := T.2.1 ⟨_, hcell⟩
      have := row_lt T w hw hcon k k rfl
      rw [hk] at this
      simp at this
    have hij : ((a.succ : Fin (m + 1)) : ℕ) = (a.castSucc : Fin (m + 1)) + 1 := by simp
    have hr0 := T.2.rho_ne_zero hij
    have hr1 : rho T.1 a.castSucc a.succ ≠ 1 := by
      intro h1
      have hrow : ¬ ((T.1 a.succ).1.1 ≤ (T.1 a.castSucc).1.1) := fun hr => by
        have := Fin.le_iff_val_le_val.1 (T.2.2 _ _ hr hca); omega
      unfold rho cont at h1
      omega
    have e := congrFun (hact a T) w
    rw [QuantumGL.braidEnd_apply_word, if_pos hwa, Finset.sum_apply, Finset.sum_eq_single T] at e
    · rw [Pi.smul_apply, smul_eq_mul] at e
      rw [gen_single_self T hij] at e
      have hu := isUnit_sub_aR h hr0 hr1 (T.2.natAbs_rho_le le_rfl _ _)
      refine (hu.mul_right_eq_zero).1 ?_
      linear_combination e
    · intro S _ hS
      rw [Pi.smul_apply, smul_eq_mul]
      unfold gen
      rw [Pi.single_eq_of_ne hS, mul_zero, zero_add]
      split_ifs with hs
      · by_cases hST : (⟨_, hs⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) = T
        · have hS' : S.1 = T.1 ∘ Equiv.swap a.castSucc a.succ := by
            rw [← hST]; exact (comp_swap_swap _ _ _).symm
          have hne : (T.1 a.succ).1.2 ≠ (T.1 a.castSucc).1.2 :=
            (SeminormalBridge.rho_ne_of_isStd_swap T.2 hij (hS' ▸ S.2)).2.1.symm
          have hlt := colSum_lt T S a hS' (lt_of_le_of_ne hca hne)
          have := colSum_le S
          rw [ih _ (by omega) S (Nat.sub_add_cancel this), mul_zero]
        · rw [Pi.single_eq_of_ne hST, mul_zero, zero_mul]
      · rw [zero_mul]
    · simp
  rw [block, idem_eq_sum, map_sum, LinearMap.range_eq_bot]
  exact LinearMap.ext fun x => by
    rw [LinearMap.sum_apply]
    exact Finset.sum_eq_zero fun T _ => key T T x

end

end QOU.SchurWeyl.SeparatedRing
