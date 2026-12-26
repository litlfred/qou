/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Carry
import BraidKnotOctonion.Topology.PL.Markov.Pages
import BraidKnotOctonion.Topology.PL.Markov.Rotate

set_option autoImplicit false

/-!
# The three links of a skein triple on half-planes

Cut the first link of a skein triple by half-planes through the axis, such that all vertices lie on them
and the two crossing points lie on half-plane `0`, on the strands `s` and `t` (`Tied`). Every closed skein
triple in position has such data (`Held.exists_tied`).

The other two links then have almost the same data:

* for the second link the point `x₁` of the strand `s` on half-plane `0` is replaced by `m`
  (`Tied.other`);
* for the third link the data are the same, but the strands that arrive at `x₁` and `x₂` go on from the
  other of the two points: the permutation `σ` becomes `(s t) σ` (`Tied.smooth`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c e m : Fin 3 → ℝ} {μ κ ν τ : ℝ}
  {P N O K : PolygonalLink ℝ (Fin 3 → ℝ)} {n M : ℕ} {σ σ' : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D D' : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

/-! ## Data from a link -/

/-- A point on one half-plane is on no other one. -/
lemma page_unique (hsec : SectorsDisjoint M d) {Y Y' : ℝ} {k k' : ℕ} (hk : k < M) (hk' : k' < M)
    (hY : 0 < Y) (hY' : 0 < Y') (h : Y⁻¹ • d k = Y'⁻¹ • d k') : k = k' :=
  hsec k k' hk hk' Y⁻¹ 0 Y'⁻¹ 0 (inv_pos.2 hY) le_rfl (inv_pos.2 hY') le_rfl (by
    rw [zero_smul, zero_smul, add_zero, add_zero, h])

/-- Two vertices that agree lie on one half-plane. -/
lemma vert_page (hpos : ∀ p k, k < M → 0 < (D p k).1) (hsec : SectorsDisjoint M d) {p p' : Fin (n + 1)}
    {k k' : ℕ} (hk : k < M) (hk' : k' < M) (h : hor (angVert d D p k) = hor (angVert d D p' k')) :
    k = k' :=
  page_unique hsec hk hk' (hpos _ _ hk) (hpos _ _ hk') h

/-- **A link whose edges are those of angular data makes the data slab-distinct.** -/
theorem AngData.of_link (hM : 3 ≤ M) (hpos : ∀ p k, k < M → 0 < (D p k).1)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) (hsec : SectorsDisjoint M d)
    (hK : K.dedges = angEdges M σ d D)
    (hinj : ∀ k, k < M → ∀ p p', angVert d D p k = angVert d D p' k → p = p') : AngData M σ d D := by
  refine ⟨hM, hpos, hdet, hsec, slabDistinct_of_passInjective M σ d D hpos ?_⟩
  intro p p' k k' u u' hk hk' hu hu' he
  have h1 : (angVert d D p k, passNext M σ (angVert d D) p k) ∈ K.dedges := by
    rw [hK]; exact ⟨p, k, hk, rfl⟩
  have h2 : (angVert d D p' k', passNext M σ (angVert d D) p' k') ∈ K.dedges := by
    rw [hK]; exact ⟨p', k', hk', rfl⟩
  obtain ⟨h3, h4⟩ := K.edgeSystem.inj ⟨_, h1⟩ ⟨_, h2⟩ u u' hu hu' he
  have h5 : angVert d D p k = angVert d D p' k' := congrArg (fun x : K.dedges => x.1.1) h3
  obtain rfl := vert_page hpos hsec hk hk' (congrArg hor h5)
  exact ⟨hinj k hk _ _ h5, rfl, h4⟩

lemma AngData.vert_inj₀ (h : AngData M σ d D) {k : ℕ} (hk : k < M) {p p' : Fin (n + 1)}
    (e : angVert d D p k = angVert d D p' k) : p = p' :=
  (h.inj p p' k k 0 0 hk hk ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩ (by simp [passPiece, e])).1

/-! ## The edges away from the crossing -/

variable (M σ s t) in
/-- The four pieces that start or end at one of the crossing points. -/
def NearPass (p : Fin (n + 1)) (k : ℕ) : Prop :=
  (k = 0 ∧ (p = s ∨ p = t)) ∨ (k = M - 1 ∧ (σ p = s ∨ σ p = t))

variable (M σ d D s t) in
/-- The other pieces. -/
def farEdges : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | ∃ p, ∃ k < M, ¬ NearPass M σ s t p k ∧ e = (angVert d D p k, passNext M σ (angVert d D) p k)}

lemma passNext_last {V : Fin (n + 1) → ℕ → Fin 3 → ℝ} (hM : 3 ≤ M) (p : Fin (n + 1)) :
    passNext M σ V p (M - 1) = V (σ p) 0 := by unfold passNext; rw [if_neg (by omega)]

lemma passNext_zero {V : Fin (n + 1) → ℕ → Fin 3 → ℝ} (hM : 3 ≤ M) (p : Fin (n + 1)) :
    passNext M σ V p 0 = V p 1 := by unfold passNext; rw [if_pos (by omega)]

/-- **Data that agree away from the crossing have the same far edges.** -/
lemma edges_split (hM : 3 ≤ M)
    (h : ∀ p k, k < M → ¬ NearPass M σ s t p k → angVert d D' p k = angVert d D p k ∧
      passNext M σ' (angVert d D') p k = passNext M σ (angVert d D) p k) :
    angEdges M σ' d D' = insert (angVert d D' (σ.symm s) (M - 1), angVert d D' (σ' (σ.symm s)) 0)
      (insert (angVert d D' s 0, angVert d D' s 1)
        (insert (angVert d D' (σ.symm t) (M - 1), angVert d D' (σ' (σ.symm t)) 0)
          (insert (angVert d D' t 0, angVert d D' t 1) (farEdges M σ d D s t)))) := by
  ext e
  simp only [mem_insert_iff]
  constructor
  · rintro ⟨p, k, hk, rfl⟩
    by_cases hn : NearPass M σ s t p k
    · rcases hn with ⟨rfl, rfl | rfl⟩ | ⟨rfl, h1 | h1⟩
      · exact Or.inr (Or.inl (by rw [passNext_zero hM]))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (by rw [passNext_zero hM]))))
      · refine Or.inl ?_
        rw [← h1, Equiv.symm_apply_apply, passNext_last hM]
      · refine Or.inr (Or.inr (Or.inl ?_))
        rw [← h1, Equiv.symm_apply_apply, passNext_last hM]
    · obtain ⟨h1, h2⟩ := h p k hk hn
      exact Or.inr (Or.inr (Or.inr (Or.inr ⟨p, k, hk, hn, by rw [h1, h2]⟩)))
  · rintro (rfl | rfl | rfl | rfl | ⟨p, k, hk, hn, rfl⟩)
    · exact ⟨_, M - 1, by omega, by rw [passNext_last hM]⟩
    · exact ⟨_, 0, by omega, by rw [passNext_zero hM]⟩
    · exact ⟨_, M - 1, by omega, by rw [passNext_last hM]⟩
    · exact ⟨_, 0, by omega, by rw [passNext_zero hM]⟩
    · obtain ⟨h1, h2⟩ := h p k hk hn
      exact ⟨p, k, hk, by rw [h1, h2]⟩

/-! ## The data of a skein triple -/

variable (M σ d D s t) in
/-- **A skein triple on half-planes**, with the crossing points on the strands `s`, `t` of half-plane `0`. -/
structure Tied (m : Fin 3 → ℝ) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b c e : Fin 3 → ℝ) (μ κ ν : ℝ)
    (P N O : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  ang : AngData M σ d D
  held : Held m (angVert d D s 0) (angVert d D t 0) S a b c e μ κ ν P N O
  edges : ang.link.dedges = insert (a, angVert d D s 0) (insert (angVert d D s 0, b)
    (insert (c, angVert d D t 0) (insert (angVert d D t 0, e) S)))

lemma Crossing.ne_points (h : Crossing a b c e m μ κ ν) : pt a b μ ≠ pt c e κ ∧ m ≠ pt a b μ ∧
    m ≠ pt c e κ := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.exists_chart
  have := h.ν0; have := h.ν1
  have Z₁ : affAt (pt a b μ) fZ (pt a b μ) = 0 := by rw [aff_pt, C.Za, C.Zb]; ring
  have Z₂ : affAt (pt a b μ) fZ (pt c e κ) = ν := by rw [aff_pt, C.Zc, C.Zd]; ring
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [← h, Z₁] at Z₂; linarith
  · have := C.Zm; rw [h, Z₁] at this; linarith
  · have := C.Zm; rw [h, Z₂] at this; linarith

/-- **Data that refine the first link carry the triple.** -/
theorem Held.exists_tied_of {x₁ x₂ : Fin 3 → ℝ} (h : Held m x₁ x₂ S a b c e μ κ ν P N O)
    (A : AngData M σ d D) (sK : SubdividedBy P A.link) (e₁ : x₁ = angVert d D s 0)
    (e₂ : x₂ = angVert d D t 0) :
    ∃ (S' : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a' b' c' e' : Fin 3 → ℝ) (μ' κ' : ℝ)
      (P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)), Tied M σ d D s t m S' a' b' c' e' μ' κ' ν P' N' O' ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have hM := A.three
  have k : ∀ p, angVert d D p 0 ∈ vset A.link := fun p =>
    ⟨(angVert d D p 0, passNext M σ (angVert d D) p 0), by
      rw [A.link_dedges]; exact ⟨p, 0, by omega, rfl⟩, rfl⟩
  subst e₁ e₂
  obtain ⟨S', a', b', c', e', μ', κ', P', N', O', h', hE, eP, eN, eO⟩ := h.carry sK (k s) (k t)
  exact ⟨S', a', b', c', e', μ', κ', P', N', O', ⟨A, h', hE⟩, eP, eN, eO⟩

/-- **Every closed skein triple in position has data on half-planes.** -/
theorem Held.exists_tied {x₁ x₂ : Fin 3 → ℝ} (h : Held m x₁ x₂ S a b c e μ κ ν P N O) :
    ∃ (n M : ℕ) (σ : Equiv.Perm (Fin (n + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (n + 1) → ℕ → ℝ × ℝ)
      (s t : Fin (n + 1)) (S' : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a' b' c' e' : Fin 3 → ℝ) (μ' κ' : ℝ)
      (P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)), Tied M σ d D s t m S' a' b' c' e' μ' κ' ν P' N' O' ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h.tri.cross
  -- insert the crossing points
  have sub : ∀ {A B : PolygonalLink ℝ (Fin 3 → ℝ)} {u v : Fin 3 → ℝ} {τ : ℝ}, 0 < τ → τ < 1 →
      IsDelta A B u v (pt u v τ) → SubdividedBy A B := by
    intro A B u v τ t0 t1 hd
    refine ⟨fun f hf => ?_, fun f hf => ?_⟩
    · by_cases hf' : f = (u, v)
      · subst hf'; exact ⟨_, hd.ac⟩
      · exact ⟨f.2, by rw [hd.eq]; exact Or.inl ⟨hf, hf'⟩⟩
    · rcases hd.cases hf with hf | rfl | rfl
      · exact ⟨f.1, f.2, hf.1, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩
      · exact ⟨u, v, hd.mem, 0, τ, le_rfl, t0, t1.le, pt_zero.symm, rfl⟩
      · exact ⟨u, v, hd.mem, τ, 1, t0.le, t1, le_rfl, rfl, pt_one.symm⟩
  have m₁ : (a, b) ∈ P.dedges := by rw [h.tri.pass]; exact mem_insert _ _
  obtain ⟨P₁, d₁, g₁⟩ := exists_isDelta_pt h.braided m₁ μ0 μ1
  obtain ⟨-, b₁, -⟩ := id g₁
  have hne : (c, e) ≠ (a, b) := fun e' => by
    obtain ⟨e1, e2⟩ := Prod.mk.inj e'
    rw [e1, e2] at hpos; simp only [det₃, Pi.sub_apply] at hpos; ring_nf at hpos; exact lt_irrefl _ hpos
  have m₂ : (c, e) ∈ P₁.dedges := by
    rw [d₁.eq, h.tri.pass]; exact Or.inl ⟨mem_insert_of_mem _ (mem_insert _ _), hne⟩
  obtain ⟨P₂, d₂, g₂⟩ := exists_isDelta_pt b₁ m₂ κ0 κ1
  obtain ⟨-, b₂, -⟩ := id g₂
  have hk : 0 < P₂.k := by
    by_contra hk
    obtain ⟨i, -⟩ := d₂.cb
    have := i.isLt; omega
  obtain ⟨n, M, σ, d, D, A, hA⟩ := b₂.exists_angData hk
  have s₂ : SubdividedBy P P₂ := (sub μ0 μ1 d₁).trans (sub κ0 κ1 d₂)
  have hv : ∀ {A B : PolygonalLink ℝ (Fin 3 → ℝ)}, SubdividedBy A B → vset A ⊆ vset B := by
    rintro A B hs _ ⟨f, hf, rfl⟩
    obtain ⟨q, hq⟩ := hs.vtx f hf
    exact ⟨_, hq, rfl⟩
  have k₁ : x₁ ∈ vset A.link := hv hA (hv (sub κ0 κ1 d₂) ⟨_, d₁.cb, h.h₁⟩)
  have k₂ : x₂ ∈ vset A.link := hv hA ⟨_, d₂.cb, h.h₂⟩
  -- the half-plane of the crossing points
  have hor₁₂ : hor x₁ = hor x₂ := by
    have e2 : x₂ = pt x₁ m ν := by rw [← h.h₂, heq, h.h₁]
    have g0 := h.stand.hor0; have g1 := h.stand.hor1
    rw [h.h₁] at g0 g1
    unfold hor
    rw [e2]; simp only [pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, g0, g1]; simp
  have vert : ∀ {x}, x ∈ vset A.link → ∃ p, ∃ k < M, x = angVert d D p k := by
    rintro _ ⟨f, hf, rfl⟩
    rw [A.link_dedges] at hf
    obtain ⟨p, k, hk, rfl⟩ := hf
    exact ⟨p, k, hk, rfl⟩
  obtain ⟨s₀, j, hj, e₁⟩ := vert k₁
  obtain ⟨t₀, j', hj', e₂⟩ := vert k₂
  obtain rfl : j = j' := vert_page A.pos A.sec hj hj' (by rw [← e₁, ← e₂, hor₁₂])
  -- count the half-planes from there
  have A' := A.rot hj
  have hA' : A'.link.dedges = A.link.dedges := by rw [A'.link_dedges, A.link_dedges, rot_edges hj]
  have hs0 : AngRead.sh M j 0 = j := by unfold AngRead.sh; rw [if_pos (by omega)]; omega
  have f₁ : x₁ = angVert (fun k => d (AngRead.sh M j k)) (Bridge.rotV M j σ D)
      ((AngRead.tw M j σ 0).symm s₀) 0 := by rw [rot_vert, Equiv.apply_symm_apply, hs0, e₁]
  have f₂ : x₂ = angVert (fun k => d (AngRead.sh M j k)) (Bridge.rotV M j σ D)
      ((AngRead.tw M j σ 0).symm t₀) 0 := by rw [rot_vert, Equiv.apply_symm_apply, hs0, e₂]
  have sK : SubdividedBy P A'.link := by
    have := s₂.trans hA
    exact ⟨fun f hf => by rw [hA']; exact this.vtx f hf, fun f hf => this.edge f (by rwa [hA'] at hf)⟩
  obtain ⟨S', a', b', c', e', μ', κ', P', N', O', T, E⟩ := h.exists_tied_of A' sK f₁ f₂
  exact ⟨n, M, σ, _, _, _, _, S', a', b', c', e', μ', κ', P', N', O', T, E⟩

namespace Tied

variable (h : Tied M σ d D s t m S a b c e μ κ ν P N O)
include h

lemma ne : s ≠ t := by
  rintro rfl
  exact h.held.tri.cross.ne_points.1 (h.held.h₁.trans h.held.h₂.symm)

lemma mem_K₁ : angVert d D s 0 ∈ convexHull ℝ {a, b, c, e, m} := by
  rw [← h.held.h₁]; exact c5seg c5a c5b h.held.tri.cross.μ0.le h.held.tri.cross.μ1.le

lemma mem_K₂ : angVert d D t 0 ∈ convexHull ℝ {a, b, c, e, m} := by
  rw [← h.held.h₂]; exact c5seg c5c c5d h.held.tri.cross.κ0.le h.held.tri.cross.κ1.le

/-- **The ends of the crossing** are the neighbours of the crossing points. -/
lemma ends : a = angVert d D (σ.symm s) (M - 1) ∧ b = angVert d D s 1 ∧
    c = angVert d D (σ.symm t) (M - 1) ∧ e = angVert d D t 1 := by
  have hM := h.ang.three
  have E : ∀ p k, k < M → (angVert d D p k, passNext M σ (angVert d D) p k) ∈ h.ang.link.dedges :=
    fun p k hk => by rw [h.ang.link_dedges]; exact ⟨p, k, hk, rfl⟩
  have e1 := E s 0 (by omega)
  have e2 := E t 0 (by omega)
  have e3 := E (σ.symm s) (M - 1) (by omega)
  have e4 := E (σ.symm t) (M - 1) (by omega)
  rw [passNext_zero hM] at e1 e2
  rw [passNext_last hM, Equiv.apply_symm_apply] at e3 e4
  have b1 : (angVert d D s 0, b) ∈ h.ang.link.dedges := by rw [h.edges]; simp
  have b2 : (angVert d D t 0, e) ∈ h.ang.link.dedges := by rw [h.edges]; simp
  have b3 : (a, angVert d D s 0) ∈ h.ang.link.dedges := by rw [h.edges]; simp
  have b4 : (c, angVert d D t 0) ∈ h.ang.link.dedges := by rw [h.edges]; simp
  have snd : ∀ {u u' v : Fin 3 → ℝ}, (u, v) ∈ h.ang.link.dedges → (u', v) ∈ h.ang.link.dedges →
      u = u' := by
    intro u u' v h1 h2
    by_contra hne
    rcases dedges_meet h1 h2 (fun h => hne (congrArg Prod.fst h)) (right_mem_segment ℝ u v)
      (right_mem_segment ℝ u' v) with h3 | h3
    · exact dedges_ne h2 h3.2.symm
    · exact dedges_ne h1 h3.1.symm
  exact ⟨snd b3 e3, dedges_fst_unique b1 e1, snd b4 e4, dedges_fst_unique b2 e2⟩

/-- **The rest of the triple** consists of the pieces away from the crossing. -/
lemma rest_eq : S = farEdges M σ d D s t := by
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  have hM := h.ang.three
  have h1 := edges_split (D := D) (D' := D) (σ := σ) (σ' := σ) (d := d) (s := s) (t := t) hM
    (fun p k _ _ => ⟨rfl, rfl⟩)
  rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply, ← ha, ← hb, ← hc, ← he, ← h.ang.link_dedges,
    h.edges] at h1
  have T := h.held.tri
  -- none of the four edges is in the rest, nor among the far edges
  have n1 : ∀ x y, x ∈ convexHull ℝ {a, b, c, e, m} → y ∈ convexHull ℝ {a, b, c, e, m} → (x, y) ∉ S :=
    fun x y hx hy hS => T.not_both hS hx hy
  have n2 : ∀ p k, k < M → NearPass M σ s t p k → ∀ y, (angVert d D p k, y) ∉ farEdges M σ d D s t := by
    rintro p k hk hn y ⟨p', k', hk', hn', e'⟩
    obtain rfl := vert_page h.ang.pos h.ang.sec hk hk' (congrArg hor (congrArg Prod.fst e'))
    obtain rfl := h.ang.vert_inj₀ hk (congrArg Prod.fst e')
    exact hn' hn
  have m1 : ∀ y, (a, y) ∉ farEdges M σ d D s t := by
    rw [ha]; exact n2 _ _ (by omega) (Or.inr ⟨rfl, Or.inl (Equiv.apply_symm_apply _ _)⟩)
  have m2 : ∀ y, (c, y) ∉ farEdges M σ d D s t := by
    rw [hc]; exact n2 _ _ (by omega) (Or.inr ⟨rfl, Or.inr (Equiv.apply_symm_apply _ _)⟩)
  have m3 := n2 s 0 (by omega) (Or.inl ⟨rfl, Or.inl rfl⟩)
  have m4 := n2 t 0 (by omega) (Or.inl ⟨rfl, Or.inr rfl⟩)
  have k₁ := h.mem_K₁
  have k₂ := h.mem_K₂
  ext f
  have h2 := Set.ext_iff.1 h1 f
  simp only [mem_insert_iff] at h2
  constructor
  · intro hf
    rcases h2.1 (Or.inr (Or.inr (Or.inr (Or.inr hf)))) with rfl | rfl | rfl | rfl | hf'
    · exact absurd hf (n1 _ _ c5a k₁)
    · exact absurd hf (n1 _ _ k₁ c5b)
    · exact absurd hf (n1 _ _ c5c k₂)
    · exact absurd hf (n1 _ _ k₂ c5d)
    · exact hf'
  · intro hf
    rcases h2.2 (Or.inr (Or.inr (Or.inr (Or.inr hf)))) with rfl | rfl | rfl | rfl | hf'
    · exact absurd hf (m1 _)
    · exact absurd hf (m3 _)
    · exact absurd hf (m2 _)
    · exact absurd hf (m4 _)
    · exact hf'

end Tied

/-! ## The second and the third link -/

variable (D s) in
/-- The data with the height of the strand `s` on half-plane `0` replaced, such that the vertex has the
height of `m`. -/
noncomputable def lift (m : Fin 3 → ℝ) (p : Fin (n + 1)) (k : ℕ) : ℝ × ℝ :=
  if p = s ∧ k = 0 then ((D s 0).1, (D s 0).1 * m 2) else D p k

variable {p' : Fin (n + 1)} {k : ℕ}

lemma lift_of (h : ¬ (p' = s ∧ k = 0)) : lift D s m p' k = D p' k := if_neg h

lemma lift_self : lift D s m s 0 = ((D s 0).1, (D s 0).1 * m 2) := if_pos ⟨rfl, rfl⟩

lemma lift_fst : (lift D s m p' k).1 = (D p' k).1 := by
  unfold lift; split_ifs with h
  · rw [h.1, h.2]
  · rfl

lemma vert_lift_of (h : ¬ (p' = s ∧ k = 0)) : angVert d (lift D s m) p' k = angVert d D p' k := by
  unfold angVert; rw [lift_of h]

lemma lift_far (hM : 3 ≤ M) (p : Fin (n + 1)) (k : ℕ) (hk : k < M) (hn : ¬ NearPass M σ s t p k) :
    angVert d (lift D s m) p k = angVert d D p k ∧
      passNext M σ (angVert d (lift D s m)) p k = passNext M σ (angVert d D) p k := by
  have h1 : ¬ (p = s ∧ k = 0) := fun e => hn (Or.inl ⟨e.2, Or.inl e.1⟩)
  refine ⟨vert_lift_of h1, ?_⟩
  unfold passNext
  split_ifs with h2
  · exact vert_lift_of (by omega)
  · exact vert_lift_of fun e => hn (Or.inr ⟨by omega, Or.inl e.1⟩)

lemma smooth_far (hM : 3 ≤ M) (p : Fin (n + 1)) (k : ℕ) (hk : k < M) (hn : ¬ NearPass M σ s t p k) :
    angVert d D p k = angVert d D p k ∧
      passNext M (Equiv.swap s t * σ) (angVert d D) p k = passNext M σ (angVert d D) p k := by
  refine ⟨rfl, ?_⟩
  unfold passNext
  split_ifs with h2
  · rfl
  · rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne]
    · exact fun e => hn (Or.inr ⟨by omega, Or.inl e⟩)
    · exact fun e => hn (Or.inr ⟨by omega, Or.inr e⟩)

lemma ext_hor {x y : Fin 3 → ℝ} (h0 : x 0 = y 0) (h1 : x 1 = y 1) (h2 : x 2 = y 2) : x = y := by
  funext i; fin_cases i
  exacts [h0, h1, h2]

lemma lift_vert' (hY : 0 < (D s 0).1) (g0 : m 0 = angVert d D s 0 0) (g1 : m 1 = angVert d D s 0 1) :
    angVert d (lift D s m) s 0 = m := by
  refine ext_hor ?_ ?_ ?_
  · rw [g0]; simp [angVert, lift_self]
  · rw [g1]; simp [angVert, lift_self]
  · simp [angVert, lift_self, hY.ne']

namespace Tied

variable (h : Tied M σ d D s t m S a b c e μ κ ν P N O)
include h

lemma lift_vert : angVert d (lift D s m) s 0 = m :=
  lift_vert' (h.ang.pos s 0 (by have := h.ang.three; omega)) (by rw [← h.held.h₁]; exact h.held.stand.hor0)
    (by rw [← h.held.h₁]; exact h.held.stand.hor1)

/-- **The second link** has the data of the first, with one height changed. -/
theorem other : ∃ h' : AngData M σ d (lift D s m), DeltaEquiv N h'.link := by
  have hM := h.ang.three
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  obtain ⟨N', eN, hN⟩ := h.held.tri.bend_other
  have st := h.ne
  have hE : N'.dedges = angEdges M σ d (lift D s m) := by
    rw [edges_split (D := D) (D' := lift D s m) (σ := σ) (σ' := σ) (s := s) (t := t) hM, hN,
      Equiv.apply_symm_apply, Equiv.apply_symm_apply, h.held.h₂,
      vert_lift_of (p' := σ.symm s) (k := M - 1) (by omega), vert_lift_of (p' := s) (k := 1) (by omega),
      vert_lift_of (p' := σ.symm t) (k := M - 1) (by omega), vert_lift_of (p' := t) (k := 1) (by omega),
      vert_lift_of (p' := t) (k := 0) (fun e => st e.1.symm), ← ha, ← hb, ← hc, ← he, ← h.rest_eq, h.lift_vert]
    exact lift_far hM
  have A : AngData M σ d (lift D s m) := by
    refine .of_link hM (fun p k hk => by rw [lift_fst]; exact h.ang.pos p k hk) h.ang.det h.ang.sec hE ?_
    have key : ∀ p, angVert d (lift D s m) p 0 = angVert d (lift D s m) s 0 → p = s := by
      intro p e
      have m1 : (angVert d (lift D s m) p 0, passNext M σ (angVert d (lift D s m)) p 0) ∈ N'.dedges := by
        rw [hE]; exact ⟨p, 0, by omega, rfl⟩
      have m2 : (angVert d (lift D s m) s 0, passNext M σ (angVert d (lift D s m)) s 0) ∈ N'.dedges := by
        rw [hE]; exact ⟨s, 0, by omega, rfl⟩
      rw [e] at m1
      have := dedges_fst_unique m1 m2
      rw [passNext_zero hM, passNext_zero hM, vert_lift_of (by omega), vert_lift_of (by omega)] at this
      exact h.ang.vert_inj₀ (by omega) this
    intro k hk p p' e
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · by_cases hp : p = s
      · subst hp; exact (key _ e.symm).symm
      · by_cases hp' : p' = s
        · subst hp'; exact key _ e
        · rw [vert_lift_of fun h => hp h.1, vert_lift_of fun h => hp' h.1] at e
          exact h.ang.vert_inj₀ hk e
    · rw [vert_lift_of (by omega), vert_lift_of (by omega)] at e
      exact h.ang.vert_inj₀ hk e
  exact ⟨A, .trans _ _ _ eN (deltaEquiv_of_dedges_eq (hE.trans A.link_dedges.symm))⟩

/-- **The third link** has the data of the first; the strands that arrive at the crossing points go on
from the other of the two. -/
theorem smooth : ∃ h' : AngData M (Equiv.swap s t * σ) d D, DeltaEquiv O h'.link := by
  have hM := h.ang.three
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  obtain ⟨O', eO, hO⟩ := h.held.tri.bend_smooth
  have hE : O'.dedges = angEdges M (Equiv.swap s t * σ) d D := by
    rw [edges_split (D := D) (D' := D) (σ := σ) (σ' := Equiv.swap s t * σ) (s := s) (t := t) hM, hO,
      Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.apply_symm_apply, Equiv.apply_symm_apply,
      Equiv.swap_apply_left, Equiv.swap_apply_right, h.held.h₁, h.held.h₂, ← ha, ← hb, ← hc, ← he,
      ← h.rest_eq]
    · ext f; simp only [mem_insert_iff]; tauto
    exact smooth_far hM
  have A : AngData M (Equiv.swap s t * σ) d D :=
    .of_link hM h.ang.pos h.ang.det h.ang.sec hE fun k hk p p' e => h.ang.vert_inj₀ hk e
  exact ⟨A, .trans _ _ _ eO (deltaEquiv_of_dedges_eq (hE.trans A.link_dedges.symm))⟩

end Tied

end QOU.MathlibExt.PL
