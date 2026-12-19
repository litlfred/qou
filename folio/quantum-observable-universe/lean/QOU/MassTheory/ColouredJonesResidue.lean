import QOU.MassTheory.QuantumSl2LaurentResidue
import QOU.Observations.KnotConvolutionLog
import Mathlib.GroupTheory.Perm.Cycle.Basic
import MathlibExt.PermInvApply

/-!
# The coloured Jones polynomial of a knot is `1` at `q = 1`

Let `K` be a commutative `ℚ`-algebra (for example a field of characteristic `0`). Over the Laurent
series ring `K((ℏ))` take `s = e^{ℏ/2}` with inverse `s⁻¹ = e^{−ℏ/2}`, so `q = s² = e^ℏ`.
For each colour `N = d + 1` the ring model `rModelOf s s⁻¹ d` of `QuantumSl2LinkDiagramRing` is
Reidemeister invariant (`rModelOf_invariant`: `s` is a unit and every `1 − s^m`, `m ≠ 0`, is
`ℏ` times a unit, `genericUnits_sH`), so

  `J'_N(D) = [N]_q⁻¹ · θ^{−writhe D} · ⟨D⟩_N`

is an invariant of `ReidemeisterEquiv` (`colouredJones_eq`): the framing-corrected coloured Jones
polynomial divided by the quantum integer `[N]`, a unit of `K⟦ℏ⟧` with residue `N`.

**Every entry of the model lies in `K⟦ℏ⟧`.** At `ℏ = 0` the R-matrix coefficients
`c_n = q^{n(n−1)/2}(q − q⁻¹)ⁿ/[n]!` vanish for `n ≥ 1`, the Cartan factor and the turn weights
become `1`, so `Ř` reduces to the flip and the model reduces to the identity model `idModel`,
which passes labels straight through (`hasRes_value_rModelOf`). Hence the constant term of
`J'_N(D)` is `N⁻¹` times the number of labellings constant along each component of `D`
(`hasRes_colouredJones`).

**Knots.** For the closure of a braid word whose permutation is one cycle, a labelling constant
along the single component is a constant function, so the count is `N` and
`J'_N(K)|_{ℏ=0} = 1` (`hasRes_colouredJones_braidClosure`). The same holds for every diagram
Reidemeister equivalent to such a closure (`hasRes_colouredJones_of_isKnotClosure`).

**Convolution operators.** Over a field of characteristic `0`, the ℏ-expansions
`c_N(K) ∈ K⟦ℏ⟧` form a knot convolution operator `knotOp` which is unipotent without hypothesis
(`isUnipotent_knotOp`), so it is the exponential of its logarithm (`knotOp_eq_expOp_logOp`); the
logarithm (`KnotConvolutionLog`) is stated over a field.

Scope: the knot is given as a braid closure with one-cycle permutation, or anything Reidemeister
equivalent to one. The code layer of `LinkDiagramCode` carries no planarity data and Alexander's
theorem is not formalised here. Pure algebra over a commutative `ℚ`-algebra (§7c); `exp` is the
formal power series, no analysis. No measured values.

-- Ref: [turaev1988] Turaev, Invent. Math. 92 (1988) 527–553
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XVII
-- Ref: [habiro2008] Habiro, "A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres", Invent. Math. 171 (2008)
-/

namespace QOU.Mass.QuantumSl2.ColouredJones

open PowerSeries Matrix
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Residue
open QOU.Mass.QuantumSl2.LinkDiagramRing (rModelOf rModelOf_invariant rCheckInvOf thetaUOf sUnit
  qWtUOf)
open QOU.SchurWeyl.GenericParameter (GenericUnits rzpow inverse_eq_of_mul_eq_one)
open PLDiagram
open QOU.Observations.KnotConvolutionOperator (ConvOp IsUnipotent expOp logOp expOp_logOp)

universe u

variable {K : Type*} [CommRing K] [Algebra ℚ K]

local notation "𝕃" => HahnSeries ℤ K

/-! ### `s = e^{ℏ/2}`, `s⁻¹ = e^{−ℏ/2}` and `q = s² = e^ℏ` -/

/-- `e^{cℏ} ∈ K((ℏ))` for a rational `c`. -/
noncomputable def eH (c : ℚ) : 𝕃 := HahnSeries.ofPowerSeries ℤ K (rescale (algebraMap ℚ K c) (exp K))

/-- `s = e^{ℏ/2}`. -/
noncomputable def sH : 𝕃 := eH (1 / 2)

/-- `s⁻¹ = e^{−ℏ/2}`. -/
noncomputable def siH : 𝕃 := eH (-1 / 2)

omit [Algebra ℚ K] in
theorem constantCoeff_rescale (f : K⟦X⟧) (a : K) : constantCoeff (rescale a f) = constantCoeff f := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, pow_zero, one_mul,
    coeff_zero_eq_constantCoeff_apply]

theorem eH_mul_eH (a b : ℚ) : (eH a : 𝕃) * eH b = eH (a + b) := by
  rw [eH, eH, eH, ← map_mul, exp_mul_exp_eq_exp_add, map_add]

theorem eH_zero : (eH 0 : 𝕃) = 1 := by
  rw [eH, map_zero, rescale_zero, RingHom.comp_apply, constantCoeff_exp, map_one, map_one]

theorem eH_pow (c : ℚ) (k : ℕ) : (eH c : 𝕃) ^ k = eH (k * c) := by
  induction k with
  | zero => simp [eH_zero]
  | succ k ih => rw [pow_succ, ih, eH_mul_eH]; push_cast; ring_nf

theorem hasRes_eH (c : ℚ) : HasRes (eH c : 𝕃) 1 := by
  refine ⟨_, rfl, ?_⟩
  rw [constantCoeff_rescale, constantCoeff_exp]

theorem sH_mul_siH : (sH : 𝕃) * siH = 1 := by
  rw [sH, siH, eH_mul_eH, show (1 / 2 : ℚ) + -1 / 2 = 0 by norm_num, eH_zero]

theorem hasRes_sH : HasRes (sH : 𝕃) 1 := hasRes_eH _

theorem hasRes_siH : HasRes (siH : 𝕃) 1 := hasRes_eH _

/-- `1 − e^{aℏ} = ℏ · g` with `g(0) = −a`, in `K⟦ℏ⟧`. -/
theorem one_sub_rescale_exp (a : K) :
    (1 : K⟦X⟧) - rescale a (exp K)
      = X * PowerSeries.mk fun n => -(a ^ (n + 1) * coeff (n + 1) (exp K)) := by
  ext n
  rcases n with _ | n
  · rw [coeff_zero_X_mul, map_sub, coeff_rescale]
    simp [coeff_zero_eq_constantCoeff_apply, constantCoeff_exp]
  · rw [coeff_succ_X_mul, coeff_mk, map_sub, coeff_rescale, coeff_one]
    simp

omit [Algebra ℚ K] in
theorem isUnit_hbar : IsUnit (HahnSeries.ofPowerSeries ℤ K X) := by
  rw [HahnSeries.ofPowerSeries_X]
  refine IsUnit.of_mul_eq_one (HahnSeries.single (-1 : ℤ) (1 : K)) ?_
  rw [HahnSeries.single_mul_single, add_neg_cancel, mul_one]
  rfl

/-- **`1 − e^{cℏ}` is a unit of `K((ℏ))` for every rational `c ≠ 0`**: it is `ℏ` times a power
series with constant term `−c`. -/
theorem isUnit_one_sub_eH {c : ℚ} (hc : c ≠ 0) : IsUnit (1 - (eH c : 𝕃)) := by
  have ha : IsUnit (algebraMap ℚ K c) := (isUnit_iff_ne_zero.mpr hc).map _
  rw [eH, ← map_one (HahnSeries.ofPowerSeries ℤ K), ← map_sub, one_sub_rescale_exp, map_mul]
  refine isUnit_hbar.mul (IsUnit.map _ (PowerSeries.isUnit_iff_constantCoeff.mpr ?_))
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_mk, zero_add, pow_one, coeff_exp]
  simpa using ha.neg

theorem inverse_sH : Ring.inverse (sH : 𝕃) = siH := inverse_eq_of_mul_eq_one sH_mul_siH

theorem rzpow_sH (m : ℤ) : rzpow (sH : 𝕃) m = eH (m / 2) := by
  rw [rzpow, inverse_sH, sH, siH, eH_pow, eH_pow, eH_mul_eH]
  congr 1
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩ <;> simp <;> ring

/-- **`s = e^{ℏ/2}` is generic**: every `1 − s^m`, `m ≠ 0`, is a unit. -/
theorem genericUnits_sH : GenericUnits (sH : 𝕃) := by
  intro m hm
  rw [rzpow_sH]
  exact isUnit_one_sub_eH (div_ne_zero (Int.cast_ne_zero.mpr hm) two_ne_zero)

/-! ### Quantum integers have integer residues -/

theorem isUnit_natCast_succ (n : ℕ) : IsUnit ((n + 1 : ℕ) : K) := by
  rw [← map_natCast (algebraMap ℚ K)]
  exact (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n))).map _

omit [Algebra ℚ K] in
theorem hasRes_qintOf {q qi : 𝕃} (hq : HasRes q (1 : K)) (hqi : HasRes qi (1 : K)) (k : ℕ) :
    HasRes (qintOf q qi k) (k : K) := by
  rw [qintOf]
  refine (hasRes_sum _ fun i _ => (hq.pow i).mul (hqi.pow (k - 1 - i))).congr ?_
  simp

theorem hasRes_q : HasRes ((sH : 𝕃) ^ 2) 1 := (hasRes_sH.pow 2).congr (one_pow 2)

theorem hasRes_qi : HasRes ((siH : 𝕃) ^ 2) 1 := (hasRes_siH.pow 2).congr (one_pow 2)

theorem hasRes_qintOf_sH (k : ℕ) : HasRes (qintOf ((sH : 𝕃) ^ 2) (siH ^ 2) k) (k : K) :=
  hasRes_qintOf hasRes_q hasRes_qi k

theorem hasRes_qfactOf (n : ℕ) :
    HasRes (qfactOf ((sH : 𝕃) ^ 2) (siH ^ 2) n) (∏ k ∈ Finset.range n, ((k + 1 : ℕ) : K)) :=
  hasRes_prod _ fun k _ => hasRes_qintOf_sH (k + 1)

theorem isUnit_prod_succ (n : ℕ) : IsUnit (∏ k ∈ Finset.range n, ((k + 1 : ℕ) : K)) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.prod_range_succ]; exact ih.mul (isUnit_natCast_succ n)

/-- **`c_n` vanishes at `ℏ = 0` for `n ≥ 1`.** -/
theorem hasRes_rcoefOf (n : ℕ) : HasRes (rcoefOf (sH : 𝕃) siH n) ((0 : K) ^ n) := by
  have hd : HasRes ((sH : 𝕃) ^ 2 - siH ^ 2) 0 := (hasRes_q.sub hasRes_qi).congr (sub_self 1)
  refine (((hasRes_sH.pow _).mul (hd.pow n)).mul_inverse (hasRes_qfactOf n)
    (isUnit_prod_succ n)).congr ?_
  rcases n with _ | n
  · simp
  · simp

/-! ### The R-matrix reduces to the flip -/

section Flip

open QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

theorem hasRes_sUnit : HasRes ((sUnit (sH : 𝕃) siH sH_mul_siH : 𝕃ˣ) : 𝕃) ((1 : Kˣ) : K) :=
  hasRes_sH.congr Units.val_one.symm

theorem hasRes_zpowOf (n : ℤ) : HasRes (zpowOf (sH : 𝕃) siH sH_mul_siH n) 1 :=
  (hasRes_sUnit.units_zpow n).congr (by rw [one_zpow, Units.val_one])

variable (d : ℕ)

set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

omit [Algebra ℚ K] in
/-- A vector of `V` with coefficients in `K⟦ℏ⟧` is sent by an operator with coefficients in
`K⟦ℏ⟧` to such a vector. -/
theorem inPS_apply {f : Module.End 𝕃 (V 𝕃 d)} (hf : ∀ i j, ∃ r : K, HasRes (f (vb d j) i) r)
    {w : V 𝕃 d} (hw : ∀ k, ∃ r : K, HasRes (w k) r) (i : Fin (d + 1)) :
    ∃ r : K, HasRes (f w i) r := by
  choose rf hrf using hf
  choose rw hrw using hw
  have e : w = ∑ k, w k • vb d k := by
    funext c
    simp [Finset.sum_apply, Pi.single_apply]
  rw [e, map_sum, Finset.sum_apply]
  exact ⟨_, hasRes_sum _ fun k _ => by
    rw [LinearMap.map_smul, Pi.smul_apply, smul_eq_mul]; exact (hrw k).mul (hrf i k)⟩

omit [Algebra ℚ K] in
theorem inPS_pow {f : Module.End 𝕃 (V 𝕃 d)} (hf : ∀ i j, ∃ r : K, HasRes (f (vb d j) i) r) :
    ∀ (n : ℕ) (i j : Fin (d + 1)), ∃ r : K, HasRes ((f ^ n) (vb d j) i) r := by
  intro n
  induction n with
  | zero =>
    intro i j
    rw [pow_zero, Module.End.one_apply, vb_apply]
    exact ⟨_, hasRes_ite _ hasRes_one hasRes_zero⟩
  | succ n ih =>
    intro i j
    rw [pow_succ', Module.End.mul_apply]
    exact inPS_apply d hf (fun k => ih k j) i

theorem inPS_irrepE : ∀ i j : Fin (d + 1), ∃ r : K,
    HasRes (Alg.irrepE ((sH : 𝕃) ^ 2) (siH ^ 2) d (vb d j) i) r := by
  intro i j
  rw [Alg.irrepE_vb]
  split_ifs
  · exact ⟨0, hasRes_zero⟩
  · rw [Pi.smul_apply, smul_eq_mul, vb_apply]
    exact ⟨_, (hasRes_qintOf_sH _).mul (hasRes_ite _ hasRes_one hasRes_zero)⟩

theorem inPS_irrepF : ∀ i j : Fin (d + 1), ∃ r : K,
    HasRes (Alg.irrepF ((sH : 𝕃) ^ 2) (siH ^ 2) d (vb d j) i) r := by
  intro i j
  rw [Alg.irrepF_vb]
  split_ifs
  · rw [Pi.smul_apply, smul_eq_mul, vb_apply]
    exact ⟨_, (hasRes_qintOf_sH _).mul (hasRes_ite _ hasRes_one hasRes_zero)⟩
  · exact ⟨0, hasRes_zero⟩

omit [Algebra ℚ K] in
theorem ent_emb_tmul (a b : Module.End 𝕃 (V 𝕃 d)) (i j : Fin (d + 1) × Fin (d + 1)) :
    ent (emb d d (a ⊗ₜ b)) i j = a (vb d j.1) i.1 * b (vb d j.2) i.2 := by
  unfold ent
  rw [tbasis_apply, emb_tmul_apply, tbasis_repr_tmul]

/-- **At `ℏ = 0`, `S = Σ c_n Eⁿ ⊗ Fⁿ` is the identity.** -/
theorem hasRes_ent_rSum (i j : Fin (d + 1) × Fin (d + 1)) :
    HasRes (ent (emb d d (Alg.rSum (R := 𝕃) (A := Module.End 𝕃 (V 𝕃 d)) (B := Module.End 𝕃 (V 𝕃 d))
      (sH : 𝕃) siH (Alg.irrepE ((sH : 𝕃) ^ 2) (siH ^ 2) d) (Alg.irrepF ((sH : 𝕃) ^ 2) (siH ^ 2) d) d)) i j) (if i = j then 1 else 0) := by
  have e : ent (emb d d (Alg.rSum (R := 𝕃) (A := Module.End 𝕃 (V 𝕃 d)) (B := Module.End 𝕃 (V 𝕃 d))
      (sH : 𝕃) siH (Alg.irrepE ((sH : 𝕃) ^ 2) (siH ^ 2) d) (Alg.irrepF ((sH : 𝕃) ^ 2) (siH ^ 2) d) d)) i j
      = ∑ n ∈ Finset.range (d + 1), rcoefOf (sH : 𝕃) siH n *
          ((Alg.irrepE ((sH : 𝕃) ^ 2) (siH ^ 2) d ^ n) (vb d j.1) i.1
            * (Alg.irrepF ((sH : 𝕃) ^ 2) (siH ^ 2) d ^ n) (vb d j.2) i.2) := by
    unfold Alg.rSum
    simp only [map_sum, map_smul]
    unfold ent
    simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smul_apply, map_sum,
      LinearEquiv.map_smul, Finsupp.coe_finset_sum, Finsupp.smul_apply, smul_eq_mul]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← ent, ent_emb_tmul]
  rw [e, Finset.sum_range_succ']
  have hE := inPS_pow d (inPS_irrepE (K := K) d)
  have hF := inPS_pow d (inPS_irrepF (K := K) d)
  choose rE hrE using hE
  choose rF hrF using hF
  have h0 : HasRes ((Alg.irrepE ((sH : 𝕃) ^ 2) (siH ^ 2) d ^ 0) (vb d j.1) i.1
      * (Alg.irrepF ((sH : 𝕃) ^ 2) (siH ^ 2) d ^ 0) (vb d j.2) i.2)
      ((if i.1 = j.1 then 1 else 0) * (if i.2 = j.2 then 1 else 0)) := by
    simp only [pow_zero, Module.End.one_apply, vb_apply]
    exact (hasRes_ite _ hasRes_one hasRes_zero).mul (hasRes_ite _ hasRes_one hasRes_zero)
  refine ((hasRes_sum _ fun n _ => (hasRes_rcoefOf (n + 1)).mul
    ((hrE (n + 1) i.1 j.1).mul (hrF (n + 1) i.2 j.2))).add
    ((hasRes_rcoefOf 0).mul h0)).congr ?_
  obtain ⟨i1, i2⟩ := i
  obtain ⟨j1, j2⟩ := j
  simp only [pow_succ, mul_zero, zero_mul, Finset.sum_const_zero, pow_zero, one_mul, zero_add,
    Prod.mk.injEq]
  split_ifs <;> simp_all

/-- **At `ℏ = 0`, `Ř` is the flip.** -/
theorem hasRes_ent_rCheck (i j : Fin (d + 1) × Fin (d + 1)) :
    HasRes (ent (rCheck (sH : 𝕃) siH sH_mul_siH d) i j) (if i.swap = j then 1 else 0) := by
  have hfl : ∀ k : Fin (d + 1) × Fin (d + 1), ∀ l,
      ent (flip (R := 𝕃) d d : Module.End 𝕃 (V 𝕃 d ⊗[𝕃] V 𝕃 d)) l k
        = if l = k.swap then 1 else 0 := fun k l =>
    ent_of_apply d (j := k) (k := k.swap) (by rw [one_smul]; rfl) l
  have hth : ∀ k l : Fin (d + 1) × Fin (d + 1),
      ent (Alg.cartanTheta (sH : 𝕃) siH sH_mul_siH d d) l k
        = if l = k then zpowOf (sH : 𝕃) siH sH_mul_siH (wt d k.1 * wt d k.2) else 0 := fun k l =>
    ent_of_apply d (j := k) (k := k) (Alg.cartanTheta_tb (sH : 𝕃) siH sH_mul_siH d d k.1 k.2) l
  rw [rCheck, rMat_eq sH_mul_siH d, ent_mul]
  simp only [ent_mul, hfl, hth]
  refine (hasRes_sum _ fun k _ => (hasRes_ite _ hasRes_one hasRes_zero).mul
    (hasRes_sum _ fun l _ => (hasRes_ite _ (hasRes_zpowOf _) hasRes_zero).mul
      (hasRes_ent_rSum d l j))).congr ?_
  simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
    if_true]
  refine if_congr ⟨fun h => by rw [h, Prod.swap_swap], fun h => by rw [← h, Prod.swap_swap]⟩
    rfl rfl

/-- The residue of the cup coefficient `a_p`. -/
theorem hasRes_cupA (p : ℕ) :
    HasRes (cupA sH_mul_siH d p)
      ((-1) ^ p * (∏ k ∈ Finset.range p, ((k + 1 : ℕ) : K))
        * ∏ k ∈ Finset.range (d - p), ((k + 1 : ℕ) : K)) := by
  unfold cupA
  refine ((((hasRes_one.neg).pow p).mul (hasRes_zpowOf _)).mul (hasRes_qfactOf p)).mul
    (hasRes_qfactOf (d - p)) |>.congr ?_
  ring

theorem isUnit_cupA_res (p : ℕ) :
    IsUnit ((-1 : K) ^ p * (∏ k ∈ Finset.range p, ((k + 1 : ℕ) : K))
      * ∏ k ∈ Finset.range (d - p), ((k + 1 : ℕ) : K)) :=
  ((isUnit_one.neg.pow p).mul (isUnit_prod_succ p)).mul (isUnit_prod_succ (d - p))

/-- **At `ℏ = 0`, `Ř⁻¹` is the flip**, read through crossing symmetry
`Ř⁻¹_{(y₁,y₂),(x₁,x₂)} = b_{x₁} a_{m−y₂} Ř_{(m−x₁,y₁),(x₂,m−y₂)}`. -/
theorem hasRes_ent_rCheckInv (i j : Fin (d + 1) × Fin (d + 1)) :
    HasRes (ent (Ring.inverse (rCheck (sH : 𝕃) siH sH_mul_siH d)) i j)
      (if i.swap = j then 1 else 0) := by
  obtain ⟨y1, y2⟩ := i
  obtain ⟨x1, x2⟩ := j
  have hu := QOU.Mass.QuantumSl2.LinkDiagramRing.isUnit_hu sH_mul_siH (genericUnits_sH (K := K))
  have hfact := QOU.Mass.QuantumSl2.LinkDiagramRing.isUnit_qfactOf sH_mul_siH
    (genericUnits_sH (K := K)) (2 * d)
  rw [ent_rCheckInv sH_mul_siH d hu hfact]
  refine (((hasRes_cupA d (d - x1)).inverse (isUnit_cupA_res d _)).mul
    (hasRes_cupA d y2.rev)).mul (hasRes_ent_rCheck d _ _) |>.congr ?_
  simp only [Prod.swap_prod_mk, Prod.mk.injEq, Fin.rev_inj]
  by_cases h : y1 = x2 ∧ x1 = y2
  · obtain ⟨rfl, rfl⟩ := h
    rw [if_pos ⟨rfl, rfl⟩, if_pos ⟨rfl, rfl⟩, mul_one, val_rev_eq]
    exact Ring.inverse_mul_cancel _ (isUnit_cupA_res d _)
  · rw [if_neg h, if_neg (fun h' => h ⟨h'.2, h'.1.symm⟩), mul_zero]

end Flip

/-! ### The state sum at `ℏ = 0` -/

omit [Algebra ℚ K] in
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
  · exact (hK _).units_zpow _
  · rw [hb]; split_ifs <;> first | exact hasRes_one | exact hasRes_zero

/-- **At `ℏ = 0` the coloured model is the identity model.** -/
theorem hasRes_value_rModelOf (d : ℕ) {E : Type*} [Fintype E] [DecidableEq E] (D : Code E) :
    HasRes (value (rModelOf (sH : 𝕃) siH sH_mul_siH d) D)
      (value (idModel K (0 : Fin (d + 1))) D) := by
  refine hasRes_value _ _ (fun b uin uout oin oout => ?_) (fun r => ?_) rfl D
  · cases b
    · simp only [rModelOf, rCheckInvOf, idModel, Bool.false_eq_true, ↓reduceIte]
      refine (hasRes_ent_rCheckInv d _ _).congr ?_
      simp only [Prod.swap_prod_mk, Prod.mk.injEq]
      exact if_congr and_comm rfl rfl
    · simp only [rModelOf, idModel, ↓reduceIte]
      refine (hasRes_ent_rCheck d _ _).congr ?_
      simp only [Prod.swap_prod_mk, Prod.mk.injEq]
  · simp only [rModelOf, idModel, qWtUOf]
    exact (hasRes_sUnit.units_zpow _).congr (by rw [one_zpow])

/-! ### The normalised coloured Jones polynomial -/

/-- **The normalised coloured Jones polynomial** in colour `N = d + 1`, with `q = e^ℏ`:
`J'_N(D) = [N]⁻¹ θ^{−writhe D} ⟨D⟩_N ∈ K((ℏ))`. -/
noncomputable def colouredJones (d : ℕ) (D : Bundled.{u}) : 𝕃 :=
  Ring.inverse (qintOf ((sH : 𝕃) ^ 2) (siH ^ 2) (d + 1)) *
    normValue (rModelOf (sH : 𝕃) siH sH_mul_siH d) (thetaUOf (sH : 𝕃) siH sH_mul_siH d) D

/-- **`J'_N` is a Reidemeister invariant.** -/
theorem colouredJones_eq (d : ℕ) {D D' : Bundled.{u}} (h : ReidemeisterEquiv D D') :
    colouredJones (K := K) d D = colouredJones d D' := by
  unfold colouredJones
  rw [normValue_eq (rModelOf_invariant (sH : 𝕃) siH sH_mul_siH genericUnits_sH d) h]

theorem hasRes_thetaUOf_inv (d : ℕ) :
    HasRes (((thetaUOf (sH : 𝕃) siH sH_mul_siH d)⁻¹ : 𝕃ˣ) : 𝕃) 1 := by
  rw [thetaUOf, ← zpow_neg]
  exact (hasRes_sUnit.units_zpow _).congr (by rw [one_zpow, Units.val_one])

/-- **The constant term of `J'_N(D)`** is `N⁻¹` times the identity-model count of `D`. -/
theorem hasRes_colouredJones (d : ℕ) (D : Bundled.{u}) :
    HasRes (colouredJones d D)
      (Ring.inverse ((d + 1 : ℕ) : K) * value (idModel K (0 : Fin (d + 1))) D.code) := by
  unfold colouredJones normValue
  have hN : HasRes (qintOf ((sH : 𝕃) ^ 2) (siH ^ 2) (d + 1)) ((d + 1 : ℕ) : K) :=
    hasRes_qintOf_sH (d + 1)
  have hθ : HasRes ((((thetaUOf (sH : 𝕃) siH sH_mul_siH d)⁻¹ ^ writhe D.code : 𝕃ˣ)) : 𝕃) 1 := by
    rw [thetaUOf, ← zpow_neg, ← zpow_mul]
    exact (hasRes_sUnit.units_zpow _).congr (by rw [one_zpow, Units.val_one])
  exact ((hN.inverse (isUnit_natCast_succ d)).mul (hθ.mul (hasRes_value_rModelOf d D.code))).congr
    (by rw [one_mul])

/-! ### Braid closures: the identity model counts labellings constant on cycles -/

section Closure

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ}

/-- The matrix of a permutation of strand positions: `a ↦ a ∘ σ`. -/
def permMat (σ : Equiv.Perm (Fin (m + 1))) : Matrix (Fin (m + 1) → ι) (Fin (m + 1) → ι) K :=
  Matrix.of fun a c => if c = a ∘ σ then 1 else 0

omit [Algebra ℚ K] [Fintype ι] in
theorem permMat_one : permMat (K := K) (ι := ι) (1 : Equiv.Perm (Fin (m + 1))) = 1 := by
  ext a c
  simp [permMat, Matrix.one_apply, eq_comm]

omit [Algebra ℚ K] in
theorem permMat_mul (σ τ : Equiv.Perm (Fin (m + 1))) :
    permMat (K := K) (ι := ι) σ * permMat τ = permMat (σ * τ) := by
  ext a c
  simp only [permMat, Matrix.mul_apply, Matrix.of_apply, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, Equiv.Perm.coe_mul]
  rfl

omit [Algebra ℚ K] [Fintype ι] in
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

omit [Algebra ℚ K] in
theorem prod_levelMat_idModel (b : ι) (w : List (Fin m × Bool)) :
    (w.map (levelMat (idModel K b))).prod = permMat (K := K) (wordPerm w) := by
  induction w with
  | nil => simp [wordPerm, permMat_one]
  | cons x w ih =>
      rw [List.map_cons, List.prod_cons, ih, levelMat_idModel, permMat_mul]
      simp [wordPerm]

omit [Algebra ℚ K] [Fintype ι] [DecidableEq ι] in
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

omit [Algebra ℚ K] in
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
  exact Ring.inverse_mul_cancel _ (isUnit_natCast_succ d)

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

/-! ### The knot convolution operator is unipotent

The logarithm of `KnotConvolutionLog` is stated over a commutative `ℚ`-algebra, like the rest of
this file; this section uses the theorems above at `K = F`. -/

section ConvolutionOperator

variable {F : Type*} [CommRing F] [Algebra ℚ F]

/-- The `ℏ`-expansion `c_N(K) ∈ K⟦ℏ⟧` of the normalised coloured Jones polynomial, with
`c_0 = 1`. It is unique, since `K⟦ℏ⟧ → K((ℏ))` is injective. -/
noncomputable def knotSeries {D : Bundled.{0}} (hD : IsKnotClosure D) : ℕ → F⟦X⟧
  | 0 => 1
  | d + 1 => Classical.choose (hasRes_colouredJones_of_isKnotClosure (K := F) hD d)

theorem ofPowerSeries_knotSeries {D : Bundled.{0}} (hD : IsKnotClosure D) (d : ℕ) :
    HahnSeries.ofPowerSeries ℤ F (knotSeries hD (d + 1)) = colouredJones d D :=
  (Classical.choose_spec (hasRes_colouredJones_of_isKnotClosure (K := F) hD d)).1

/-- **The knot convolution operator** `N ↦ c_N(K)`. -/
noncomputable def knotOp {D : Bundled.{0}} (hD : IsKnotClosure D) : ConvOp F⟦X⟧ :=
  ⟨knotSeries hD⟩

/-- **Every knot's convolution operator is unipotent**, with no hypothesis on the series. -/
theorem isUnipotent_knotOp {D : Bundled.{0}} (hD : IsKnotClosure D) :
    IsUnipotent (knotOp (F := F) hD) := by
  intro N
  rcases N with _ | d
  · exact map_one _
  · exact (Classical.choose_spec (hasRes_colouredJones_of_isKnotClosure (K := F) hD d)).2

/-- **`c(K) = exp(log c(K))`** for every knot presented as a braid closure. -/
theorem knotOp_eq_expOp_logOp {D : Bundled.{0}} (hD : IsKnotClosure D) :
    expOp (logOp (knotOp (F := F) hD)) = knotOp hD :=
  expOp_logOp (isUnipotent_knotOp hD)

end ConvolutionOperator

end QOU.Mass.QuantumSl2.ColouredJones
