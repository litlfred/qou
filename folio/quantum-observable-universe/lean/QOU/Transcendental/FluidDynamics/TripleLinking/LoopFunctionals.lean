import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom

/-!
# The linking numbers of a loop as additive functions

The linking numbers of a loop with `X` and `Y` do not change under homotopies of closed loops (`LoopDegs.free`), they are additive
(`LoopDegs.concat`), and so they extend to additive functions of all paths in the complement (`exists_degree_hom`).

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Homotopic maps have the same degrees. -/
lemma HasDegs.eq_of_iHtp {G G' : E3 → ℍ[ℝ]} {p p' : Fin 3 → ℤ} (h : HasDegs G p) (h' : HasDegs G' p') (H : IHtp G G') : p = p' := by
  obtain ⟨D, hD⟩ := exists_isDegree
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
  have key : ∀ a : Fin 3 → ℤ, 2 * ∑ i, a i * p i = 2 * ∑ i, a i * p' i := fun a => by
    rw [← h.degree hD a, ← h'.degree hD a]
    refine hD.htp ⟨fun q => circ (cos (linAng a q.2)) (sin (linAng a q.2)) (H q), continuous_expMap a continuous_snd cH, fun t => ?_, fun q => ?_, fun x => ?_,
      fun x => ?_⟩
    · exact (uMap_expMap a (cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => (t, x))) (pH t) fun x => uH _).per
    · exact norm_circ (uH q).im (uH q).unit (cos_sq_add_sin_sq _)
    · show circ _ _ (H (0, x)) = _; rw [H0]; rfl
    · show circ _ _ (H (1, x)) = _; rw [H1]; rfl
  ext i
  have := key (Pi.single i 1)
  simpa [Pi.single_apply] using this

lemma LoopDegs.unique {X Y : ℝ → S3} {r : ℤ} {c : ℝ → S3} {p q p' q' : ℤ} (h : LoopDegs X Y r c p q) (h' : LoopDegs X Y r c p' q') : p = p' ∧ q = q' := by
  have := HasDegs.eq_of_iHtp h h' (IHtp.refl h.umap.1 h.umap.2.1 h.umap.2.2)
  exact ⟨congrFun this 0, congrFun this 1⟩

/-- A periodic loop from a loop on `[0, 1]`. -/
noncomputable def perL (c : ℝ → S3) (s : ℝ) : S3 := c (Int.fract s)

lemma perL_eq {c : ℝ → S3} (h : c 1 = c 0) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : perL c t = c t := by
  rcases eq_or_lt_of_le ht.2 with rfl | h1
  · rw [perL, Int.fract_one, h]
  · rw [perL, Int.fract_eq_self.2 ⟨ht.1, h1⟩]

lemma perCurve_perL {c : ℝ → S3} (h : Continuous c) (h1 : c 1 = c 0) : PerCurve (perL c) :=
  ⟨ContinuousOn.comp_fract'' h.continuousOn h1.symm, fun s => by simp only [perL, Int.fract_add_one]⟩

/-- **The linking numbers do not change under homotopies of closed loops.** -/
theorem LoopDegs.free {X Y : ℝ → S3} (h : CurvePair X Y) {r p q p' q' : ℤ} {C : ℝ × ℝ → S3} (cC : Continuous C) (oC : ∀ q, C q ∈ Off X Y)
    (C1 : ∀ τ, C (τ, 1) = C (τ, 0)) (hp : LoopDegs X Y r (perL fun s => C (0, s)) p q) (hp' : LoopDegs X Y r (perL fun s => C (1, s)) p' q') :
    p = p' ∧ q = q' := by
  have c : Continuous fun q : ℝ × ℝ => C (q.1, Int.fract q.2) := by
    have c1 : Continuous (Function.uncurry fun (q : ℝ × ℝ) (t : ℝ) => C (q.1, t)) := cC.comp (f := fun z : (ℝ × ℝ) × ℝ => (z.1.1, z.2)) (by fun_prop)
    exact ContinuousOn.comp_fract (β := ℝ × ℝ) (s := fun q => q.2) (f := fun q t => C (q.1, t)) c1.continuousOn continuous_snd fun q => (C1 _).symm
  have := HasDegs.eq_of_iHtp hp hp' (iHtp_charQ h (C := fun q => C (q.1, Int.fract q.2)) c (fun τ s => by simp only [Int.fract_add_one]) fun _ => oC _)
  exact ⟨congrFun this 0, congrFun this 1⟩

/-- **The linking numbers are additive.** -/
theorem LoopDegs.concat {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {r : ℤ} (hr : IsLink X Y r) {c c' e : ℝ → S3} {p q p' q' : ℤ} (hc : BaseLoop X Y b c)
    (hc' : BaseLoop X Y b c') (he : BaseLoop X Y b e) (hp : LoopDegs X Y r c p q) (hp' : LoopDegs X Y r c' p' q') (hcon : IsConcat c c' e) :
    LoopDegs X Y r e (p + p') (q + q') := by
  obtain ⟨D, hD⟩ := exists_isDegree
  obtain ⟨a, W, hW⟩ := hc.exists_lift h
  obtain ⟨a', W', hW'⟩ := hc'.exists_lift h
  obtain rfl := hp.ends hD h hc hW
  obtain rfl := hp'.ends hD h hc' hW'
  obtain ⟨V, hV, -⟩ := hW.trans hD h hc.mem hW' hcon.1 hcon.2
  obtain ⟨p'', q'', hd, -⟩ := exists_hasDegs_charQ h hr he.per he.off
  have e3 := LoopDegs.ends hD h he hd hV
  have e4 := congrFun e3 0
  have e5 := congrFun e3 1
  simp at e4 e5
  have e6 : q + q' = q'' := by linarith
  rw [e5, e6]; exact hd

section Paths

variable {X Y : ℝ → S3}

/-- The periodic loop of a path. -/
noncomputable def pLoop {a : Off X Y} (γ : Path a a) : ℝ → S3 := perL fun s => (γ.extend s : S3)

lemma baseLoop_pLoop {a : Off X Y} (γ : Path a a) : BaseLoop X Y a (pLoop γ) :=
  ⟨perCurve_perL (continuous_subtype_val.comp γ.continuous_extend) (by simp), fun _ => (γ.extend _).2, by simp [pLoop, perL]⟩

lemma pLoop_eq {a : Off X Y} (γ : Path a a) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : pLoop γ t = γ.extend t := perL_eq (by simp) ht

lemma isConcat_pLoop {a : Off X Y} (γ γ' : Path a a) : IsConcat (pLoop γ) (pLoop γ') (pLoop (γ.trans γ')) := by
  constructor
  · intro t ht h
    rw [pLoop_eq _ ht, pLoop_eq _ ⟨by linarith [ht.1], by linarith⟩, Path.extend_trans_of_le_half _ _ h]
  · intro t ht h
    rw [pLoop_eq _ ht, pLoop_eq _ ⟨by linarith, by linarith [ht.2]⟩, Path.extend_trans_of_half_le _ _ h]

lemma loopHtp_pLoop {a : Off X Y} {γ γ' : Path a a} (h : γ.Homotopic γ') : LoopHtp X Y a (pLoop γ) (pLoop γ') := by
  obtain ⟨H⟩ := h
  refine ⟨fun q => H (projIcc 0 1 zero_le_one q.1, projIcc 0 1 zero_le_one q.2), ?_, fun _ => (H _).2, fun τ => ?_, fun τ => ?_, fun t ht => ?_, fun t ht => ?_⟩
  · exact continuous_subtype_val.comp (H.continuous.comp ((continuous_projIcc.comp continuous_fst).prodMk (continuous_projIcc.comp continuous_snd)))
  · simp
  · simp
  · rw [pLoop_eq _ ht]; simp [Path.extend, IccExtend]
  · rw [pLoop_eq _ ht]; simp [Path.extend, IccExtend]

/-- The linking numbers of a loop, as values of two additive functions of paths. -/
structure IsLk (X Y : ℝ → S3) (r : ℤ) (P Q : PathHom (Off X Y) ℤ) : Prop where
  degs : ∀ {a : Off X Y} (γ : Path a a), LoopDegs X Y r (pLoop γ) (P.val γ) (Q.val γ)

/-- **The linking numbers are additive functions of paths.** -/
theorem exists_isLk [PathConnectedSpace (Off X Y)] (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) : ∃ P Q, IsLk X Y r P Q := by
  have dg : ∀ {a : Off X Y} (γ : Path a a), ∃ d : ℤ × ℤ, LoopDegs X Y r (pLoop γ) d.1 d.2 := fun γ => by
    obtain ⟨p, q, hp, -⟩ := exists_hasDegs_charQ h hr (baseLoop_pLoop γ).per (baseLoop_pLoop γ).off; exact ⟨(p, q), hp⟩
  choose d hd using @dg
  obtain ⟨b⟩ : Nonempty (Off X Y) := inferInstance
  have hm : ∀ c c' : Path b b, d (c.trans c') = d c + d c' := fun c c' => by
    obtain ⟨e1, e2⟩ := (hd (c.trans c')).unique (LoopDegs.concat h hr (baseLoop_pLoop c) (baseLoop_pLoop c') (baseLoop_pLoop _) (hd c) (hd c') (isConcat_pLoop c c'))
    exact Prod.ext e1 e2
  have fr : ∀ {a a' : Off X Y} {γ : Path a a} {γ' : Path a' a'} (C : ℝ × ℝ → S3), Continuous C → (∀ q, C q ∈ Off X Y) → (∀ τ, C (τ, 1) = C (τ, 0)) →
      (∀ t ∈ Icc (0 : ℝ) 1, C (0, t) = pLoop γ t) → (∀ t ∈ Icc (0 : ℝ) 1, C (1, t) = pLoop γ' t) → d γ = d γ' := fun {a a' γ γ'} C cC oC C1 h0 h1 => by
    have e : ∀ {c : ℝ → S3} {a : Off X Y} {γ : Path a a}, (∀ t ∈ Icc (0 : ℝ) 1, c t = pLoop γ t) → perL c = pLoop γ := fun {c a γ} h => funext fun s => by
      rw [perL, h _ ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, pLoop, perL, perL, Int.fract_fract]
    obtain ⟨e1, e2⟩ := LoopDegs.free h (r := r) cC oC C1 (by rw [e h0]; exact hd γ) (by rw [e h1]; exact hd γ')
    exact Prod.ext e1 e2
  have hh : ∀ {c c' : Path b b}, c.Homotopic c' → d c = d c' := fun {c c'} H => by
    obtain ⟨C, cC, oC, C0, C1, h0, h1⟩ := loopHtp_pLoop H
    exact fr C cC oC (fun τ => by rw [C0, C1]) h0 h1
  obtain ⟨F, hF⟩ := exists_pathHom hm hh
  have key : ∀ {a : Off X Y} (γ : Path a a), F.val γ = d γ := fun {a} γ => by
    let β : Path b a := PathConnectedSpace.somePath b a
    let Γ : Path b b := (β.trans γ).trans β.symm
    have e1 : F.val Γ = F.val γ := by rw [F.trans, F.trans, F.symm]; abel
    rw [← e1, hF]
    have c : Continuous fun s => (Γ.extend s : S3) := continuous_subtype_val.comp Γ.continuous_extend
    have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
    have cm : ∀ t ∈ Icc (0 : ℝ) 1, cla t = t := fun t ht => by simp [cla, ht.1, ht.2]
    refine fr (fun q => Γ.extend (cla q.1 / 4 + q.2 * (1 - 3 / 4 * cla q.1))) (c.comp ?_) (fun _ => (Γ.extend _).2) (fun τ => ?_) (fun t ht => ?_) fun t ht => ?_
    · have := cc.comp (continuous_fst : Continuous fun q : ℝ × ℝ => q.1)
      simp only [Function.comp_def] at this
      fun_prop
    · obtain ⟨h1, h2⟩ := cla_mem τ
      set u := cla τ
      have a1 : Γ.extend (u / 4 + 0 * (1 - 3 / 4 * u)) = β.extend u := by
        rw [zero_mul, add_zero, Path.extend_trans_of_le_half _ _ (by linarith), Path.extend_trans_of_le_half _ _ (by linarith)]; congr 1; ring
      have a2 : Γ.extend (u / 4 + 1 * (1 - 3 / 4 * u)) = β.extend u := by
        rw [Path.extend_trans_of_half_le _ _ (by linarith), Path.extend_symm_apply]; congr 1; ring
      exact congrArg Subtype.val (a2.trans a1.symm)
    · rw [pLoop_eq _ ht]
      have : cla (0 : ℝ) = 0 := by simp [cla]
      simp [this]
    · rw [pLoop_eq _ ht]
      have : cla (1 : ℝ) = 1 := by simp [cla]
      show (Γ.extend (cla 1 / 4 + t * (1 - 3 / 4 * cla 1)) : S3) = _
      rw [this, Path.extend_trans_of_le_half _ _ (by linarith [ht.2]), Path.extend_trans_of_half_le _ _ (by linarith [ht.1])]
      congr 2; ring
  refine ⟨⟨fun γ => (F.val γ).1, fun γ γ' => congrArg Prod.fst (F.trans γ γ'), fun h => congrArg Prod.fst (F.htp h)⟩, ⟨fun γ => (F.val γ).2, fun γ γ' => congrArg Prod.snd (F.trans γ γ'),
    fun h => congrArg Prod.snd (F.htp h)⟩, ⟨fun γ => ?_⟩⟩
  show LoopDegs X Y r (pLoop γ) (F.val γ).1 (F.val γ).2
  rw [key]; exact hd γ

end Paths

end QOU.TripleLinking
