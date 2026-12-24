import QOU.Transcendental.InformationTheory.BraidDensity.FourStrands.NormConjSub

/-!
# exists fourPaths

One step of `FourStrands.lean`.

Archimedean step: T3 `exists_fourPaths`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Paths

variable {m : ℕ} (B : Braiding (Fin m))

/-- The three paths with four steps to the vertex `2`, and the generators and the projection of the
full twist in this basis. -/
structure FourPaths (c : Fin m) (X Y Z : P B.toData 4 c) (α β γ ε : ℂ) : Prop where
  hc : c.val = 2
  XY : X ≠ Y
  XZ : X ≠ Z
  YZ : Y ≠ Z
  all : ∀ w : P B.toData 4 c, w = X ∨ w = Y ∨ w = Z
  hα0 : α ≠ 0
  hβ0 : β ≠ 0
  hγ0 : γ ≠ 0
  hε0 : ε ≠ 0
  hεs : star ε = ε
  FX : ∀ w, gen 3 0 c w X = B.δ * w X
  FY : ∀ w, gen 3 0 c w Y = 0
  FZ : ∀ w, gen 3 0 c w Z = 0
  GX : ∀ w, gen 3 1 c w X = α * (α * w X + β * w Y)
  GY : ∀ w, gen 3 1 c w Y = β * (α * w X + β * w Y)
  GZ : ∀ w, gen 3 1 c w Z = 0
  LY : ∀ w, last 2 c w Y = γ * (γ * w Y + ε * w Z)
  LZ : ∀ w, last 2 c w Z = ε * (γ * w Y + ε * w Z)
  QX : ∀ w, ext 3 (away B.toData) c w X = 0
  QY : ∀ w, ext 3 (away B.toData) c w Y = 0
  QZ : ∀ w, ext 3 (away B.toData) c w Z = w Z

theorem exists_fourPaths (hm : 4 ≤ m)
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : B.base.val = 0) :
    ∃ (X Y Z : P B.toData 4 ⟨2, by omega⟩) (α β γ ε : ℂ), FourPaths B _ X Y Z α β γ ε := by
  -- the paths
  set v0 : Fin m := ⟨0, by omega⟩ with hv0
  set v1 : Fin m := ⟨1, by omega⟩ with hv1
  set v2 : Fin m := ⟨2, by omega⟩ with hv2
  set v3 : Fin m := ⟨3, by omega⟩ with hv3
  have h01 : B.A v0 v1 := (hA _ _).2 (Or.inl rfl)
  have h10 : B.A v1 v0 := (hA _ _).2 (Or.inr rfl)
  have h21 : B.A v2 v1 := (hA _ _).2 (Or.inr rfl)
  have h12 : B.A v1 v2 := (hA _ _).2 (Or.inl rfl)
  have h32 : B.A v3 v2 := (hA _ _).2 (Or.inr rfl)
  have h23 : B.A v2 v3 := (hA _ _).2 (Or.inl rfl)
  obtain ⟨r⟩ := nonempty_P hA h0 (by omega) 1 v1 (by simp [hv1]) (by simp [hv1])
  set r2 : P B.toData 2 v2 := st _ h12 r with hr2
  set p : P B.toData 3 v1 := st _ h01 (st _ h10 r) with hp
  set q : P B.toData 3 v1 := st _ h21 r2 with hq
  obtain ⟨hpq, hall, hLp, hLq, hFp, hFq⟩ :=
    three_paths (by omega) B.toData hA h0 hv0 hv1 hv2 h01 h10 h21 h12 r hp hq
  set X : P B.toData 4 v2 := st _ h12 p with hX
  set Y : P B.toData 4 v2 := st _ h12 q with hY
  set Z : P B.toData 4 v2 := st _ h32 (st _ h23 r2) with hZ
  have h13 : v1 ≠ v3 := by simp [hv1, hv3]
  have hXY : X ≠ Y := fun e => hpq (st_inj.1 e)
  have hXZ : X ≠ Z := st_ne _ _ h13 _ _
  have hYZ : Y ≠ Z := st_ne _ _ h13 _ _
  have hall4 : ∀ w : P B.toData 4 v2, w = X ∨ w = Y ∨ w = Z := by
    intro w
    induction w using P.cases with | _ y hy w =>
    have e1 := (hA _ _).1 hy
    by_cases hy1 : y = v1
    · subst hy1
      rcases hall w with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
    · obtain rfl : y = v3 := Fin.ext (by
        have : y.val ≠ 1 := fun h => hy1 (Fin.ext h)
        simp only [hv2, hv3] at e1 ⊢; omega)
      exact Or.inr (Or.inr (st_inj.2 (subsingleton_P hA h0 3 _ rfl _ _)))
  have hν0 : ∀ v, B.ν v ≠ 0 := fun v h => by
    have := B.inv v; rw [h, zero_mul] at this; exact zero_ne_one this
  have hν0' : ∀ v, B.ν' v ≠ 0 := fun v h => by
    have := B.inv v; rw [h, mul_zero] at this; exact zero_ne_one this
  set α := B.ν v0 * B.ν' v1 with hα
  set β := B.ν v2 * B.ν' v1 with hβ
  set γ := B.ν v1 * B.ν' v2 with hγ
  set ε := B.ν v3 * B.ν' v2 with hε
  have hα0 : α ≠ 0 := mul_ne_zero (hν0 _) (hν0' _)
  have hβ0 : β ≠ 0 := mul_ne_zero (hν0 _) (hν0' _)
  have hγ0 : γ ≠ 0 := mul_ne_zero (hν0 _) (hν0' _)
  have hε0 : ε ≠ 0 := mul_ne_zero (hν0 _) (hν0' _)
  have hεs : star ε = ε := by rw [hε, star_mul', B.real, star_ν' B.real]
  -- the first two generators
  have hF4 : gen (D := B.toData) 3 0 = ext 3 (gen 2 0) := rfl
  have hG4 : gen (D := B.toData) 3 1 = ext 3 (last 1) := by
    rw [← gen_last]; exact gen_castSucc 2 (Fin.last 1)
  have off : ∀ (w : P B.toData 3 v3 → ℂ), gen 2 0 v3 w (st _ h23 r2) = 0 ∧
      last 1 v3 w (st _ h23 r2) = 0 := by
    intro w
    obtain ⟨s, hs⟩ : ∃ s : P B.toData 0 v0, r = st _ h01 s := by
      obtain ⟨s⟩ := nonempty_P hA h0 (by omega) 0 v0 le_rfl rfl
      exact ⟨s, subsingleton_P hA h0 1 v1 rfl _ _⟩
    constructor
    · show ext 2 (gen 1 0) v3 w _ = 0
      rw [ext_apply, hr2, hs]
      exact last_apply_ne (by simp [hv0, hv2]) _ _ _ _
    · exact last_apply_ne h13 _ _ _ _
  have FX : ∀ w, gen 3 0 v2 w X = B.δ * w X := fun w => by rw [hF4, hX, ext_apply, hFp]
  have FY : ∀ w, gen 3 0 v2 w Y = 0 := fun w => by rw [hF4, hY, ext_apply, hFq]
  have FZ : ∀ w, gen 3 0 v2 w Z = 0 := fun w => by rw [hF4, hZ, ext_apply]; exact (off _).1
  have GX : ∀ w, gen 3 1 v2 w X = α * (α * w X + β * w Y) := fun w => by
    rw [hG4, hX, ext_apply, hLp]
  have GY : ∀ w, gen 3 1 v2 w Y = β * (α * w X + β * w Y) := fun w => by
    rw [hG4, hY, ext_apply, hLq]
  have GZ : ∀ w, gen 3 1 v2 w Z = 0 := fun w => by rw [hG4, hZ, ext_apply]; exact (off _).2
  -- the last generator
  have hnb : ∀ w : P B.toData 4 v2 → ℂ, nb w r2 = B.ν v1 * w Y + B.ν v3 * w Z := by
    intro w
    rw [nb, Fintype.sum_eq_add (⟨v1, h12⟩ : {x // B.A x v2}) ⟨v3, h32⟩ (by simp [hv1, hv3])]
    rintro ⟨x, hx⟩ ⟨hx1, hx2⟩
    exfalso
    rcases (hA _ _).1 hx with e1 | e1
    · exact hx1 (Subtype.ext (Fin.ext (by simp only [hv1, hv2] at e1 ⊢; omega)))
    · exact hx2 (Subtype.ext (Fin.ext (by simp only [hv2, hv3] at e1 ⊢; omega)))
  have LY : ∀ w, last 2 v2 w Y = γ * (γ * w Y + ε * w Z) := fun w => by
    rw [hY, hq, last_apply]; show _ * nb w r2 = _; rw [hnb]; ring
  have LZ : ∀ w, last 2 v2 w Z = ε * (γ * w Y + ε * w Z) := fun w => by
    rw [hZ, last_apply]; show _ * nb w r2 = _; rw [hnb]; ring
  -- the projection of the full twist
  have QX : ∀ w, ext 3 (away B.toData) v2 w X = 0 := fun w => rfl
  have QY : ∀ w, ext 3 (away B.toData) v2 w Y = 0 := fun w => rfl
  have QZ : ∀ w, ext 3 (away B.toData) v2 w Z = w Z := fun w => rfl
  exact ⟨X, Y, Z, α, β, γ, ε, rfl, hXY, hXZ, hYZ, hall4, hα0, hβ0, hγ0, hε0, hεs, FX, FY, FZ, GX, GY, GZ,
    LY, LZ, QX, QY, QZ⟩

end Paths

end QOU.PathTower
