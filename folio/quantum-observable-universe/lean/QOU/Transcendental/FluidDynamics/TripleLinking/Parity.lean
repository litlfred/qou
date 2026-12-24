import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift

/-!
# The comparison of two links is even

Let `X, Y` and `X', Y'` be two pairs of knots with the same linking number, and `c`, `c'` loops in the complements with the same linking numbers. The
characteristic maps are conjugate by a map of an even degree (`evTw`). First one linking number is not zero (`evTw_zero`), then `X`, `Y` are not linked
(`evTw_unlinked`), then the general case. Each step uses the previous one for the pair of a knot and a small ring.

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- `G` is homotopic to `w G' w̄` for a map `w` of an even degree. -/
def EvTw (D : (E3 → ℍ[ℝ]) → ℤ) (G G' : E3 → ℍ[ℝ]) : Prop := ∃ n, 2 ∣ n ∧ Tw D G G' n

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma EvTw.trans (hD : IsDegree D) {G G' G'' : E3 → ℍ[ℝ]} (h : EvTw D G G') (h' : EvTw D G' G'') : EvTw D G G'' := by
  obtain ⟨n, hn, t⟩ := h
  obtain ⟨m, hm, t'⟩ := h'
  exact ⟨_, dvd_add hn hm, t.trans hD t'⟩

lemma EvTw.symm (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : EvTw D G G') : EvTw D G' G := by
  obtain ⟨n, hn, t⟩ := h
  exact ⟨_, (dvd_neg).2 hn, t.symm hD⟩

lemma EvTw.shift (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : EvTw D G G') : EvTw D (fun x => G (sh x)) fun x => G' (sh x) := by
  obtain ⟨n, hn, t⟩ := h
  exact ⟨_, hn, t.shift hD⟩

lemma EvTw.of_iHtp (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : EvTw D G G' := ⟨0, dvd_zero _, .of_iHtp hD h⟩

lemma charQ_sh2 (X Y Z : ℝ → S3) : (fun x => charQ X Y Z (sh (sh x))) = charQ Z X Y := funext fun x =>
  (congrFun (charQ_sh X Y Z) (sh x)).trans (congrFun (charQ_sh Y Z X) x)

/-- All degrees have the same parity. -/
lemma EvTw.even (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (hp : HasDegs G p) (h : EvTw D G G') {n : ℤ} (hn : Tw D G G' n) : 2 ∣ n := by
  obtain ⟨m, hm, t⟩ := h
  obtain ⟨a, ha⟩ := hn.unique hD hp t
  have := dvd_add (Dvd.intro _ ha.symm) hm
  rwa [sub_add_cancel] at this

/-- A closed curve off `X` and `Y`. -/
structure OffLoop (X Y : ℝ → S3) (r : ℤ) (c : ℝ → S3) (p q : ℤ) : Prop where
  per : PerCurve c
  off : ∀ s, c s ∈ Off X Y
  degs : LoopDegs X Y r c p q

lemma OffLoop.base {X Y : ℝ → S3} {r : ℤ} {c : ℝ → S3} {p q : ℤ} (h : OffLoop X Y r c p q) : BaseLoop X Y (c 0) c := ⟨h.per, h.off, rfl⟩

lemma BaseLoop.offLoop {X Y : ℝ → S3} {r : ℤ} {b : S3} {c : ℝ → S3} {p q : ℤ} (h : BaseLoop X Y b c) (hd : LoopDegs X Y r c p q) : OffLoop X Y r c p q :=
  ⟨h.per, h.off, hd⟩

/-- A knot in the complement. -/
lemma OffLoop.of_knot {X Y : ℝ → S3} (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) {c : ℝ → S3} (hc : Knot c) (o : ∀ s, c s ∈ Off X Y) {p q : ℤ}
    (hp : IsLink c Y p) (hq : IsLink c X q) : OffLoop X Y r c p q := by
  have pc : PerCurve c := ⟨isEmbedding_v.continuous_iff.2 hc.smooth.continuous, hc.periodic⟩
  obtain ⟨p', q', hd, hl⟩ := exists_hasDegs_charQ h hr pc o
  obtain ⟨l1, l2⟩ := hl c hc.closedCurve fun _ _ => rfl
  obtain rfl := l1.unique hc.closedCurve (closedCurve_of_smooth h.smoothY h.perY) hp
  obtain rfl := l2.unique hc.closedCurve (closedCurve_of_smooth h.smoothX h.perX) hq
  exact ⟨pc, o, hd⟩

/-- **The base point of a loop can be moved.** -/
lemma OffLoop.exists_base {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} {c : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y r c p q) (b : Off X Y) :
    ∃ e, BaseLoop X Y b e ∧ LoopDegs X Y r e p q ∧ IHtp (charQ X Y e) (charQ X Y c) := by
  haveI := pathConnected_off h
  let a : Off X Y := ⟨c 0, hc.off 0⟩
  let δ : Path b a := PathConnectedSpace.somePath b a
  let g : ℝ → S3 := fun x => if x ≤ 0 then (δ.extend (1 + x) : S3) else if x ≤ 1 then c x else (δ.extend (2 - x) : S3)
  have cδ : Continuous fun x => (δ.extend x : S3) := continuous_subtype_val.comp δ.continuous_extend
  have c1 : c 1 = c 0 := by simpa using hc.per.per 0
  have cg : Continuous g := by
    refine Continuous.if_le (cδ.comp (by fun_prop)) (Continuous.if_le hc.per.cont (cδ.comp (by fun_prop)) continuous_id continuous_const fun x hx => ?_)
      continuous_id continuous_const fun x hx => ?_
    · rw [hx, c1, show (2 : ℝ) - 1 = 1 by norm_num, δ.extend_one]
    · rw [hx, if_pos zero_le_one, add_zero, δ.extend_one]
  have og : ∀ x, g x ∈ Off X Y := fun x => by
    simp only [g]; split_ifs
    exacts [(δ.extend _).2, hc.off _, (δ.extend _).2]
  let C : ℝ × ℝ → S3 := fun z => g ((1 + 2 * cla (1 - z.1)) * Int.fract z.2 - cla (1 - z.1))
  have ce : ∀ σ ∈ Icc (0 : ℝ) 1, g (-σ) = g (1 + σ) := fun σ hσ => by
    have e1 : g (-σ) = (δ.extend (1 - σ) : S3) := by simp only [g]; rw [if_pos (by linarith [hσ.1]), sub_eq_add_neg]
    rw [e1]
    rcases hσ.1.eq_or_lt with h0 | h0
    · subst h0; simp only [g]; rw [add_zero, if_neg (by norm_num), if_pos le_rfl, c1, sub_zero, δ.extend_one]
    · simp only [g]; rw [if_neg (by linarith), if_neg (by linarith)]; congr 2; ring
  have ccl : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have cC : Continuous C := by
    have c1 : Continuous (Function.uncurry fun (z : ℝ × ℝ) (t : ℝ) => g ((1 + 2 * cla (1 - z.1)) * t - cla (1 - z.1))) := by
      have := ccl.comp (continuous_const.sub (continuous_fst.comp continuous_fst) : Continuous fun q : (ℝ × ℝ) × ℝ => 1 - q.1.1)
      exact cg.comp (((continuous_const.add (continuous_const.mul this)).mul continuous_snd).sub this)
    refine ContinuousOn.comp_fract (β := ℝ × ℝ) (s := fun q => q.2) (f := fun z t => g ((1 + 2 * cla (1 - z.1)) * t - cla (1 - z.1))) c1.continuousOn
      continuous_snd fun z => ?_
    have := ce _ (cla_mem (1 - z.1))
    show g ((1 + 2 * cla (1 - z.1)) * 0 - cla (1 - z.1)) = g ((1 + 2 * cla (1 - z.1)) * 1 - cla (1 - z.1))
    rw [mul_zero, zero_sub, this]; congr 1; ring
  have C0 : ∀ s, C (0, s) = g (3 * Int.fract s - 1) := fun s => by
    simp only [C, sub_zero, show cla (1 : ℝ) = 1 by simp [cla]]; congr 1; ring
  have C1 : ∀ s, C (1, s) = c s := fun s => by
    simp only [C, sub_self, show cla (0 : ℝ) = 0 by simp [cla]]
    rw [mul_zero, add_zero, one_mul, sub_zero, eq_fract hc.per.per s]
    have hs := fract_mem s
    simp only [g]; split_ifs with h1 h2
    · rw [le_antisymm h1 hs.1, add_zero, δ.extend_one]
    · rfl
    · exact absurd hs.2 h2
  have pC : ∀ τ s, C (τ, s + 1) = C (τ, s) := fun τ s => by simp only [C, Int.fract_add_one]
  have ht := iHtp_charQ h.curves cC pC fun _ => og _
  simp only [C1] at ht
  obtain ⟨G, hG, hG'⟩ := hc.degs
  refine ⟨fun s => C (0, s), ⟨⟨cC.comp (continuous_const.prodMk continuous_id), pC 0⟩, fun _ => og _, ?_⟩, ⟨G, hG, ht.trans hG'⟩, ht⟩
  rw [C0, Int.fract_zero]; simp [g]

/-- The data of a pair of knots: the comparison with a second pair. -/
lemma exists_pair_data (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    (b : Off X Y) (b' : Off X' Y') : ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ (cx cy cx' cy' : ℝ → S3) (i j : ℤ), OffLoop X Y r cx 0 1 ∧ OffLoop X Y r cy 1 0 ∧
        OffLoop X' Y' r cx' 0 1 ∧ OffLoop X' Y' r cy' 1 0 ∧ Tw D (charQ X Y cx) (charQ X' Y' cx') i ∧ Tw D (charQ X Y cy) (charQ X' Y' cy') j ∧
        ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q →
          Tw D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  haveI := pathConnected_off h
  haveI := pathConnected_off h'
  obtain ⟨P, Q, lk⟩ := exists_isLk h.curves hr
  obtain ⟨P', Q', lk'⟩ := exists_isLk h'.curves hr'
  obtain ⟨⟨m, m1, m2⟩, n, n1, n2⟩ := exists_meridians h hr lk b
  obtain ⟨⟨m', m1', m2'⟩, n', n1', n2'⟩ := exists_meridians h' hr' lk' b'
  have dm := lk.degs m
  have dn := lk.degs n
  have dm' := lk'.degs m'
  have dn' := lk'.degs n'
  rw [m1, m2] at dm
  rw [n1, n2] at dn
  rw [m1', m2'] at dm'
  rw [n1', n2'] at dn'
  have bm := baseLoop_pLoop m
  have bn := baseLoop_pLoop n
  have bm' := baseLoop_pLoop m'
  have bn' := baseLoop_pLoop n'
  obtain ⟨ζ, ζ', ⟨hζ, z1, z2⟩, ⟨hζ', z1', z2'⟩, i, j, ti, tj, law⟩ := exists_compare hD h.curves h'.curves hr hr' bm dm bn dn bm' dm' bn' dn'
  exact ⟨P, Q, ζ, P', Q', ζ', .of_zeta h hr lk hζ m1 m2 n1 n2 z1 z2, .of_zeta h' hr' lk' hζ' m1' m2' n1' n2' z1' z2', _, _, _, _, i, j,
    bm.offLoop dm, bn.offLoop dn, bm'.offLoop dm', bn'.offLoop dn', ti, tj, law⟩

lemma IsLoopInv.even_loop {X Y : ℝ → S3} {r : ℤ} {b : Off X Y} {P Q : PathHom (Off X Y) ℤ} {ζ : (ℝ → S3) → ℤ} (h : IsLoopInv X Y r D b P Q ζ)
    {c : ℝ → S3} (hc : BaseLoop X Y b c) : 2 ∣ ζ c := by
  have := h.even (pathOf hc); rwa [pLoop_pathOf] at this

/-- **Two loops in the complement of one pair.** -/
theorem evTw_same (hD : IsDegree D) {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {c c' : ℝ → S3} {p q : ℤ}
    (hc : OffLoop X Y r c p q) (hc' : OffLoop X Y r c' p q) : EvTw D (charQ X Y c) (charQ X Y c') := by
  haveI := pathConnected_off h
  let b : Off X Y := ⟨c 0, hc.off 0⟩
  obtain ⟨P, Q, lk⟩ := exists_isLk h.curves hr
  obtain ⟨ζ, hζ⟩ := exists_isLoopInv hD h hr b lk
  obtain ⟨e, be, de, he⟩ := hc'.exists_base h b
  obtain ⟨w, hw, dw, hG⟩ := hζ.zeta.conj hc.base be hc.degs de
  refine EvTw.trans hD ⟨D w, by rw [dw]; exact dvd_sub (hζ.even_loop hc.base) (hζ.even_loop be), w, hw, rfl, ?_⟩ (.of_iHtp hD he)
  have : (fun x => w x * charQ X Y e x * star (w x)) = charQ X Y c := funext fun x => by
    rw [hG, mul_assoc, mul_star_self_of_norm (hw.unit x), mul_one]
  rw [this]; exact iHtp_charQ_refl h.curves hc.per hc.off

/-- **Loops that are not linked with the two knots.** -/
theorem evTw_zero (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {c c' : ℝ → S3} (hc : OffLoop X Y r c 0 0) (hc' : OffLoop X' Y' r c' 0 0) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', _, _, _, _, i, j, -, -, -, -, -, -, law⟩ := exists_pair_data hD h h' hr hr' ⟨c 0, hc.off 0⟩ ⟨c' 0, hc'.off 0⟩
  exact ⟨_, by rw [zero_mul, zero_mul, add_zero, add_zero]; exact dvd_sub (hζ.even_loop hc.base) (hζ'.even_loop hc'.base), law hc.base hc'.base hc.degs hc'.degs⟩

/-- The step: it is enough to compare the loops that link one of the two knots once. -/
lemma evTw_step (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {m n m' n' : ℝ → S3} (hm : OffLoop X Y r m 0 1) (hn : OffLoop X Y r n 1 0) (hm' : OffLoop X' Y' r m' 0 1) (hn' : OffLoop X' Y' r n' 1 0)
    (e1 : EvTw D (charQ X Y m) (charQ X' Y' m')) (e2 : EvTw D (charQ X Y n) (charQ X' Y' n')) (b : Off X Y) (b' : Off X' Y') :
    ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ i j : ℤ, 2 ∣ i ∧ 2 ∣ j ∧ ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c →
        BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q → Tw D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', cx, cy, cx', cy', i, j, hx, hy, hx', hy', ti, tj, law⟩ := exists_pair_data hD h h' hr hr' b b'
  have a1 := ((evTw_same hD h hr hx hm).trans hD e1).trans hD (evTw_same hD h' hr' hm' hx')
  have a2 := ((evTw_same hD h hr hy hn).trans hD e2).trans hD (evTw_same hD h' hr' hn' hy')
  exact ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', i, j, a1.even hD hx.degs ti, a2.even hD hy.degs tj, law⟩

lemma evTw_of_step (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {m n m' n' : ℝ → S3} (hm : OffLoop X Y r m 0 1) (hn : OffLoop X Y r n 1 0) (hm' : OffLoop X' Y' r m' 0 1) (hn' : OffLoop X' Y' r n' 1 0)
    (e1 : EvTw D (charQ X Y m) (charQ X' Y' m')) (e2 : EvTw D (charQ X Y n) (charQ X' Y' n')) {c c' : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y r c p q)
    (hc' : OffLoop X' Y' r c' p q) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', i, j, hi, hj, law⟩ := evTw_step hD h h' hr hr' hm hn hm' hn' e1 e2 ⟨c 0, hc.off 0⟩ ⟨c' 0, hc'.off 0⟩
  exact ⟨_, dvd_add (dvd_sub (hζ.even_loop hc.base) (hζ'.even_loop hc'.base)) (dvd_add (hi.mul_left _) (hj.mul_left _)),
    law hc.base hc'.base hc.degs hc'.degs⟩

/-- The rings around the two knots of a pair, as pairs of knots with the third knot as a loop. -/
lemma exists_rings {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) :
    ∃ m n : ℝ → S3, OffLoop X Y r m 0 1 ∧ OffLoop X Y r n 1 0 ∧
      (KnotPair m X ∧ IsLink m X 1 ∧ OffLoop m X 1 Y r 0) ∧ (KnotPair Y m ∧ IsLink Y m 0 ∧ OffLoop Y m 0 X 1 r) ∧
      (KnotPair Y n ∧ IsLink Y n 1 ∧ OffLoop Y n 1 X 0 r) ∧ (KnotPair n X ∧ IsLink n X 0 ∧ OffLoop n X 0 Y r 1) := by
  obtain ⟨m, km, om, m1, m2⟩ := exists_ring h
  obtain ⟨n, kn, on, n1, n2⟩ := exists_ring h.symm
  have pmX : KnotPair m X := ⟨km, h.hX, fun s t => ((om s).1 t).symm⟩
  have pYm : KnotPair Y m := ⟨h.hY, km, fun s t => (om t).2 s⟩
  have pYn : KnotPair Y n := ⟨h.hY, kn, fun s t => (on t).1 s⟩
  have pnX : KnotPair n X := ⟨kn, h.hX, fun s t => ((on s).2 t).symm⟩
  have lYX := isLink_symm hr
  exact ⟨m, n, .of_knot h.curves hr km om m2 m1, .of_knot h.curves hr kn (fun s => ⟨(on s).2, (on s).1⟩) n1 n2,
    ⟨pmX, m1, .of_knot pmX.curves m1 h.hY (fun s => ⟨fun t => ((om t).2 s).symm, fun t => h.disj t s⟩) lYX (isLink_symm m2)⟩,
    ⟨pYm, isLink_symm m2, .of_knot pYm.curves (isLink_symm m2) h.hX (fun s => ⟨fun t => (h.disj s t).symm, fun t => ((om t).1 s).symm⟩) (isLink_symm m1) hr⟩,
    ⟨pYn, isLink_symm n1, .of_knot pYn.curves (isLink_symm n1) h.hX (fun s => ⟨fun t => (h.disj s t).symm, fun t => ((on t).2 s).symm⟩) (isLink_symm n2) hr⟩,
    pnX, n2, .of_knot pnX.curves n2 h.hY (fun s => ⟨fun t => ((on t).1 s).symm, fun t => h.disj t s⟩) lYX (isLink_symm n1)⟩

/-- **Two pairs of knots that are not linked.** -/
theorem evTw_unlinked (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') (hr : IsLink X Y 0) (hr' : IsLink X' Y' 0)
    {c c' : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y 0 c p q) (hc' : OffLoop X' Y' 0 c' p q) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨m, n, hm, hn, ⟨k1, l1, o1⟩, -, ⟨k2, l2, o2⟩, -⟩ := exists_rings h hr
  obtain ⟨m', n', hm', hn', ⟨k1', l1', o1'⟩, -, ⟨k2', l2', o2'⟩, -⟩ := exists_rings h' hr'
  refine evTw_of_step hD h h' hr hr' hm hn hm' hn' ?_ ?_ hc hc'
  · have := (evTw_zero hD k1 k1' l1 l1' o1 o1').shift hD
    rwa [charQ_sh, charQ_sh] at this
  · have := ((evTw_zero hD k2 k2' l2 l2' o2 o2').shift hD).shift hD
    rwa [charQ_sh2, charQ_sh2] at this

/-- **The comparison degree in general**: a formula with the integers `ζ`, `ζ'` and two even numbers `i`, `j`. -/
theorem exists_law (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    (b : Off X Y) (b' : Off X' Y') : ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ i j : ℤ, 2 ∣ i ∧ 2 ∣ j ∧ ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c →
        BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q → Tw D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨m, n, hm, hn, -, ⟨k1, l1, o1⟩, -, k2, l2, o2⟩ := exists_rings h hr
  obtain ⟨m', n', hm', hn', -, ⟨k1', l1', o1'⟩, -, k2', l2', o2'⟩ := exists_rings h' hr'
  refine evTw_step hD h h' hr hr' hm hn hm' hn' ?_ ?_ b b'
  · have := ((evTw_unlinked hD k1 k1' l1 l1' o1 o1').shift hD).shift hD
    rwa [charQ_sh2, charQ_sh2] at this
  · have := (evTw_unlinked hD k2 k2' l2 l2' o2 o2').shift hD
    rwa [charQ_sh, charQ_sh] at this

end QOU.TripleLinking
