/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Tied
import BraidKnotOctonion.Topology.PL.Skein.Unbend
import BraidKnotOctonion.Topology.PL.Markov.IndepClass

set_option autoImplicit false

/-!
# The other strands are spread over the half-plane of the crossing

`Tied.of_data`: data on half-planes with a crossing on half-plane `0` that the other strands stay away
from come from a skein triple.

`Tied.exists_spread`: the other strands can be moved a little on half-plane `0`, such that their distances
from the axis are different from each other and from that of the crossing.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c e m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

/-- **Data with a crossing on half-plane `0` come from a skein triple.** -/
theorem Tied.of_data (A : AngData M σ d D) (B : AngData M σ d (lift D s m))
    (C : AngData M (Equiv.swap s t * σ) d D) (st : s ≠ t) (hX : Crossing a b c e m μ κ ν)
    (ha : a = angVert d D (σ.symm s) (M - 1)) (hb : b = angVert d D s 1)
    (hc : c = angVert d D (σ.symm t) (M - 1)) (he : e = angVert d D t 1)
    (h₁ : pt a b μ = angVert d D s 0) (h₂ : pt c e κ = angVert d D t 0) (hS : Stand a b c e m μ)
    (clean : ∀ f ∈ farEdges M σ d D s t, ∀ z ∈ convexHull ℝ {a, b, c, e, m}, z ∈ segment ℝ f.1 f.2 →
      z = a ∨ z = b ∨ z = c ∨ z = e) :
    ∃ P N O, Tied M σ d D s t m (farEdges M σ d D s t) a b c e μ κ ν P N O := by
  have hM := A.three
  have eA : A.link.dedges = insert (a, pt a b μ) (insert (pt a b μ, b)
      (insert (c, pt c e κ) (insert (pt c e κ, e) (farEdges M σ d D s t)))) := by
    rw [A.link_dedges, edges_split (D := D) (D' := D) (σ := σ) (σ' := σ) (s := s) (t := t) hM
      (fun p k _ _ => ⟨rfl, rfl⟩), Equiv.apply_symm_apply, Equiv.apply_symm_apply, h₁, h₂, ha, hb, hc, he]
  have eB : B.link.dedges = insert (a, m) (insert (m, b)
      (insert (c, pt c e κ) (insert (pt c e κ, e) (farEdges M σ d D s t)))) := by
    rw [B.link_dedges, edges_split (D := D) (D' := lift D s m) (σ := σ) (σ' := σ) (s := s) (t := t) hM,
      Equiv.apply_symm_apply, Equiv.apply_symm_apply, h₂,
      vert_lift_of (p' := σ.symm s) (k := M - 1) (by omega), vert_lift_of (p' := s) (k := 1) (by omega),
      vert_lift_of (p' := σ.symm t) (k := M - 1) (by omega), vert_lift_of (p' := t) (k := 1) (by omega),
      vert_lift_of (p' := t) (k := 0) (fun e => st e.1.symm),
      lift_vert' (A.pos s 0 (by omega)) (by rw [← h₁]; exact hS.hor0) (by rw [← h₁]; exact hS.hor1),
      ← ha, ← hb, ← hc, ← he]
    exact lift_far hM
  have eC : C.link.dedges = insert (a, pt c e κ) (insert (pt c e κ, e)
      (insert (c, pt a b μ) (insert (pt a b μ, b) (farEdges M σ d D s t)))) := by
    rw [C.link_dedges, edges_split (D := D) (D' := D) (σ := σ) (σ' := Equiv.swap s t * σ) (s := s) (t := t)
      hM (smooth_far hM), Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.apply_symm_apply,
      Equiv.apply_symm_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, h₁, h₂, ← ha, ← hb, ← hc, ← he]
    ext f; simp only [mem_insert_iff]; tauto
  obtain ⟨P, N, O, T⟩ := hX.exists_triple clean eA eB eC
  refine ⟨P, N, O, A, ⟨T, hS, isBraided_iff.2 ?_, h₁, h₂⟩, by rw [eA, h₁, h₂]⟩
  rw [T.pass]
  rintro f (rfl | rfl | hf)
  · exact hS.ab
  · exact hS.cd
  · refine isBraided_iff.1 A.braided f ?_
    rw [eA]
    exact mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ hf)))

namespace Tied

variable (h : Tied M σ d D s t m S a b c e μ κ ν P N O)
include h

lemma sub : SubdividedBy P h.ang.link := by
  obtain ⟨-, μ0, μ1, κ0, κ1, -, -, -⟩ := h.held.tri.cross
  have e₁ := h.held.h₁
  have e₂ := h.held.h₂
  constructor
  · rw [h.held.tri.pass, h.edges]
    rintro f (rfl | rfl | hf)
    · exact ⟨_, mem_insert _ _⟩
    · exact ⟨_, mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert _ _))⟩
    · exact ⟨f.2, mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ hf)))⟩
  · rw [h.held.tri.pass, h.edges]
    rintro f (rfl | rfl | rfl | rfl | hf)
    · exact ⟨a, b, mem_insert _ _, 0, μ, le_rfl, μ0, μ1.le, pt_zero.symm, e₁.symm⟩
    · exact ⟨a, b, mem_insert _ _, μ, 1, μ0.le, μ1, le_rfl, e₁.symm, pt_one.symm⟩
    · exact ⟨c, e, mem_insert_of_mem _ (mem_insert _ _), 0, κ, le_rfl, κ0, κ1.le, pt_zero.symm, e₂.symm⟩
    · exact ⟨c, e, mem_insert_of_mem _ (mem_insert _ _), κ, 1, κ0.le, κ1, le_rfl, e₂.symm, pt_one.symm⟩
    · exact ⟨f.1, f.2, mem_insert_of_mem _ (mem_insert_of_mem _ hf), 0, 1, le_rfl, one_pos, le_rfl,
        pt_zero.symm, pt_one.symm⟩

end Tied

lemma GoodEquiv.deltaEquiv {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} : GoodEquiv L L' → DeltaEquiv L L' := by
  rintro ⟨h, h', e⟩
  exact ClosedBraidEquiv.deltaEquiv (e.mono fun _ _ h => Or.inl h)

/-! ## Moving the other strands -/

variable (D s t) in
/-- The other strands are moved on half-plane `0`, each with its own speed. -/
noncomputable def spread (θ : ℝ) (p : Fin (n + 1)) (k : ℕ) : ℝ × ℝ :=
  if k = 0 ∧ p ≠ s ∧ p ≠ t then ((D p 0).1 + θ * (p.val + 1), (D p 0).2) else D p k

lemma spread_of {θ : ℝ} {p : Fin (n + 1)} {k : ℕ} (h : ¬ (k = 0 ∧ p ≠ s ∧ p ≠ t)) :
    spread D s t θ p k = D p k := if_neg h

lemma spread_zero : spread D s t 0 = D := by
  funext p k; unfold spread; split_ifs with h
  · rw [zero_mul, add_zero, h.1]
  · rfl

/-- Near `0` the spread data are data of a closed braid that is isotopic to the old one. -/
lemma AngData.eventually_spread {τ : Equiv.Perm (Fin (n + 1))} (A : AngData M τ d D)
    {F : ℝ → Fin (n + 1) → ℕ → ℝ × ℝ} (h0 : F 0 = D)
    (hF : ∀ p k, ContinuousAt (fun θ => F θ p k) 0) :
    ∀ᶠ θ in 𝓝 (0 : ℝ), ∃ A' : AngData M τ d (F θ), DeltaEquiv A.link A'.link := by
  have hc : ContinuousAt (fun θ => AngData.coords M (F θ)) 0 := by
    refine continuousAt_pi.2 fun v => ?_
    unfold AngData.coords
    split_ifs
    · exact (hF _ _).fst
    · exact (hF _ _).snd
  have e0 : AngData.coords M (F 0) = AngData.coords M D := by rw [h0]
  have ev := A.eventually_angData.and A.eventually_good
  rw [← e0] at ev
  replace ev := hc.eventually ev
  filter_upwards [ev] with θ hθ
  have A' : AngData M τ d (F θ) := angData_congr hθ.1 (fun _ _ => rfl) fun p k hk =>
    (AngData.dataOf_coords (F θ) p hk).symm
  refine ⟨A', .trans _ _ _ (hθ.2.2 hθ.1).deltaEquiv (deltaEquiv_of_dedges_eq ?_)⟩
  rw [AngData.link_dedges, AngData.link_dedges]
  have hv : ∀ p k, k < M → angVert d (dataOf (AngData.coords M (F θ))) p k = angVert d (F θ) p k := by
    intro p k hk; unfold angVert; rw [AngData.dataOf_coords _ p hk]
  have hM := A.three
  ext f
  constructor <;> rintro ⟨p, k, hk, rfl⟩ <;> refine ⟨p, k, hk, ?_⟩ <;> rw [hv p k hk] <;> congr 1 <;>
    unfold passNext <;> split_ifs with h1
  · exact hv _ _ h1
  · exact hv _ _ (by omega)
  · exact (hv _ _ h1).symm
  · exact (hv _ _ (by omega)).symm

/-- A vertex on a piece is an end of the piece. -/
lemma AngData.vert_on (A : AngData M σ d D) {p q : Fin (n + 1)} {k j : ℕ} (hk : k < M) (hj : j < M)
    (h : angVert d D q j ∈ segment ℝ (angVert d D p k) (passNext M σ (angVert d D) p k)) :
    (q = p ∧ j = k) ∨ angVert d D q j = passNext M σ (angVert d D) p k := by
  obtain ⟨β, b0, b1, e⟩ := aff_seg h
  rcases b1.eq_or_lt with rfl | b1
  · exact Or.inr (by rw [e, pt_one])
  · obtain ⟨h1, h2, -⟩ := A.inj q p j k 0 β hj hk ⟨le_rfl, one_pos⟩ ⟨b0, b1⟩ (by
      rw [show passPiece M σ (angVert d D) q j 0 = angVert d D q j by simp [passPiece], e]
      unfold passPiece pt; module)
    exact Or.inl ⟨h1, h2⟩

namespace Tied

variable (h : Tied M σ d D s t m S a b c e μ κ ν P N O)
include h

/-- The strands that pass half-plane `0` away from the crossing do not meet it. -/
lemma disjoint_near {p : Fin (n + 1)} {k : ℕ} (hk : k = 0 ∨ k = M - 1) (hn : ¬ NearPass M σ s t p k) :
    Disjoint (convexHull ℝ {angVert d D p k, passNext M σ (angVert d D) p k,
      passNext M σ (angVert d D) p k}) (convexHull ℝ {a, b, c, e, m}) := by
  have hM := h.ang.three
  have hkM : k < M := by omega
  refine Set.disjoint_left.2 fun z hz hK => ?_
  rw [show ({angVert d D p k, passNext M σ (angVert d D) p k, passNext M σ (angVert d D) p k} :
      Set (Fin 3 → ℝ)) = {angVert d D p k, passNext M σ (angVert d D) p k} by simp, convexHull_pair] at hz
  have hf : (angVert d D p k, passNext M σ (angVert d D) p k) ∈ S := by
    rw [h.rest_eq]; exact ⟨p, k, hkM, hn, rfl⟩
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  have key : ∀ {q j}, j < M → z = angVert d D q j → (j = 1 ∨ j = M - 1) → (j = 1 → q = s ∨ q = t) →
      (j = M - 1 → σ q = s ∨ σ q = t) → False := by
    intro q j hj ez hj' h1 h2
    rw [ez] at hz
    rcases h.ang.vert_on hkM hj hz with ⟨rfl, rfl⟩ | h3
    · rcases hk with rfl | rfl
      · omega
      · exact hn (Or.inr ⟨rfl, h2 rfl⟩)
    · rcases hk with rfl | rfl
      · rw [passNext_zero hM] at h3
        obtain rfl := vert_page h.ang.pos h.ang.sec hj (by omega) (congrArg hor h3)
        obtain rfl := h.ang.vert_inj₀ hj h3
        exact hn (Or.inl ⟨rfl, h1 rfl⟩)
      · rw [passNext_last hM] at h3
        obtain rfl := vert_page h.ang.pos h.ang.sec hj (by omega) (congrArg hor h3)
        omega
  rcases h.held.tri.clean _ hf z hK hz with ez | ez | ez | ez
  · exact key (by omega) (ez.trans ha) (Or.inr rfl) (fun e => by omega)
      fun _ => Or.inl (Equiv.apply_symm_apply _ _)
  · exact key (by omega) (ez.trans hb) (Or.inl rfl) (fun _ => Or.inl rfl) (fun e => by omega)
  · exact key (by omega) (ez.trans hc) (Or.inr rfl) (fun e => by omega)
      fun _ => Or.inr (Equiv.apply_symm_apply _ _)
  · exact key (by omega) (ez.trans he) (Or.inl rfl) (fun _ => Or.inr rfl) (fun e => by omega)

/-- **The other strands can be moved apart on the half-plane of the crossing.** -/
theorem exists_spread : ∃ (D' : Fin (n + 1) → ℕ → ℝ × ℝ) (S' : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)))
    (P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)), Tied M σ d D' s t m S' a b c e μ κ ν P' N' O' ∧
      (∀ p q, (D' p 0).1 = (D' q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t)) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have hM := h.ang.three
  have hY := h.ang.pos
  obtain ⟨B, eB⟩ := h.other
  obtain ⟨C, eC⟩ := h.smooth
  have cD : ∀ p k, ContinuousAt (fun θ => spread D s t θ p k) 0 := by
    intro p k; unfold spread; split_ifs <;> fun_prop
  have cL : ∀ p k, ContinuousAt (fun θ => lift (spread D s t θ) s m p k) 0 := by
    intro p k; unfold lift; split_ifs
    · exact (cD s 0).fst.prodMk ((cD s 0).fst.mul continuousAt_const)
    · exact cD p k
  have cV : ∀ p k, k < M → ContinuousAt (fun θ => angVert d (spread D s t θ) p k) 0 := by
    intro p k hk
    have h0 : (spread D s t 0 p k).1 ≠ 0 := by rw [spread_zero]; exact (hY p k hk).ne'
    have c1 := (cD p k).fst
    have c2 := (cD p k).snd
    refine continuousAt_pi.2 fun i => ?_
    fin_cases i
    · exact (c1.inv₀ h0).mul continuousAt_const
    · exact (c1.inv₀ h0).mul continuousAt_const
    · exact (c1.inv₀ h0).mul c2
  have cN : ∀ p k, k < M → ContinuousAt (fun θ => passNext M σ (angVert d (spread D s t θ)) p k) 0 := by
    intro p k hk; unfold passNext; split_ifs with h1
    · exact cV _ _ h1
    · exact cV _ _ (by omega)
  -- the crossing stays clear
  have hK : IsClosed (convexHull ℝ ({a, b, c, e, m} : Set (Fin 3 → ℝ))) :=
    ((Set.toFinite _).isCompact_convexHull (𝕜 := ℝ)).isClosed
  have ev1 : ∀ᶠ θ in 𝓝 (0 : ℝ), ∀ (p : Fin (n + 1)) (i : Bool),
      ¬ NearPass M σ s t p (if i then 0 else M - 1) →
      Disjoint (convexHull ℝ {angVert d (spread D s t θ) p (if i then 0 else M - 1),
        passNext M σ (angVert d (spread D s t θ)) p (if i then 0 else M - 1),
        passNext M σ (angVert d (spread D s t θ)) p (if i then 0 else M - 1)})
        (convexHull ℝ {a, b, c, e, m}) := by
    refine Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun i => ?_
    generalize hk : (if i then 0 else M - 1) = k
    have hk' : k = 0 ∨ k = M - 1 := by split_ifs at hk <;> omega
    by_cases hn : NearPass M σ s t p k
    · exact Filter.Eventually.of_forall fun _ h => (h hn).elim
    have := ((cV p k (by omega)).prodMk ((cN p k (by omega)).prodMk (cN p k (by omega)))).eventually
      (eventually_disjoint_tri hK (by rw [spread_zero]; exact h.disjoint_near hk' hn))
    filter_upwards [this] with θ hθ _ using hθ
  -- the distances are different
  have ev2 : ∀ᶠ θ in 𝓝[≠] (0 : ℝ), ∀ p q : Fin (n + 1),
      (spread D s t θ p 0).1 = (spread D s t θ q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t) := by
    refine Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => ?_
    by_cases hpq : p = q
    · exact Filter.Eventually.of_forall fun _ _ => Or.inl hpq
    by_cases hst : (p = s ∨ p = t) ∧ (q = s ∨ q = t)
    · exact Filter.Eventually.of_forall fun _ _ => Or.inr hst
    let r : Fin (n + 1) → ℝ := fun p => if p ≠ s ∧ p ≠ t then p.val + 1 else 0
    have hr : ∀ θ p, (spread D s t θ p 0).1 = (D p 0).1 + θ * r p := by
      intro θ p; unfold spread; simp only [r, true_and]; split_ifs <;> simp
    have hne : r p - r q ≠ 0 := by
      have hv : (p.val : ℝ) ≠ q.val := fun e => hpq (Fin.ext (Nat.cast_injective e))
      have p0 : (0 : ℝ) ≤ p.val := Nat.cast_nonneg _
      have q0 : (0 : ℝ) ≤ q.val := Nat.cast_nonneg _
      simp only [r]
      split_ifs with h1 h2 h2
      · intro e; exact hv (by linarith)
      · intro e; linarith
      · intro e; linarith
      · exact absurd ⟨by tauto, by tauto⟩ hst
    by_cases h0 : (D p 0).1 = (D q 0).1
    · filter_upwards [self_mem_nhdsWithin] with θ (hθ : θ ≠ 0) e
      rw [hr, hr, h0] at e
      exact absurd (by linarith : θ * (r p - r q) = 0) (mul_ne_zero hθ hne)
    · have c0 : ContinuousAt (fun θ : ℝ => (D p 0).1 + θ * r p - ((D q 0).1 + θ * r q)) 0 := by
        fun_prop
      have : ∀ᶠ θ in 𝓝 (0 : ℝ), (D p 0).1 + θ * r p ≠ (D q 0).1 + θ * r q :=
        (c0.eventually_ne (by simpa [sub_eq_zero] using h0)).mono fun θ hθ e => hθ (sub_eq_zero.2 e)
      filter_upwards [nhdsWithin_le_nhds this] with θ hθ e
      rw [hr, hr] at e; exact absurd e hθ
  have ev3 := h.ang.eventually_spread (F := spread D s t) spread_zero cD
  have ev4 := B.eventually_spread (F := fun θ => lift (spread D s t θ) s m)
    (congrArg (fun E => lift E s m) spread_zero) cL
  have ev5 := C.eventually_spread (F := spread D s t) spread_zero cD
  obtain ⟨θ, ⟨⟨⟨⟨A', eA'⟩, B', eB'⟩, C', eC'⟩, h1⟩, h2⟩ :=
    ((((ev3.and ev4).and ev5).and ev1).filter_mono nhdsWithin_le_nhds |>.and ev2).exists
  -- the crossing is the old one
  have st := h.ne
  have v1 : ∀ p k, ¬ (k = 0 ∧ p ≠ s ∧ p ≠ t) → angVert d (spread D s t θ) p k = angVert d D p k := by
    intro p k hk; unfold angVert; rw [spread_of hk]
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  obtain ⟨P', N', O', T⟩ := Tied.of_data A' B' C' st h.held.tri.cross
    (by rw [v1 _ _ (by omega)]; exact ha) (by rw [v1 _ _ (by omega)]; exact hb)
    (by rw [v1 _ _ (by omega)]; exact hc) (by rw [v1 _ _ (by omega)]; exact he)
    (by rw [v1 _ _ (by tauto)]; exact h.held.h₁) (by rw [v1 _ _ (by tauto)]; exact h.held.h₂)
    h.held.stand (by
      rintro f ⟨p, k, hk, hn, rfl⟩ z hz hz'
      by_cases hk0 : k = 0 ∨ k = M - 1
      · have h3 := h1 p (decide (k = 0))
        have h4 : (if decide (k = 0) then 0 else M - 1) = k := by
          rcases hk0 with rfl | rfl
          · simp
          · rw [if_neg]; simp; omega
        rw [h4] at h3
        refine (Set.disjoint_left.1 (h3 hn) ?_ hz).elim
        rw [← convexHull_pair] at hz'
        exact convexHull_mono (by intro x; simp only [mem_insert_iff, mem_singleton_iff]; tauto) hz'
      · refine h.held.tri.clean _ (h.rest_eq ▸ ⟨p, k, hk, hn, rfl⟩ :
          (angVert d D p k, passNext M σ (angVert d D) p k) ∈ S) z hz ?_
        have e2 : passNext M σ (angVert d (spread D s t θ)) p k = passNext M σ (angVert d D) p k := by
          unfold passNext; rw [if_pos (by omega), if_pos (by omega), v1 _ _ (by omega)]
        dsimp only at hz'
        rwa [v1 p k (by omega), e2] at hz')
  obtain ⟨B₁, eB₁⟩ := T.other
  obtain ⟨C₁, eC₁⟩ := T.smooth
  have tr : ∀ {A B C : PolygonalLink ℝ (Fin 3 → ℝ)}, DeltaEquiv A B → DeltaEquiv B C → DeltaEquiv A C :=
    fun h h' => .trans _ _ _ h h'
  have eP := (h.sub.good h.held.braided).deltaEquiv
  have eP' := (T.sub.good T.held.braided).deltaEquiv
  exact ⟨_, _, P', N', O', T, h2, tr eP (tr eA' (.symm _ _ eP')), tr eB (tr eB' (.symm _ _ eB₁)),
    tr eC (tr eC' (.symm _ _ eC₁))⟩

end Tied

end QOU.MathlibExt.PL
