import QOU.Core.RowTable
import QOU.Core.TwoBridgeSpaceGlue

/-!
# QOU.Core.WordRow — the collapsed triangulation of a 2-bridge word as a row of crossings

* `Word.rowTable_iff_fits`: maps on the tetrahedra of the collapsed triangulation of a 2-bridge word that agree
  on glued faces are the same as maps with the face pairings `RowTable` of a row of crossings.
* `Word.fits_of_respects`, `Word.Fits.respects`: `Fits` says that the maps respect the gluing `Word.tetGlue`.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing SimplexGluing.Point Diagram

namespace Word

variable {n : ℕ} (w : Word n) {one p : Fin (n + 1)}
  {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}

/-- The letters, numbered by the natural numbers. -/
def ell (i : ℕ) : Bool := w.letter (Fin.ofNat (n + 1) i)

/-- The north, the inner and the south corner of a crossing. -/
def rowCorner (i : Fin (n + 1)) (r : Fin 3) : Fin (n + 1) × Fin 4 := ![w.N i, w.I i, w.S i] r

variable {w}

theorem ofNat_val (i : Fin (n + 1)) : Fin.ofNat (n + 1) i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)

theorem ell_val (i : Fin (n + 1)) : w.ell i.val = w.letter i := by
  unfold ell; rw [ofNat_val]

theorem rowCorner_inj {i j : Fin (n + 1)} {r r' : Fin 3} (h : w.rowCorner i r = w.rowCorner j r') :
    i = j ∧ r = r' := by
  have e : ∀ (i : Fin (n + 1)) (r : Fin 3), w.rowCorner i r = (i, ![north (w.letter i), inner (w.letter i),
      south (w.letter i)] r) := fun i r => by fin_cases r <;> rfl
  rw [e, e] at h
  obtain ⟨rfl, h2⟩ := Prod.mk.inj h
  exact ⟨rfl, (by decide : ∀ (b : Bool) (r r' : Fin 3), ![north b, inner b, south b] r =
    ![north b, inner b, south b] r' → r = r') _ _ _ h2⟩

/-- Maps on the tetrahedra that agree on the faces glued in the table. -/
def Fits (w : Word n) (one p : Fin (n + 1)) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y) : Prop :=
  ∀ (i : Fin (n + 1)) (r : Fin 3) (j : Fin (n + 1)) (r' : Fin 3) (f g : Fin 4) (σ : Fin 4 → Fin 4),
    w.Table one p (w.rowCorner i r) f (w.rowCorner j r') g σ → ∀ x y : Point (Fin 4) R 2, x.coord f = 0 →
      (∀ m, y.coord (σ m) = x.coord m) → u i r x = u j r' y

/-- A pairing of two faces, seen on the triangle. -/
theorem face_iff {v v' : Point (Fin 4) R 2 → Y} {f : Fin 4} {σ : Fin 4 → Fin 4} (hσ : Function.Surjective σ)
    (π : Equiv.Perm (Fin 4)) (t : Point (Fin 3) R 2 → Point (Fin 4) R 2) (hπ : π 3 = f)
    (ht : ∀ a m, (t a).coord (σ m) = ((face a).map π).coord m) :
    (∀ a, v ((face a).map π) = v' (t a)) ↔
      ∀ x y : Point (Fin 4) R 2, x.coord f = 0 → (∀ m, y.coord (σ m) = x.coord m) → v x = v' y := by
  constructor
  · intro h x y hx hy
    obtain ⟨a, rfl⟩ := exists_face_map π x (hπ ▸ hx)
    rw [h a]
    refine congrArg v' (Point.ext (funext fun i => ?_))
    obtain ⟨m, rfl⟩ := hσ i
    rw [ht, hy]
  · intro h a
    exact h _ _ (by rw [← hπ, map_coord]; rfl) (ht a)

/-- **The face pairings of the word are those of a row of crossings.** -/
theorem rowTable_iff_fits (h : w.Mixed one p) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y) :
    RowTable w.ell p.val u ↔ w.Fits one p u := by
  have ho := h.one_val
  have hop := Fin.lt_def.1 h.one_lt
  have hpn := h.p_val
  have e1 : w.ell 1 = w.letter one := by rw [← ho, ell_val]
  -- The ways in which two faces are glued, seen on the triangle.
  have hs : ∀ (v v' : Point (Fin 4) R 2 → Y),
      (onFace v permT₀ = onFace v' permT₁ ↔ ∀ x y : Point (Fin 4) R 2, x.coord 0 = 0 →
        (∀ m, y.coord ((![1, 0, 2, 3] : Fin 4 → Fin 4) m) = x.coord m) → v x = v' y) ∧
      (onFace v permT₁ = onFace v' permT₀ ↔ ∀ x y : Point (Fin 4) R 2, x.coord 1 = 0 →
        (∀ m, y.coord ((![1, 0, 2, 3] : Fin 4 → Fin 4) m) = x.coord m) → v x = v' y) := fun v v' =>
    ⟨funext_iff.trans (face_iff (by decide) permT₀ _ rfl fun a m => by fin_cases m <;> rfl),
      funext_iff.trans (face_iff (by decide) permT₁ _ rfl fun a m => by fin_cases m <;> rfl)⟩
  have hin : ∀ (b : Bool) (v v' v'' : Point (Fin 4) R 2 → Y), Inside b v v' v'' ↔
      (∀ x y : Point (Fin 4) R 2, x.coord (fa b) = 0 →
        (∀ m, y.coord ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = x.coord m) → v x = v' y) ∧
      (∀ x y : Point (Fin 4) R 2, x.coord (fb b) = 0 →
        (∀ m, y.coord ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = x.coord m) → v x = v'' y) ∧
      ∀ x y : Point (Fin 4) R 2, x.coord (fa b) = 0 →
        (∀ m, y.coord ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = x.coord m) → v' x = v'' y := by
    intro b v v' v''
    have key : ∀ (f : Fin 4) (v v' : Point (Fin 4) R 2 → Y),
        (∀ x : Point (Fin 4) R 2, x.coord f = 0 → v x = v' (x.map (Equiv.swap 2 3))) ↔
        ∀ x y : Point (Fin 4) R 2, x.coord f = 0 →
          (∀ m, y.coord ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = x.coord m) → v x = v' y := by
      intro f v v'
      refine ⟨fun h x y hx hy => (h x hx).trans (congrArg v' (Point.ext (funext fun i => ?_))),
        fun h x hx => h x _ hx fun m => by fin_cases m <;> rfl⟩
      fin_cases i
      · exact (hy 0).symm
      · exact (hy 1).symm
      · exact (hy 3).symm
      · exact (hy 2).symm
    exact and_congr (key _ _ _) (and_congr (key _ _ _) (key _ _ _))
  have hf1 : ∀ (b : Bool) (v v' : Point (Fin 4) R 2 → Y),
      (∀ a, onFace v (cornerPerm b 2 * permB₂) a = onFace v' permT₁ (a.map (permFirst b))) ↔
      ∀ x y : Point (Fin 4) R 2, x.coord (fb b) = 0 →
        (∀ m, y.coord (permFirstInner b m) = x.coord m) → v x = v' y := by
    intro b v v'
    cases b <;> exact face_iff (by decide) _ (fun a => (face (a.map (permFirst _))).map permT₁) (by decide)
      fun a m => by fin_cases m <;> rfl
  have hf2 : ∀ (b : Bool) (v v' : Point (Fin 4) R 2 → Y),
      (∀ a, onFace v (cornerPerm b 2) a = onFace v' permT₀ (a.map (permFirst b))) ↔
      ∀ x y : Point (Fin 4) R 2, x.coord (fa b) = 0 →
        (∀ m, y.coord (permFirstOuter b m) = x.coord m) → v x = v' y := by
    intro b v v'
    cases b <;> exact face_iff (by decide) _ (fun a => (face (a.map (permFirst _))).map permT₀) (by decide)
      fun a m => by fin_cases m <;> rfl
  have hl1 : ∀ (b : Bool) (v v' : Point (Fin 4) R 2 → Y),
      (∀ a, onFace v (permT₀ * if b then permT₀ else permT₁) a = onFace v' permT₀ (a.map (permLast b))) ↔
      ∀ x y : Point (Fin 4) R 2, x.coord (fa b) = 0 →
        (∀ m, y.coord (permLastInner b m) = x.coord m) → v x = v' y := by
    intro b v v'
    cases b <;> exact face_iff (by decide) _ (fun a => (face (a.map (permLast _))).map permT₀) (by decide)
      fun a m => by fin_cases m <;> rfl
  have hl2 : ∀ (b : Bool) (v v' : Point (Fin 4) R 2 → Y),
      (∀ a, onFace v (permT₀ * if b then permT₁ else permT₀) a = onFace v' permT₁ (a.map (permLast b))) ↔
      ∀ x y : Point (Fin 4) R 2, x.coord (fb b) = 0 →
        (∀ m, y.coord (permLastOuter b m) = x.coord m) → v x = v' y := by
    intro b v v'
    cases b <;> exact face_iff (by decide) _ (fun a => (face (a.map (permLast _))).map permT₁) (by decide)
      fun a m => by fin_cases m <;> rfl
  -- A crossing with its number.
  have num : ∀ i : ℕ, i ≤ p.val → ∃ i' : Fin (n + 1), i'.val = i := fun i hi => ⟨⟨i, by omega⟩, rfl⟩
  have eqv : ∀ {i j : Fin (n + 1)}, i.val = j.val → i = j := fun h => Fin.ext h
  have bne : ∀ {a b c : Bool}, a ≠ c → b ≠ c → a = b := by decide
  constructor
  · intro T i r j r' f g σ t
    have c0 : ∀ i, w.N i = w.rowCorner i 0 := fun _ => rfl
    have c1 : ∀ i, w.I i = w.rowCorner i 1 := fun _ => rfl
    have c2 : ∀ i, w.S i = w.rowCorner i 2 := fun _ => rfl
    generalize hx : w.rowCorner i r = x at t
    generalize hy : w.rowCorner j r' = y at t
    cases t with
    | @north_inner k a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c0 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have := T.inside j.val (by have := Fin.lt_def.1 a; omega) (Fin.lt_def.1 b)
      rw [ell_val] at this
      exact ((hin _ _ _ _).1 this).1
    | @south_inner k a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have := T.inside j.val (by have := Fin.lt_def.1 a; omega) (Fin.lt_def.1 b)
      rw [ell_val] at this
      have := ((hin _ _ _ _).1 this).2.2
      intro x y hx hy
      have i2 : ∀ m, (![0, 1, 3, 2] : Fin 4 → Fin 4) ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = m := by decide
      refine (this y x ?_ fun m => ?_).symm
      · rw [← (by decide : ∀ b, (![0, 1, 3, 2] : Fin 4 → Fin 4) (fb b) = fa b) (w.letter j), hy]; exact hx
      · rw [← hy, i2]
    | @north_south k a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c0 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c2 _))
      have := T.inside j.val (by have := Fin.lt_def.1 a; omega) (Fin.lt_def.1 b)
      rw [ell_val] at this
      exact ((hin _ _ _ _).1 this).2.1
    | @middle_SN k l a b c d =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c0 _))
      have := Fin.le_def.1 b; have := Fin.le_def.1 c
      have := T.middle_SN i.val (by omega) (by omega) (by rw [a, ell_val, ell_val]; exact d)
      rw [a] at this
      exact (hs _ _).1.1 this
    | @middle_SI k l a b c d =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have := Fin.le_def.1 b; have := Fin.lt_def.1 c
      have := T.middle_SI i.val (by omega) (by omega) (by rw [a, ell_val, ell_val]; exact d)
      rw [a] at this
      exact (hs _ _).1.1 this
    | @middle_II k l a b c d =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c1 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have := Fin.lt_def.1 b; have := Fin.lt_def.1 c
      have := T.middle_II i.val (by omega) (by omega) (by rw [a, ell_val, ell_val]; exact d)
      rw [a] at this
      exact (hs _ _).1.1 this
    | @middle_IN k l a b c d =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c1 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c0 _))
      have := Fin.lt_def.1 b; have := Fin.le_def.1 c
      have := T.middle_IN i.val (by omega) (by omega) (by rw [a, ell_val, ell_val]; exact d)
      rw [a] at this
      exact (hs _ _).1.1 this
    | @outer k l a b c =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c0 _))
      have := Fin.le_def.1 b; have := Fin.le_def.1 c; have := Fin.lt_def.1 a.1
      refine (hs _ _).2.1 (T.outer i.val j.val (by omega) (by omega) (by omega)
        (by rw [ell_val, ell_val]; exact a.2.1) fun m h1 h2 => ?_)
      obtain ⟨m, rfl⟩ := num m (by omega)
      rw [ell_val, ell_val]
      exact fun e => absurd (Fin.le_def.1 (a.2.2 m (Fin.lt_def.2 h1) e)) (by omega)
    | @first_inner_I l a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have e2 : j.val = 2 := by omega
      have := T.first_inner_I (by rw [← e2, ell_val, e1]; exact b)
      rw [e1] at this
      rw [ho, e2]
      exact (hf1 _ _ _).1 this
    | @first_inner_N l a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c0 _))
      have e2 : j.val = 2 := by omega
      have := T.first_inner_N (by rw [← e2, ell_val, e1]; exact b)
      rw [e1] at this
      rw [ho, e2]
      exact (hf1 _ _ _).1 this
    | @last_inner_I l a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c0 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c1 _))
      have := T.last_inner_I j.val a (by rw [ell_val, ell_val]; exact b)
      rw [ell_val] at this
      exact (hl1 _ _ _).1 this
    | @last_inner_S l a b =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c0 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c2 _))
      have := T.last_inner_S j.val a (by rw [ell_val, ell_val]; exact b)
      rw [ell_val] at this
      exact (hl1 _ _ _).1 this
    | @first_outer l a b c =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c2 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c0 _))
      obtain ⟨i₀, q1, q2, q3⟩ := h.exists_ne
      have := Fin.lt_def.1 a; have := Fin.le_def.1 (c i₀ q1 q3); have := Fin.le_def.1 q2
      have := T.first_outer j.val (by omega) (by omega) (by rw [ell_val, e1]; exact b) fun m h1 h2 => by
        obtain ⟨m, rfl⟩ := num m (by omega)
        rw [ell_val, e1]
        by_contra hc
        exact absurd (Fin.le_def.1 (c m (Fin.lt_def.2 (by omega)) hc)) (by omega)
      rw [e1] at this
      rw [ho]
      exact (hf2 _ _ _).1 this
    | last_outer =>
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hx.trans (c0 _))
      obtain ⟨rfl, rfl⟩ := rowCorner_inj (hy.trans (c2 _))
      have ht := h.turn_pos
      obtain ⟨k1, -⟩ | ⟨-, k2, k3, k4⟩ := w.before_cases (!w.letter i) i
      · exact absurd k1 ht.ne'
      have k3 : w.letter (w.turn i) = !w.letter i := k3
      have k2 := Fin.lt_def.1 k2
      have ht := Fin.lt_def.1 ht
      rw [Fin.val_zero] at ht
      have := T.last_outer (w.turn i).val (by omega) k2 (by
        rw [ell_val, ell_val, k3]; cases w.letter i <;> decide) fun m h1 h2 => by
          obtain ⟨m, rfl⟩ := num m (by omega)
          rw [ell_val, ell_val]
          exact bne (c := !w.letter i) (fun e => k4 m (Fin.lt_def.2 h1) (Fin.lt_def.2 h2) e)
            (by cases w.letter i <;> decide)
      rw [ell_val] at this
      exact (hl2 _ _ _).1 this
  · intro F
    refine ⟨fun i h1 h2 => ?_, fun i h1 h2 hl => ?_, fun i h1 h2 hl => ?_, fun i h1 h2 hl => ?_,
      fun i h1 h2 hl => ?_, fun i j h1 h2 h3 hl hb => ?_, fun hl => ?_, fun hl => ?_,
      fun t h1 h2 h3 h4 => ?_, fun i h1 hl => ?_, fun i h1 hl => ?_, fun t h1 h2 h3 h4 => ?_⟩
    · obtain ⟨i, rfl⟩ := num i (by omega)
      have a : one < i := Fin.lt_def.2 (by omega)
      have b : i < p := Fin.lt_def.2 h2
      rw [ell_val]
      refine (hin _ _ _ _).2 ⟨F i 0 i 1 _ _ _ (.north_inner a b), F i 0 i 2 _ _ _ (.north_south a b), ?_⟩
      intro x y hx hy
      have i2 : ∀ m, (![0, 1, 3, 2] : Fin 4 → Fin 4) ((![0, 1, 3, 2] : Fin 4 → Fin 4) m) = m := by decide
      refine (F i 2 i 1 _ _ _ (.south_inner a b) y x ?_ fun m => ?_).symm
      · rw [← (by decide : ∀ b, (![0, 1, 3, 2] : Fin 4 → Fin 4) (fa b) = fb b) (w.letter i), hy]; exact hx
      · rw [← hy, i2]
    · obtain ⟨j, hj⟩ := num (i + 1) (by omega)
      obtain ⟨i, rfl⟩ := num i (by omega)
      rw [← hj] at hl ⊢
      rw [ell_val, ell_val] at hl
      exact (hs _ _).1.2 (F i 2 j 0 _ _ _ (.middle_SN hj.symm (Fin.le_def.2 (by omega))
        (Fin.le_def.2 (by omega)) hl))
    · obtain ⟨j, hj⟩ := num (i + 1) (by omega)
      obtain ⟨i, rfl⟩ := num i (by omega)
      rw [← hj] at hl ⊢
      rw [ell_val, ell_val] at hl
      exact (hs _ _).1.2 (F i 2 j 1 _ _ _ (.middle_SI hj.symm (Fin.le_def.2 (by omega))
        (Fin.lt_def.2 (by omega)) hl))
    · obtain ⟨j, hj⟩ := num (i + 1) (by omega)
      obtain ⟨i, rfl⟩ := num i (by omega)
      rw [← hj] at hl ⊢
      rw [ell_val, ell_val] at hl
      exact (hs _ _).1.2 (F i 1 j 1 _ _ _ (.middle_II hj.symm (Fin.lt_def.2 (by omega))
        (Fin.lt_def.2 (by omega)) hl))
    · obtain ⟨j, hj⟩ := num (i + 1) (by omega)
      obtain ⟨i, rfl⟩ := num i (by omega)
      rw [← hj] at hl ⊢
      rw [ell_val, ell_val] at hl
      exact (hs _ _).1.2 (F i 1 j 0 _ _ _ (.middle_IN hj.symm (Fin.lt_def.2 (by omega))
        (Fin.le_def.2 (by omega)) hl))
    · obtain ⟨j, rfl⟩ := num j (by omega)
      obtain ⟨i, rfl⟩ := num i (by omega)
      rw [ell_val, ell_val] at hl
      refine (hs _ _).2.2 (F i 2 j 0 _ _ _ (.outer ⟨Fin.lt_def.2 h2, hl, fun m k1 k2 => ?_⟩
        (Fin.le_def.2 (by omega)) (Fin.le_def.2 h3)))
      by_contra hc
      exact hb m.val (Fin.lt_def.1 k1) (Fin.lt_def.1 (not_le.1 hc)) (by rw [ell_val, ell_val]; exact k2)
    · obtain ⟨j, hj⟩ := num 2 (by omega)
      rw [← hj, ell_val, e1] at hl
      rw [e1]
      have := F one 2 j 1 _ _ _ (.first_inner_I (by omega) hl)
      rw [ho, hj] at this
      exact (hf1 _ _ _).2 this
    · obtain ⟨j, hj⟩ := num 2 (by omega)
      rw [← hj, ell_val, e1] at hl
      rw [e1]
      have := F one 2 j 0 _ _ _ (.first_inner_N (by omega) hl)
      rw [ho, hj] at this
      exact (hf1 _ _ _).2 this
    · obtain ⟨t, rfl⟩ := num t h2
      rw [ell_val, e1] at h3
      rw [e1]
      have := F one 2 t 0 _ _ _ (.first_outer (Fin.lt_def.2 (by omega)) h3 fun m k1 k2 => by
        by_contra hc
        have := h4 m.val (by have := Fin.lt_def.1 k1; omega) (Fin.lt_def.1 (not_le.1 hc))
        rw [ell_val, e1] at this
        exact k2 this)
      rw [ho] at this
      exact (hf2 _ _ _).2 this
    · obtain ⟨i, rfl⟩ := num i (by omega)
      rw [ell_val, ell_val] at hl
      rw [ell_val]
      exact (hl1 _ _ _).2 (F p 0 i 1 _ _ _ (.last_inner_I h1 hl))
    · obtain ⟨i, rfl⟩ := num i (by omega)
      rw [ell_val, ell_val] at hl
      rw [ell_val]
      exact (hl1 _ _ _).2 (F p 0 i 2 _ _ _ (.last_inner_S h1 hl))
    · obtain ⟨t, rfl⟩ := num t (by omega)
      rw [ell_val, ell_val] at h3
      rw [ell_val]
      have ht : t = w.turn p := by
        obtain ⟨k1, -⟩ | ⟨-, k2, k3, k4⟩ := w.before_cases (!w.letter p) p
        · exact absurd k1 h.turn_pos.ne'
        have k3 : w.letter (w.turn p) = !w.letter p := k3
        rcases lt_trichotomy t (w.turn p) with q | q | q
        · have := h4 _ (Fin.lt_def.1 q) (Fin.lt_def.1 k2)
          rw [ell_val, ell_val, k3] at this
          exact absurd this (by cases w.letter p <;> decide)
        · exact q
        · exact absurd (Bool.eq_not.2 h3) (k4 t q (Fin.lt_def.2 h2))
      rw [ht]
      exact (hl2 _ _ _).2 (F p 0 (w.turn p) 2 _ _ _ .last_outer)

/-- The tetrahedra numbered by the crossings and the corners. -/
theorem exists_numbering (x₀ : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) :
    ∃ t : ℕ → Fin 3 → {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x},
      ∀ (i : Fin (n + 1)) (r : Fin 3), ¬ w.Removed (w.rowCorner i r) → (t i.val r).1 = w.rowCorner i r := by
  have : ∀ (i : ℕ) (r : Fin 3), ∃ x : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x},
      ¬ w.Removed (w.rowCorner (Fin.ofNat (n + 1) i) r) → x.1 = w.rowCorner (Fin.ofNat (n + 1) i) r :=
    fun i r => by
      by_cases hx : w.Removed (w.rowCorner (Fin.ofNat (n + 1) i) r)
      · exact ⟨x₀, fun h => absurd hx h⟩
      · exact ⟨⟨_, hx⟩, fun _ => rfl⟩
  choose t ht using this
  refine ⟨t, fun i r hx => ?_⟩
  have := ht i.val r
  rw [ofNat_val] at this
  exact this hx

/-- The tetrahedra of the flips. -/
theorem isTet_rowCorner {i : Fin (n + 1)} {r : Fin 3} (h : w.Mixed one p) :
    w.IsTet one p (w.rowCorner i r) ↔ 2 ≤ 3 * (i.val - 1) + r.val ∧ 1 ≤ i.val ∧
      3 * (i.val - 1) + r.val ≤ 3 * (p.val - 1) := by
  have ho := h.one_val
  have hop := Fin.lt_def.1 h.one_lt
  have hr := r.isLt
  constructor
  · rintro (⟨j, a, b, c⟩ | ⟨j, a, b, c⟩ | ⟨j, a, b, c⟩)
    · obtain ⟨rfl, rfl⟩ := rowCorner_inj (c.trans (rfl : _ = w.rowCorner j 0))
      have := Fin.lt_def.1 a; have := Fin.le_def.1 b
      change 2 ≤ 3 * (i.val - 1) + 0 ∧ _ ∧ 3 * (i.val - 1) + 0 ≤ _; omega
    · obtain ⟨rfl, rfl⟩ := rowCorner_inj (c.trans (rfl : _ = w.rowCorner j 2))
      have := Fin.le_def.1 a; have := Fin.lt_def.1 b
      change 2 ≤ 3 * (i.val - 1) + 2 ∧ _ ∧ 3 * (i.val - 1) + 2 ≤ _; omega
    · obtain ⟨rfl, rfl⟩ := rowCorner_inj (c.trans (rfl : _ = w.rowCorner j 1))
      have := Fin.lt_def.1 a; have := Fin.lt_def.1 b
      change 2 ≤ 3 * (i.val - 1) + 1 ∧ _ ∧ 3 * (i.val - 1) + 1 ≤ _; omega
  · rintro ⟨h1, h2, h3⟩
    fin_cases r
    · change 2 ≤ 3 * (i.val - 1) + 0 at h1
      change 3 * (i.val - 1) + 0 ≤ _ at h3
      exact .inl ⟨i, Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega), rfl⟩
    · change 2 ≤ 3 * (i.val - 1) + 1 at h1
      change 3 * (i.val - 1) + 1 ≤ _ at h3
      exact .inr (.inr ⟨i, Fin.lt_def.2 (by omega), Fin.lt_def.2 (by omega), rfl⟩)
    · change 3 * (i.val - 1) + 2 ≤ _ at h3
      exact .inr (.inl ⟨i, Fin.le_def.2 (by omega), Fin.lt_def.2 (by omega), rfl⟩)

omit [IsStrictOrderedRing R] in
/-- Maps on the tetrahedra that respect the triangulation fit the table. -/
theorem fits_of_respects (h : w.Mixed one p)
    {t : ℕ → Fin 3 → {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}}
    (ht : ∀ (i : Fin (n + 1)) (r : Fin 3), ¬ w.Removed (w.rowCorner i r) → (t i.val r).1 = w.rowCorner i r)
    {v : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} → Point (Fin 4) R 2 → Y}
    (hv : ∀ x k y σ, w.tetGlue x k y σ → ∀ q : Point (Fin 4) R 2, q.coord k = 0 → v x q = v y (q.map σ)) :
    w.Fits one p fun i r => v (t i r) := by
  intro i r j r' f g σ T x y hx hy
  obtain ⟨h1, h2, h3, -⟩ := T.row h
  obtain ⟨τ, -, hτ⟩ := h3.symm
  have hb : Function.Bijective σ :=
    Finite.injective_iff_bijective.1 (Function.LeftInverse.injective hτ)
  have e1 := ht i r ((isTet_iff h _).1 h1)
  have e2 := ht j r' ((isTet_iff h _).1 h2)
  have := hv (t i.val r) f (t j.val r') (Equiv.ofBijective σ hb) (by
    change w.diagram.Through cut ((t i.val r).1, f) ((t j.val r').1, σ f) σ
    rw [T.map_face, e1, e2]
    exact h3) x hx
  refine this.trans (congrArg _ (Point.ext (funext fun m => ?_)))
  obtain ⟨m, rfl⟩ := hb.2 m
  rw [hy]
  exact map_coord (Equiv.ofBijective σ hb) x m

omit [IsStrictOrderedRing R] in
/-- Maps that fit the table respect the triangulation. -/
theorem Fits.respects [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p)
    {u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y} (F : w.Fits one p u) {i j : Fin (n + 1)} {r r' : Fin 3}
    {x y : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}} (hx : x.1 = w.rowCorner i r)
    (hy : y.1 = w.rowCorner j r') {k : Fin 4} {σ : Equiv.Perm (Fin 4)} (hσ : w.tetGlue x k y σ)
    {q : Point (Fin 4) R 2} (hq : q.coord k = 0) : u i r q = u j r' (q.map σ) := by
  rcases table_of_through h x.2 y.2 hσ with T | ⟨τ, T, e⟩
  · rw [hx, hy] at T
    exact F i r j r' _ _ _ T q _ hq fun m => map_coord σ q m
  · have hk : (q.map σ).coord (σ k) = 0 := (map_coord σ q k).trans hq
    rw [hx, hy] at T
    refine (F j r' i r _ _ _ T (q.map σ) q hk fun m => ?_).symm
    exact congrArg q.coord (σ.symm_apply_eq.2 (e m).symm).symm

end Word

end QOU.Core.OctahedralGluing
