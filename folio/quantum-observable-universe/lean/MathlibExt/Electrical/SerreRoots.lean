import MathlibExt.Electrical.SerreAlgebra

/-!
# The Lie algebra of the Serre relations has at most one root vector for every positive root

Let `a` be a generalised Cartan matrix that is positive on vectors with coordinates in `ℕ` after
multiplication of the rows by positive integers (`IsFiniteCartan`): the finite types `A`, …, `G` and
their sums. The positive roots are the vectors in `ℕ^ι` in the orbit of the simple roots under the
simple reflections (`IsPosRoot`). Over a commutative ring in which the positive integers are
invertible, the brackets of the generators of a weight that is not a positive root vanish, and those
of a positive root are multiples of one of them (`eq_bot_or_isPosRoot`).

This is the upper bound in the theorem of Serre. Proof: a weight `β` that is not a multiple of a
simple root pairs positively with some simple root `i` in its support, by positivity of the form. By
`mem_wsp_reflect` the brackets of weight `β` are the images under `ad(e i)^p` of those of the reflected
weight, which is lower.
-/

namespace MathlibExt.Electrical

open SimplyLaced (br wt br_cons wt_cons simple sum_wt eq_of_wt_simple)

noncomputable section

variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

namespace SerreLie

variable {a : ι → ι → ℤ}

/-- The pairing of a weight with the simple root `i`. -/
def pairing (a : ι → ι → ℤ) (v : ι → ℤ) (i : ι) : ℤ := ∑ k, a i k * v k

omit [DecidableEq ι] in
theorem pairing_add (v w : ι → ℤ) (i : ι) : pairing a (v + w) i = pairing a v i + pairing a w i := by
  simp only [pairing, Pi.add_apply, mul_add, Finset.sum_add_distrib]

omit [DecidableEq ι] in
theorem pairing_smul (c : ℤ) (v : ι → ℤ) (i : ι) : pairing a (c • v) i = c * pairing a v i := by
  simp only [pairing, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- The simple root `i`. -/
abbrev root (i : ι) : ι → ℤ := Pi.single i 1

theorem pairing_root (i j : ι) : pairing a (root j) i = a i j := by
  rw [pairing, Finset.sum_eq_single j (fun k _ hk => by simp [Pi.single_eq_of_ne hk])
    fun h => absurd (Finset.mem_univ _) h]
  simp

/-- The weight of a word, with integer coordinates. -/
def zwt (w : List ι) : ι → ℤ := fun k => wt w k

omit [Fintype ι] in
theorem zwt_cons (i : ι) (w : List ι) : zwt (i :: w) = zwt w + root i := by
  funext k
  simp only [zwt, wt_cons, Pi.add_apply, Nat.cast_add]
  congr 1
  by_cases h : k = i
  · subst h; simp
  · simp [Pi.single_eq_of_ne h]

variable (R) in
/-- The span of the brackets of weight `v`. -/
def wsp (a : ι → ι → ℤ) (v : ι → ℤ) : Submodule R (SerreLie R a) :=
  Submodule.span R {x | ∃ w, zwt w = v ∧ br (gen R a) w = x}

omit [Fintype ι] in
theorem br_mem_wsp (w : List ι) : br (gen R a) w ∈ wsp R a (zwt w) :=
  Submodule.subset_span ⟨w, rfl, rfl⟩

omit [Fintype ι] in
theorem raise_mem (i : ι) {v : ι → ℤ} {x : SerreLie R a} (hx : x ∈ wsp R a v) :
    ⁅gen R a i, x⁆ ∈ wsp R a (v + root i) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨w, rfl, rfl⟩ := h
    by_cases h0 : w = []
    · rw [h0, br, lie_zero]; exact zero_mem _
    · rw [← br_cons _ i h0, ← zwt_cons]; exact br_mem_wsp _
  | zero => rw [lie_zero]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [lie_add]; exact add_mem h1 h2
  | smul r x _ h => rw [lie_smul]; exact Submodule.smul_mem _ _ h

theorem weightOp_br (i : ι) (w : List ι) :
    weightOp R a i (br (gen R a) w) = pairing a (zwt w) i • br (gen R a) w := by
  induction w with
  | nil => rw [br, map_zero, smul_zero]
  | cons j w ih =>
    by_cases h0 : w = []
    · subst h0
      have : zwt [j] = root j := by rw [zwt_cons]; funext k; simp [zwt, wt]
      rw [this, pairing_root]; exact weightOp_gen i j
    · rw [br_cons _ j h0, LieDerivation.apply_lie_eq_add, ih, weightOp_gen, zwt_cons, pairing_add,
        pairing_root, lie_zsmul, zsmul_lie, add_smul]

theorem weightOp_mem (i : ι) {v : ι → ℤ} {x : SerreLie R a} (hx : x ∈ wsp R a v) :
    weightOp R a i x = pairing a v i • x := by
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨w, rfl, rfl⟩ := h; exact weightOp_br i w
  | zero => rw [map_zero, smul_zero]
  | add x y _ _ h1 h2 => rw [map_add, h1, h2, smul_add]
  | smul r x _ h => rw [map_smul, h, smul_comm]

variable (ha : IsCartan a)

omit [Fintype ι] in
theorem cofOp_br (i : ι) {w : List ι} (h : w ≠ [i]) : cofOp R ha i (br (gen R a) w) = 0 := by
  match w with
  | [] => rw [br, map_zero]
  | [j] => exact (cofOp_gen ha i j).trans (if_neg fun hj => h (by rw [hj]))
  | j :: k :: w => exact cofOp_lie ha i _ _

theorem lowerOp_br (i : ι) (w : List ι) :
    lowerOp R ha i (br (gen R a) w) ∈ wsp R a (zwt w - root i) := by
  induction w with
  | nil => rw [br, map_zero]; exact zero_mem _
  | cons j w ih =>
    by_cases h0 : w = []
    · subst h0
      rw [br, lowerOp_gen]; exact zero_mem _
    rw [br_cons _ j h0, lowerOp_lie, lowerOp_gen, zero_lie, add_zero, cofOp_gen]
    refine sub_mem (add_mem ?_ ?_) ?_
    · have := raise_mem j ih
      rwa [sub_add_eq_add_sub, ← zwt_cons] at this
    · by_cases hj : j = i
      · subst hj
        rw [weightOp_br, zwt_cons, add_sub_cancel_right]
        exact Submodule.smul_mem _ _ (zsmul_mem (br_mem_wsp w) _)
      · rw [if_neg hj, zero_smul]; exact zero_mem _
    · by_cases hw : w = [i]
      · subst hw
        have h1 : zwt [j, i] - root i = zwt [j] := by
          rw [zwt_cons, zwt_cons, zwt_cons]; abel
        rw [h1, weightOp_gen]
        exact Submodule.smul_mem _ _ (zsmul_mem (br_mem_wsp [j]) _)
      · rw [cofOp_br ha i hw, zero_smul]; exact zero_mem _

theorem lowerOp_mem (i : ι) {v : ι → ℤ} {x : SerreLie R a} (hx : x ∈ wsp R a v) :
    lowerOp R ha i x ∈ wsp R a (v - root i) := by
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨w, rfl, rfl⟩ := h; exact lowerOp_br ha i w
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [map_add]; exact add_mem h1 h2
  | smul r x _ h => rw [map_smul]; exact Submodule.smul_mem _ _ h

omit [Fintype ι] in
theorem cofOp_mem (i : ι) {v : ι → ℤ} {k : ι} (hk : k ≠ i) (hv : v k ≠ 0) {x : SerreLie R a}
    (hx : x ∈ wsp R a v) : cofOp R ha i x = 0 := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨w, rfl, rfl⟩ := h
    refine cofOp_br ha i fun h => hv ?_
    rw [h, zwt, wt_cons, wt, zero_add, simple, Pi.single_eq_of_ne hk, Nat.cast_zero]
  | zero => rw [map_zero]
  | add x y _ _ h1 h2 => rw [map_add, h1, h2, add_zero]
  | smul r x _ h => rw [map_smul, h, smul_zero]

omit [Fintype ι] in
theorem wsp_eq_bot {v : ι → ℤ} {k : ι} (hv : v k < 0) : wsp R a v = ⊥ :=
  Submodule.span_eq_bot.mpr fun x ⟨w, hw, _⟩ => by
    rw [← hw, zwt] at hv; exact absurd hv (by omega)

omit [Fintype ι] [DecidableEq ι] in
/-- The adjoint action of a generator is locally nilpotent. -/
theorem exists_iterate_eq_zero (i : ι) (x : SerreLie R a) :
    ∃ n, ((LieAlgebra.ad R (SerreLie R a) (gen R a i)) ^ n) x = 0 := by
  set E := LieAlgebra.ad R (SerreLie R a) (gen R a i) with hE
  have hmono : ∀ {x n}, (E ^ n) x = 0 → ∀ m ≥ n, (E ^ m) x = 0 := fun {x n} h m hm => by
    rw [← Nat.sub_add_cancel hm, pow_add, Module.End.mul_apply, h, map_zero]
  have hD : ∀ (n : ℕ) (x y : SerreLie R a), (E ^ n) ⁅x, y⁆
      = ∑ k ∈ Finset.range (n + 1), n.choose k • ⁅(E ^ k) x, (E ^ (n - k)) y⁆ := fun n x y => by
    let F : LieDerivation R (SerreLie R a) (SerreLie R a) :=
      { toLinearMap := E
        leibniz' := fun x y => by
          simp only [hE, LieAlgebra.ad_apply]
          rw [leibniz_lie, ← lie_skew y]; abel }
    have := F.iterate_apply_lie' n x y
    simp only [Module.End.pow_apply]
    exact this
  let S : LieSubalgebra R (SerreLie R a) :=
    { carrier := {x | ∃ n, (E ^ n) x = 0}
      zero_mem' := ⟨0, map_zero _⟩
      add_mem' := fun ⟨n, hn⟩ ⟨m, hm⟩ => ⟨max n m, by
        rw [map_add, hmono hn _ (le_max_left _ _), hmono hm _ (le_max_right _ _), add_zero]⟩
      smul_mem' := fun c x ⟨n, hn⟩ => ⟨n, by rw [map_smul, hn, smul_zero]⟩
      lie_mem' := fun {x y} ⟨n, hn⟩ ⟨m, hm⟩ => ⟨n + m, by
        rw [hD]
        refine Finset.sum_eq_zero fun k _ => ?_
        rcases le_or_gt n k with h | h
        · rw [hmono hn k h, zero_lie, smul_zero]
        · rw [hmono hm _ (show m ≤ n + m - k by omega), lie_zero, smul_zero]⟩ }
  have hS : S = ⊤ := by
    refine top_le_iff.mp (lieSpan_gen R a ▸ LieSubalgebra.lieSpan_le.mpr ?_)
    rintro _ ⟨j, rfl⟩
    by_cases hij : i = j
    · subst hij
      exact ⟨1, by rw [pow_one, hE, LieAlgebra.ad_apply, lie_self]⟩
    · refine ⟨(1 - a i j).toNat, ?_⟩
      rw [Module.End.pow_apply]
      exact isSerre R a i j hij
  have : x ∈ S := hS ▸ LieSubalgebra.mem_top x
  exact this

include ha in
/-- **Reflection of weights**: if `v` is not a multiple of the simple root `i` and pairs with it to
`p ≥ 0`, every element of weight `v` is `ad(e i)^p` of an element of the reflected weight. -/
theorem mem_wsp_reflect (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (i : ι) {v : ι → ℤ} {k : ι} (hk : k ≠ i)
    (hv : v k ≠ 0) {p : ℕ} (hp : pairing a v i = p) {x : SerreLie R a} (hx : x ∈ wsp R a v) :
    ∃ y ∈ wsp R a (v - (p : ℤ) • root i), ((LieAlgebra.ad R (SerreLie R a) (gen R a i)) ^ p) y = x := by
  have hs : SerreStrings.IsString (fun m : ℤ => wsp R a (v + m • root i))
      (LieAlgebra.ad R (SerreLie R a) (gen R a i)) (lowerOp R ha i) p :=
    { raise := fun m x hx => by
        have := raise_mem i hx
        rwa [add_assoc, ← add_one_zsmul] at this
      lower := fun m x hx => by
        have := lowerOp_mem ha i hx
        rwa [add_sub_assoc, show m • root i - root i = (m - 1) • root i by rw [sub_smul, one_smul]] at this
      comm := fun m x hx => by
        have hc : cofOp R ha i x = 0 := cofOp_mem ha i hk (v := v + m • root i) (by
          rw [Pi.add_apply, Pi.smul_apply, root, Pi.single_eq_of_ne hk, smul_zero, add_zero]; exact hv) hx
        rw [LieAlgebra.ad_apply, LieAlgebra.ad_apply, lowerOp_lie, lowerOp_gen, zero_lie, cofOp_gen,
          if_pos rfl, hc, zero_smul, sub_zero, add_zero, weightOp_mem i hx, pairing_add, hp,
          pairing_smul, pairing_root, ha.diag, neg_smul, one_smul, mul_comm m 2]
        abel }
  have h0 : v + (0 : ℤ) • root i = v := by rw [zero_smul, add_zero]
  obtain ⟨y, hy, h⟩ := hs.exists_pow_pow_eq hu (x := x) (by rw [h0]; exact hx)
    (exists_iterate_eq_zero i x)
  refine ⟨_, ?_, h⟩
  have := hs.pow_mem p hy
  rwa [zero_sub, neg_smul, ← sub_eq_add_neg] at this

/-! ## Positive roots -/

/-- The orbit of the simple roots under the simple reflections. -/
inductive InOrbit (a : ι → ι → ℤ) : (ι → ℤ) → Prop
  | simple (i : ι) : InOrbit a (root i)
  | reflect (i : ι) {v : ι → ℤ} : InOrbit a v → InOrbit a (v - pairing a v i • root i)

/-- The positive roots: the vectors with coordinates in `ℕ` in the orbit of the simple roots. -/
def IsPosRoot (a : ι → ι → ℤ) (β : ι → ℕ) : Prop := InOrbit a fun k => (β k : ℤ)

/-- The Cartan matrices of finite type: a positive multiple `d i` of each row gives a symmetric matrix
that is positive on the nonzero vectors with coordinates in `ℕ`. -/
structure IsFiniteCartan (a : ι → ι → ℤ) : Prop where
  diag : ∀ i, a i i = 2
  off : ∀ i j, i ≠ j → a i j ≤ 0
  form : ∃ d : ι → ℕ, (∀ i, 0 < d i) ∧ (∀ i j, d i * a i j = d j * a j i) ∧
    ∀ β : ι → ℕ, β ≠ 0 → 0 < ∑ i, ∑ j, (β i : ℤ) * β j * (d i * a i j)

omit [DecidableEq ι] in
theorem IsFiniteCartan.isCartan (h : IsFiniteCartan a) : IsCartan a where
  diag := h.diag
  off := h.off
  zero i j hij := by
    obtain ⟨d, hd, hs, -⟩ := h.form
    have := hs i j
    rw [hij, mul_zero] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (by exact_mod_cast (hd j).ne')

omit [DecidableEq ι] in
/-- A nonzero weight pairs positively with a simple root in its support. -/
theorem IsFiniteCartan.exists_pairing_pos (h : IsFiniteCartan a) {β : ι → ℕ} (hβ : β ≠ 0) :
    ∃ i, 0 < pairing a (fun k => (β k : ℤ)) i := by
  obtain ⟨d, hd, -, hp⟩ := h.form
  by_contra hn
  push_neg at hn
  refine absurd (hp β hβ) (not_lt.mpr (Finset.sum_nonpos fun i _ => ?_))
  have : ∑ j, (β i : ℤ) * β j * (d i * a i j) = (β i * d i) * pairing a (fun k => (β k : ℤ)) i := by
    rw [pairing, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [this]
  exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (hn i)

omit [Fintype ι] in
/-- A word with two or more letters, all equal, has the bracket `0`. -/
theorem br_eq_zero_of_wt {i : ι} : ∀ {w : List ι}, (∀ k ≠ i, wt w k = 0) → w.length ≠ 1 →
    br (gen R a) w = 0
  | [], _, _ => rfl
  | [_], _, h => absurd rfl h
  | j :: k :: w, h, _ => by
    have hj : j = i := by
      by_contra hj
      have := h j hj
      rw [wt_cons, Pi.add_apply, simple, Pi.single_eq_same] at this; omega
    have h' : ∀ l ≠ i, wt (k :: w) l = 0 := fun l hl => by
      have := h l hl
      rw [wt_cons, Pi.add_apply] at this; omega
    have hk : k = i := by
      by_contra hk
      have := h' k hk
      rw [wt_cons, Pi.add_apply, simple, Pi.single_eq_same] at this; omega
    rw [br_cons _ _ (List.cons_ne_nil _ _)]
    rcases w with _ | ⟨l, w⟩
    · rw [hj, hk, br, lie_self]
    · rw [br_eq_zero_of_wt h' (by simp), lie_zero]

omit [Fintype ι] [DecidableEq ι] in
theorem br_replicate_append (i : ι) (p : ℕ) {w : List ι} (hw : w ≠ []) :
    br (gen R a) (List.replicate p i ++ w)
      = ((LieAlgebra.ad R (SerreLie R a) (gen R a i)) ^ p) (br (gen R a) w) := by
  induction p with
  | zero => rfl
  | succ p ih =>
    rw [List.replicate_succ, List.cons_append, br_cons _ _ (by simp [hw]), ih, pow_succ']; rfl

omit [Fintype ι] in
theorem zwt_replicate_append (i : ι) (p : ℕ) (w : List ι) :
    zwt (List.replicate p i ++ w) = zwt w + (p : ℤ) • root i := by
  induction p with
  | zero => simp
  | succ p ih =>
    rw [List.replicate_succ, List.cons_append, zwt_cons, ih]; push_cast; rw [add_smul, one_smul, add_assoc]

/-- **At most one root vector for every positive root.** The brackets of weight `β ≠ 0` vanish, or `β`
is a positive root and they are multiples of one of them. -/
theorem eq_bot_or_isPosRoot (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (ha : IsFiniteCartan a) (n : ℕ) :
    ∀ β : ι → ℕ, ∑ k, β k = n → β ≠ 0 → wsp R a (fun k => (β k : ℤ)) = ⊥ ∨
      (IsPosRoot a β ∧ ∃ w, wt w = β ∧
        ∀ x ∈ wsp R a (fun k => (β k : ℤ)), ∃ r : R, x = r • br (gen R a) w) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro β hn hβ
  obtain ⟨i, hi⟩ := ha.exists_pairing_pos hβ
  by_cases hk : ∃ k, k ≠ i ∧ β k ≠ 0
  · obtain ⟨k, hk, hβk⟩ := hk
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le hi.le
    have hp0 : 0 < p := by omega
    have hrefl := fun x hx => mem_wsp_reflect (R := R) (x := x) ha.isCartan hu i hk
      (v := fun k => (β k : ℤ)) (Nat.cast_ne_zero.mpr hβk) hp hx
    by_cases hlt : β i < p
    · refine Or.inl ((Submodule.eq_bot_iff _).mpr fun x hx => ?_)
      obtain ⟨y, hy, rfl⟩ := hrefl x hx
      rw [wsp_eq_bot (k := i) (by simp; omega), Submodule.mem_bot] at hy
      rw [hy, map_zero]
    · let γ : ι → ℕ := fun k => if k = i then β k - p else β k
      have hγ : (fun k => (β k : ℤ)) - (p : ℤ) • root i = fun k => (γ k : ℤ) := by
        funext l
        by_cases hl : l = i
        · subst hl; simp only [γ, Pi.sub_apply, Pi.smul_apply, root, Pi.single_eq_same, if_true]
          push_cast [Nat.cast_sub (not_lt.mp hlt)]; simp
        · simp [γ, hl]
      have hle : ∑ k, γ k < n := by
        rw [← hn]
        refine Finset.sum_lt_sum (fun l _ => ?_) ⟨i, Finset.mem_univ _, ?_⟩
        · by_cases hl : l = i <;> simp [γ, hl]
        · simp only [γ, if_true]; omega
      have hγ0 : γ ≠ 0 := fun h => hβk (by simpa [γ, hk] using congrFun h k)
      rw [hγ] at hrefl
      rcases ih _ hle γ rfl hγ0 with h | ⟨h1, w, hw, h2⟩
      · refine Or.inl ((Submodule.eq_bot_iff _).mpr fun x hx => ?_)
        obtain ⟨y, hy, rfl⟩ := hrefl x hx
        rw [h, Submodule.mem_bot] at hy
        rw [hy, map_zero]
      · have hβγ : (fun k => (β k : ℤ)) = (fun k => (γ k : ℤ)) + (p : ℤ) • root i := by
          rw [← hγ]; abel
        refine Or.inr ⟨?_, List.replicate p i ++ w, ?_, fun x hx => ?_⟩
        · have h3 := InOrbit.reflect i h1
          have h4 : pairing a (fun k => (γ k : ℤ)) i = -p := by
            rw [← hγ, sub_eq_add_neg, ← neg_smul, pairing_add, pairing_smul, pairing_root,
              ha.diag, hp]
            ring
          rw [h4, neg_smul, sub_neg_eq_add, ← hβγ] at h3
          exact h3
        · funext l
          have := congrFun (zwt_replicate_append i p w) l
          have h5 : zwt w = fun k => (γ k : ℤ) := by rw [← hw]; rfl
          rw [h5, ← hβγ] at this
          exact Int.ofNat_inj.mp this
        · obtain ⟨y, hy, rfl⟩ := hrefl x hx
          obtain ⟨r, rfl⟩ := h2 y hy
          exact ⟨r, by
            rw [br_replicate_append i p (fun h => hγ0 (by rw [← hw, h]; rfl)), map_smul]⟩
  · push_neg at hk
    by_cases h1 : β i = 1
    · have hβi : β = wt [i] := by
        funext l
        rw [wt_cons, wt, zero_add]
        by_cases hl : l = i
        · subst hl; rw [h1, simple, Pi.single_eq_same]
        · rw [hk l hl, simple, Pi.single_eq_of_ne hl]
      refine Or.inr ⟨?_, [i], hβi.symm, fun x hx => ?_⟩
      · have : (fun k => (β k : ℤ)) = root i := by
          funext l
          by_cases hl : l = i
          · subst hl; simp [h1]
          · simp [hk l hl, hl]
        rw [IsPosRoot, this]; exact InOrbit.simple i
      · induction hx using Submodule.span_induction with
        | mem x h =>
          obtain ⟨w, hw, rfl⟩ := h
          refine ⟨1, ?_⟩
          have h2 : wt w = simple i := by
            funext l
            have h3 : wt w l = β l := Int.ofNat_inj.mp (congrFun hw l)
            rw [h3, hβi, wt_cons, wt, zero_add]
          rw [eq_of_wt_simple h2, one_smul]
        | zero => exact ⟨0, (zero_smul _ _).symm⟩
        | add x y _ _ h1 h2 =>
          obtain ⟨r, rfl⟩ := h1; obtain ⟨s, rfl⟩ := h2; exact ⟨r + s, (add_smul _ _ _).symm⟩
        | smul c x _ h => obtain ⟨r, rfl⟩ := h; exact ⟨c * r, smul_smul _ _ _⟩
    · refine Or.inl (Submodule.span_eq_bot.mpr fun x ⟨w, hw, hx⟩ => ?_)
      have h3 : ∀ l, wt w l = β l := fun l => Int.ofNat_inj.mp (congrFun hw l)
      rw [← hx]
      refine br_eq_zero_of_wt (i := i) (fun l hl => by rw [h3, hk l hl]) fun h => h1 ?_
      rw [← h, ← sum_wt, Finset.sum_eq_single i (fun l _ hl => by rw [h3, hk l hl])
        fun h => absurd (Finset.mem_univ _) h, h3]

end SerreLie

end

end MathlibExt.Electrical
