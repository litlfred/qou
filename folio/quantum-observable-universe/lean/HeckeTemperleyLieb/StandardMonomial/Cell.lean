import HeckeTemperleyLieb.StandardMonomial.Minor
import HeckeTemperleyLieb.DemazureTableaux
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Semi-invariant functions on Bruhat cells

Let `K` be an infinite domain. The *cell* of a permutation `w` of `{0, …, n}` is the set of the frames
`b e_{w 0}, …, b e_{w n}` with `b` upper triangular and no zero on the diagonal. If a semi-invariant
function vanishes on the cell of `w`, then it vanishes on the cell of every `u ≤ w` in the Bruhat order
(`Vanish.of_le`). The proof is an induction along `w ↦ s_i w`:

* the cell of `u` consists of limits `t → 0` of points of the cell of `s_i u` (`Vanish.of_sw_mul`);
* if `F` vanishes on the cell of `s_i u`, then every translate of `F` by `b s_i` vanishes on the cell of
  `u` (`Vanish.translate`).

-- Ref: [fulton1997] §10
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure

variable {K : Type*} [CommRing K] {n : ℕ}

/-- Upper triangular without zeros on the diagonal; `b y` is the image of the basis vector `e_y`. -/
structure Upper (b : Fin (n + 1) → Fin (n + 1) → K) : Prop where
  zero : ∀ y x, y < x → b y x = 0
  diag : ∀ y, b y y ≠ 0

/-- The frame `b e_{w 0}, …, b e_{w n}, 0, 0, …`. -/
def point (b : Fin (n + 1) → Fin (n + 1) → K) (w : Perm (Fin (n + 1))) (j : ℕ) : Fin (n + 1) → K :=
  if h : j < n + 1 then b (w ⟨j, h⟩) else 0

theorem point_coe (b : Fin (n + 1) → Fin (n + 1) → K) (w : Perm (Fin (n + 1))) (j : Fin (n + 1)) :
    point b w j = b (w j) := dif_pos j.2

/-- `F` is zero on the cell of `w`. -/
def Vanish (F : (ℕ → Fin (n + 1) → K) → K) (w : Perm (Fin (n + 1))) : Prop :=
  ∀ b, Upper b → F (point b w) = 0

/-- The linear map with `e_y ↦ b y`. -/
def lin (b : Fin (n + 1) → Fin (n + 1) → K) : (Fin (n + 1) → K) →ₗ[K] (Fin (n + 1) → K) where
  toFun v x := ∑ y, v y * b y x
  map_add' v v' := by funext x; simp [add_mul, Finset.sum_add_distrib]
  map_smul' t v := by funext x; simp [Finset.mul_sum, mul_assoc]

theorem lin_apply (b : Fin (n + 1) → Fin (n + 1) → K) (v : Fin (n + 1) → K) (x : Fin (n + 1)) :
    lin b v x = ∑ y, v y * b y x := rfl

theorem lin_single (b : Fin (n + 1) → Fin (n + 1) → K) (y : Fin (n + 1)) :
    lin b (Pi.single y 1) = b y := by
  funext x; simp [lin_apply, Pi.single_apply]

theorem lin_point (y b : Fin (n + 1) → Fin (n + 1) → K) (w : Perm (Fin (n + 1))) :
    (fun j => lin y (point b w j)) = point (fun x => lin y (b x)) w := by
  funext j
  unfold point
  split_ifs
  · rfl
  · exact map_zero _

theorem point_update (b : Fin (n + 1) → Fin (n + 1) → K) (u : Perm (Fin (n + 1))) (y : Fin (n + 1))
    (v : Fin (n + 1) → K) : point (update b y v) u = update (point b u) (u⁻¹ y : Fin (n + 1)) v := by
  funext j
  by_cases hj : j < n + 1
  · lift j to Fin (n + 1) using hj
    rw [point_coe]
    by_cases hp : u j = y
    · have hj : j = u⁻¹ y := by rw [← hp]; simp
      rw [hp, hj, update_self, update_self]
    · have hj : (j : ℕ) ≠ (u⁻¹ y : Fin (n + 1)) := fun e => hp (by rw [Fin.ext e]; simp)
      rw [update_of_ne hj, point_coe, update_of_ne hp]
  · rw [update_of_ne (fun e => hj (by rw [e]; exact Fin.isLt _)), point, point, dif_neg hj, dif_neg hj]

/-- A point of the cell of `s_i u` against a frame that differs in the place of `i + 1`. -/
theorem point_sw_mul {i : Fin n} {u : Perm (Fin (n + 1))} (c b : Fin (n + 1) → Fin (n + 1) → K)
    (v : Fin (n + 1) → K) (hc : ∀ x, x ≠ i.castSucc → x ≠ i.succ → b x = c x)
    (h1 : b i.succ = c i.castSucc) (h2 : b i.castSucc = v) :
    point b (sw i * u) = update (point c u) (u⁻¹ i.succ : Fin (n + 1)) v := by
  funext j
  by_cases hj : j < n + 1
  · lift j to Fin (n + 1) using hj
    rw [point_coe, Perm.mul_apply, sw]
    by_cases hq : u j = i.succ
    · have hj : j = u⁻¹ i.succ := by rw [← hq]; simp
      rw [hq, swap_apply_right, h2, hj, update_self]
    · have hj : (j : ℕ) ≠ (u⁻¹ i.succ : Fin (n + 1)) := fun e => hq (by rw [Fin.ext e]; simp)
      rw [update_of_ne hj, point_coe]
      by_cases hp : u j = i.castSucc
      · rw [hp, swap_apply_left, h1]
      · rw [swap_apply_of_ne_of_ne hp hq, hc _ hp hq]
  · rw [update_of_ne (fun e => hj (by rw [e]; exact Fin.isLt _)), point, point, dif_neg hj, dif_neg hj]

variable [IsDomain K]

theorem Vanish.of_sw_mul [Infinite K] {F : (ℕ → Fin (n + 1) → K) → K} {m : ℕ → ℕ} (hF : Semi F m)
    {i : Fin n} {u : Perm (Fin (n + 1))} (hu : Asc i u) (h : Vanish F (sw i * u)) : Vanish F u := by
  intro b hb
  obtain ⟨P, hP⟩ := hF.poly (point b u) (u⁻¹ i.castSucc : Fin (n + 1)) (b i.succ)
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)
  have key : ∀ t : K, t ≠ 0 → P.eval t = 0 := fun t ht => by
    rw [← hP]
    let c := update b i.castSucc (b i.castSucc + t • b i.succ)
    let b' := update b i.succ (b i.castSucc + t • b i.succ)
    have hb' : Upper b' := by
      refine ⟨fun y x hyx => ?_, fun y => ?_⟩
      · by_cases hy : y = i.succ
        · subst hy
          simp [b', hb.zero _ _ hyx, hb.zero _ _ (hlt.trans hyx)]
        · simp only [b', update_of_ne hy]; exact hb.zero _ _ hyx
      · by_cases hy : y = i.succ
        · subst hy
          simp [b', hb.zero _ _ hlt, hb.diag, ht]
        · simp only [b', update_of_ne hy]; exact hb.diag _
    have e0 : update (point b u) (u⁻¹ i.castSucc : Fin (n + 1))
        (point b u (u⁻¹ i.castSucc : Fin (n + 1)) + t • b i.succ) = point c u := by
      rw [point_update, point_coe, Perm.inv_def, Equiv.apply_symm_apply]
    rw [e0]
    have hv := h b' hb'
    have hc1 : c i.castSucc = b i.castSucc + t • b i.succ := update_self _ _ _
    have hc2 : c i.succ = b i.succ := update_of_ne hlt.ne' _ _
    rw [point_sw_mul c b' ((1 : K) • point c u (u⁻¹ i.castSucc : Fin (n + 1)) +
      (-t) • point c u (u⁻¹ i.succ : Fin (n + 1))) (fun x h1 h2 => by
        simp only [b', c, update_of_ne h1, update_of_ne h2])
      (by simp [b', c]) (by
        rw [point_coe, point_coe, Perm.inv_def, Equiv.apply_symm_apply, Perm.inv_def, Equiv.apply_symm_apply, hc1, hc2]
        simp [b', update_of_ne hlt.ne]), hF.col _ _ _ hu] at hv
    exact (mul_eq_zero.1 hv).resolve_left (pow_ne_zero _ (neg_ne_zero.2 ht))
  have hP0 : P = 0 := P.eq_zero_of_infinite_isRoot
    ((Set.finite_singleton (0 : K)).infinite_compl.mono fun t ht => key t ht)
  have := hP 0
  rw [hP0, Polynomial.eval_zero, zero_smul, add_zero, update_eq_self] at this
  exact this

theorem Vanish.translate {F : (ℕ → Fin (n + 1) → K) → K} {m : ℕ → ℕ} (hF : Semi F m)
    {i : Fin n} {u : Perm (Fin (n + 1))} (hu : Asc i u) (h : Vanish F (sw i * u))
    {b : Fin (n + 1) → Fin (n + 1) → K} (hb : Upper b) :
    Vanish (fun g => F fun j => lin (fun x => b (sw i x)) (g j)) u := by
  intro c hc
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)
  have hs1 : sw i i.castSucc = i.succ := swap_apply_left _ _
  have hs2 : sw i i.succ = i.castSucc := swap_apply_right _ _
  have hs : ∀ z, z ≠ i.castSucc → z ≠ i.succ → sw i z = z := fun z => swap_apply_of_ne_of_ne
  set y := lin fun x => b (sw i x) with hy
  let δ := c i.castSucc i.castSucc
  let a := c i.succ i.castSucc
  let b1 := update (update (fun x => y (c x)) i.succ (y (c i.castSucc))) i.castSucc
    (y ((-a) • c i.castSucc + δ • c i.succ))
  have hb1 : Upper b1 := by
    have hsv : ∀ z, z < i.castSucc ∨ i.succ < z → sw i z = z := fun z hz => hs z
      (by rcases hz with h | h <;> [exact h.ne; exact (hlt.trans h).ne'])
      (by rcases hz with h | h <;> [exact (h.trans hlt).ne; exact h.ne'])
    have htri : ∀ z, z < i.castSucc ∨ z = i.castSucc ∨ z = i.succ ∨ i.succ < z := fun z => by
      rcases lt_trichotomy z i.castSucc with h | h | h
      · exact .inl h
      · exact .inr (.inl h)
      · rcases (Fin.castSucc_lt_iff_succ_le.1 h).eq_or_lt with h | h
        · exact .inr (.inr (.inl h.symm))
        · exact .inr (.inr (.inr h))
    -- the coordinate `x` of `y v`, when all but one term are zero
    have hone : ∀ (v : Fin (n + 1) → K) (x z : Fin (n + 1)),
        (∀ z', z' ≠ z → v z' = 0 ∨ sw i z' < x) → y v x = v z * b (sw i z) x := fun v x z h => by
      rw [hy, lin_apply]
      refine Finset.sum_eq_single z (fun z' _ hz' => ?_) (by simp)
      rcases h z' hz' with h | h
      · rw [h, zero_mul]
      · rw [hb.zero _ _ h, mul_zero]
    have h1 : b1 i.succ = y (c i.castSucc) := by simp only [b1, update_of_ne hlt.ne', update_self]
    have h2 : b1 i.castSucc = y ((-a) • c i.castSucc + δ • c i.succ) := update_self _ _ _
    have h3 : ∀ x, x < i.castSucc ∨ i.succ < x → b1 x = y (c x) := fun x hx => by
      have e1 : x ≠ i.castSucc := by rcases hx with h | h <;> [exact h.ne; exact (hlt.trans h).ne']
      have e2 : x ≠ i.succ := by rcases hx with h | h <;> [exact (h.trans hlt).ne; exact h.ne']
      simp only [b1, update_of_ne e1, update_of_ne e2]
    have k1 : ∀ x, i.castSucc < x → ∀ z', z' ≠ i.castSucc → c i.castSucc z' = 0 ∨ sw i z' < x :=
      fun x hx z' hz' => by
        rcases htri z' with h | h | h | h
        · exact .inr (by rw [hsv z' (.inl h)]; exact h.trans hx)
        · exact absurd h hz'
        · exact .inl (hc.zero _ _ (h ▸ hlt))
        · exact .inl (hc.zero _ _ (hlt.trans h))
    have k2 : ∀ x, i.castSucc ≤ x → ∀ z', z' ≠ i.succ →
        ((-a) • c i.castSucc + δ • c i.succ) z' = 0 ∨ sw i z' < x := fun x hx z' hz' => by
      rcases htri z' with h | h | h | h
      · exact .inr (by rw [hsv z' (.inl h)]; exact h.trans_le hx)
      · refine .inl ?_
        rw [h, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
        show -a * δ + δ * a = 0
        ring
      · exact absurd h hz'
      · refine .inl ?_
        rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, hc.zero _ _ h, hc.zero _ _ (hlt.trans h),
          smul_zero, smul_zero, add_zero]
    have k3 : ∀ x0 x, x0 < i.castSucc ∨ i.succ < x0 → x0 ≤ x → ∀ z', z' ≠ x0 →
        c x0 z' = 0 ∨ sw i z' < x := fun x0 x h0 hx z' hz' => by
      rcases lt_or_gt_of_ne hz' with h | h
      · refine .inr (lt_of_lt_of_le ?_ hx)
        rcases htri z' with h' | h' | h' | h'
        · rwa [hsv z' (.inl h')]
        · rcases h0 with h0 | h0
          · exact absurd (h.trans h0) (h' ▸ lt_irrefl _)
          · rw [h', hs1]; exact h0
        · rcases h0 with h0 | h0
          · exact absurd ((h.trans h0).trans hlt) (h' ▸ lt_irrefl _)
          · rw [h', hs2]; exact hlt.trans h0
        · rwa [hsv z' (.inr h')]
      · exact .inl (hc.zero _ _ h)
    refine ⟨fun x0 x hx => ?_, fun x0 => ?_⟩
    · rcases htri x0 with h | h | h | h
      · rw [h3 x0 (.inl h), hone _ _ x0 (k3 _ _ (.inl h) hx.le), hsv x0 (.inl h), hb.zero _ _ hx,
          mul_zero]
      · subst h
        rw [h2, hone _ _ _ (k2 x hx.le), hs2, hb.zero _ _ hx, mul_zero]
      · subst h
        rw [h1, hone _ _ _ (k1 x (hlt.trans hx)), hs1, hb.zero _ _ hx, mul_zero]
      · rw [h3 x0 (.inr h), hone _ _ x0 (k3 _ _ (.inr h) hx.le), hsv x0 (.inr h), hb.zero _ _ hx,
          mul_zero]
    · rcases htri x0 with h | h | h | h
      · rw [h3 x0 (.inl h), hone _ _ x0 (k3 _ _ (.inl h) le_rfl), hsv x0 (.inl h)]
        exact mul_ne_zero (hc.diag _) (hb.diag _)
      · subst h
        rw [h2, hone _ _ _ (k2 _ le_rfl), hs2, Pi.add_apply, Pi.smul_apply, Pi.smul_apply,
          hc.zero _ _ hlt, smul_zero, zero_add]
        exact mul_ne_zero (mul_ne_zero (hc.diag _) (hc.diag _)) (hb.diag _)
      · subst h
        rw [h1, hone _ _ _ (k1 _ hlt), hs1]
        exact mul_ne_zero (hc.diag _) (hb.diag _)
      · rw [h3 x0 (.inr h), hone _ _ x0 (k3 _ _ (.inr h) le_rfl), hsv x0 (.inr h)]
        exact mul_ne_zero (hc.diag _) (hb.diag _)
  have hv := h b1 hb1
  rw [point_sw_mul (fun x => y (c x)) b1 _ (fun x h1 h2 => by
      simp only [b1, update_of_ne h1, update_of_ne h2])
    (by simp only [b1, update_of_ne hlt.ne', update_self]) (update_self _ _ _)] at hv
  have e : y ((-a) • c i.castSucc + δ • c i.succ) =
      (-a) • point (fun x => y (c x)) u (u⁻¹ i.castSucc : Fin (n + 1)) +
        δ • point (fun x => y (c x)) u (u⁻¹ i.succ : Fin (n + 1)) := by
    rw [point_coe, point_coe, Perm.inv_def, Equiv.apply_symm_apply, Perm.inv_def, Equiv.apply_symm_apply, map_add, map_smul, map_smul]
  rw [e, hF.col _ _ _ hu] at hv
  have := (mul_eq_zero.1 hv).resolve_left (pow_ne_zero _ (hc.diag _))
  simpa only [hy, lin_point] using this

theorem upper_single : Upper (fun y : Fin (n + 1) => (Pi.single y 1 : Fin (n + 1) → K)) :=
  ⟨fun y x h => Pi.single_eq_of_ne h.ne' _, fun y => by simp⟩

/-- **A semi-invariant function that vanishes on the cell of `w` vanishes on the cells below.** -/
theorem Vanish.of_le [Infinite K] {τ w : Perm (Fin (n + 1))} (hle : Le τ w)
    {F : (ℕ → Fin (n + 1) → K) → K} {m : ℕ → ℕ} (hF : Semi F m) (h : Vanish F w) : Vanish F τ := by
  induction w using perm_induction generalizing τ F with
  | h1 => rwa [eq_one_of_le_one hle]
  | hs i u hu ih =>
    have h1 : Le (down i τ) u := by
      have := hle.down i
      rwa [down, down, if_neg (show ¬ Asc i (sw i * u) from fun h' => (asc_sw_mul i u).1 h' hu),
        sw_mul_sw_mul] at this
    by_cases ht : Asc i τ
    · rw [down, if_pos ht] at h1
      exact ih h1 hF (h.of_sw_mul hF hu)
    · rw [down, if_neg ht] at h1
      intro b hb
      have h2 := ih h1 (hF.translate _) (h.translate hF hu hb) _ upper_single
      have e : (fun j => lin (fun x => b (sw i x))
          (point (fun y => (Pi.single y 1 : Fin (n + 1) → K)) (sw i * τ) j)) = point b τ := by
        rw [lin_point]
        funext j
        unfold point
        split_ifs
        · show lin (fun x => b (sw i x)) (Pi.single _ 1) = _
          rw [lin_single, Perm.mul_apply]
          simp [sw]
        · rfl
      rwa [e] at h2

end StandardMonomial
