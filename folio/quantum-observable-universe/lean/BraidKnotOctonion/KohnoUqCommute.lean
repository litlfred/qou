/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLActionEnd

/-!
# Kohno's `T(q)` commutes with the `U_q(sl_d)` action (Kohno 1987, Thm 1.2.8, `U_q` clause)

Ring-first algebra behind `QOU.Mass.KohnoThm128.KohnoUqTypeA`, on `V^{⊗n}` as the free module
on words `Fin n → Fin d`, with no coordinate matrices. Over any commutative ring with
`s · si = 1`, `q = s²`:

* `revE` reverses the order of `Fin d` in every letter of a word; it is an involution.
* `kohnoAtE q qi i j = q · revE · Ř_{ij}(qi) · revE` is Kohno's `T(q)` of (1.2.9) at the sites
  `i, j`: `kohnoAtE_δ` gives its value on a word, `e_x ⊗ e_x ↦ e_x ⊗ e_x` and
  `e_x ⊗ e_y ↦ q e_y ⊗ e_x + [y < x](1 − q²) e_x ⊗ e_y` for `x ≠ y`. So `T(q)` is Jimbo's `Ř` of
  `TensorEmbeddingGLEnd` with the order of `Fin d` reversed.
* `coprodE k ki u v` is Kohno's iterated coproduct
  `Δ⁽ⁿ⁾(X) = Σ_s K^{⊗s} ⊗ X ⊗ (K⁻¹)^{⊗(n−s−1)}` of the letter move `X : e_u ↦ e_v`, with
  `K = diag k`, `K⁻¹ = diag ki`. `coprodE_eq`: it is `ki(v) · K^{⊗n} · siteOpE u v (ki²)`, the
  corpus coproduct of `QuantumGLActionEnd` with tail weight `ki²`, up to the factor `K^{⊗n}`.
* `kohnoAtE_commute_cartanE`, `kohnoAtE_commute_coprodE`: `T(q)` at an adjacent pair commutes
  with `K^{⊗n}` for every product weight, and with `Δ⁽ⁿ⁾(E_{i,i+1})`, `Δ⁽ⁿ⁾(E_{i+1,i})` for
  `K = q^{h_i/2}`. Both are read off, through the reversal, from the corpus facts
  `braidAtE_commute_cartanE`, `braidAtE_commute_raiseE`, `braidAtE_commute_lowerE`: the
  reversal exchanges `E_i` and `F_i` and turns the weight `ki²` into `κ_i` at `(q⁻¹, q)`.
* `cartanE_δ_apply`, `coprodE_δ_apply`: the word-basis entries of `K^{⊗n}` and `Δ⁽ⁿ⁾(X)`, as
  products of letter entries over the sites.
* `kohno_uq_typeA`: the three statements together, at the sites `j, j+1` of `V^{⊗(N+1)}`.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8, eq. (1.2.9).
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.

Generic `[CommRing R]` (§7c). No `sorry`, no axiom, no measured input.
-/

namespace QOU.SchurWeyl.KohnoUq

open QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd

variable {R : Type*} [CommRing R] {d n : ℕ}

theorem δ_eval {ι : Type*} [DecidableEq ι] (v x : ι) :
    (δ v : ι → R) x = if x = v then 1 else 0 := by
  simp [δ, Pi.single_apply]

/-! ## Letter reversal -/

/-- Reversal of the order of `Fin d` in every letter: `δ_a ↦ δ_{rev ∘ a}`. -/
noncomputable def revE : Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun a => δ (Fin.rev ∘ a)

theorem revE_δ (a : Fin n → Fin d) : revE (δ a : (Fin n → Fin d) → R) = δ (Fin.rev ∘ a) := by
  rw [revE, show (δ a : _ → R) = Pi.basisFun R _ a from (Pi.basisFun_apply R _ a).symm,
    Module.Basis.constr_basis]

theorem rev_comp_rev (a : Fin n → Fin d) : Fin.rev ∘ (Fin.rev ∘ a) = a := by
  funext k; simp

theorem revE_mul_revE : (revE * revE : Module.End R ((Fin n → Fin d) → R)) = 1 := by
  apply ext_δ; intro a
  rw [Module.End.mul_apply, revE_δ, revE_δ, rev_comp_rev, Module.End.one_apply]

/-- Conjugation by the involution `revE` preserves commutation. -/
theorem commute_revE_conj {A B : Module.End R ((Fin n → Fin d) → R)} (h : Commute A B) :
    Commute (revE * A * revE) (revE * B * revE) := by
  have e : ∀ X Y : Module.End R ((Fin n → Fin d) → R),
      revE * X * revE * (revE * Y * revE) = revE * (X * Y) * revE := fun X Y => by
    rw [show revE * X * revE * (revE * Y * revE) = revE * X * (revE * revE) * Y * revE by
      simp only [mul_assoc], revE_mul_revE, mul_one]
    simp only [mul_assoc]
  show _ = _
  rw [e, e, h.eq]

theorem revE_conj_cartanE (c : Fin d → R) :
    revE * cartanE (n := n) c * revE = cartanE (c ∘ Fin.rev) := by
  apply ext_δ; intro a
  simp only [Module.End.mul_apply, revE_δ, cartanE_δ, map_smul, rev_comp_rev,
    Function.comp_apply]

theorem rev_comp_update (b : Fin n → Fin d) (s : Fin n) (v : Fin d) :
    Fin.rev ∘ Function.update b s v = Function.update (Fin.rev ∘ b) s (Fin.rev v) := by
  funext k
  by_cases h : k = s
  · subst h; simp
  · simp [Function.update_of_ne h]

theorem revE_conj_siteOpE (u v : Fin d) (w : Fin d → R) :
    revE * siteOpE (n := n) u v w * revE = siteOpE (Fin.rev u) (Fin.rev v) (w ∘ Fin.rev) := by
  apply ext_δ; intro a
  simp only [siteOpE, Module.End.mul_apply, revE_δ, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [siteTermE_δ, siteTermE_δ]
  simp only [Function.comp_apply]
  by_cases h : a s = Fin.rev u
  · have h' : Fin.rev (a s) = u := by rw [h, Fin.rev_rev]
    rw [if_pos h', if_pos h, map_smul, revE_δ, rev_comp_update, rev_comp_rev]
  · have h' : ¬ Fin.rev (a s) = u := fun e => h (by rw [← e, Fin.rev_rev])
    rw [if_neg h', if_neg h, map_zero]

/-! ## Kohno's `T(q)` -/

/-- **Kohno's `T(q)`** (eq. 1.2.9) at the sites `i, j`: `q · revE · Ř_{ij}(qi) · revE`. -/
noncomputable def kohnoAtE (q qi : R) (i j : Fin n) : Module.End R ((Fin n → Fin d) → R) :=
  q • (revE * braidAtE qi q i j * revE)

/-- `T(q)` on a word: it fixes `e_x ⊗ e_x`, and sends `e_x ⊗ e_y` (`x ≠ y`) to
`q e_y ⊗ e_x + [y < x] (1 − q²) e_x ⊗ e_y`. -/
theorem kohnoAtE_δ {q qi : R} (h : q * qi = 1) (i j : Fin n) (a : Fin n → Fin d) :
    kohnoAtE q qi i j (δ a) =
      if a i = a j then δ a
      else q • δ (a ∘ Equiv.swap i j) + if a j < a i then (1 - q ^ 2) • δ a else 0 := by
  simp only [kohnoAtE, LinearMap.smul_apply, Module.End.mul_apply, revE_δ, braidAtE_δ, rVal,
    Function.comp_apply, Fin.rev_inj, Fin.rev_lt_rev]
  have hs : Fin.rev ∘ ((Fin.rev ∘ a) ∘ Equiv.swap i j) = a ∘ Equiv.swap i j := by
    funext k; simp
  by_cases h1 : a i = a j
  · rw [if_pos h1, if_pos h1, map_smul, revE_δ, rev_comp_rev, smul_smul, h, one_smul]
  · rw [if_neg h1, if_neg h1]
    by_cases h2 : a j < a i
    · rw [if_pos h2, if_pos h2, map_add, map_smul, revE_δ, revE_δ, hs, rev_comp_rev, smul_add,
        smul_smul, show q * (qi - q) = 1 - q ^ 2 by linear_combination h]
    · rw [if_neg h2, if_neg h2, revE_δ, hs, add_zero]

/-- **`T(q)` commutes with every product-weight diagonal** `K^{⊗n}`, at any two sites. -/
theorem kohnoAtE_commute_cartanE (q qi : R) (i j : Fin n) (c : Fin d → R) :
    Commute (kohnoAtE q qi i j) (cartanE c) := by
  refine Commute.smul_left ?_ q
  rw [show cartanE (n := n) c = revE * cartanE (c ∘ Fin.rev) * revE by
    rw [revE_conj_cartanE]; congr 1; funext x; simp]
  exact commute_revE_conj (braidAtE_commute_cartanE qi q (c ∘ Fin.rev) i j)

/-! ## Kohno's coproduct -/

/-- **Kohno's iterated coproduct** `Δ⁽ⁿ⁾(X) = Σ_s K^{⊗s} ⊗ X ⊗ (K⁻¹)^{⊗(n−s−1)}` of the letter
move `X : e_u ↦ e_v`, with `K = diag k` and `K⁻¹ = diag ki`, from `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`. -/
noncomputable def coprodE (k ki : Fin d → R) (u v : Fin d) :
    Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun b => ∑ s,
    if b s = u then
      (∏ l, if l < s then k (b l) else if l = s then 1 else ki (b l)) •
        δ (Function.update b s v)
    else 0

theorem coprodE_δ (k ki : Fin d → R) (u v : Fin d) (b : Fin n → Fin d) :
    coprodE k ki u v (δ b) = ∑ s,
      if b s = u then
        (∏ l, if l < s then k (b l) else if l = s then 1 else ki (b l)) •
          δ (Function.update b s v)
      else 0 := by
  rw [coprodE, show (δ b : _ → R) = Pi.basisFun R _ b from (Pi.basisFun_apply R _ b).symm,
    Module.Basis.constr_basis]

/-- **Kohno's coproduct is the corpus coproduct up to `K^{⊗n}`:**
`Δ⁽ⁿ⁾(X) = ki(v) · K^{⊗n} · siteOpE u v (ki²)`. -/
theorem coprodE_eq (k ki : Fin d → R) (hk : ∀ x, k x * ki x = 1) (u v : Fin d) :
    coprodE (n := n) k ki u v = ki v • (cartanE k * siteOpE u v (fun x => ki x * ki x)) := by
  apply ext_δ; intro b
  simp only [coprodE_δ, LinearMap.smul_apply, Module.End.mul_apply, siteOpE,
    LinearMap.sum_apply, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [siteTermE_δ]
  split_ifs with hb
  · rw [map_smul, cartanE_δ, smul_smul, smul_smul]
    congr 1
    -- split both products over `l < s`, `l = s`, `l > s`
    have hsplit : ∀ f : Fin n → R, ∏ l, f l =
        (∏ l ∈ Finset.Iio s, f l) * f s * ∏ l ∈ Finset.Ioi s, f l := by
      intro f
      have hU : Finset.univ.erase s = Finset.Iio s ∪ Finset.Ioi s := by
        ext l
        simp only [Finset.mem_erase, Finset.mem_univ, and_true, Finset.mem_union,
          Finset.mem_Iio, Finset.mem_Ioi]
        exact ⟨fun h => lt_or_gt_of_ne h, fun h => h.elim ne_of_lt ne_of_gt⟩
      have hdisj : Disjoint (Finset.Iio s) (Finset.Ioi s) :=
        Finset.disjoint_left.mpr fun l h1 h2 =>
          lt_asymm (Finset.mem_Iio.mp h1) (Finset.mem_Ioi.mp h2)
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ s), hU, Finset.prod_union hdisj]
      ring
    rw [hsplit, hsplit (fun l => k (Function.update b s v l))]
    have e1 : ∏ l ∈ Finset.Iio s, (if l < s then k (b l) else if l = s then 1 else ki (b l))
        = ∏ l ∈ Finset.Iio s, k (Function.update b s v l) :=
      Finset.prod_congr rfl fun l hl => by
        have hl' : l < s := Finset.mem_Iio.mp hl
        rw [if_pos hl', Function.update_of_ne hl'.ne]
    have e2 : ∏ l ∈ Finset.Ioi s, (if l < s then k (b l) else if l = s then 1 else ki (b l))
        = ∏ l ∈ Finset.Ioi s, ki (b l) :=
      Finset.prod_congr rfl fun l hl => by
        have hl' : s < l := Finset.mem_Ioi.mp hl
        rw [if_neg (not_lt.mpr hl'.le), if_neg hl'.ne']
    have e3 : ∏ l ∈ Finset.Ioi s, k (Function.update b s v l) = ∏ l ∈ Finset.Ioi s, k (b l) :=
      Finset.prod_congr rfl fun l hl => by
        rw [Function.update_of_ne (Finset.mem_Ioi.mp hl).ne']
    rw [e1, e2, e3, if_neg (lt_irrefl s), if_pos rfl, Function.update_self]
    have e4 : ∏ l ∈ Finset.Ioi s, ki (b l) = (∏ l ∈ Finset.Ioi s, k (b l)) *
        ∏ l ∈ Finset.Ioi s, (ki (b l) * ki (b l)) := by
      rw [← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun l _ => by
        linear_combination (-(ki (b l))) * hk (b l)
    rw [e4]
    linear_combination (-(∏ l ∈ Finset.Iio s, k (Function.update b s v l)) *
      (∏ l ∈ Finset.Ioi s, k (b l)) * ∏ l ∈ Finset.Ioi s, (ki (b l) * ki (b l))) * hk v
  · simp

/-! ## Word-basis entries

The entries `A (δ b) a` of `K^{⊗n}` and of `Δ⁽ⁿ⁾(X)` on words, as products over the sites of
letter entries: the diagonal entry `[x = y] k(x)` of `K` (resp. `K⁻¹`) and the entry
`[v = x ∧ u = y]` of the letter move `X : e_u ↦ e_v`. They identify the coordinate tables of
`QOU.Mass.KohnoThm128` with these operators. -/

/-- **The entries of `K^{⊗n}`**: `cartanE c (δ b) a = ∏_k [a_k = b_k] c(a_k)`. -/
theorem cartanE_δ_apply (c : Fin d → R) (a b : Fin n → Fin d) :
    cartanE c (δ b) a = ∏ k, if a k = b k then c (a k) else 0 := by
  rw [cartanE_apply, δ_eval]
  by_cases h : a = b
  · subst h; simp
  · obtain ⟨k, hk⟩ := Function.ne_iff.mp h
    rw [if_neg h, mul_zero, Finset.prod_eq_zero (Finset.mem_univ k) (if_neg hk)]

/-- **The entries of Kohno's coproduct**: `Δ⁽ⁿ⁾(X) (δ b) a` is the sum over the site `s` of `X`
of the product of the letter entries of `K` before `s`, of `X : e_u ↦ e_v` at `s`, and of `K⁻¹`
after `s`. -/
theorem coprodE_δ_apply (k ki : Fin d → R) (u v : Fin d) (a b : Fin n → Fin d) :
    coprodE k ki u v (δ b) a = ∑ s, ∏ l,
      if l < s then (if a l = b l then k (a l) else 0)
      else if l = s then (if v = a l ∧ u = b l then 1 else 0)
      else (if a l = b l then ki (a l) else 0) := by
  rw [coprodE_δ, Finset.sum_apply]
  refine Finset.sum_congr rfl fun s _ => ?_
  by_cases hb : b s = u
  · by_cases ha : a = Function.update b s v
    · subst ha
      rw [if_pos hb, Pi.smul_apply, δ_eval, if_pos rfl, smul_eq_mul, mul_one]
      refine Finset.prod_congr rfl fun l _ => ?_
      rcases lt_trichotomy l s with h | rfl | h
      · simp [h, h.ne]
      · simp [hb]
      · simp [not_lt.mpr h.le, h.ne']
    · rw [if_pos hb, Pi.smul_apply, δ_eval, if_neg ha, smul_zero]
      obtain ⟨l, hl⟩ := Function.ne_iff.mp ha
      refine (Finset.prod_eq_zero (Finset.mem_univ l) ?_).symm
      rcases lt_trichotomy l s with h | rfl | h
      · rw [Function.update_of_ne h.ne] at hl
        rw [if_pos h, if_neg hl]
      · rw [Function.update_self] at hl
        rw [if_neg (lt_irrefl l), if_pos rfl, if_neg fun e => hl e.1.symm]
      · rw [Function.update_of_ne h.ne'] at hl
        rw [if_neg (not_lt.mpr h.le), if_neg h.ne', if_neg hl]
  · rw [if_neg hb, Pi.zero_apply]
    refine (Finset.prod_eq_zero (Finset.mem_univ s) ?_).symm
    rw [if_neg (lt_irrefl s), if_pos rfl, if_neg fun e => hb e.2.symm]

/-! ## The `U_q` clause -/

/-- The Cartan weight of the pair `(i, i+1)`: `a` on `e_i`, `b` on `e_{i+1}`, `1` elsewhere;
`kf s si i` is `K = q^{h_i/2}` and `kf si s i` is `K⁻¹`. -/
def kf (a b : R) (i : Fin d) (x : Fin d) : R :=
  if x = i then a else if (x : ℕ) = i + 1 then b else 1

theorem kf_mul {s si : R} (h : s * si = 1) (i x : Fin d) : kf s si i x * kf si s i x = 1 := by
  unfold kf; split_ifs <;> first | exact h | (rw [mul_comm]; exact h) | simp

/-- **The two coproduct clauses.** With `q = s²`, `K = q^{h_i/2}`, `T(q)` at adjacent sites
commutes with `Δ⁽ⁿ⁾(X)` for `X = E_{i,i+1}` and `X = E_{i+1,i}`. -/
theorem kohnoAtE_commute_coprodE {s si : R} (hs : s * si = 1) {i i1 : Fin d}
    (hi1 : (i1 : ℕ) = i + 1) {u v : Fin d} (huv : (u = i ∧ v = i1) ∨ (u = i1 ∧ v = i))
    {a b : Fin n} (hab : (b : ℕ) = a + 1) :
    Commute (kohnoAtE (s ^ 2) (si ^ 2) a b) (coprodE (kf s si i) (kf si s i) u v) := by
  have hq : si ^ 2 * s ^ 2 = 1 := by rw [← mul_pow, mul_comm, hs, one_pow]
  rw [coprodE_eq _ _ (kf_mul hs i)]
  refine Commute.smul_right (Commute.mul_right (kohnoAtE_commute_cartanE _ _ _ _ _) ?_) _
  refine Commute.smul_left ?_ _
  have hd : 0 < d := Nat.pos_of_ne_zero fun h => by subst h; exact i.elim0
  have hJI : ((Fin.rev i : Fin d) : ℕ) = (Fin.rev i1 : Fin d) + 1 := by
    simp only [Fin.val_rev]; have := i1.isLt; omega
  have hκ : (fun x => kf si s i x * kf si s i x) ∘ Fin.rev
      = kap (si ^ 2) (s ^ 2) (Fin.rev i1) (Fin.rev i) := by
    funext x
    simp only [Function.comp_apply, kf, kap, Fin.ext_iff, Fin.val_rev]
    have := x.isLt; have := i1.isLt
    split_ifs <;> first | ring1 | (exfalso; omega)
  rw [show siteOpE (n := n) u v (fun x => kf si s i x * kf si s i x)
      = revE * siteOpE (Fin.rev u) (Fin.rev v) ((fun x => kf si s i x * kf si s i x) ∘ Fin.rev)
        * revE by
      rw [revE_conj_siteOpE, Fin.rev_rev, Fin.rev_rev]; congr 1; funext x; simp, hκ]
  refine commute_revE_conj ?_
  rcases huv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact braidAtE_commute_lowerE (si ^ 2) (s ^ 2) hq hab hJI
  · exact braidAtE_commute_raiseE (si ^ 2) (s ^ 2) hq hab hJI

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A, over any commutative ring.** With `s · si = 1`,
`q = s²`, `K = q^{h_i/2}`, `T(q)` at the sites `j, j+1` of `V^{⊗(N+1)}` commutes with
`Δ⁽ⁿ⁾(E_{i,i+1})`, `Δ⁽ⁿ⁾(E_{i+1,i})` and `K^{⊗(N+1)}`. -/
theorem kohno_uq_typeA {s si : R} (hs : s * si = 1) {N : ℕ} {i i1 : Fin d}
    (hi1 : (i1 : ℕ) = i + 1) (j : Fin N) :
    Commute (kohnoAtE (n := N + 1) (s ^ 2) (si ^ 2) j.castSucc j.succ)
        (coprodE (kf s si i) (kf si s i) i1 i) ∧
      Commute (kohnoAtE (n := N + 1) (s ^ 2) (si ^ 2) j.castSucc j.succ)
        (coprodE (kf s si i) (kf si s i) i i1) ∧
      Commute (kohnoAtE (n := N + 1) (s ^ 2) (si ^ 2) j.castSucc j.succ)
        (cartanE (kf s si i)) := by
  have hp : ((j.succ : Fin (N + 1)) : ℕ) = (j.castSucc : Fin (N + 1)) + 1 := by simp
  exact ⟨kohnoAtE_commute_coprodE hs hi1 (Or.inr ⟨rfl, rfl⟩) hp,
    kohnoAtE_commute_coprodE hs hi1 (Or.inl ⟨rfl, rfl⟩) hp,
    kohnoAtE_commute_cartanE _ _ _ _ _⟩

end QOU.SchurWeyl.KohnoUq
