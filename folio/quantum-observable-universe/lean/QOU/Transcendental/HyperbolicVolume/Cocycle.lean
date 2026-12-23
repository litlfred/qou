import QOU.Transcendental.HyperbolicVolume.Straightening
import QOU.Transcendental.HyperbolicVolume.Cocycle.Cancel
import QOU.Transcendental.HyperbolicVolume.Cocycle.Orientation

set_option autoImplicit false

/-!
# The straight volume cocycle

For a singular 3-simplex `σ` in `H³`, `volCochain σ` is the signed volume of its straightening:
the volume of the geodesic simplex on its vertices (which is the image of `str σ`), with the
sign of the orientation of the four lifted vertices. It is

* linear on real chains (`volC`),
* zero on every boundary of a singular 4-chain (`volC_bdry`), by a Plücker relation and the
  pointwise cancellation of `Cocycle/Cancel.lean`, integrated over `H³`,
* invariant under `SL₂(ℂ)` (`volCochain_smulH`), and
* bounded by `Cl₂(π/3)` in absolute value (`abs_volCochain_le`).
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-! ### The image of a straight simplex is the geodesic simplex -/

theorem liftH_c (p : H3) : (liftH p).2.2 = 1 := rfl

theorem range_str_eq (σ : C(Bary (Fin 4), H3)) :
    range (str σ) = geodSimplex (Sum.inl ∘ verts σ) := by
  refine (range_str_subset σ).antisymm ?_
  rintro p ⟨μ, hμ, hp⟩
  set v := verts σ
  have hsum : ∑ i, μ i = 1 := by
    have := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hp
    simpa [Prod.snd_sum, lift, liftH_c] using this.symm
  set S := ∑ i, μ i * (v i).t
  have hS : 0 < S := by
    obtain ⟨k, hk⟩ : ∃ k, 0 < μ k := by
      by_contra h; push_neg at h
      have : ∑ i, μ i ≤ 0 := Finset.sum_nonpos fun i _ => h i
      linarith
    have : μ k * (v k).t ≤ S :=
      Finset.single_le_sum (f := fun i => μ i * (v i).t)
        (fun i _ => mul_nonneg (hμ i) (v i).pos.le) (Finset.mem_univ k)
    exact lt_of_lt_of_le (mul_pos hk (v k).pos) this
  let f : Bary (Fin 4) := ⟨fun i => ⟨μ i * (v i).t / S, div_nonneg (mul_nonneg (hμ i)
    (v i).pos.le) hS.le⟩, by
      apply NNReal.coe_injective
      simp only [NNReal.coe_sum, NNReal.coe_mk, NNReal.coe_one]
      rw [← Finset.sum_div]; exact div_self hS.ne'⟩
  have hcomb : comb v f = S⁻¹ • liftH p := by
    rw [hp, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    show ((μ i * (v i).t / S : ℝ)) • hyp (v i) = S⁻¹ • (μ i • lift (Sum.inl (v i)))
    rw [hyp, smul_smul, smul_smul]
    simp only [lift]
    congr 1
    have := (v i).pos
    field_simp
  refine ⟨f, ?_⟩
  rw [str_apply]
  have h1 : liftH (rayPt (comb v f) (causal_comb v f) (Q_comb_pos v f))
      = ((comb v f).2.2⁻¹ * S⁻¹) • liftH p := by
    rw [liftH_rayPt, ← smul_smul, ← hcomb]
  exact eq_of_liftH_ray h1 (one_smul ℝ (liftH p)).symm

/-! ### The signed volume -/

/-- The signed volume of the geodesic simplex on four points. -/
noncomputable def sVol (v : Fin 4 → H3) : ℝ :=
  ((SignType.sign (det4 (liftH ∘ v)) : SignType) : ℝ) * (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal

/-- **The straight volume cochain**: the signed volume of the straightening of `σ`. -/
noncomputable def volCochain (σ : C(Bary (Fin 4), H3)) : ℝ := sVol (verts σ)

theorem volCochain_eq (σ : C(Bary (Fin 4), H3)) :
    volCochain σ = ((SignType.sign (det4 (liftH ∘ verts σ)) : SignType) : ℝ)
      * (H3.vol (range (str σ))).toReal := by
  rw [volCochain, sVol, range_str_eq]

theorem vol_geodSimplex_lt_top (P : Fin 4 → H3 ⊕ Option ℂ) : H3.vol (geodSimplex P) < ⊤ :=
  lt_of_le_of_lt (vol_geodSimplex_le P) ENNReal.ofReal_lt_top

theorem abs_sVol_le (v : Fin 4 → H3) : |sVol v| ≤ blochD ω := by
  rw [sVol, abs_mul]
  have h1 : |((SignType.sign (det4 (liftH ∘ v)) : SignType) : ℝ)| ≤ 1 := by
    rcases SignType.sign (det4 (liftH ∘ v)) with _ | _ | _ <;> simp
  have h2 : (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal ≤ blochD ω :=
    ENNReal.toReal_le_of_le_ofReal blochD_ω_pos.le (vol_geodSimplex_le _)
  rw [abs_of_nonneg ENNReal.toReal_nonneg]
  calc _ ≤ 1 * (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal :=
        mul_le_mul_of_nonneg_right h1 ENNReal.toReal_nonneg
    _ ≤ blochD ω := by rw [one_mul]; exact h2

/-- **`|volCochain σ| ≤ Cl₂(π/3)`.** -/
theorem abs_volCochain_le (σ : C(Bary (Fin 4), H3)) :
    |volCochain σ| ≤ ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [← blochD_ω_eq_Cl_2]; exact abs_sVol_le _

/-! ### Invariance -/

theorem rowV_smul (r : ℝ) (X : ℝ × ℂ × ℝ) (s : Fin 4) : rowV (r • X) s = r * rowV X s := by
  fin_cases s <;> simp [rowV]

theorem det4_smul (r : Fin 4 → ℝ) (X : Fin 4 → ℝ × ℂ × ℝ) :
    det4 (fun i => r i • X i) = (∏ i, r i) * det4 X := by
  have : rowsM (fun i => r i • X i) = Matrix.of fun i s => r i * rowsM X i s := by
    ext i s; simp [rowsM, rowV_smul]
  rw [det4, this, Matrix.det_mul_column, det4]

theorem sVol_smulH (g : SL2) (v : Fin 4 → H3) : sVol (smulH g ∘ v) = sVol v := by
  have hvol : H3.vol (geodSimplex (Sum.inl ∘ (smulH g ∘ v))) = H3.vol (geodSimplex (Sum.inl ∘ v)) := by
    have : Sum.inl ∘ (smulH g ∘ v) = smulV g ∘ (Sum.inl ∘ v) := rfl
    rw [this, ← image_smulH_geodSimplex, vol_image_smulH]
  choose r hr hlift using fun i => liftH_smulH g (v i)
  have hdet : det4 (liftH ∘ (smulH g ∘ v))
      = (∏ i, r i) * ((lorM (g : Matrix (Fin 2) (Fin 2) ℂ)).det * det4 (liftH ∘ v)) := by
    have : liftH ∘ (smulH g ∘ v) = fun i => r i • hermAct g (liftH (v i)) := funext hlift
    rw [this, det4_smul, det4_hermAct]; rfl
  have hpos : 0 < (∏ i, r i) * (lorM (g : Matrix (Fin 2) (Fin 2) ℂ)).det :=
    mul_pos (Finset.prod_pos fun i _ => hr i) (det_lorM_pos g)
  rw [sVol, sVol, hvol, hdet, ← mul_assoc, sign_mul, sign_pos hpos, one_mul]

/-- **Invariance under the isometries `SL₂(ℂ)`.** -/
theorem volCochain_smulH (g : SL2) (σ : C(Bary (Fin 4), H3)) :
    volCochain ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ) = volCochain σ :=
  sVol_smulH g (verts σ)

/-! ### The cocycle identity -/

theorem measurable_liftH : Measurable liftH := by
  have hF : Continuous fun q : ℂ × ℝ => ((‖q.1‖ ^ 2 + q.2 ^ 2 : ℝ), q.1, (1 : ℝ)) := by fun_prop
  have h : liftH = (fun q : ℂ × ℝ => ((‖q.1‖ ^ 2 + q.2 ^ 2 : ℝ), q.1, (1 : ℝ))) ∘ H3.coords := by
    funext p; rfl
  rw [h]; exact hF.measurable.comp H3.measurableEmbedding_coords.measurable

theorem measurableSet_cone (X : Fin 4 → ℝ × ℂ × ℝ) :
    MeasurableSet {Y : ℝ × ℂ × ℝ | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • X i} := by
  have hc : Continuous fun μ : Fin 4 → ℝ => ∑ i, μ i • X i := by fun_prop
  have : {Y : ℝ × ℂ × ℝ | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • X i}
      = ⋃ n : ℕ, (fun μ : Fin 4 → ℝ => ∑ i, μ i • X i) '' Icc 0 (fun _ => (n : ℝ)) := by
    ext Y; simp only [mem_setOf_eq, mem_iUnion, mem_image]
    constructor
    · rintro ⟨μ, hμ, rfl⟩
      obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
      refine ⟨n, μ, ⟨fun i => hμ i, fun i => ?_⟩, rfl⟩
      exact (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn
    · rintro ⟨n, μ, hμ, rfl⟩; exact ⟨μ, hμ.1, rfl⟩
  rw [this]
  exact MeasurableSet.iUnion fun n => ((isCompact_Icc).image hc).isClosed.measurableSet

theorem measurableSet_geodSimplex (v : Fin 4 → H3) :
    MeasurableSet (geodSimplex (Sum.inl ∘ v)) := by
  have : geodSimplex (Sum.inl ∘ v) = liftH ⁻¹'
      {Y | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • (liftH ∘ v) i} := rfl
  rw [this]; exact measurable_liftH (measurableSet_cone _)

/-- The points whose lift is a combination of the lifted vertices other than `i` and `j`. -/
def badSet (X : Fin 5 → ℝ × ℂ × ℝ) (i j : Fin 5) : Set H3 :=
  {p | ∃ ν : Fin 5 → ℝ, ν i = 0 ∧ ν j = 0 ∧ liftH p = ∑ k, ν k • X k}

theorem vol_badSet (X : Fin 5 → ℝ × ℂ × ℝ) {i j : Fin 5} (hij : i ≠ j) :
    H3.vol (badSet X i j) = 0 := by
  obtain ⟨x, hx, hk⟩ := exists_lin_kill_three X hij
  refine measure_mono_null ?_ (vol_lin_null hx)
  rintro p ⟨ν, hi, hj, hp⟩
  show lin x (liftH p) = 0
  rw [hp, lin_fsum]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hki : k = i
  · rw [hki, hi, zero_mul]
  by_cases hkj : k = j
  · rw [hkj, hj, zero_mul]
  rw [hk k hki hkj, mul_zero]

theorem exists_pos_neg {ι : Type*} [Fintype ι] {l : ι → ℝ} (h : ∑ i, l i = 0) {j : ι}
    (hj : l j ≠ 0) : (∃ i, 0 < l i) ∧ ∃ i, l i < 0 := by
  constructor
  · by_contra hc; push_neg at hc
    exact hj ((Finset.sum_eq_zero_iff_of_nonpos fun i _ => hc i).1 h j (Finset.mem_univ j))
  · by_contra hc; push_neg at hc
    exact hj ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => hc i).1 h j (Finset.mem_univ j))

theorem coe_sign_neg_one_pow_mul (n : ℕ) (d : ℝ) :
    ((SignType.sign ((-1 : ℝ) ^ n * d) : SignType) : ℝ) = (-1) ^ n * ((SignType.sign d : SignType) : ℝ) := by
  rw [sign_mul, SignType.coe_mul, sign_pow, SignType.coe_pow, sign_neg (by norm_num : (-1 : ℝ) < 0)]
  simp

/-- The representations `m + t λ` of a lifted point. -/
theorem sum_add_mul_smul (X : Fin 5 → ℝ × ℂ × ℝ) {m l : Fin 5 → ℝ} {Y : ℝ × ℂ × ℝ}
    (hm : ∑ k, m k • X k = Y) (hl : ∑ k, l k • X k = 0) (t : ℝ) :
    ∑ k, (m k + t * l k) • X k = Y := by
  simp only [add_smul, Finset.sum_add_distrib, mul_smul, ← Finset.smul_sum, hm, hl, smul_zero,
    add_zero]

/-- **The pointwise cocycle identity**: off the null bad sets, the signed count of the faces of
a 4-simplex whose geodesic simplex contains `p` is zero. -/
theorem sum_faces_indicator (v : Fin 5 → H3) (p : H3)
    (hp : ∀ i j, i ≠ j → p ∉ badSet (liftH ∘ v) i j) :
    ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
      SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p = 0 := by
  set X := liftH ∘ v with hX
  by_cases hall : ∀ j : Fin 5, det4 (X ∘ j.succAbove) = 0
  · refine Finset.sum_eq_zero fun j _ => ?_
    have : det4 (liftH ∘ (v ∘ j.succAbove)) = 0 := hall j
    rw [this, sign_zero]; simp
  push_neg at hall
  obtain ⟨j0, hD0⟩ := hall
  set l : Fin 5 → ℝ := fun j => (-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove) with hl
  have hrel : ∑ k, l k • X k = 0 := plucker X
  obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero hD0 (liftH p)
  set m : Fin 5 → ℝ := Fin.insertNth j0 0 c with hmdef
  have hm : ∑ k, m k • X k = liftH p := by
    rw [Fin.sum_univ_succAbove _ j0]
    simp only [m, Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove]
    exact hc
  have hsum : ∑ k, l k = 0 := by
    have := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hrel
    simpa [Prod.snd_sum, X, liftH_c] using this
  have hl0 : l j0 ≠ 0 := mul_ne_zero (pow_ne_zero _ (by norm_num)) hD0
  obtain ⟨hpos, hneg⟩ := exists_pos_neg hsum hl0
  have hgen : ∀ i j, i ≠ j → ∀ t : ℝ, m i + t * l i = 0 → m j + t * l j ≠ 0 := by
    intro i j hij t hi hj
    exact hp i j hij ⟨fun k => m k + t * l k, hi, hj, (sum_add_mul_smul X hm hrel t).symm⟩
  have key := sum_sign_onFacet hpos hneg hgen
  rw [← key]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hsg : ((SignType.sign (l j) : SignType) : ℝ)
      = (-1) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) : SignType) : ℝ) :=
    coe_sign_neg_one_pow_mul _ _
  by_cases hDj : det4 (liftH ∘ (v ∘ j.succAbove)) = 0
  · have : l j = 0 := by simp only [l]; rw [show X ∘ j.succAbove = liftH ∘ (v ∘ j.succAbove) from rfl, hDj, mul_zero]
    rw [hDj, this, sign_zero]; split_ifs <;> simp
  -- membership in the face's geodesic simplex is `OnFacet`
  have hmem : p ∈ geodSimplex (Sum.inl ∘ (v ∘ j.succAbove)) ↔ OnFacet m l j := by
    constructor
    · rintro ⟨μ, hμ, hpμ⟩
      set ν : Fin 5 → ℝ := Fin.insertNth j 0 μ with hνdef
      have hν : ∑ k, ν k • X k = liftH p := by
        rw [Fin.sum_univ_succAbove _ j]
        simp only [ν, Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove]
        rw [hpμ]; rfl
      set s := (ν j0 - m j0) / l j0
      have hρ : ∑ k, (ν k - m k - s * l k) • X k = 0 := by
        simp only [sub_smul, Finset.sum_sub_distrib, mul_smul, ← Finset.smul_sum, hν, hm, hrel,
          smul_zero, sub_self]
      have hρ0 : ν j0 - m j0 - s * l j0 = 0 := by
        simp only [s]; rw [div_mul_cancel₀ _ hl0]; ring
      have hz := relation_eq_zero hD0 hρ hρ0
      have hνk : ∀ k, ν k = m k + s * l k := fun k => by
        have := congr_fun hz k; simp only [Pi.zero_apply] at this; linarith
      refine ⟨s, ?_, fun k => ?_⟩
      · rw [← hνk]; simp [ν]
      · rw [← hνk]
        by_cases hk : k = j
        · rw [hk]; simp [ν]
        · obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hk
          simp only [ν, Fin.insertNth_apply_succAbove]; exact hμ a
    · rintro ⟨t, ht0, htpos⟩
      have hν := sum_add_mul_smul X hm hrel t
      refine ⟨fun a => m (j.succAbove a) + t * l (j.succAbove a), fun a => htpos _, ?_⟩
      rw [← hν, Fin.sum_univ_succAbove _ j, ht0, zero_smul, zero_add]
      rfl
  rw [hsg]
  by_cases hF : OnFacet m l j
  · rw [if_pos hF, Set.indicator_of_mem (hmem.2 hF)]; simp
  · rw [if_neg hF, Set.indicator_of_notMem (fun h => hF (hmem.1 h))]; simp

/-- **The cocycle identity**: the alternating sum of the signed volumes of the faces of any
five points of `H³` is zero. -/
theorem sum_sVol_faces (v : Fin 5 → H3) :
    ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * sVol (v ∘ j.succAbove) = 0 := by
  have hmeas := fun j : Fin 5 => measurableSet_geodSimplex (v ∘ j.succAbove)
  have hint : ∀ j : Fin 5, Integrable
      ((geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator (1 : H3 → ℝ)) H3.vol :=
    fun j => (integrable_indicator_iff (hmeas j)).2
      (integrableOn_const (vol_geodSimplex_lt_top _).ne)
  have hae : ∀ᵐ p ∂H3.vol, ∀ i j, i ≠ j → p ∉ badSet (liftH ∘ v) i j := by
    rw [ae_all_iff]; intro i; rw [ae_all_iff]; intro j
    by_cases hij : i = j
    · exact Filter.Eventually.of_forall fun p h => absurd hij h
    · filter_upwards [compl_mem_ae_iff.2 (vol_badSet (liftH ∘ v) hij)] with p hp _ using hp
  calc ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * sVol (v ∘ j.succAbove)
      = ∑ j : Fin 5, ∫ p, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p ∂H3.vol := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [integral_const_mul, integral_indicator_one (hmeas j), sVol, Measure.real]; ring
    _ = ∫ p, ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p ∂H3.vol :=
        (integral_finset_sum _ fun j _ => (hint j).const_mul _).symm
    _ = 0 := integral_eq_zero_of_ae (hae.mono fun p hp => sum_faces_indicator v p hp)

/-! ### Chains -/

/-- Real singular `n`-chains in `H³`. -/
abbrev Chain (n : ℕ) := C(Bary (Fin (n + 1)), H3) →₀ ℝ

/-- The `j`-th face of a singular `(n+1)`-simplex. -/
noncomputable def face {n : ℕ} (j : Fin (n + 2)) (τ : C(Bary (Fin (n + 2)), H3)) :
    C(Bary (Fin (n + 1)), H3) :=
  τ.comp ⟨pushB j.succAbove, continuous_pushB _⟩

/-- The boundary map `∂ τ = Σⱼ (−1)ʲ τ ∘ δⱼ`. -/
noncomputable def bdry (n : ℕ) : Chain (n + 1) →ₗ[ℝ] Chain n :=
  Finsupp.linearCombination ℝ fun τ =>
    ∑ j : Fin (n + 2), ((-1 : ℝ) ^ (j : ℕ)) • Finsupp.single (face j τ) 1

/-- **The straight volume cocycle on chains.** -/
noncomputable def volC : Chain 3 →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ volCochain

theorem verts_face {n : ℕ} (j : Fin (n + 2)) (τ : C(Bary (Fin (n + 2)), H3)) :
    verts (face j τ) = verts τ ∘ j.succAbove := by
  funext i; simp [face, verts, pushB_vertex]

theorem sum_volCochain_face (τ : C(Bary (Fin 5), H3)) :
    ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * volCochain (face j τ) = 0 := by
  simp only [volCochain, verts_face]; exact sum_sVol_faces (verts τ)

/-- **`volC` vanishes on boundaries.** -/
theorem volC_bdry (c : Chain 4) : volC (bdry 3 c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, hf, hg, add_zero]
  | single τ r =>
    rw [bdry, Finsupp.linearCombination_single, map_smul, map_sum]
    simp only [map_smul, volC, Finsupp.linearCombination_single, smul_eq_mul, one_mul]
    rw [sum_volCochain_face τ, mul_zero]

/-- `volC` on a single simplex. -/
theorem volC_single (σ : C(Bary (Fin 4), H3)) (r : ℝ) :
    volC (Finsupp.single σ r) = r * volCochain σ := by
  simp [volC, Finsupp.linearCombination_single]

end QOU.HyperbolicVolume
