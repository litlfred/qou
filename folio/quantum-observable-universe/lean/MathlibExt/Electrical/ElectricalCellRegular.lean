import MathlibExt.Electrical.ElectricalCells

/-!
# The parameters of a cell are regular functions of the product (Lam–Pylyavskyy, Proposition 4.2)

Let `K` be a commutative ring and `l` a reduced word. The parameters `a` of a product
`ψ_l(a) = u_{i₁}(a₁) ⋯ u_{i_ℓ}(a_ℓ)` with invertible parameters are obtained from the matrix entries of
the product by additions, multiplications and inversions of elements that are invertible for every such
product (`exists_isRegular_param`). This is the algebraic content of the statement that `ψ_l` is a
homeomorphism onto its image; the topology is in `QOU.Transcendental.MathlibExt.ElectricalCellHomeo`.

Proof. Let `T` have position `w`. Elimination with the pivots given by `w` finds a vector `v` in
`F_j` with last coordinate `1` such that `T v` vanishes above the coordinate `w j`. The pivots are
invertible, so the coordinates of `v` are regular functions of `T` (`exists_isRegular_pivot`). By
`HasPosition.param_eq` the first parameter is a quotient of two coordinates of `T v`. The other
parameters follow by induction on the word.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid

variable {K : Type*} [CommRing K] {m : ℕ}

/-- The functions obtained from the functions in `F` and the constants by additions, multiplications
and inversions of functions with invertible values on `S`. -/
inductive IsRegular {X : Type*} (S : Set X) (F : Set (X → K)) : (X → K) → Prop
  | const (c : K) : IsRegular S F fun _ => c
  | mem {f} : f ∈ F → IsRegular S F f
  | add {f g} : IsRegular S F f → IsRegular S F g → IsRegular S F fun x => f x + g x
  | mul {f g} : IsRegular S F f → IsRegular S F g → IsRegular S F fun x => f x * g x
  | inv {f} : IsRegular S F f → (∀ x ∈ S, IsUnit (f x)) → IsRegular S F fun x => Ring.inverse (f x)

namespace IsRegular

variable {X Y : Type*} {S : Set X} {F : Set (X → K)}

theorem neg {f : X → K} (h : IsRegular S F f) : IsRegular S F fun x => -f x := by
  simpa using (const (-1)).mul h

theorem sum {κ : Type*} (s : Finset κ) {f : κ → X → K} (h : ∀ k ∈ s, IsRegular S F (f k)) :
    IsRegular S F fun x => ∑ k ∈ s, f k x := by
  induction s using Finset.cons_induction with
  | empty => simpa using const 0
  | cons k s hk ih =>
    simp only [Finset.sum_cons]
    exact (h k (Finset.mem_cons_self _ _)).add (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

theorem mono {S' : Set X} (hS : S' ⊆ S) {f : X → K} (h : IsRegular S F f) : IsRegular S' F f := by
  induction h with
  | const c => exact const c
  | mem h => exact mem h
  | add _ _ h1 h2 => exact h1.add h2
  | mul _ _ h1 h2 => exact h1.mul h2
  | inv _ hu h => exact h.inv fun x hx => hu x (hS hx)

/-- Substitution of regular functions. -/
theorem comp {S' : Set Y} {F' : Set (Y → K)} {φ : Y → X} (hφ : ∀ y ∈ S', φ y ∈ S)
    (hF : ∀ f ∈ F, IsRegular S' F' fun y => f (φ y)) {f : X → K} (h : IsRegular S F f) :
    IsRegular S' F' fun y => f (φ y) := by
  induction h with
  | const c => exact const c
  | mem h => exact hF _ h
  | add _ _ h1 h2 => exact h1.add h2
  | mul _ _ h1 h2 => exact h1.mul h2
  | inv _ hu h => exact h.inv fun y hy => hu _ (hφ y hy)

end IsRegular

variable (K m) in
/-- The matrix entries `T ↦ (T v)_k`. -/
def entries : Set (Module.End K (Fin m → K) → K) := {f | ∃ v k, f = fun T => T v k}

/-- If the coordinates of `v T` are regular, so are those of `T (v T)`. -/
theorem isRegular_apply {S : Set (Module.End K (Fin m → K))} {v : Module.End K (Fin m → K) → Fin m → K}
    (hv : ∀ k, IsRegular S (entries K m) fun T => v T k) (k : Fin m) :
    IsRegular S (entries K m) fun T => T (v T) k := by
  have key : ∀ T : Module.End K (Fin m → K), T (v T) k = ∑ j, v T j * T (Pi.single j 1) k := by
    intro T
    conv_lhs => rw [← Finset.univ_sum_single (v T), map_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← smul_eq_mul, ← Pi.smul_apply, ← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]
  simp only [key]
  exact IsRegular.sum _ fun j _ => (hv j).mul (.mem ⟨_, _, rfl⟩)

/-- `v` is in `F_j` with last coordinate `1`, and `T v` vanishes above the coordinate `w j`. -/
structure IsPivot (T : Module.End K (Fin m → K)) (w : Perm (Fin m)) (j : Fin m) (v : Fin m → K) :
    Prop where
  above : ∀ k, j < k → v k = 0
  last : v j = 1
  image : ∀ k, w j < k → T v k = 0

theorem IsPivot.isUnit {T : Module.End K (Fin m → K)} {w : Perm (Fin m)} {j : Fin m}
    {v : Fin m → K} (h : IsPivot T w j v) (hT : HasPosition T w) : IsUnit (T v (w j)) :=
  hT.isUnit_apply h.above (h.last ▸ isUnit_one) h.image

/-- **The pivot vectors are regular functions of `T`**, for the `T` with position `w`. -/
theorem exists_isRegular_pivot (w : Perm (Fin m)) (N : ℕ) : ∀ j : Fin m, (j : ℕ) = N →
    ∃ v : Module.End K (Fin m → K) → Fin m → K,
      (∀ k, IsRegular {T | HasPosition T w} (entries K m) fun T => v T k) ∧
        ∀ T, HasPosition T w → IsPivot T w j (v T) := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro j hj
    -- eliminate the coordinates `m - 1, m - 2, …, m - d` of the image
    have key : ∀ d : ℕ, ∃ v : Module.End K (Fin m → K) → Fin m → K,
        (∀ k, IsRegular {T | HasPosition T w} (entries K m) fun T => v T k) ∧
        ∀ T, HasPosition T w → (∀ k, j < k → v T k = 0) ∧ v T j = 1 ∧
          ∀ k, w j < k → m ≤ (k : ℕ) + d → T (v T) k = 0 := by
      intro d
      induction d with
      | zero =>
        exact ⟨fun _ => Pi.single j 1, fun k => .const _, fun T _ =>
          ⟨fun k hk => Pi.single_eq_of_ne hk.ne' _, Pi.single_eq_same _ _,
            fun k _ hk => absurd k.2 (by omega)⟩⟩
      | succ d ihd =>
        obtain ⟨v, hv, h⟩ := ihd
        -- nothing to do if the new coordinate `q` is out of range, or not above `w j`
        by_cases hq : ∃ q : Fin m, (q : ℕ) + d + 1 = m ∧ w j < q
        swap
        · have h1 : ∀ k : Fin m, w j < k → m ≤ (k : ℕ) + (d + 1) → m ≤ (k : ℕ) + d :=
            fun k hk hk' => by
              by_contra hlt
              exact hq ⟨k, by omega, hk⟩
          exact ⟨v, hv, fun T hT => ⟨(h T hT).1, (h T hT).2.1, fun k hk hk' =>
            (h T hT).2.2 k hk (h1 k hk hk')⟩⟩
        · obtain ⟨q, hqd, hq⟩ := hq
          have hcase : ∀ k : Fin m, m ≤ (k : ℕ) + (d + 1) → m ≤ (k : ℕ) + d ∨ k = q :=
            fun k hk => by
              by_cases hk' : m ≤ (k : ℕ) + d
              · exact .inl hk'
              · exact .inr (Fin.ext (by omega))
          have hne : w⁻¹ q ≠ j := fun he => by
            rw [← he, Perm.inv_def, Equiv.apply_symm_apply] at hq; exact lt_irrefl _ hq
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · -- the pivot for `q` is available: subtract a multiple of it
            obtain ⟨u, hu, hpu⟩ := ih (w⁻¹ q) (hj ▸ Fin.lt_def.mp hlt) (w⁻¹ q) rfl
            have hunit : ∀ T, HasPosition T w → IsUnit (T (u T) q) := fun T hT => by
              have := (hpu T hT).isUnit hT
              rwa [Perm.inv_def, Equiv.apply_symm_apply] at this
            refine ⟨fun T => v T - (T (v T) q * Ring.inverse (T (u T) q)) • u T, fun k => ?_,
              fun T hT => ⟨fun k hk => ?_, ?_, fun k hk hk' => ?_⟩⟩
            · simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_eq_add_neg]
              exact (hv k).add (((isRegular_apply hv q).mul
                ((isRegular_apply hu q).inv hunit)).mul (hu k)).neg
            · simp only [Pi.sub_apply, Pi.smul_apply, (h T hT).1 k hk,
                (hpu T hT).above k (hlt.trans hk), smul_zero, sub_zero]
            · simp only [Pi.sub_apply, Pi.smul_apply, (h T hT).2.1, (hpu T hT).above j hlt,
                smul_zero, sub_zero]
            · rw [map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
              rcases hcase k hk' with h1 | rfl
              · rw [(h T hT).2.2 k hk h1, (hpu T hT).image k, mul_zero, sub_zero]
                rw [Perm.inv_def, Equiv.apply_symm_apply]
                exact Fin.lt_def.mpr (by omega)
              · rw [mul_assoc, Ring.inverse_mul_cancel _ (hunit T hT), mul_one, sub_self]
          · -- the coordinate vanishes already
            refine ⟨v, hv, fun T hT => ⟨(h T hT).1, (h T hT).2.1, fun k hk hk' => ?_⟩⟩
            rcases hcase k hk' with h1 | rfl
            · exact (h T hT).2.2 k hk h1
            · exact hT.apply_eq_zero (h T hT).1 hgt fun k' hk' => (h T hT).2.2 k' (hq.trans hk') (by
                have := Fin.lt_def.mp hk'; omega)
    obtain ⟨v, hv, h⟩ := key m
    exact ⟨v, hv, fun T hT => ⟨(h T hT).1, (h T hT).2.1, fun k hk => (h T hT).2.2 k hk (by omega)⟩⟩

/-- The products of the generators along `l` with invertible parameters. -/
def unitCell (K : Type*) [CommRing K] (m : ℕ) (l : List (Fin m)) :
    Set (Module.End K (Fin (m + 1) → K)) :=
  {T | ∃ a : Fin l.length → K, (∀ k, IsUnit (a k)) ∧ evalWord (stdExp K m) l a = T}

/-- The first parameter is a regular function of the product. -/
theorem exists_isRegular_first {l : List (Fin m)} {w : Perm (Fin (m + 1))} (hl : IsReduced l w)
    {i : Fin m} (hi : Ascent w i) : ∃ f : Module.End K (Fin (m + 1) → K) → K,
      IsRegular (unitCell K m (i :: l)) (entries K (m + 1)) f ∧
      ∀ a : Fin (i :: l).length → K, (∀ k, IsUnit (a k)) →
        f (evalWord (stdExp K m) (i :: l) a) = a ⟨0, Nat.succ_pos _⟩ := by
  obtain ⟨v, hv, hp⟩ := exists_isRegular_pivot (K := K) (adj i * w) _ (w⁻¹ i.castSucc) rfl
  have hpos : ∀ a : Fin (i :: l).length → K, (∀ k, IsUnit (a k)) →
      HasPosition (evalWord (stdExp K m) (i :: l) a) (adj i * w) := fun a ha =>
    (hl.hasPosition _ fun k => ha _).stdExp_mul hi (ha _)
  have hquot : ∀ a : Fin (i :: l).length → K, (∀ k, IsUnit (a k)) →
      let T := evalWord (stdExp K m) (i :: l) a
      IsUnit (T (v T) i.castSucc) ∧ a ⟨0, Nat.succ_pos _⟩ =
        -(-1) ^ (i : ℕ) * (T (v T) i.succ * Ring.inverse (T (v T) i.castSucc)) := by
    intro a ha T
    have hp := hp T (hpos a ha)
    have h0 := hp.image
    rw [Perm.mul_apply, Perm.inv_def, Equiv.apply_symm_apply, adj_castSucc] at h0
    obtain ⟨h1, h2⟩ := (hl.hasPosition _ fun k => ha k.succ).param_eq hi (a ⟨0, Nat.succ_pos _⟩)
      hp.above (hp.last ▸ isUnit_one) h0
    refine ⟨h1, ?_⟩
    have h3 : ((-1 : K) ^ (i : ℕ)) * (-1) ^ (i : ℕ) = 1 := by rw [← mul_pow]; simp
    have h4 := Ring.mul_inverse_cancel _ h1
    change _ = -(-1) ^ (i : ℕ) * ((stdExp K m i (a ⟨0, Nat.succ_pos _⟩)
      (evalWord (stdExp K m) l (fun k => a k.succ) (v T))) i.succ * _)
    rw [h2]
    change _ = -(-1) ^ (i : ℕ) * (_ * Ring.inverse ((stdExp K m i (a ⟨0, Nat.succ_pos _⟩)
      (evalWord (stdExp K m) l (fun k => a k.succ) (v T))) i.castSucc))
    linear_combination (-(a ⟨0, Nat.succ_pos _⟩)) * h3
      - a ⟨0, Nat.succ_pos _⟩ * (-1) ^ (i : ℕ) * (-1) ^ (i : ℕ) * h4
  have hsub : unitCell K m (i :: l) ⊆ {T | HasPosition T (adj i * w)} := by
    rintro _ ⟨a, ha, rfl⟩; exact hpos a ha
  have hr := fun k => isRegular_apply (fun j => (hv j).mono hsub) k
  refine ⟨_, (IsRegular.const (-(-1) ^ (i : ℕ))).mul ((hr i.succ).mul ((hr i.castSucc).inv ?_)),
    fun a ha => (hquot a ha).2.symm⟩
  rintro _ ⟨a, ha, rfl⟩
  exact (hquot a ha).1

/-- **The parameters are regular functions of the product.** -/
theorem exists_isRegular_param {l : List (Fin m)} {w} (hl : IsReduced l w) :
    ∃ f : Module.End K (Fin (m + 1) → K) → Fin l.length → K,
      (∀ k, IsRegular (unitCell K m l) (entries K (m + 1)) fun T => f T k) ∧
      ∀ a : Fin l.length → K, (∀ k, IsUnit (a k)) → f (evalWord (stdExp K m) l a) = a := by
  induction hl with
  | nil => exact ⟨fun _ k => k.elim0, fun k => k.elim0, fun a _ => funext fun k => k.elim0⟩
  | @cons i l w hl hi ih =>
    obtain ⟨g, hg, hga⟩ := exists_isRegular_first (K := K) hl hi
    obtain ⟨f, hf, hfa⟩ := ih
    -- remove the first factor
    let φ : Module.End K (Fin (m + 1) → K) → Module.End K (Fin (m + 1) → K) :=
      fun T => stdExp K m i (-g T) * T
    have hφ : ∀ a : Fin (i :: l).length → K, (∀ k, IsUnit (a k)) →
        φ (evalWord (stdExp K m) (i :: l) a) = evalWord (stdExp K m) l fun k => a k.succ :=
      fun a ha => by
        change stdExp K m i (-g _) * _ = _
        rw [hga a ha]
        exact stdExp_neg_mul i _ _
    have hφr : ∀ h ∈ entries K (m + 1),
        IsRegular (unitCell K m (i :: l)) (entries K (m + 1)) fun T => h (φ T) := by
      rintro _ ⟨v, k, rfl⟩
      have hent : ∀ k, IsRegular (unitCell K m (i :: l)) (entries K (m + 1)) fun T => T v k :=
        fun k => .mem ⟨_, _, rfl⟩
      change IsRegular _ _ fun T => stdExp K m i (-g T) (T v) k
      by_cases hk : k = i.succ
      · subst hk
        simp only [stdExp_apply_succ]
        have hpad : IsRegular (unitCell K m (i :: l)) (entries K (m + 1))
            fun T => pad (T v) (i + 2) := by
          by_cases hm : (i : ℕ) + 2 < m + 1
          · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hm]
            exact hent _
          · simp only [pad_of_le _ (not_lt.mp hm)]
            exact .const 0
        simp only [sub_eq_add_neg]
        exact (hent _).add ((hg.neg.mul (.const _)).mul (hpad.add (hent _).neg))
      · simp only [stdExp_apply_of_ne _ _ _ hk]
        exact hent k
    have hmaps : ∀ T ∈ unitCell K m (i :: l), φ T ∈ unitCell K m l := by
      rintro _ ⟨a, ha, rfl⟩
      rw [hφ a ha]
      exact ⟨_, fun k => ha _, rfl⟩
    refine ⟨fun T k => Fin.cases (g T) (fun k => f (φ T) k) k, fun k => ?_, fun a ha => ?_⟩
    · refine Fin.cases ?_ (fun k => ?_) k
      · exact hg
      · exact (hf k).comp hmaps hφr
    · funext k
      refine Fin.cases ?_ (fun k => ?_) k
      · exact hga a ha
      · change f (φ _) k = _
        rw [hφ a ha, hfa _ fun k => ha _]

end MathlibExt.Electrical.Cells
