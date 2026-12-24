import QOU.Transcendental.SimplexGluing.Folded
import QOU.Core.RowRespects
import QOU.Core.WordRow

/-!
# SimplexGluing: the tetrahedra of a 2-bridge word form a pinched product with its ends folded

* `Word.exists_folded`: for every 2-bridge word, the space glued from the tetrahedra of the collapsed
  triangulation, without the vertices, is homeomorphic to the part `0 ≤ s ≤ h z` of `Z × ℝ` with its bottom and
  its top folded. Here `Z` is the surface of four triangles after the flip that starts the row of crossings (a
  sphere without the four vertices), the bottom is folded by `foldφ₀`, `foldτ₀`, and the top by `foldφ₁`,
  `foldτ₁` in the triangulation `μ` of `Z` that the flips of the word end with. The triangulations `M k` in
  between are part of the statement: `H` is positive wherever one of the flips changes something.

That this space is the complement of the knot is a separate statement and is not claimed here.

Archimedean step: T3 `Word.exists_folded`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Point Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The tetrahedra of a 2-bridge word form a pinched product with its ends folded.** -/
theorem exists_folded [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) :
    ∃ (H : Glue.Space (Glue.rowE w.ell 2) ℝ 2 → ℝ)
      (μ : Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
      (e : Glue.Space w.tetGlue ℝ 2 ≃
        Quot fun x y : {x : Glue.Space (Glue.rowE w.ell 2) ℝ 2 × ℝ // 0 ≤ x.2 ∧ x.2 ≤ H x.1} =>
          (∃ s a, x.1 = (Glue.pt (Glue.rowE w.ell 2) s a, 0) ∧
            y.1 = (Glue.pt (Glue.rowE w.ell 2) (foldφ₀ (w.letter one) s)
              (a.map (foldτ₀ (w.letter one) s)), 0)) ∨
          ∃ s a, x.1 = (μ s a, H (μ s a)) ∧
            y.1 = (μ (foldφ₁ (w.letter p) s) (a.map (foldτ₁ (w.letter p) s)),
              H (μ (foldφ₁ (w.letter p) s) (a.map (foldτ₁ (w.letter p) s))))),
      Continuous H ∧ (∀ z, 0 ≤ H z) ∧ IsMarked μ ∧
        Respects ℝ (Glue.rowE w.ell (3 * (p.val - 1) + 1)) μ ∧ (∀ s, IsProperMap (μ s)) ∧
          Continuous e ∧ Continuous e.symm ∧
        ∃ (M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
          (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2),
          M 2 = Glue.pt (Glue.rowE w.ell 2) ∧ M (3 * (p.val - 1) + 1) = μ ∧
          ∀ k, 2 ≤ k → k ≤ 3 * (p.val - 1) → FlipMaps (Glue.rowF w.ell k) (Glue.rowG w.ell k) (q k)
            (fun s a => M k s (a.map (Glue.rowρ w.ell k s))) (M (k + 1)) ∧
              ∀ x, thick x ≤ H (q k x) ∧ ∀ x', foot x = foot x' → q k x = q k x' := by
  have ho := h.one_val
  have hop := Fin.lt_def.1 h.one_lt
  have hpn := h.p_val
  have e1 : w.ell 1 = w.letter one := by rw [← ho, ell_val]
  have ep : w.ell p.val = w.letter p := ell_val p
  have hmix : ∃ t, 1 < t ∧ t ≤ p.val ∧ w.ell t ≠ w.ell 1 := by
    obtain ⟨i, a, b, c⟩ := h.exists_ne
    have := Fin.lt_def.1 a
    exact ⟨i.val, by omega, Fin.le_def.1 b, by rw [ell_val, e1]; exact c⟩
  have hS : ¬ w.Removed (w.S one) := (isTet_iff h _).1 (.inr (.inl ⟨one, le_rfl, h.one_lt, rfl⟩))
  obtain ⟨t, ht⟩ := exists_numbering (w := w) ⟨w.S one, hS⟩
  -- The tetrahedra in the glued space.
  have T : RowTable w.ell p.val fun i r => Glue.pt w.tetGlue (R := ℝ) (c := 2) (t i r) :=
    (rowTable_iff_fits h _).2 (fits_of_respects h ht fun x k y σ e q hq =>
      Quot.sound (Relation.EqvGen.rel _ _ (.mk e hq)))
  obtain ⟨W, F, h0, h1, hr⟩ := T.exists_respects hmix
  -- The flip `k` is the corner `k % 3` of the crossing `k / 3 + 1`.
  let N := 3 * (p.val - 1) - 1
  have num : ∀ k < N, ∃ (i : Fin (n + 1)), i.val = (k + 2) / 3 + 1 ∧
      ¬ w.Removed (w.rowCorner i (Fin.ofNat 3 (k + 2))) := by
    intro k hk
    have hk : k < 3 * (p.val - 1) - 1 := hk
    refine ⟨⟨(k + 2) / 3 + 1, by omega⟩, rfl, (isTet_iff h _).1 ((isTet_rowCorner h).2 ?_)⟩
    change 2 ≤ 3 * ((k + 2) / 3 + 1 - 1) + (k + 2) % 3 ∧ 1 ≤ (k + 2) / 3 + 1 ∧
      3 * ((k + 2) / 3 + 1 - 1) + (k + 2) % 3 ≤ 3 * (p.val - 1)
    omega
  have hN : N + 2 = 3 * (p.val - 1) + 1 := by change 3 * (p.val - 1) - 1 + 2 = _; omega
  let m : ℕ → {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} := fun k =>
    t ((k + 2) / 3 + 1) (Fin.ofNat 3 (k + 2))
  have hm : ∀ k < N, ∀ i : Fin (n + 1), i.val = (k + 2) / 3 + 1 →
      (m k).1 = w.rowCorner i (Fin.ofNat 3 (k + 2)) := by
    intro k hk i hi
    obtain ⟨j, hj, hj'⟩ := num k hk
    obtain rfl : i = j := Fin.ext (hi.trans hj.symm)
    change (t ((k + 2) / 3 + 1) _).1 = _
    rw [← hi]
    exact ht i _ hj'
  let α : ℕ → Equiv.Perm (Fin 4) := fun k =>
    SimplexGluing.cornerPerm (w.ell ((k + 2) / 3 + 1)) (Fin.ofNat 3 (k + 2))
  have hsurf : (Glue.rowE w.ell 2).IsSurf := by
    obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, -⟩ := Glue.chain_block (w.ell 1)
    have s1 := a3 ▸ Glue.chain_isSurf.flip a1 a2
    have s2 := (s1.relab _).flip b1 b2
    rw [b3] at s2
    exact s2
  -- Every triangle is flipped away: two by the first flip, two by the first one after a change of the letter.
  have hused : ∀ s, ∃ k < N, s = Glue.rowF w.ell (k + 2) ∨ s = Glue.rowG w.ell (k + 2) := by
    intro s
    have key : ∀ (b b' : Bool) (s : Fin 4), b' ≠ b → (s = Glue.blockF b 2 ∨ s = Glue.blockG b 2) ∨
      s = Glue.blockF b' 0 ∨ s = Glue.blockG b' 0 := by decide
    obtain ⟨j, j1, j2, j3⟩ := hmix
    have hd := fun k r => row_data (R := ℝ) (ℓ := w.ell) (u := fun _ _ _ => ()) k r
    rcases key (w.ell 1) (w.ell j) s j3 with hs | hs
    · refine ⟨0, by omega, ?_⟩
      have := hd 0 2
      rw [show 0 + 2 = 3 * 0 + (2 : Fin 3).val from rfl, this.1, this.2.1]
      exact hs
    · refine ⟨3 * (j - 1) - 2, by omega, ?_⟩
      have := hd (j - 1) 0
      rw [show 3 * (j - 1) - 2 + 2 = 3 * (j - 1) + (0 : Fin 3).val by change _ = 3 * (j - 1) + 0; omega,
        this.1, this.2.1, show j - 1 + 1 = j by omega]
      exact hs
  have hinj : ∀ k < N, ∀ k' < N, m k = m k' → k = k' := by
    intro k hk k' hk' e
    obtain ⟨i, hi, -⟩ := num k hk
    obtain ⟨i', hi', -⟩ := num k' hk'
    have e := congrArg Subtype.val e
    rw [hm k hk i hi, hm k' hk' i' hi'] at e
    obtain ⟨rfl, e2⟩ := rowCorner_inj e
    have e : (Fin.ofNat 3 (k + 2)).val = (Fin.ofNat 3 (k' + 2)).val := congrArg Fin.val e2
    change (k + 2) % 3 = (k' + 2) % 3 at e
    omega
  have hsurj : ∀ x, ∃ k < N, m k = x := by
    intro x
    have hx := (isTet_iff h x.1).2 x.2
    obtain ⟨i, r, e⟩ : ∃ i r, x.1 = w.rowCorner i r := by
      rcases hx with ⟨i, -, -, e⟩ | ⟨i, -, -, e⟩ | ⟨i, -, -, e⟩
      · exact ⟨i, 0, e⟩
      · exact ⟨i, 2, e⟩
      · exact ⟨i, 1, e⟩
    rw [e] at hx
    obtain ⟨a, b, c⟩ := (isTet_rowCorner h).1 hx
    have hr := r.isLt
    have hk : 3 * (i.val - 1) + r.val - 2 < N := by omega
    refine ⟨_, hk, Subtype.ext ?_⟩
    rw [hm _ hk i (by omega), e]
    exact congrArg _ (Fin.ext (by
      change (3 * (i.val - 1) + r.val - 2 + 2) % 3 = r.val; omega))
  -- Nothing else is glued.
  have hG : ∀ (Y : Type) (u' : ℕ → Point (Fin 4) ℝ 2 → Y) (W' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Y),
      (∀ k < N, FlipMaps (Glue.rowF w.ell (k + 2)) (Glue.rowG w.ell (k + 2)) (u' k)
        (fun s a => W' k s (a.map (Glue.rowρ w.ell (k + 2) s))) (W' (k + 1))) →
      (∀ s a, W' 0 s a = W' 0 (foldφ₀ (w.letter one) s) (a.map (foldτ₀ (w.letter one) s))) →
      (∀ s a, W' N s a = W' N (foldφ₁ (w.letter p) s) (a.map (foldτ₁ (w.letter p) s))) →
      ∀ i < N, ∀ j < N, ∀ k σ, w.tetGlue (m i) k (m j) σ → ∀ q : Point (Fin 4) ℝ 2, q.coord k = 0 →
        u' i (q.map (α i)⁻¹) = u' j ((q.map σ).map (α j)⁻¹) := by
    intro Y u' W' F' g0 g1 i hi j hj k σ e q hq
    let v : ℕ → Fin 3 → Point (Fin 4) ℝ 2 → Y := fun i r q =>
      u' (3 * (i - 1) + r.val - 2) (q.map (SimplexGluing.cornerPerm (w.ell i) r)⁻¹)
    have hk : ∀ k, 3 * ((k + 2) / 3 + 1 - 1) + (k + 2) % 3 - 2 = k := fun k => by omega
    have hv : ∀ k q, v ((k + 2) / 3 + 1) (Fin.ofNat 3 (k + 2)) q = u' k (q.map (α k)⁻¹) := fun k q =>
      congrArg (fun k' => u' k' (q.map (α k)⁻¹)) (hk k)
    have hU : ∀ k, rowU w.ell v (k + 2) = u' k := fun k => funext fun q => (hv k _).trans
      (congrArg (u' k) (Point.ext (funext fun i => congrArg q.coord ((α k).symm_apply_apply i))))
    let W'' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Y := fun k => W' (k - 2)
    have F'' : ∀ k, 2 ≤ k → k ≤ 3 * (p.val - 1) →
        FlipMaps (Glue.rowF w.ell k) (Glue.rowG w.ell k) (rowU w.ell v k) (rowNu w.ell W'' k)
          (W'' (k + 1)) := by
      intro k hk hkP
      obtain ⟨k, rfl⟩ : ∃ k', k = k' + 2 := ⟨k - 2, by omega⟩
      rw [hU]
      exact F' k (by omega)
    have T' : RowTable w.ell p.val v := ((rowTable_iff hmix (W := W'')
      (fun k a b => ⟨(F'' k a b).top_f, (F'' k a b).top_g, (F'' k a b).other⟩)
      (F'' 2 le_rfl (by omega))).2 ⟨fun k a b => F'' k (by omega) b, by rw [e1]; exact g0, by
        change ∀ s a, W' (3 * (p.val - 1) + 1 - 2) s a = W' (3 * (p.val - 1) + 1 - 2) _ _
        rw [show 3 * (p.val - 1) + 1 - 2 = N by omega, ep]; exact g1⟩).1
    obtain ⟨i', a, -⟩ := num i hi
    obtain ⟨j', b, -⟩ := num j hj
    have := ((rowTable_iff_fits h v).1 T').respects h (hm i hi i' a) (hm j hj j' b) e hq
    rw [a, b, hv, hv] at this
    exact this
  obtain ⟨H, μ, e, c1, c2, c3, c4, c5, c6, c7, -, -, M, Q, M0, MN, hM, hQ⟩ := SimplexGluing.exists_folded (G := w.tetGlue) N
    (E := fun k => Glue.rowE w.ell (k + 2)) hsurf (ρ := fun k => Glue.rowρ w.ell (k + 2))
    (f := fun k => Glue.rowF w.ell (k + 2)) (g := fun k => Glue.rowG w.ell (k + 2))
    (fun k _ => (Glue.row_flip w.ell (k + 2)).1) (fun k _ => (Glue.row_flip w.ell (k + 2)).2.1)
    (fun k _ => (Glue.row_flip w.ell (k + 2)).2.2)
    hused
    (n := m) (α := α) hinj hsurj (W := fun k => W (k + 2))
    (fun k hk => F (k + 2) (by omega) (by have : k < N := hk; omega))
    (by
      change Respects ℝ (Glue.rowE w.ell (N + 2)) (W (N + 2))
      rw [hN]; exact hr _ (by omega) le_rfl)
    (φ₀ := foldφ₀ (w.letter one)) (τ₀ := foldτ₀ (w.letter one)) (φ₁ := foldφ₁ (w.letter p))
    (τ₁ := foldτ₁ (w.letter p)) (by rw [← e1]; exact h0)
    (by
      change ∀ s a, W (N + 2) s a = W (N + 2) _ _
      rw [hN, ← ep]; exact h1) hG
  refine ⟨H, μ, e, c1, c2, c3, ?_, c5, c6, c7, fun k => M (k - 2), fun k => Q (k - 2), M0, ?_, ?_⟩
  · rw [← hN]; exact c4
  · dsimp only
    rw [← hN]; exact MN
  · intro k hk hkP
    obtain ⟨k, rfl⟩ : ∃ k', k = k' + 2 := ⟨k - 2, by omega⟩
    exact ⟨hM k (by omega), hQ k (by omega)⟩

end Word

end QOU.Core.OctahedralGluing
