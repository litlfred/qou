/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.StabData
import QOU.Transcendental.BraidKnotOctonion.Markov.ContinuousDataOf

set_option autoImplicit false

/-!
# Two readings with the same half-planes are joined by one-vertex moves

Part of the path half of the hard direction of Markov's theorem. Two readings near one closed braid
give words with the same closed braid; the proof joins their data by a chain of moves, each of which
changes one vertex (a strand on a half-plane) along a straight segment, with data in general
position at both ends and the data of a closed braid all along the segment. The one-vertex move
theorem (`AngRead.move_vertex`, T3 braid thread) says each such move keeps the closed braid.

This file does the case of **the same half-planes and the same permutation**: data close enough to
the data of a closed braid are joined by such a chain (`exists_path_same`).

**The chain.** A box around the data of the closed braid contains only data of closed braids
(`AngData.eventually_angData`: slab-distinctness is open because the parameter runs over a compact
interval). Inside the box, general position is the non-vanishing of one polynomial `genPoly`
(`eval_genPoly_ne_zero_iff`). Start at `x` and move one vertex at a time towards `y`: the new value
of a vertex is taken close to its value in `y` where the polynomial, restricted to that vertex with
the other coordinates fixed, does not vanish. The restriction is not the zero polynomial because it
does not vanish at the current point. After every vertex has moved the point is so close to `y`
that every point between it and `y`, coordinate by coordinate, is in general position, and the
vertices move to `y` exactly (`reach_of_close`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MvPolynomial

namespace Path

/-! ## Chains of one-vertex moves in a box -/

variable {ι V : Type*} [Fintype ι] [DecidableEq V] (vert : ι → V)

/-- The box of half-width `ε` around `x₀`. -/
def Box (x₀ : ι → ℝ) (ε : ℝ) : Set (ι → ℝ) := {x | ∀ c, |x c - x₀ c| < ε}

omit [Fintype ι] in
lemma mix_mem_box {x₀ x y : ι → ℝ} {ε : ℝ} (hx : x ∈ Box x₀ ε) (hy : y ∈ Box x₀ ε) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) : (1 - s) • x + s • y ∈ Box x₀ ε := by
  intro c
  have h : ((1 - s) • x + s • y) c - x₀ c = (1 - s) * (x c - x₀ c) + s * (y c - x₀ c) := by
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [h]
  calc |(1 - s) * (x c - x₀ c) + s * (y c - x₀ c)|
      ≤ |(1 - s) * (x c - x₀ c)| + |s * (y c - x₀ c)| := abs_add_le _ _
    _ = (1 - s) * |x c - x₀ c| + s * |y c - x₀ c| := by
        rw [abs_mul, abs_mul, abs_of_nonneg (by linarith [hs.2]), abs_of_nonneg hs.1]
    _ < ε := by
        rcases eq_or_lt_of_le hs.1 with h0 | h0
        · subst h0; simpa using hx c
        · nlinarith [hx c, hy c, hs.2, abs_nonneg (x c - x₀ c)]

lemma box_mono {x₀ y : ι → ℝ} {ε : ℝ} (hy : y ∈ Box x₀ ε) :
    ∃ r > 0, ∀ c, ∀ a : ℝ, |a - y c| < r → |a - x₀ c| < ε := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨1, one_pos, fun c => (IsEmpty.false c).elim⟩
  · let δ := Finset.univ.inf' (Finset.univ_nonempty_iff.2 hι) fun c => ε - |y c - x₀ c|
    have hδ : 0 < δ := (Finset.lt_inf'_iff _).2 fun c _ => by linarith [hy c]
    refine ⟨δ, hδ, fun c a ha => ?_⟩
    have h1 : δ ≤ ε - |y c - x₀ c| := Finset.inf'_le _ (Finset.mem_univ c)
    calc |a - x₀ c| = |(a - y c) + (y c - x₀ c)| := by ring_nf
      _ ≤ |a - y c| + |y c - x₀ c| := abs_add_le _ _
      _ < ε := by linarith

omit [Fintype ι] in
lemma continuous_eval' (Q : MvPolynomial ι ℝ) : Continuous fun x : ι → ℝ => eval x Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => simpa using continuous_const
  | add p q hp hq => simpa using hp.add hq
  | mul_X p i hp => simpa using hp.mul (continuous_apply i)

variable (A G : (ι → ℝ) → Prop)

/-- **One move**: change the coordinates of one vertex, with `G` at both ends and `A` along the
straight segment between them. -/
def Step (x x' : ι → ℝ) : Prop :=
  ∃ v, (∀ c, vert c ≠ v → x' c = x c) ∧ (∀ s ∈ Icc (0 : ℝ) 1, A ((1 - s) • x + s • x')) ∧ G x ∧ G x'

variable {vert A G}

/-- The point that agrees with `y` on the vertices of `s` and with `z` elsewhere. -/
def blend (s : Finset V) (z y : ι → ℝ) : ι → ℝ := fun c => if vert c ∈ s then y c else z c

omit [Fintype ι] in
/-- **Near `y`, move every vertex to `y`.** If every point of a box around `y` satisfies `A` and
`G`, then each `z` in the box reaches `y`. -/
theorem reach_of_close [Fintype V] {y : ι → ℝ} {r : ℝ} (hA : ∀ x ∈ Box y r, A x)
    (hG : ∀ x ∈ Box y r, G x) {z : ι → ℝ} (hz : z ∈ Box y r) :
    Relation.ReflTransGen (Step vert A G) z y := by
  have hb : ∀ s : Finset V, blend (vert := vert) s z y ∈ Box y r := fun s c => by
    unfold blend; split_ifs
    · simpa using (show (0 : ℝ) < r from lt_of_le_of_lt (abs_nonneg _) (hz c))
    · exact hz c
  have key : ∀ s : Finset V, Relation.ReflTransGen (Step vert A G) z (blend (vert := vert) s z y) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      have e : blend (vert := vert) ∅ z y = z := by funext c; simp [blend]
      rw [e]
    | insert v s hv ih =>
      refine ih.tail ⟨v, fun c hc => ?_, fun t ht => hA _ (mix_mem_box (hb _) (hb _) ht),
        hG _ (hb _), hG _ (hb _)⟩
      simp [blend, Finset.mem_insert, hc]
  convert key Finset.univ using 1
  funext c; simp [blend]

/-- **One vertex** moves to within `η` of `y`, keeping a polynomial non-zero. -/
theorem exists_update {Q : MvPolynomial ι ℝ} {z : ι → ℝ} (hz : eval z Q ≠ 0) (v : V) (y : ι → ℝ)
    {η : ℝ} (hη : 0 < η) :
    ∃ z' : ι → ℝ, (∀ c, vert c ≠ v → z' c = z c) ∧ (∀ c, vert c = v → |z' c - y c| < η) ∧
      eval z' Q ≠ 0 := by
  set f : ι → MvPolynomial ι ℝ := fun c => if vert c = v then X c else C (z c) with hf
  have hev : ∀ w : ι → ℝ, eval w (bind₁ f Q) = eval (fun c => if vert c = v then w c else z c) Q := by
    intro w
    rw [eval, eval₂Hom_bind₁]
    have : (fun i => (eval₂Hom (RingHom.id ℝ) w) (f i)) = fun c => if vert c = v then w c else z c := by
      funext c; by_cases h : vert c = v <;> simp [hf, h]
    rw [this]; rfl
  have hQ' : bind₁ f Q ≠ 0 := by
    intro e
    have := hev z
    rw [e, map_zero] at this
    simp only [ite_self] at this
    exact hz this.symm
  obtain ⟨w, hw, hne⟩ := exists_eval_ne_zero_near_field hQ' y hη
  refine ⟨fun c => if vert c = v then w c else z c, fun c hc => by simp [hc],
    fun c hc => by simpa [hc] using hw c, ?_⟩
  rwa [hev] at hne

/-- **The chain in a box.** Inside a box where `A` holds and `G` is the non-vanishing of `Q`, any two
points with `G` are joined by one-vertex moves. -/
theorem reach_in_box [Fintype V] {Q : MvPolynomial ι ℝ} (hGQ : ∀ x, G x ↔ eval x Q ≠ 0)
    {x₀ : ι → ℝ} {ε : ℝ} (hA : ∀ x ∈ Box x₀ ε, A x) {x y : ι → ℝ} (hx : x ∈ Box x₀ ε)
    (hy : y ∈ Box x₀ ε) (hGx : G x) (hGy : G y) : Relation.ReflTransGen (Step vert A G) x y := by
  obtain ⟨r₂, hr₂, hb⟩ := box_mono hy
  have hopen : ∀ᶠ z in nhds y, eval z Q ≠ 0 :=
    (continuous_eval' Q).continuousAt.eventually_ne ((hGQ y).1 hGy)
  obtain ⟨r₁, hr₁, hQ⟩ := Metric.eventually_nhds_iff.1 hopen
  set r := min r₁ r₂ with hr
  have hr0 : 0 < r := lt_min hr₁ hr₂
  have inQ : ∀ z ∈ Box y r, eval z Q ≠ 0 := fun z hz => hQ <| by
    rw [dist_pi_lt_iff hr₁]
    exact fun c => by rw [Real.dist_eq]; exact lt_of_lt_of_le (hz c) (min_le_left _ _)
  have inB : ∀ z ∈ Box y r, z ∈ Box x₀ ε := fun z hz c => hb c _ (lt_of_lt_of_le (hz c) (min_le_right _ _))
  have phaseA : ∀ s : Finset V, ∃ z, Relation.ReflTransGen (Step vert A G) x z ∧ z ∈ Box x₀ ε ∧
      eval z Q ≠ 0 ∧ (∀ c, vert c ∈ s → |z c - y c| < r) ∧ (∀ c, vert c ∉ s → z c = x c) := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact ⟨x, .refl, hx, (hGQ x).1 hGx, fun c h => absurd h (Finset.notMem_empty _),
        fun _ _ => rfl⟩
    | insert v s hv ih =>
      obtain ⟨z, hxz, hzB, hzQ, hzs, hzx⟩ := ih
      obtain ⟨z', hzz, hzy, hz'Q⟩ := exists_update (vert := vert) hzQ v y hr0
      have hz'B : z' ∈ Box x₀ ε := fun c => by
        by_cases hc : vert c = v
        · exact hb c _ (lt_of_lt_of_le (hzy c hc) (min_le_right _ _))
        · rw [hzz c hc]; exact hzB c
      refine ⟨z', hxz.tail ⟨v, hzz, fun t ht => hA _ (mix_mem_box hzB hz'B ht), (hGQ z).2 hzQ,
        (hGQ z').2 hz'Q⟩, hz'B, hz'Q, fun c hc => ?_, fun c hc => ?_⟩
      · by_cases hcv : vert c = v
        · exact hzy c hcv
        · rw [hzz c hcv]
          exact hzs c ((Finset.mem_insert.1 hc).resolve_left hcv)
      · have h1 : vert c ≠ v := fun e => hc (Finset.mem_insert.2 (.inl e))
        have h2 : vert c ∉ s := fun e => hc (Finset.mem_insert.2 (.inr e))
        rw [hzz c h1, hzx c h2]
  obtain ⟨z, hxz, -, -, hzy, -⟩ := phaseA Finset.univ
  exact hxz.trans (reach_of_close (fun w hw => hA w (inB w hw)) (fun w hw => (hGQ w).2 (inQ w hw))
    (fun c => hzy c (Finset.mem_univ _)))

end Path

/-! ## General position is the non-vanishing of one polynomial -/

section Poly

variable {m M : ℕ} (σ : Equiv.Perm (Fin (m + 1))) (hM : 3 ≤ M)

/-- The coordinate of strand `p` on half-plane `k`. -/
def sC (p : Fin (m + 1)) (k : Fin M) (b : Bool) : Coord m M := ((p, k), b)

/-- The coordinate of strand `p` on the half-plane after `k`. -/
def nC (p : Fin (m + 1)) (k : Fin M) (b : Bool) : Coord m M := (nx M σ (by omega) p k, b)

/-- The polynomial of the first condition of general position. -/
noncomputable def gp₁ (i : Fin M × Fin (m + 1) × Fin (m + 1)) : MvPolynomial (Coord m M) ℝ :=
  X (sC i.2.1 i.1 true) - X (sC i.2.2 i.1 true)

/-- The polynomial of the second condition of general position. -/
noncomputable def gp₂ (i : Fin M × Fin (m + 1) × Fin (m + 1)) : MvPolynomial (Coord m M) ℝ :=
  (X (sC i.2.1 i.1 true) - X (sC i.2.2 i.1 true)) *
      (X (nC σ hM i.2.1 i.1 false) - X (nC σ hM i.2.2 i.1 false)) -
    (X (sC i.2.1 i.1 false) - X (sC i.2.2 i.1 false)) *
      (X (nC σ hM i.2.1 i.1 true) - X (nC σ hM i.2.2 i.1 true))

/-- The polynomial of the third condition of general position. -/
noncomputable def gp₃ (i : Fin M × (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1) × Fin (m + 1)) :
    MvPolynomial (Coord m M) ℝ :=
  (X (sC i.2.1.1 i.1 true) - X (sC i.2.1.2 i.1 true)) *
      (X (nC σ hM i.2.2.1 i.1 true) - X (nC σ hM i.2.2.2 i.1 true)) -
    (X (nC σ hM i.2.1.1 i.1 true) - X (nC σ hM i.2.1.2 i.1 true)) *
      (X (sC i.2.2.1 i.1 true) - X (sC i.2.2.2 i.1 true))

/-- The index condition of the third polynomial. -/
abbrev Good₃ (i : Fin M × (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1) × Fin (m + 1)) : Prop :=
  i.2.1.1 ≠ i.2.1.2 ∧ i.2.2.1 ≠ i.2.2.2 ∧ i.2.1.1 ≠ i.2.2.1 ∧ i.2.1.1 ≠ i.2.2.2

/-- **The polynomial of general position.** -/
noncomputable def genPoly : MvPolynomial (Coord m M) ℝ :=
  (∏ i ∈ Finset.univ.filter fun i : Fin M × Fin (m + 1) × Fin (m + 1) => i.2.1 ≠ i.2.2, gp₁ i) *
    (∏ i ∈ Finset.univ.filter fun i : Fin M × Fin (m + 1) × Fin (m + 1) => i.2.1 ≠ i.2.2,
      gp₂ σ hM i) *
    ∏ i ∈ Finset.univ.filter (Good₃ (m := m) (M := M)), gp₃ σ hM i

variable {σ}

/-- **General position is the non-vanishing of `genPoly`.** -/
theorem eval_genPoly_ne_zero_iff (x : Coord m M → ℝ) :
    eval x (genPoly σ hM) ≠ 0 ↔ InGeneral M σ (dataOf x) := by
  have hM0 : 0 < M := by omega
  have hd : ∀ p (k : Fin M), dataOf x p k = (x (sC p k true), x (sC p k false)) := fun p k => by
    simp [dataOf, sC]
  have hn : ∀ p (k : Fin M), angDataNext M σ (dataOf x) p k =
      (x (nC σ hM p k true), x (nC σ hM p k false)) := fun p k => dataOf_next hM0 x p k
  rw [genPoly, map_mul, map_mul, map_prod, map_prod, map_prod]
  simp only [ne_eq, mul_eq_zero, not_or, Finset.prod_eq_zero_iff, not_exists, not_and,
    Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨⟨e₁, e₂⟩, e₃⟩
    constructor
    · intro k hk p q hpq
      have := e₁ ⟨⟨k, hk⟩, p, q⟩ hpq
      rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩]
      simpa [gp₁] using this
    · intro k hk p q hpq
      have := e₂ ⟨⟨k, hk⟩, p, q⟩ hpq
      rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩, hn p ⟨k, hk⟩, hn q ⟨k, hk⟩]
      simpa [gp₂, det2] using this
    · intro k hk p q p' q' h1 h2 h3 h4
      have := e₃ ⟨⟨k, hk⟩, ⟨p, q⟩, p', q'⟩ ⟨h1, h2, h3, h4⟩
      rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩, hn p ⟨k, hk⟩, hn q ⟨k, hk⟩, hd p' ⟨k, hk⟩, hd q' ⟨k, hk⟩,
        hn p' ⟨k, hk⟩, hn q' ⟨k, hk⟩]
      simpa [gp₃] using this
  · intro h
    refine ⟨⟨fun ⟨k, p, q⟩ hpq => ?_, fun ⟨k, p, q⟩ hpq => ?_⟩, fun ⟨k, ⟨p, q⟩, p', q'⟩ hi => ?_⟩
    · have := h.start k k.2 p q hpq
      rw [hd p k, hd q k] at this
      simpa [gp₁] using this
    · have := h.height k k.2 p q hpq
      rw [hd p k, hd q k, hn p k, hn q k] at this
      simpa [gp₂, det2] using this
    · have := h.pairs k k.2 p q p' q' hi.1 hi.2.1 hi.2.2.1 hi.2.2.2
      rw [hd p k, hd q k, hn p k, hn q k, hd p' k, hd q' k, hn p' k, hn q' k] at this
      simpa [gp₃] using this

end Poly

/-! ## Data of closed braids near the data of a closed braid -/

section Near

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}

lemma angDataNext_dataOf_coords (hM : 0 < M) (D : Fin (m + 1) → ℕ → ℝ × ℝ) (p : Fin (m + 1))
    (k : ℕ) :
    angDataNext M σ (dataOf (AngData.coords M D)) p k = angDataNext M σ D p k := by
  unfold angDataNext
  split_ifs with h
  · exact AngData.dataOf_coords D p h
  · exact AngData.dataOf_coords D (σ p) hM

lemma continuous_angDataNext_dataOf (p : Fin (m + 1)) (k : ℕ) :
    Continuous fun x : Coord m M → ℝ => angDataNext M σ (dataOf x) p k := by
  unfold angDataNext
  split_ifs
  · exact AngData.continuous_dataOf p _
  · exact AngData.continuous_dataOf _ _

/-- **Near the data of a closed braid, all data are data of closed braids** (with the same
half-planes and permutation). Slab-distinctness is open because the parameter of a sector runs over
the compact interval `[0, 1]`. -/
theorem AngData.eventually_angData (h : AngData M σ d D) :
    ∀ᶠ x in nhds (AngData.coords M D), AngData M σ d (dataOf x) := by
  have hM0 : 0 < M := by have := h.three; omega
  let g : Fin (m + 1) → ℕ → (Coord m M → ℝ) × ℝ → ℝ × ℝ := fun p k z =>
    (1 - z.2) • dataOf z.1 p k + z.2 • angDataNext M σ (dataOf z.1) p k
  have hg : ∀ p k, Continuous (g p k) := fun p k =>
    ((continuous_const.sub continuous_snd).smul ((AngData.continuous_dataOf p k).comp continuous_fst)).add
      (continuous_snd.smul ((continuous_angDataNext_dataOf p k).comp continuous_fst))
  have hslab : ∀ (k : Fin M) (p p' : Fin (m + 1)), ∀ᶠ x in nhds (AngData.coords M D),
      p ≠ p' → ∀ t ∈ Icc (0 : ℝ) 1, g p k (x, t) - g p' k (x, t) ≠ 0 := by
    intro k p p'
    by_cases hpp : p = p'
    · exact Filter.Eventually.of_forall fun _ h => (h hpp).elim
    have := isCompact_Icc.eventually_forall_of_forall_eventually (x₀ := AngData.coords M D)
      (P := fun x t => g p k (x, t) - g p' k (x, t) ≠ 0) fun t ht => by
        refine (((hg p k).sub (hg p' k)).continuousAt).eventually_ne ?_
        intro e
        apply hpp
        refine h.slab k k.2 t ht p p' (sub_eq_zero.1 ?_)
        simpa [g, AngData.dataOf_coords D _ k.2, angDataNext_dataOf_coords hM0 D _ k] using e
    filter_upwards [this] with x hx _ t ht using hx t ht
  have hall := Filter.eventually_all.2 fun k => Filter.eventually_all.2 fun p =>
    Filter.eventually_all.2 fun p' => hslab k p p'
  filter_upwards [hall, h.eventually_good] with x hx hpos
  refine ⟨h.three, hpos.1, h.det, h.sec, fun k hk t ht p p' e => ?_⟩
  by_contra hne
  exact hx ⟨k, hk⟩ p p' hne t ht (sub_eq_zero.2 e)

variable (M σ d) in
/-- **One move of the path**: the data `D₀` and `D₁` differ only at strand `p` on half-plane `k`,
both are in general position, and every point of the segment between them is the data of a closed
braid. This is the hypothesis of the one-vertex move theorem. -/
def PathStep (D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ) : Prop :=
  ∃ p, ∃ k < M, (∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j) ∧
    (∀ s ∈ Icc (0 : ℝ) 1, AngData M σ d (fun q j => (1 - s) • D₀ q j + s • D₁ q j)) ∧
    InGeneral M σ D₀ ∧ InGeneral M σ D₁

lemma dataOf_mix (x y : Coord m M → ℝ) (s : ℝ) :
    dataOf ((1 - s) • x + s • y) = fun q j => (1 - s) • dataOf x q j + s • dataOf y q j := by
  funext q j
  unfold dataOf
  split_ifs <;> simp

/-- **Two readings with the same half-planes, near one closed braid, are joined by one-vertex
moves.** Near the data `D` of a closed braid there is a box in which any two data in general
position are joined by a chain of `PathStep`s. -/
theorem exists_path_same (h : AngData M σ d D) :
    ∃ ε > 0, ∀ x y : Coord m M → ℝ, x ∈ Path.Box (AngData.coords M D) ε →
      y ∈ Path.Box (AngData.coords M D) ε → InGeneral M σ (dataOf x) → InGeneral M σ (dataOf y) →
      Relation.ReflTransGen (PathStep M σ d) (dataOf x) (dataOf y) := by
  obtain ⟨ε, hε, hA⟩ := Metric.eventually_nhds_iff.1 h.eventually_angData
  have hbox : ∀ x ∈ Path.Box (AngData.coords M D) ε, AngData M σ d (dataOf x) := fun x hx =>
    hA <| (dist_pi_lt_iff hε).2 fun c => by rw [Real.dist_eq]; exact hx c
  refine ⟨ε, hε, fun x y hx hy hGx hGy => ?_⟩
  have hc := Path.reach_in_box (vert := fun c : Coord m M => c.1)
    (A := fun x => AngData M σ d (dataOf x)) (G := fun x => InGeneral M σ (dataOf x))
    (fun x => (eval_genPoly_ne_zero_iff h.three x).symm) hbox hx hy hGx hGy
  refine hc.lift dataOf fun a b ⟨v, hv, hseg, ha, hb⟩ => ⟨v.1, v.2, v.2.2, fun q j hqj => ?_,
    fun s hs => by rw [← dataOf_mix]; exact hseg s hs, ha, hb⟩
  unfold dataOf
  split_ifs with hj
  · have hne : (q, (⟨j, hj⟩ : Fin M)) ≠ v := fun e => by
      rcases hqj with h' | h'
      · exact h' (congrArg Prod.fst e)
      · exact h' (congrArg (fun z : Fin (m + 1) × Fin M => z.2.val) e)
    rw [hv ((q, ⟨j, hj⟩), true) hne, hv ((q, ⟨j, hj⟩), false) hne]
  · rfl

end Near

end QOU.MathlibExt.PL
