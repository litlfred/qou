/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Rotate
import BraidKnotOctonion.Topology.PL.Markov.Route

set_option autoImplicit false

/-!
# A stabilisation in space stabilises the word

Let the closed braid `L` and its stabilisation `L'` have common half-planes, and let the innermost edge
`(a, b)` go from the last half-plane to the first one (`Paged`). Shrink the new part `(a, p), (p, q), (q, b)`
of `L'` towards the axis. When it is close enough, it is a new innermost strand: all its points on the
half-planes are closer to the axis than every point of `L` (`Paged.words`). So `L` reads a word `U V`, and
`L'` reads the word `U e V` with one more letter `e` for the innermost two strands.

* `StabStep.words` : **every stabilisation step adds one innermost letter to a word**, up to isotopy
  through closed braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Filter Topology

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b u v : Fin 3 → ℝ} {κ : ℝ}

/-! ## Vertices -/

lemma AngData.vert_inj (h : AngData M σ d D) {p p' : Fin (m + 1)} {k k' : ℕ} (hk : k < M) (hk' : k' < M)
    (e : angVert d D p k = angVert d D p' k') : p = p' ∧ k = k' := by
  have := h.inj p p' k k' 0 0 hk hk' ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩ (by simpa [passPiece] using e)
  exact ⟨this.1, this.2.1⟩

/-- The point with the data at the place `t` lies on the edge. -/
lemma angPt_mem (h : ∀ p k, k < M → 0 < (D p k).1) (p : Fin (m + 1)) {k : ℕ} (hk : k < M) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : angPt (dirAt M d k t) (datAt M σ D p k t) ∈
      segment ℝ (angVert d D p k) (passNext M σ (angVert d D) p k) := by
  have h0 := h p k hk
  have h1 := next_pos (σ := σ) h p hk
  have hY : 0 < (datAt M σ D p k t).1 := by
    rw [datAt_fst]
    rcases ht.1.eq_or_lt with h2 | h2
    · rw [← h2]; simpa using h0
    · have := mul_pos h2 h1; have := mul_nonneg (sub_nonneg.2 ht.2) h0.le; linarith
  refine ⟨(datAt M σ D p k t).1⁻¹ * ((1 - t) * (D p k).1),
    (datAt M σ D p k t).1⁻¹ * (t * (angDataNext M σ D p k).1),
    mul_nonneg (inv_pos.2 hY).le (mul_nonneg (sub_nonneg.2 ht.2) h0.le),
    mul_nonneg (inv_pos.2 hY).le (mul_nonneg ht.1 h1.le), ?_, ?_⟩
  · rw [← mul_add, ← datAt_fst]; exact inv_mul_cancel₀ hY.ne'
  · rw [angVert_passNext]
    have c0 := mul_inv_cancel₀ h0.ne'
    have c1 := mul_inv_cancel₀ h1.ne'
    have key : ∀ y : ℝ, ∀ x x' : ℝ, y * ((1 - t) * (D p k).1) * ((D p k).1⁻¹ * x) +
        y * (t * (angDataNext M σ D p k).1) * ((angDataNext M σ D p k).1⁻¹ * x') =
        y * ((1 - t) * x + t * x') := fun y x x' => by
      linear_combination y * (1 - t) * x * c0 + y * t * x' * c1
    funext i
    fin_cases i
    · exact (key _ _ _).trans rfl
    · exact (key _ _ _).trans rfl
    · exact (key _ _ _).trans rfl

/-- **The innermost strand on the first and the last half-plane.** -/
lemma Paged.inner_page (h : Paged M σ d D L' S a b u v κ) {r r₀ : Fin (m + 1)} {k : ℕ} (hk : k < M)
    {τ : ℝ} (h0 : 0 ≤ τ) (h1 : τ ≤ 1) (e : pt a b τ = angVert d D r₀ k) (hr : r ≠ r₀)
    (ha : angVert d D r k ≠ a) : (D r k).1 < (D r₀ k).1 := by
  have hf : (angVert d D r k, passNext M σ (angVert d D) r k) ∈ h.ang.link.dedges := by
    rw [h.ang.link_dedges]; exact ⟨r, k, hk, rfl⟩
  rw [h.tp.eq] at hf
  have hS := hf.resolve_left fun e => ha (congrArg Prod.fst e)
  have c1 := h.ang.pos r k hk
  have c2 := h.ang.pos r₀ k hk
  have c : ∀ x : ℝ, (D r k).1⁻¹ * x = (D r k).1⁻¹ * (D r₀ k).1 * ((D r₀ k).1⁻¹ * x) := fun x => by
    rw [mul_assoc, mul_inv_cancel_left₀ c2.ne']
  rcases h.tp.inner τ h0 h1 _ hS _ (left_mem_segment ℝ _ _) ((D r k).1⁻¹ * (D r₀ k).1)
    (mul_pos (inv_pos.2 c1) c2) (by rw [e]; exact c _) (by rw [e]; exact c _) with h2 | h2
  · exact absurd (h.ang.vert_inj hk hk (h2.trans e)).1 hr
  · rwa [inv_mul_eq_div, one_lt_div c1] at h2

/-! ## The new strand -/

/-- The data of a point `x` at distance `r`. -/
noncomputable def ptDat (r : ℝ) (x : Fin 3 → ℝ) : ℝ × ℝ := (r⁻¹, r⁻¹ * x 2)

lemma vert_ptDat {n : ℕ} {D : Fin n → ℕ → ℝ × ℝ} {p : Fin n} {k : ℕ} {r : ℝ} {x : Fin 3 → ℝ} (hr : 0 < r)
    (hx : hor x = r • d k) (e : D p k = ptDat r x) : angVert d D p k = x := by
  unfold angVert ptDat at *
  rw [e]
  have h0 := congrArg Prod.fst hx
  have h1 := congrArg Prod.snd hx
  simp only [hor, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h0 h1
  funext i
  fin_cases i
  · simp [h0]
  · simp [h1]
  · simp [mul_inv_cancel_left₀ hr.ne']

/-- **The slab condition with the new strand.** -/
lemma NewStrand.slab' {σ' : Equiv.Perm (Fin (m + 2))} {D' : Fin (m + 2) → ℕ → ℝ × ℝ} {s : Fin (m + 1)}
    (h : NewStrand M σ D σ' D' s) (hs : SlabDistinct M σ D)
    (hg : ∀ k, k + 1 = M → ∀ t ∈ Icc (0 : ℝ) 1, datAt M σ' D' 0 k t ≠ datAt M σ' D' s.succ k t) :
    SlabDistinct M σ' D' := by
  have zero : ∀ k, k < M → ∀ t ∈ Icc (0 : ℝ) 1, ∀ r : Fin (m + 1),
      datAt M σ' D' 0 k t ≠ datAt M σ' D' r.succ k t := by
    intro k hk t ht r e
    by_cases hr : k + 1 < M ∨ r ≠ s
    · have h1 := h.lt_zero hk r hr ht.1 ht.2
      rw [e, h.datAt_eq hk r hr] at h1; exact lt_irrefl _ h1
    · push_neg at hr
      obtain ⟨h1, rfl⟩ := hr
      exact hg k (by omega) t ht e
  have spec : ∀ k, k + 1 = M → ∀ t ∈ Icc (0 : ℝ) 1, ∀ r, r ≠ s →
      datAt M σ' D' r.succ k t ≠ datAt M σ' D' s.succ k t := by
    intro k hk t ht r hr e
    have h1 := h.lt_spec hk r hr ht.1 ht.2
    rw [← e, h.datAt_eq (by omega) r (Or.inr hr)] at h1
    exact lt_irrefl _ h1.2
  intro k hk t ht p p' e
  change datAt M σ' D' p k t = datAt M σ' D' p' k t at e
  induction p using Fin.cases with
  | zero =>
    induction p' using Fin.cases with
    | zero => rfl
    | succ r => exact absurd e (zero k hk t ht r)
  | succ r =>
    induction p' using Fin.cases with
    | zero => exact absurd e.symm (zero k hk t ht r)
    | succ r' =>
      by_cases h1 : k + 1 < M ∨ (r ≠ s ∧ r' ≠ s)
      · rw [h.datAt_eq hk r (h1.imp_right And.left), h.datAt_eq hk r' (h1.imp_right And.right)] at e
        rw [hs k hk t ht r r' e]
      · push_neg at h1
        have hk' : k + 1 = M := by omega
        by_contra hne
        by_cases hr : r = s
        · subst hr
          exact spec k hk' t ht r' (fun h => hne (by rw [h])) e.symm
        · have := h1.2 hr
          subst this
          exact spec k hk' t ht r hr e

/-- **A stabilisation next to the axis adds one innermost letter.** -/
theorem Paged.words (h : Paged M σ d D L' S a b u v κ) {s : Fin (m + 1)}
    (ha : a = angVert d D s (M - 1)) (hb : b = angVert d D (σ s) 0) :
    ∃ (K K' : PolygonalLink ℝ (Fin 3 → ℝ)) (U V : List (Fin m × Bool)) (e : Bool),
      GoodEquiv h.ang.link K ∧ GoodEquiv L' K' ∧ Reads K (U ++ V) ∧
      Reads K' (U.map up ++ (0, e) :: V.map up) := by
  have hM := h.ang.three
  have hM1 : M - 1 < M := by omega
  have hM0 : 0 < M := by omega
  obtain ⟨κ0, κ1, ap, bp, qa, qb⟩ := And.intro h.pos (And.intro h.lt (And.intro h.ap (And.intro h.bp
    (And.intro h.qa h.qb))))
  have hpq : 0 < turn (pt u v κ) (pt u v (1 - κ)) := by
    rw [turn_pt]; exact mul_pos (by linarith) h.tp.tet.uv
  have T : Turns (hor a) (hor b) (hor (pt u v κ)) (hor (pt u v (1 - κ))) :=
    ⟨h.tp.tet.ab, ap, bp, hpq, qa, qb⟩
  have da := h.ang.pos s (M - 1) hM1
  have db := h.ang.pos (σ s) 0 hM0
  have ea : d (M - 1) = (D s (M - 1)).1 • hor a := by
    rw [ha, hor_angVert, smul_smul, mul_inv_cancel₀ da.ne', one_smul]
  have eb : d 0 = (D (σ s) 0).1 • hor b := by
    rw [hb, hor_angVert, smul_smul, mul_inv_cancel₀ db.ne', one_smul]
  obtain ⟨kp, hkp, lp, hlp, ep⟩ := h.pageP
  obtain ⟨kq, hkq, lq, hlq, eq⟩ := h.pageQ
  obtain ⟨C, hC, H⟩ := exists_route hM h.ang.sec h.ang.det T da db hlp hlq ea eb hkp hkq ep eq
  obtain ⟨h₀, z0, z1, Hs⟩ := h.tp.tet.shrink h.tp.hL' h.tp.eq' κ0 κ1 ap qb
  -- close enough to the axis
  obtain ⟨ρ, hρ, h0, h1⟩ : ∃ ρ : ℝ, (∀ (r : Fin (m + 1)) (k : Fin M), (D r k).1 * (ρ * C) < 1) ∧
      0 < ρ ∧ ρ < 1 := by
    have ev : ∀ᶠ ρ in 𝓝[>] (0 : ℝ), ∀ (r : Fin (m + 1)) (k : Fin M), (D r k).1 * (ρ * C) < 1 := by
      refine eventually_all.2 fun r => eventually_all.2 fun k => ?_
      have := ev_pos (f := fun ρ => 1 - (D r k).1 * (ρ * C)) (by fun_prop) (by simp)
      exact this.mono fun ρ h => sub_pos.1 h
    obtain ⟨ρ, h, h'⟩ := (ev.and (Ioo_mem_nhdsGT one_pos)).exists
    exact ⟨ρ, h, h'⟩
  obtain ⟨L₂, g2, e2⟩ := Hs ρ h0 h1
  have hh : ∀ x : Fin 3 → ℝ, hor ((1 - ρ) • h₀ + ρ • x) = ρ • hor x := fun x => by
    ext <;> simp [hor, z0, z1]
  obtain ⟨X, r, hX, hr⟩ := H ρ h0 h1 _ _ (hh _) (hh _)
  set p' := (1 - ρ) • h₀ + ρ • pt u v κ with hp'
  set q' := (1 - ρ) • h₀ + ρ • pt u v (1 - κ) with hq'
  have hbr := isBraided_iff.1 g2.2.1
  have m1 : (a, p') ∈ L₂.dedges := by rw [e2]; exact Or.inl rfl
  have m2 : (p', q') ∈ L₂.dedges := by rw [e2]; exact Or.inr (Or.inl rfl)
  have m3 : (q', b) ∈ L₂.dedges := by rw [e2]; exact Or.inr (Or.inr (Or.inl rfl))
  have mS : ∀ e ∈ S, e ∈ L₂.dedges := fun e he => by rw [e2]; exact Or.inr (Or.inr (Or.inr he))
  have hab : a ≠ b := fun e => by
    have := h.tp.tet.ab; rw [e, turn_self] at this; exact lt_irrefl _ this
  -- the new data
  let D' : Fin (m + 2) → ℕ → ℝ × ℝ := Fin.cons (fun k => ptDat (r k) (X k)) D
  let σ' : Equiv.Perm (Fin (m + 2)) := Equiv.Perm.decomposeFin.symm ((σ s).succ, σ)
  have hn : NewStrand M σ D σ' D' s :=
    { zero := by simp [σ']
      spec := by simp [σ', Equiv.Perm.decomposeFin_symm_apply_succ]
      perm := fun r hr => by
        simp only [σ', Equiv.Perm.decomposeFin_symm_apply_succ]
        exact Equiv.swap_apply_of_ne_of_ne (Fin.succ_ne_zero _)
          fun e => hr (σ.injective (Fin.succ_injective _ e))
      dat := fun r k _ => rfl
      inner := fun p k hk => by
        show (D p k).1 < (r k)⁻¹
        have c0 := hX.pos k hk
        have c1 := hρ p ⟨k, hk⟩
        have c2 := mul_le_mul_of_nonneg_left (hr k hk) (h.ang.pos p k hk).le
        rw [← one_div, lt_div_iff₀ c0]
        exact lt_of_le_of_lt c2 c1
      last := fun p hp => h.inner_page hM1 le_rfl zero_le_one (by rw [pt_zero]; exact ha) hp fun e =>
        hp (h.ang.vert_inj hM1 hM1 (e.trans ha)).1
      first := fun p hp => h.inner_page hM0 zero_le_one le_rfl (by rw [pt_one]; exact hb)
        (fun e => hp (σ.injective e)) fun e => by
          have := (h.ang.vert_inj hM0 hM1 (e.trans ha)).2; omega }
  -- its vertices
  have v0 : ∀ k, k < M → angVert d D' 0 k = X k := fun k hk =>
    vert_ptDat (hX.pos k hk) (hX.hor k hk) rfl
  have v1 : ∀ p k, angVert d D' (Fin.succ p) k = angVert d D p k := fun p k => rfl
  have pos' : ∀ p k, k < M → 0 < (D' p k).1 := fun p k hk => by
    induction p using Fin.cases with
    | zero => exact inv_pos.2 (hX.pos k hk)
    | succ p => exact h.ang.pos p k hk
  have n0 : passNext M σ' (angVert d D') 0 (M - 1) = b := by
    rw [passNext, if_neg (by omega), hn.zero, v1, ← hb]
  have n1 : passNext M σ' (angVert d D') s.succ (M - 1) = X 0 := by
    rw [passNext, if_neg (by omega), hn.spec, v0 0 hM0]
  obtain ⟨τ₀, k1, k2, f1⟩ := hX.first
  obtain ⟨τ₁, k3, k4, f2⟩ := hX.last
  have h' : AngData M σ' d D' :=
    { three := hM
      pos := pos'
      det := h.ang.det
      sec := h.ang.sec
      slab := hn.slab' h.ang.slab fun k hk t ht e => by
        obtain rfl : k = M - 1 := by omega
        have x1 := angPt_mem (d := d) (σ := σ') pos' 0 hM1 ht
        have x2 := angPt_mem (d := d) (σ := σ') pos' s.succ hM1 ht
        rw [e, v0 _ hM1, n0, f2] at x1
        rw [n1, v1, ← ha, f1] at x2
        have c := convex_segment (𝕜 := ℝ) q' b
        have c' := convex_segment (𝕜 := ℝ) a p'
        have y1 := c.segment_subset (pt_mem k3 k4.le) (right_mem_segment ℝ _ _) x1
        have y2 := c'.segment_subset (left_mem_segment ℝ _ _) (pt_mem k1.le k2) x2
        rcases dedges_meet m3 m1 (fun e => by
          have b1 := T.bp
          have b2 : b = p' := congrArg Prod.snd e
          rw [b2, hh, det2_smul_left, det2_self, mul_zero] at b1
          exact lt_irrefl _ b1) y1 y2 with h3 | h3
        · exact hab (h3.2.symm.trans h3.1)
        · have b1 := hbr _ m2
          rw [show p' = q' from h3.2.symm.trans h3.1] at b1
          simp only [turn_self] at b1
          exact lt_irrefl _ b1 }
  -- it cuts the edges of the shrunk stabilisation
  have hsub : SubdividedBy L₂ h'.link := by
    constructor
    · intro e he
      have key : ∀ p k, k < M → e.1 = angVert d D' p k → ∃ q, (e.1, q) ∈ h'.link.dedges :=
        fun p k hk e1 => ⟨_, by rw [h'.link_dedges, e1]; exact ⟨p, k, hk, rfl⟩⟩
      rw [e2] at he
      rcases he with rfl | rfl | rfl | he
      · exact key s.succ (M - 1) hM1 ha
      · obtain ⟨k, hk, e3⟩ := hX.hitP
        exact key 0 k hk (by rw [v0 k hk, e3])
      · obtain ⟨k, hk, e3⟩ := hX.hitQ
        exact key 0 k hk (by rw [v0 k hk, e3])
      · have : e ∈ h.ang.link.dedges := by rw [h.tp.eq]; exact Or.inr he
        rw [h.ang.link_dedges] at this
        obtain ⟨p, k, hk, rfl⟩ := this
        exact key p.succ k hk rfl
    · intro e he
      rw [h'.link_dedges] at he
      obtain ⟨p, k, hk, rfl⟩ := he
      induction p using Fin.cases with
      | zero =>
        by_cases hk' : k + 1 < M
        · obtain ⟨x, y, hxy, τ, τ', c1, c2, c3, c4, c5⟩ := hX.step k hk'
          refine ⟨x, y, ?_, τ, τ', c1, c2, c3, ?_, ?_⟩
          · rcases hxy with e | e | e <;> rw [e] <;> assumption
          · simp only [v0 k hk, c4]
          · simp only [passNext, if_pos hk', v0 _ hk', c5]
        · obtain rfl : k = M - 1 := by omega
          exact ⟨q', b, m3, τ₁, 1, k3, k4, le_rfl, by simp only [v0 _ hM1, f2], by
            simp only [n0, pt_one]⟩
      | succ p =>
        by_cases hk' : k + 1 < M ∨ p ≠ s
        · have e3 : passNext M σ' (angVert d D') p.succ k = passNext M σ (angVert d D) p k := by
            unfold passNext
            split_ifs with c
            · rfl
            · rw [hn.perm p (hk'.resolve_left c)]; rfl
          have e4 : (angVert d D p k, passNext M σ (angVert d D) p k) ∈ h.ang.link.dedges := by
            rw [h.ang.link_dedges]; exact ⟨p, k, hk, rfl⟩
          rw [h.tp.eq] at e4
          have e5 := e4.resolve_left fun e => by
            have := h.ang.vert_inj hk hM1 ((congrArg Prod.fst e).trans ha)
            rcases hk' with c | c
            · omega
            · exact c this.1
          exact ⟨_, _, mS _ e5, 0, 1, le_rfl, one_pos, le_rfl, by rw [pt_zero]; rfl, by rw [pt_one, ← e3]⟩
        · push_neg at hk'
          obtain ⟨c, rfl⟩ := hk'
          obtain rfl : k = M - 1 := by omega
          exact ⟨a, p', m1, 0, τ₀, le_rfl, k1, k2, by rw [pt_zero]; exact ha.symm, by
            simp only [n1, f1]⟩
  obtain ⟨K, K', U, V, e, a1, a2, a3, a4⟩ := stab_data h.ang h' hn
  exact ⟨K, K', U, V, e, a1, (g2.trans (hsub.good g2.2.1)).trans a2, a3, a4⟩

/-- **Every stabilisation step adds one innermost letter to a word**, up to isotopy through closed
braids. -/
theorem StabStep.words (h : StabStep L L') (hL : L.IsBraided) (hL' : L'.IsBraided) :
    ∃ (K K' : PolygonalLink ℝ (Fin 3 → ℝ)) (m : ℕ) (U V : List (Fin m × Bool)) (e : Bool),
      GoodEquiv L K ∧ GoodEquiv L' K' ∧ Reads K (U ++ V) ∧
      Reads K' (U.map up ++ (0, e) :: V.map up) := by
  obtain ⟨m, M, σ, d, D, N', S, a, b, u, v, κ, hP, g, g'⟩ := h.exists_paged hL hL'
  obtain ⟨d', D', hP', s, e, ha, hb⟩ := hP.exists_last
  obtain ⟨K, K', U, V, e', a1, a2, a3, a4⟩ := hP'.words ha hb
  exact ⟨K, K', m, U, V, e', (g.trans (.same g.2.1 e.symm)).trans a1, g'.trans a2, a3, a4⟩

end QOU.MathlibExt.PL
