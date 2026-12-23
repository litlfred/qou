import QOU.Transcendental.HyperbolicVolume.Moebius
import QOU.Transcendental.HyperbolicVolume.Lorentz
import Mathlib.Topology.Homotopy.Basic

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-! ### The hyperboloid vector of a point -/

/-- The point `p` as a unit future timelike vector, `liftH p / t` (so `Q = 1`). -/
noncomputable def hyp (p : H3) : ℝ × ℂ × ℝ := p.t⁻¹ • liftH p

theorem Q_hyp (p : H3) : Q (hyp p) = 1 := by
  rw [hyp, Q_smul, Q_liftH]; have := p.pos; field_simp

theorem causal_hyp (p : H3) : Causal (hyp p) :=
  (causal_liftH p).smul (inv_pos.2 p.pos).le

theorem hyp_c (p : H3) : (hyp p).2.2 = p.t⁻¹ := by simp [hyp, liftH]

/-- An isometry acts linearly on hyperboloid vectors. -/
theorem hyp_smulH (g : SL2) (p : H3) : hyp (smulH g p) = hermAct g (hyp p) := by
  obtain ⟨r, hr, h⟩ := liftH_smulH g p
  rw [hyp, h, t_smulH g p hr h, hyp, hermAct_smul, smul_smul]
  congr 1; have := p.pos; field_simp

theorem causal_fsum {ι : Type*} (s : Finset ι) (X : ι → ℝ × ℂ × ℝ) (hX : ∀ i, Causal (X i)) :
    Causal (∑ i ∈ s, X i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [Causal, Q]
  | insert a s ha ih => rw [Finset.sum_insert ha]; exact (hX a).add ih

theorem Q_fsum_ge {ι : Type*} [Fintype ι] (X : ι → ℝ × ℂ × ℝ) (hX : ∀ i, Causal (X i)) (k : ι) :
    Q (X k) ≤ Q (∑ i, X i) := by
  classical
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ k)]
  exact Q_add_ge (hX k) (causal_fsum _ X hX)

/-- The point on the ray of a future timelike vector (`Q > 0`, `c > 0`), as a total map. -/
noncomputable def rayPt (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) : H3 :=
  ptOf Y hQ (pos_of_Q_pos hY hQ).2

theorem liftH_rayPt (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) :
    liftH (rayPt Y hY hQ) = (Y.2.2)⁻¹ • Y := liftH_ptOf _ _ _

theorem rayPt_hyp (p : H3) : rayPt (hyp p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos) = p := by
  have h := liftH_rayPt (hyp p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos)
  have h2 : liftH (rayPt (hyp p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos))
      = ((hyp p).2.2⁻¹ * p.t⁻¹) • liftH p := by rw [h, ← smul_smul]; rfl
  exact eq_of_liftH_ray h2 (one_smul ℝ _).symm

theorem smulH_rayPt (g : SL2) (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) :
    smulH g (rayPt Y hY hQ) = rayPt (hermAct g Y) (causal_hermAct g hY)
      (by rw [Q_hermAct_SL]; exact hQ) := by
  obtain ⟨r, -, h⟩ := liftH_smulH g (rayPt Y hY hQ)
  rw [liftH_rayPt, hermAct_smul, smul_smul] at h
  exact eq_of_liftH_ray h (liftH_rayPt _ _ _)

/-- `rayPt` depends only on the ray. -/
theorem rayPt_smul (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) {r : ℝ}
    (hY' : Causal (r • Y)) (hQ' : 0 < Q (r • Y)) : rayPt (r • Y) hY' hQ' = rayPt Y hY hQ := by
  have h1 := liftH_rayPt _ hY' hQ'
  rw [smul_smul] at h1
  exact eq_of_liftH_ray h1 (liftH_rayPt Y hY hQ)

theorem rayPt_congr {Y Y' : ℝ × ℂ × ℝ} (h : Y = Y') (hY : Causal Y) (hQ : 0 < Q Y)
    (hY' : Causal Y') (hQ' : 0 < Q Y') : rayPt Y hY hQ = rayPt Y' hY' hQ' := by
  subst h; rfl

theorem continuous_coords_ptOf {α : Type*} [TopologicalSpace α] {Y : α → ℝ × ℂ × ℝ}
    (hY : Continuous Y) (hQ : ∀ a, 0 < Q (Y a)) (hc : ∀ a, 0 < (Y a).2.2) :
    Continuous fun a => ptOf (Y a) (hQ a) (hc a) := by
  rw [H3.isOpenEmbedding_coords.isInducing.continuous_iff]
  show Continuous fun a => ((Y a).2.1 / (Y a).2.2, Real.sqrt (Q (Y a)) / (Y a).2.2)
  have hc' : ∀ a, ((Y a).2.2 : ℂ) ≠ 0 := fun a => by exact_mod_cast (hc a).ne'
  have hQc : Continuous fun a => Q (Y a) := by
    simp only [Q]; fun_prop
  refine Continuous.prodMk ?_ ?_
  · exact (by fun_prop : Continuous fun a => (Y a).2.1).div
      (Complex.continuous_ofReal.comp (by fun_prop)) hc'
  · exact (Real.continuous_sqrt.comp hQc).div (by fun_prop) fun a => (hc a).ne'


theorem hermAct_zero (g : Matrix (Fin 2) (Fin 2) ℂ) : hermAct g 0 = 0 := by
  have := hermAct_smul g 0 0; rwa [zero_smul, zero_smul] at this

theorem hermAct_fsum {ι : Type*} (g : Matrix (Fin 2) (Fin 2) ℂ) (s : Finset ι)
    (X : ι → ℝ × ℂ × ℝ) : hermAct g (∑ i ∈ s, X i) = ∑ i ∈ s, hermAct g (X i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [hermAct_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, hermAct_add, ih]

theorem continuous_H3_z : Continuous fun p : H3 => p.z :=
  continuous_fst.comp H3.isOpenEmbedding_coords.continuous

theorem continuous_H3_t : Continuous fun p : H3 => p.t :=
  continuous_snd.comp H3.isOpenEmbedding_coords.continuous

theorem continuous_liftH : Continuous liftH := by
  have hz := continuous_H3_z; have ht := continuous_H3_t
  unfold liftH; fun_prop

theorem continuous_hermAct (g : Matrix (Fin 2) (Fin 2) ℂ) : Continuous (hermAct g) := by
  unfold hermAct A00 A01 A11
  have hc : Continuous fun z : ℂ => (starRingEnd ℂ) z := continuous_conj
  fun_prop

theorem continuous_smulH (g : SL2) : Continuous (smulH g) :=
  continuous_coords_ptOf ((continuous_hermAct _).comp continuous_liftH) _ _

/-! ### Straightening -/

/-- The topological simplex on the vertex set `ι`: barycentric weights summing to `1`.
For `x : SimplexCategory` this is `Bary ι` with `ι = ι`, by definition. -/
def Bary (ι : Type*) [Fintype ι] : Set (ι → ℝ≥0) := {f | ∑ i, f i = 1}

instance {ι : Type*} [Fintype ι] : CoeFun (Bary ι) (fun _ => ι → ℝ≥0) := ⟨fun f => f.1⟩

/-- The map of simplices induced by a map of vertex sets (for a morphism of `SimplexCategory`
this is `toTopMap`, by definition). -/
noncomputable def pushB {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (θ : ι → κ) (f : Bary ι) : Bary κ :=
  ⟨fun k => ∑ j ∈ Finset.univ.filter (θ · = k), f j, by
    show ∑ k, ∑ j ∈ Finset.univ.filter (θ · = k), f j = 1
    exact (Finset.sum_fiberwise Finset.univ θ _).trans f.2⟩

theorem continuous_pushB {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (θ : ι → κ) :
    Continuous (pushB θ) := by
  refine Continuous.subtype_mk (continuous_pi fun k => ?_) _
  exact continuous_finset_sum _ (fun j _ => (continuous_apply _).comp continuous_subtype_val)

section Straight

variable {ι : Type*} [Fintype ι]

/-- The barycentric combination `Σ fᵢ · hyp vᵢ`. -/
noncomputable def comb (v : ι → H3) (f : Bary ι) : ℝ × ℂ × ℝ :=
  ∑ i, ((f i : ℝ≥0) : ℝ) • hyp (v i)

theorem causal_comb (v : ι → H3) (f : Bary ι) : Causal (comb v f) :=
  causal_fsum _ _ fun i => (causal_hyp (v i)).smul (f i).2

theorem Q_comb_pos (v : ι → H3) (f : Bary ι) : 0 < Q (comb v f) := by
  obtain ⟨k, hk⟩ : ∃ k, 0 < ((f k : ℝ≥0) : ℝ) := by
    by_contra h; push_neg at h
    have h1 : ∑ i, f i = 1 := f.2
    have : ∑ i, ((f i : ℝ≥0) : ℝ) ≤ 0 := Finset.sum_nonpos fun i _ => h i
    have h2 : (∑ i, ((f i : ℝ≥0) : ℝ)) = 1 := by exact_mod_cast h1
    linarith
  have := Q_fsum_ge (fun i => ((f i : ℝ≥0) : ℝ) • hyp (v i))
    (fun i => (causal_hyp (v i)).smul (f i).2) k
  rw [Q_smul, Q_hyp, mul_one] at this
  exact lt_of_lt_of_le (by positivity) this

/-- The straight simplex on the vertices `v`: `f ↦` the point on the ray of `Σ fᵢ hyp vᵢ`. -/
noncomputable def straight (v : ι → H3) (f : Bary ι) : H3 :=
  rayPt (comb v f) (causal_comb v f) (Q_comb_pos v f)

theorem continuous_comb (v : ι → H3) : Continuous (comb v) := by
  unfold comb
  refine continuous_finset_sum _ fun i _ => ?_
  exact (NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val)).smul
    continuous_const

theorem continuous_straight (v : ι → H3) : Continuous (straight v) :=
  continuous_coords_ptOf (continuous_comb v) (Q_comb_pos v)
    fun f => (pos_of_Q_pos (causal_comb v f) (Q_comb_pos v f)).2

theorem straight_congr {κ : Type*} [Fintype κ] {v : ι → H3} {w : κ → H3} {f : Bary ι}
    {g : Bary κ} (h : comb v f = comb w g) :
    straight v f = straight w g :=
  rayPt_congr h (causal_comb v f) (Q_comb_pos v f) (causal_comb w g) (Q_comb_pos w g)

variable [DecidableEq ι]

/-- The `i`-th vertex of the topological simplex. -/
noncomputable def vertex (i : ι) : Bary ι :=
  ⟨Pi.single i 1, by simp [Bary]⟩

/-- The vertices of a singular simplex. -/
noncomputable def verts (σ : C(Bary ι, H3)) (i : ι) : H3 := σ (vertex i)

/-- **The straightening of a singular simplex**: the straight simplex on its vertices. -/
noncomputable def str (σ : C(Bary ι, H3)) : C(Bary ι, H3) :=
  ⟨straight (verts σ), continuous_straight _⟩

theorem str_apply (σ : C(Bary ι, H3)) (f : Bary ι) : str σ f = straight (verts σ) f := rfl

theorem comb_vertex (v : ι → H3) (i : ι) : comb v (vertex i) = hyp (v i) := by
  classical
  simp only [comb, vertex]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [Pi.single_apply, hj]
  · simp

/-- `str σ` has the same vertices as `σ`. -/
theorem str_vertex (σ : C(Bary ι, H3)) (i : ι) : str σ (vertex i) = σ (vertex i) :=
  (rayPt_congr (comb_vertex _ i) (causal_comb _ _) (Q_comb_pos _ _) (causal_hyp _) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp _)

theorem verts_str (σ : C(Bary ι, H3)) : verts (str σ) = verts σ :=
  funext (str_vertex σ)

/-- **(1) `str σ` depends only on the vertices of `σ`.** -/
theorem str_eq_of_verts {σ τ : C(Bary ι, H3)} (h : verts σ = verts τ) : str σ = str τ := by
  ext1 f; simp only [str, ContinuousMap.coe_mk, h]

/-- `str` is idempotent. -/
theorem str_str (σ : C(Bary ι, H3)) : str (str σ) = str σ := str_eq_of_verts (verts_str σ)

theorem pushB_vertex {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (i : ι) :
    pushB θ (vertex i) = vertex (θ i) := by
  apply Subtype.ext; funext j
  change ∑ k ∈ Finset.univ.filter (θ · = j), (Pi.single i (1 : ℝ≥0) : ι → ℝ≥0) k = (Pi.single (θ i) (1 : ℝ≥0) : κ → ℝ≥0) j
  rw [Finset.sum_filter]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [Pi.single_apply, hk]) (by simp)]
  by_cases h : θ i = j
  · subst h; simp
  · simp [h, Pi.single_apply, Ne.symm h]

theorem comb_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (v : κ → H3) (f : Bary ι) :
    comb (v ∘ θ) f = comb v (pushB θ f) := by
  symm
  unfold comb
  change ∑ k, ((∑ j ∈ Finset.univ.filter (θ · = k), f.1 j : ℝ≥0) : ℝ) • hyp (v k)
    = ∑ j, ((f.1 j : ℝ≥0) : ℝ) • hyp (v (θ j))
  simp only [NNReal.coe_sum, Finset.sum_smul, Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_eq_single (θ j) (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
  simp

/-- **(2) Naturality**: `str (σ ∘ θ) = str σ ∘ θ` for every simplicial operator `θ`. -/
theorem str_comp_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (σ : C(Bary κ, H3)) :
    str (σ.comp ⟨pushB θ, continuous_pushB θ⟩) = (str σ).comp ⟨pushB θ, continuous_pushB θ⟩ := by
  ext1 f
  have hv : verts (σ.comp ⟨pushB θ, continuous_pushB θ⟩) = verts σ ∘ θ := by
    funext i; simp [verts, pushB_vertex]
  rw [ContinuousMap.comp_apply, str_apply, str_apply]
  refine straight_congr (w := verts σ) (g := pushB θ f) ?_
  rw [hv, comb_pushB]

/-- **(3) Equivariance**: `str (g ∘ σ) = g ∘ str σ`. -/
theorem str_smulH (g : SL2) (σ : C(Bary ι, H3)) :
    str ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ)
      = (⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp (str σ) := by
  ext1 f
  have : comb (verts ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ)) f
      = hermAct g (comb (verts σ) f) := by
    simp only [comb, verts, ContinuousMap.comp_apply, ContinuousMap.coe_mk, hyp_smulH]
    rw [hermAct_fsum]; simp only [hermAct_smul]
  rw [ContinuousMap.comp_apply, str_apply, str_apply, ContinuousMap.coe_mk, straight,
    straight, smulH_rayPt]
  exact rayPt_congr this _ _ _ _

end Straight

/-! ### The geodesic homotopy from a simplex to its straightening -/

theorem continuous_hyp : Continuous hyp := by
  unfold hyp
  exact (continuous_H3_t.inv₀ fun p => p.pos.ne').smul continuous_liftH

/-- The hyperboloid vector of the point at parameter `s` on the geodesic from `p` to `q`
(up to the ray). -/
noncomputable def geodV (p q : H3) (s : unitInterval) : ℝ × ℂ × ℝ :=
  (1 - (s : ℝ)) • hyp p + (s : ℝ) • hyp q

theorem causal_geodV (p q : H3) (s : unitInterval) : Causal (geodV p q s) :=
  ((causal_hyp p).smul (sub_nonneg.2 (unitInterval.le_one s))).add
    ((causal_hyp q).smul (unitInterval.nonneg s))

theorem Q_geodV_pos (p q : H3) (s : unitInterval) : 0 < Q (geodV p q s) := by
  have h0 := unitInterval.nonneg s
  have h1 := unitInterval.le_one s
  have hA := (causal_hyp p).smul (sub_nonneg.2 h1)
  have hB := (causal_hyp q).smul h0
  rcases lt_or_le (s : ℝ) 1 with hs | hs
  · have := Q_add_ge hA hB
    rw [Q_smul, Q_hyp, mul_one] at this
    exact lt_of_lt_of_le (pow_pos (by linarith) 2) this
  · have := Q_add_ge hB hA
    rw [Q_smul, Q_hyp, mul_one, add_comm] at this
    exact lt_of_lt_of_le (pow_pos (by linarith) 2) this

/-- The point at parameter `s` on the geodesic from `p` to `q`. -/
noncomputable def geodPt (p q : H3) (s : unitInterval) : H3 :=
  rayPt (geodV p q s) (causal_geodV p q s) (Q_geodV_pos p q s)

theorem geodPt_zero (p q : H3) : geodPt p q 0 = p :=
  (rayPt_congr (by simp [geodV]) _ _ (causal_hyp p) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp p)

theorem geodPt_one (p q : H3) : geodPt p q 1 = q :=
  (rayPt_congr (by simp [geodV]) _ _ (causal_hyp q) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp q)

theorem geodPt_self (p : H3) (s : unitInterval) : geodPt p p s = p := by
  refine (rayPt_congr (Y' := hyp p) (by simp only [geodV]; rw [← add_smul]; simp) _ _
    (causal_hyp p) (by rw [Q_hyp]; exact one_pos)).trans (rayPt_hyp p)

/-- Isometries map geodesics to geodesics, at the same parameter. -/
theorem geodPt_smulH (g : SL2) (p q : H3) (s : unitInterval) :
    geodPt (smulH g p) (smulH g q) s = smulH g (geodPt p q s) := by
  rw [geodPt, geodPt, smulH_rayPt]
  refine rayPt_congr ?_ _ _ _ _
  simp only [geodV, hyp_smulH, hermAct_add, hermAct_smul]

theorem continuous_geodPt {α : Type*} [TopologicalSpace α] {a b : α → H3} {s : α → unitInterval}
    (ha : Continuous a) (hb : Continuous b) (hs : Continuous s) :
    Continuous fun x => geodPt (a x) (b x) (s x) := by
  refine continuous_coords_ptOf (Y := fun x => geodV (a x) (b x) (s x)) ?_
    (fun x => Q_geodV_pos _ _ _)
    (fun x => (pos_of_Q_pos (causal_geodV _ _ _) (Q_geodV_pos _ _ _)).2)
  have hs' : Continuous fun x => ((s x : unitInterval) : ℝ) := continuous_subtype_val.comp hs
  exact ((continuous_const.sub hs').smul (continuous_hyp.comp ha)).add
    (hs'.smul (continuous_hyp.comp hb))

section Homotopy

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **(4) The geodesic homotopy** from `σ` to `str σ`: at time `s` the point `σ f` moves a
fraction `s` of the way (in the hyperboloid sense) along the geodesic to `str σ f`. -/
noncomputable def strHomotopy (σ : C(Bary ι, H3)) : ContinuousMap.Homotopy σ (str σ) where
  toFun x := geodPt (σ x.2) (str σ x.2) x.1
  continuous_toFun := continuous_geodPt (σ.continuous.comp continuous_snd)
    ((str σ).continuous.comp continuous_snd) continuous_fst
  map_zero_left f := geodPt_zero _ _
  map_one_left f := geodPt_one _ _

theorem strHomotopy_apply (σ : C(Bary ι, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy σ (s, f) = geodPt (σ f) (str σ f) s := rfl

/-- The homotopy is constant at the vertices. -/
theorem strHomotopy_vertex (σ : C(Bary ι, H3)) (s : unitInterval) (i : ι) :
    strHomotopy σ (s, vertex i) = σ (vertex i) := by
  rw [strHomotopy_apply, str_vertex, geodPt_self]

/-- The homotopy is natural in the simplicial operator `θ`. -/
theorem strHomotopy_comp_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ)
    (σ : C(Bary κ, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy (σ.comp ⟨pushB θ, continuous_pushB θ⟩) (s, f) = strHomotopy σ (s, pushB θ f) := by
  rw [strHomotopy_apply, strHomotopy_apply, str_comp_pushB]; rfl

/-- The homotopy is equivariant under the isometries. -/
theorem strHomotopy_smulH (g : SL2) (σ : C(Bary ι, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ) (s, f)
      = smulH g (strHomotopy σ (s, f)) := by
  rw [strHomotopy_apply, strHomotopy_apply, str_smulH]
  exact geodPt_smulH g _ _ s

end Homotopy

/-! ### The volume of a straight 3-simplex -/

/-- A straight 3-simplex lies in the geodesic simplex on its vertices. -/
theorem range_str_subset (σ : C(Bary (Fin 4), H3)) :
    range (str σ) ⊆ geodSimplex (Sum.inl ∘ verts σ) := by
  rintro _ ⟨f, rfl⟩
  have hc := (pos_of_Q_pos (causal_comb (verts σ) f) (Q_comb_pos _ f)).2
  refine ⟨fun i => ((comb (verts σ) f).2.2)⁻¹ * (((f i : ℝ≥0) : ℝ) * (verts σ i).t⁻¹),
    fun i => ?_, ?_⟩
  · have := (verts σ i).pos
    have := (f i).2
    positivity
  · rw [str_apply, straight, liftH_rayPt]
    conv_lhs => rw [comb, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp_apply, lift]
    rw [hyp, smul_smul, smul_smul, mul_assoc]; rfl

/-- **(5) A straight 3-simplex has volume at most `v₃ = Cl₂(π/3)`.** -/
theorem vol_range_str_le (σ : C(Bary (Fin 4), H3)) :
    H3.vol (range (str σ)) ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  rw [← blochD_ω_eq_Cl_2]
  exact (measure_mono (range_str_subset σ)).trans (vol_geodSimplex_le _)

end QOU.HyperbolicVolume
