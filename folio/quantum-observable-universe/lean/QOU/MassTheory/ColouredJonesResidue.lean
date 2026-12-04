import QOU.MassTheory.QuantumSl2LaurentResidue
import QOU.Observations.KnotConvolutionLog
import Mathlib.GroupTheory.Perm.Cycle.Basic

/-!
# The coloured Jones polynomial of a knot is `1` at `q = 1`

Over `K((ℏ))` take `s = e^{ℏ/2}`, so `q = s² = e^ℏ`. For each colour `N = d + 1` the model
`rModel s d` of `QuantumSl2LinkDiagram` is Reidemeister invariant (`rModel_invariant`), so

  `J'_N(D) = [N]_q⁻¹ · θ^{−writhe D} · ⟨D⟩_N`

is an invariant of `ReidemeisterEquiv` (`colouredJones_eq`): the framing-corrected coloured Jones
polynomial divided by the quantum integer `[N]`.

**Every entry of the model lies in `K⟦ℏ⟧`.** At `ℏ = 0` the R-matrix coefficients
`c_n = q^{n(n−1)/2}(q − q⁻¹)ⁿ/[n]!` vanish for `n ≥ 1`, the Cartan factor and the turn weights
become `1`, so `Ř` reduces to the flip and `rModel` reduces to the identity model `idModel`, which
passes labels straight through (`hasRes_value_rModel`). Hence the constant term of
`J'_N(D)` is `N⁻¹` times the number of labellings constant along each component of `D`
(`hasRes_colouredJones`).

**Knots.** For the closure of a braid word whose permutation is one cycle, a labelling constant
along the single component is a constant function, so the count is `N` and
`J'_N(K)|_{ℏ=0} = 1` (`hasRes_colouredJones_braidClosure`). The same holds for every diagram
Reidemeister equivalent to such a closure (`hasRes_colouredJones_of_equiv`).

**Convolution operators.** The ℏ-expansions `c_N(K) ∈ K⟦ℏ⟧` form a knot convolution operator
`knotOp` which is unipotent without hypothesis (`isUnipotent_knotOp`), so it is the exponential of
its logarithm (`knotOp_eq_expOp_logOp`).

Scope: the knot is given as a braid closure with one-cycle permutation, or anything Reidemeister
equivalent to one. The code layer of `LinkDiagramCode` carries no planarity data and Alexander's
theorem is not formalised here. Pure algebra over a field of characteristic `0`; `exp` is the
formal power series, no analysis. No measured values.

-- Ref: [turaev1988] Turaev, Invent. Math. 92 (1988) 527–553
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XVII
-- Ref: [habiro2008] Habiro, "A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres", Invent. Math. 171 (2008)
-/

namespace QOU.Mass.QuantumSl2.ColouredJones

open PowerSeries Matrix
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Residue
open QOU.Mass.QuantumSl2.MarkovTrace (qWt thetaU)
open QOU.Mass.QuantumSl2.Markov (rCheckInv theta)
open QOU.Mass.QuantumSl2.LinkDiagram (rModel rModel_invariant)
open QOU.MathlibExt.PL.Diagram
open QOU.Observations.KnotConvolutionOperator (ConvOp IsUnipotent expOp logOp expOp_logOp)

universe u

variable {K : Type*} [Field K] [CharZero K]

local notation "𝕃" => HahnSeries ℤ K

/-! ### `s = e^{ℏ/2}` and `q = s² = e^ℏ` -/

/-- `s = e^{ℏ/2} ∈ K((ℏ))`. -/
noncomputable def sH : 𝕃 := HahnSeries.ofPowerSeries ℤ K (rescale (2⁻¹ : K) (exp K))

omit [CharZero K] in
theorem constantCoeff_rescale (f : K⟦X⟧) (a : K) : constantCoeff (rescale a f) = constantCoeff f := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, pow_zero, one_mul,
    coeff_zero_eq_constantCoeff_apply]

theorem hasRes_sH : HasRes (sH : 𝕃) 1 := by
  refine ⟨_, rfl, ?_⟩
  rw [constantCoeff_rescale, constantCoeff_exp]

theorem sH_ne_zero : (sH : 𝕃) ≠ 0 := hasRes_sH.ne_zero one_ne_zero

theorem sH_sq : (sH : 𝕃) ^ 2 = HahnSeries.ofPowerSeries ℤ K (exp K) := by
  rw [sH, ← map_pow, sq, exp_mul_exp_eq_exp_add, show (2⁻¹ : K) + 2⁻¹ = 1 by norm_num,
    rescale_one, RingHom.id_apply]

theorem sH_sq_inv :
    ((sH : 𝕃) ^ 2)⁻¹ = HahnSeries.ofPowerSeries ℤ K (rescale (-1 : K) (exp K)) := by
  rw [sH_sq]
  symm
  apply eq_inv_of_mul_eq_one_left
  have h := exp_mul_exp_eq_exp_add (A := K) (-1) 1
  rw [rescale_one, RingHom.id_apply, show (-1 : K) + 1 = 0 by ring, rescale_zero,
    RingHom.comp_apply, constantCoeff_exp, map_one] at h
  rw [← map_mul, h, map_one]

theorem hq2 : (sH : 𝕃) ^ 2 - ((sH : 𝕃) ^ 2)⁻¹ ≠ 0 := by
  rw [sH_sq_inv, sH_sq, ← map_sub]
  intro h
  rw [← map_zero (HahnSeries.ofPowerSeries ℤ K)] at h
  have h1 := congrArg (coeff 1) (HahnSeries.ofPowerSeries_injective h)
  rw [map_sub, coeff_rescale, coeff_exp, map_zero] at h1
  norm_num at h1

/-! ### Quantum integers have integer residues -/

variable {q : HahnSeries ℤ K}

omit [CharZero K] in
theorem qint_eq_geom (hqq : q - q⁻¹ ≠ 0) (k : ℕ) :
    qint q k = ∑ i ∈ Finset.range k, (q ^ i * q⁻¹ ^ (k - 1 - i) : 𝕃) := by
  rw [qint, (Commute.all q q⁻¹).geom_sum₂ (sub_ne_zero.mp hqq)]

theorem hasRes_qint (hq : HasRes q (1 : K)) (hqq : q - q⁻¹ ≠ 0) (k : ℕ) : HasRes (qint q k) (k : K) := by
  rw [qint_eq_geom hqq]
  have hi : HasRes q⁻¹ 1 := (hq.inv one_ne_zero).congr inv_one
  refine (hasRes_sum _ fun i _ => (hq.pow i).mul (hi.pow (k - 1 - i))).congr ?_
  simp

theorem hasRes_q : HasRes ((sH : 𝕃) ^ 2) 1 := (hasRes_sH.pow 2).congr (one_pow 2)

theorem hasRes_qint_sH (k : ℕ) : HasRes (qint ((sH : 𝕃) ^ 2) k) (k : K) :=
  hasRes_qint hasRes_q hq2 k

theorem qint_sH_ne_zero {k : ℕ} (hk : 0 < k) : qint ((sH : 𝕃) ^ 2) k ≠ 0 :=
  (hasRes_qint_sH k).ne_zero (Nat.cast_ne_zero.mpr hk.ne')

theorem hasRes_qfact (n : ℕ) :
    HasRes (qfact ((sH : 𝕃) ^ 2) n) (∏ k ∈ Finset.range n, ((k + 1 : ℕ) : K)) :=
  hasRes_prod _ fun k _ => hasRes_qint_sH (k + 1)

theorem prod_succ_ne_zero (n : ℕ) : (∏ k ∈ Finset.range n, ((k + 1 : ℕ) : K)) ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun k _ => Nat.cast_ne_zero.mpr (Nat.succ_ne_zero k)

/-- **`c_n` vanishes at `ℏ = 0` for `n ≥ 1`.** -/
theorem hasRes_rcoef (n : ℕ) : HasRes (rcoef (sH : 𝕃) n) ((0 : K) ^ n) := by
  have hd : HasRes ((sH : 𝕃) ^ 2 - ((sH : 𝕃) ^ 2)⁻¹) 0 :=
    (hasRes_q.sub ((hasRes_q.inv one_ne_zero).congr inv_one)).congr (sub_self 1)
  refine ((((hasRes_sH.pow _).mul (hd.pow n)).div (hasRes_qfact n)
    (prod_succ_ne_zero n))).congr ?_
  rcases n with _ | n
  · simp
  · simp

/-! ### The R-matrix reduces to the flip -/

/-- The residue of `E` on `V_{m+1}`: `E v_j = (m − j + 1) v_{j−1}`. -/
def irrepE₀ (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) K :=
  fun i j => if (i : ℕ) + 1 = j then ((m - j + 1 : ℕ) : K) else 0

/-- The residue of `F` on `V_{m+1}`: `F v_j = (j + 1) v_{j+1}`. -/
def irrepF₀ (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) K :=
  fun i j => if (i : ℕ) = j + 1 then ((j + 1 : ℕ) : K) else 0

theorem mres_irrepE (m : ℕ) : MRes (irrepE ((sH : 𝕃) ^ 2) m) (irrepE₀ m) := fun i j => by
  unfold irrepE irrepE₀; exact hasRes_ite _ (hasRes_qint_sH _) hasRes_zero

theorem mres_irrepF (m : ℕ) : MRes (irrepF ((sH : 𝕃) ^ 2) m) (irrepF₀ m) := fun i j => by
  unfold irrepF irrepF₀; exact hasRes_ite _ (hasRes_qint_sH _) hasRes_zero

theorem mres_rSum (m m' : ℕ) :
    MRes (Rep.rSum (sH : 𝕃) (irrep (pow_ne_zero 2 sH_ne_zero) m)
      (irrep (pow_ne_zero 2 sH_ne_zero) m') (rOrder m m')) 1 := by
  have h := mres_sum (K := K) (Finset.range (rOrder m m' + 1)) fun n _ =>
    MRes.smul (hasRes_rcoef n) (((mres_irrepE m).pow n).kronecker ((mres_irrepF m').pow n))
  unfold Rep.rSum
  convert h using 1
  rw [Finset.sum_range_succ']
  simp

theorem mres_cartanTheta (m m' : ℕ) : MRes (cartanTheta (sH : 𝕃) m m') 1 := by
  rw [← Matrix.diagonal_one]
  exact mres_diagonal fun x => (hasRes_sH.zpow one_ne_zero _).congr (one_zpow _)

theorem mres_rMat (m m' : ℕ) : MRes (rMat (sH : 𝕃) sH_ne_zero m m') 1 :=
  ((mres_cartanTheta m m').mul (mres_rSum m m')).congr' (mul_one 1)


/-- The flip `v ⊗ w ↦ w ⊗ v`, the residue of the braiding `Ř`. -/
def flipMat (d : ℕ) : Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) K :=
  (1 : Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) K).submatrix Prod.swap id

omit [CharZero K] in
theorem flipMat_apply (d : ℕ) (x y : Fin (d + 1) × Fin (d + 1)) :
    flipMat (K := K) d x y = if x.swap = y then 1 else 0 := by
  simp [flipMat, Matrix.one_apply]

omit [CharZero K] in
theorem flipMat_mul_flipMat (d : ℕ) : flipMat (K := K) d * flipMat d = 1 := by
  ext x z
  simp only [Matrix.mul_apply, flipMat_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq,
    Finset.mem_univ, if_true, Prod.swap_swap, Matrix.one_apply]

omit [CharZero K] in
theorem det_flipMat_ne_zero (d : ℕ) : (flipMat (K := K) d).det ≠ 0 := fun h => by
  have := congrArg Matrix.det (flipMat_mul_flipMat (K := K) d)
  rw [Matrix.det_mul, h, zero_mul, Matrix.det_one] at this
  exact zero_ne_one this

theorem mres_rCheckMat (d : ℕ) : MRes (rCheckMat (sH : 𝕃) sH_ne_zero d d) (flipMat d) :=
  (mres_rMat d d).submatrix Prod.swap id

theorem mres_rCheckInv (d : ℕ) : MRes (rCheckInv (sH : 𝕃) sH_ne_zero d) (flipMat d) := by
  rw [rCheckInv, Matrix.coe_units_inv, IsUnit.unit_spec]
  exact ((mres_rCheckMat d).inv (det_flipMat_ne_zero d)).congr'
    (Matrix.inv_eq_left_inv (flipMat_mul_flipMat d))

/-! ### The state sum at `ℏ = 0` -/

omit [CharZero K] in
/-- **Residues pass through the state sum.** If every crossing tensor and turn weight of `M`
lies in `K⟦ℏ⟧` with residue the corresponding entry of `M₀`, so does the value of every code. -/
theorem hasRes_value {ι E : Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]
    (M : Model 𝕃 ι) (M₀ : Model K ι)
    (hX : ∀ b a₁ a₂ a₃ a₄, HasRes (M.X b a₁ a₂ a₃ a₄) (M₀.X b a₁ a₂ a₃ a₄))
    (hK : ∀ i, HasRes (M.K i : 𝕃) (M₀.K i : K)) (hb : M.base = M₀.base) (D : Code E) :
    HasRes (value M D) (value M₀ D) := by
  unfold value weight xw jw uf
  refine hasRes_sum _ fun L _ => ((hasRes_multiset_prod _ fun x _ => hX _ _ _ _ _).mul
    (hasRes_multiset_prod _ fun j _ => hasRes_ite _ ?_ hasRes_zero)).mul
    (hasRes_prod _ fun e _ => ?_)
  · rw [Units.val_zpow_eq_zpow_val, Units.val_zpow_eq_zpow_val]
    exact (hK _).zpow (Units.ne_zero _) _
  · rw [hb]; split_ifs <;> first | exact hasRes_one | exact hasRes_zero

/-- **At `ℏ = 0` the coloured model is the identity model.** -/
theorem hasRes_value_rModel (d : ℕ) {E : Type*} [Fintype E] [DecidableEq E] (D : Code E) :
    HasRes (value (rModel (sH : 𝕃) sH_ne_zero d) D) (value (idModel K (0 : Fin (d + 1))) D) := by
  refine hasRes_value _ _ (fun b uin uout oin oout => ?_) (fun r => ?_) rfl D
  · cases b
    · simp only [rModel, idModel, Bool.false_eq_true, ↓reduceIte]
      refine (mres_rCheckInv d _ _).congr ?_
      rw [flipMat_apply]
      simp only [Prod.swap_prod_mk, Prod.mk.injEq]
      exact if_congr and_comm rfl rfl
    · simp only [rModel, idModel, ↓reduceIte]
      refine (mres_rCheckMat d _ _).congr ?_
      rw [flipMat_apply]
      simp only [Prod.swap_prod_mk, Prod.mk.injEq]
  · rw [LinkDiagram.rModel_K]
    exact (hasRes_sH.zpow one_ne_zero _).congr (by simp [idModel])

/-! ### The normalised coloured Jones polynomial -/

theorem hint (d : ℕ) : ∀ k, 0 < k → k ≤ 2 * d → qint ((sH : 𝕃) ^ 2) k ≠ 0 :=
  fun _ hk _ => qint_sH_ne_zero hk

/-- **The normalised coloured Jones polynomial** in colour `N = d + 1`, with `q = e^ℏ`:
`J'_N(D) = [N]⁻¹ θ^{−writhe D} ⟨D⟩_N ∈ K((ℏ))`. -/
noncomputable def colouredJones (d : ℕ) (D : Bundled.{u}) : 𝕃 :=
  (qint ((sH : 𝕃) ^ 2) (d + 1))⁻¹ *
    normValue (rModel (sH : 𝕃) sH_ne_zero d) (thetaU (sH : 𝕃) sH_ne_zero d) D

/-- **`J'_N` is a Reidemeister invariant.** -/
theorem colouredJones_eq (d : ℕ) {D D' : Bundled.{u}} (h : ReidemeisterEquiv D D') :
    colouredJones (K := K) d D = colouredJones d D' := by
  unfold colouredJones
  rw [normValue_eq (rModel_invariant (sH : 𝕃) sH_ne_zero d hq2 (hint d)) h]

theorem hasRes_unit_zpow (v : 𝕃ˣ) (hv : HasRes (v : 𝕃) 1) (n : ℤ) :
    HasRes ((v ^ n : 𝕃ˣ) : 𝕃) 1 := by
  rw [Units.val_zpow_eq_zpow_val]; exact (hv.zpow one_ne_zero n).congr (one_zpow n)

theorem hasRes_thetaU_inv (d : ℕ) : HasRes (((thetaU (sH : 𝕃) sH_ne_zero d)⁻¹ : 𝕃ˣ) : 𝕃) 1 := by
  rw [Units.val_inv_eq_inv_val]
  have h : HasRes ((thetaU (sH : 𝕃) sH_ne_zero d : 𝕃ˣ) : 𝕃) 1 :=
    (hasRes_sH.zpow one_ne_zero ((d : ℤ) * (d + 2))).congr (one_zpow _)
  exact (h.inv one_ne_zero).congr inv_one

/-- **The constant term of `J'_N(D)`** is `N⁻¹` times the identity-model count of `D`. -/
theorem hasRes_colouredJones (d : ℕ) (D : Bundled.{u}) :
    HasRes (colouredJones d D) (((d + 1 : ℕ) : K)⁻¹ * value (idModel K (0 : Fin (d + 1))) D.code) := by
  unfold colouredJones normValue
  exact (((hasRes_qint_sH (d + 1)).inv (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero d))).mul
    ((hasRes_unit_zpow _ (hasRes_thetaU_inv d) _).mul (hasRes_value_rModel d D.code))).congr
    (by rw [one_mul])


/-! ### Braid closures: the identity model counts labellings constant on cycles -/

section Closure

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ}

/-- The matrix of a permutation of strand positions: `a ↦ a ∘ σ`. -/
def permMat (σ : Equiv.Perm (Fin (m + 1))) : Matrix (Fin (m + 1) → ι) (Fin (m + 1) → ι) K :=
  Matrix.of fun a c => if c = a ∘ σ then 1 else 0

omit [CharZero K] [Fintype ι] in
theorem permMat_one : permMat (K := K) (ι := ι) (1 : Equiv.Perm (Fin (m + 1))) = 1 := by
  ext a c
  simp [permMat, Matrix.one_apply, eq_comm]

omit [CharZero K] in
theorem permMat_mul (σ τ : Equiv.Perm (Fin (m + 1))) :
    permMat (K := K) (ι := ι) σ * permMat τ = permMat (σ * τ) := by
  ext a c
  simp only [permMat, Matrix.mul_apply, Matrix.of_apply, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, Equiv.Perm.coe_mul]
  rfl

omit [CharZero K] [Fintype ι] in
/-- A level matrix of the identity model is the matrix of the transposition of its two strands. -/
theorem levelMat_idModel (b : ι) (x : Fin m × Bool) :
    levelMat (idModel K b) x = permMat (K := K) (Equiv.swap x.1.castSucc x.1.succ) := by
  obtain ⟨i, t⟩ := x
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ i).ne
  ext a c
  have key : (c = a ∘ Equiv.swap i.castSucc i.succ) ↔
      ((∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p) ∧
        a i.succ = c i.castSucc ∧ a i.castSucc = c i.succ) := by
    constructor
    · rintro rfl
      refine ⟨fun p h1 h2 => ?_, ?_, ?_⟩
      · simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
      · simp
      · simp
    · rintro ⟨h, h1, h2⟩
      funext p
      by_cases p1 : p = i.castSucc
      · subst p1; simp [h1]
      · by_cases p2 : p = i.succ
        · subst p2; simp [h2]
        · simp [Equiv.swap_apply_of_ne_of_ne p1 p2, h p p1 p2]
  simp only [levelMat, idModel, permMat, Matrix.of_apply]
  cases t
  · simp only [Bool.false_eq_true, ↓reduceIte, ← ite_and]
    exact if_congr (by rw [key]; tauto) rfl rfl
  · simp only [↓reduceIte, ← ite_and]
    exact if_congr key.symm rfl rfl

/-- The permutation of strand positions of a braid word. -/
def wordPerm (w : List (Fin m × Bool)) : Equiv.Perm (Fin (m + 1)) :=
  (w.map fun x => Equiv.swap x.1.castSucc x.1.succ).prod

omit [CharZero K] in
theorem prod_levelMat_idModel (b : ι) (w : List (Fin m × Bool)) :
    (w.map (levelMat (idModel K b))).prod = permMat (K := K) (wordPerm w) := by
  induction w with
  | nil => simp [wordPerm, permMat_one]
  | cons x w ih =>
      rw [List.map_cons, List.prod_cons, ih, levelMat_idModel, permMat_mul]
      simp [wordPerm]

omit [CharZero K] [Fintype ι] [DecidableEq ι] in
/-- A labelling fixed by a permutation is constant on each of its cycles. -/
theorem apply_zpow_of_comp_eq {π : Equiv.Perm (Fin (m + 1))} {a : Fin (m + 1) → ι}
    (ha : a ∘ π = a) (n : ℤ) (p : Fin (m + 1)) : a ((π ^ n) p) = a p := by
  have hN : ∀ k : ℕ, ∀ p, a ((π ^ k) p) = a p := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
        intro p
        rw [pow_succ, Equiv.Perm.mul_apply, ih]
        exact congrFun ha p
  rcases n with k | k
  · exact hN k p
  · rw [zpow_negSucc]
    conv_rhs => rw [← Equiv.Perm.apply_inv_self (π ^ (k + 1)) p]
    exact (hN (k + 1) _).symm

omit [CharZero K] in
/-- **The identity model on a one-cycle braid closure counts constant labellings.** -/
theorem value_idModel_braidClosure (b : ι) (w : List (Fin m × Bool))
    (hcyc : ∀ i j, (wordPerm w).SameCycle i j) :
    value (idModel K b) (braidClosure w) = (Fintype.card ι : K) := by
  rw [value_braidClosure, prod_levelMat_idModel]
  simp only [idModel, Units.val_one, Finset.prod_const_one, one_mul, permMat, Matrix.of_apply]
  rw [Finset.sum_boole]
  congr 1
  have hset : (Finset.univ.filter fun a : Fin (m + 1) → ι => a = a ∘ wordPerm w) =
      Finset.univ.map ⟨fun x _ => x, fun x y h => congrFun h 0⟩ := by
    ext a
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map,
      Function.Embedding.coeFn_mk]
    constructor
    · intro ha
      refine ⟨a 0, funext fun p => ?_⟩
      obtain ⟨n, hn⟩ := hcyc 0 p
      rw [← hn, apply_zpow_of_comp_eq ha.symm]
    · rintro ⟨x, rfl⟩; rfl
  rw [hset, Finset.card_map, Finset.card_univ]

end Closure

/-! ### Knots: `J'_N(K) = 1` at `ℏ = 0` -/

/-- **The closure of a one-cycle braid word has `J'_N = 1` at `q = 1`**, for every colour. -/
theorem hasRes_colouredJones_braidClosure (d : ℕ) {m : ℕ} (w : List (Fin m × Bool))
    (hcyc : ∀ i j, (wordPerm w).SameCycle i j) :
    HasRes (colouredJones d (⟨_, braidClosure w⟩ : Bundled.{0})) (1 : K) := by
  refine (hasRes_colouredJones d _).congr ?_
  rw [value_idModel_braidClosure _ w hcyc, Fintype.card_fin]
  exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero d))

/-- A diagram that is Reidemeister equivalent to the closure of a braid word whose permutation is
one cycle: a knot presented as a braid closure. -/
def IsKnotClosure (D : Bundled.{0}) : Prop :=
  ∃ (m : ℕ) (w : List (Fin m × Bool)), (∀ i j, (wordPerm w).SameCycle i j) ∧
    ReidemeisterEquiv D ⟨_, braidClosure w⟩

/-- **`J'_N(K)|_{q=1} = 1` for every knot presented as a braid closure**, in every colour. -/
theorem hasRes_colouredJones_of_isKnotClosure {D : Bundled.{0}} (hD : IsKnotClosure D) (d : ℕ) :
    HasRes (colouredJones d D) (1 : K) := by
  obtain ⟨m, w, hcyc, h⟩ := hD
  rw [colouredJones_eq d h]
  exact hasRes_colouredJones_braidClosure d w hcyc

/-- The trefoil, the closure of `σ₁³` on two strands, is a knot closure. -/
theorem isKnotClosure_trefoil :
    IsKnotClosure ⟨_, braidClosure ([(0, true), (0, true), (0, true)] : List (Fin 1 × Bool))⟩ :=
  ⟨1, _, by decide, ReidemeisterEquiv.refl _⟩

/-! ### The knot convolution operator is unipotent -/

/-- The `ℏ`-expansion `c_N(K) ∈ K⟦ℏ⟧` of the normalised coloured Jones polynomial, with
`c_0 = 1`. It is unique, since `K⟦ℏ⟧ → K((ℏ))` is injective. -/
noncomputable def knotSeries {D : Bundled.{0}} (hD : IsKnotClosure D) : ℕ → K⟦X⟧
  | 0 => 1
  | d + 1 => Classical.choose (hasRes_colouredJones_of_isKnotClosure (K := K) hD d)

theorem ofPowerSeries_knotSeries {D : Bundled.{0}} (hD : IsKnotClosure D) (d : ℕ) :
    HahnSeries.ofPowerSeries ℤ K (knotSeries hD (d + 1)) = colouredJones d D :=
  (Classical.choose_spec (hasRes_colouredJones_of_isKnotClosure (K := K) hD d)).1

/-- **The knot convolution operator** `N ↦ c_N(K)`. -/
noncomputable def knotOp {D : Bundled.{0}} (hD : IsKnotClosure D) : ConvOp K⟦X⟧ :=
  ⟨knotSeries hD⟩

/-- **Every knot's convolution operator is unipotent**, with no hypothesis on the series. -/
theorem isUnipotent_knotOp {D : Bundled.{0}} (hD : IsKnotClosure D) :
    IsUnipotent (knotOp (K := K) hD) := by
  intro N
  rcases N with _ | d
  · exact map_one _
  · exact (Classical.choose_spec (hasRes_colouredJones_of_isKnotClosure (K := K) hD d)).2

/-- **`c(K) = exp(log c(K))`** for every knot presented as a braid closure. -/
theorem knotOp_eq_expOp_logOp {D : Bundled.{0}} (hD : IsKnotClosure D) :
    expOp (logOp (knotOp (K := K) hD)) = knotOp hD :=
  expOp_logOp (isUnipotent_knotOp hD)

end QOU.Mass.QuantumSl2.ColouredJones
