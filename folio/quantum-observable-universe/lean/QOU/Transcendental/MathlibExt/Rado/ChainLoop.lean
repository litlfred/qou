/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains
import QOU.Transcendental.MathlibExt.Rado.Assembly
import QOU.Transcendental.MathlibExt.Rado.JordanFan

/-!
# The boundary loop of a cycle of arcs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S6b.

A cycle of `k` directed arcs is run as a loop on `[0, 1]` that spends time `1/k` on each arc.
The loop is continuous, closes, and is injective before it closes, and its image is the union of
the cycle. Comparing it with the unit circle run at constant speed gives a homeomorphism of the
unit circle onto the cycle that sends the `i`-th sector of angle `2π/k` onto the `i`-th arc; by
the Schoenflies theorem it extends to the closed disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

theorem orient_zero (d : E × Bool) : orient p d 0 = src p d := by
  unfold orient src; split_ifs <;> simp

theorem orient_one (d : E × Bool) : orient p d 1 = tgt p d := by
  unfold orient tgt; split_ifs <;> simp

variable (hs : Sys p)
include hs

theorem continuousOn_orient (d : E × Bool) : ContinuousOn (orient p d) I := by
  unfold orient
  split_ifs
  · exact hs.cont d.1
  · exact (hs.cont d.1).comp (continuousOn_const.sub continuousOn_id)
      (fun s hs => ⟨by linarith [hs.2], by linarith [hs.1]⟩)

omit hs in
theorem orient_mem (d : E × Bool) {s : ℝ} (h : s ∈ I) : orient p d s ∈ dset p d := by
  unfold orient
  split_ifs
  · exact mem_image_of_mem _ h
  · exact mem_image_of_mem _ ⟨by linarith [h.2], by linarith [h.1]⟩

theorem orient_injOn (d : E × Bool) : InjOn (orient p d) I := by
  intro s hs' t ht h
  unfold orient at h
  split_ifs at h
  · exact hs.inj d.1 hs' ht h
  · have := hs.inj d.1 ⟨by linarith [hs'.2], by linarith [hs'.1]⟩
      ⟨by linarith [ht.2], by linarith [ht.1]⟩ h
    linarith

omit hs in
theorem exists_orient (d : E × Bool) {z : Plane} (hz : z ∈ dset p d) :
    ∃ s ∈ I, orient p d s = z := by
  obtain ⟨u, hu, rfl⟩ := hz
  unfold orient
  by_cases h : d.2
  · exact ⟨u, hu, by simp [h]⟩
  · exact ⟨1 - u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, by simp [h]⟩

/-! ### Index facts -/

omit hs in
theorem IsPath.getElem_succ : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ i (h : i + 1 < ds.length), tgt p ds[i] = src p ds[i + 1]
  | [], _, _, h => h.elim
  | [_], _, _, _ => fun i h => by simp at h
  | d :: d' :: r, _, b, ⟨_, hr, _, _⟩ => by
    intro i h
    cases i with
    | zero => simpa using hr.src_head.symm
    | succ i => exact IsPath.getElem_succ (d' :: r) _ b hr i (by simp at h ⊢; omega)

omit hs in
theorem IsPath.getElem_last : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ (h : 0 < ds.length), tgt p ds[ds.length - 1] = b
  | [], _, _, h => h.elim
  | [_], _, _, ⟨_, hb⟩ => fun _ => hb
  | d :: d' :: r, _, b, ⟨_, hr, _, _⟩ => fun _ => by
    have := IsPath.getElem_last (d' :: r) _ b hr (by simp)
    simpa using this

omit hs in
theorem IsPath.nodup_fst : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    (ds.map Prod.fst).Nodup
  | [], _, _, h => h.elim
  | [_], _, _, _ => by simp
  | d :: d' :: r, _, b, ⟨_, hr, _, hd⟩ => by
    rw [List.map_cons, List.nodup_cons]
    exact ⟨hd, IsPath.nodup_fst (d' :: r) _ b hr⟩

theorem IsPath.nodup_src : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    (ds.map (src p)).Nodup ∧ b ∉ ds.map (src p)
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    refine ⟨by simp, ?_⟩
    simp only [List.map_cons, List.map_nil, List.mem_singleton]
    rw [← hb]; exact (src_ne_tgt hs d).symm
  | d :: d' :: r, a, b, ⟨ha, hr, hapath, _⟩ => by
    obtain ⟨h1, h2⟩ := IsPath.nodup_src (d' :: r) _ b hr
    have hnot : src p d ∉ (d' :: r).map (src p) := by
      intro hm
      obtain ⟨x, hx, hxe⟩ := List.mem_map.1 hm
      exact hapath (ha ▸ hxe ▸ mem_pset.2 ⟨x, hx, src_mem hs x⟩)
    refine ⟨by rw [List.map_cons, List.nodup_cons]; exact ⟨hnot, h1⟩, ?_⟩
    rw [List.map_cons, List.mem_cons, not_or]
    refine ⟨fun hb => hapath (ha ▸ hb ▸ hr.right_mem hs), h2⟩

omit hs in
theorem IsCycle.nodup_fst {ds : List (E × Bool)} (h : IsCycle p ds) :
    (ds.map Prod.fst).Nodup := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    rw [List.map_cons, List.nodup_cons]
    exact ⟨h.2, h.1.nodup_fst r _ _⟩

theorem IsCycle.nodup_src {ds : List (E × Bool)} (h : IsCycle p ds) :
    (ds.map (src p)).Nodup := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨h1, h2⟩ := h.1.nodup_src hs r _ _
    rw [List.map_cons, List.nodup_cons]
    exact ⟨h2, h1⟩

theorem IsCycle.getElem_succ {ds : List (E × Bool)} (h : IsCycle p ds) :
    ∀ i (hi : i < ds.length), tgt p ds[i] =
      if h' : i + 1 < ds.length then src p ds[i + 1] else src p ds[0] := by
  cases ds with
  | nil => intro i hi; simp at hi
  | cons d r =>
    obtain ⟨hr, -⟩ := h
    have hrne := hr.ne_nil hs
    intro i hi
    cases i with
    | zero =>
      obtain ⟨y, r', rfl⟩ := List.exists_cons_of_ne_nil hrne
      simp [hr.src_head]
    | succ j =>
      simp only [List.length_cons] at hi
      split_ifs with h'
      · simp only [List.getElem_cons_succ]
        exact hr.getElem_succ r _ _ j (by simp at h'; omega)
      · have hj : j = r.length - 1 := by simp at h'; omega
        subst hj
        simpa using hr.getElem_last r _ _ (by simp at hi; omega)

/-! ### The loop -/

omit hs in
theorem IsCycle.length_pos {ds : List (E × Bool)} (h : IsCycle p ds) : 0 < ds.length := by
  cases ds with
  | nil => exact h.elim
  | cons _ _ => simp

end Chain

/-- Which of `k` equal sectors of `[0, 1]` the time `t` is in. -/
noncomputable def idx (k : ℕ) (t : ℝ) : ℕ := min ⌊k * t⌋₊ (k - 1)

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (p) in
/-- The loop that runs the `i`-th arc of `ds` during the `i`-th of `ds.length` equal sectors. -/
noncomputable def loop (ds : List (E × Bool)) (t : ℝ) : Plane :=
  if h : idx ds.length t < ds.length then
    orient p ds[idx ds.length t] (ds.length * t - idx ds.length t)
  else 0

theorem loop_eq {ds : List (E × Bool)} {t : ℝ} {j : ℕ} (h : idx ds.length t = j)
    (hj : j < ds.length) : loop p ds t = orient p ds[j] (ds.length * t - j) := by
  subst h
  simp only [loop, dif_pos hj]

theorem idx_sector {k i : ℕ} (hk : 0 < k) (hi : i < k) {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) :
    idx k ((i + s) / k) = i := by
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have : (k : ℝ) * ((i + s) / k) = i + s := by field_simp
  have hf : ⌊(k : ℝ) * ((i + s) / k)⌋₊ = i := by
    rw [this, Nat.floor_eq_iff (by positivity)]; constructor <;> linarith
  unfold idx; rw [hf]; omega

theorem loop_lt {ds : List (E × Bool)} {i : ℕ} (hi : i < ds.length) {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s < 1) : loop p ds ((i + s) / ds.length) = orient p ds[i] s := by
  have hk : 0 < ds.length := by omega
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  rw [loop_eq (idx_sector hk hi h0 h1) hi]
  congr 1; field_simp; ring

variable (hs : Sys p)
include hs

theorem loop_sector {ds : List (E × Bool)} (hc : IsCycle p ds) {i : ℕ} (hi : i < ds.length)
    {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    loop p ds ((i + s) / ds.length) = orient p ds[i] s := by
  rcases h1.lt_or_eq with h1 | rfl
  · exact loop_lt hi h0 h1
  have hk : 0 < ds.length := by omega
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have hkt : (ds.length : ℝ) * ((i + 1) / ds.length) = ((i + 1 : ℕ) : ℝ) := by
    push_cast; field_simp
  have hf : ⌊(ds.length : ℝ) * ((i + 1) / ds.length)⌋₊ = i + 1 := by
    rw [hkt, Nat.floor_natCast]
  have hsucc := hc.getElem_succ hs i hi
  rw [orient_one]
  by_cases h' : i + 1 < ds.length
  · have hid : idx ds.length ((i + 1) / ds.length) = i + 1 := by unfold idx; rw [hf]; omega
    rw [loop_eq hid h', hsucc, dif_pos h', hkt, sub_self, orient_zero]
  · have hid : idx ds.length ((i + 1) / ds.length) = i := by unfold idx; rw [hf]; omega
    rw [loop_eq hid hi, hkt, ← orient_one]
    congr 1; push_cast; ring

omit hs in
theorem loop_Ico {ds : List (E × Bool)} (hk : 0 < ds.length) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    ∃ i, ∃ hi : i < ds.length, ∃ s : ℝ, 0 ≤ s ∧ s < 1 ∧ t = (i + s) / ds.length ∧
      loop p ds t = orient p ds[i] s := by
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  have hkt : 0 ≤ (ds.length : ℝ) * t := mul_nonneg hk'.le ht.1
  refine ⟨⌊(ds.length : ℝ) * t⌋₊, ?_, (ds.length : ℝ) * t - ⌊(ds.length : ℝ) * t⌋₊,
    by linarith [Nat.floor_le hkt], by linarith [Nat.lt_floor_add_one ((ds.length : ℝ) * t)],
    by field_simp; ring, ?_⟩
  · rw [Nat.floor_lt hkt]; nlinarith [ht.2]
  · have hi : ⌊(ds.length : ℝ) * t⌋₊ < ds.length := by rw [Nat.floor_lt hkt]; nlinarith [ht.2]
    exact loop_eq (by unfold idx; omega) hi

theorem continuousOn_loop {ds : List (E × Bool)} (hc : IsCycle p ds) :
    ContinuousOn (loop p ds) I := by
  have hk := hc.length_pos
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  have piece : ∀ i (hi : i < ds.length),
      ContinuousOn (loop p ds) (Icc ((i : ℝ) / ds.length) ((i + 1) / ds.length)) := by
    intro i hi
    have heq : EqOn (loop p ds) (fun t => orient p ds[i] (ds.length * t - i))
        (Icc ((i : ℝ) / ds.length) ((i + 1) / ds.length)) := by
      intro t ht
      have h0 : 0 ≤ (ds.length : ℝ) * t - i := by
        have := (div_le_iff₀' hk').1 ht.1; linarith
      have h1 : (ds.length : ℝ) * t - i ≤ 1 := by
        have := (le_div_iff₀' hk').1 ht.2; linarith
      have := loop_sector hs hc hi h0 h1
      rwa [show ((i : ℝ) + (ds.length * t - i)) / ds.length = t by field_simp; ring] at this
    refine ContinuousOn.congr ?_ heq
    refine (continuousOn_orient hs _).comp (by fun_prop) (fun t ht => ?_)
    have a := (div_le_iff₀' hk').1 ht.1
    have b := (le_div_iff₀' hk').1 ht.2
    exact ⟨by linarith, by linarith⟩
  have key : ∀ j ≤ ds.length, ContinuousOn (loop p ds) (Icc 0 ((j : ℝ) / ds.length)) := by
    intro j
    induction j with
    | zero => intro _; simp [continuousOn_singleton]
    | succ j ih =>
      intro hj
      have hu : Icc (0 : ℝ) (((j + 1 : ℕ) : ℝ) / ds.length) =
          Icc 0 ((j : ℝ) / ds.length) ∪ Icc ((j : ℝ) / ds.length) ((j + 1) / ds.length) := by
        push_cast
        exact (Icc_union_Icc_eq_Icc (by positivity) (by gcongr; linarith)).symm
      rw [hu]
      exact (ih (by omega)).union_of_isClosed (piece j (by omega)) isClosed_Icc isClosed_Icc
  have := key ds.length le_rfl
  rwa [div_self hk'.ne'] at this

omit hs in
theorem loop_zero {ds : List (E × Bool)} (hc : IsCycle p ds) :
    loop p ds 0 = src p (ds[0]'(hc.length_pos)) := by
  have := loop_lt (p := p) hc.length_pos (le_refl (0 : ℝ)) zero_lt_one
  simpa [orient_zero] using this

theorem loop_one {ds : List (E × Bool)} (hc : IsCycle p ds) :
    loop p ds 1 = src p (ds[0]'(hc.length_pos)) := by
  have hk := hc.length_pos
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have := loop_sector hs hc (i := ds.length - 1) (by omega) zero_le_one le_rfl
  rw [show ((((ds.length - 1 : ℕ) : ℝ) + 1) / ds.length) = 1 by
    rw [Nat.cast_sub (by omega)]; field_simp; ring, orient_one] at this
  rw [this, hc.getElem_succ hs _ (by omega), dif_neg (by omega)]

theorem loop_injOn {ds : List (E × Bool)} (hc : IsCycle p ds) :
    InjOn (loop p ds) (Ico 0 1) := by
  have hk := hc.length_pos
  intro t ht t' ht' heq
  obtain ⟨i, hi, s, hs0, hs1, rfl, hv⟩ := loop_Ico hk ht
  obtain ⟨j, hj, s', hs0', hs1', rfl, hv'⟩ := loop_Ico hk ht'
  rw [hv, hv'] at heq
  by_cases hij : i = j
  · subst hij
    rw [orient_injOn hs _ ⟨hs0, hs1.le⟩ ⟨hs0', hs1'.le⟩ heq]
  exfalso
  have hne : ds[i].1 ≠ ds[j].1 := by
    intro h
    have := (hc.nodup_fst).getElem_inj_iff (i := i) (j := j) (hi := by simpa using hi)
      (hj := by simpa using hj)
    exact hij (this.1 (by simpa using h))
  have hz := orient_mem (p := p) ds[i] ⟨hs0, hs1.le⟩
  have hz' := orient_mem (p := p) ds[j] ⟨hs0', hs1'.le⟩
  rw [heq] at hz
  have tosrc : ∀ (a : ℕ) (ha : a < ds.length) (b : ℕ) (hb : b < ds.length) (u u' : ℝ),
      0 ≤ u → u < 1 → 0 ≤ u' → u' < 1 → ds[a].1 ≠ ds[b].1 →
      orient p ds[a] u ∈ dset p ds[b] → orient p ds[a] u = src p ds[a] := by
    intro a ha b hb u u' hu0 hu1 _ _ hab hmem
    rcases meet_d hs hab (orient_mem (p := p) _ ⟨hu0, hu1.le⟩) hmem with h | h
    · exact h
    · exfalso
      rw [← orient_one] at h
      have := orient_injOn hs _ ⟨hu0, hu1.le⟩ ⟨zero_le_one, le_rfl⟩ h
      linarith
  have e1 := tosrc i hi j hj s s' hs0 hs1 hs0' hs1' hne (heq ▸ hz')
  have e2 := tosrc j hj i hi s' s hs0' hs1' hs0 hs1 (Ne.symm hne) (heq.symm ▸ orient_mem (p := p) ds[i]
    ⟨hs0, hs1.le⟩)
  have hsrc : src p ds[i] = src p ds[j] := by rw [← e1, heq, e2]
  have := (hc.nodup_src hs).getElem_inj_iff (i := i) (j := j) (hi := by simpa using hi)
    (hj := by simpa using hj)
  exact hij (this.1 (by simpa using hsrc))

theorem isLoop_loop {ds : List (E × Bool)} (hc : IsCycle p ds) : IsLoop (loop p ds) :=
  ⟨continuousOn_loop hs hc, by rw [loop_zero hc, loop_one hs hc], loop_injOn hs hc⟩

theorem image_loop {ds : List (E × Bool)} (hc : IsCycle p ds) : loop p ds '' I = pset p ds := by
  have hk := hc.length_pos
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  ext z
  constructor
  · rintro ⟨t, ht, rfl⟩
    rcases ht.2.lt_or_eq with ht1 | rfl
    · obtain ⟨i, hi, s, h0, h1, -, hv⟩ := loop_Ico hk ⟨ht.1, ht1⟩
      rw [hv]
      exact mem_pset.2 ⟨ds[i], List.getElem_mem hi, orient_mem (p := p) _ ⟨h0, h1.le⟩⟩
    · rw [loop_one hs hc]
      exact mem_pset.2 ⟨ds[0], List.getElem_mem hk, src_mem hs _⟩
  · intro hz
    obtain ⟨x, hx, hzx⟩ := mem_pset.1 hz
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    obtain ⟨s, hsI, rfl⟩ := exists_orient _ hzx
    refine ⟨(i + s) / ds.length, ⟨div_nonneg (by have := hsI.1; positivity) hk'.le, ?_⟩, loop_sector hs hc hi hsI.1 hsI.2⟩
    rw [div_le_one hk']
    have : ((i + 1 : ℕ) : ℝ) ≤ ds.length := by exact_mod_cast hi
    push_cast at this; linarith [hsI.2]

end Chain

/-! ### The unit circle as a loop -/

/-- The unit circle run once at constant speed. -/
noncomputable def circleLoop (t : ℝ) : Plane := cplx (cis (2 * Real.pi * t))

theorem cis_add_two_pi (θ : ℝ) : cis (θ + 2 * Real.pi) = cis θ := by
  unfold cis
  rw [Complex.ofReal_add, add_mul, Complex.exp_add, Complex.ofReal_mul, Complex.ofReal_ofNat,
    Complex.exp_two_pi_mul_I, mul_one]

theorem isLoop_circleLoop : IsLoop circleLoop where
  continuousOn := by
    unfold circleLoop cis
    exact (cplx.continuous.comp (Complex.continuous_exp.comp (by fun_prop))).continuousOn
  closes := by
    unfold circleLoop
    rw [mul_zero, mul_one, show 2 * Real.pi = 0 + 2 * Real.pi by ring, cis_add_two_pi]
  injOn := by
    intro t ht t' ht' h
    have h' := cplx.injective h
    unfold cis at h'
    obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h'
    have him := congrArg Complex.im hn
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re,
      Complex.I_im, Complex.add_im, Complex.intCast_re, Complex.intCast_im, mul_zero,
      mul_one, zero_mul, add_zero, sub_zero, Complex.mul_re, Complex.ofReal_mul,
      Complex.re_ofNat, Complex.im_ofNat] at him
    have hpi := Real.pi_pos
    have htt : t = t' + n := by
      have : 2 * Real.pi * t = 2 * Real.pi * t' + n * (2 * Real.pi) := by linarith
      nlinarith
    have hn1 : (n : ℝ) < 1 := by linarith [ht.2, ht'.1]
    have hn2 : (-1 : ℝ) < n := by linarith [ht.1, ht'.2]
    have : n = 0 := by
      have a : n < 1 := by exact_mod_cast hn1
      have b : -1 < n := by exact_mod_cast hn2
      omega
    rw [htt, this]; simp

theorem mem_image_circleLoop_iff (z : ℂ) :
    z ∈ sphere (0 : ℂ) 1 ↔ cplx z ∈ circleLoop '' I := by
  constructor
  · intro hz
    have hz1 : ‖z‖ = 1 := by simpa using hz
    have hcz := CellStructure.eq_cis_of_arg hz1 (θ := Complex.arg z) rfl
    have hpi := Real.pi_pos
    by_cases ha : 0 ≤ Complex.arg z
    · refine ⟨Complex.arg z / (2 * Real.pi), ⟨by positivity, ?_⟩, ?_⟩
      · rw [div_le_one (by positivity)]; linarith [Complex.arg_le_pi z]
      · unfold circleLoop
        rw [show 2 * Real.pi * (Complex.arg z / (2 * Real.pi)) = Complex.arg z by field_simp,
          ← hcz]
    · refine ⟨Complex.arg z / (2 * Real.pi) + 1, ⟨?_, ?_⟩, ?_⟩
      · have := Complex.neg_pi_lt_arg z
        have : -(1 : ℝ) ≤ Complex.arg z / (2 * Real.pi) := by
          rw [le_div_iff₀ (by positivity)]; linarith
        linarith
      · have : Complex.arg z / (2 * Real.pi) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith)
          (by positivity)
        linarith
      · unfold circleLoop
        rw [show 2 * Real.pi * (Complex.arg z / (2 * Real.pi) + 1) =
          Complex.arg z + 2 * Real.pi by field_simp, cis_add_two_pi, ← hcz]
  · rintro ⟨t, -, ht⟩
    unfold circleLoop at ht
    rw [← cplx.injective ht]
    simp [CellStructure.norm_cis]

/-- The unit circle, as the image of `circleLoop`. -/
noncomputable def sphereHomeo : sphere (0 : ℂ) 1 ≃ₜ ↥(circleLoop '' I) :=
  cplx.toHomeomorph.subtype (p := (· ∈ sphere (0 : ℂ) 1)) (q := (· ∈ circleLoop '' I))
    mem_image_circleLoop_iff

theorem cis_mem_sphere (θ : ℝ) : cis θ ∈ sphere (0 : ℂ) 1 := by simp [CellStructure.norm_cis]

theorem cis_mem_closedBall (θ : ℝ) : cis θ ∈ closedBall (0 : ℂ) 1 :=
  sphere_subset_closedBall (cis_mem_sphere θ)

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)
include hs

/-- **The disc of a cycle.** The closed region of a cycle of arcs is the image of the closed unit
disc, with the `i`-th sector of the circle running along the `i`-th arc. -/
theorem IsCycle.exists_disc {ds : List (E × Bool)} (hc : IsCycle p ds) :
    ∃ Ψ : closedBall (0 : ℂ) 1 ≃ₜ ↥(pset p ds ∪ inside (pset p ds)),
      ∀ (i : ℕ) (hi : i < ds.length) (s : ℝ), s ∈ Icc (0 : ℝ) 1 →
        (Ψ ⟨cis ((i + s) * Fan.α ds.length), cis_mem_closedBall _⟩ : Plane) =
          orient p ds[i] s := by
  have hk : (0 : ℝ) < ds.length := by exact_mod_cast hc.length_pos
  obtain ⟨h, hh⟩ := isLoop_circleLoop.exists_homeomorph (isLoop_loop hs hc)
  let φ : sphere (0 : ℂ) 1 ≃ₜ ↥(pset p ds) :=
    sphereHomeo.trans (h.trans (Homeomorph.setCongr (image_loop hs hc)))
  refine ⟨discRegionHomeo (hc.jordan hs) φ, fun i hi s hs01 => ?_⟩
  rw [discRegionHomeo_sphere (hc.jordan hs) φ _ (cis_mem_sphere _)]
  have ht : (i + s) / (ds.length : ℝ) ∈ I := by
    refine ⟨div_nonneg (by have := hs01.1; positivity) hk.le, ?_⟩
    rw [div_le_one hk]
    have : ((i + 1 : ℕ) : ℝ) ≤ ds.length := by exact_mod_cast hi
    push_cast at this; linarith [hs01.2]
  have hcis : cis ((i + s) * Fan.α ds.length) =
      cis (2 * Real.pi * ((i + s) / ds.length)) := by
    congr 1; unfold Fan.α; field_simp
  have hsph : sphereHomeo ⟨cis ((i + s) * Fan.α ds.length), cis_mem_sphere _⟩ =
      ⟨circleLoop ((i + s) / ds.length), mem_image_of_mem _ ht⟩ := by
    apply Subtype.ext
    simp only [sphereHomeo, circleLoop, hcis]
    rfl
  simp only [φ, Homeomorph.trans_apply, hsph]
  exact (hh _ ht).trans (loop_sector hs hc hi hs01.1 hs01.2)

end Chain

end MathlibExt.Rado
