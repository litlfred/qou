import QOU.Transcendental.Confinement.HeatBathStep

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Averaging over a finite set of links

`LayerAverage M S` is the Haar average over the links in a finite set `S`, with the other links
fixed. It is built from the averages over single links, one after the other (`layerAverage`). The
order does not matter, because two integrals may be exchanged (`linkAverage_comm`).

Archimedean step: T3 `linkAverage_comm`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open MeasureTheory Finset LocalWeightRatio
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E G : Type*} [DecidableEq E] [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- **The averages over two links commute.** -/
theorem linkAverage_comm [Countable E] [CompactSpace G] [FirstCountableTopology G] (k l : E)
    (F : C(E → G, ℝ)) : (linkAverage E G).A k ((linkAverage E G).A l F) =
      (linkAverage E G).A l ((linkAverage E G).A k F) := by
  by_cases hkl : k = l
  · rw [hkl]
  letI := borel G; haveI : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haarMeasure ⊤
  haveI : IsFiniteMeasure μ := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  ext U
  change ∫ g, ∫ h, F (upd l h (upd k g U)) ∂μ ∂μ = ∫ h, ∫ g, F (upd k g (upd l h U)) ∂μ ∂μ
  have e : ∀ g h : G, upd l h (upd k g U) = upd k g (upd l h U) := fun g h => by
    funext j
    by_cases hj : j = k
    · have : j ≠ l := fun e => hkl (hj.symm.trans e)
      simp [upd, hj, hkl]
    · simp [upd, hj]
  have hc : Continuous (Function.uncurry fun g h : G => F (upd l h (upd k g U))) :=
    F.continuous.comp (continuous_pi fun j => by
      unfold upd
      refine Continuous.mul ?_ (Continuous.mul ?_ continuous_const)
      · split_ifs
        · exact continuous_snd
        · exact continuous_const
      · split_ifs
        · exact continuous_fst
        · exact continuous_const)
  rw [integral_integral_swap_of_hasCompactSupport hc (HasCompactSupport.of_compactSpace _)]
  simp only [e]

/-- The average over the links in `S`, with the others fixed. -/
structure LayerAverage (M : LinkAverage E G) (S : Finset E) where
  /-- the average -/
  A : C(E → G, ℝ) → C(E → G, ℝ)
  add : ∀ F F', A (F + F') = A F + A F'
  nonneg : ∀ (F : C(E → G, ℝ)) U, (∀ V, (∀ j, j ∉ S → V j = U j) → 0 ≤ F V) → 0 ≤ A F U
  pos : ∀ F : C(E → G, ℝ), (∀ U, 0 < F U) → ∀ U, 0 < A F U
  pull : ∀ H F : C(E → G, ℝ), (∀ U U', (∀ j, j ∉ S → U j = U' j) → H U = H U') →
    A (H * F) = H * A F
  indep : ∀ F U U', (∀ j, j ∉ S → U j = U' j) → A F U = A F U'
  comm : ∀ l F, A (M.A l F) = M.A l (A F)
  step : ∀ l ∈ S, ∀ F, A (M.A l F) = A F
  I_A : ∀ F, M.I.mean (A F) = M.I.mean F
  shift : ∀ (a : E → G), (∀ j ∈ S, ∀ g, a j * g = g * a j) → ∀ F U, A F (a * U) = A (shift a F) U

/-- The average over no links. -/
def LayerAverage.empty (M : LinkAverage E G) : LayerAverage M ∅ where
  A F := F
  add _ _ := rfl
  nonneg _ U h := h U fun _ _ => rfl
  pos _ h := h
  pull _ _ _ := rfl
  indep F _ _ h := congrArg F (funext fun j => h j (notMem_empty j))
  comm _ _ := rfl
  step l hl := (notMem_empty l hl).elim
  I_A _ := rfl
  shift _ _ _ _ := rfl

/-- Average over one more link. -/
def LayerAverage.addLink {M : LinkAverage E G} (hM : ∀ k l F, M.A k (M.A l F) = M.A l (M.A k F))
    {S : Finset E} (L : LayerAverage M S) (l : E) : LayerAverage M (insert l S) :=
  have pull1 : ∀ H F : C(E → G, ℝ), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
      M.A l (H * F) = H * M.A l F := fun H F h => by
    ext U
    have e : slice l U (H * F) = algebraMap ℝ C(G, ℝ) (H U) * slice l U F := by
      ext g
      change H (upd l g U) * F (upd l g U) = H U * F (upd l g U)
      rw [h _ U fun j hj => upd_ne hj g U]
    change M.A l (H * F) U = H U * M.A l F U
    rw [M.A_apply, M.A_apply, e, M.m_smul]
  have one1 : M.A l 1 = 1 := by
    have h1 : M.A l 1 = algebraMap ℝ C(E → G, ℝ) (M.m 1) * 1 := by
      ext U; rw [M.A_apply, mul_one]; rfl
    have h2 := M.I_A l 1
    rw [h1, M.I.smul, M.I.one, mul_one] at h2
    rw [h1, h2, map_one, one_mul]
  have fix1 : ∀ H : C(E → G, ℝ), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') → M.A l H = H :=
    fun H h => by
      have := pull1 H 1 h
      rwa [mul_one, one1, mul_one] at this
  { A := fun F => M.A l (L.A F)
    add := fun F F' => by
      rw [L.add]; ext U
      change M.A l _ U = M.A l _ U + M.A l _ U
      rw [M.A_apply, M.A_apply, M.A_apply, ← map_add]; rfl
    nonneg := fun F U h => by
      rw [M.A_apply]
      refine M.m_nonneg _ fun g => L.nonneg F _ fun V hV => h V fun j hj => ?_
      rw [mem_insert, not_or] at hj
      rw [hV j hj.2, upd_ne hj.1]
    pos := fun F h U => by
      rw [M.A_apply]; exact M.m_pos _ fun g => L.pos F h _
    pull := fun H F h => by
      rw [L.pull H F fun U U' hU => h U U' fun j hj => hU j fun hj' => hj (mem_insert_of_mem hj')]
      exact pull1 _ _ fun U U' hU => h U U' fun j hj => hU j fun e => hj (e ▸ mem_insert_self _ _)
    indep := fun F U U' h => by
      let U'' : E → G := fun j => if j = l then U' j else U j
      rw [M.indep l _ U U'' fun j hj => (if_neg hj).symm, M.A_apply, M.A_apply]
      congr 1
      ext g
      refine L.indep F _ _ fun j hj => ?_
      by_cases hjl : j = l
      · simp [upd, U'', hjl]
      · rw [upd_ne hjl, upd_ne hjl, show U'' j = U j from if_neg hjl]
        exact h j fun h' => (mem_insert.1 h').elim hjl hj
    comm := fun k F => by rw [L.comm, hM]
    step := fun k hk F => by
      rcases mem_insert.1 hk with rfl | hk
      · rw [L.comm]; exact fix1 _ (M.indep _ _)
      · rw [L.step k hk]
    I_A := fun F => by rw [M.I_A, L.I_A]
    shift := fun a ha F U => by
      rw [M.A_apply, M.A_apply]
      congr 1
      ext g
      change L.A F (upd l g (a * U)) = L.A (CompactGaugeHaarModel.shift a F) (upd l g U)
      rw [← L.shift a (fun j hj => ha j (mem_insert_of_mem hj))]
      congr 1
      funext j
      by_cases hj : j = l
      · subst hj
        simp only [upd, if_true, Pi.mul_apply]
        rw [← mul_assoc, ← mul_assoc, ha j (mem_insert_self _ _)]
      · simp [upd, hj] }

/-- The average over a list of links. -/
def LayerAverage.ofList {M : LinkAverage E G} (hM : ∀ k l F, M.A k (M.A l F) = M.A l (M.A k F)) :
    (L : List E) → LayerAverage M L.toFinset
  | [] => LayerAverage.empty M
  | l :: L => List.toFinset_cons (a := l) (l := L) ▸ (ofList hM L).addLink hM l

/-- The Haar average over the links in `S`. -/
noncomputable def layerAverage [Countable E] [CompactSpace G] [FirstCountableTopology G]
    (S : Finset E) : LayerAverage (linkAverage E G) S :=
  S.toList_toFinset ▸ LayerAverage.ofList linkAverage_comm S.toList

end QOU.Transcendental.Confinement.HeatBath
