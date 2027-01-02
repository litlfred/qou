/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.TentSupport

set_option autoImplicit false

/-!
# A surface moves along with its boundary

`SeifertSurface.exists_of_deltaEquiv` : **if `L` bounds a connected surface of Euler characteristic `χ` and `L'` is Δ-equivalent to `L`,
then a subdivision of `L'` bounds a connected surface of Euler characteristic `χ`.**

*Proof.* It is enough to do one Δ-move `[a, b] → [a, c] ∪ [c, b]`, in both directions. The push along `c - m`, for the midpoint `m` of `[a, b]`,
with a thin tent over the triangle, takes `[a, b]` to `[a, c] ∪ [c, b]` and fixes the other edges of the link. The push along `m - c`, with
the inverse tent, goes back.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- The edges of a subdivision cover the edges of the link. -/
lemma SubdividedBy.exists_piece {L K : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy L K) {a b : Fin 3 → ℝ}
    (hab : (a, b) ∈ L.dedges) {s : ℝ} (s0 : 0 ≤ s) (s1 : s < 1) :
    ∃ τ τ', 0 ≤ τ ∧ τ ≤ s ∧ s < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
  have inj : ∀ {τ τ' : ℝ}, pt a b τ = pt a b τ' → τ = τ' := fun {τ τ'} e => by
    have h1 : (τ - τ') • (b - a) = 0 := by
      have : (τ - τ') • (b - a) = pt a b τ - pt a b τ' := by unfold pt; module
      rw [this, e, sub_self]
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right (sub_ne_zero.2 (PolygonalLink.dedges_ne hab).symm))
  have next : ∀ {τ : ℝ}, 0 ≤ τ → τ < 1 → pt a b τ ∈ vset K → ∃ τ', τ < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
    rintro τ t0 t1 ⟨⟨x, y⟩, hxy, rfl⟩
    obtain ⟨a', b', hab', κ, κ', h0, h1, h2, e1, e2⟩ := h.edge _ hxy
    simp only at e1 e2
    have hee : (a, b) = (a', b') := by
      by_contra hne
      rcases L.dedges_meet hab hab' hne (pt_mem t0 t1.le) (e1 ▸ pt_mem h0 (by linarith)) with ⟨h3, -⟩ | ⟨-, h3⟩
      · have := inj (h3.trans pt_one.symm); linarith
      · have h4 : pt a' b' κ = b' := e1.symm.trans h3
        have h5 : (1 - κ) • (b' - a') = 0 := by
          have : b' - pt a' b' κ = (1 - κ) • (b' - a') := by unfold pt; module
          rw [← this, h4, sub_self]
        have h6 : b' = a' := sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h5).resolve_left (by linarith))
        exact PolygonalLink.dedges_ne hab' h6.symm
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hee
    exact ⟨κ', by rw [inj e1]; exact h1, h2, e2 ▸ hxy⟩
  have hfin : {τ : ℝ | 0 ≤ τ ∧ τ ≤ s ∧ pt a b τ ∈ vset K}.Finite :=
    ((vset_finite K).preimage fun x _ y _ e => inj e).subset fun τ hτ => hτ.2.2
  obtain ⟨q, hq⟩ := h.vtx _ hab
  obtain ⟨τ, ⟨t0, t1, t2⟩, hmax⟩ := hfin.exists_maximal ⟨0, le_rfl, s0, by rw [pt_zero]; exact ⟨_, hq, rfl⟩⟩
  obtain ⟨τ', h1, h2, h3⟩ := next t0 (by linarith) t2
  refine ⟨τ, τ', t0, t1, ?_, h2, h3⟩
  by_contra hc; push_neg at hc
  have := hmax ⟨by linarith, hc, end_mem_vset h3⟩ h1.le
  linarith

lemma pt_mem_openSegment {a b : Fin 3 → ℝ} {τ s τ' : ℝ} (h : τ < s) (h' : s < τ') : pt a b s ∈ openSegment ℝ (pt a b τ) (pt a b τ') := by
  have h0 : 0 < τ' - τ := by linarith
  have e : (s - τ) / (τ' - τ) * (τ' - τ) = s - τ := div_mul_cancel₀ _ h0.ne'
  have k0 : 0 < (s - τ) / (τ' - τ) := div_pos (by linarith) h0
  have k1 : (s - τ) / (τ' - τ) < 1 := (div_lt_one h0).2 (by linarith)
  set r := (s - τ) / (τ' - τ)
  refine ⟨1 - r, r, by linarith, k0, by ring, ?_⟩
  have : s = τ + r * (τ' - τ) := by linarith
  rw [this]; unfold pt; module

namespace Coords

variable {a b c : Fin 3 → ℝ} (C : Coords a b c) (N : ℝ)

/-- A sign. -/
def sg (s : Bool) : ℝ := if s then 1 else -1

lemma sg_mem (s : Bool) : sg s ∈ ({1, -1} : Set ℝ) := by cases s <;> simp [sg]

/-- The coefficient of `v`. -/
noncomputable def cf (N : ℝ) (s : Bool) : ℝ := if s then N else -(N / (N + 1))

/-- The linear parts of the functions that define `Inside N`, times factors `k`. -/
noncomputable def phi (k : Bool → ℝ) (i : Bool × Bool × Bool) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
  k i.2.2 • (sg i.1 • ((2 : ℝ) • C.U + C.V) + (sg i.2.1 * N) • C.W + cf N i.2.2 • C.V)

/-- The constants. -/
noncomputable def con (k : Bool → ℝ) (i : Bool × Bool × Bool) : ℝ := k i.2.2 * (1 - sg i.1) - C.phi N k i a

variable {C N}

lemma phi_con (k : Bool → ℝ) (i : Bool × Bool × Bool) (x : Fin 3 → ℝ) : C.phi N k i x + C.con N k i =
    k i.2.2 * (C.A (sg i.1) x + sg i.2.1 * (N * C.W (x - a)) + cf N i.2.2 * C.V (x - a)) := by
  have : C.phi N k i x + C.con N k i = C.phi N k i (x - a) + k i.2.2 * (1 - sg i.1) := by rw [map_sub, con]; ring
  rw [this]
  unfold phi A
  simp only [LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul]
  ring

lemma phi_apex (k : Bool → ℝ) (i : Bool × Bool × Bool) : C.phi N k i (c - pt a b (1 / 2)) = k i.2.2 * cf N i.2.2 := by
  have e : c - pt a b (1 / 2) = (c - a) - (1 / 2 : ℝ) • (b - a) := by unfold pt; module
  rw [e]
  unfold phi
  simp only [LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul, map_sub C.U (c - a), map_sub C.V (c - a), map_sub C.W (c - a), map_smul,
    C.Ub, C.Vb, C.Wb, C.Uc, C.Vc, C.Wc]
  ring

/-- Outside of `Inside N` the push does not move the points. -/
lemma push_outside {k : Bool → ℝ} (hk : ∀ s, 0 < k s) {e x : Fin 3 → ℝ} (h : ¬C.Inside N x) : tentPush (C.phi N k) (C.con N k) e x = x := by
  unfold Inside at h
  push_neg at h
  obtain ⟨σ, hσ, τ, hτ, h⟩ := h
  have sgn : ∀ σ ∈ ({1, -1} : Set ℝ), ∃ s, sg s = σ := by rintro σ (rfl | rfl); exacts [⟨true, rfl⟩, ⟨false, rfl⟩]
  obtain ⟨s, rfl⟩ := sgn σ hσ
  obtain ⟨t, rfl⟩ := sgn τ hτ
  by_cases h1 : 0 < C.A (sg s) x + sg t * (N * C.W (x - a)) + N * C.V (x - a)
  · refine push_eq_self (i := (s, t, false)) ?_
    rw [phi_con]
    refine mul_nonpos_of_nonneg_of_nonpos (hk _).le ?_
    have := h h1
    change _ + -(N / (N + 1)) * _ ≤ 0
    linarith
  · refine push_eq_self (i := (s, t, true)) ?_
    rw [phi_con]
    refine mul_nonpos_of_nonneg_of_nonpos (hk _).le ?_
    push_neg at h1; exact h1

/-- The value of the tent in the plane of the triangle, at the place where the function with index `i` is least. -/
lemma tent_plane {k : Bool → ℝ} {x : Fin 3 → ℝ} (hW : C.W (x - a) = 0) (s r : Bool)
    (h : ∀ s' r', k r * (C.A (sg s) x + cf N r * C.V (x - a)) ≤ k r' * (C.A (sg s') x + cf N r' * C.V (x - a)))
    (h0 : 0 ≤ k r * (C.A (sg s) x + cf N r * C.V (x - a))) :
    tent (C.phi N k) (C.con N k) x = k r * (C.A (sg s) x + cf N r * C.V (x - a)) := by
  have e : ∀ i, C.phi N k i x + C.con N k i = k i.2.2 * (C.A (sg i.1) x + cf N i.2.2 * C.V (x - a)) := fun i => by rw [phi_con, hW]; ring
  rw [tent_eq (i := (s, true, r)) (fun j => by rw [e, e]; exact h _ _) (by rw [e]; exact h0), e]

/-- The push along `c - m`. -/
noncomputable def up (C : Coords a b c) (N : ℝ) : (Fin 3 → ℝ) → Fin 3 → ℝ := tentPush (C.phi N fun _ => 1) (C.con N fun _ => 1) (c - pt a b (1 / 2))

/-- The factors for the inverse. -/
noncomputable def kInv (N : ℝ) (s : Bool) : ℝ := if s then 1 / (N + 1) else N + 1

/-- The push along `m - c`. -/
noncomputable def down (C : Coords a b c) (N : ℝ) : (Fin 3 → ℝ) → Fin 3 → ℝ := tentPush (C.phi N (kInv N)) (C.con N (kInv N)) (pt a b (1 / 2) - c)

lemma kInv_pos (hN : 1 ≤ N) (s : Bool) : 0 < kInv N s := by
  cases s
  · change 0 < N + 1; linarith
  · exact one_div_pos.2 (by linarith)

lemma ratio_bounds (hN : 1 ≤ N) : 0 < N / (N + 1) ∧ N / (N + 1) < 1 := ⟨div_pos (by linarith) (by linarith), (div_lt_one (by linarith)).2 (by linarith)⟩

lemma up_slope (hN : 1 ≤ N) (i : Bool × Bool × Bool) : -1 < C.phi N (fun _ => 1) i (c - pt a b (1 / 2)) := by
  rw [phi_apex, one_mul]
  obtain ⟨h1, h2⟩ := ratio_bounds hN
  obtain ⟨i, j, k⟩ := i
  cases k
  · change -1 < -(N / (N + 1)); linarith
  · change -1 < N; linarith

lemma down_slope (hN : 1 ≤ N) (i : Bool × Bool × Bool) : -1 < C.phi N (kInv N) i (pt a b (1 / 2) - c) := by
  rw [← neg_sub, map_neg, phi_apex]
  obtain ⟨h1, h2⟩ := ratio_bounds hN
  obtain ⟨i, j, k⟩ := i
  cases k
  · change -1 < -((N + 1) * -(N / (N + 1)))
    have : (N + 1) * (N / (N + 1)) = N := mul_div_cancel₀ _ (by linarith)
    rw [mul_neg, this]; linarith
  · change -1 < -(1 / (N + 1) * N)
    rw [one_div_mul_eq_div]; linarith

lemma up_pt {κ : ℝ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) : (κ ≤ 1 / 2 → C.up N (pt a b κ) = pt a c (2 * κ)) ∧
    (1 / 2 ≤ κ → C.up N (pt a b κ) = pt c b (2 * κ - 1)) := by
  have e : pt a b κ - a = κ • (b - a) := by unfold pt; module
  have eU : C.U (pt a b κ - a) = κ := by rw [e, map_smul, C.Ub, smul_eq_mul, mul_one]
  have eV : C.V (pt a b κ - a) = 0 := by rw [e, map_smul, C.Vb, smul_zero]
  have eW : C.W (pt a b κ - a) = 0 := by rw [e, map_smul, C.Wb, smul_zero]
  have eA : ∀ s, C.A (sg s) (pt a b κ) = 1 + sg s * (2 * κ - 1) := fun s => by unfold A; rw [eU, eV, add_zero]
  constructor
  · intro h
    rw [up, tentPush, tent_plane eW true true (fun s' r' => by
      rw [eA, eA, eV]; cases s' <;> simp only [sg, if_true, Bool.false_eq_true, if_false] <;> linarith) (by rw [eA, eV]; simp only [sg, if_true]; linarith),
      eA, eV]
    simp only [sg, if_true]
    unfold pt; module
  · intro h
    rw [up, tentPush, tent_plane eW false true (fun s' r' => by
      rw [eA, eA, eV]; cases s' <;> simp only [sg, if_true, Bool.false_eq_true, if_false] <;> linarith)
      (by rw [eA, eV]; simp only [sg, Bool.false_eq_true, if_false]; linarith), eA, eV]
    simp only [sg, Bool.false_eq_true, if_false]
    unfold pt; module

/-- The inverse tent on the two upper sides of the triangle: there `v` is the least of `1 ± 2 s`. -/
lemma down_tent (hN : 1 ≤ N) {x : Fin 3 → ℝ} (hW : C.W (x - a) = 0) (hV : 0 ≤ C.V (x - a)) (s : Bool) (h : C.A (sg s) x = C.V (x - a))
    (h' : ∀ s', C.V (x - a) ≤ C.A (sg s') x) : tent (C.phi N (kInv N)) (C.con N (kInv N)) x = C.V (x - a) := by
  have hN1 : 0 < N + 1 := by linarith
  have g : ∀ r A v : ℝ, r = r → kInv N true * (A + cf N true * v) = (A + N * v) / (N + 1) := fun r A v _ => by
    change 1 / (N + 1) * (A + N * v) = _; rw [one_div_mul_eq_div]
  have g' : ∀ A v : ℝ, kInv N false * (A + cf N false * v) = (N + 1) * A - N * v := fun A v => by
    change (N + 1) * (A + -(N / (N + 1)) * v) = _
    have : (N + 1) * (N / (N + 1)) = N := mul_div_cancel₀ _ hN1.ne'
    linear_combination (-v) * this
  have val : kInv N false * (C.A (sg s) x + cf N false * C.V (x - a)) = C.V (x - a) := by rw [g', h]; ring
  rw [tent_plane hW s false (fun s' r' => ?_) (by rw [val]; exact hV), val]
  rw [val]
  have h2 := h' s'
  cases r'
  · rw [g']
    have := mul_le_mul_of_nonneg_left h2 hN1.le
    linarith
  · rw [g 0 _ _ rfl, le_div_iff₀ hN1]
    linarith

lemma down_pt_left (hN : 1 ≤ N) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : C.down N (pt a c t) = pt a b (t / 2) := by
  have e : pt a c t - a = t • (c - a) := by unfold pt; module
  have eU : C.U (pt a c t - a) = 0 := by rw [e, map_smul, C.Uc, smul_zero]
  have eV : C.V (pt a c t - a) = t := by rw [e, map_smul, C.Vc, smul_eq_mul, mul_one]
  have eW : C.W (pt a c t - a) = 0 := by rw [e, map_smul, C.Wc, smul_zero]
  have eA : ∀ s, C.A (sg s) (pt a c t) = 1 + sg s * (t - 1) := fun s => by unfold A; rw [eU, eV]; ring
  rw [down, tentPush, down_tent hN eW (by rw [eV]; exact h0) true (by rw [eA, eV]; simp only [sg, if_true]; ring)
    (fun s' => by rw [eA, eV]; cases s' <;> simp only [sg, if_true, Bool.false_eq_true, if_false] <;> linarith), eV]
  unfold pt; module

lemma down_pt_right (hN : 1 ≤ N) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : C.down N (pt c b t) = pt a b ((1 + t) / 2) := by
  have e : pt c b t - a = (1 - t) • (c - a) + t • (b - a) := by unfold pt; module
  have eU : C.U (pt c b t - a) = t := by rw [e, map_add, map_smul, map_smul, C.Uc, C.Ub]; simp
  have eV : C.V (pt c b t - a) = 1 - t := by rw [e, map_add, map_smul, map_smul, C.Vc, C.Vb]; simp
  have eW : C.W (pt c b t - a) = 0 := by rw [e, map_add, map_smul, map_smul, C.Wc, C.Wb]; simp
  have eA : ∀ s, C.A (sg s) (pt c b t) = 1 + sg s * t := fun s => by unfold A; rw [eU, eV]; ring
  rw [down, tentPush, down_tent hN eW (by rw [eV]; linarith) false (by rw [eA, eV]; simp only [sg, Bool.false_eq_true, if_false]; ring)
    (fun s' => by rw [eA, eV]; cases s' <;> simp only [sg, if_true, Bool.false_eq_true, if_false] <;> linarith), eV]
  unfold pt; module

end Coords

namespace SeifertSurface

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b c : Fin 3 → ℝ}

/-- `L` has a subdivision that bounds a surface of Euler characteristic `χ`, simple and connected. -/
def Bounds (L : PolygonalLink ℝ (Fin 3 → ℝ)) (χ : ℤ) : Prop :=
  ∃ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface K), SubdividedBy L K ∧ S.Simple ∧ S.Connected ∧ S.euler = χ

lemma dedges_subset_pdir {K : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface K) : K.dedges ⊆ S.pdir := by
  rw [S.boundary]; rintro e ⟨i, k, rfl, -⟩; exact ⟨i, k, rfl⟩

/-- The Δ-move is either across a triangle or puts a vertex on the edge. -/
lemma frame_or (h : IsDelta L L' a b c) : Frame ℝ a b c ∨ ∃ r : ℝ, 0 < r ∧ r < 1 ∧ c = pt a b r := by
  by_cases hF : Frame ℝ a b c
  · exact Or.inl hF
  right
  unfold Frame at hF
  push_neg at hF
  obtain ⟨u, v, e, hn⟩ := hF
  have hab : b - a ≠ 0 := sub_ne_zero.2 h.ab.symm
  have hv : v ≠ 0 := by
    rintro rfl
    rw [zero_smul, add_zero, smul_eq_zero] at e
    exact hn (e.resolve_right hab) rfl
  obtain ⟨r, rfl⟩ : ∃ r, c = pt a b r := by
    refine ⟨-(u / v), ?_⟩
    have h1 : v • (c - a) = v • (-(u / v) • (b - a)) := by
      rw [smul_smul, mul_neg, mul_div_cancel₀ _ hv, neg_smul]
      exact eq_neg_of_add_eq_zero_right e
    have h2 := smul_right_injective _ hv h1
    unfold pt; rw [← sub_eq_iff_eq_add']; exact h2
  refine ⟨r, ?_, ?_, rfl⟩
  · by_contra hr
    push_neg at hr
    -- `a` lies in both segments
    have h1 : a ∈ segment ℝ (pt a b r) b := by
      refine ⟨1 / (1 - r), -r / (1 - r), one_div_nonneg.2 (by linarith), div_nonneg (by linarith) (by linarith), ?_, ?_⟩
      · rw [← add_div]; exact div_self (by linarith)
      · have h3 : (1 / (1 - r)) * (1 - r) = 1 := one_div_mul_cancel (by linarith)
        have h4 : -r / (1 - r) = 1 - 1 / (1 - r) := by
          rw [eq_sub_iff_add_eq, ← add_div]; exact (div_eq_one_iff_eq (by linarith)).2 (by ring)
        rw [h4]; generalize 1 / (1 - r) = q at h3
        have : a - (q • pt a b r + (1 - q) • b) = (q * (1 - r) - 1) • (b - a) := by unfold pt; module
        rw [h3, sub_self, zero_smul] at this
        exact (sub_eq_zero.1 this).symm
    exact h.ca (h.seg ⟨left_mem_segment ℝ _ _, h1⟩).symm
  · by_contra hr
    push_neg at hr
    have h1 : b ∈ segment ℝ a (pt a b r) := by
      have hr0 : r ≠ 0 := by linarith
      refine ⟨1 - 1 / r, 1 / r, sub_nonneg.2 ((div_le_one (by linarith)).2 hr), one_div_nonneg.2 (by linarith), by ring, ?_⟩
      have h3 : 1 / r * r = 1 := one_div_mul_cancel hr0
      generalize 1 / r = q at h3 ⊢
      have : (1 - q) • a + q • pt a b r - b = (q * r - 1) • (b - a) := by unfold pt; module
      rw [h3, sub_self, zero_smul] at this
      exact sub_eq_zero.1 this
    exact h.cb_ne (h.seg ⟨h1, right_mem_segment ℝ _ _⟩).symm

/-- A point on an edge of `L` that is not inside an edge of the subdivision is one of its vertices. -/
lemma vertex_of_not_inside {K : PolygonalLink ℝ (Fin 3 → ℝ)} (hK : SubdividedBy L K) (hab : (a, b) ∈ L.dedges) {r : ℝ}
    (r0 : 0 < r) (r1 : r < 1) (h : ∀ f ∈ K.dedges, pt a b r ∉ openSegment ℝ f.1 f.2) : pt a b r ∈ vset K := by
  obtain ⟨τ, τ', -, h1, h2, -, h3⟩ := hK.exists_piece hab r0.le r1
  rcases h1.lt_or_eq with h1 | rfl
  · exact (h _ h3 (pt_mem_openSegment h1 h2)).elim
  · exact ⟨_, h3, rfl⟩

/-- The push along `c - m` takes a subdivision of `L`, with the middle of `[a, b]` as a vertex, to a subdivision of `L'`. -/
theorem _root_.QOU.MathlibExt.PL.PolygonalLink.IsDelta.subdivided_up (h : IsDelta L L' a b c) {C : Coords a b c} {N : ℝ}
    (hout : ∀ f ∈ L.dedges, f ≠ (a, b) → ∀ x ∈ segment ℝ f.1 f.2, ¬C.Inside N x) {K₁ K₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hK₁ : SubdividedBy L K₁) (h1 : ∀ f ∈ K₁.dedges, pt a b (1 / 2) ∉ openSegment ℝ f.1 f.2)
    (h2 : K₂.dedges = Prod.map (C.up N) (C.up N) '' K₁.dedges) : SubdividedBy L' K₂ := by
  have mem' : ∀ {f}, f ∈ L.dedges → f ≠ (a, b) → f ∈ L'.dedges := fun h1 h2 => by rw [h.eq]; exact Or.inl ⟨h1, h2⟩
  have hm := vertex_of_not_inside hK₁ h.mem (r := 1 / 2) (by norm_num) (by norm_num) h1
  have fix : ∀ f ∈ L.dedges, f ≠ (a, b) → ∀ x ∈ segment ℝ f.1 f.2, C.up N x = x := fun f hf hne x hx =>
    Coords.push_outside (fun _ => one_pos) (hout f hf hne x hx)
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · have : ∃ x ∈ vset K₁, C.up N x = e.1 := by
      rw [h.eq] at he
      rcases he with ⟨he, hne⟩ | rfl | rfl
      · obtain ⟨q, hq⟩ := hK₁.vtx e he
        exact ⟨e.1, ⟨_, hq, rfl⟩, fix e he hne _ (left_mem_segment ℝ _ _)⟩
      · obtain ⟨q, hq⟩ := hK₁.vtx _ h.mem
        refine ⟨a, ⟨_, hq, rfl⟩, ?_⟩
        have := (Coords.up_pt (C := C) (N := N) le_rfl zero_le_one).1 (by norm_num)
        rwa [mul_zero, pt_zero, pt_zero] at this
      · refine ⟨_, hm, ?_⟩
        rw [(Coords.up_pt (C := C) (N := N) (κ := 1 / 2) (by norm_num) (by norm_num)).2 le_rfl]; norm_num
    obtain ⟨_, ⟨⟨x, q⟩, hx, rfl⟩, hx'⟩ := this
    exact ⟨C.up N q, by rw [h2]; exact ⟨_, hx, Prod.ext hx' rfl⟩⟩
  · rw [h2] at he
    obtain ⟨⟨x, y⟩, hxy, rfl⟩ := he
    obtain ⟨a', b', hab', τ, τ', t0, t1, t2, e1, e2⟩ := hK₁.edge _ hxy
    simp only at e1 e2
    change ∃ a b, (a, b) ∈ L'.dedges ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ C.up N x = pt a b τ ∧ C.up N y = pt a b τ'
    by_cases hne : (a', b') = (a, b)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hne
      have hin := h1 _ hxy
      simp only at hin
      by_cases hh : τ' ≤ 1 / 2
      · refine ⟨_, _, h.ac, 2 * τ, 2 * τ', by linarith, by linarith, by linarith, ?_, ?_⟩
        · rw [e1]; exact (Coords.up_pt t0 (by linarith)).1 (by linarith)
        · rw [e2]; exact (Coords.up_pt (by linarith) t2).1 hh
      · have hh' : 1 / 2 ≤ τ := by
          by_contra hcon
          push_neg at hh hcon
          exact hin (by rw [e1, e2]; exact pt_mem_openSegment hcon hh)
        refine ⟨_, _, h.cb, 2 * τ - 1, 2 * τ' - 1, by linarith, by linarith, by linarith, ?_, ?_⟩
        · rw [e1]; exact (Coords.up_pt t0 (by linarith)).2 hh'
        · rw [e2]; exact (Coords.up_pt (by linarith) t2).2 (by linarith)
    · refine ⟨a', b', mem' hab' hne, τ, τ', t0, t1, t2, ?_, ?_⟩
      · rw [e1]; exact fix _ hab' hne _ (pt_mem t0 (by linarith))
      · rw [e2]; exact fix _ hab' hne _ (pt_mem (by linarith) t2)

/-- The push along `m - c` takes a subdivision of `L'` to a subdivision of `L`. -/
theorem _root_.QOU.MathlibExt.PL.PolygonalLink.IsDelta.subdivided_down (h : IsDelta L L' a b c) {C : Coords a b c} {N : ℝ} (hN : 1 ≤ N)
    (hout : ∀ f ∈ L.dedges, f ≠ (a, b) → ∀ x ∈ segment ℝ f.1 f.2, ¬C.Inside N x) {K₁ K₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hK₁ : SubdividedBy L' K₁) (h2 : K₂.dedges = Prod.map (C.down N) (C.down N) '' K₁.dedges) : SubdividedBy L K₂ := by
  have fix : ∀ f ∈ L.dedges, f ≠ (a, b) → ∀ x ∈ segment ℝ f.1 f.2, C.down N x = x := fun f hf hne x hx =>
    Coords.push_outside (Coords.kInv_pos hN) (hout f hf hne x hx)
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · have : ∃ x ∈ vset K₁, C.down N x = e.1 := by
      by_cases hne : e = (a, b)
      · subst hne
        obtain ⟨q, hq⟩ := hK₁.vtx _ h.ac
        refine ⟨a, ⟨_, hq, rfl⟩, ?_⟩
        have := Coords.down_pt_left (C := C) hN le_rfl zero_le_one
        rwa [zero_div, pt_zero, pt_zero] at this
      · obtain ⟨q, hq⟩ := hK₁.vtx e (by rw [h.eq]; exact Or.inl ⟨he, hne⟩)
        exact ⟨e.1, ⟨_, hq, rfl⟩, fix e he hne _ (left_mem_segment ℝ _ _)⟩
    obtain ⟨_, ⟨⟨x, q⟩, hx, rfl⟩, hx'⟩ := this
    exact ⟨C.down N q, by rw [h2]; exact ⟨_, hx, Prod.ext hx' rfl⟩⟩
  · rw [h2] at he
    obtain ⟨⟨x, y⟩, hxy, rfl⟩ := he
    obtain ⟨a', b', hab', τ, τ', t0, t1, t2, e1, e2⟩ := hK₁.edge _ hxy
    simp only at e1 e2
    change ∃ a b, (a, b) ∈ L.dedges ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ C.down N x = pt a b τ ∧ C.down N y = pt a b τ'
    rw [h.eq] at hab'
    rcases hab' with ⟨hab', hne⟩ | hab' | hab'
    · refine ⟨a', b', hab', τ, τ', t0, t1, t2, ?_, ?_⟩
      · rw [e1]; exact fix _ hab' hne _ (pt_mem t0 (by linarith))
      · rw [e2]; exact fix _ hab' hne _ (pt_mem (by linarith) t2)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hab'
      refine ⟨_, _, h.mem, τ / 2, τ' / 2, by linarith, by linarith, by linarith, ?_, ?_⟩
      · rw [e1]; exact Coords.down_pt_left hN t0 (by linarith)
      · rw [e2]; exact Coords.down_pt_left hN (by linarith) t2
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hab'
      refine ⟨_, _, h.mem, (1 + τ) / 2, (1 + τ') / 2, by linarith, by linarith, by linarith, ?_, ?_⟩
      · rw [e1]; exact Coords.down_pt_right hN t0 (by linarith)
      · rw [e2]; exact Coords.down_pt_right hN (by linarith) t2

/-- A subdivision with `c`, a point inside `[a, b]`, as a vertex is a subdivision of the link with this vertex. -/
theorem _root_.QOU.MathlibExt.PL.PolygonalLink.IsDelta.subdivided_vertex {r : ℝ} (h : IsDelta L L' a b (pt a b r)) (r0 : 0 < r) (r1 : r < 1)
    {K₁ : PolygonalLink ℝ (Fin 3 → ℝ)} (hK₁ : SubdividedBy L K₁) (h1 : ∀ f ∈ K₁.dedges, pt a b r ∉ openSegment ℝ f.1 f.2) :
    SubdividedBy L' K₁ := by
  have mem' : ∀ {f}, f ∈ L.dedges → f ≠ (a, b) → f ∈ L'.dedges := fun h1 h2 => by rw [h.eq]; exact Or.inl ⟨h1, h2⟩
  have hm := vertex_of_not_inside hK₁ h.mem r0 r1 h1
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · rw [h.eq] at he
    rcases he with ⟨he, -⟩ | rfl | rfl
    · exact hK₁.vtx e he
    · exact hK₁.vtx (a, b) h.mem
    · obtain ⟨⟨x, q⟩, hx, e⟩ := hm
      exact ⟨q, by rw [← e]; exact hx⟩
  · obtain ⟨a', b', hab', τ, τ', t0, t1, t2, e1, e2⟩ := hK₁.edge _ he
    by_cases hne : (a', b') = (a, b)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hne
      have hin := h1 _ he
      by_cases hh : τ' ≤ r
      · refine ⟨_, _, h.ac, τ / r, τ' / r, div_nonneg t0 r0.le, (div_lt_div_iff_of_pos_right r0).2 t1, (div_le_one r0).2 hh, ?_, ?_⟩
        · rw [e1]; exact pt_left r0
        · rw [e2]; exact pt_left r0
      · have hh' : r ≤ τ := by
          by_contra hcon
          push_neg at hh hcon
          exact hin (by rw [e1, e2]; exact pt_mem_openSegment hcon hh)
        have r2 : 0 < 1 - r := by linarith
        refine ⟨_, _, h.cb, (τ - r) / (1 - r), (τ' - r) / (1 - r), div_nonneg (by linarith) r2.le,
          (div_lt_div_iff_of_pos_right r2).2 (by linarith), (div_le_one r2).2 (by linarith), ?_, ?_⟩
        · rw [e1]; exact pt_right r1
        · rw [e2]; exact pt_right r1
    · exact ⟨a', b', mem' hab' hne, τ, τ', t0, t1, t2, e1, e2⟩

/-- A new vertex inside an edge gives a subdivision. -/
theorem _root_.QOU.MathlibExt.PL.PolygonalLink.IsDelta.subdividedBy {r : ℝ} (h : IsDelta L L' a b (pt a b r)) (r0 : 0 < r) (r1 : r < 1) :
    SubdividedBy L L' := by
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · by_cases hne : e = (a, b)
    · subst hne; exact ⟨_, h.ac⟩
    · exact ⟨e.2, by rw [h.eq]; exact Or.inl ⟨he, hne⟩⟩
  · rw [h.eq] at he
    rcases he with ⟨he, -⟩ | rfl | rfl
    · exact ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩
    · exact ⟨_, _, h.mem, 0, r, le_rfl, r0, r1.le, pt_zero.symm, rfl⟩
    · exact ⟨_, _, h.mem, r, 1, r0.le, r1, le_rfl, rfl, pt_one.symm⟩

/-- **The surface follows a Δ-move forward.** -/
theorem bounds_forward (h : IsDelta L L' a b c) {χ : ℤ} : Bounds L χ → Bounds L' χ := by
  rintro ⟨K, S, hK, hs, hc, rfl⟩
  rcases frame_or h with hF | ⟨r, r0, r1, rfl⟩
  · obtain ⟨C⟩ := exists_coords hF
    obtain ⟨N₀, hN₀⟩ := h.exists_outside C
    set N := max 1 N₀
    have hN : 1 ≤ N := le_max_left _ _
    obtain ⟨K₁, S₁, K₂, S₂, r₁, h1, h2, h3, h4, h5, -⟩ := S.exists_push (Coords.up_slope (C := C) hN) hs (Set.finite_singleton (pt a b (1 / 2)))
    have hK₁ := hK.trans r₁.sub
    exact ⟨K₂, S₂, h.subdivided_up (hN₀ N (le_max_right _ _)) hK₁ (fun f hf => h1 f (S₁.dedges_subset_pdir hf) _ rfl) h2, h3,
      h4 (r₁.conn hc), h5.trans r₁.euler⟩
  · obtain ⟨K₁, S₁, r₁, h1, -⟩ := S.exists_vertices (Set.finite_singleton (pt a b r)) hs
    have hK₁ := hK.trans r₁.sub
    exact ⟨K₁, S₁, h.subdivided_vertex r0 r1 hK₁ fun f hf => h1 f (S₁.dedges_subset_pdir hf) _ rfl, r₁.simple, r₁.conn hc, r₁.euler⟩

/-- **The surface follows a Δ-move backward.** -/
theorem bounds_backward (h : IsDelta L L' a b c) {χ : ℤ} : Bounds L' χ → Bounds L χ := by
  rintro ⟨K, S, hK, hs, hc, rfl⟩
  rcases frame_or h with hF | ⟨r, r0, r1, rfl⟩
  · obtain ⟨C⟩ := exists_coords hF
    obtain ⟨N₀, hN₀⟩ := h.exists_outside C
    set N := max 1 N₀
    have hN : 1 ≤ N := le_max_left _ _
    obtain ⟨K₁, S₁, K₂, S₂, r₁, h1, h2, h3, h4, h5, -⟩ := S.exists_push (Coords.down_slope (C := C) hN) hs Set.finite_empty
    have hK₁ := hK.trans r₁.sub
    exact ⟨K₂, S₂, h.subdivided_down hN (hN₀ N (le_max_right _ _)) hK₁ h2, h3, h4 (r₁.conn hc), h5.trans r₁.euler⟩
  · exact ⟨K, S, (h.subdividedBy r0 r1).trans hK, hs, hc, rfl⟩

/-- A subdivision depends on the directed edges only. -/
lemma bounds_congr (h : L'.dedges = L.dedges) {χ : ℤ} : Bounds L χ → Bounds L' χ := by
  rintro ⟨K, S, hK, hs⟩
  exact ⟨K, S, ⟨fun e he => hK.vtx e (h ▸ he), fun e he => by
    obtain ⟨a, b, hab, r⟩ := hK.edge e he
    exact ⟨a, b, h ▸ hab, r⟩⟩, hs⟩

/-- **A surface moves along with its boundary**: what a link bounds, up to subdivision, depends only on its type. -/
theorem bounds_iff_of_deltaEquiv (h : DeltaEquiv L L') {χ : ℤ} : Bounds L χ ↔ Bounds L' χ := by
  have h' : Relation.EqvGen Move L L' := h
  clear h
  induction h' with
  | rel L L' h =>
    rcases h.dedges with h | ⟨a, b, c, h⟩
    · exact ⟨bounds_congr h, bounds_congr h.symm⟩
    · exact ⟨bounds_forward h, bounds_backward h⟩
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

lemma SubdividedBy.refl (L : PolygonalLink ℝ (Fin 3 → ℝ)) : SubdividedBy L L :=
  ⟨fun _ he => ⟨_, he⟩, fun e he => ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩⟩

/-- A connected surface with a boundary shows that its boundary bounds. -/
theorem Connected.bounds {S : SeifertSurface L} (hc : S.Connected) (hL : L.dedges.Nonempty) : Bounds L S.euler :=
  ⟨L, S, SubdividedBy.refl L, hc.simple hL, hc, rfl⟩

/-- **If `L` bounds a connected surface of Euler characteristic `χ`, then so does a subdivision of each link of the same type.** -/
theorem exists_of_deltaEquiv {S : SeifertSurface L} (hc : S.Connected) (hL : L.dedges.Nonempty) (h : DeltaEquiv L L') :
    ∃ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K), SubdividedBy L' K ∧ S'.Simple ∧ S'.Connected ∧ S'.euler = S.euler :=
  (bounds_iff_of_deltaEquiv h).1 (hc.bounds hL)

end SeifertSurface

end QOU.MathlibExt.PL
