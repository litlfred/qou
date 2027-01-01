import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import BraidKnotOctonion.QuantumSl2RMatrixEnd

/-!
# QOU.AlgebraicSubstrate.quantum_gap_collapse

Collapse of the quantum gap under the classical limit functor L.
Item 1, Planck constant → 0; item 2, the Jackson q-derivative of a
polynomial → its ordinary derivative; item 4, Reeb period → +∞
(`quantum_gap_collapse`). Item 3, braiding trivialization: a monoidal
functor into a symmetric category that sends each braiding to the
symmetric swap (clause 3 of `ClassicalLimitFunctor`) kills the double
braiding (`braiding_monodromy_collapse`), and the `R`-matrix of `U_q(sl₂)`
is the identity at `q = 1` (`rMat_one`) and tends to it entry by entry when
`q → 1` (`rMat_tendsto_one`). `quantum_gap_collapse_every_item`
states all four items.

LaTeX label: `thm:quantum-gap-collapse`

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

set_option autoImplicit false


open Filter Topology

namespace QOU.AlgebraicSubstrate

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. The
    algebraic indeterminate lives here; the analytic degenerations
    below are stated after the archimedean specialisation `ι : R_q → ℝ`,
    `q ↦ q₀`, since `nhdsWithin`/`atTop`/ordering require an ordered
    topological field (§7c: archimedean constructs ⇒ `ℝ`). -/
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- The Planck constant as a plain real function: ℏ(q) = 1 - q⁻¹.
    Archimedean specialisation of the formal `1 - q⁻¹` to real `q`. -/
noncomputable def planck (q : ℝ) : ℝ := 1 - q⁻¹

/-- The Reeb period as a plain real function: Ω(q) = (1 - q⁻¹)⁻¹. -/
noncomputable def reebPeriod (q : ℝ) : ℝ := (planck q)⁻¹

/-- ℏ(1) = 0. -/
@[simp] theorem planck_one : planck 1 = 0 := by
  simp [planck, inv_one]

/-- For q > 1, ℏ(q) > 0. -/
theorem planck_pos {q : ℝ} (hq : 1 < q) : 0 < planck q := by
  simp only [planck]
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

/-- For q > 1, ℏ(q) ≠ 0. -/
theorem planck_ne_zero {q : ℝ} (hq : 1 < q) : planck q ≠ 0 :=
  ne_of_gt (planck_pos hq)

/-- **Quantum gap collapse (part 1)**: ℏ_q → 0 as q → 1⁺.

    Since ℏ(q) = 1 - q⁻¹ is continuous and ℏ(1) = 0, this follows
    from continuity of subtraction and inversion at q = 1 ≠ 0. -/
-- Ref: [leitner2026] Chapter 8, Section 5
theorem planck_tendsto_zero :
    Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (nhds 0) := by
  rw [← planck_one]
  exact (Tendsto.const_sub _
    (continuousAt_inv₀ (by norm_num : (1:ℝ) ≠ 0))).mono_left nhdsWithin_le_nhds

/-- **Quantum gap collapse (part 2)**: |Ω_q| → ∞ as q → 1⁺.

    Since Ω(q) = ℏ(q)⁻¹ and ℏ(q) → 0⁺ from the right,
    the Reeb period diverges. -/
-- Ref: [leitner2026] Chapter 8, Section 5
theorem reeb_period_tendsto_atTop :
    Tendsto (fun q => |reebPeriod q|)
      (nhdsWithin 1 (Set.Ioi 1)) atTop := by
  -- planck q → 0⁺ as q → 1⁺ (planck_tendsto_zero), and planck q > 0
  -- for q > 1 (planck_pos). The inverse of a positive function tending
  -- to 0⁺ tends to +∞; the absolute value then also tends to +∞.
  -- Ref: [leitner2026] Chapter 8, Section 5
  have hgt : Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      planck_tendsto_zero
    filter_upwards [self_mem_nhdsWithin] with q hq
    exact planck_pos hq
  have h : Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop :=
    hgt.inv_tendsto_nhdsGT_zero
  exact tendsto_abs_atTop_atTop.comp h

/-- **Reeb period divergence**: Ω_q → +∞ as q → 1⁺ (without absolute value). -/
theorem reebPeriod_tendsto_atTop :
    Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop := by
  have hgt : Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      planck_tendsto_zero
    filter_upwards [self_mem_nhdsWithin] with q hq
    exact planck_pos hq
  exact hgt.inv_tendsto_nhdsGT_zero

/-- The **Jackson q-derivative** of `f : ℝ → ℝ` at `z`:
    `D_q f(z) = (f(qz) − f(z)) / ((q − 1) z)`. -/
noncomputable def jacksonDeriv (q : ℝ) (f : ℝ → ℝ) (z : ℝ) : ℝ :=
  (f (q * z) - f z) / ((q - 1) * z)

/-- **Differential smoothing**: at `z ≠ 0`, the Jackson q-derivative of a
    function differentiable at `z` tends to its derivative as `q → 1`
    (`q ≠ 1`). `D_q f(z)` is the difference quotient of `f` between `z`
    and `qz`, and `qz → z` through points `≠ z`. -/
theorem jacksonDeriv_tendsto {f : ℝ → ℝ} {f' z : ℝ} (hz : z ≠ 0)
    (hf : HasDerivAt f f' z) :
    Tendsto (fun q => jacksonDeriv q f z) (𝓝[≠] 1) (𝓝 f') := by
  have hs := hasDerivAt_iff_tendsto_slope.mp hf
  have hmap : Tendsto (fun q : ℝ => q * z) (𝓝[≠] 1) (𝓝[≠] z) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun q : ℝ => q * z) (𝓝 1) (𝓝 (1 * z)) :=
        (continuous_id.mul continuous_const).tendsto 1
      rw [one_mul] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      intro h
      apply hq
      have : (q - 1) * z = 0 := by
        simp only [Set.mem_singleton_iff] at h; linarith [h]
      rcases mul_eq_zero.mp this with h1 | h1
      · simpa [sub_eq_zero] using h1
      · exact absurd h1 hz
  refine (hs.comp hmap).congr (fun q => ?_)
  simp only [Function.comp, slope_def_field, jacksonDeriv]
  congr 1
  ring

/-- Jackson derivative of a monomial: `D_q z^n = [n]_q z^(n-1)` with
    `[n]_q = 1 + q + ⋯ + q^(n-1)`. -/
theorem jacksonDeriv_pow {q z : ℝ} (hq : q ≠ 1) (hz : z ≠ 0) (n : ℕ) :
    jacksonDeriv q (fun x => x ^ n) z =
      (∑ k ∈ Finset.range n, q ^ k) * z ^ (n - 1) := by
  have hq' : q - 1 ≠ 0 := sub_ne_zero.mpr hq
  unfold jacksonDeriv
  rw [div_eq_iff (mul_ne_zero hq' hz)]
  rcases n with _ | m
  · simp
  · have g := geom_sum_mul q (m + 1)
    simp only [Nat.add_sub_cancel]
    rw [mul_pow]
    calc q ^ (m + 1) * z ^ (m + 1) - z ^ (m + 1)
          = (q ^ (m + 1) - 1) * z ^ (m + 1) := by ring
      _ = _ := by rw [← g, pow_succ]; ring

/-- `[n]_q = 1 + q + ⋯ + q^(n-1) → n` as `q → 1`. -/
theorem qNat_tendsto (n : ℕ) :
    Tendsto (fun q : ℝ => ∑ k ∈ Finset.range n, q ^ k) (𝓝 1) (𝓝 (n : ℝ)) := by
  have hc : Continuous (fun q : ℝ => ∑ k ∈ Finset.range n, q ^ k) := by
    fun_prop
  simpa using hc.tendsto 1

/-- **Differential smoothing on polynomials**: `D_q p(z) → p'(z)` as
    `q → 1`, at every `z ≠ 0`. -/
theorem jacksonDeriv_polynomial_tendsto (p : Polynomial ℝ) {z : ℝ}
    (hz : z ≠ 0) :
    Tendsto (fun q => jacksonDeriv q (fun x => p.eval x) z) (𝓝[≠] 1)
      (𝓝 (p.derivative.eval z)) :=
  jacksonDeriv_tendsto hz (p.hasDerivAt z)

/-- **Quantum gap collapse (combined)**: under the classical limit
    q → 1, (1) the Planck constant tends to 0, (2) the Jackson
    q-derivative of every real polynomial tends to its ordinary
    derivative at each `z ≠ 0`, and (4) the Reeb period tends to +∞.
    Item 3 (braiding trivialization) is `braiding_monodromy_collapse`. -/
theorem quantum_gap_collapse :
    Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (nhds 0)
    ∧ (∀ (p : Polynomial ℝ) (z : ℝ), z ≠ 0 →
        Tendsto (fun q => jacksonDeriv q (fun x => p.eval x) z) (𝓝[≠] 1)
          (𝓝 (p.derivative.eval z)))
    ∧ Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop :=
  ⟨planck_tendsto_zero, fun p _ hz => jacksonDeriv_polynomial_tendsto p hz,
    reebPeriod_tendsto_atTop⟩

end

section Braiding

open CategoryTheory MonoidalCategory BraidedCategory

universe u v

/-- **Braiding trivialization (item 3)**: let `F : C_q ⥤ C_1` be a monoidal
    functor into a symmetric monoidal category that sends each braiding
    `σ_{X,Y}` to the symmetric swap `τ_{FX,FY}` (up to the monoidal
    structure isomorphisms `μ`), which is clause 3 (`braiding_trivializes`)
    of `ClassicalLimitFunctor`. Then `F` sends the double braiding
    (monodromy) `σ_{Y,X} ∘ σ_{X,Y}` to the identity: the braid-group
    information of `C_q` collapses to the symmetric-group information of
    `C_1`. -/
theorem braiding_monodromy_collapse
    {Cq : Type u} [Category.{v} Cq] [MonoidalCategory Cq] [BraidedCategory Cq]
    {C1 : Type u} [Category.{v} C1] [MonoidalCategory C1] [SymmetricCategory C1]
    (F : Cq ⥤ C1) [F.Monoidal]
    (hβ : ∀ (X Y : Cq), F.map (β_ X Y).hom =
        (Functor.Monoidal.μIso F X Y).inv ≫ (β_ (F.obj X) (F.obj Y)).hom ≫
          (Functor.Monoidal.μIso F Y X).hom)
    (X Y : Cq) :
    F.map ((β_ X Y).hom ≫ (β_ Y X).hom) = 𝟙 _ := by
  rw [F.map_comp, hβ X Y, hβ Y X]
  simp only [Category.assoc, Iso.hom_inv_id_assoc,
    SymmetricCategory.symmetry_assoc, Iso.inv_hom_id]

end Braiding

section EveryItem

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg CategoryTheory MonoidalCategory BraidedCategory
open scoped TensorProduct

/-- At `q = 1` the `R`-matrix of `U_q(sl₂)` on `V_m ⊗ V_m'` is the identity, over every commutative ring. -/
theorem rMat_one {R : Type*} [CommRing R] (m m' : ℕ) : rMat (1 : R) 1 (mul_one 1) m m' = 1 := by
  have h : rSum (1 : R) 1 (irrepE ((1 : R) ^ 2) (1 ^ 2) m) (irrepF ((1 : R) ^ 2) (1 ^ 2) m') (rOrder m m') = 1 := by
    unfold rSum
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun n _ => ?_]
    · simp [rcoefOf, qfactOf, Algebra.TensorProduct.one_def]
    · simp [rcoefOf]
  unfold rMat
  have h1 : emb (R := R) m m' (rSum (1 : R) 1 (irrepE ((1 : R) ^ 2) (1 ^ 2) m) (irrepF ((1 : R) ^ 2) (1 ^ 2) m') (rOrder m m')) = 1 :=
    (congrArg _ h).trans (map_one (emb (R := R) m m').toRingHom)
  rw [h1, mul_one]
  have h2 : Units.mkOfMulEqOne (1 : R) 1 (mul_one 1) = 1 := Units.ext rfl
  refine ext_tb fun p r => ?_
  rw [cartanTheta_tb, zpowOf, h2, one_zpow, Units.val_one, one_smul]
  rfl

section RMatrixLimit

open scoped TensorProduct

variable {ι κ : Type*} [Fintype κ] {M : Type*} [AddCommGroup M] [Module ℝ M]

/-- All matrix entries in the basis `b` converge. -/
def EntriesTendsto (b : Module.Basis κ ℝ M) (l : Filter ι) (T : ι → Module.End ℝ M) (T₀ : Module.End ℝ M) : Prop :=
  ∀ x y, Tendsto (fun i => b.repr (T i (b x)) y) l (𝓝 (b.repr (T₀ (b x)) y))

variable {b : Module.Basis κ ℝ M} {l : Filter ι}

theorem EntriesTendsto.mul {T S : ι → Module.End ℝ M} {T₀ S₀ : Module.End ℝ M} (h : EntriesTendsto b l T T₀) (k : EntriesTendsto b l S S₀) :
    EntriesTendsto b l (fun i => T i * S i) (T₀ * S₀) := fun x y => by
  have e : ∀ A B : Module.End ℝ M, b.repr ((A * B) (b x)) y = ∑ z, b.repr (B (b x)) z * b.repr (A (b z)) y := fun A B => by
    rw [Module.End.mul_apply]
    have k := congrArg (fun v => b.repr (A v) y) (b.sum_repr (B (b x)))
    simp only [map_sum, map_smul, Finsupp.finset_sum_apply, Finsupp.smul_apply, smul_eq_mul] at k
    exact k.symm
  simp only [e]
  exact tendsto_finset_sum _ fun z _ => (k x z).mul (h z y)

omit [Fintype κ] in
theorem EntriesTendsto.one : EntriesTendsto b l (fun _ => 1) 1 := fun _ _ => tendsto_const_nhds

theorem EntriesTendsto.pow {T : ι → Module.End ℝ M} {T₀ : Module.End ℝ M} (h : EntriesTendsto b l T T₀) (n : ℕ) :
    EntriesTendsto b l (fun i => T i ^ n) (T₀ ^ n) := by
  induction n with
  | zero => simpa using EntriesTendsto.one
  | succ n ih => simpa only [pow_succ] using ih.mul h

omit [Fintype κ] in
theorem EntriesTendsto.sum {T : ℕ → ι → Module.End ℝ M} {T₀ : ℕ → Module.End ℝ M} (s : Finset ℕ)
    (h : ∀ n ∈ s, EntriesTendsto b l (T n) (T₀ n)) :
    EntriesTendsto b l (fun i => ∑ n ∈ s, T n i) (∑ n ∈ s, T₀ n) := fun x y => by
  simp only [LinearMap.sum_apply, map_sum, Finsupp.finset_sum_apply]
  exact tendsto_finset_sum _ fun n hn => h n hn x y

omit [Fintype κ] in
theorem EntriesTendsto.smul {c : ι → ℝ} {c₀ : ℝ} (hc : Tendsto c l (𝓝 c₀)) {T : ι → Module.End ℝ M} {T₀ : Module.End ℝ M}
    (h : EntriesTendsto b l T T₀) : EntriesTendsto b l (fun i => c i • T i) (c₀ • T₀) := fun x y => by
  simp only [LinearMap.smul_apply, map_smul, Finsupp.smul_apply, smul_eq_mul]
  exact hc.mul (h x y)

theorem qint_tendsto {q qi : ι → ℝ} {a c : ℝ} (h : Tendsto q l (𝓝 a)) (h' : Tendsto qi l (𝓝 c)) (k : ℕ) :
    Tendsto (fun i => qintOf (q i) (qi i) k) l (𝓝 (qintOf a c k)) :=
  tendsto_finset_sum _ fun j _ => (h.pow j).mul (h'.pow _)

theorem qfact_tendsto {q qi : ι → ℝ} {a c : ℝ} (h : Tendsto q l (𝓝 a)) (h' : Tendsto qi l (𝓝 c)) (k : ℕ) :
    Tendsto (fun i => qfactOf (q i) (qi i) k) l (𝓝 (qfactOf a c k)) :=
  tendsto_finset_prod _ fun _ _ => qint_tendsto h h' _

theorem emb_conv {m m' : ℕ} {S : ι → Module.End ℝ (V ℝ m)} {S₀} {T : ι → Module.End ℝ (V ℝ m')} {T₀}
    (h : EntriesTendsto (Pi.basisFun ℝ _) l S S₀) (k : EntriesTendsto (Pi.basisFun ℝ _) l T T₀) :
    EntriesTendsto (tbasis m m') l (fun i => emb m m' (S i ⊗ₜ T i)) (emb m m' (S₀ ⊗ₜ T₀)) := fun x y => by
  have e : ∀ (A : Module.End ℝ (V ℝ m)) (B : Module.End ℝ (V ℝ m')), (tbasis m m').repr (emb m m' (A ⊗ₜ B) (tbasis m m' x)) y =
      (Pi.basisFun ℝ _).repr (A (Pi.basisFun ℝ _ x.1)) y.1 * (Pi.basisFun ℝ _).repr (B (Pi.basisFun ℝ _ x.2)) y.2 := fun A B => by
    rw [tbasis, Module.Basis.tensorProduct_apply', emb_tmul_apply, Module.Basis.tensorProduct_repr_tmul_apply]
    simp [mul_comm]
  simp only [e]
  exact (h x.1 y.1).mul (k x.2 y.2)

theorem irrepE_conv {q qi : ι → ℝ} {a c : ℝ} (h : Tendsto q l (𝓝 a)) (h' : Tendsto qi l (𝓝 c)) (m : ℕ) :
    EntriesTendsto (Pi.basisFun ℝ _) l (fun i => irrepE (q i) (qi i) m) (irrepE a c m) := fun x y => by
  simp only [Pi.basisFun_apply, irrepE_vb]
  split_ifs
  · exact tendsto_const_nhds
  · simp only [map_smul, Finsupp.smul_apply, smul_eq_mul]
    exact (qint_tendsto h h' _).mul tendsto_const_nhds

theorem irrepF_conv {q qi : ι → ℝ} {a c : ℝ} (h : Tendsto q l (𝓝 a)) (h' : Tendsto qi l (𝓝 c)) (m : ℕ) :
    EntriesTendsto (Pi.basisFun ℝ _) l (fun i => irrepF (q i) (qi i) m) (irrepF a c m) := fun x y => by
  simp only [Pi.basisFun_apply, irrepF_vb]
  split_ifs
  · simp only [map_smul, Finsupp.smul_apply, smul_eq_mul]
    exact (qint_tendsto h h' _).mul tendsto_const_nhds
  · exact tendsto_const_nhds

/-- **`R(q) → id ⊗ id` for `q → 1`.** Along every filter on which `s` tends to `1`, all entries of the `R`-matrix of `U_q(sl₂)` on
`V_m ⊗ V_m'` tend to those of the identity. -/
theorem rMat_tendsto_one {s si : ι → ℝ} (h : ∀ i, s i * si i = 1) (hs : Tendsto s l (𝓝 1)) (m m' : ℕ) :
    EntriesTendsto (tbasis m m') l (fun i => rMat (s i) (si i) (h i) m m') 1 := by
  have hsi : Tendsto si l (𝓝 1) := by
    have e : si = fun i => (s i)⁻¹ := funext fun i => eq_inv_of_mul_eq_one_right (h i)
    rw [e]; simpa using hs.inv₀ one_ne_zero
  rw [← rMat_one (R := ℝ) m m']
  unfold rMat
  refine EntriesTendsto.mul (fun x y => ?_) ?_
  · simp only [tbasis_apply, cartanTheta_tb, map_smul, Finsupp.smul_apply, smul_eq_mul]
    refine Tendsto.mul ?_ tendsto_const_nhds
    simp only [zpowOf, Units.val_zpow_eq_zpow_val, Units.val_mkOfMulEqOne]
    exact hs.zpow₀ _ (Or.inl one_ne_zero)
  · unfold rSum
    simp only [map_sum, map_smul]
    refine EntriesTendsto.sum _ fun n _ => EntriesTendsto.smul ?_ (emb_conv
      ((irrepE_conv (hs.pow 2) (hsi.pow 2) m).pow n) ((irrepF_conv (hs.pow 2) (hsi.pow 2) m').pow n))
    unfold rcoefOf
    simp only [Ring.inverse_eq_inv']
    refine ((hs.pow _).mul (((hs.pow 2).sub (hsi.pow 2)).pow n)).mul ((qfact_tendsto (hs.pow 2) (hsi.pow 2) n).inv₀ ?_)
    refine Finset.prod_ne_zero_iff.2 fun k _ => ?_
    simp [qintOf]
    positivity

end RMatrixLimit

universe u v

/-- **Every item of `thm:quantum-gap-collapse`.** (1) `ħ_q → 0` for `q → 1⁺`. (2) The Jackson derivative of a polynomial tends to
its derivative at every `z ≠ 0`. (3) A monoidal functor that sends each braiding to the symmetric swap sends the double braiding to
the identity. For `U_q(sl₂)`, all entries of the `R`-matrix tend to those of the identity when `s → 1`, where `q = s²`; at `q = 1` the
`R`-matrix is the identity and the braiding is the flip, over every commutative ring. (4) `Ω_q → ∞`. -/
theorem quantum_gap_collapse_every_item :
    Tendsto (fun q : ℝ => 1 - q⁻¹) (𝓝[>] 1) (𝓝 0) ∧
    (∀ (p : Polynomial ℝ) (z : ℝ), z ≠ 0 →
      Tendsto (fun q => (p.eval (q * z) - p.eval z) / ((q - 1) * z)) (𝓝[≠] 1) (𝓝 (p.derivative.eval z))) ∧
    ((∀ {Cq : Type u} [Category.{v} Cq] [MonoidalCategory Cq] [BraidedCategory Cq] {C1 : Type u} [Category.{v} C1]
        [MonoidalCategory C1] [SymmetricCategory C1] (F : Cq ⥤ C1) [F.Monoidal],
        (∀ X Y : Cq, F.map (β_ X Y).hom =
          (Functor.Monoidal.μIso F X Y).inv ≫ (β_ (F.obj X) (F.obj Y)).hom ≫ (Functor.Monoidal.μIso F Y X).hom) →
        ∀ X Y : Cq, F.map ((β_ X Y).hom ≫ (β_ Y X).hom) = 𝟙 _) ∧
      (∀ {ι : Type*} (l : Filter ι) (s si : ι → ℝ) (h : ∀ i, s i * si i = 1), Tendsto s l (𝓝 1) → ∀ (m m' : ℕ) (x y),
        Tendsto (fun i => (tbasis m m').repr (rMat (s i) (si i) (h i) m m' (tbasis m m' x)) y) l
          (𝓝 ((tbasis m m').repr (tbasis m m' x) y))) ∧
      ∀ {R : Type*} [CommRing R], (∀ m m' : ℕ, rMat (1 : R) 1 (mul_one 1) m m' = 1) ∧
        ∀ (d : ℕ) (x y : V R d), rCheck (1 : R) 1 (mul_one 1) d (x ⊗ₜ[R] y) = y ⊗ₜ[R] x) ∧
    Tendsto (fun q : ℝ => (1 - q⁻¹)⁻¹) (𝓝[>] 1) atTop := by
  refine ⟨planck_tendsto_zero, fun p z hz => jacksonDeriv_polynomial_tendsto p hz,
    ⟨fun F _ h X Y => braiding_monodromy_collapse F h X Y, fun l s si h hs m m' => rMat_tendsto_one h hs m m',
      fun {R} _ => ⟨rMat_one, fun d x y => ?_⟩⟩, reebPeriod_tendsto_atTop⟩
  unfold rCheck
  rw [rMat_one, mul_one]
  rfl

end EveryItem

end QOU.AlgebraicSubstrate
