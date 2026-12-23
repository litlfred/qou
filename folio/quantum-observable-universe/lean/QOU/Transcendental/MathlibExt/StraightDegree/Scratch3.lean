import QOU.Transcendental.MathlibExt.StraightDegree.Scratch2
import QOU.Transcendental.MathlibExt.StraightDegree.Simplex
import Mathlib.MeasureTheory.Integral.Bochner.Set

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

section integral

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y}

theorem Geom.measurableSet_hull {v : Fin (d + 1) → Y} (hD : (Matrix.of (g.L ∘ v)).det ≠ 0) :
    MeasurableSet (g.hull v) := by
  have : g.hull v = ⋂ i, {y | 0 ≤ (Matrix.of (g.L ∘ v)).det * coord (g.L ∘ v) (g.L y) i} := by
    ext y; rw [mem_iInter]; exact mem_cone_iff hD
  rw [this]
  exact MeasurableSet.iInter fun i => (isClosed_le continuous_const
    (continuous_const.mul ((continuous_coord _ i).comp g.ind.continuous))).measurableSet

omit [MeasurableSpace Y] [BorelSpace Y] in
theorem Geom.dg_eq_indicator (v : Fin (d + 1) → Y) :
    (fun y => (g.dg v y : ℝ)) = (g.hull v).indicator
      fun _ => (((SignType.sign (Matrix.of (g.L ∘ v)).det : SignType) : ℤ) : ℝ) := by
  funext y
  by_cases h : y ∈ g.hull v
  · rw [Set.indicator_of_mem h, Geom.dg, deg_of_mem h]
  · rw [Set.indicator_of_notMem h, Geom.dg, deg_of_notMem h, Int.cast_zero]

/-- Simplices have finite volume. -/
def Geom.FinHull (g : Geom d Y) (ν : Measure Y) : Prop := ∀ v : Fin (d + 1) → Y, ν (g.hull v) ≠ ⊤

theorem Geom.integrable_dg (hf : g.FinHull ν) (v : Fin (d + 1) → Y) :
    Integrable (fun y => (g.dg v y : ℝ)) ν := by
  by_cases hD : (Matrix.of (g.L ∘ v)).det = 0
  · simp [Geom.dg, deg_of_det_eq_zero hD]
  · rw [Geom.dg_eq_indicator]
    exact (integrable_indicator_iff (Geom.measurableSet_hull hD)).2 (integrableOn_const (hf v))

/-- The signed volume of the part in `B` of the geodesic simplex with vertices `v`. -/
def Geom.svol (g : Geom d Y) (ν : Measure Y) (B : Set Y) (v : Fin (d + 1) → Y) : ℝ :=
  ∫ y in B, (g.dg v y : ℝ) ∂ν

theorem Geom.svol_univ (v : Fin (d + 1) → Y) : g.svol ν univ v =
    (((SignType.sign (Matrix.of (g.L ∘ v)).det : SignType) : ℤ) : ℝ) * (ν (g.hull v)).toReal := by
  rw [Geom.svol, Measure.restrict_univ]
  by_cases hD : (Matrix.of (g.L ∘ v)).det = 0
  · simp only [Geom.dg, deg_of_det_eq_zero hD, hD, sign_zero]; simp
  · rw [Geom.dg_eq_indicator, integral_indicator (Geom.measurableSet_hull hD), setIntegral_const,
      smul_eq_mul, mul_comm]; rfl

theorem Geom.sum_svol (hν : g.NullPlanes ν) (hf : g.FinHull ν) (B : Set Y) (u : Fin (d + 2) → Y) :
    ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * g.svol ν B (u ∘ j.succAbove) = 0 := by
  simp only [Geom.svol, ← integral_const_mul]
  rw [← integral_finset_sum _ fun j _ => ((g.integrable_dg hf _).restrict).const_mul _]
  refine integral_eq_zero_of_ae (ae_restrict_of_ae ?_)
  filter_upwards [Geom.ae_sum_dg hν u] with y hy
  show ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * (g.dg (u ∘ j.succAbove) y : ℝ) = 0
  exact_mod_cast hy

/-- A symmetry of the geometry: a homeomorphism that preserves the volume and the degree. -/
def Geom.Sym (g : Geom d Y) (ν : Measure Y) (f : Y ≃ₜ Y) : Prop :=
  MeasurePreserving f ν ν ∧ ∀ v y, g.dg (f ∘ v) (f y) = g.dg v y

theorem Geom.Sym.svol {f : Y ≃ₜ Y} (hf : g.Sym ν f) {B : Set Y} (hB : f ⁻¹' B = B)
    (v : Fin (d + 1) → Y) : g.svol ν B (f ∘ v) = g.svol ν B v := by
  rw [Geom.svol, ← hf.1.setIntegral_preimage_emb f.measurableEmbedding, hB]
  exact integral_congr_ae (Eventually.of_forall fun y => by simp only [hf.2])

end integral

/-! ### Quotients -/

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)}

/-- `p` is a surjective covering whose fibres are orbits of symmetries over `M`. -/
structure Geom.Quot (g : Geom d Y) (ν : Measure Y) (p : C(Y, M)) : Prop where
  cov : IsCoveringMap p
  surj : Function.Surjective p
  deck : ∀ y y', p y = p y' → ∃ f : Y ≃ₜ Y, g.Sym ν f ∧ (∀ z, p (f z) = p z) ∧ f y = y'

omit [MeasurableSpace M] [BorelSpace M] in
/-- **The volume cochain of a quotient.** For every set `A ⊆ M` there is a real cochain whose value
on a simplex of `M` is the signed volume, over `A`, of the straightening of any lift. -/
theorem Geom.Quot.exists_cochain (h : g.Quot ν p) :
    ∃ I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ, ∀ A (τ : C(Δ d, Y)),
      I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ) := by
  choose lft hl using fun σ : C(Δ d, M) => exists_lift h.cov h.surj σ
  refine ⟨fun A => linearCombination ℝ fun σ => g.svol ν (p ⁻¹' A) (vts (lft σ)), fun A τ => ?_⟩
  rw [linearCombination_single, one_smul]
  have e : p.comp (lft (p.comp τ)) = p.comp τ := hl _
  obtain ⟨f, hf, hpf, hfy⟩ := h.deck _ _ (DFunLike.congr_fun e (vert d 0))
  have e2 : (f : C(Y, Y)).comp (lft (p.comp τ)) = τ :=
    lift_unique h.cov (t := vert d 0) (ContinuousMap.ext fun t => by
      simpa [hpf] using DFunLike.congr_fun e t) hfy
  rw [← hf.svol (B := p ⁻¹' A) (by ext z; simp [hpf])]
  congr 1
  conv_rhs => rw [← e2]
  rfl

/-- `μ` is the measure on `M` for which `p` is locally measure preserving. -/
def Descends (p : C(Y, M)) (ν : Measure Y) (μ : Measure M) : Prop :=
  ∀ U : Set Y, IsOpen U → InjOn p U → ∀ A : Set M, MeasurableSet A → A ⊆ p '' U →
    μ A = ν (p ⁻¹' A ∩ U)

section cochain

variable (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ d, Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))

omit [MeasurableSpace M] [BorelSpace M] in
include h hν hf hI in
theorem Geom.Quot.cochain_sbd (A : Set M) (y : SC (singular M) ℝ (d + 1)) :
    I A (sbd d y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single σ c =>
    obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
    rw [← smul_single_one, map_smul, map_smul, sbd_single, map_sum]
    have e : ∀ i : Fin (d + 2), I A ((-1 : ℝ) ^ (i : ℕ) • single ((singular M).act (fv d i)
        (p.comp τ)) 1) = (-1 : ℝ) ^ (i : ℕ) * g.svol ν (p ⁻¹' A) (vts τ ∘ i.succAbove) := by
      intro i
      rw [map_smul, smul_eq_mul]
      congr 1
      refine (hI A (τ.comp (linC (fv d i)))).trans (congrArg _ (funext fun a => ?_))
      exact vts_act τ (fv d i) a
    rw [Finset.sum_congr rfl fun i _ => e i, Geom.sum_svol hν hf, smul_zero]

include h hf hI in
theorem Geom.Quot.cochain_union {A B : Set M} (hAB : Disjoint A B) (hB : MeasurableSet B)
    (y : SC (singular M) ℝ d) : I (A ∪ B) y = I A y + I B y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]; ring
  | single σ c =>
    obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
    rw [← smul_single_one, map_smul, map_smul, map_smul]
    have e := fun A => hI A τ
    simp only [sg] at e
    rw [e, e, e, ← smul_add]
    congr 1
    simp only [Geom.svol, preimage_union]
    exact setIntegral_union (hAB.preimage p) (hB.preimage p.continuous.measurable)
      (g.integrable_dg hf _).integrableOn (g.integrable_dg hf _).integrableOn

/-- The small measurable neighbourhoods of `y`. -/
abbrev smalls (y : M) : Filter (Set M) := (𝓝 y).smallSets ⊓ 𝓟 {A | MeasurableSet A}

/-- The cochains `I A` for `A` small around `y`, as one functional with values in germs. -/
def germI (I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ) (y : M) :
    SC (singular M) ℝ d →ₗ[ℝ] Germ (smalls y) ℝ where
  toFun c := ((fun A => I A c : Set M → ℝ) : Germ (smalls y) ℝ)
  map_add' a b := congrArg _ (funext fun A => map_add (I A) a b)
  map_smul' r a := congrArg _ (funext fun A => map_smul (I A) r a)

/-- The simplices of `M` that lift to a simplex on the sieve `V`. -/
def push (p : C(Y, M)) (V : Sieve (singular Y)) : Sieve (singular M) where
  P {n} (σ : C(Δ n, M)) := ∃ τ : C(Δ n, Y), V.P (A := singular Y) τ ∧ p.comp τ = σ
  act_mem w σ := by
    rintro ⟨τ, hτ, rfl⟩
    exact ⟨τ.comp (linC w), V.act_mem w hτ, rfl⟩

/-- The sieve of simplices of `Y` in a convex set whose image avoids a neighbourhood of `y`. -/
def Geom.awayM (g : Geom d Y) (p : C(Y, M)) (y : M) : Sieve (singular Y) :=
  inSets fun C : {C : Set Y // g.Conv C ∧ (p '' C)ᶜ ∈ 𝓝 y} => C.1

omit [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
include h in
theorem Geom.Quot.exists_leb [T2Space M] {y : M} {n : ℕ} (σ : (singular M).S n)
    (hσ : (inS ({y}ᶜ : Set M)).P σ) : ∃ r, Leb (push p (g.awayM p y)) σ r := by
  obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
  obtain ⟨r, hr⟩ := exists_leb_of_range (U := fun C : {C : Set Y // g.Conv C ∧ (p '' C)ᶜ ∈ 𝓝 y} =>
    C.1) τ fun t => by
      obtain ⟨_, hσ⟩ := hσ
      have hne : p (τ t) ≠ y := hσ ⟨t, rfl⟩
      obtain ⟨U, V, hU, hV, htU, hxV, hd⟩ := t2_separation hne
      obtain ⟨C, hCo, htC, hCU, hC⟩ := g.exists_conv _ ((hU.preimage p.continuous).mem_nhds htU)
      refine ⟨⟨C, hC, mem_of_superset (hV.mem_nhds hxV) ?_⟩, hCo.mem_nhds htC⟩
      rintro z hz ⟨c, hc, rfl⟩
      exact hd.le_bot ⟨hCU hc, hz⟩
  exact ⟨r, fun a v hv => ⟨τ.comp (linC v), hr a v hv, rfl⟩⟩

end cochain

section count

variable {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)} (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ (m + 1) →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ (m + 1), Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))

/-- A small positively oriented straight simplex `τ` of `Y` around a point `x` over `y`: its image
in `M` represents the hyperbolic orientation of `M` at `y`. -/
structure Geom.Marks (g : Geom (m + 1) Y) (p : C(Y, M)) (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) :
    Prop where
  straight : g.FaceStraight τ
  map_eq : p x = y
  nbhd : ∃ U : Set Y, IsOpen U ∧ InjOn p U ∧ range τ ⊆ U ∧ g.hull (vts τ) ⊆ U
  off : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)
  pos : g.dg (vts τ) x = 1

omit [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
theorem Geom.Marks.inj {y : M} {τ : C(Δ (m + 1), Y)} {x : Y} (H : g.Marks p y τ x) :
    InjOn p (g.hull (vts τ)) := by
  obtain ⟨U, _, hU, _, h⟩ := H.nbhd
  exact hU.mono h

omit [MeasurableSpace Y] [BorelSpace Y] in
theorem Geom.hull_face (v : Fin (m + 2) → Y) (j : Fin (m + 2)) :
    g.hull (v ∘ j.succAbove) ⊆ g.hull v := by
  rintro y ⟨r, hr, c, hc, e⟩
  refine ⟨r, hr, Fin.insertNth j 0 c, fun i => ?_, ?_⟩
  · rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
    · simp
    · simpa using hc a
  · rw [Fin.sum_univ_succAbove _ j, e]
    simp

variable {y : M} {τ : C(Δ (m + 1), Y)} {x : Y}

omit [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
theorem Geom.Marks.mem_hull (H : g.Marks p y τ x) : x ∈ g.hull (vts τ) := by
  by_contra hn
  have := H.pos
  rw [Geom.dg, deg_of_notMem hn] at this
  exact zero_ne_one this

omit [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
/-- The image in `M` of a marking simplex is a relative cycle at `y`. -/
theorem Geom.Marks.mem_cyc {k : Type} [CommRing k] (H : g.Marks p y τ x) :
    sg k (p.comp τ) ∈ relCyc (onSetCpx k (inS ({y}ᶜ : Set M))) m := by
  show sbd m (sg k (p.comp τ)) ∈ (onSetCpx k (inS ({y}ᶜ : Set M))).N m
  rw [sbd_single]
  refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
  rintro _ ⟨t, rfl⟩ hy
  have h1 := H.straight j t
  have h2 : p (τ (lin (fv m j) t)) = p x := (show p (τ (lin (fv m j) t)) = y from hy).trans H.map_eq.symm
  rw [H.inj (Geom.hull_face _ _ h1) H.mem_hull h2] at h1
  exact H.off j h1

/-- The class of the marking simplex in `H(M, M ∖ y)`. -/
def Geom.Marks.cls {k : Type} [CommRing k] (H : g.Marks p y τ x) : relHS k M {y}ᶜ (m + 1) :=
  relCls _ m ⟨_, H.mem_cyc (k := k)⟩

include h hν hf hI in
omit [MeasurableSpace M] [BorelSpace M] in
/-- **Counting near a point.** If a cycle `z` has at `y` the class of the marking simplex `τ`, then
over each small set `A` around `y` the volume cochain is the same on `z` and on `τ`. -/
theorem Geom.Quot.eventually_eq [MeasurableSpace M] [T2Space M] (H : g.Marks p y τ x)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) :
    ∀ᶠ A in smalls y, I A z.1 = I A (sg ℝ (p.comp τ)) := by
  set P := onSetCpx ℝ (inS ({y}ᶜ : Set M))
  have hz0 : sbd m z.1 = 0 := LinearMap.mem_ker.1 z.2
  have hzP : z.1 ∈ relCyc P m := by
    show sbd m z.1 ∈ P.N m
    rw [hz0]; exact Submodule.zero_mem _
  have hcl : relCls P m (⟨z.1, hzP⟩ - ⟨_, H.mem_cyc (k := ℝ)⟩) = 0 := by
    rw [map_sub, sub_eq_zero, ← toRelHS_absCls]; exact hz
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff P m _).1 hcl
  have hG : ∀ c, germI I y (sbd (m + 1) c) = 0 := fun c =>
    Germ.coe_eq.2 (Eventually.of_forall fun A => h.cochain_sbd hν hf hI A c)
  have key := apply_eq_zero (I := germI I y) hG (D := push p g.flat) (V := push p (g.awayM p y))
    (P := inS {y}ᶜ) (a := 0) (e := z.1 - sg ℝ (p.comp τ) - sbd (m + 1) b)
    (by
      rintro σ ⟨ρ, hρ, rfl⟩
      refine Germ.coe_eq.2 (Eventually.of_forall fun A => ?_)
      refine (hI A ρ).trans ?_
      simp [Geom.svol, g.dg_flat hρ])
    (by
      rintro σ ⟨ρ, ⟨⟨C, hC, hCy⟩, hρ⟩, rfl⟩
      refine Germ.coe_eq.2 (mem_inf_of_left ?_)
      filter_upwards [eventually_smallSets.2 ⟨_, hCy, fun _ h => h⟩] with A hA
      refine (hI A ρ).trans (setIntegral_eq_zero_of_forall_eq_zero fun q hq => ?_)
      rw [Geom.dg, deg_of_notMem fun hc => ?_, Int.cast_zero]
      exact hA hq ⟨q, hC _ (vts ρ) (fun i => hρ ⟨vert _ i, rfl⟩) hc, rfl⟩)
    (fun σ hσ => h.exists_leb σ hσ) (fun G => zero_smul ℝ G) hb
    (by
      rw [map_sub, map_sub, sbd_sbd, sub_zero, hz0, zero_sub]
      refine Submodule.neg_mem _ (Submodule.mem_sup_left ?_)
      rw [sbd_single]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
        (single_mem_Csm ⟨τ.comp (linC (fv m j)), ⟨_, H.straight j⟩, rfl⟩))
  rw [map_sub, hG, sub_zero, map_sub, sub_eq_zero] at key
  exact Germ.coe_eq.1 key

include hf in
/-- Near `y`, the signed volume of the marking simplex over `A` is the volume of `A`. -/
theorem Geom.Quot.eventually_svol (h : g.Quot ν p) {μ : Measure M} (hμ : Descends p ν μ)
    (H : g.Marks p y τ x) :
    ∀ᶠ A in smalls y, g.svol ν (p ⁻¹' A) (vts τ) = (μ A).toReal ∧ μ A ≠ ⊤ := by
  obtain ⟨U, hU, hUo, hxU⟩ := mem_nhds_iff.1 (g.dg_eventually_eq (vts τ) H.off)
  have hU1 : ∀ q ∈ U, g.dg (vts τ) q = 1 := fun q hq => (hU hq).trans H.pos
  have hUh : U ⊆ g.hull (vts τ) := fun q hq => by
    by_contra hn
    have := hU1 q hq
    rw [Geom.dg, deg_of_notMem hn] at this
    exact zero_ne_one this
  have hpU : p '' U ∈ 𝓝 y := by
    rw [← H.map_eq]
    exact h.cov.isLocalHomeomorph.isOpenMap.image_mem_nhds (hUo.mem_nhds hxU)
  filter_upwards [mem_inf_of_left (eventually_smallSets.2 ⟨_, hpU, fun _ h => h⟩),
    mem_inf_of_right (mem_principal_self _)] with A hA hAm
  have hAm' : MeasurableSet (p ⁻¹' A) := p.continuous.measurable hAm
  rw [hμ U hUo (H.inj.mono hUh) A hAm hA]
  refine ⟨?_, ((measure_mono (inter_subset_right.trans hUh)).trans_lt (hf _).lt_top).ne⟩
  have e : ∀ q ∈ p ⁻¹' A, (g.dg (vts τ) q : ℝ) = U.indicator 1 q := fun q hq => by
    by_cases hqU : q ∈ U
    · rw [Set.indicator_of_mem hqU, hU1 q hqU]; simp
    · rw [Set.indicator_of_notMem hqU, Geom.dg, deg_of_notMem, Int.cast_zero]
      intro hqh
      obtain ⟨u, hu, hpu⟩ := hA hq
      exact hqU (H.inj (hUh hu) hqh hpu ▸ hu)
  rw [Geom.svol, setIntegral_congr_fun hAm' e, integral_indicator_one hUo.measurableSet,
    Measure.real, Measure.restrict_apply hUo.measurableSet, inter_comm]

include h hν hf hI in
/-- **Counting.** On a compact quotient `M`, let `z` be a real cycle whose class at each point is
that of a small positively oriented straight simplex. Then the volume cochain takes on `z` the value
`Vol(M)`. -/
theorem Geom.Quot.count [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) :
    I univ z.1 = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
  let P : Set M → Prop := fun S => ∃ T, MeasurableSet T ∧ S ⊆ T ∧
    ∀ A, MeasurableSet A → A ⊆ T → I A z.1 = (μ A).toReal ∧ μ A ≠ ⊤
  have h0 : P ∅ := ⟨∅, MeasurableSet.empty, subset_rfl, fun A _ hA => by
    rw [subset_empty_iff.1 hA]
    have := h.cochain_union hf hI (disjoint_empty (∅ : Set M)) MeasurableSet.empty z.1
    rw [union_empty] at this
    simpa using this⟩
  have hP : P univ := by
    refine isCompact_univ.induction_on h0 (fun S T hST ⟨B, hB, hTB, hb⟩ =>
      ⟨B, hB, hST.trans hTB, hb⟩) ?_ ?_
    · rintro S T ⟨B, hB, hSB, hb⟩ ⟨C, hC, hTC, hc⟩
      refine ⟨B ∪ C, hB.union hC, union_subset_union hSB hTC, fun A hA hABC => ?_⟩
      have h1 := hb (A ∩ B) (hA.inter hB) inter_subset_right
      have h2 := hc (A \ B) (hA.diff hB) fun q hq => (hABC hq.1).resolve_left hq.2
      have hd : Disjoint (A ∩ B) (A \ B) := disjoint_sdiff_inter.symm
      have h3 := h.cochain_union hf hI hd (hA.diff hB) z.1
      have h4 := measure_inter_add_diff (μ := μ) A hB
      rw [inter_union_diff] at h3
      rw [h3, h1.1, h2.1, ← h4, ENNReal.toReal_add h1.2 h2.2]
      exact ⟨rfl, ENNReal.add_ne_top.2 ⟨h1.2, h2.2⟩⟩
    · intro y _
      obtain ⟨τ, x, H, hy⟩ := hz y
      have h1 := (h.eventually_eq hν hf hI H z hy).and (Geom.Quot.eventually_svol hf h hμ H)
      obtain ⟨S, hS, hS'⟩ := eventually_smallSets.1 (eventually_inf_principal.1 h1)
      refine ⟨interior S, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.2 hS), interior S,
        isOpen_interior.measurableSet, subset_rfl, fun A hA hAS => ?_⟩
      obtain ⟨e1, e2, e3⟩ := hS' A (hAS.trans interior_subset) hA
      exact ⟨e1.trans ((hI A τ).trans e2), e3⟩
  obtain ⟨T, _, hT, hP⟩ := hP
  exact hP univ MeasurableSet.univ hT

include h hν hf in
/-- **The signed volumes of a fundamental cycle sum to the volume.** -/
theorem Geom.Quot.sum_svol_eq [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls)
    (lft : C(Δ (m + 1), M) → C(Δ (m + 1), Y)) (hl : ∀ σ, p.comp (lft σ) = σ) :
    μ univ = ENNReal.ofReal (z.1.sum fun σ a => a * g.svol ν univ (vts (lft σ))) := by
  obtain ⟨I, hI⟩ := h.exists_cochain
  obtain ⟨h1, h2⟩ := h.count hν hf hI hμ z hz
  rw [← ENNReal.ofReal_toReal h2, ← h1]
  congr 1
  conv_lhs => rw [← Finsupp.sum_single z.1, Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  have := hI univ (lft σ)
  rw [hl, preimage_univ] at this
  rw [← smul_single_one, map_smul, smul_eq_mul]
  exact congrArg _ this

include h hν hf in
/-- **Volume and the `ℓ¹` norm.** If the geodesic simplices have volume at most `v`, a fundamental
cycle `z` has `Vol(M) ≤ v · ‖z‖₁`. -/
theorem Geom.Quot.volume_le [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    {v : ℝ} (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v) (hv0 : 0 ≤ v)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) :
    μ univ ≤ ENNReal.ofReal (v * z.1.sum fun _ a => |a|) := by
  choose lft hl using fun σ : C(Δ (m + 1), M) => exists_lift h.cov h.surj σ
  rw [h.sum_svol_eq hν hf hμ z hz lft hl]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [Finsupp.sum, Finsupp.sum, Finset.mul_sum]
  refine Finset.sum_le_sum fun σ _ => (le_abs_self _).trans ?_
  rw [abs_mul, mul_comm v]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  rw [Geom.svol_univ, abs_mul, abs_of_nonneg ENNReal.toReal_nonneg]
  have h1 : (ν (g.hull (vts (lft σ)))).toReal ≤ v := ENNReal.toReal_le_of_le_ofReal hv0 (hv _)
  have h2 : ∀ s : SignType, |((s : ℤ) : ℝ)| ≤ 1 := fun s => by cases s <;> simp
  exact (mul_le_mul (h2 _) h1 ENNReal.toReal_nonneg zero_le_one).trans (one_mul v).le

end count

end MathlibExt.StraightDegree
