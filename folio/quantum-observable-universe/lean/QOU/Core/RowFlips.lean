import QOU.Core.RowNames

/-!
# QOU.Core.RowFlips — when the tetrahedra of a row of crossings fit onto the row of surfaces

The tetrahedra `u i 0`, `u i 1`, `u i 2` (north, inner, south) of the crossings `i = 1, …, P` are glued on by the
flips `k` of `Glue.row_flip`, from the south tetrahedron of the first crossing, `k = 2`, to the north one of the
last, `k = 3 (P - 1)`. `W k` is the map on the four triangles before the flip `k`.

* `row_names`: which faces the four triangles between two crossings are.
* `row_need_iff`: the tetrahedra fit onto the surfaces exactly when their faces are glued as in the table of a
  2-bridge word.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}

/-- A map on a face of a tetrahedron, as a map on the triangle. -/
def onFace (v : Point (Fin 4) R 2 → Y) (σ : Equiv.Perm (Fin 4)) (a : Point (Fin 3) R 2) : Y :=
  v ((face a).map σ)

/-- The triangles before the flip `k`, with their vertices renamed. -/
def rowNu (ℓ : ℕ → Bool) (W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y) (k : ℕ) (s : Fin 4)
    (a : Point (Fin 3) R 2) : Y := W k s (a.map (Glue.rowρ ℓ k s))

/-- The tetrahedron of the flip `k`. -/
def rowU (ℓ : ℕ → Bool) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y) (k : ℕ) (p : Point (Fin 4) R 2) : Y :=
  u (k / 3 + 1) (Fin.ofNat 3 k) (p.map (cornerPerm (ℓ (k / 3 + 1)) (Fin.ofNat 3 k)))

variable {ℓ : ℕ → Bool} {P : ℕ} {u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y}
  {W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y}

omit [IsStrictOrderedRing R] in
/-- The flips of the crossing `m + 1`. -/
theorem row_data (m : ℕ) (r : Fin 3) : Glue.rowF ℓ (3 * m + r.val) = Glue.blockF (ℓ (m + 1)) r ∧
    Glue.rowG ℓ (3 * m + r.val) = Glue.blockG (ℓ (m + 1)) r ∧
    rowU ℓ u (3 * m + r.val) = (fun p => u (m + 1) r (p.map (cornerPerm (ℓ (m + 1)) r))) ∧
    Glue.rowρ ℓ (3 * m) = Glue.blockρ (ℓ m) 2 ∧ Glue.rowρ ℓ (3 * m + 1) = Glue.blockρ (ℓ (m + 1)) 0 ∧
    Glue.rowρ ℓ (3 * m + 2) = Glue.blockρ (ℓ (m + 1)) 1 := by
  have hr := r.isLt
  have hd : (3 * m + r.val) / 3 = m := by omega
  have hf : Fin.ofNat 3 (3 * m + r.val) = r := Fin.ext (by change (3 * m + r.val) % 3 = r.val; omega)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold Glue.rowF; rw [hd, hf]
  · unfold Glue.rowG; rw [hd, hf]
  · unfold rowU; rw [hd, hf]
  · unfold Glue.rowρ; rw [if_pos (by omega), show 3 * m / 3 = m by omega]
  · unfold Glue.rowρ
    rw [if_neg (by omega), if_pos (by omega), show (3 * m + 1) / 3 = m by omega]
  · unfold Glue.rowρ
    rw [if_neg (by omega), if_neg (by omega), show (3 * m + 2) / 3 = m by omega]

/-- The two ends of the row of triangles. -/
theorem slot_not {b b' : Bool} (h : b' ≠ b) (s : Fin 4) : slot b' s = slot b (Fin.rev s) :=
  (by decide : ∀ b b' : Bool, b' ≠ b → ∀ s, slot b' s = slot b (Fin.rev s)) b b' h s

section Names

variable (hT : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
  TopMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1)))

include hT in
/-- **The four triangles after a crossing.** -/
theorem row_names {m : ℕ} (hm : 1 ≤ m) (hP : m < P) :
    rowNu ℓ W (3 * m) (slot (ℓ m) 0) = onFace (u m 2) permT₁ ∧
    rowNu ℓ W (3 * m) (slot (ℓ m) 1) = onFace (u m 2) permT₀ ∧
    (2 ≤ m → rowNu ℓ W (3 * m) (slot (ℓ m) 2) = onFace (u m 1) permT₀ ∧
      rowNu ℓ W (3 * m) (slot (ℓ m) 3) = rowNu ℓ W (3 * (m - 1)) (slot (ℓ m) 3)) := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  obtain ⟨-, -, -, h3, -, h2⟩ := row_data (ℓ := ℓ) (u := u) (n + 1) 0
  have t₂ := hT (3 * n + 2) (by omega) (by omega)
  obtain ⟨f2, g2, u2, -, -, r2⟩ := row_data (ℓ := ℓ) (u := u) n 2
  have eν : ∀ k, rowNu ℓ W k = fun s a => W k s (a.map (Glue.rowρ ℓ k s)) := fun _ => rfl
  rw [show 3 * n + 2 = 3 * n + (2 : Fin 3).val from rfl, f2, g2, u2, eν,
    show 3 * n + (2 : Fin 3).val = 3 * n + 2 from rfl, r2] at t₂
  rw [eν, h3]
  -- The south tetrahedron is glued on last.
  have hS : ∀ a, W (3 * (n + 1)) (slot (ℓ (n + 1)) 0) (a.map (Glue.blockρ (ℓ (n + 1)) 2
        (slot (ℓ (n + 1)) 0))) = onFace (u (n + 1) 2) permT₁ a ∧
      W (3 * (n + 1)) (slot (ℓ (n + 1)) 1) (a.map (Glue.blockρ (ℓ (n + 1)) 2
        (slot (ℓ (n + 1)) 1))) = onFace (u (n + 1) 2) permT₀ a := by
    intro a
    revert t₂
    generalize ℓ (n + 1) = b
    intro t₂
    cases b
    · constructor
      · refine (t₂.top_g _).trans (congrArg (u _ _) (Point.ext (funext fun i => ?_)))
        fin_cases i <;> rfl
      · refine (t₂.top_f _).trans (congrArg (u _ _) (Point.ext (funext fun i => ?_)))
        fin_cases i <;> rfl
    · constructor
      · refine (t₂.top_f _).trans (congrArg (u _ _) (Point.ext (funext fun i => ?_)))
        fin_cases i <;> rfl
      · refine (t₂.top_g _).trans (congrArg (u _ _) (Point.ext (funext fun i => ?_)))
        fin_cases i <;> rfl
  refine ⟨funext fun a => (hS a).1, funext fun a => (hS a).2, fun hn => ?_⟩
  have t₀ := hT (3 * n) (by omega) (by omega)
  have t₁ := hT (3 * n + 1) (by omega) (by omega)
  obtain ⟨f0, g0, u0, -, r1, -⟩ := row_data (ℓ := ℓ) (u := u) n 0
  obtain ⟨f1, g1, u1, -, -, -⟩ := row_data (ℓ := ℓ) (u := u) n 1
  rw [show 3 * n = 3 * n + (0 : Fin 3).val from rfl, f0, g0, u0] at t₀
  rw [show 3 * n + 1 = 3 * n + (1 : Fin 3).val from rfl, f1, g1, u1, eν,
    show 3 * n + (1 : Fin 3).val = 3 * n + 1 from rfl, r1] at t₁
  exact ⟨funext fun a => (row_top t₀ t₁ t₂ a).2.2.1, funext fun a => (row_top t₀ t₁ t₂ a).2.2.2⟩

include hT in
/-- **The triangle at an end** is the outer face of the last crossing with that letter, or the triangle that was
there from the start. -/
theorem row_end {m : ℕ} (hm : 1 ≤ m) (hP : m < P) (b : Bool) :
    (∃ j, 1 ≤ j ∧ j ≤ m ∧ ℓ j = b ∧ (∀ i, j < i → i ≤ m → ℓ i ≠ b) ∧
      rowNu ℓ W (3 * m) (slot b 0) = onFace (u j 2) permT₁) ∨
    (∀ j, 1 ≤ j → j ≤ m → ℓ j ≠ b) ∧
      rowNu ℓ W (3 * m) (slot b 0) = rowNu ℓ W (3 * 1) (slot (ℓ 1) 3) := by
  induction m, hm using Nat.le_induction with
  | base =>
    by_cases hb : ℓ 1 = b
    · exact .inl ⟨1, le_rfl, le_rfl, hb, fun i h1 h2 => by omega, hb ▸ (row_names hT le_rfl hP).1⟩
    · refine .inr ⟨fun j h1 h2 => (by omega : j = 1) ▸ hb, ?_⟩
      rw [slot_not (Ne.symm hb)]; rfl
  | succ m hm ih =>
    by_cases hb : ℓ (m + 1) = b
    · exact .inl ⟨m + 1, by omega, le_rfl, hb, fun i h1 h2 => by omega,
        hb ▸ (row_names hT (by omega) hP).1⟩
    · have e : rowNu ℓ W (3 * (m + 1)) (slot b 0) = rowNu ℓ W (3 * m) (slot b 0) := by
        have := ((row_names hT (by omega) hP).2.2 (by omega)).2
        rw [slot_not (Ne.symm hb)]; exact this
      rw [e]
      have hi : ∀ i, i ≤ m + 1 → i ≤ m ∨ i = m + 1 := fun i h => by omega
      rcases ih (by omega) with ⟨j, h1, h2, h3, h4, h5⟩ | ⟨h1, h2⟩
      · exact .inl ⟨j, h1, by omega, h3, fun i a c => (hi i c).elim (h4 i a) (· ▸ hb), h5⟩
      · exact .inr ⟨fun j a c => (hi j c).elim (h1 j a) (· ▸ hb), h2⟩

/-- **The three pairings inside a crossing.** -/
def Inside (b : Bool) (uN uI uS : Point (Fin 4) R 2 → Y) : Prop :=
  (∀ x : Point (Fin 4) R 2, x.coord (if b then 2 else 3) = 0 → uN x = uI (x.map (Equiv.swap 2 3))) ∧
  (∀ x : Point (Fin 4) R 2, x.coord (if b then 3 else 2) = 0 → uN x = uS (x.map (Equiv.swap 2 3))) ∧
  ∀ x : Point (Fin 4) R 2, x.coord (if b then 2 else 3) = 0 → uI x = uS (x.map (Equiv.swap 2 3))

include hT in
/-- What the tetrahedra after the first one need. -/
theorem row_need (hP : 2 ≤ P) :
    (∀ k, 3 ≤ k → k ≤ 3 * (P - 1) →
      FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1))) ↔
    ∀ m, 1 ≤ m → m < P →
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 0) = onFace (u (m + 1) 0) permT₀ ∧
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 1) = onFace (u (m + 1) 0) permT₁ ∧
      (m + 1 < P → rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 2) = onFace (u (m + 1) 1) permT₁ ∧
        Inside (ℓ (m + 1)) (u (m + 1) 0) (u (m + 1) 1) (u (m + 1) 2)) := by
  have eν : ∀ k, rowNu ℓ W k = fun s a => W k s (a.map (Glue.rowρ ℓ k s)) := fun _ => rfl
  -- The flips of one crossing.
  have full : ∀ m, 1 ≤ m → m + 1 < P →
      ((∀ r : Fin 3, FlipMaps (Glue.rowF ℓ (3 * m + r.val)) (Glue.rowG ℓ (3 * m + r.val))
        (rowU ℓ u (3 * m + r.val)) (rowNu ℓ W (3 * m + r.val)) (W (3 * m + r.val + 1))) ↔
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 0) = onFace (u (m + 1) 0) permT₀ ∧
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 1) = onFace (u (m + 1) 0) permT₁ ∧
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 2) = onFace (u (m + 1) 1) permT₁ ∧
        Inside (ℓ (m + 1)) (u (m + 1) 0) (u (m + 1) 1) (u (m + 1) 2)) := by
    intro m hm hmP
    have t₀ := hT (3 * m + (0 : Fin 3).val) (by omega) (by change 3 * m + 0 ≤ _; omega)
    have t₁ := hT (3 * m + (1 : Fin 3).val) (by omega) (by change 3 * m + 1 ≤ _; omega)
    have t₂ := hT (3 * m + (2 : Fin 3).val) (by omega) (by change 3 * m + 2 ≤ _; omega)
    obtain ⟨f0, g0, u0, -, r1, r2⟩ := row_data (ℓ := ℓ) (u := u) m 0
    obtain ⟨f1, g1, u1, -, -, -⟩ := row_data (ℓ := ℓ) (u := u) m 1
    obtain ⟨f2, g2, u2, -, -, -⟩ := row_data (ℓ := ℓ) (u := u) m 2
    have n1 : rowNu ℓ W (3 * m + (1 : Fin 3).val) =
        fun s a => W (3 * m + 1) s (a.map (Glue.blockρ (ℓ (m + 1)) 0 s)) := by
      rw [eν]
      change (fun (s : Fin 4) (a : Point (Fin 3) R 2) =>
        W (3 * m + 1) s (a.map (Glue.rowρ ℓ (3 * m + 1) s))) = _
      rw [r1]
    have n2 : rowNu ℓ W (3 * m + (2 : Fin 3).val) =
        fun s a => W (3 * m + 2) s (a.map (Glue.blockρ (ℓ (m + 1)) 1 s)) := by
      rw [eν]
      change (fun (s : Fin 4) (a : Point (Fin 3) R 2) =>
        W (3 * m + 2) s (a.map (Glue.rowρ ℓ (3 * m + 2) s))) = _
      rw [r2]
    rw [f0, g0, u0] at t₀
    rw [f1, g1, u1, n1] at t₁
    rw [f2, g2, u2, n2] at t₂
    have key := row_bottom t₀ t₁ t₂
    constructor
    · intro h
      have h0 := h 0
      have h1 := h 1
      have h2 := h 2
      rw [f0, g0, u0] at h0
      rw [f1, g1, u1, n1] at h1
      rw [f2, g2, u2, n2] at h2
      obtain ⟨e1, e2, e3, e4⟩ := key.1 ⟨h0, h1, h2⟩
      exact ⟨funext e1, funext e2, funext e3, e4⟩
    · rintro ⟨e1, e2, e3, e4⟩
      obtain ⟨h0, h1, h2⟩ := key.2 ⟨congrFun e1, congrFun e2, congrFun e3, e4⟩
      intro r
      fin_cases r
      · change FlipMaps (Glue.rowF ℓ (3 * m + (0 : Fin 3).val)) (Glue.rowG ℓ (3 * m + (0 : Fin 3).val))
          (rowU ℓ u (3 * m + (0 : Fin 3).val)) (rowNu ℓ W (3 * m + (0 : Fin 3).val)) _
        rw [f0, g0, u0]; exact h0
      · change FlipMaps (Glue.rowF ℓ (3 * m + (1 : Fin 3).val)) (Glue.rowG ℓ (3 * m + (1 : Fin 3).val))
          (rowU ℓ u (3 * m + (1 : Fin 3).val)) (rowNu ℓ W (3 * m + (1 : Fin 3).val)) _
        rw [f1, g1, u1, n1]; exact h1
      · change FlipMaps (Glue.rowF ℓ (3 * m + (2 : Fin 3).val)) (Glue.rowG ℓ (3 * m + (2 : Fin 3).val))
          (rowU ℓ u (3 * m + (2 : Fin 3).val)) (rowNu ℓ W (3 * m + (2 : Fin 3).val)) _
        rw [f2, g2, u2, n2]; exact h2
  -- The first flip of a crossing.
  have north : ∀ m, 1 ≤ m → m < P →
      (FlipMaps (Glue.rowF ℓ (3 * m)) (Glue.rowG ℓ (3 * m)) (rowU ℓ u (3 * m)) (rowNu ℓ W (3 * m))
        (W (3 * m + 1)) ↔
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 0) = onFace (u (m + 1) 0) permT₀ ∧
      rowNu ℓ W (3 * m) (slot (ℓ (m + 1)) 1) = onFace (u (m + 1) 0) permT₁) := by
    intro m hm hmP
    have t₀ := hT (3 * m + (0 : Fin 3).val) (by omega) (by change 3 * m + 0 ≤ _; omega)
    obtain ⟨f0, g0, u0, -, -, -⟩ := row_data (ℓ := ℓ) (u := u) m 0
    rw [show 3 * m = 3 * m + (0 : Fin 3).val from rfl]
    rw [f0, g0, u0] at t₀ ⊢
    have hs : ∀ b, Glue.blockF b 0 = slot b 0 ∧ Glue.blockG b 0 = slot b 1 := by decide
    have hB : ∀ a : Point (Fin 3) R 2, ((face a).map permB₂).map permT₀ = (face a).map permT₁ :=
      fun a => Point.ext (funext fun i => by fin_cases i <;> rfl)
    constructor
    · intro h
      refine ⟨funext fun a => ?_, funext fun a => ?_⟩
      · rw [← (hs _).1]; exact h.bot_f a
      · rw [← (hs _).2]; exact (h.bot_g a).trans (congrArg (u _ _) (hB a))
    · rintro ⟨e1, e2⟩
      refine ⟨fun a => ?_, fun a => ?_, t₀.top_f, t₀.top_g, t₀.other⟩
      · rw [(hs _).1]; exact congrFun e1 a
      · rw [(hs _).2]; exact (congrFun e2 a).trans (congrArg (u _ _) (hB a).symm)
  constructor
  · intro h m hm hmP
    have h0 := (north m hm hmP).1 (h _ (by omega) (by omega))
    exact ⟨h0.1, h0.2, fun hm' => ((full m hm hm').1 fun r => by
      have := r.isLt; exact h _ (by omega) (by omega)).2.2⟩
  · intro h k hk hkP
    obtain ⟨m, r, rfl⟩ : ∃ (m : ℕ) (r : Fin 3), k = 3 * m + r.val :=
      ⟨k / 3, ⟨k % 3, Nat.mod_lt _ (by decide)⟩, (Nat.div_add_mod k 3).symm⟩
    have := r.isLt
    obtain ⟨h0, h1, h2⟩ := h m (by omega) (by omega)
    by_cases hm : m + 1 < P
    · exact (full m (by omega) hm).2 ⟨h0, h1, h2 hm⟩ r
    · obtain rfl : r = 0 := Fin.ext (by change r.val = 0; omega)
      exact (north m (by omega) (by omega)).2 ⟨h0, h1⟩

end Names

end QOU.Core.SimplexGluing
