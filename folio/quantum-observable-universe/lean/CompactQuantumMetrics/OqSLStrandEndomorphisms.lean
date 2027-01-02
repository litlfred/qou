import CompactQuantumMetrics.OqSLLatticeWords

/-!
# The endomorphisms of any number of strands are the combinations of crossings, over every commutative ring

`V` is the strand of `O_q(SL_n)` over a commutative ring `R`, with a unit `q`. Nothing is assumed about `q`-integers: `q` may be
a root of unity, and `R` may have any characteristic.

* `Comm.eq_zero`: an operator that commutes with the coaction and vanishes at all pairs of lattice words is zero.
* `comm_asym`: the antisymmetriser commutes with the coaction; for at most `n` strands it is therefore a combination of crossings.
* `lead_of_lat`: every pair of lattice words of the same content leads in some combination of crossings. This is proved for every
  family of rings with the properties `StrandRings`.
* `Leading.linearIndependent`, `Leading.mem_span`: a family of combinations of crossings in which every pair of lattice words of
  the same content leads once is linearly independent and spans the endomorphisms.
* `isHom_iff_mem_crossings`: **for every `M`, the endomorphisms of `V^{⊗M}` are exactly the combinations of crossings.**

The last statement follows from the others by elimination: subtracting combinations of crossings removes the entries of an
endomorphism at the pairs of lattice words one after another.

Over the integral form of the quantum group this is a theorem of Du, Parshall and Scott, *Quantum Weyl reciprocity and tilting
modules*, Comm. Math. Phys. (1998), proved there with tilting modules (reference not checked against the text). The proof here is elementary and uses the coordinate
algebra.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function TensorProduct QExterior MathlibExt.HopfIntegral

variable {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### A homomorphism that vanishes at the pairs of lattice words is zero -/

section Rel

variable {B' : Type*} [Ring B'] [Algebra R B']

theorem Comm.rel {X : Op R n M} (hX : Comm q X) {y : Fin n → Fin n → B'} (hy : IsFRT (R := R) (q := q) y)
    (hd : minor q y univ univ = 1) (c d : W n M) :
    ∑ e, ker X c e • strands y e d = ∑ e, ker X e d • strands y c e := by
  let f : OqSL R q n →ₐ[R] B' := slLift (lift _ hy) (by
    have h1 := minor_map (q := q) (lift _ hy) (x R q n) univ univ
    simp only [lift_x] at h1
    exact h1.trans hd)
  have hf : (fun i j => f (slx R q n i j)) = y := by
    funext i j; exact (slLift_toSL _ _ _).trans (lift_x _ _ _ _)
  have h1 := congrArg f (hX c d)
  simpa only [map_sum, map_smul, map_strands, hf] using h1

end Rel

theorem wgt_eq_sum (c : W n M) : wgt c = ∑ x : Fin n, #{k | c k = x} * (x : ℕ) := by
  rw [wgt, ← sum_fiberwise univ c]
  refine sum_congr rfl fun x _ => ?_
  rw [sum_congr rfl fun k hk => congrArg Fin.val (mem_filter.1 hk).2, sum_const, smul_eq_mul]

theorem Comm.wgt_eq {X : Op R n M} (hX : Comm q X) {c d : W n M} (h : ker X c d ≠ 0) : wgt c = wgt d := by
  rw [wgt_eq_sum, wgt_eq_sum]; exact sum_congr rfl fun x _ => by rw [hX.card_eq h]

theorem eq_zero_of_lat {v : W n M → R} (hv : ∀ a b : Fin n, (a : ℕ) + 1 = b → ∀ r, 0 < r → ∀ c, rais q a b r v c = 0)
    (h0 : ∀ c, Lat c → v c = 0) (c : W n M) : v c = 0 :=
  eq_zero_of_lattice q (fun _ => 0) v (fun a b hab r hr => hv a b hab r (by simpa using hr))
    (fun c hc => h0 c fun t x y hxy => by simpa using hc t x y hxy) c

theorem Comm.eq_zero {X : Op R n M} (hX : Comm q X) (h0 : ∀ c d, Lat c → Lat d → ker X c d = 0) : X = 0 := by
  have key : ∀ (D : ℕ) (c d : W n M), wgt d = D → ker X c d = 0 := by
    intro D
    induction D using Nat.strong_induction_on with
    | _ D ih =>
      have col : ∀ d, wgt d = D → (∀ c, Lat c → ker X c d = 0) → ∀ c, ker X c d = 0 := fun d hd =>
        eq_zero_of_lat (q := q) (v := fun c => ker X c d) fun a b hab r hr c => by
          have h1 := congrArg (deg r) (hX.rel (isFRT_dp q hab) (det_dp q hab) c d)
          simp only [map_sum, map_smul, smul_eq_mul] at h1
          rw [rais, ← h1]
          refine sum_eq_zero fun e _ => ?_
          by_cases h2 : deg r (strands (dp q a b) e d) = 0
          · rw [h2, mul_zero]
          · have h3 := wgt_of_deg_ne_zero q hab e d r h2
            rw [ih (wgt e) (by omega) c e rfl, zero_mul]
      have row : ∀ c, wgt c = D → (∀ d, Lat d → ker X c d = 0) → ∀ d, ker X c d = 0 := fun c hc =>
        eq_zero_of_lat (q := q) (v := fun d => ker X c d) fun a b hab r hr d => by
          have h1 := congrArg (deg r) (hX.rel (isFRT_dp q hab).transpose
            ((minor_transpose (isFRT_dp q hab) _ _).trans (det_dp q hab)) c d)
          simp only [map_sum, map_smul, smul_eq_mul] at h1
          refine Eq.trans h1 (sum_eq_zero fun e _ => ?_)
          by_cases h2 : deg r (strands (fun i j => dp q a b j i) c e) = 0
          · rw [h2, mul_zero]
          · have h3 := wgt_of_deg_ne_zero q hab e c r h2
            by_contra h4
            have h5 := hX.wgt_eq (left_ne_zero_of_mul h4)
            exact h4 (by rw [ih (wgt d) (by omega) e d rfl, zero_mul])
      intro c d hd
      refine col d hd (fun c hc => ?_) c
      by_contra h
      exact h (row c ((hX.wgt_eq h).trans hd) (fun d hd => h0 c d hc hd) d)
  exact ker_ext fun c d => key _ c d rfl

/-! ### The antisymmetriser on a run -/

variable (q) in
/-- The coefficient of the word `c` at the exterior monomial of the letters `I`. -/
def ext (c : W n M) (I : Finset (Fin n)) : R := if Injective c ∧ univ.image c = I then (-(q : R)) ^ inversions c else 0

theorem prod_gen_eq_sum (c : W n M) : (List.ofFn fun k => gen R (-(q : R)) (c k)).prod =
    ∑ I, ext q c I • basis (Fin n) R (-(q : R)) I := by
  rw [prod_gen]
  split_ifs with h
  · rw [sum_eq_single (univ.image c)]
    · rw [ext, ite_eq_left ⟨h, rfl⟩]
    · intro I _ hI; rw [ext, ite_eq_right fun h => hI h.2.symm, zero_smul]
    · exact fun h => absurd (mem_univ _) h
  · exact (sum_eq_zero fun I _ => by rw [ext, ite_eq_right fun h' => h h'.1, zero_smul]).symm

theorem sum_ext {B' : Type*} [Ring B'] [Algebra R B'] {y : Fin n → Fin n → B'} (hy : IsFRT (R := R) (q := q) y) (c : W n M)
    (J : Finset (Fin n)) : ∑ d, ext q d J • strands y c d = ∑ I, ext q c I • minor q y I J := by
  refine congrFun (coeff_unique (q := q) (c := fun J => ∑ d, ext q d J • strands y c d)
    (d := fun J => ∑ I, ext q c I • minor q y I J) ?_) J
  have h1 := prod_coactArray (q := q) y c
  have h2 : (List.ofFn fun k => coactArray q y (c k)).prod = coact hy (List.ofFn fun k => gen R (-(q : R)) (c k)).prod := by
    rw [map_list_prod, List.map_ofFn]
    congr 2
    funext k
    exact (QExterior.lift_gen _ _ _).symm
  rw [h2, prod_gen_eq_sum, map_sum] at h1
  simp only [map_smul, coact_basis, prod_gen_eq_sum, tmul_sum, smul_sum, tmul_smul, smul_tmul'] at h1
  simp only [sum_tmul]
  rw [sum_comm, sum_comm (s := (univ : Finset (Finset (Fin n)))) (t := (univ : Finset (Finset (Fin n))))]
  exact h1.symm

/-- The antisymmetriser. -/
def asym (q : Rˣ) (n l : ℕ) : Op R n l := ofKer fun c d => ∑ I, ext q c I * ext q d I

theorem comm_asym (l : ℕ) : Comm q (asym q n l) := fun c d => by
  have h1 := fun I => sum_ext (isFRT_slx (R := R) (q := q) (n := n)) c I
  have h2 := fun I => sum_ext (isFRT_slx (R := R) (q := q) (n := n)).transpose d I
  simp only [asym, ker_ofKer, sum_smul, mul_smul]
  rw [sum_comm, sum_comm (s := (univ : Finset (W n l)))]
  have h3 : ∀ e, strands (fun i j => slx R q n j i) d e = strands (slx R q n) e d := fun _ => rfl
  simp only [h3, minor_transpose isFRT_slx] at h2
  simp only [smul_comm (ext q _ _) (ext q d _), ← smul_sum, h1, h2]
  simp only [smul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => smul_comm _ _ _

theorem asym_ne_zero {l : ℕ} {c d : W n l} (h : ker (asym q n l) c d ≠ 0) : Injective c ∧ Injective d := by
  rw [asym, ker_ofKer] at h
  obtain ⟨I, -, hI⟩ := exists_ne_zero_of_sum_ne_zero h
  constructor
  · by_contra h1; exact left_ne_zero_of_mul hI (ite_eq_right fun h => h1 h.1)
  · by_contra h1; exact right_ne_zero_of_mul hI (ite_eq_right fun h => h1 h.1)

theorem isUnit_asym {l : ℕ} {c : W n l} (h : Injective c) : IsUnit (ker (asym q n l) c c) := by
  rw [asym, ker_ofKer, sum_eq_single (univ.image c)]
  · rw [ext, ite_eq_left ⟨h, rfl⟩]
    exact (q.isUnit.neg.pow _).mul (q.isUnit.neg.pow _)
  · intro I _ hI; rw [ext, ite_eq_right fun h => hI h.2.symm, zero_mul]
  · exact fun h => absurd (mem_univ _) h

/-! ### Crossings of the first letters -/

/-- `X ⊗ 1`. -/
def emb (m k : ℕ) : Op R n k →ₐ[R] Op R n (m + k) := AlgHom.ofLinearMap
  { toFun := fun X => ofKer fun c d => if tl k c = tl k d then ker X (hd k c) (hd k d) else 0
    map_add' := fun X Y => ker_ext fun c d => by simp only [ker_ofKer, ker_add]; split_ifs <;> simp
    map_smul' := fun r X => ker_ext fun c d => by simp only [ker_ofKer, ker_smul, RingHom.id_apply]; split_ifs <;> simp }
  (ker_ext (forall_app.2 fun σ J => forall_app.2 fun τ K => by
    change ker (ofKer _) _ _ = _
    rw [ker_ofKer, ker_one, ker_one, hd_app, hd_app, tl_app, tl_app]
    have h : app k σ J = app k τ K ↔ σ = τ ∧ J = K := ⟨fun h => ⟨by rw [← hd_app k σ J, h, hd_app], by rw [← tl_app k σ J, h, tl_app]⟩,
      fun h => by rw [h.1, h.2]⟩
    simp only [h]
    by_cases h1 : J = K <;> by_cases h2 : σ = τ <;> simp [h1, h2]))
  (fun X Y => ker_ext (forall_app.2 fun σ J => forall_app.2 fun τ K => by
    change ker (ofKer _) _ _ = ker (ofKer _ * ofKer _) _ _
    simp only [ker_mul, ker_ofKer, sum_app, hd_app, tl_app]
    by_cases h1 : J = K <;> simp [h1]))

@[simp] theorem emb_app (m k : ℕ) (X : Op R n k) (σ τ : W n k) (J K : W n m) :
    ker (emb m k X) (app k σ J) (app k τ K) = if J = K then ker X σ τ else 0 := by
  change ker (ofKer _) _ _ = _
  rw [ker_ofKer, hd_app, hd_app, tl_app, tl_app]

theorem emb_up (m k : ℕ) (X : Op R n k) : emb m (k + 1) (up X) = up (emb m k X) := by
  refine ker_ext (forall_app.2 fun σ J => forall_app.2 fun τ K => ?_)
  rw [emb_app, ← con_self_tail σ, ← con_self_tail τ, up_con, app_con, app_con]
  refine Eq.trans ?_ (up_con (emb m k X) (σ 0) (τ 0) (app k (Fin.tail σ) J) (app k (Fin.tail τ) K)).symm
  rw [emb_app]
  split_ifs <;> rfl

theorem app_inj {m k : ℕ} {σ τ : W n k} {J K : W n m} : app k σ J = app k τ K ↔ σ = τ ∧ J = K :=
  ⟨fun h => ⟨by rw [← hd_app k σ J, h, hd_app], by rw [← tl_app k σ J, h, tl_app]⟩, fun h => by rw [h.1, h.2]⟩

theorem emb_g (q : Rˣ) (m : ℕ) : ∀ {k p : ℕ}, p < k → emb m (k + 1) (g (n := n) q k p) = g q (m + k) p
  | k + 1, 0, _ => by
    refine ker_ext (forall_app.2 fun σ J => forall_app.2 fun τ K => ?_)
    rw [emb_app]
    obtain ⟨i, σ, rfl⟩ : ∃ k J, σ = con k J := ⟨_, _, (con_self_tail σ).symm⟩
    obtain ⟨k', σ, rfl⟩ : ∃ k J, σ = con k J := ⟨_, _, (con_self_tail σ).symm⟩
    obtain ⟨j, τ, rfl⟩ : ∃ k J, τ = con k J := ⟨_, _, (con_self_tail τ).symm⟩
    obtain ⟨l, τ, rfl⟩ : ∃ k J, τ = con k J := ⟨_, _, (con_self_tail τ).symm⟩
    rw [g_zero, tw_con]
    refine Eq.trans ?_ (tw_con q i k' j l (app k σ J) (app k τ K)).symm
    simp only [app_inj]
    by_cases h1 : J = K <;> by_cases h2 : σ = τ <;> simp [h1, h2]
  | k + 1, p + 1, hp => by rw [g_succ, emb_up, emb_g q m (Nat.lt_of_succ_lt_succ hp)]; rfl

theorem emb_mem (m : ℕ) : ∀ {k : ℕ} {X : Op R n k}, X ∈ BB n q k → emb m k X ∈ BB n q (m + k)
  | 0, X, _ => by rw [scalar_of_zero X, AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ _
  | k + 1, X, hX => by
    have h : BB n q (k + 1) ≤ (BB n q (m + (k + 1))).comap (emb m (k + 1)) := Algebra.adjoin_le (by
      rintro _ ⟨p, hp, rfl⟩
      change emb m (k + 1) (g q k p) ∈ B n q (m + k)
      rw [emb_g q m hp]
      exact g_mem q (Nat.lt_of_lt_of_le hp (Nat.le_add_left _ _)))
    exact h hX

theorem upk_app (k : ℕ) {m : ℕ} (X : Op R n m) : ∀ (σ τ : W n k) (J K : W n m),
    ker (upk k X) (app k σ J) (app k τ K) = if σ = τ then ker X J K else 0 := by
  induction k with
  | zero => intro σ τ J K; rw [ite_eq_left (Subsingleton.elim _ _)]; rfl
  | succ k ih =>
    refine forall_con.2 fun i σ => forall_con.2 fun j τ => fun J K => ?_
    refine (up_con (upk k X) i j (app k σ J) (app k τ K)).trans ?_
    rw [ih]
    simp only [con_inj]
    by_cases h1 : i = j <;> by_cases h2 : σ = τ <;> simp [h1, h2]

/-! ### Words made of runs lead -/

theorem cnt_app {m : ℕ} (x : Fin n) : ∀ (k : ℕ) (σ : W n k) (J : W n m) (t : ℕ), cnt (app k σ J) t x = cnt σ t x + cnt J (t - k) x
  | 0, σ, J, t => by
    have : cnt σ t x = 0 := by rw [cnt, card_eq_zero]; exact Subsingleton.elim _ _
    rw [this, zero_add]; rfl
  | k + 1, σ, J, 0 => by rw [Nat.zero_sub, cnt_zero, cnt_zero, cnt_zero]
  | k + 1, σ, J, t + 1 => by
    obtain ⟨i, σ, rfl⟩ : ∃ k J, σ = con k J := ⟨_, _, (con_self_tail σ).symm⟩
    refine (cnt_con i (app k σ J) t x).trans ?_
    rw [cnt_con, Nat.add_sub_add_right, add_assoc, ← cnt_app x k σ J t]

theorem low_app {m : ℕ} (k : ℕ) (σ : W n k) (J : W n m) (t j : ℕ) : low (app k σ J) t j = low σ t j + low J (t - k) j := by
  simp only [low, cnt_app, ← sum_add_distrib]
  exact sum_congr rfl fun x _ => by split_ifs <;> rfl

theorem low_eq_card (c : W n M) (t j : ℕ) : low c t j = #{s : Fin M | (s : ℕ) < t ∧ (c s : ℕ) ≤ j} := by
  rw [Finset.card_eq_sum_card_fiberwise (f := c) (t := univ) fun _ _ => mem_coe.2 (mem_univ _), low]
  refine sum_congr rfl fun x _ => ?_
  rw [filter_filter]
  split_ifs with h
  · rw [cnt]; congr 1; ext s; simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun h1 => ⟨⟨h1.1, h1.2 ▸ h⟩, h1.2⟩, fun h1 => ⟨h1.1.1, h1.2⟩⟩
  · symm; rw [card_eq_zero, filter_eq_empty_iff]
    rintro s - ⟨⟨-, h1⟩, rfl⟩; exact h h1

theorem dom_run {l : ℕ} {σ₀ σ : W n l} (h₀ : ∀ s, (σ₀ s : ℕ) = s) (hσ : Injective σ) : Dom σ₀ σ := by
  intro t j
  rw [low_eq_card, low_eq_card]
  simp only [h₀]
  by_cases h1 : t ≤ j + 1
  · refine card_le_card fun s hs => ?_
    simp only [mem_filter, mem_univ, true_and] at hs ⊢; omega
  · by_cases h2 : l ≤ j + 1
    · refine card_le_card fun s _ => ?_
      have := s.2
      simp only [mem_filter, mem_univ, true_and]; omega
    · have h3 : #{s : Fin l | (s : ℕ) < t ∧ (σ s : ℕ) ≤ j} ≤ j + 1 := by
        rw [← card_range (j + 1)]
        refine card_le_card_of_injOn (fun s => (σ s : ℕ)) (fun s hs => ?_) fun s _ s' _ h => hσ (Fin.ext h)
        have h4 := (mem_filter.1 (mem_coe.1 hs)).2.2
        exact mem_coe.2 (mem_range.2 (Nat.lt_succ_of_le h4))
      refine h3.trans ?_
      conv_lhs => rw [← card_range (j + 1)]
      refine card_le_card_of_injOn (fun m => if h : m < l then (⟨m, h⟩ : Fin l) else ⟨0, by omega⟩) (fun m hm => ?_) ?_
      · have := mem_range.1 (mem_coe.1 hm)
        have h4 : m < l := by omega
        refine mem_coe.2 (mem_filter.2 ⟨mem_univ _, ?_⟩)
        simp only [h4, dite_true]; omega
      · intro a ha b hb hab
        have h5 := mem_range.1 (mem_coe.1 ha)
        have h6 := mem_range.1 (mem_coe.1 hb)
        simp only [show a < l by omega, show b < l by omega, dite_true] at hab
        exact congrArg Fin.val hab

theorem hd_apply {m : ℕ} : ∀ (k : ℕ) (c : W n (m + k)) (s : Fin k), hd k c s = c ⟨s, by omega⟩
  | k + 1, c, s => by
    refine Fin.cases ?_ (fun s => ?_) s
    · rfl
    · exact hd_apply k (Fin.tail c) s

theorem tl_apply {m : ℕ} : ∀ (k : ℕ) (c : W n (m + k)) (s : Fin m), tl k c s = c ⟨s + k, by omega⟩
  | 0, _, _ => rfl
  | k + 1, c, s => tl_apply k (Fin.tail c) s

/-- A word made of runs `0, 1, 2, …`. -/
def IsRuns (c : W n M) : Prop := ∀ (m : ℕ) (h : m < M), (c ⟨m, h⟩ : ℕ) = 0 ∨ ∃ (m' : ℕ) (h' : m = m' + 1), (c ⟨m', by omega⟩ : ℕ) + 1 = c ⟨m, h⟩

/-- Rings of operators that contain, besides the hooks, the antisymmetrisers on at most `n` strands up to a unit, and are closed
under the addition of strands on either side. -/
structure StrandRings (q : Rˣ) (S : ∀ M, Subring (Op R n M)) : Prop extends HookRings q S where
  asym_mem : ∀ {l : ℕ}, l ≤ n → ∃ u : Rˣ, (u : R) • asym q n l ∈ S l
  emb_mem : ∀ (m : ℕ) {k : ℕ} {X : Op R n k}, X ∈ S k → emb m k X ∈ S (m + k)
  upk_mem : ∀ (k : ℕ) {m : ℕ} {X : Op R n m}, X ∈ S m → upk k X ∈ S (m + k)

/-- The combinations of crossings are such rings. -/
theorem strandRings_BB : StrandRings q fun M => (BB n q M).toSubring where
  hook_mem h := add_mem (g_mem q h) (Subalgebra.smul_mem _ (one_mem _) _)
  tr_mem {M X} h := by
    cases M with
    | zero => trivial
    | succ M => exact transpose_mem_B q h
  asym_mem h := ⟨1, Subalgebra.smul_mem _ ((comm_asym _).mem_BB h) _⟩
  emb_mem m {k X} h := WordTower.emb_mem m h
  upk_mem k {m X} h := WordTower.upk_mem q h k

variable {S : ∀ M, Subring (Op R n M)}

/-- The first run of a word made of runs. -/
theorem IsRuns.exists_head {c : W n M} (hc : IsRuns c) (h0 : 0 < M) :
    ∃ l, 0 < l ∧ l ≤ M ∧ (∀ (s : ℕ) (_ : s < l) (h' : s < M), (c ⟨s, h'⟩ : ℕ) = s) ∧ (l = M ∨ ∃ h : l < M, (c ⟨l, h⟩ : ℕ) = 0) := by
  have hex : ∃ l, 0 < l ∧ (l = M ∨ ∃ h : l < M, (c ⟨l, h⟩ : ℕ) = 0) := ⟨M, h0, Or.inl rfl⟩
  let l := Nat.find hex
  obtain ⟨hl, hl'⟩ : 0 < l ∧ (l = M ∨ ∃ h : l < M, (c ⟨l, h⟩ : ℕ) = 0) := Nat.find_spec hex
  have hmin : ∀ m, m < l → ¬(0 < m ∧ (m = M ∨ ∃ h : m < M, (c ⟨m, h⟩ : ℕ) = 0)) := fun m hm => Nat.find_min hex hm
  clear_value l
  refine ⟨l, hl, by rcases hl' with h | ⟨h, -⟩ <;> omega, fun s => ?_, hl'⟩
  induction s with
  | zero =>
    intro h _
    rcases hc 0 (by omega) with h1 | ⟨m', h1, -⟩
    · exact h1
    · omega
  | succ s ihs =>
    intro h _
    rcases hc (s + 1) (by omega) with h1 | ⟨m', h1, h2⟩
    · exact absurd ⟨by omega, Or.inr ⟨by omega, h1⟩⟩ (hmin (s + 1) h)
    · obtain rfl : m' = s := by omega
      rw [← h2, ihs (by omega)]

theorem IsRuns.tl {m l : ℕ} {c : W n (m + l)} (hc : IsRuns c) (hl' : l = m + l ∨ ∃ h : l < m + l, (c ⟨l, h⟩ : ℕ) = 0) :
    IsRuns (tl l c) := by
  intro s hs
  rw [tl_apply]
  cases s with
  | zero =>
    left
    rcases hl' with h | ⟨h, h3⟩
    · omega
    · simpa using h3
  | succ s =>
    rcases hc (s + 1 + l) (by omega) with h3 | ⟨m', h3, h4⟩
    · exact Or.inl h3
    · refine Or.inr ⟨s, rfl, ?_⟩
      rw [tl_apply]
      obtain rfl : m' = s + l := by omega
      exact h4

/-- If the last letters lead, and the first ones are a run, the whole word leads. -/
theorem lead_head {m l : ℕ} {c : W n (m + l)} (h1 : ∀ s, (hd l c s : ℕ) = s) (u : Rˣ) {X : Op R n m} (h3 : LeadAt X (tl l c) (tl l c)) :
    LeadAt (emb m l ((u : R) • asym q n l) * upk l X) c c := by
  obtain ⟨h3, h4⟩ := h3
  have hinj : Injective (hd l c) := fun s s' h => Fin.ext (by rw [← h1 s, h, h1])
  rw [← app_hd_tl l c]
  have hker : ∀ (σ τ : W n l) (J K : W n m), ker (emb m l ((u : R) • asym q n l) * upk l X) (app l σ J) (app l τ K) =
      u * ker (asym q n l) σ τ * ker X J K := fun σ τ J K => by
    rw [ker_mul, sum_app]
    simp only [emb_app, upk_app, ite_mul, zero_mul, mul_ite, mul_zero, ker_smul]
    simp
  refine ⟨?_, ?_⟩
  · rw [hker]; exact (u.isUnit.mul (isUnit_asym hinj)).mul h3
  · refine forall_app.2 fun σ J => forall_app.2 fun τ K => fun h5 => ?_
    rw [hker] at h5
    have h6 := asym_ne_zero (right_ne_zero_of_mul (left_ne_zero_of_mul h5))
    have h7 := h4 _ _ (right_ne_zero_of_mul h5)
    constructor
    · intro t j; rw [low_app, low_app]; exact add_le_add (dom_run h1 h6.1 t j) (h7.1 _ j)
    · intro t j; rw [low_app, low_app]; exact add_le_add (dom_run h1 h6.2 t j) (h7.2 _ j)

theorem lead_self (hS : StrandRings q S) : ∀ (N : ℕ) {M : ℕ} (c : W n M), M ≤ N → IsRuns c → ∃ X ∈ S M, LeadAt X c c := by
  intro N
  induction N with
  | zero =>
    intro M c hM hc
    obtain rfl : M = 0 := by omega
    exact ⟨1, one_mem _, by rw [ker_one, ite_eq_left rfl]; exact isUnit_one, fun c' d' _ => by
      rw [Subsingleton.elim c' c, Subsingleton.elim d' c]; exact ⟨.refl _, .refl _⟩⟩
  | succ N ih =>
    intro M c hM hc
    by_cases h0 : M = 0
    · exact ih c (by omega) hc
    obtain ⟨l, hl, hlM, hrun, hl'⟩ := hc.exists_head (by omega)
    obtain ⟨m, rfl⟩ : ∃ m, M = m + l := ⟨M - l, by omega⟩
    have h1 : ∀ s, (hd l c s : ℕ) = s := fun s => by rw [hd_apply]; exact hrun s s.2 _
    have hinj : Injective (hd l c) := fun s s' h => Fin.ext (by rw [← h1 s, h, h1])
    obtain ⟨X, hX, h3⟩ := ih (tl l c) (by omega) (hc.tl hl')
    obtain ⟨u, hu⟩ := hS.asym_mem (show l ≤ n by simpa using Fintype.card_le_of_injective _ hinj)
    exact ⟨_, mul_mem (hS.emb_mem m hu) (hS.upk_mem l hX), lead_head h1 u h3⟩

/-- Tight lattice words are made of runs. -/
theorem Tight.isRuns {c : W n (M + 1)} (hc : Lat c) (ht : Tight c) : IsRuns c := fun m hm => by
  cases m with
  | zero => exact Or.inl hc.first
  | succ m => exact (Tight.next hc ht ⟨m, by omega⟩).imp id fun h => ⟨m, rfl, h⟩

/-- **Every pair of lattice words of the same content leads in some element of the rings**, for example in a combination of
crossings. -/
theorem lead_of_lat (hS : StrandRings q S) {c d : W n (M + 1)} (hc : Lat c) (hd : Lat d) (h : ∀ x, cnt c (M + 1) x = cnt d (M + 1) x) : ∃ X ∈ S (M + 1), LeadAt X c d :=
  lead_of_tight (P := (· ∈ S (M + 1))) (fun _ hp _ hX => mul_mem (hS.hook_mem hp) hX) (fun _ hX => hS.tr_mem hX)
    (fun c hc ht _ => lead_self hS _ c le_rfl (ht.isRuns hc)) _ c d le_rfl hc hd h fun _ => rfl

/-! ### Bases made of leading pairs -/

theorem cnt_self (c : W n M) (x : Fin n) : cnt c M x = #{k | c k = x} := by
  rw [cnt]; congr 1; ext s; simp

variable (n M) in
/-- The pairs of lattice words of the same content, of length `M` in `n` letters. -/
def LatPair : Type := {p : W n M × W n M // Lat p.1 ∧ Lat p.2 ∧ ∀ x, cnt p.1 M x = cnt p.2 M x}

noncomputable instance : Fintype (LatPair n M) :=
  haveI : Finite (LatPair n M) := Subtype.finite
  Fintype.ofFinite _

/-- The sum of the heights of the two words. -/
def LatPair.size (p : LatPair n M) : ℕ := height p.1.1 + height p.1.2

/-- The entry of an operator at a pair of lattice words. -/
def entry (X : Op R n M) (p : LatPair n M) : R := ker X p.1.1 p.1.2

/-- A family of operators in which every pair of lattice words of the same content leads once. -/
def Leading (b : LatPair n M → Op R n M) : Prop := ∀ p, LeadAt (b p) p.1.1 p.1.2

theorem Leading.eq_of_entry {b : LatPair n M → Op R n M} (hb : Leading b) {p r : LatPair n M} (h : entry (b p) r ≠ 0)
    (hs : p.size ≤ r.size) : r = p := by
  have h1 := (hb p).2 _ _ h
  have h2 := h1.1.height_le
  have h3 := h1.2.height_le
  simp only [LatPair.size] at hs
  exact Subtype.ext (Prod.ext (h1.1.eq_of_height (by omega)) (h1.2.eq_of_height (by omega)))

theorem entry_sum {ι : Type*} (s : Finset ι) (a : ι → R) (b : ι → Op R n M) (r : LatPair n M) :
    entry (∑ p ∈ s, a p • b p) r = ∑ p ∈ s, a p * entry (b p) r := by
  simp only [entry, ker, LinearMap.sum_apply, Finset.sum_apply]; rfl

theorem exists_leading {S : ∀ M, Subring (Op R n M)} (hS : StrandRings q S) :
    ∃ b : LatPair n M → Op R n M, (∀ p, b p ∈ S M) ∧ Leading b := by
  have h : ∀ p : LatPair n M, ∃ X ∈ S M, LeadAt X p.1.1 p.1.2 := by
    rintro ⟨⟨c, d⟩, hc, hd, h⟩
    cases M with
    | zero =>
      refine ⟨1, one_mem _, ?_, fun c' d' _ => ?_⟩
      · rw [Subsingleton.elim c d, ker_one, ite_eq_left rfl]; exact isUnit_one
      · rw [Subsingleton.elim c' c, Subsingleton.elim d' d]; exact ⟨.refl _, .refl _⟩
    | succ M => exact lead_of_lat hS hc hd h
  choose b h1 h2 using h
  exact ⟨b, h1, h2⟩

/-- **Operators with different leading pairs are linearly independent**, over every commutative ring. -/
theorem Leading.linearIndependent {b : LatPair n M → Op R n M} (hb : Leading b) : LinearIndependent R b := by
  refine Fintype.linearIndependent_iff.2 fun a ha => ?_
  by_contra hc
  push Not at hc
  obtain ⟨p₀, hp₀⟩ := hc
  obtain ⟨r, hr', hmax⟩ := Set.exists_max_image {p : LatPair n M | a p ≠ 0} LatPair.size (Set.toFinite _) ⟨p₀, hp₀⟩
  have h1 : entry (∑ p, a p • b p) r = 0 := by rw [ha]; rfl
  rw [entry_sum, sum_eq_single r] at h1
  · exact hr' ((hb r).1.mul_left_eq_zero.1 h1)
  · intro p _ hp
    by_contra h2
    exact hp (hb.eq_of_entry (right_ne_zero_of_mul h2) (hmax p (left_ne_zero_of_mul h2))).symm
  · exact fun h => absurd (mem_univ _) h

/-- **Elimination.** An operator that commutes with the coaction is a combination of any family of combinations of crossings in
which every pair of lattice words leads. -/
theorem Leading.mem_span {b : LatPair n M → Op R n M} (hb : Leading b) (hB : ∀ p, b p ∈ BB n q M) {X : Op R n M} (hX : Comm q X) :
    X ∈ Submodule.span R (Set.range b) := by
  have key : ∀ (D : ℕ) (X : Op R n M), Comm q X → (∀ p : LatPair n M, D ≤ p.size → entry X p = 0) →
      X ∈ Submodule.span R (Set.range b) := by
    intro D
    induction D with
    | zero =>
      intro X hX h
      rw [hX.eq_zero fun c d hc hd => ?_]
      · exact zero_mem _
      · by_contra h1
        exact h1 (h ⟨(c, d), hc, hd, fun x => by rw [cnt_self, cnt_self, hX.card_eq h1]⟩ (Nat.zero_le _))
    | succ D ih =>
      intro X hX h
      choose u hu using fun p => (hb p).1
      let T : Finset (LatPair n M) := {p | p.size = D}
      let Y : Op R n M := ∑ p ∈ T, (entry X p * (((u p)⁻¹ : Rˣ) : R)) • b p
      have hY : Y ∈ Submodule.span R (Set.range b) := sum_mem fun p _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, rfl⟩)
      have hY' : Y ∈ BB n q M := sum_mem fun p _ => Subalgebra.smul_mem _ (hB p) _
      have h1 := ih (X - Y) (hX.sub (comm_of_mem_BB hY')) fun r hr => by
        change entry X r - entry Y r = 0
        have h2 : ∀ p ∈ T, p ≠ r → entry X p * (((u p)⁻¹ : Rˣ) : R) * entry (b p) r = 0 := fun p hp hne => by
          by_contra h3
          have h4 : p.size = D := (mem_filter.1 hp).2
          exact hne (hb.eq_of_entry (right_ne_zero_of_mul h3) (by omega)).symm
        rw [entry_sum]
        by_cases h3 : r.size = D
        · rw [sum_eq_single r h2 fun h => absurd (show r ∈ T from mem_filter.2 ⟨mem_univ _, h3⟩) h]
          rw [show entry (b r) r = u r from (hu r).symm, mul_assoc, (u r).inv_mul, mul_one, sub_self]
        · rw [sum_eq_zero fun p hp => h2 p hp fun e => h3 (e ▸ (mem_filter.1 hp).2), h r (by omega), sub_zero]
      have h2 := add_mem h1 hY
      rwa [sub_add_cancel] at h2
  refine key (univ.sup (fun p : LatPair n M => p.size) + 1) X hX fun p h => ?_
  have h1 := le_sup (f := fun p : LatPair n M => p.size) (mem_univ p)
  omega

/-! ### The theorem -/

/-- **Over every commutative ring and for every unit `q`, the endomorphisms of `V^{⊗M}` are the combinations of crossings**, for
any number `M` of strands. -/
theorem Comm.mem {X : Op R n M} (hX : Comm q X) : X ∈ BB n q M := by
  obtain ⟨b, hB, hb⟩ := exists_leading (M := M) (strandRings_BB (n := n) (q := q))
  exact Submodule.span_le.2 (by rintro _ ⟨p, rfl⟩; exact hB p : Set.range b ⊆ (BB n q M).toSubmodule) (hb.mem_span hB hX)

end WordTower

open WordTower

/-- **Schur-Weyl over every commutative ring.** For every unit `q` the comodule endomorphisms of a tensor power of the strand of
`O_q(SL_n)` are the combinations of crossings. No `q`-integer has to be invertible. -/
theorem isHom_iff_mem_crossings {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ} {X : Op R n M} :
    MathlibExt.HopfIntegral.IsHom (strandPow q n M).coaction (strandPow q n M).coaction X ↔ X ∈ BB n q M :=
  ⟨fun hX => Comm.mem ((MathlibExt.HopfIntegral.Corep.isHom_iff _ _ _).1 hX), isHom_of_mem_BB⟩

end QOU.AlgebraicSubstrate.OqMat
