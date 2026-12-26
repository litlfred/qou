import MathlibExt.Electrical.ElectricalLevels
import MathlibExt.Electrical.LayeredWords

/-!
# The big cell of the electrical orbit is stable

The elements `r · state t n` with positive `r` and `t` are mapped to elements of the same form by the
operations `vᵢ(s)`, `s > 0`, for all `i ≤ 2n` (`exists_state`).
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction LayeredWords
open scoped Pointwise

variable {R : Type*} [CommRing R] {n : ℕ}

theorem ctr_wedge_eq_zero {M : Type*} [AddCommGroup M] [Module R M] {φ : Module.Dual R M} :
    ∀ {l : List M}, (∀ x ∈ l, φ x = 0) → ctr φ (wedge (R := R) l) = 0
  | [], _ => ctr_one φ
  | x :: l, h => by
    rw [wedge_cons, ctr_ι_mul, h x List.mem_cons_self, zero_smul, zero_sub,
      ctr_wedge_eq_zero fun y hy => h y (List.mem_cons_of_mem _ hy), mul_zero, neg_zero]

theorem ctr_even_base {i : ℕ} (hi : i % 2 = 0) : ctr (Yf R n i) (base R n) = 0 :=
  ctr_wedge_eq_zero fun x hx => by
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx
    rw [Yf, if_pos hi, cur_zero_right]

/-- A spike does not change the empty network. -/
theorem map_spike_base {i : ℕ} (hi : i % 2 = 0) (t : R) :
    map (trans (av R n i) (Yf R n i) t) (base R n) = base R n := by
  rw [map_trans, der_apply, ctr_even_base hi, mul_zero, smul_zero, add_zero]

/-- Series connection. -/
theorem map_series_base {i j : ℕ} (hi : i % 2 = 1) (hin : i < 2 * n + 1) (hjn : j < 2 * n + 1)
    (hij : j = i + 1 ∨ j + 1 = i) {a b r : R} (hr : (1 + a * b) * r = 1) :
    map (trans (av R n j) (Yf R n j) a) (map (trans (av R n i) (Yf R n i) b) (base R n))
      = (1 + a * b) • map (trans (av R n i) (Yf R n i) (b * r)) (base R n) := by
  have hj : j % 2 = 0 := by omega
  have h1 : ctr (Yf R n j) (ctr (Yf R n i) (base R n)) = 0 := by
    refine (LinearMap.congr_fun (ctr_mul_comm (Yf R n j) (Yf R n i)) (base R n)).trans ?_
    change -(ctr (Yf R n i) (ctr (Yf R n j) (base R n))) = 0
    rw [ctr_even_base hj, map_zero, neg_zero]
  have h2 : ι R (av R n j) * ctr (Yf R n i) (base R n) = Yf R n i (av R n j) • base R n := by
    have h3 : ι R (av R n j) * base R n = 0 := by rw [av, if_pos hj]; exact ι_mul_base _
    have := ctr_ι_mul (Yf R n i) (av R n j) (base R n)
    rw [h3, map_zero, eq_comm, sub_eq_zero] at this
    exact this.symm
  have h4 : Yf R n j (av R n i) * Yf R n i (av R n j) = 1 := by
    rw [Yf_av _ _ hin, Yf_av _ _ hjn, es, es]
    rcases hij with rfl | rfl
    · rw [if_neg (by omega), if_pos rfl, if_neg (by omega), if_pos rfl, if_pos hj]; ring
    · rw [if_pos rfl, if_neg (by omega), if_neg (by omega), if_pos rfl, if_pos hj]; ring
  rw [map_trans (av R n j), map_trans (av R n i), map_trans (av R n i), der_apply, der_apply, map_add,
    ctr_even_base hj, zero_add, map_smul, ctr_ι_mul, h1, mul_zero, sub_zero, mul_smul_comm,
    mul_smul_comm, h2]
  set A := ι R (av R n i) * ctr (Yf R n i) (base R n)
  have h5 : a • b • Yf R n j (av R n i) • Yf R n i (av R n j) • base R n = (a * b) • base R n := by
    rw [smul_smul, smul_smul, smul_smul]; congr 1; linear_combination (a * b) * h4
  have h6 : (1 + a * b) • (b * r) • A = b • A := by
    rw [smul_smul]; congr 1; linear_combination b * hr
  rw [h5, smul_add, h6]; module

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The operations `vᵢ(t)`, `t > 0`. -/
def letter (K : Type*) [CommRing K] [LinearOrder K] (n i : ℕ) :
    Set (Module.End K (State K (Fin (n + 1)))) :=
  {g | ∃ t : K, 0 < t ∧ trans (av K n i) (Yf K n i) t = g}

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem braidRelations_vOp : Cells.BraidRelations (vOp (K := K) (n := n)) := by
  have h := Cells.braidRelations_expGen (stateForm_isAlt (K := K) (B := Fin (n + 1)))
    (isPath_statePath (K := K) (n := n))
  have e : ExpBraid.expGen (stateForm_isAlt (K := K) (B := Fin (n + 1))) (statePath K n)
      = vOp (K := K) (n := n) := funext fun i => funext fun t => expGen_statePath i t
  rwa [e] at h

theorem isBraid_letter (hpos : ∀ a : K, 0 < a → IsUnit a) : IsBraid (letter K n) (2 * n + 1) := by
  have H := braidRelations_vOp (K := K) (n := n)
  have hv : ∀ (i : ℕ) (hi : i < 2 * n + 1) (t : K),
      trans (av K n i) (Yf K n i) t = vOp (⟨i, hi⟩ : Fin (2 * n + 1)) t := fun i hi t =>
    (vOp_eq_trans (⟨i, hi⟩ : Fin (2 * n + 1)) t).symm
  have hbr : ∀ i j (hi : i < 2 * n + 1) (hj : j < 2 * n + 1), (i + 1 = j ∨ j + 1 = i) →
      letter K n i * letter K n j * letter K n i ⊆ letter K n j * letter K n i * letter K n j := by
    rintro i j hi hj hij _ ⟨_, ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩, _, ⟨c, hc, rfl⟩, rfl⟩
    have hS : 0 < a + c + a * b * c := by positivity
    obtain ⟨S', hS'⟩ := (hpos _ hS).exists_right_inv
    have hS0 : 0 < S' := (pos_iff_pos_of_mul_pos (by rw [hS']; exact one_pos : 0 < (a + c + a * b * c) * S')).mp hS
    refine ⟨_, ⟨_, ⟨b * c * S', by positivity, rfl⟩, _, ⟨a + c + a * b * c, hS, rfl⟩, rfl⟩, _,
      ⟨a * b * S', by positivity, rfl⟩, ?_⟩
    simp only [hv i hi, hv j hj]
    exact (H.braid ⟨i, hi⟩ ⟨j, hj⟩ hij a b c S' hS').symm
  refine ⟨fun i j hij hj => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · refine Set.Subset.antisymm ?_ ?_
    · rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
      refine ⟨_, ⟨b, hb, rfl⟩, _, ⟨a, ha, rfl⟩, ?_⟩
      simp only [hv i (by omega), hv j hj]
      exact H.far _ _ (Or.inr (by simp only; omega)) _ _
    · rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
      refine ⟨_, ⟨b, hb, rfl⟩, _, ⟨a, ha, rfl⟩, ?_⟩
      simp only [hv i (by omega), hv j hj]
      exact H.far _ _ (Or.inl (by simp only; omega)) _ _
  · rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
    refine ⟨a + b, add_pos ha hb, ?_⟩
    simp only [hv i hi]
    exact (H.add _ _ _).symm
  · exact Set.Subset.antisymm (hbr _ _ (by omega) hi (Or.inl rfl)) (hbr _ _ hi (by omega) (Or.inr rfl))

/-- The endomorphisms act on the exterior algebra. -/
@[reducible] def extAction (K M : Type*) [CommRing K] [AddCommGroup M] [Module K M] :
    MulAction (Module.End K M) (ExteriorAlgebra K M) where
  smul g x := map g x
  one_smul x := by change map (1 : Module.End K M) x = x; rw [Module.End.one_eq_id, map_id]; rfl
  mul_smul f g x := map_mul_apply f g x

attribute [local instance] extAction

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ext_smul_def (g : Module.End K (State K (Fin (n + 1))))
    (x : ExteriorAlgebra K (State K (Fin (n + 1)))) : g • x = map g x := rfl

/-- The positive multiples of the element of the empty network. -/
def baseSet (K : Type*) [CommRing K] [LinearOrder K] (n : ℕ) :
    Set (ExteriorAlgebra K (State K (Fin (n + 1)))) :=
  {x | ∃ r : K, 0 < r ∧ r • base K n = x}

theorem isBase_letter (hpos : ∀ a : K, 0 < a → IsUnit a) :
    IsBase (letter K n) (2 * n + 1) (baseSet K n) := by
  have key : ∀ i j, i % 2 = 1 → i < 2 * n + 1 → j < 2 * n + 1 → (j = i + 1 ∨ j + 1 = i) →
      (letter K n j * letter K n i) • baseSet K n ⊆ letter K n i • baseSet K n := by
    rintro i j h1 h2 h3 h4 _ ⟨_, ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩, _, ⟨r, hr, rfl⟩, rfl⟩
    have hab : 0 < 1 + a * b := by positivity
    obtain ⟨s, hs⟩ := (hpos _ hab).exists_right_inv
    have hs0 : 0 < s := (pos_iff_pos_of_mul_pos (by rw [hs]; exact one_pos : 0 < (1 + a * b) * s)).mp hab
    refine ⟨_, ⟨b * s, mul_pos hb hs0, rfl⟩, _, ⟨r * (1 + a * b), mul_pos hr hab, rfl⟩, ?_⟩
    simp only [ext_smul_def, map_smul, map_mul_apply]
    rw [map_series_base h1 h2 h3 h4 hs, smul_smul]
  refine ⟨?_, fun i h1 h2 => key i (i + 1) h1 (by omega) h2 (Or.inl rfl),
    fun i h1 h2 => key (i + 1) i (by omega) h2 (by omega) (Or.inr rfl)⟩
  rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨r, hr, rfl⟩, rfl⟩
  refine ⟨r, hr, ?_⟩
  simp only [ext_smul_def, map_smul]
  rw [map_spike_base rfl]

theorem exists_of_mem_seg : ∀ (q d : ℕ) {g : Module.End K (State K (Fin (n + 1)))},
    g ∈ seg (letter K n) d q → ∃ t : ℕ → K, (∀ i, 0 < t i) ∧ g = ops (Yf K n) (av K n) t d q
  | 0, _, g, h => ⟨fun _ => 1, fun _ => one_pos, h⟩
  | q + 1, d, g, h => by
    obtain ⟨_, ⟨a, ha, rfl⟩, g', hg', rfl⟩ := h
    obtain ⟨t, ht, rfl⟩ := exists_of_mem_seg q (d + 1) hg'
    have hc : ∀ (q d' : ℕ), d < d' → ops (Yf K n) (av K n) (fun i => if i = d then a else t i) d' q
        = ops (Yf K n) (av K n) t d' q := by
      intro q
      induction q with
      | zero => exact fun _ _ => rfl
      | succ q ih => exact fun d' h => by rw [ops, ops, ih _ (by omega), if_neg (by omega)]
    refine ⟨fun i => if i = d then a else t i, fun i => ?_, ?_⟩
    · simp only; split_ifs
      · exact ha
      · exact ht i
    · rw [ops, hc _ _ (by omega), if_pos rfl]

omit [IsStrictOrderedRing K] in
theorem mem_seg {t : ℕ → K} (ht : ∀ i, 0 < t i) : ∀ (q d : ℕ),
    ops (Yf K n) (av K n) t d q ∈ seg (letter K n) d q
  | 0, _ => Set.mem_one.mpr rfl
  | q + 1, d => Set.mul_mem_mul ⟨t d, ht d, rfl⟩ (mem_seg ht q (d + 1))

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem state_congr {t t' : ℕ → ℕ → K} : ∀ l, (∀ j ≤ l, t j = t' j) → state K n t l = state K n t' l
  | 0, _ => rfl
  | l + 1, h => by rw [state, state, h (l + 1) le_rfl, state_congr l fun j hj => h j (by omega)]

theorem mem_layers {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i) : ∀ l,
    state K n t l ∈ layers (letter K n) l • baseSet K n
  | 0 => by rw [layers, one_smul]; exact ⟨1, one_pos, one_smul _ _⟩
  | l + 1 => by
    rw [layers, mul_smul]
    exact Set.smul_mem_smul (mem_seg (ht _) _ _) (mem_layers ht l)

theorem exists_of_mem_layers : ∀ (l : ℕ) {x : ExteriorAlgebra K (State K (Fin (n + 1)))},
    x ∈ layers (letter K n) l • baseSet K n →
      ∃ r : K, 0 < r ∧ ∃ t : ℕ → ℕ → K, (∀ j i, 0 < t j i) ∧ x = r • state K n t l
  | 0, x, h => by
    rw [layers, one_smul] at h
    obtain ⟨r, hr, rfl⟩ := h
    exact ⟨r, hr, fun _ _ => 1, fun _ _ => one_pos, rfl⟩
  | l + 1, x, h => by
    rw [layers, mul_smul] at h
    obtain ⟨g, hg, y, hy, rfl⟩ := h
    obtain ⟨t, ht, rfl⟩ := exists_of_mem_seg _ _ hg
    obtain ⟨r, hr, t', ht', rfl⟩ := exists_of_mem_layers l hy
    refine ⟨r, hr, fun j => if j = l + 1 then t else t' j, fun j i => ?_, ?_⟩
    · simp only; split_ifs
      · exact ht i
      · exact ht' j i
    · have h1 : state K n (fun j => if j = l + 1 then t else t' j) l = state K n t' l :=
        state_congr l fun j hj => if_neg (by omega)
      simp only [ext_smul_def, map_smul]
      rw [state, h1, if_pos rfl]

/-- **The big cell is stable** under the operations `vᵢ(s)`. -/
theorem exists_state (hpos : ∀ a : K, 0 < a → IsUnit a) {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i)
    {i : ℕ} (hi : i < 2 * n + 1) {s : K} (hs : 0 < s) :
    ∃ r : K, 0 < r ∧ ∃ t' : ℕ → ℕ → K, (∀ j i, 0 < t' j i) ∧
      map (trans (av K n i) (Yf K n i) s) (state K n t n) = r • state K n t' n :=
  exists_of_mem_layers n ((isBraid_letter hpos).smul_layers_subset (isBase_letter hpos) n i (by omega)
    (by omega) (Set.smul_mem_smul ⟨s, hs, rfl⟩ (mem_layers ht n)))

end Ordered

end MathlibExt.Electrical.Response
