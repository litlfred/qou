import QOU.Transcendental.MathlibExt.SingularSubdivision
import MathlibExt.BarycentricSubdivisionDiameter

/-!
# Iterated subdivision makes singular chains small

Let `U` be a family of subsets of `X` whose interiors cover `X`. A singular simplex is
`U`-small when its image lies in some `U α`. For every singular simplex `σ` some iterated
subdivision `S^r σ` is a combination of `U`-small simplices (`exists_sS_pow_small`); moreover
the least such `r`, as given by the Lebesgue condition `Leb`, does not grow on the faces of `σ`
(`Leb.face`), and is `0` on small simplices (`Leb.of_small`). This is Hatcher, *Algebraic
Topology*, Prop. 2.21, step (3).

**Why.** The sets `σ⁻¹(interior U α)` are an open cover of the compact simplex `Δⁿ`, so they
have a Lebesgue number `δ`. A linear simplex of diameter less than `δ` lies in one ball of
radius `δ` and hence in one of the sets. The linear simplices of `S^r ιₙ` have diameter at most
`(n/(n+1))^r` (`MathlibExt.BarycentricSubdivisionDiameter.small_S_pow`), which is less than `δ`
for large `r`. The face maps are isometric, which gives the bound on faces.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SmallSingularChains

open Finsupp Set Metric MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.BarycentricSubdivisionDiameter

variable {k : Type*} [CommRing k] {X : Type*} [TopologicalSpace X] {ι : Type*} (U : ι → Set X)

/-- A singular simplex is `U`-small when its image lies in some `U α`. -/
def IsSmall {n : ℕ} (σ : Sing X n) : Prop := ∃ α, range σ ⊆ U α

/-- The `U`-small chains. -/
abbrev Csm (k : Type*) [CommRing k] (n : ℕ) : Submodule k (SC k X n) :=
  supported k k {σ : Sing X n | IsSmall U σ}

/-- The contraction factor `n / (n + 1)`. -/
def q (n : ℕ) : ℝ := n / (n + 1)

theorem q_nonneg (n : ℕ) : 0 ≤ q n := by unfold q; positivity

theorem q_lt_one (n : ℕ) : q n < 1 := by
  unfold q; rw [div_lt_one (by positivity)]; linarith

theorem q_le_q_succ (n : ℕ) : q n ≤ q (n + 1) := by
  unfold q; push_cast
  rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith

/-- The Lebesgue condition: every linear simplex of diameter at most `q n ^ r` is `U`-small
after composing with `σ`. -/
def Leb {n : ℕ} (σ : Sing X n) (r : ℕ) : Prop :=
  ∀ (a : ℕ) (v : Fin (a + 1) → Δ n), diam (range v) ≤ q n ^ r → IsSmall U (σ.comp (linC v))

variable {U}

theorem Leb.of_small {n : ℕ} {σ : Sing X n} (h : IsSmall U σ) : Leb U σ 0 := by
  obtain ⟨α, hα⟩ := h
  intro a v _
  exact ⟨α, (range_comp_subset_range (linC v) σ).trans hα⟩

theorem Leb.mono {n : ℕ} {σ : Sing X n} {r s : ℕ} (h : Leb U σ r) (hrs : r ≤ s) : Leb U σ s :=
  fun a v hv => h a v (hv.trans (pow_le_pow_of_le_one (q_nonneg n) (q_lt_one n).le hrs))

/-- The face maps are isometric. -/
theorem dist_faceMap_le {n : ℕ} (i : Fin (n + 2)) (x y : Δ n) :
    dist (faceMap n i x) (faceMap n i y) ≤ dist x y := by
  rw [Subtype.dist_eq, Subtype.dist_eq]
  refine (dist_pi_le_iff dist_nonneg).2 fun j => ?_
  have hcoord : ∀ z : Δ n, (faceMap n i z).1 j =
      ∑ l : Fin (n + 1), z.1 l * (if i.succAbove l = j then 1 else 0) := by
    intro z
    simp only [faceMap, linC, ContinuousMap.coe_mk, lin_apply, vert]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Pi.single_apply]
    simp only [eq_comm]
  rw [hcoord, hcoord]
  by_cases hj : i = j
  · subst hj
    simp [Fin.succAbove_ne]
  · obtain ⟨l₀, hl₀⟩ := Fin.exists_succAbove_eq (Ne.symm hj)
    have hs : ∀ z : Δ n, ∑ l : Fin (n + 1), z.1 l * (if i.succAbove l = j then 1 else 0) = z.1 l₀ := by
      intro z
      rw [Finset.sum_eq_single l₀]
      · simp [hl₀]
      · intro l _ hl
        rw [if_neg (fun h => hl (Fin.succAbove_right_injective (h.trans hl₀.symm))), mul_zero]
      · simp
    rw [hs, hs]
    exact dist_le_pi_dist x.1 y.1 l₀

theorem diam_range_faceMap_le {n a : ℕ} (i : Fin (n + 2)) (v : Fin (a + 1) → Δ n) :
    diam (range (faceMap n i ∘ v)) ≤ diam (range v) := by
  refine diam_le_of_forall_dist_le diam_nonneg ?_
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  exact (dist_faceMap_le i (v x) (v y)).trans
    (dist_le_diam_of_mem (finite_range v).isBounded (mem_range_self x) (mem_range_self y))

theorem faceMap_comp_linC {n a : ℕ} (i : Fin (n + 2)) (v : Fin (a + 1) → Δ n) :
    (faceMap n i).comp (linC v) = linC (faceMap n i ∘ v) := by
  ext1 t
  exact lin_lin _ v t

/-- The Lebesgue condition passes to faces. -/
theorem Leb.face {n r : ℕ} {σ : Sing X (n + 1)} (h : Leb U σ r) (i : Fin (n + 2)) :
    Leb U (σ.comp (faceMap n i)) r := by
  intro a v hv
  rw [ContinuousMap.comp_assoc, faceMap_comp_linC]
  exact h a _ ((diam_range_faceMap_le i v).trans (hv.trans
    (pow_le_pow_left₀ (q_nonneg n) (q_le_q_succ n) r)))

/-- A point of a linear simplex is within its vertex diameter of its first vertex. -/
theorem dist_lin_le {n a : ℕ} (v : Fin (a + 1) → Δ n) (t : Δ a) :
    dist (lin v t) (v 0) ≤ diam (range v) := by
  rw [← (isometry_emb n).dist_eq, ← (isometry_emb n).diam_image, ← range_comp,
    ← convexHull_diam]
  refine dist_le_diam_of_mem (isBounded_convexHull.2 (finite_range _).isBounded)
    (emb_lin_mem_convexHull v t) (subset_convexHull ℝ _ (mem_range_self 0))

/-- Every singular simplex satisfies the Lebesgue condition for some `r`. -/
theorem exists_leb (hU : ∀ x, ∃ α, U α ∈ nhds x) {n : ℕ} (σ : Sing X n) : ∃ r, Leb U σ r := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_univ_toTopObj n)
    (c := fun α => σ ⁻¹' interior (U α)) (fun α => isOpen_interior.preimage σ.continuous)
    (fun x _ => by
      obtain ⟨α, hα⟩ := hU (σ x)
      exact mem_iUnion.2 ⟨α, mem_interior_iff_mem_nhds.2 hα⟩)
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hδ (q_lt_one n)
  refine ⟨r, fun a v hv => ?_⟩
  obtain ⟨α, hα⟩ := hball (v 0) (mem_univ _)
  refine ⟨α, ?_⟩
  rintro _ ⟨t, rfl⟩
  have : lin v t ∈ ball (v 0) δ := mem_ball.2 ((dist_lin_le v t).trans_lt (hv.trans_lt hr))
  exact interior_subset (hα this)

theorem map_S_pow {P P' : Type*} (bary : ∀ m : ℕ, (Fin (m + 1) → P) → P)
    (bary' : ∀ m : ℕ, (Fin (m + 1) → P') → P') (f : P → P')
    (hf : ∀ m w, f (bary m w) = bary' m (f ∘ w)) (m r : ℕ) (y : Ch k P m) :
    mapCh f m (((S bary m) ^ r) y) = ((S bary' m) ^ r) (mapCh f m y) := by
  induction r with
  | zero => simp
  | succ r ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply,
      map_S bary bary' f hf, ih]

theorem emb_bΔ {n : ℕ} : ∀ m (w : Fin (m + 1) → Δ n), emb (bΔ n m w) = bary m (emb ∘ w) := by
  intro m w
  rw [bΔ, emb_baryΔ, bary_eq]
  rfl

theorem mem_support_mapCh {P P' : Type*} (f : P → P') (hf : Function.Injective f) {m : ℕ}
    (y : Ch k P m) {v : Fin (m + 1) → P} (hv : v ∈ y.support) :
    f ∘ v ∈ (mapCh f m y).support := by
  have hinj : Function.Injective fun w : Fin (m + 1) → P => f ∘ w :=
    fun a b h => funext fun i => hf (congrFun h i)
  rw [Finsupp.mem_support_iff] at hv ⊢
  simp only [mapCh, lmapDomain_apply]
  rwa [Finsupp.mapDomain_apply hinj]

theorem dist_vert_le (n : ℕ) (i j : Fin (n + 1)) : dist (vert n i) (vert n j) ≤ 1 := by
  rw [Subtype.dist_eq]
  refine (dist_pi_le_iff zero_le_one).2 fun l => ?_
  simp only [vert, Pi.single_apply]
  split_ifs <;> simp [NNReal.dist_eq]

theorem diam_range_vert_le (n : ℕ) : diam (range (vert n)) ≤ 1 := by
  refine diam_le_of_forall_dist_le zero_le_one ?_
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact dist_vert_le n i j

/-- The linear simplices of `S^r ιₙ` have diameter at most `(n/(n+1))^r`. -/
theorem diam_le_of_mem_support (n r : ℕ) {v : Fin (n + 1) → Δ n}
    (hv : v ∈ (((S (k := k) (bΔ n) n) ^ r) (single (vert n) 1)).support) :
    diam (range v) ≤ q n ^ r := by
  have h1 := mem_support_mapCh (k := k) emb (emb_injective n) _ hv
  rw [map_S_pow (bΔ n) bary emb emb_bΔ, mapCh_single] at h1
  have h2 := (small_S_pow n (emb ∘ vert n) r (emb ∘ v) h1).2
  rw [range_comp, range_comp, (isometry_emb n).diam_image, (isometry_emb n).diam_image] at h2
  calc diam (range v) ≤ q n ^ r * diam (range (vert n)) := h2
    _ ≤ q n ^ r * 1 := mul_le_mul_of_nonneg_left (diam_range_vert_le n)
        (pow_nonneg (q_nonneg n) r)
    _ = q n ^ r := mul_one _

theorem push_linCh_eq {n : ℕ} (σ : Sing X n) (y : Ch k (Δ n) n) :
    push σ n (linCh n n y) = lmapDomain k k (fun v => σ.comp (linC v)) y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single v c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, linCh_single, push_single,
      lmapDomain_apply, mapDomain_single]

/-- Under the Lebesgue condition, `S^r σ` is a `U`-small chain. -/
theorem sS_pow_mem {n r : ℕ} {σ : Sing X n} (h : Leb U σ r) :
    ((sS (k := k) n) ^ r) (single σ 1) ∈ Csm U k n := by
  rw [sS_pow_single, push_linCh_eq]
  have hy : ((S (k := k) (bΔ n) n) ^ r) (single (vert n) 1) ∈
      supported k k {v : Fin (n + 1) → Δ n | diam (range v) ≤ q n ^ r} :=
    (mem_supported k _).2 fun v hv => diam_le_of_mem_support n r hv
  have := Submodule.mem_map_of_mem (f := lmapDomain k k (fun v => σ.comp (linC v))) hy
  rw [lmapDomain_supported] at this
  refine supported_mono ?_ this
  rintro _ ⟨v, hv, rfl⟩
  exact h n v hv

/-- A linear map that sends small simplices to small chains preserves small chains. -/
theorem map_mem_Csm {n m : ℕ} {N : Submodule k (SC k X m)} (L : SC k X n →ₗ[k] SC k X m)
    (hL : ∀ σ : Sing X n, IsSmall U σ → L (single σ 1) ∈ N) {y : SC k X n} (hy : y ∈ Csm U k n) :
    L y ∈ N := by
  rw [Csm, supported_eq_span_single] at hy
  induction hy using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨σ, hσ, rfl⟩ := hx
    exact hL σ hσ
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact N.add_mem hx hy
  | smul c x _ hx => rw [map_smul]; exact N.smul_mem c hx

theorem single_mem_Csm {n : ℕ} {σ : Sing X n} (h : IsSmall U σ) : single σ (1 : k) ∈ Csm U k n :=
  single_mem_supported k _ h

theorem push_mem_Csm {n p : ℕ} {σ : Sing X p} (h : IsSmall U σ) (y : C(Δ n, Δ p) →₀ k) :
    push σ n y ∈ Csm U k n := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | single τ c =>
    rw [← smul_single_one, map_smul, push_single]
    refine Submodule.smul_mem _ c (single_mem_Csm ?_)
    obtain ⟨α, hα⟩ := h
    exact ⟨α, (range_comp_subset_range τ σ).trans hα⟩

theorem sbd_mem_Csm {n : ℕ} {y : SC k X (n + 1)} (hy : y ∈ Csm U k (n + 1)) :
    sbd n y ∈ Csm U k n := by
  refine map_mem_Csm _ (fun σ hσ => ?_) hy
  rw [sbd_single]
  refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (single_mem_Csm ?_)
  obtain ⟨α, hα⟩ := hσ
  exact ⟨α, (range_comp_subset_range _ σ).trans hα⟩

theorem sS_mem_Csm {n : ℕ} {y : SC k X n} (hy : y ∈ Csm U k n) : sS n y ∈ Csm U k n :=
  map_mem_Csm _ (fun σ hσ => by rw [sS_single]; exact push_mem_Csm hσ _) hy

theorem sS_pow_mem_Csm {n : ℕ} (r : ℕ) {y : SC k X n} (hy : y ∈ Csm U k n) :
    ((sS n) ^ r) y ∈ Csm U k n := by
  induction r with
  | zero => simpa using hy
  | succ r ih => rw [pow_succ', Module.End.mul_apply]; exact sS_mem_Csm ih

theorem sT_mem_Csm {n : ℕ} {y : SC k X n} (hy : y ∈ Csm U k n) : sT n y ∈ Csm U k (n + 1) :=
  map_mem_Csm _ (fun σ hσ => by rw [sT_single]; exact push_mem_Csm hσ _) hy

end MathlibExt.SmallSingularChains

end
