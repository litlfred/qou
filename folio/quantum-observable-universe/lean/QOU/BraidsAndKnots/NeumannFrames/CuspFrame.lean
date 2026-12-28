import QOU.BraidsAndKnots.NeumannFrames.CuspDataUnique
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspField
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspHeight

/-!
# The frame field near all cusps

A `CuspFrame` is the height function of the cusps and a frame field `s` on the horoballs, given by the frame fields of the single cusps. On the
part of the horoballs below the curves it is smooth and equivariant with sign `+`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The lift of the curves in all cusps. -/
def CuspData.link (C : CuspData Γ) : Set (Fin 3 → ℝ) := {P | ∃ i, ∃ γ ∈ Γ, ∃ q ∈ C.axis i, P = γ • C.g i • q}

/-- **A frame field near the cusps.** -/
structure CuspFrame (C : CuspData Γ) where
  /-- The height function. -/
  H : (Fin 3 → ℝ) → ℝ
  H_cont : ContinuousOn H upperHalfSpace
  H_inv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, H (γ • p) = H p
  H_val : ∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → H (γ • C.g i • q) = q 2 / C.T i
  H_ex : ∀ p, 1 < H p → ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, C.T i < q 2 ∧ p = γ • C.g i • q
  one_le : ∀ p, 1 ≤ H p
  /-- The frame field in the coordinates of a cusp. -/
  F : Fin C.n → (Fin 3 → ℝ) → SL2C
  F_smooth : ∀ i, SmoothOn (F i) {p | 0 < p 2 ∧ p 2 < 5 * C.T i}
  F_lift : ∀ i, ∀ p ∈ upperHalfSpace \ C.axis i, ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C), IsOpen U ∧ p ∈ U ∧ SmoothOn β U ∧
      ∀ q ∈ U, SameFrame (F i q) (β q)
  F_top : ∀ i, ∀ p : Fin 3 → ℝ, 20 * C.T i ≤ p 2 → SameFrame (F i p) (C.g i * lin p)
  F_chart : ∀ i, 0 < C.Y i → ∃ w, C.IsCuspChart i (F i) w
  /-- The frame field. -/
  s : (Fin 3 → ℝ) → SL2C
  s_origin : ∀ p ∈ upperHalfSpace, 1 < H p → s p • origin = p
  s_eq : ∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → q 2 < 5 * C.T i → s (γ • C.g i • q) = γ * F i q
  s_same : ∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace \ C.axis i, C.T i < q 2 → SameFrame (s (γ • C.g i • q)) (γ * F i q)

/-- **Every manifold of finite volume has a frame field near its cusps.** -/
theorem CuspData.exists_cuspFrame (C : CuspData Γ) : Nonempty (CuspFrame C) := by
  obtain ⟨H, h1, h2, h3, h4, h5⟩ := C.exists_height
  choose F f1 f2 f3 f4 f5 f6 f7 using C.exists_cusp_field
  have hex : ∀ P, ∃ g : SL2C, (P ∈ upperHalfSpace → 1 < H P → g • origin = P) ∧ ∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → P = γ • C.g i • q →
      (q 2 < 5 * C.T i → g = γ * F i q) ∧ (q ∉ C.axis i → SameFrame g (γ * F i q)) := fun P => by
    by_cases h : ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, C.T i < q 2 ∧ P = γ • C.g i • q
    · obtain ⟨i, γ, hγ, q, hq, hT, e⟩ := h
      refine ⟨γ * F i q, fun _ _ => by rw [mul_smul, f1 i q hq, e], fun j γ' hγ' q' hq' hT' e' => ?_⟩
      obtain ⟨rfl, σ, hσ, e1, e2⟩ := C.coord_unique hγ hγ' hq hq' hT hT' (e.symm.trans e')
      have hδ := mul_mem (inv_mem hγ') hγ
      refine ⟨fun hlt => ?_, fun hq'' => ?_⟩
      · rw [e1, f3 i _ hδ σ hσ q hq (by rw [← e2]; exact hlt)]; group
      · have hqa : q ∉ C.axis i := fun ha => hq'' ⟨ha.1, by rw [e2]; exact ha.2.1, by
          obtain ⟨n, hn⟩ := ha.2.2
          rcases C.sign i _ hδ σ hσ with ⟨h0, -⟩ | ⟨-, a, k, h0, -, -⟩
          · exact (ha.1.ne' h0).elim
          · refine ⟨n + k, ?_⟩
            rw [e1, transl_smul σ hq]
            show q 1 + σ.im = _
            rw [hn, h0]; push_cast; ring⟩
        have := (f4 i _ hδ σ hσ q ⟨hq, hqa⟩).mul_left γ'
        rw [← e1, show γ' * (γ'⁻¹ * γ * F i q) = γ * F i q by group] at this
        exact this.symm
    · by_cases hP : P ∈ upperHalfSpace
      · exact ⟨lin P, fun _ _ => lin_origin hP, fun i γ hγ q hq hT e => (h ⟨i, γ, hγ, q, hq, hT, e⟩).elim⟩
      · exact ⟨1, fun h' => (hP h').elim, fun i γ hγ q hq hT e => (h ⟨i, γ, hγ, q, hq, hT, e⟩).elim⟩
  choose s hs1 hs2 using hex
  exact ⟨{
    H := H, H_cont := h1, H_inv := h2, H_val := h3, H_ex := h4, one_le := h5, F := F, F_smooth := f2, F_lift := f5, F_top := f6, F_chart := f7,
    s := s, s_origin := hs1, s_eq := fun i γ hγ q hq hT => (hs2 _ i γ hγ q hq hT rfl).1,
    s_same := fun i γ hγ q hq hT => (hs2 _ i γ hγ q hq.1 hT rfl).2 hq.2 }⟩

theorem SmoothOn.mul_left {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : SmoothOn β U) (γ : SL2C) : SmoothOn (fun q => γ * β q) U := fun a b => by
  simp only [mul_entry]
  exact (contDiffOn_const.mul (h 0 b)).add (contDiffOn_const.mul (h 1 b))

/-- A frame field in the coordinates of a cusp, carried to the space. -/
theorem SmoothOn.carry {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : SmoothOn β U) (γ k : SL2C) :
    SmoothOn (fun q => γ * β ((γ * k)⁻¹ • q)) (translateSet (γ * k) U) := by
  have h1 := (h.translate (γ * k)).mul_left (γ * (γ * k)⁻¹)
  intro a b
  refine (h1 a b).congr fun q _ => ?_
  show (γ * β ((γ * k)⁻¹ • q)) a b = (γ * (γ * k)⁻¹ * (γ * k * β ((γ * k)⁻¹ • q))) a b
  rw [← mul_assoc, inv_mul_cancel_right]

namespace CuspFrame

variable {C : CuspData Γ} (S : CuspFrame C)

theorem isOpen_lt {a : ℝ} : IsOpen {p | p ∈ upperHalfSpace ∧ S.H p < a} := S.H_cont.isOpen_inter_preimage isOpen_upperHalfSpace isOpen_Iio

theorem isOpen_gt {a : ℝ} : IsOpen {p | p ∈ upperHalfSpace ∧ a < S.H p} := S.H_cont.isOpen_inter_preimage isOpen_upperHalfSpace isOpen_Ioi

/-- The horoball in the coordinates of a cusp is open in the space. -/
theorem isOpen_carry {i : Fin C.n} (γ : SL2C) : IsOpen (translateSet (γ * C.g i) {q | C.T i < q 2}) :=
  isOpen_translateSet _ (_root_.isOpen_lt continuous_const (continuous_apply 2))

theorem mem_carry {i : Fin C.n} {γ : SL2C} {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) {U : Set (Fin 3 → ℝ)} :
    γ • C.g i • q ∈ translateSet (γ * C.g i) U ↔ q ∈ U := by
  constructor
  · rintro ⟨-, h⟩
    rwa [mem_preimage, ← mul_smul γ, inv_smul_smul] at h
  · intro h
    exact ⟨smul_mem_upper.2 (smul_mem_upper.2 hq), by rw [mem_preimage, ← mul_smul γ, inv_smul_smul]; exact h⟩

theorem exists_of_mem_carry {i : Fin C.n} {γ : SL2C} {P : Fin 3 → ℝ} {U : Set (Fin 3 → ℝ)} (h : P ∈ translateSet (γ * C.g i) U) :
    ∃ q ∈ upperHalfSpace, q ∈ U ∧ q = (γ * C.g i)⁻¹ • P ∧ P = γ • C.g i • q :=
  ⟨_, smul_mem_upper.2 h.1, h.2, rfl, by rw [← mul_smul, smul_inv_smul]⟩

/-- The curves lie at the height `5`. -/
theorem H_link {P : Fin 3 → ℝ} (h : P ∈ C.link) : S.H P = 5 := by
  obtain ⟨i, γ, hγ, q, hq, rfl⟩ := h
  have hT := C.T_pos i
  have h2 : q 2 = 5 * C.T i := hq.2.1
  rw [S.H_val i γ hγ q (by show 0 < q 2; rw [h2]; positivity) (by rw [h2]; linarith), h2, mul_div_cancel_right₀ _ hT.ne']

theorem mem_link_iff {i : Fin C.n} {γ : SL2C} (hγ : γ ∈ Γ) {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) (hT : C.T i < q 2) :
    γ • C.g i • q ∈ C.link ↔ q ∈ C.axis i := by
  refine ⟨fun h => ?_, fun h => ⟨i, γ, hγ, q, h, rfl⟩⟩
  obtain ⟨j, γ', hγ', q', hq', e⟩ := h
  have hTj := C.T_pos j
  have h2 : q' 2 = 5 * C.T j := hq'.2.1
  have hq2 : q' ∈ upperHalfSpace := by show 0 < q' 2; rw [h2]; positivity
  obtain ⟨rfl, σ, hσ, e1, e2⟩ := C.coord_unique hγ' hγ hq2 hq (by rw [h2]; linarith) hT e.symm
  refine ⟨hq'.1, by rw [e2]; exact h2, ?_⟩
  obtain ⟨n, hn⟩ := hq'.2.2
  rcases C.sign j _ (mul_mem (inv_mem hγ) hγ') σ hσ with ⟨h0, -⟩ | ⟨-, a, k, h0, -, -⟩
  · exact (hq'.1.ne' h0).elim
  · refine ⟨n + k, ?_⟩
    rw [e1, transl_smul σ hq2]
    show q' 1 + σ.im = _
    rw [hn, h0]; push_cast; ring

/-- **Below the curves the frame field is smooth.** -/
theorem s_smooth : SmoothOn S.s {p | p ∈ upperHalfSpace ∧ 1 < S.H p ∧ S.H p < 5} := by
  intro a b P ⟨hP, h1, h5⟩
  obtain ⟨i, γ, hγ, q, hq, hT, rfl⟩ := S.H_ex P h1
  rw [S.H_val i γ hγ q hq hT, div_lt_iff₀ (C.T_pos i)] at h5
  let U : Set (Fin 3 → ℝ) := {q | C.T i < q 2 ∧ q 2 < 5 * C.T i}
  have hU : IsOpen U := (_root_.isOpen_lt continuous_const (continuous_apply 2)).inter (_root_.isOpen_lt (continuous_apply 2) continuous_const)
  have h2 : SmoothOn (S.F i) U := fun a b => (S.F_smooth i a b).mono fun q hq => ⟨(C.T_pos i).trans hq.1, hq.2⟩
  have h3 := isOpen_translateSet (γ * C.g i) hU
  have h4 := (mem_carry (γ := γ) (i := i) hq (U := U)).2 ⟨hT, h5⟩
  refine ((h2.carry γ (C.g i) a b).contDiffAt (h3.mem_nhds h4) |>.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [h3.mem_nhds h4] with P' hP'
  obtain ⟨q', hq', hq'U, e, rfl⟩ := exists_of_mem_carry hP'
  rw [S.s_eq i γ hγ q' hq' hq'U.1 hq'U.2, ← e]

theorem s_smul {γ : SL2C} (hγ : γ ∈ Γ) {P : Fin 3 → ℝ} (h1 : 1 < S.H P) (h5 : S.H P < 5) : S.s (γ • P) = γ * S.s P := by
  obtain ⟨i, γ', hγ', q, hq, hT, rfl⟩ := S.H_ex P h1
  rw [S.H_val i γ' hγ' q hq hT, div_lt_iff₀ (C.T_pos i)] at h5
  rw [← mul_smul γ, S.s_eq i _ (mul_mem hγ hγ') q hq hT h5, S.s_eq i _ hγ' q hq hT h5, mul_assoc]

theorem s_smul_same {γ : SL2C} (hγ : γ ∈ Γ) {P : Fin 3 → ℝ} (h1 : 1 < S.H P) (hP : P ∉ C.link) : SameFrame (S.s (γ • P)) (γ * S.s P) := by
  obtain ⟨i, γ', hγ', q, hq, hT, rfl⟩ := S.H_ex P h1
  have hqa : q ∈ upperHalfSpace \ C.axis i := ⟨hq, fun h => hP ((mem_link_iff hγ' hq hT).2 h)⟩
  rw [← mul_smul γ]
  refine (S.s_same i _ (mul_mem hγ hγ') q hqa hT).trans ?_
  rw [mul_assoc]
  exact (S.s_same i _ hγ' q hqa hT).symm.mul_left γ

theorem s_lift {P : Fin 3 → ℝ} (h1 : 1 < S.H P) (hP : P ∉ C.link) : ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C),
    IsOpen U ∧ P ∈ U ∧ SmoothOn β U ∧ ∀ q ∈ U, SameFrame (S.s q) (β q) := by
  obtain ⟨i, γ, hγ, q, hq, hT, rfl⟩ := S.H_ex P h1
  have hqa : q ∈ upperHalfSpace \ C.axis i := ⟨hq, fun h => hP ((mem_link_iff hγ hq hT).2 h)⟩
  obtain ⟨U, β, hU, hqU, hβ, hs⟩ := S.F_lift i q hqa
  -- outside the curves the two sides agree up to sign
  have hax : IsOpen {P | P ∈ translateSet (γ * C.g i) (U ∩ {q | C.T i < q 2}) ∧ P ∉ C.link} := by
    obtain ⟨V, hV⟩ : ∃ V, V = U ∩ {q : Fin 3 → ℝ | C.T i < q 2} ∩ {q | ¬(0 < C.Y i ∧ q ∈ cuspAxis (C.T i) (C.Y i))} := ⟨_, rfl⟩
    have hcl : IsOpen {q : Fin 3 → ℝ | ¬(0 < C.Y i ∧ q ∈ cuspAxis (C.T i) (C.Y i))} := by
      rcases le_or_gt (C.Y i) 0 with hY | hY
      · have : {q : Fin 3 → ℝ | ¬(0 < C.Y i ∧ q ∈ cuspAxis (C.T i) (C.Y i))} = univ := eq_univ_of_forall fun q h => hY.not_gt h.1
        rw [this]; exact isOpen_univ
      · have h1 : IsClosed (range fun n : ℤ => (n : ℝ) * C.Y i) := by
          have : Topology.IsClosedEmbedding fun n : ℤ => (n : ℝ) * C.Y i :=
            (Homeomorph.mulRight₀ _ hY.ne').isClosedEmbedding.comp Int.isClosedEmbedding_coe_real
          exact this.isClosed_range
        have h2 : IsClosed {q : Fin 3 → ℝ | q 2 = 5 * C.T i ∧ q 1 ∈ range fun n : ℤ => (n : ℝ) * C.Y i} :=
          (isClosed_eq (continuous_apply 2) continuous_const).inter (IsClosed.preimage (f := fun q : Fin 3 → ℝ => q 1) (continuous_apply 1) h1)
        convert h2.isOpen_compl using 1
        ext q
        simp only [cuspAxis, mem_setOf_eq, mem_compl_iff, hY, true_and, mem_range, eq_comm]
    have hVo : IsOpen V := by
      rw [hV]; exact (hU.inter (_root_.isOpen_lt continuous_const (continuous_apply 2))).inter hcl
    convert isOpen_translateSet (γ * C.g i) hVo using 1
    ext P
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨q', hq', hq'U, -, rfl⟩ := exists_of_mem_carry h1
      exact (mem_carry hq').2 (by rw [hV]; exact ⟨hq'U, fun h => h2 ((mem_link_iff hγ hq' hq'U.2).2 h)⟩)
    · intro h1
      obtain ⟨q', hq', hq'U, -, rfl⟩ := exists_of_mem_carry h1
      rw [hV] at hq'U
      exact ⟨(mem_carry hq').2 hq'U.1, fun h => hq'U.2 ((mem_link_iff hγ hq' hq'U.1.2).1 h)⟩
  refine ⟨_, fun P => γ * β ((γ * C.g i)⁻¹ • P), hax, ⟨(mem_carry hq).2 ⟨hqU, hT⟩, hP⟩, fun a b => (hβ.carry γ (C.g i) a b).mono ?_, ?_⟩
  · rintro P ⟨h1, -⟩
    exact ⟨h1.1, h1.2.1⟩
  · rintro P ⟨h1, h2⟩
    obtain ⟨q', hq', hq'U, e, rfl⟩ := exists_of_mem_carry h1
    show SameFrame _ (γ * β ((γ * C.g i)⁻¹ • γ • C.g i • q'))
    rw [← e]
    exact (S.s_same i γ hγ q' ⟨hq', fun h => h2 ((mem_link_iff hγ hq' hq'U.2).2 h)⟩ hq'U.2).trans ((hs q' hq'U.1).mul_left γ)

end CuspFrame

end QOU.HyperbolicVolume.Neumann
