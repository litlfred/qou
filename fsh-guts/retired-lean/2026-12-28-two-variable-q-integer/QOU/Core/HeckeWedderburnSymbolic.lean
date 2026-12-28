import QOU.Core.HeckeWedderburnData
import QOU.BraidsAndKnots.SeminormalRationalField

/-!
# Wedderburn data at the generic parameter, and the Gram matrix from the trace

Two of the items left open in `QOU.Core.HeckeWedderburnData` (bean `qou-ja3t`).

**Generic `q`.** Over `ℚ(q) = RatFunc ℚ` with Hoefsmit's seminormal data at `q = X`
(`QOU.BraidKnot.SeminormalRationalField.ratData`):
* `toPrimSym_spec`: the coordinates on the primitive operators, computed from the normal form,
  are the seminormal diagonal entries, for every `n` and every braid word;
* `sum_weights_sym`: `Σ_{|ν| = n} f^ν w_ν(q, z) = 1` for every `z ∈ ℚ(q)` and every `n`;
* `three_rows_sym`: `w_λ(q, z_D) = 0` for every shape with a third row;
* `qintF`, `qfactF`, `hookProdF` over any commutative ring with `q` a unit; `qdimSym` and the
  signed energy `energySym` at the generic parameter; `qdimQ_eq` and `energyQ_eq_abs` tie the
  computable `ℚ` versions to these, `E(λ, q)` being the absolute value at rational `q > 0`.

**The Gram matrix.** With `tr = Σ_i w_i χ_{λ_i}` and `χ_λ(x) = Σ_T (ρ_λ x)_{T,T}`,
`trW_mul_prim`: if `E_l`, `E_{l'}` act as the primitive idempotents of the tableaux `l`, `l'` on
every seminormal representation (`IsPrimIdem`: `E_l v_m = δ_{ml} v_m`), then
`tr(E_l E_{l'}) = δ_{ll'} w_{λ(l)}`. The hypothesis is met in `H_2(2)` by
`E_{(2)} = (σ + q⁻¹)/(q + q⁻¹)` and `E_{(1,1)} = (q − σ)/(q + q⁻¹)` (`isPrimIdem_row`,
`isPrimIdem_col`, checked in the kernel). That such elements exist in `H_{n+1}(q)` for every
tableau is Hoefsmit's and Ram's construction ([hoefsmit1974], [ram1997] §3), proved in
`QOU.Core.HeckeIdempotentExistence` (item 2 of `qou-ja3t`).
-/

set_option autoImplicit false

namespace QOU.Core.HeckeWedderburnSymbolic

open QOU.Core.HeckeWedderburnData QOU.Core.HeckeNormalForm QOU.MassTheory.HeckeSectorRep
open QOU.BraidKnot.SeminormalGeneral (SYT SeminormalData vec)
open QOU.BraidKnot.SeminormalRationalField (X_zpow_ne_one)

/-! ## Item 3: the Gram matrix from the trace -/

section Gram

variable {K : Type*} [CommRing K] (D : SeminormalData K) (n : ℕ)

/-- The character `χ_μ(x) = Σ_T (ρ_μ x)_{T,T}`: the trace of `ρ_μ x` in the basis `v_T`. -/
noncomputable def chi (μ : YoungDiagram) (x : Hn (n + 1) D.q D.qi) : K :=
  ∑ T : SYT μ (n + 1), seminormal D μ n x (vec K T) T

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (sh : ι → YoungDiagram)

/-- The trace `tr(x) = Σ_i w_i χ_{sh i}(x)` with weights `w`. -/
noncomputable def trW (w : ι → K) (x : Hn (n + 1) D.q D.qi) : K := ∑ i, w i * chi D n (sh i) x

/-- `E` acts as the primitive idempotent of the tableau `l`: on every basis vector `v_m`
of every shape `sh i`, `E v_m = v_m` if `m = l` and `0` otherwise. -/
def IsPrimIdem (E : Hn (n + 1) D.q D.qi) (l : Σ i, SYT (sh i) (n + 1)) : Prop :=
  ∀ m : Σ i, SYT (sh i) (n + 1),
    seminormal D (sh m.1) n E (vec K m.2) = if m = l then vec K m.2 else 0

/-- **The Gram matrix is diagonal with the weights on the diagonal.** If `E_l`, `E_{l'}` act as
primitive idempotents of the tableaux `l`, `l'` on every seminormal representation, then
`tr(E_l E_{l'}) = δ_{l l'} w_{shape l}`. -/
theorem trW_mul_prim (w : ι → K) (E E' : Hn (n + 1) D.q D.qi) (l l' : Σ i, SYT (sh i) (n + 1))
    (hE : IsPrimIdem D n sh E l) (hE' : IsPrimIdem D n sh E' l') :
    trW D n sh w (E * E') = if l = l' then w l.1 else 0 := by
  have hchi : ∀ i, chi D n (sh i) (E * E') =
      ∑ T : SYT (sh i) (n + 1), if (⟨i, T⟩ : Σ i, SYT (sh i) (n + 1)) = l' ∧ ⟨i, T⟩ = l
        then 1 else 0 := by
    intro i
    refine Finset.sum_congr rfl fun T _ => ?_
    rw [seminormal_mul, hE' ⟨i, T⟩]
    by_cases h1 : (⟨i, T⟩ : Σ i, SYT (sh i) (n + 1)) = l'
    · rw [if_pos h1, hE ⟨i, T⟩]
      by_cases h2 : (⟨i, T⟩ : Σ i, SYT (sh i) (n + 1)) = l
      · rw [if_pos h2, if_pos ⟨h1, h2⟩]; simp [vec]
      · rw [if_neg h2, if_neg (fun h => h2 h.2)]; rfl
    · rw [if_neg h1, if_neg (fun h => h1 h.1), seminormal_vzero]; rfl
  unfold trW
  simp_rw [hchi, Finset.mul_sum]
  rw [← Fintype.sum_sigma (fun m : Σ i, SYT (sh i) (n + 1) =>
    w m.1 * if m = l' ∧ m = l then (1 : K) else 0)]
  simp only [mul_ite, mul_one, mul_zero]
  by_cases h : l = l'
  · subst h
    simp only [and_self, if_true]
    rw [Finset.sum_ite_eq' Finset.univ l]; simp
  · rw [if_neg h]
    refine Finset.sum_eq_zero fun m _ => ?_
    rw [if_neg]; rintro ⟨h1, h2⟩; exact h (h2.symm.trans h1)

/-- Linear combinations of a word and `1` act letter by letter. -/
theorem seminormal_word_add_one (μ : YoungDiagram) (c d : K) (l : List (Fin n))
    (f : SYT μ (n + 1) → K) :
    seminormal D μ n (c • QOU.Core.HeckeNormalFormBasis.word D.q D.qi n l + d • 1) f =
      c • genWord D μ n l f + d • f := by
  simp [seminormal_add, seminormal_smul, seminormal_one, seminormal_word]

end Gram

/-! ### Non-vacuity: the primitive idempotents of `H_2(2)` -/

section H2

open QOU.BraidKnot.SeminormalGeneral (ratData)

/-- The two shapes of `2`. -/
def shapes2 : Fin 2 → YoungDiagram :=
  ![YoungDiagram.ofRowLens [2] (by decide), YoungDiagram.ofRowLens [1, 1] (by decide)]

/-- `E_{(2)} = (σ + q⁻¹)/(q + q⁻¹)` in `H_2(2)`. -/
noncomputable def Erow : Hn 2 ratData.q ratData.qi :=
  (ratData.q + ratData.qi)⁻¹ • QOU.Core.HeckeNormalFormBasis.word ratData.q ratData.qi 1 [0] +
    ((ratData.q + ratData.qi)⁻¹ * ratData.qi) • 1

/-- `E_{(1,1)} = (q − σ)/(q + q⁻¹)` in `H_2(2)`. -/
noncomputable def Ecol : Hn 2 ratData.q ratData.qi :=
  (-(ratData.q + ratData.qi)⁻¹) • QOU.Core.HeckeNormalFormBasis.word ratData.q ratData.qi 1 [0] +
    ((ratData.q + ratData.qi)⁻¹ * ratData.q) • 1

theorem isPrimIdem_row (T : SYT (shapes2 0) 2) :
    IsPrimIdem ratData 1 shapes2 Erow ⟨0, T⟩ := by
  intro m
  rw [Erow, seminormal_word_add_one]
  revert m T
  decide +kernel

theorem isPrimIdem_col (T : SYT (shapes2 1) 2) :
    IsPrimIdem ratData 1 shapes2 Ecol ⟨1, T⟩ := by
  intro m
  rw [Ecol, seminormal_word_add_one]
  revert m T
  decide +kernel

/-- On `H_2(2)` the trace of `E_{(2)}²` is the weight of `(2)`, and `E_{(2)} E_{(1,1)}` has
trace `0`, for any weights. -/
theorem trW_row_row (w : Fin 2 → ℚ) (T : SYT (shapes2 0) 2) :
    trW ratData 1 shapes2 w (Erow * Erow) = w 0 := by
  rw [trW_mul_prim ratData 1 shapes2 w _ _ _ _ (isPrimIdem_row T) (isPrimIdem_row T), if_pos rfl]

theorem trW_row_col (w : Fin 2 → ℚ) (T : SYT (shapes2 0) 2) (T' : SYT (shapes2 1) 2) :
    trW ratData 1 shapes2 w (Erow * Ecol) = 0 := by
  rw [trW_mul_prim ratData 1 shapes2 w _ _ _ _ (isPrimIdem_row T) (isPrimIdem_col T'),
    if_neg (fun h => by simp at h)]

end H2

/-! ## Item 1: the data at the generic parameter `q ∈ ℚ(q)` -/

section Symbolic

open QOU.BraidKnot.SeminormalRationalField (ratData ratData_q)

/-- The generic parameter `q = X ∈ ℚ(q)`. -/
noncomputable abbrev qs : RatFunc ℚ := RatFunc.X

/-- Change of basis at the generic parameter: `toPrimSym μ T v = (ρ_μ T_v)_{T,T}` over `ℚ(q)`. -/
noncomputable def toPrimSym (μ : YoungDiagram) (n : ℕ) (T : SYT μ (n + 1))
    (v : Equiv.Perm (Fin (n + 1))) : RatFunc ℚ :=
  toPrim ratData μ n ((n + 1) ^ 2) T v

/-- **Coordinates at the generic parameter, every `n`.** For every braid word `l`,
`Σ_v toPrimSym μ T v · nf(l)_v = (ρ_μ T_l)_{T,T}` over `ℚ(q)`. -/
theorem toPrimSym_spec (μ : YoungDiagram) (n : ℕ) (l : List (Fin n)) (T : SYT μ (n + 1)) :
    ∑ v, toPrimSym μ n T v * nf (ratData.q - ratData.qi) l v = genWord ratData μ n l (vec _ T) T :=
  toPrim_spec_general ratData μ n l T

theorem qs_sq_zpow_ne_one (k : ℤ) (hk : k ≠ 0) : ((qs ^ 2 : RatFunc ℚ)) ^ k ≠ 1 := by
  rw [← zpow_natCast, ← zpow_mul]
  exact X_zpow_ne_one (by push_cast; omega)

/-- **The weights sum to `1` at the generic parameter**, for every `z ∈ ℚ(q)` and every `n`. -/
theorem sum_weights_sym (z : RatFunc ℚ) (n : ℕ) :
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      (QOU.Mathlib.numStandardYoungTableaux ν.1 : RatFunc ℚ) *
        QOU.SchurWeyl.ocneanuWeight qs z ν.1) = 1 :=
  QOU.SchurWeyl.sum_dim_ocneanuWeight_eq_one RatFunc.X_ne_zero qs_sq_zpow_ne_one z n

theorem qs_sq_add_one_ne_zero : (qs ^ 2 + 1 : RatFunc ℚ) ≠ 0 := by
  intro h
  have e : (qs ^ 2 + 1 : RatFunc ℚ) =
      algebraMap (Polynomial ℚ) (RatFunc ℚ) (Polynomial.X ^ 2 + 1) := by
    simp [RatFunc.algebraMap_X]
  rw [e, ← map_zero (algebraMap (Polynomial ℚ) (RatFunc ℚ))] at h
  have h' := congrArg (Polynomial.eval 0)
    ((IsFractionRing.injective (Polynomial ℚ) (RatFunc ℚ)) h)
  simp at h'

/-- **Three-row weights vanish at convention D, at the generic parameter.** -/
theorem three_rows_sym (μ : YoungDiagram) (h : 0 < μ.rowLen 2) :
    QOU.SchurWeyl.ocneanuWeight qs (qs ^ 3 / (qs ^ 2 + 1)) μ = 0 :=
  QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows qs qs_sq_add_one_ne_zero μ h

variable {F : Type*} [CommRing F]

/-- Balanced `q`-integer `[m]_q = Σ_j q^{m−1−2j}`, for a unit `q` of any commutative ring. -/
def qintF (q : Fˣ) (m : ℕ) : F := ∑ j ∈ Finset.range m, ((q ^ (m - 1 - 2 * j : ℤ) : Fˣ) : F)

/-- Balanced `q`-factorial. -/
def qfactF (q : Fˣ) : ℕ → F
  | 0 => 1
  | m + 1 => qfactF q m * qintF q (m + 1)

/-- The hook product `∏_c [h(c)]_q` of the `q`-hook formula `d_q(λ) = [k]_q! / ∏_c [h(c)]_q`. -/
def hookProdF (q : Fˣ) (lam : YoungDiagram) : F :=
  ∏ c ∈ lam.cells, qintF q (QOU.SchurWeyl.hookLength lam c)

theorem qintF_rat (q : ℚ) (hq : q ≠ 0) (m : ℕ) : qintF (Units.mk0 q hq) m = qintQ q m := by
  simp [qintF, qintQ, Units.val_zpow_eq_zpow_val]

theorem qfactF_rat (q : ℚ) (hq : q ≠ 0) (m : ℕ) : qfactF (Units.mk0 q hq) m = qfactQ q m := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [qfactF, qfactQ, ih, qintF_rat]

theorem qdimQ_eq (q : ℚ) (hq : q ≠ 0) (lam : YoungDiagram) :
    qdimQ q lam = qfactF (Units.mk0 q hq) lam.cells.card / hookProdF (Units.mk0 q hq) lam := by
  simp only [qdimQ, hookProdF, qfactF_rat, qintF_rat]

theorem qfactQ_pos (q : ℚ) (hq : 0 < q) : ∀ m, 0 < qfactQ q m
  | 0 => by simp [qfactQ]
  | m + 1 => mul_pos (qfactQ_pos q hq m)
      (Finset.sum_pos (fun _ _ => zpow_pos hq _) (Finset.nonempty_range_iff.mpr (by omega)))

/-- `E(λ, q) = |(d_q(λ) − 1)/[k]_q!|` at every rational `q > 0`: the absolute value is taken
after evaluation, so at the generic parameter the energy is the signed `energySym`. -/
theorem energyQ_eq_abs (q : ℚ) (hq : 0 < q) (lam : YoungDiagram) :
    energyQ q lam = |(qdimQ q lam - 1) / qfactQ q lam.cells.card| := by
  rw [energyQ, abs_div, abs_of_pos (qfactQ_pos q hq _)]

/-- `q = X` as a unit of `ℚ(q)`. -/
noncomputable abbrev qsU : (RatFunc ℚ)ˣ := QOU.BraidKnot.SeminormalRationalField.qX

/-- The quantum dimension at the generic parameter, by the `q`-hook formula. -/
noncomputable def qdimSym (lam : YoungDiagram) : RatFunc ℚ :=
  qfactF qsU lam.cells.card / hookProdF qsU lam

/-- The signed energy `(d_q(λ) − 1)/[k]_q!` at the generic parameter. -/
noncomputable def energySym (lam : YoungDiagram) : RatFunc ℚ :=
  (qdimSym lam - 1) / qfactF qsU lam.cells.card

end Symbolic

end QOU.Core.HeckeWedderburnSymbolic
