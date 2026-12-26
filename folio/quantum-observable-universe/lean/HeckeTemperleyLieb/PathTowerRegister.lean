import HeckeTemperleyLieb.PathTowerConcat

/-!
# Registers of qubits in the path model, four strands for each qubit

Let `v₁` be a neighbour of the base vertex and `v₂` another neighbour of `v₁`. The two paths
`* v₁ * v₁ *` and `* v₁ v₂ v₁ *` are the basis states of one qubit (`qb`), and the concatenations of
such paths are the basis states of a register (`code`). Two neighbouring qubits occupy a segment of
eight steps that starts at the base vertex. So a word in the seven generators of a segment, moved to
that place, acts on the register as on the segment alone (`exists_slot`).
-/

namespace QOU.PathTower

open Finset

universe u v
variable {K : Type v} [CommRing K] {V : Type u} [Fintype V] [DecidableEq V] {D : Data K V}

/-- The path with no steps. -/
def nil : P D 0 D.base := ⟨PUnit.unit, rfl⟩

section Code

variable {v₁ v₂ : V} (h₁ : D.A D.base v₁) (h₂ : D.A v₁ v₂)

/-- The two basis states of one qubit. -/
def qb : Fin 2 → P D 4 D.base
  | 0 => st D (D.symm h₁) (st D h₁ (st D (D.symm h₁) (st D h₁ nil)))
  | 1 => st D (D.symm h₁) (st D (D.symm h₂) (st D h₂ (st D h₁ nil)))

theorem qb_injective (hne : v₂ ≠ D.base) : Function.Injective (qb h₁ h₂) := by
  have h : qb h₁ h₂ 0 ≠ qb h₁ h₂ 1 := fun e =>
    st_ne h₁ (D.symm h₂) hne.symm _ _ (st_inj.1 e)
  intro a b hab
  match a, b, hab with
  | 0, 0, _ => rfl
  | 0, 1, e => exact absurd e h
  | 1, 0, e => exact absurd e.symm h
  | 1, 1, _ => rfl

/-- The basis states of a register of `m` qubits. -/
def code : ∀ m : ℕ, (Fin m → Fin 2) → P D (4 * m) D.base
  | 0, _ => nil
  | m + 1, x => app (code m fun i => x i.castSucc) (qb h₁ h₂ (x (Fin.last m)))

/-- The basis states of two qubits. -/
def code₂ (b : Fin 2 × Fin 2) : P D 8 D.base := app (qb h₁ h₂ b.1) (qb h₁ h₂ b.2)

theorem app_injective₂ {n s : ℕ} {c : V} {p p' : P D n D.base} {u u' : P D s c}
    (h : app p u = app p' u') : p = p' ∧ u = u' := by
  obtain rfl := app_left_injective h
  exact ⟨rfl, app_injective p s c h⟩

theorem code₂_injective (hne : v₂ ≠ D.base) : Function.Injective (code₂ h₁ h₂) := fun a b h => by
  obtain ⟨h3, h4⟩ := app_injective₂ (s := 4) h
  exact Prod.ext (qb_injective h₁ h₂ hne h3) (qb_injective h₁ h₂ hne h4)

theorem code_injective (hne : v₂ ≠ D.base) : ∀ m, Function.Injective (code h₁ h₂ m)
  | 0 => fun _ _ _ => funext fun i => i.elim0
  | m + 1 => fun x y h => by
    obtain ⟨h3, h4⟩ := app_injective₂ (s := 4) h
    funext i
    induction i using Fin.lastCases with
    | last => exact qb_injective h₁ h₂ hne h4
    | cast i => exact congrFun (code_injective hne m h3) i

/-- The basis states of `m + 2` qubits, on strands counted from the generators. -/
def codeS (m : ℕ) (x : Fin (m + 2) → Fin 2) : P D (4 * m + 7 + 1) D.base := code h₁ h₂ (m + 2) x

theorem codeS_injective (hne : v₂ ≠ D.base) (m : ℕ) : Function.Injective (codeS h₁ h₂ m) :=
  code_injective h₁ h₂ hne (m + 2)

theorem app_app_qb {n : ℕ} (p : P D n D.base) (u : P D 4 D.base) (b : Fin 2) :
    app (app p u) (qb h₁ h₂ b) = app p (app u (qb h₁ h₂ b)) := by
  match b with
  | 0 => rfl
  | 1 => rfl

/-- One step more to the right. -/
theorem restricts_append {n : ℕ} (b : Fin 2) (i : Fin n) :
    Restricts (fun p : P D (n + 1) D.base => app p (qb h₁ h₂ b))
      (gen (D := D) (n + 4) (Fin.castAdd 4 i)) (gen n i) := by
  match b with
  | 0 =>
    exact ((restricts_st (D.symm h₁) _).comp (restricts_st h₁ _)).comp
      ((restricts_st (D.symm h₁) _).comp (restricts_st h₁ i))
  | 1 =>
    exact ((restricts_st (D.symm h₁) _).comp (restricts_st (D.symm h₂) _)).comp
      ((restricts_st h₂ _).comp (restricts_st h₁ i))

/-- The place of the last two qubits. -/
theorem slot_last (hne : v₂ ≠ D.base) (m : ℕ) :
    ∃ (Y : Type) (_ : Fintype Y) (e : (Fin (m + 2) → Fin 2) ≃ Y × (Fin 2 × Fin 2))
      (Φ : Y → P D 8 D.base → P D (4 * m + 7 + 1) D.base) (J : Fin 7 → Fin (4 * m + 7)),
      (Function.Injective fun p : Y × P D 8 D.base => Φ p.1 p.2) ∧
      (∀ x, codeS h₁ h₂ m x = Φ (e x).1 (code₂ h₁ h₂ (e x).2)) ∧
      (∀ x, (e x).2 = (x (Fin.last m).castSucc, x (Fin.last m).succ)) ∧
      (∀ x y, (∀ k, k ≠ (Fin.last m).castSucc → k ≠ (Fin.last m).succ → x k = y k) →
        (e x).1 = (e y).1) ∧
      ∀ y j, Restricts (Φ y) (gen (D := D) (4 * m + 7) (J j)) (gen 7 j) := by
  refine ⟨Fin m → Fin 2, inferInstance,
    { toFun := fun x => (fun k => x k.castSucc.castSucc,
        (x (Fin.last m).castSucc, x (Fin.last (m + 1))))
      invFun := fun p => Fin.lastCases p.2.2 (Fin.lastCases p.2.1 p.1)
      left_inv := fun x => ?_
      right_inv := fun p => ?_ },
    fun y u => app (code h₁ h₂ m y) u, Fin.natAdd (4 * m), ?_, ?_, ?_, ?_, ?_⟩
  · funext k
    induction k using Fin.lastCases with
    | last => simp
    | cast k =>
      induction k using Fin.lastCases with
      | last => simp
      | cast k => simp
  · simp
  · rintro ⟨y, u⟩ ⟨y', u'⟩ h
    obtain ⟨h3, h4⟩ := app_injective₂ h
    exact Prod.ext (code_injective h₁ h₂ hne m h3) h4
  · intro x
    exact app_app_qb h₁ h₂ _ _ _
  · intro x; rfl
  · intro x y h
    funext k
    refine h _ ?_ ?_
    · exact fun h => (Fin.castSucc_lt_last k).ne (Fin.castSucc_injective _ h)
    · exact (Fin.castSucc_lt_last _).ne
  · intro y j
    exact restricts_app (code h₁ h₂ m y) 7 _ j

/-- **The place of two neighbouring qubits.** The contexts `Y` are the states of the other qubits.
For each of them `Φ` puts a path of eight steps in the place of the qubits `i` and `i + 1`, and the
seven generators of the segment act there as on the segment alone. -/
theorem exists_slot (hne : v₂ ≠ D.base) : ∀ (m : ℕ) (i : Fin (m + 1)),
    ∃ (Y : Type) (_ : Fintype Y) (e : (Fin (m + 2) → Fin 2) ≃ Y × (Fin 2 × Fin 2))
      (Φ : Y → P D 8 D.base → P D (4 * m + 7 + 1) D.base) (J : Fin 7 → Fin (4 * m + 7)),
      (Function.Injective fun p : Y × P D 8 D.base => Φ p.1 p.2) ∧
      (∀ x, codeS h₁ h₂ m x = Φ (e x).1 (code₂ h₁ h₂ (e x).2)) ∧
      (∀ x, (e x).2 = (x i.castSucc, x i.succ)) ∧
      (∀ x y, (∀ k, k ≠ i.castSucc → k ≠ i.succ → x k = y k) → (e x).1 = (e y).1) ∧
      ∀ y j, Restricts (Φ y) (gen (D := D) (4 * m + 7) (J j)) (gen 7 j) := by
  intro m
  induction m with
  | zero =>
    intro i
    obtain rfl : i = Fin.last 0 := Fin.ext (by omega)
    exact slot_last h₁ h₂ hne 0
  | succ m ih =>
    intro i
    induction i using Fin.lastCases with
    | last => exact slot_last h₁ h₂ hne (m + 1)
    | cast i =>
      obtain ⟨Y, _, e, Φ, J, hΦ, h3, h4, h5, h6⟩ := ih i
      refine ⟨Y × Fin 2, inferInstance,
        { toFun := fun x => (((e fun k => x k.castSucc).1, x (Fin.last (m + 2))),
            (e fun k => x k.castSucc).2)
          invFun := fun p => Fin.lastCases p.1.2 (e.symm (p.1.1, p.2))
          left_inv := fun x => ?_
          right_inv := fun p => ?_ },
        fun y u => app (Φ y.1 u) (qb h₁ h₂ y.2), fun j => Fin.castAdd 4 (J j), ?_, ?_, ?_, ?_, ?_⟩
      · funext k
        induction k using Fin.lastCases with
        | last => simp
        | cast k => simp
      · simp
      · rintro ⟨⟨y, b⟩, u⟩ ⟨⟨y', b'⟩, u'⟩ h
        obtain ⟨h7, h8⟩ := app_injective₂ (s := 4) h
        have h9 := @hΦ (y, u) (y', u') h7
        have h10 : b = b' := qb_injective h₁ h₂ hne h8
        simp only [Prod.mk.injEq] at h9 ⊢
        exact ⟨⟨h9.1, h10⟩, h9.2⟩
      · intro x
        show app (code h₁ h₂ (m + 2) fun k => x k.castSucc) _ = _
        exact congrArg (fun p : P D (4 * m + 7 + 1) D.base => app p _) (h3 _)
      · intro x; exact h4 _
      · intro x y h
        refine Prod.ext (h5 _ _ fun k hk hk' => h _ ?_ ?_) (h _ ?_ ?_)
        · exact fun h => hk (Fin.castSucc_injective _ h)
        · exact fun h => hk' (Fin.castSucc_injective _ h)
        · exact (Fin.castSucc_lt_last _).ne'
        · exact fun h => (Fin.castSucc_lt_last i.succ).ne' h
      · intro y j
        exact (restricts_append h₁ h₂ y.2 (J j)).comp (h6 y.1 j)

end Code

end QOU.PathTower
