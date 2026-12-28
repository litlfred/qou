/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumTensorSquare.StablePieces
import Mathlib.RingTheory.Ideal.Lattice

/-!
# Every stable submodule is given by two ideals

Let `n ≥ 2` and let `q² + 1` be a unit. The stable submodules of the tensor square are exactly the
submodules `piece q p I J`, and the ideals `I` and `J` are determined by the submodule. Over a
field, or over any ring whose only ideals are `0` and `R`, this says that the `q`-symmetric and the
`q`-antisymmetric tables are simple, and that they and the two trivial submodules are the only
stable submodules.
-/

namespace MathlibExt.QuantumTensorSquare

variable {R : Type*} [CommRing R] {m : ℕ} {q : Rˣ} {p : R}

/-- The pair is determined by its weight. -/
theorem pair_eq {n : ℕ} {i j x y : Fin n} (h : ∀ φ : Fin n → ℤ, φ i + φ j = φ x + φ y)
    (hij : i ≤ j) (hxy : x ≤ y) : i = x ∧ j = y := by
  have s := h fun t => (t : ℤ)
  have a := h fun t => if t = i then 1 else 0
  have hij' : (i : ℕ) ≤ j := hij
  have hxy' : (x : ℕ) ≤ y := hxy
  by_cases c : x = i
  · subst c; exact ⟨rfl, Fin.ext (by omega)⟩
  · by_cases d : y = i
    · subst d; exact absurd (Fin.ext (by omega)) c
    · simp only [if_true, if_neg c, if_neg d] at a; split_ifs at a <;> omega

/-- An operator that kills all `sym` and `alt` vectors but one gives the coefficient of that one. -/
theorem apply_eq_of_kills {n : ℕ} (hp : p * ((q : R) ^ 2 + 1) = 1)
    (Y : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)) (v : Fin n → Fin n → R) {x y : Fin n}
    (hk : ∀ i j, ¬(i = x ∧ j = y) → Y (part q p v i j) = 0) : Y v = Y (part q p v x y) := by
  conv_lhs => rw [eq_sum_part hp v]
  rw [map_sum, Finset.sum_eq_single x, map_sum, Finset.sum_eq_single y]
  · exact fun j _ hj => hk x j fun t => hj t.2
  · simp
  · intro i _ hi
    rw [map_sum]; exact Finset.sum_eq_zero fun j _ => hk i j fun t => hi t.1
  · simp

/-- The entries on the diagonal of a `q`-antisymmetric table are zero. -/
theorem diag_eq_zero {n : ℕ} {v : Fin n → Fin n → R} (h : v ∈ piece q p (⊥ : Ideal R) ⊤)
    (x : Fin n) : v x x = 0 := by
  have := h.1 x x le_rfl
  rwa [symCoeff, if_pos rfl, Ideal.mem_bot] at this

theorem map_part_eq_zero {n : ℕ} (Y : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R))
    (v : Fin n → Fin n → R) {i j : Fin n} (h1 : Y (e i j) = 0) (h2 : Y (e j i) = 0) :
    Y (part q p v i j) = 0 := by
  have a : Y (alt q i j) = 0 := by rw [alt, map_sub, map_smul, h1, h2, smul_zero, sub_zero]
  have s : Y (sym q i j) = 0 := by
    rw [sym]; split_ifs with c
    · subst c; exact h1
    · rw [map_add, map_smul, h1, h2, smul_zero, add_zero]
  rw [part, map_add]
  split_ifs <;> simp [a, s]

theorem mem_of_unit_smul {N : Type*} [AddCommGroup N] [Module R N] {M : Submodule R N} {u : R}
    (hu : IsUnit u) {v : N} (h : u • v ∈ M) : v ∈ M := by
  obtain ⟨w, rfl⟩ := hu
  have := M.smul_mem ((w⁻¹ : Rˣ) : R) h
  rwa [smul_smul, Units.inv_mul, one_smul] at this

/-- The operator that takes out the coefficient of `sym x y`. -/
theorem sym_extract (hp : p * ((q : R) ^ 2 + 1) = 1) {M : Submodule R (Fin (m + 2) → Fin (m + 2) → R)}
    (hM : Stable q M) {v : Fin (m + 2) → Fin (m + 2) → R} (hv : v ∈ M) {x y : Fin (m + 2)}
    (hxy : x ≤ y) : symCoeff q p v x y • sym q 0 0 ∈ M := by
  have hq : IsUnit ((q : R) ^ 2 + 1) := ⟨⟨_, p, by rw [mul_comm]; exact hp, hp⟩, rfl⟩
  let t : Fin (m + 2) := Fin.last (m + 1)
  have tt := sym_zero (q := q) hq _ t t le_rfl rfl
  obtain ⟨X, u, hX, hu, e1⟩ := (sym_zero (q := q) hq _ x y hxy rfl).1.trans tt.2
  obtain ⟨Z, u', hZ, hu', e2⟩ := tt.1
  -- the operator `Z ∘ X` kills every other pair
  have kill : ∀ i j u w, (Z ∘ₗ X) (e i j) u w ≠ 0 →
      (∀ φ : Fin (m + 2) → ℤ, φ i + φ j = φ x + φ y) ∧ u = 0 ∧ w = 0 := by
    intro i j u w h
    obtain ⟨a, b, h1, h2⟩ := exists_entry (X := Z) (v := X (e i j)) h
    have s := hZ.shift (fun r => ((r : ℕ) : ℤ)) a b u w h2
    have ha := a.is_le
    have hb := b.is_le
    have ht : ((t : ℕ) : ℤ) = m + 1 := by simp [t]
    simp only [ht, Fin.val_zero] at s
    have ea : a = t := Fin.ext (by simp only [t, Fin.val_last]; omega)
    have eb : b = t := Fin.ext (by simp only [t, Fin.val_last]; omega)
    subst ea eb
    exact ⟨fun φ => by linarith [hX.shift φ i j _ _ h1],
      Fin.ext (by rw [Fin.val_zero]; omega), Fin.ext (by rw [Fin.val_zero]; omega)⟩
  have ez : ∀ i j, ¬(∀ φ : Fin (m + 2) → ℤ, φ i + φ j = φ x + φ y) → (Z ∘ₗ X) (e i j) = 0 :=
    fun i j h => funext fun u => funext fun w => by
      by_contra c; exact h (kill i j u w c).1
  have Ya : x < y → (Z ∘ₗ X) (alt q x y) = 0 := fun l => by
    have mem : (Z ∘ₗ X) (alt q x y) ∈ piece q p (⊥ : Ideal R) ⊤ := by
      refine (hZ.comp hX).stable _ (piece_stable hp ⊥ ⊤) _ ?_
      have := alt_mem_piece (q := q) (p := p) (⊥ : Ideal R) ⊤ l (c := 1) trivial
      rwa [one_smul] at this
    funext u w
    by_contra c
    have z : u = 0 ∧ w = 0 := by
      rw [alt, map_sub, map_smul, Pi.sub_apply, Pi.sub_apply, Pi.smul_apply, Pi.smul_apply] at c
      by_cases c1 : (Z ∘ₗ X) (e x y) u w = 0
      · by_cases c2 : (Z ∘ₗ X) (e y x) u w = 0
        · rw [c1, c2, smul_zero, sub_zero] at c; exact absurd rfl c
        · exact (kill _ _ _ _ c2).2
      · exact (kill _ _ _ _ c1).2
    rw [z.1, z.2] at c
    exact c (diag_eq_zero mem 0)
  have main : (Z ∘ₗ X) v = (symCoeff q p v x y * (u * u')) • sym q 0 0 := by
    rw [apply_eq_of_kills hp _ v (x := x) (y := y) fun i j h => ?_]
    · rw [part, if_pos hxy, map_add, map_smul, LinearMap.comp_apply, e1, map_smul, e2, smul_smul,
        smul_smul]
      split_ifs with l
      · rw [map_smul, Ya l, smul_zero, add_zero, mul_assoc]
      · rw [map_zero, add_zero, mul_assoc]
    · by_cases l : i ≤ j
      · refine map_part_eq_zero _ v (ez i j fun f => h (pair_eq f l hxy)) (ez j i fun f => h ?_)
        exact pair_eq (fun φ => by rw [add_comm]; exact f φ) l hxy
      · rw [part, if_neg l, if_neg fun c => l c.le, add_zero, map_zero]
  have := (hZ.comp hX).stable M hM v hv
  rw [main, mul_comm, ← smul_smul] at this
  exact mem_of_unit_smul (hu.mul hu') this

/-- The operator that takes out the coefficient of `alt x y`, on `q`-antisymmetric tables. -/
theorem alt_extract (hp : p * ((q : R) ^ 2 + 1) = 1) {M : Submodule R (Fin (m + 2) → Fin (m + 2) → R)}
    (hM : Stable q M) {v : Fin (m + 2) → Fin (m + 2) → R} (hv : v ∈ M)
    (h0 : ∀ i j, i ≤ j → symCoeff q p v i j = 0) {x y : Fin (m + 2)} (hxy : x < y) :
    altCoeff q p v x y • alt q 0 1 ∈ M := by
  let t : Fin (m + 2) := Fin.last (m + 1)
  let r : Fin (m + 2) := ⟨m, by omega⟩
  have rt : r < t := by simp [Fin.lt_def, r, t]
  have join : ∀ {i j : Fin (m + 2)}, i < j → Both (alt (R := R) q) q i j 0 1 := fun {i j} h => by
    have h' : (i : ℕ) < j := h
    exact alt_zero (i + j - 1) i j h (by omega)
  obtain ⟨X, u, hX, hu, e1⟩ := (join hxy).1.trans (join rt).2
  obtain ⟨Z, u', hZ, hu', e2⟩ := (join rt).1
  have asym : ∀ {i j : Fin (m + 2)}, i < j → alt q i j ∈ piece q p (⊥ : Ideal R) ⊤ := fun l => by
    have := alt_mem_piece (q := q) (p := p) (⊥ : Ideal R) ⊤ l (c := 1) trivial
    rwa [one_smul] at this
  have kill : ∀ i j, i < j → ¬(i = x ∧ j = y) → (Z ∘ₗ X) (alt q i j) = 0 := by
    intro i j l hne
    have mX := hX.stable _ (piece_stable hp ⊥ ⊤) _ (asym l)
    have mZ := hZ.stable _ (piece_stable hp ⊥ ⊤) _ mX
    funext u w
    by_contra c
    obtain ⟨a, b, h1, h2⟩ := exists_entry (X := Z) (v := X (alt q i j)) c
    have ab : a ≠ b := fun f => by subst f; exact h1 (diag_eq_zero mX a)
    have uw : u ≠ w := fun f => by subst f; exact c (diag_eq_zero mZ u)
    have s := hZ.shift (fun r => ((r : ℕ) : ℤ)) a b u w h2
    have ha := a.is_le
    have hb := b.is_le
    have ab' : (a : ℕ) ≠ b := fun f => ab (Fin.ext f)
    have uw' : (u : ℕ) ≠ w := fun f => uw (Fin.ext f)
    simp only [r, t, Fin.val_last, Fin.val_zero, Fin.val_one] at s
    push_cast at s
    have two : (a = r ∧ b = t) ∨ (a = t ∧ b = r) := by
      rcases Nat.lt_or_gt_of_ne ab' with l | l
      · exact Or.inl ⟨Fin.ext (by simp only [r]; omega),
          Fin.ext (by simp only [t, Fin.val_last]; omega)⟩
      · exact Or.inr ⟨Fin.ext (by simp only [t, Fin.val_last]; omega),
          Fin.ext (by simp only [r]; omega)⟩
    have wt : ∀ φ : Fin (m + 2) → ℤ, φ i + φ j = φ x + φ y := fun φ => by
      have sX : φ a + φ b + (φ x + φ y) = φ i + φ j + (φ r + φ t) := by
        by_cases c1 : X (e i j) a b = 0
        · by_cases c2 : X (e j i) a b = 0
          · refine absurd ?_ h1
            rw [alt, map_sub, map_smul, Pi.sub_apply, Pi.sub_apply, Pi.smul_apply, Pi.smul_apply, c1,
              c2, smul_zero, sub_zero]
          · linarith [hX.shift φ j i a b c2]
        · exact hX.shift φ i j a b c1
      rcases two with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linarith
    exact hne (pair_eq wt l.le hxy.le)
  have main : (Z ∘ₗ X) v = (altCoeff q p v x y * (u * u')) • alt q 0 1 := by
    rw [apply_eq_of_kills hp _ v (x := x) (y := y) fun i j h => ?_]
    · rw [part, if_pos hxy.le, if_pos hxy, h0 x y hxy.le, zero_smul, zero_add, map_smul,
        LinearMap.comp_apply, e1, map_smul, e2, smul_smul, smul_smul, mul_assoc]
    · rw [part, map_add]
      split_ifs with l1 l2 l2
      · rw [h0 i j l1, zero_smul, map_zero, zero_add, map_smul, kill i j l2 h, smul_zero]
      · rw [h0 i j l1, zero_smul, map_zero, zero_add]
      · exact absurd l2.le l1
      · rw [map_zero, add_zero]
  have := (hZ.comp hX).stable M hM v hv
  rw [main, mul_comm, ← smul_smul] at this
  exact mem_of_unit_smul (hu.mul hu') this

/-- The scalars that carry a vector into a submodule. -/
def scalars {N : Type*} [AddCommGroup N] [Module R N] (M : Submodule R N) (s : N) : Ideal R where
  carrier := {c | c • s ∈ M}
  zero_mem' := by simp
  add_mem' {a b} ha hb := by simpa [add_smul] using M.add_mem ha hb
  smul_mem' c a ha := by simpa [mul_smul] using M.smul_mem c ha

/-- **The stable submodules of the tensor square.** -/
theorem stable_iff (hp : p * ((q : R) ^ 2 + 1) = 1)
    (M : Submodule R (Fin (m + 2) → Fin (m + 2) → R)) :
    Stable q M ↔ ∃ I J : Ideal R, M = piece q p I J := by
  refine ⟨fun hM => ?_, fun ⟨I, J, h⟩ => h ▸ piece_stable hp I J⟩
  have hq : IsUnit ((q : R) ^ 2 + 1) := ⟨⟨_, p, by rw [mul_comm]; exact hp, hp⟩, rfl⟩
  have spreadS : ∀ {c : R}, c • sym q 0 0 ∈ M → ∀ x y, x ≤ y → c • sym q x y ∈ M := by
    intro c hc x y h
    obtain ⟨X, u, hX, hu, e⟩ := (sym_zero (q := q) hq _ x y h rfl).2
    have := hX.stable M hM _ hc
    rw [map_smul, e, smul_comm] at this
    exact mem_of_unit_smul hu this
  have spreadA : ∀ {c : R}, c • alt q 0 1 ∈ M → ∀ x y, x < y → c • alt q x y ∈ M := by
    intro c hc x y h
    have h' : (x : ℕ) < y := h
    obtain ⟨X, u, hX, hu, e⟩ := (alt_zero (R := R) (q := q) (x + y - 1) x y h (by omega)).2
    have := hX.stable M hM _ hc
    rw [map_smul, e, smul_comm] at this
    exact mem_of_unit_smul hu this
  refine ⟨scalars M (sym q 0 0), scalars M (alt q 0 1), le_antisymm (fun v hv => ?_) fun v hv => ?_⟩
  · refine ⟨fun x y h => sym_extract hp hM hv h, fun x y h => ?_⟩
    -- take away the symmetric part
    let s : Fin (m + 2) → Fin (m + 2) → R :=
      ∑ x, ∑ y, if x ≤ y then symCoeff q p v x y • sym q x y else 0
    have hs : s ∈ M := sum_mem fun x _ => sum_mem fun y _ => by
      split_ifs with h
      · exact spreadS (sym_extract hp hM hv h) x y h
      · exact M.zero_mem
    have d : v - s = ∑ x, ∑ y, if x < y then altCoeff q p v x y • alt q x y else 0 := by
      rw [sub_eq_iff_eq_add']
      conv_lhs => rw [eq_sum_part hp v]
      simp only [part, Finset.sum_add_distrib, s]
    have m0 : v - s ∈ piece q p (⊥ : Ideal R) ⊤ := by
      rw [d]
      refine sum_mem fun x _ => sum_mem fun y _ => ?_
      split_ifs with h
      · exact alt_mem_piece _ _ h trivial
      · exact Submodule.zero_mem _
    have mS : s ∈ piece q p (⊤ : Ideal R) ⊥ := by
      refine sum_mem fun x _ => sum_mem fun y _ => ?_
      split_ifs with h
      · exact sym_mem_piece _ _ h trivial
      · exact Submodule.zero_mem _
    have co : altCoeff q p v x y = altCoeff q p (v - s) x y := by
      have := mS.2 x y h
      rw [Ideal.mem_bot] at this
      have l : altCoeff q p (v - s) x y = altCoeff q p v x y - altCoeff q p s x y := by
        simp only [altCoeff, Pi.sub_apply]; ring
      rw [l, this, sub_zero]
    rw [co]
    exact alt_extract hp hM (M.sub_mem hv hs) (fun i j l => m0.1 i j l) h
  · rw [eq_sum_part hp v]
    refine sum_mem fun x _ => sum_mem fun y _ => ?_
    rw [part]
    refine M.add_mem ?_ ?_
    · split_ifs with h
      · exact spreadS (hv.1 x y h) x y h
      · exact M.zero_mem
    · split_ifs with h
      · exact spreadA (hv.2 x y h) x y h
      · exact M.zero_mem

/-- The two ideals are determined by the submodule, and inclusions correspond. -/
theorem piece_le_iff (hp : p * ((q : R) ^ 2 + 1) = 1) {I J I' J' : Ideal R} :
    piece (n := m + 2) q p I J ≤ piece q p I' J' ↔ I ≤ I' ∧ J ≤ J' := by
  constructor
  · refine fun h => ⟨fun c hc => ?_, fun c hc => ?_⟩
    · have := (h (sym_mem_piece I J (le_refl (0 : Fin (m + 2))) hc)).1 0 0 le_rfl
      simpa [symCoeff, sym, e] using this
    · have l : (0 : Fin (m + 2)) < 1 := by simp [Fin.lt_def]
      have := (h (alt_mem_piece I J l hc)).2 0 1 l
      have k : altCoeff q p (c • alt q (0 : Fin (m + 2)) 1) 0 1
          = c * altCoeff q p (alt q (0 : Fin (m + 2)) 1) 0 1 := by
        simp only [altCoeff, Pi.smul_apply, smul_eq_mul]; ring
      rwa [k, altCoeff_alt hp l l, if_pos ⟨rfl, rfl⟩, mul_one] at this
  · exact fun h v hv => ⟨fun x y l => h.1 (hv.1 x y l), fun x y l => h.2 (hv.2 x y l)⟩

end MathlibExt.QuantumTensorSquare
