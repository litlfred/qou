import HeckeTemperleyLieb.TLWeightedPath
import HeckeTemperleyLieb.KaroubiTLJW
import HeckeTemperleyLieb.TLCupCapCorner
import MathlibExt.IdempotentRankAtStalk

/-!
# The rank of the Jones–Wenzl projectors on the paths of a graph

Let `A` be a finite graph with edge weights `w` as in `TLWeightedPath`, over any commutative ring
`K`, and let `[1], …, [k+1]` be units. For a set `s` of starting vertices and a vertex `c`, the
projector `p_n`, `n ≤ k`, preserves the functions on the paths of length `n + 1` from `s` to `c`.
Its rank there is an integer `t n c`, the same at every prime of `K`, and

`t (n+2) c + t n c = Σ_{b ∼ c} t (n+1) b`,  `t 1 c + [c ∈ s] = Σ_{b ∼ c} t 0 b`,
`t 0 c = #{b ∈ s | b ∼ c}`.

* `rk_jw`: this statement, for any table `t` with these relations;
* `wRepE_jw_eq_zero`: if the table for all starting vertices vanishes at `n = k`, then `p_k` acts
  by zero on all paths of length `k + 1`.

The relation comes from Wenzl's recursion: `ι(p_n)` is the orthogonal sum of `p_{n+1}` and an
idempotent that is equivalent to `p_{n-1}` with a cup and a cap on two more strands. The rank is
used rather than the trace, which would only give the integers modulo the characteristic.

-- Ref: [wenzl1987] On sequences of projections; [jones1983] https://doi.org/10.1007/BF01389127
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebPath

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCupCap IdempotentRankAtStalk

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {n : ℕ} (hA : ∀ a b, A a b → A b a)

/-! ### Cutting down to paths with given ends -/

/-- Restriction of functions to the paths that satisfy `S`. -/
def mask (K : Type*) [CommRing K] (S : Path A n → Prop) [DecidablePred S] :
    Module.End K (Path A n → K) where
  toFun u p := if S p then u p else 0
  map_add' u v := by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c u := by funext p; simp

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem mask_apply (S : Path A n → Prop) [DecidablePred S] (u : Path A n → K) (p : Path A n) :
    mask K S u p = if S p then u p else 0 := rfl

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem mask_idem (S : Path A n → Prop) [DecidablePred S] : mask K S * mask K S = mask K S := by
  apply LinearMap.ext; intro u; funext p
  rw [Module.End.mul_apply, mask_apply, mask_apply]; split_ifs <;> rfl

/-- The path starts in `s` and ends at `c`. -/
def Ends (s : V → Prop) (c : V) (p : Path A n) : Prop := s (p.1 0) ∧ p.1 (Fin.last _) = c

instance (s : V → Prop) [DecidablePred s] (c : V) : DecidablePred (Ends (A := A) (n := n) s c) :=
  fun p => by unfold Ends; infer_instance

variable (s : V → Prop) [DecidablePred s] (c : V)

variable (K A n) in
/-- Restriction to the paths from `s` to `c`. -/
abbrev cut : Module.End K (Path A n → K) := mask K (Ends s c)

omit [Fintype V] [DecidableEq V] [DecidablePred s] in
theorem ends_upd (p : Path A n) (i : Fin n) (x : V) : Ends s c (upd p i x) ↔ Ends s c p := by
  unfold Ends
  rw [upd_apply_ne p i x (last_ne_pb i), upd_apply_ne p i x (t := 0) (by simp [pb, Fin.ext_iff])]

theorem cut_comm_wOp (w : V → V → K) (i : Fin n) :
    cut K A n s c * wOp w i = wOp w i * cut K A n s c := by
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply, mask_apply, wOp_apply, ends_upd]
  split_ifs <;> simp

variable {w : V → V → K} {δ : K} (hw : ∀ a x, A a x → w a x * w x a = 1)
  (hδ : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ)

/-- The Temperley–Lieb algebra preserves the ends of the paths. -/
theorem cut_comm (x : TLFin K δ n) : Commute (cut K A n s c) (wRepE hA hw hδ n x) := by
  have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
  have h : (Algebra.adjoin K (Set.range (e K δ adjFin))).map (wRepE hA hw hδ n) ≤
      Subalgebra.centralizer K {cut K A n s c} := by
    rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
    rintro w hw
    rw [Set.mem_singleton_iff] at hw
    subst hw
    rw [wRepE_e]
    exact cut_comm_wOp s c _ i
  exact Subalgebra.mem_centralizer_iff K |>.1 (h ⟨x, hx, rfl⟩) _ (Set.mem_singleton _)

/-- The operator of `x` on the paths from `s` to `c`. -/
noncomputable def cutE (n : ℕ) (x : TLFin K δ n) : Module.End K (Path A n → K) :=
  wRepE hA hw hδ n x * cut K A n s c

theorem cutE_mul (x y : TLFin K δ n) :
    cutE hA s c hw hδ n (x * y) = cutE hA s c hw hδ n x * cutE hA s c hw hδ n y := by
  unfold cutE
  have h := (cut_comm hA s c hw hδ y).eq
  rw [map_mul]
  generalize wRepE hA hw hδ n x = X, wRepE hA hw hδ n y = Y at *
  generalize hC : cut K A n s c = C at *
  have hi : C * C = C := by rw [← hC]; exact mask_idem _
  rw [mul_assoc X C, ← mul_assoc C Y, h, mul_assoc Y, hi, mul_assoc]

theorem cutE_add (x y : TLFin K δ n) :
    cutE hA s c hw hδ n (x + y) = cutE hA s c hw hδ n x + cutE hA s c hw hδ n y := by
  unfold cutE; rw [map_add, add_mul]

theorem cutE_zero : cutE hA s c hw hδ n 0 = 0 := by unfold cutE; rw [map_zero, zero_mul]

theorem cutE_smul (a : K) (x : TLFin K δ n) :
    cutE hA s c hw hδ n (a • x) = a • cutE hA s c hw hδ n x := by
  unfold cutE; rw [map_smul, smul_mul_assoc]

theorem cut_cutE (x : TLFin K δ n) :
    cut K A n s c * cutE hA s c hw hδ n x = cutE hA s c hw hδ n x := by
  unfold cutE
  rw [← mul_assoc, (cut_comm hA s c hw hδ x).eq, mul_assoc, mask_idem]

/-- The operators with one start set and all ends add up to the operator itself. -/
theorem sum_cutE (x : TLFin K δ n) :
    ∑ c, cutE hA (fun _ => True) c hw hδ n x = wRepE hA hw hδ n x := by
  unfold cutE
  rw [← mul_sum]
  convert mul_one _
  apply LinearMap.ext; intro u; funext p
  simp only [LinearMap.sum_apply, Finset.sum_apply, mask_apply, Ends, true_and]
  simp

/-! ### One more step -/

/-- Add the step from `b` to `c`. -/
def stepIn (K : Type*) [CommRing K] (b c : V) : (Path A n → K) →ₗ[K] (Path A (n + 1) → K) where
  toFun u p := if (initP p).1 (Fin.last _) = b ∧ p.1 (Fin.last _) = c then u (initP p) else 0
  map_add' u v := by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c u := by funext p; simp

/-- Remove the step from `b` to `c`. -/
def stepOut (K : Type*) [CommRing K] (b c : V) : (Path A (n + 1) → K) →ₗ[K] (Path A n → K) where
  toFun u h := if h' : A (h.1 (Fin.last _)) c then
    (if h.1 (Fin.last _) = b then u (snocP h c h') else 0) else 0
  map_add' u v := by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c u := by funext p; simp

omit [Fintype V] [DecidableRel A] in
theorem stepIn_apply (b c : V) (u : Path A n → K) (p : Path A (n + 1)) :
    stepIn K b c u p =
      if (initP p).1 (Fin.last _) = b ∧ p.1 (Fin.last _) = c then u (initP p) else 0 := rfl

omit [Fintype V] in
theorem stepOut_apply (b c : V) (u : Path A (n + 1) → K) (h : Path A n) :
    stepOut K b c u h = if h' : A (h.1 (Fin.last _)) c then
      (if h.1 (Fin.last _) = b then u (snocP h c h') else 0) else 0 := rfl

omit [Fintype V] in
theorem stepOut_stepIn (b b' c : V) (u : Path A n → K) (h : Path A n) :
    stepOut K b c (stepIn K b' c u) h =
      if A b c ∧ b = b' ∧ h.1 (Fin.last _) = b then u h else 0 := by
  rw [stepOut_apply]
  split_ifs with h1 h2 h3 h3 h3
  · rw [stepIn_apply, initP_snocP, snocP_last, if_pos ⟨h2.trans h3.2.1, rfl⟩]
  · rw [stepIn_apply, initP_snocP, snocP_last, if_neg]
    rintro ⟨h4, -⟩
    exact h3 ⟨h2 ▸ h1, h2.symm.trans h4, h2⟩
  · exact absurd h3.2.2 h2
  · rfl
  · exact absurd (h3.2.2 ▸ h3.1) h1
  · rfl

theorem cutE_incl (x : TLFin K δ n) : cutE hA s c hw hδ (n + 1) (incl δ n x) =
    ∑ b, stepIn K b c ∘ₗ cutE hA s b hw hδ n x ∘ₗ stepOut K b c := by
  apply LinearMap.ext; intro u; funext p
  simp only [cutE, LinearMap.sum_apply, Finset.sum_apply, LinearMap.comp_apply, stepIn_apply,
    Module.End.mul_apply, wRepE_incl]
  rw [extE_apply]
  by_cases hc : p.1 (Fin.last _) = c
  · rw [Finset.sum_eq_single_of_mem ((initP p).1 (Fin.last _)) (mem_univ _)
      fun b _ hb => if_neg fun h => hb h.1.symm, if_pos ⟨rfl, hc⟩]
    refine wRepE_loc hA hw hδ x _ _ _ fun σ hσ => ?_
    subst hc
    rw [mask_apply]
    have hσ' : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) := by rw [hσ]; exact valid_last p
    have h0 : (snocP σ (p.1 (Fin.last _)) hσ').1 0 = σ.1 0 :=
      snoc_lt σ.1 (p.1 (Fin.last _)) 0 (by simp)
    rw [dif_pos hσ', mask_apply, stepOut_apply, dif_pos hσ', if_pos hσ]
    simp only [Ends, h0, snocP_last, hσ]
  · rw [Finset.sum_eq_zero fun b _ => if_neg fun h => hc h.2]
    have : (fun σ : Path A n => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
        cut K A (n + 1) s c u (snocP σ _ h) else 0) = 0 := by
      funext σ
      split_ifs with h
      · rw [mask_apply, if_neg]; · rfl
        rintro ⟨-, h2⟩; rw [snocP_last] at h2; exact hc h2
      · rfl
    rw [this, map_zero]; rfl

/-- The rank of `ι(x)` at `c` is the sum of the ranks of `x` at the neighbours of `c`. -/
theorem rk_cutE_incl {x : TLFin K δ n} (hx : x * x = x) :
    rk (cutE hA s c hw hδ (n + 1) (incl δ n x)) =
      ∑ b ∈ univ.filter (A · c), rk (cutE hA s b hw hδ n x) := by
  have hi (b : V) : cutE hA s b hw hδ n x * cutE hA s b hw hδ n x = cutE hA s b hw hδ n x := by
    rw [← cutE_mul, hx]
  have hc (b : V) (u : Path A n → K) (h : Path A n) (hh : h.1 (Fin.last _) ≠ b) :
      cutE hA s b hw hδ n x u h = 0 := by
    rw [← cut_cutE, Module.End.mul_apply, mask_apply, if_neg fun h2 => hh h2.2]
  have k1 (b : V) (hb : A b c) (u : Path A n → K) :
      stepOut K b c (stepIn K b c (cutE hA s b hw hδ n x u)) = cutE hA s b hw hδ n x u := by
    funext h
    rw [stepOut_stepIn]
    split_ifs with h1
    · rfl
    · exact (hc b u h fun h2 => h1 ⟨hb, rfl, h2⟩).symm
  have k2 (b b' : V) (hb : ¬ (A b c ∧ b = b')) (u : Path A n → K) :
      stepOut K b c (stepIn K b' c u) = 0 := by
    funext h
    rw [stepOut_stepIn, if_neg fun h1 => hb ⟨h1.1, h1.2.1⟩]; rfl
  have k3 (b : V) (hb : ¬ A b c) (u : Path A (n + 1) → K) : stepOut K b c u = 0 := by
    funext h
    rw [stepOut_apply]
    split_ifs with h1 h2
    · exact absurd (h2 ▸ h1) hb
    · rfl
    · rfl
  have k4 (b : V) (hb : A b c) (u : Path A n → K) : cutE hA s b hw hδ n x
      (stepOut K b c (stepIn K b c (cutE hA s b hw hδ n x u))) = cutE hA s b hw hδ n x u := by
    rw [k1 b hb]; exact LinearMap.congr_fun (hi b) u
  rw [cutE_incl, rk_sum, sum_filter]
  · refine sum_congr rfl fun b _ => ?_
    split_ifs with hb
    · exact rk_conj _ _ _ (hi b) (k4 b hb)
    · convert rk_zero
      apply LinearMap.ext; intro u
      rw [LinearMap.comp_apply, LinearMap.comp_apply, k3 b hb, map_zero, map_zero]; rfl
  · intro b
    by_cases hb : A b c
    · exact conj_idem _ _ _ (k4 b hb)
    · apply LinearMap.ext; intro u
      simp only [Module.End.mul_apply, LinearMap.comp_apply, k3 b hb, map_zero]
  · intro b b' hb
    apply LinearMap.ext; intro u
    simp only [Module.End.mul_apply, LinearMap.comp_apply, k2 b b' fun h => hb h.2, map_zero]
    rfl

/-! ### A cup and a cap on two more strands -/

/-- The cup: two more steps that go out and back. -/
def cupE (K : Type*) [CommRing K] : (Path A n → K) →ₗ[K] (Path A (n + 1 + 1) → K) where
  toFun v p := if (initP (initP p)).1 (Fin.last _) = p.1 (Fin.last _) then
    v (initP (initP p)) else 0
  map_add' u v := by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c u := by funext p; simp

/-- Two more steps from the end of `h` to `x` and back. -/
def bump (h : Path A n) (x : V) (hx : A (h.1 (Fin.last _)) x) : Path A (n + 1 + 1) :=
  snocP (snocP h x hx) (h.1 (Fin.last _)) (by rw [snocP_last]; exact hA _ _ hx)

/-- The cap: the weighted sum over the two more steps that go out and back. -/
def capE (w : V → V → K) : (Path A (n + 1 + 1) → K) →ₗ[K] (Path A n → K) where
  toFun u h := ∑ x, if hx : A (h.1 (Fin.last _)) x then
    w (h.1 (Fin.last _)) x * u (bump hA h x hx) else 0
  map_add' u v := by
    funext p; simp only [Pi.add_apply]; rw [← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring
  map_smul' c u := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; rw [mul_sum]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring

omit [Fintype V] [DecidableRel A] in
theorem cupE_apply (v : Path A n → K) (p : Path A (n + 1 + 1)) :
    cupE K v p = if (initP (initP p)).1 (Fin.last _) = p.1 (Fin.last _) then
      v (initP (initP p)) else 0 := rfl

omit [DecidableEq V] in
theorem capE_apply (u : Path A (n + 1 + 1) → K) (h : Path A n) :
    capE hA w u h = ∑ x, if hx : A (h.1 (Fin.last _)) x then
      w (h.1 (Fin.last _)) x * u (bump hA h x hx) else 0 := rfl

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem initP_bump (h : Path A n) (x : V) (hx : A (h.1 (Fin.last _)) x) :
    initP (initP (bump hA h x hx)) = h := by
  unfold bump; rw [initP_snocP, initP_snocP]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem bump_last (h : Path A n) (x : V) (hx : A (h.1 (Fin.last _)) x) :
    (bump hA h x hx).1 (Fin.last _) = h.1 (Fin.last _) := snocP_last _ _ _

include hδ in
theorem capE_cupE (v : Path A n → K) : capE hA w (cupE K v) = δ • v := by
  funext h
  rw [capE_apply]
  simp only [cupE_apply, initP_bump, bump_last, if_true]
  rw [Pi.smul_apply, smul_eq_mul, ← hδ (h.1 (Fin.last _)), sum_mul, sum_filter]
  exact sum_congr rfl fun x _ => by split_ifs <;> rfl

omit [Fintype V] [DecidableEq V] in
theorem bump_eq_upd (p : Path A (n + 1 + 1))
    (h : p.1 (pa (Fin.last (n + 1))) = p.1 (pc (Fin.last (n + 1)))) {x : V}
    (hx : A ((initP (initP p)).1 (Fin.last _)) x) :
    bump hA (initP (initP p)) x hx = upd p (Fin.last (n + 1)) x := by
  apply Subtype.ext
  rw [upd_val p _ (cnd_of hA p _ h hx)]
  funext t
  have ht := t.isLt
  by_cases h1 : t.val = n + 3
  · have h2 : t = pc (Fin.last (n + 1)) := Fin.ext (by simp [pc, h1])
    rw [h2, Function.update_of_ne (pc_ne_pb _), ← h]
    exact snoc_last' _ _ _ (by simp [pc])
  · refine (snoc_lt _ _ t (by omega)).trans ?_
    by_cases h3 : t.val = n + 2
    · have h2 : t = pb (Fin.last (n + 1)) := Fin.ext (by simp [pb, h3])
      subst h2
      rw [Function.update_self]
      exact snoc_last' _ _ _ (by simp [pb])
    · rw [Function.update_of_ne fun h2 => h3 (by rw [h2]; simp [pb])]
      exact snoc_lt _ _ ⟨t.val, _⟩ (show t.val < n + 2 by omega)

theorem cupE_capE (u : Path A (n + 1 + 1) → K) :
    cupE K (capE hA w u) = wOp w (Fin.last (n + 1)) u := by
  funext p
  have ha : (initP (initP p)).1 (Fin.last _) = p.1 (pa (Fin.last (n + 1))) := rfl
  have hc : p.1 (Fin.last _) = p.1 (pc (Fin.last (n + 1))) := rfl
  rw [cupE_apply, wOp_apply, ha, hc]
  split_ifs with h
  · rw [capE_apply, sum_filter]
    refine sum_congr rfl fun x _ => ?_
    by_cases hx : A (p.1 (pa (Fin.last (n + 1)))) x
    · rw [dif_pos (show A ((initP (initP p)).1 (Fin.last _)) x from hx), if_pos hx,
        bump_eq_upd hA p h hx]; rfl
    · rw [dif_neg (show ¬ A ((initP (initP p)).1 (Fin.last _)) x from hx), if_neg hx]
  · rfl

theorem capE_cut (u : Path A (n + 1 + 1) → K) :
    capE hA w (cut K A _ s c u) = cut K A _ s c (capE hA w u) := by
  funext h
  have h0 (x : V) (hx : A (h.1 (Fin.last _)) x) : (bump hA h x hx).1 0 = h.1 0 := by
    conv_rhs => rw [← initP_bump hA h x hx]
    rfl
  simp only [mask_apply, capE_apply, Ends, bump_last, h0]
  split_ifs with h1
  · rfl
  · simp

omit [Fintype V] in
theorem extE_cupE {X : Module.End K (Path A n → K)} (hX : IsLoc A X) (v : Path A n → K) :
    extE (extE X) (cupE K v) = cupE K (X v) := by
  funext p
  rw [extE_apply, extE_apply, cupE_apply]
  have key (σ : Path A n) (hσ : σ.1 (Fin.last _) = (initP (initP p)).1 (Fin.last _)) :
      (if h : A (σ.1 (Fin.last _)) ((initP p).1 (Fin.last _)) then
        (if h' : A ((snocP σ _ h).1 (Fin.last _)) (p.1 (Fin.last _)) then
          cupE K v (snocP (snocP σ _ h) _ h') else 0) else 0) =
      if (initP (initP p)).1 (Fin.last _) = p.1 (Fin.last _) then v σ else 0 := by
    have h1 : A (σ.1 (Fin.last _)) ((initP p).1 (Fin.last _)) := hσ ▸ valid_last (initP p)
    have h2 : A ((snocP σ _ h1).1 (Fin.last _)) (p.1 (Fin.last _)) := by
      rw [snocP_last]; exact valid_last p
    rw [dif_pos h1, dif_pos h2, cupE_apply, initP_snocP, initP_snocP, snocP_last, hσ]
  split_ifs with h
  · refine hX _ _ _ fun σ hσ => ?_
    rw [key σ hσ, if_pos h]
  · rw [hX _ 0 _ fun σ hσ => by rw [key σ hσ, if_neg h]; rfl, map_zero]; rfl

/-- The rank of `x` with a normalised cup and cap on two more strands is the rank of `x`. -/
theorem rk_cutE_capEmb {ε : K} (hε : δ * ε = 1) {x : TLFin K δ n} (hx : x * x = x) :
    rk (cutE hA s c hw hδ (n + 1 + 1) (capEmb δ n x)) = rk (cutE hA s c hw hδ n x) := by
  have hi : cutE hA s c hw hδ n x * cutE hA s c hw hδ n x = cutE hA s c hw hδ n x := by
    rw [← cutE_mul, hx]
  have e : cutE hA s c hw hδ (n + 1 + 1) (capEmb δ n x) =
      cupE K ∘ₗ cutE hA s c hw hδ n x ∘ₗ (Ring.inverse δ • capE hA w) := by
    apply LinearMap.ext; intro u
    rw [capEmb, cutE_smul]
    simp only [cutE, map_mul, wRepE_incl, wRepE_e, LinearMap.smul_apply, Module.End.mul_apply,
      LinearMap.comp_apply, map_smul]
    rw [← cupE_capE hA, extE_cupE (wRepE_loc hA hw hδ x), capE_cut]
  rw [e]
  refine rk_conj _ _ _ hi fun v => ?_
  rw [LinearMap.smul_apply, capE_cupE hA hδ, smul_smul,
    Ring.inverse_mul_cancel _ (IsUnit.of_mul_eq_one (a := δ) ε hε), one_smul]
  exact LinearMap.congr_fun hi v

/-! ### The first two steps -/

/-- On one strand the rank is the number of allowed neighbours. -/
theorem rk_cutE_one :
    rk (cutE hA s c hw hδ 0 1) = fun _ => (univ.filter fun b => s b ∧ A b c).card := by
  let a : ({b // s b ∧ A b c} → K) →ₗ[K] (Path A 0 → K) :=
    { toFun := fun u p => if h : Ends s c p then u ⟨p.1 0, h.1, h.2 ▸ p.2 0 (Fin.last _) rfl⟩ else 0
      map_add' := fun u v => by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
      map_smul' := fun r u => by funext p; simp }
  let q (b : {b // s b ∧ A b c}) : Path A 0 := ⟨![b.1, c], fun i j h => by
    obtain rfl : i = 0 := Fin.ext (by have := j.isLt; simp; omega)
    obtain rfl : j = 1 := Fin.ext (by simpa using h.symm)
    exact b.2.2⟩
  have hq (b) : Ends s c (q b) := ⟨b.2.1, rfl⟩
  rw [rk_of_retract (N := {b // s b ∧ A b c} → K) a (LinearMap.funLeft K K q)]
  · funext p; rw [rankAtStalk_fun, Fintype.card_subtype]
  · apply LinearMap.ext; intro u; funext p
    rw [cutE, map_one, one_mul, mask_apply]
    show (if h : Ends s c p then u (q ⟨p.1 0, _⟩) else 0) = _
    split_ifs with h
    · congr 1
      apply Subtype.ext; funext i
      fin_cases i
      · rfl
      · exact h.2.symm
    · rfl
  · apply LinearMap.ext; intro u; funext b
    show (if h : Ends s c (q b) then u ⟨(q b).1 0, _⟩ else 0) = u b
    rw [dif_pos (hq b)]; rfl

/-- The path that goes from `c` to `x` and back. -/
def back (c x : V) (hx : A c x) : Path A 1 := ⟨![c, x, c], fun i j h => by
  fin_cases i <;> fin_cases j <;> simp at h
  · exact hx
  · exact hA _ _ hx⟩

omit [Fintype V] [DecidableEq V] in
theorem back_eq_upd (p : Path A 1) (h : p.1 0 = p.1 2) {x : V} (hx : A (p.1 0) x) :
    back hA (p.1 0) x hx = upd p 0 x := by
  apply Subtype.ext
  rw [upd_val p 0 (cnd_of hA p 0 h hx)]
  funext i
  fin_cases i
  · rfl
  · rfl
  · exact h

/-- On two strands the normalised cup and cap have rank `1` at `c ∈ s` and `0` elsewhere. -/
theorem rk_cutE_e_zero {ε : K} (hε : δ * ε = 1) :
    rk (cutE hA s c hw hδ 1 (Ring.inverse δ • e K δ adjFin 0)) =
      fun _ => if s c then 1 else 0 := by
  have hv (u : Path A 1 → K) (p : Path A 1) :
      cutE hA s c hw hδ 1 (Ring.inverse δ • e K δ adjFin 0) u p = Ring.inverse δ *
        if p.1 0 = p.1 2 then ∑ x ∈ univ.filter (A (p.1 0)), w (p.1 0) x *
          (if s (p.1 0) ∧ p.1 2 = c then u (upd p 0 x) else 0) else 0 := by
    rw [cutE_smul, cutE, wRepE_e, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
      Module.End.mul_apply, wOp_apply]
    simp only [mask_apply, ends_upd]
    rfl
  by_cases hs : s c
  · let a : K →ₗ[K] (Path A 1 → K) :=
      { toFun := fun t p => if p.1 0 = c ∧ p.1 2 = c then t else 0
        map_add' := fun u v => by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
        map_smul' := fun r u => by funext p; simp }
    let b : (Path A 1 → K) →ₗ[K] K :=
      { toFun := fun u => Ring.inverse δ *
          ∑ x, if hx : A c x then w c x * u (back hA c x hx) else 0
        map_add' := fun u v => by
          rw [← mul_add, ← sum_add_distrib]
          refine congrArg _ (sum_congr rfl fun x _ => ?_)
          split_ifs <;> simp [mul_add]
        map_smul' := fun r u => by
          rw [RingHom.id_apply, smul_eq_mul, mul_left_comm r, mul_sum _ _ r]
          refine congrArg _ (sum_congr rfl fun x _ => ?_)
          split_ifs
          · rw [Pi.smul_apply, smul_eq_mul]; ring
          · ring }
    rw [rk_of_retract a b]
    · funext p
      haveI : Nontrivial K := p.nontrivial
      simp [hs]
    · apply LinearMap.ext; intro u; funext p
      rw [hv]
      show (if p.1 0 = c ∧ p.1 2 = c then Ring.inverse δ *
        ∑ x, (if hx : A c x then w c x * u (back hA c x hx) else 0) else (0 : K)) = _
      by_cases h : p.1 0 = c ∧ p.1 2 = c
      · obtain ⟨h1, h2⟩ := h
        subst h1
        rw [if_pos ⟨rfl, h2⟩, if_pos h2.symm, sum_filter]
        congr 1
        refine sum_congr rfl fun x _ => ?_
        split_ifs with hx h3
        · rw [back_eq_upd hA p h2.symm hx]
        · exact absurd ⟨hs, h2⟩ h3
        · rfl
      · rw [if_neg h]
        split_ifs with h1 h2
        · exact absurd ⟨h1.trans h2.2, h2.2⟩ h
        · simp
        · simp
    · apply LinearMap.ext; intro t
      show Ring.inverse δ * ∑ x, (if hx : A c x then w c x *
        (if (back hA c x hx).1 0 = c ∧ (back hA c x hx).1 2 = c then t else 0) else 0) = t
      have : ∀ x, (if hx : A c x then w c x *
          (if (back hA c x hx).1 0 = c ∧ (back hA c x hx).1 2 = c then t else 0) else 0) =
          (if A c x then w c x else 0) * t := fun x => by
        split_ifs with h1 h2
        · rfl
        · exact absurd ⟨rfl, rfl⟩ h2
        · ring
      rw [sum_congr rfl fun x _ => this x, ← sum_mul, ← sum_filter, hδ, ← mul_assoc,
        Ring.inverse_mul_cancel _ (IsUnit.of_mul_eq_one (a := δ) ε hε), one_mul]
  · have : cutE hA s c hw hδ 1 (Ring.inverse δ • e K δ adjFin 0) = 0 := by
      apply LinearMap.ext; intro u; funext p
      rw [hv]
      split_ifs with h1 h2
      · exact absurd (h2.2 ▸ h1 ▸ h2.1) hs
      · simp
      · simp
    rw [this, rk_zero]
    funext p; simp [hs]

/-! ### The recursion -/

/-- **The rank of `p_n` on the paths from `s` to `c`** is given by any table with the relations of
the graph. -/
theorem rk_jw {k : ℕ} (hg : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (t : ℕ → V → ℕ)
    (h0 : ∀ c, t 0 c = (univ.filter fun b => s b ∧ A b c).card)
    (h1 : 1 ≤ k → ∀ c, t 1 c + (if s c then 1 else 0) = ∑ b ∈ univ.filter (A · c), t 0 b)
    (h2 : ∀ n, n + 2 ≤ k → ∀ c, t (n + 2) c + t n c = ∑ b ∈ univ.filter (A · c), t (n + 1) b) :
    ∀ n ≤ k, ∀ c, rk (cutE hA s c hw hδ n (jw δ n)) = fun _ => t n c := by
  open QOU.HeckeTemperleyLieb.KaroubiTLJW in
  have hj (n : ℕ) (hn : n ≤ k) : jw δ n * jw δ n = jw δ n := jw_idem n fun j hj => hg j (by omega)
  -- the fusion step
  have step (n : ℕ) (hn : n + 1 ≤ k) (c : V) :
      rk (cutE hA s c hw hδ (n + 1) (jw δ (n + 1))) +
        rk (cutE hA s c hw hδ (n + 1) (QOU.HeckeTemperleyLieb.KaroubiTLJW.capI n)) =
      ∑ b ∈ univ.filter (A · c), rk (cutE hA s b hw hδ n (jw δ n)) := by
    open QOU.HeckeTemperleyLieb.KaroubiTLJW in
    have hg' : ∀ j ≤ n + 1, IsUnit (qint δ (j + 1)) := fun j hj => hg j (by omega)
    have e1 : rk (cutE hA s c hw hδ (n + 1) (rem n)) =
        rk (cutE hA s c hw hδ (n + 1) (capI n)) := by
      rw [← xF_mul_yF n hg', ← yF_mul_xF n hg', cutE_mul, cutE_mul]
      refine rk_comp_comm _ _ ?_ ?_
      · have := congrArg (cutE hA s c hw hδ (n + 1)) (rem_idem n hg')
        rwa [← xF_mul_yF n hg', cutE_mul, cutE_mul] at this
      · have := congrArg (cutE hA s c hw hδ (n + 1)) (capI_idem n hg')
        rwa [← yF_mul_xF n hg', cutE_mul, cutE_mul] at this
    rw [← rk_cutE_incl hA s c hw hδ (hj n (by omega)), ← e1, show incl δ n (jw δ n) =
      jw δ (n + 1) + rem n from fusion_sum n, cutE_add, rk_add]
    · rw [← cutE_mul, hj _ hn]
    · rw [← cutE_mul, rem_idem n hg']
    · rw [← cutE_mul, jw_mul_rem n hg', cutE_zero]
    · rw [← cutE_mul, rem_mul_jw n hg', cutE_zero]
  have hε (hk : 1 ≤ k) : δ * Ring.inverse δ = 1 := by
    have h := hg 1 hk
    rw [show (1 : ℕ) + 1 = 2 from rfl, qint_two] at h
    exact Ring.mul_inverse_cancel _ h
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro hn c
  match n, ih, hn with
  | 0, _, _ => rw [show jw δ 0 = 1 from rfl, rk_cutE_one, h0]
  | 1, ih, hn =>
    have h := step 0 hn c
    have hc : QOU.HeckeTemperleyLieb.KaroubiTLJW.capI (δ := δ) 0 =
        Ring.inverse δ • e K δ adjFin 0 :=
      QOU.HeckeTemperleyLieb.KaroubiTLJW.cap_eq_zero fun j hj => hg j (by omega)
    rw [hc, rk_cutE_e_zero hA s c hw hδ (hε hn), sum_congr rfl fun b _ => ih 0 (by omega)
      (by omega) b] at h
    funext p
    have h3 := congrFun h p
    simp only [Pi.add_apply, Finset.sum_apply] at h3
    exact Nat.add_right_cancel (h3.trans (h1 hn c).symm)
  | n + 2, ih, hn =>
    have h := step (n + 1) hn c
    have hc : QOU.HeckeTemperleyLieb.KaroubiTLJW.capI (δ := δ) (n + 1) =
        capEmb δ n (jw δ n) :=
      QOU.HeckeTemperleyLieb.KaroubiTLJW.cap_eq_succ n fun j hj => hg j (by omega)
    rw [hc, rk_cutE_capEmb hA s c hw hδ (hε (by omega)) (hj n (by omega)),
      ih n (by omega) (by omega) c, sum_congr rfl fun b _ => ih (n + 1) (by omega)
      (by omega) b] at h
    funext p
    have h3 := congrFun h p
    simp only [Pi.add_apply, Finset.sum_apply] at h3
    exact Nat.add_right_cancel (h3.trans (h2 n hn c).symm)

/-- **The top projector acts by zero** on the paths of a graph whose table vanishes at `k`. -/
theorem wRepE_jw_eq_zero {k : ℕ} (hg : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (t : ℕ → V → ℕ)
    (h0 : ∀ c, t 0 c = (univ.filter fun b => A b c).card)
    (h1 : 1 ≤ k → ∀ c, t 1 c + 1 = ∑ b ∈ univ.filter (A · c), t 0 b)
    (h2 : ∀ n, n + 2 ≤ k → ∀ c, t (n + 2) c + t n c = ∑ b ∈ univ.filter (A · c), t (n + 1) b)
    (hk : ∀ c, t k c = 0) : wRepE (A := A) hA hw hδ k (jw δ k) = 0 := by
  rw [← sum_cutE hA hw hδ]
  refine sum_eq_zero fun c _ => eq_zero_of_rk ?_ ?_
  · rw [← cutE_mul, QOU.HeckeTemperleyLieb.KaroubiTLJW.jw_idem k hg]
  · rw [rk_jw hA (fun _ => True) hw hδ hg t (by simpa using h0) (by simpa using h1) h2 k le_rfl c]
    funext p; exact hk c

end QOU.MathlibExt.TemperleyLiebPath
