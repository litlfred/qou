import HeckeTemperleyLieb.TLPathPresheaf

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The product of closed path functions

Let `w a x = μ x / μ a` be the edge weights of an eigenvector `μ` of units, and let `v` be a vertex.
A function on infinite paths is closed of length `n` when it depends on the first `n + 1` vertices
only and vanishes unless `p 0 = v = p n`. Closed functions are multiplied by cutting the path:
`(l · m) p = l p * m (p n, p (n+1), …)`.

* `prod_assoc`: the product is associative;
* `closed_gMap`: morphisms of the glued Temperley–Lieb category preserve closed functions;
* `gMap_tensHom`: **the product is natural**, `(f ⊗ g)^* (l · m) = f^* l · g^* m`;
* `gMap_uR`, `gMap_uL`: the function `eta` is a two-sided unit for the unitors of the category.

-- Ref: [kirillov-ostrik2002] On a q-analogue of the McKay correspondence and the ADE classification
-- of sl₂ conformal field theories, §6.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory Finset MulOpposite
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLRectHom
open QOU.HeckeTemperleyLieb.TLCupCap QOU.HeckeTemperleyLieb.TLGlued
open QOU.HeckeTemperleyLieb.TLGluedTensor QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLCable

open QOU.HeckeTemperleyLieb.TLCableBraiding
  QOU.HeckeTemperleyLieb.TLQuotientTensor
  QOU.HeckeTemperleyLieb.TLQuotientModular
  QOU.HeckeTemperleyLieb.TLSlideIso

variable {K : Type*} [CommRing K] {V : Type*} {A : V → V → Prop}

/-! ### Cutting a path -/

/-- The path from the vertex number `s` on. -/
def shift (s : ℕ) (p : IPath A) : IPath A := ⟨fun t => p.1 (t + s), fun t => by
  have := p.2 (t + s); rwa [show t + s + 1 = t + 1 + s by omega] at this⟩

/-- `l` on the path, times `m` on the path from the vertex number `s` on. -/
def prod (s : ℕ) (l m : IPath A → K) : IPath A → K := fun p => l p * m (shift s p)

theorem prod_assoc (s t : ℕ) (l m n : IPath A → K) :
    prod (s + t) (prod s l m) n = prod s l (prod t m n) := by
  funext p
  have : shift (s + t) p = shift t (shift s p) :=
    Subtype.ext (funext fun u => congrArg p.1 (by omega))
  simp only [prod, this, mul_assoc]

/-- `l` depends on the vertices `p 0, …, p n` only. -/
def Dep (n : ℕ) (l : IPath A → K) : Prop := ∀ p q : IPath A, (∀ t ≤ n, p.1 t = q.1 t) → l p = l q

/-- `l` depends on `p 0, …, p n` only and vanishes unless `p 0 = u` and `p n = v`. -/
def Seg (u v : V) (n : ℕ) (l : IPath A → K) : Prop :=
  Dep n l ∧ ∀ p : IPath A, l p ≠ 0 → p.1 0 = u ∧ p.1 n = v

/-- `l` depends on `p 0, …, p n` only and vanishes unless `p 0 = v = p n`. -/
abbrev Closed (v : V) (n : ℕ) (l : IPath A → K) : Prop := Seg v v n l

theorem closed_prod {u v x : V} {s t : ℕ} {l m : IPath A → K} (hl : Seg u v s l)
    (hm : Seg v x t m) : Seg u x (s + t) (prod s l m) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · unfold prod
    rw [hl.1 p q fun u hu => h u (by omega), hm.1 (shift s p) (shift s q) fun u hu =>
      h (u + s) (by omega)]
  · have h1 : l p ≠ 0 := fun h => hp (by rw [prod, h, zero_mul])
    have h2 : m (shift s p) ≠ 0 := fun h => hp (by rw [prod, h, mul_zero])
    refine ⟨(hl.2 p h1).1, ?_⟩
    have := (hm.2 _ h2).2
    rwa [show s + t = t + s by omega]

variable [Fintype V] [DecidableEq V] [DecidableRel A] {w : V → V → K} (hA : ∀ a b, A a b → A b a)

omit [DecidableEq V] in
theorem cap_prod_left {i s : ℕ} (hi : i ≤ s) (l m : IPath A → K) :
    cap hA w i (prod (s + 2) l m) = prod s (cap hA w i l) m := by
  funext p
  rw [cap_apply, prod, cap_apply, sum_mul]
  refine sum_congr rfl fun x _ => ?_
  split_ifs with h
  · have : shift (s + 2) (ins hA i x p h) = shift s p :=
      Subtype.ext (funext fun t => ins_ge hA h (t := t + s) (by omega))
    rw [prod, this, mul_assoc]
  · rw [zero_mul]

omit [Fintype V] [DecidableRel A] in
theorem cup_prod_left {i s : ℕ} (hi : i ≤ s) (l m : IPath A → K) :
    cup K A i (prod s l m) = prod (s + 2) (cup K A i l) m := by
  funext p
  rw [cup_apply, prod, cup_apply]
  split_ifs with h
  · have : shift s (del i p h) = shift (s + 2) p :=
      Subtype.ext (funext fun t => del_ge h (t := t + s) (by omega))
    rw [prod, this]
  · rw [zero_mul]

omit [DecidableEq V] in
theorem cap_prod_right {j s : ℕ} {l : IPath A → K} (hl : Dep s l) (m : IPath A → K) :
    cap hA w (s + j) (prod s l m) = prod s l (cap hA w j m) := by
  funext p
  rw [cap_apply, prod, cap_apply, mul_sum]
  refine sum_congr rfl fun x _ => ?_
  have e : (shift s p).1 j = p.1 (s + j) := congrArg p.1 (by omega)
  by_cases h : A (p.1 (s + j)) x
  · have h' : A ((shift s p).1 j) x := by rw [e]; exact h
    have h1 : shift s (ins hA (s + j) x p h) = ins hA j x (shift s p) h' := by
      apply Subtype.ext; funext t
      simp only [shift, ins]
      split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega)
    rw [dif_pos h, dif_pos h', prod, h1, e, hl _ p fun t ht => ins_le hA h (by omega)]
    ring
  · rw [dif_neg h, dif_neg (by rw [e]; exact h), mul_zero]

omit [Fintype V] [DecidableRel A] in
theorem cup_prod_right {j s : ℕ} {l : IPath A → K} (hl : Dep s l) (m : IPath A → K) :
    cup K A (s + j) (prod s l m) = prod s l (cup K A j m) := by
  funext p
  rw [cup_apply, prod, cup_apply]
  have e : (shift s p).1 j = p.1 (s + j) := congrArg p.1 (by omega)
  have e' : (shift s p).1 (j + 2) = p.1 (s + j + 2) := congrArg p.1 (by omega)
  by_cases h : p.1 (s + j) = p.1 (s + j + 2)
  · have h' : (shift s p).1 j = (shift s p).1 (j + 2) := by rw [e, e']; exact h
    have h1 : shift s (del (s + j) p h) = del j (shift s p) h' := by
      apply Subtype.ext; funext t
      simp only [shift, del]
      split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega)
    rw [dif_pos h, dif_pos h', prod, h1, hl _ p fun t ht => del_le h (by omega)]
  · rw [dif_neg h, dif_neg (by rw [e, e']; exact h), mul_zero]

/-! ### Closed functions are preserved -/

omit [DecidableEq V] in
theorem closed_cap {u v : V} {i n : ℕ} (hi : i ≤ n) {l : IPath A → K} (hl : Seg u v (n + 2) l) :
    Seg u v n (cap hA w i l) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · rw [cap_apply, cap_apply]
    refine sum_congr rfl fun x _ => ?_
    have e := h i hi
    by_cases hx : A (p.1 i) x
    · have hx' : A (q.1 i) x := by rw [← e]; exact hx
      rw [dif_pos hx, dif_pos hx', e]
      congr 1
      refine hl.1 _ _ fun t ht => ?_
      simp only [ins]
      split_ifs
      · exact h t (by omega)
      · rfl
      · exact h (t - 2) (by omega)
    · rw [dif_neg hx, dif_neg (by rw [← e]; exact hx)]
  · rw [cap_apply] at hp
    obtain ⟨x, -, hx⟩ := exists_ne_zero_of_sum_ne_zero hp
    split_ifs at hx with h
    · have := hl.2 _ fun h0 => hx (by rw [h0, mul_zero])
      rwa [ins_le hA h (Nat.zero_le _), ins_ge hA h hi] at this
    · exact absurd rfl hx

omit [Fintype V] [DecidableRel A] in
theorem closed_cup {u v : V} {i n : ℕ} (hi : i ≤ n) {l : IPath A → K} (hl : Seg u v n l) :
    Seg u v (n + 2) (cup K A i l) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · rw [cup_apply, cup_apply]
    have e := h i (by omega)
    have e' := h (i + 2) (by omega)
    by_cases hx : p.1 i = p.1 (i + 2)
    · have hx' : q.1 i = q.1 (i + 2) := by rw [← e, ← e']; exact hx
      rw [dif_pos hx, dif_pos hx']
      refine hl.1 _ _ fun t ht => ?_
      simp only [del]
      split_ifs
      · exact h t (by omega)
      · exact h (t + 2) (by omega)
    · rw [dif_neg hx, dif_neg (by rw [← e, ← e']; exact hx)]
  · rw [cup_apply] at hp
    split_ifs at hp with h
    · have := hl.2 _ hp
      rwa [del_le h (Nat.zero_le _), del_ge h hi] at this
    · exact absurd rfl hp

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem closed_smul {u v : V} {n : ℕ} (r : K) {l : IPath A → K} (hl : Seg u v n l) :
    Seg u v n (r • l) :=
  ⟨fun p q h => congrArg (r * ·) (hl.1 p q h),
    fun p hp => hl.2 p fun h => hp (by rw [Pi.smul_apply, h, smul_zero])⟩

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem closed_add {u v : V} {n : ℕ} {l m : IPath A → K} (hl : Seg u v n l) (hm : Seg u v n m) :
    Seg u v n (l + m) := by
  refine ⟨fun p q h => congrArg₂ (· + ·) (hl.1 p q h) (hm.1 p q h), fun p hp => ?_⟩
  by_cases h : l p = 0
  · exact hm.2 p fun h' => hp (by rw [Pi.add_apply, h, h', add_zero])
  · exact hl.2 p h

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem closed_zero {u v : V} {n : ℕ} : Seg u v n (0 : IPath A → K) :=
  ⟨fun _ _ _ => rfl, fun _ hp => absurd rfl hp⟩

variable {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w) (hε : δ * ε = 1)

theorem closed_actQ {u v : V} {N : ℕ} (φ : Q T N) {l : IPath A → K} (hl : Seg u v (N + 1) l) :
    Seg u v (N + 1) (actQ H N φ l) := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  revert l
  refine act_induction H.symm H.inv H.sum
    (fun f => ∀ {l}, Seg u v (N + 1) l → Seg u v (N + 1) (f l)) (fun i hi l hl => ?_)
    (fun r l hl => closed_smul r hl) (fun f g hf hg l hl => closed_add (hf hl) (hg hl))
    (fun f g hf hg l hl => hf (hg hl)) x
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  exact closed_cup (by omega) (closed_cap H.symm (by omega) hl)

/-- **Morphisms preserve closed functions.** -/
theorem closed_gMap {u : V} (v : V) {X Y : GObj T hε} (f : X ⟶ Y) :
    ∀ {l}, Seg u v (Y.a + 1) l → Seg u v (X.a + 1) (gMap H hε f l) := by
  refine glued_induction (T := T) (hε := hε)
    (fun {X Y} f => ∀ {l}, Seg u v (Y.a + 1) l → Seg u v (X.a + 1) (gMap H hε f l))
    (fun X l hl => by rw [gMap_id]; exact hl)
    (fun {X Y} l hl => by rw [gMap_zero]; exact closed_zero)
    (fun {X Y Z f g} hf hg l hl => by rw [gMap_comp]; exact hf (hg hl))
    (fun M l hl => ?_) (fun M l hl => ?_) (fun N φ l hl => ?_) f
  · rw [gMap_up H hε M rfl]
    exact closed_smul _ (closed_cap H.symm le_rfl (closed_actQ H _ hl))
  · rw [gMap_down H hε M rfl]
    exact closed_actQ H _ (closed_cup le_rfl hl)
  · rw [gMap_base]; exact closed_actQ H _ hl

/-! ### Zigzag words -/

/-- The quotient of the eigenvector at the vertices number `i` and `j`. -/
def ratio (μ : V → Kˣ) (i j : ℕ) (p : IPath A) : K := ((μ (p.1 i) * (μ (p.1 j))⁻¹ : Kˣ) : K)

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem ratio_mul (μ : V → Kˣ) (i j k : ℕ) (z : IPath A → K) :
    mulP (ratio μ j k) (mulP (ratio μ i j) z) = mulP (ratio μ i k) z := by
  funext p
  show ratio μ j k p * (ratio μ i j p * z p) = ratio μ i k p * z p
  rw [← mul_assoc]
  congr 1
  unfold ratio
  rw [← Units.val_mul]; congr 1
  rw [mul_comm (μ (p.1 j)), mul_mul_mul_comm, mul_comm, mul_assoc]
  simp [mul_comm]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
/-- On a function that vanishes unless two vertices agree the quotient is `1`. -/
theorem mulP_ratio (μ : V → Kˣ) {i j : ℕ} {z : IPath A → K}
    (hz : ∀ p, z p ≠ 0 → p.1 i = p.1 j) : mulP (ratio μ i j) z = z := by
  funext p
  show ratio μ i j p * z p = z p
  by_cases h : z p = 0
  · rw [h, mul_zero]
  · rw [ratio, hz p h, mul_inv_cancel, Units.val_one, one_mul]

variable {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
include hμ

omit hμ in
theorem act_gen {N i : ℕ} (hi : i < N) (z : IPath A → K) :
    act H.symm H.inv H.sum N (gen δ N i) z = cup K A i (cap H.symm w i z) := by
  rw [gen_of_lt hi, act_e]; rfl

theorem act_zig {N p : ℕ} (z : IPath A → K) : ∀ k, p + k < N →
    act H.symm H.inv H.sum N (zig δ N p (k + 1)) z =
      cup K A (p + k) (mulP (ratio μ p (p + k)) (cap H.symm w p z))
  | 0, h => by
    rw [zig_one, act_gen H (show p < N by omega)]
    exact congrArg _ (mulP_ratio μ fun _ _ => rfl).symm
  | k + 1, h => by
    rw [zig_succ, act_mul, act_zig z k (by omega), act_gen H h]
    show cup K A _ (cap H.symm w (p + k + 1) (cup K A (p + k) _)) = _
    rw [cap_succ_cup, ← ratio_mul μ p (p + k) (p + (k + 1))]
    congr 3
    funext q
    exact hμ _ _ (H.symm _ _ (q.2 (p + k)))

theorem act_zag {N p : ℕ} : ∀ k, p + k < N → ∀ z : IPath A → K,
    act H.symm H.inv H.sum N (zag δ N p (k + 1)) z =
      cup K A p (mulP (ratio μ (p + k) p) (cap H.symm w (p + k) z))
  | 0, h, z => by
    rw [zag_one, act_gen H (show p < N by omega)]
    exact congrArg _ (mulP_ratio μ fun _ _ => rfl).symm
  | k + 1, h, z => by
    rw [zag_succ, act_mul, act_zag k (by omega), act_gen H h]
    show cup K A p (mulP _ (cap H.symm w (p + k) (cup K A (p + k + 1) _))) = _
    rw [cap_cup_succ, ← ratio_mul μ (p + (k + 1)) (p + k) p]
    congr 4
    funext q
    exact hμ _ _ (q.2 (p + k))

/-! ### Naturality of the product -/

omit hμ in
theorem act_pl_zero {N L : ℕ} (h : 0 + N ≤ L) (x : TLFin K δ N) (z : IPath A → K) :
    act H.symm H.inv H.sum L (pl δ 0 N h x) z = act H.symm H.inv H.sum N x z := by
  have : (actOp H.symm H.inv H.sum L).comp (pl δ 0 N h) = actOp H.symm H.inv H.sum N :=
    hom_ext K δ adjFin _ _ fun i => unop_injective (by
      rw [AlgHom.comp_apply, pl_e, E_of_lt (by omega)]
      refine (act_e H.symm H.inv H.sum L _).trans ?_
      refine Eq.trans ?_ (act_e H.symm H.inv H.sum N i).symm
      simp only [Nat.zero_add])
  exact LinearMap.congr_fun (congrArg unop (AlgHom.congr_fun this x)) z

omit hμ in
theorem act_prod_left {N : ℕ} (x : TLFin K δ N) (l m : IPath A → K) :
    act H.symm H.inv H.sum N x (prod (N + 1) l m) =
      prod (N + 1) (act H.symm H.inv H.sum N x l) m := by
  revert l
  refine act_induction H.symm H.inv H.sum
    (fun f => ∀ l, f (prod (N + 1) l m) = prod (N + 1) (f l) m) (fun i hi l => ?_)
    (fun r l => ?_) (fun f g hf hg l => ?_) (fun f g hf hg l => ?_) x
  · obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
    rw [cc_apply, cap_prod_left H.symm (by omega), cup_prod_left (by omega)]; rfl
  · funext p
    show r * (l p * m _) = r * l p * m _
    rw [mul_assoc]
  · rw [LinearMap.add_apply, LinearMap.add_apply, hf, hg]
    funext p; exact (add_mul _ _ _).symm
  · rw [Module.End.mul_apply, Module.End.mul_apply, hg, hf]

omit hμ in
theorem act_prod_right {s N L : ℕ} (h : s + N ≤ L) (x : TLFin K δ N) {l : IPath A → K}
    (hl : Dep s l) (m : IPath A → K) :
    act H.symm H.inv H.sum L (pl δ s N h x) (prod s l m) =
      prod s l (act H.symm H.inv H.sum N x m) := by
  revert m
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    intro m
    rw [pl_e, E_of_lt (by omega), act_e, act_e, cc_apply]
    show cup K A (s + i.val) (cap H.symm w (s + i.val) _) = _
    rw [cap_prod_right H.symm hl, cup_prod_right hl]; rfl
  | algebraMap r =>
    intro m
    have h1 : ∀ M (z : IPath A → K),
        act H.symm H.inv H.sum M (algebraMap K _ r) z = r • z := fun M z => by
      unfold act; rw [AlgHom.commutes]; rfl
    rw [AlgHom.commutes, h1, h1]
    funext p
    show r * (l p * m _) = l p * (r * m _)
    ring
  | add y y' _ _ hy hz =>
    intro m
    rw [map_add, act_add, act_add, hy, hz]
    funext p; exact (mul_add _ _ _).symm
  | mul y y' _ _ hy hz => intro m; rw [map_mul, act_mul, act_mul, hy, hz]

omit [Fintype V] [DecidableEq V] [DecidableRel A] hμ in
theorem prod_smul_left (r : K) (s : ℕ) (l m : IPath A → K) :
    prod s (r • l) m = r • prod s l m := by
  funext p; exact mul_assoc r (l p) _

omit [Fintype V] [DecidableEq V] [DecidableRel A] hμ in
theorem prod_smul_right (r : K) (s : ℕ) (l m : IPath A → K) :
    prod s l (r • m) = r • prod s l m := by
  funext p; exact mul_left_comm (l p) r _

omit [Fintype V] [DecidableEq V] [DecidableRel A] hμ in
/-- The quotient of the eigenvector along the second factor of a product is a constant. -/
theorem ratio_prod_seg {x v : V} {s n : ℕ} (l : IPath A → K) {m : IPath A → K}
    (hm : Seg x v n m) :
    mulP (ratio μ s (s + n)) (prod s l m) = ((μ x * (μ v)⁻¹ : Kˣ) : K) • prod s l m ∧
      mulP (ratio μ (s + n) s) (prod s l m) = ((μ v * (μ x)⁻¹ : Kˣ) : K) • prod s l m := by
  have h : ∀ p, prod s l m p ≠ 0 → p.1 s = x ∧ p.1 (s + n) = v := fun p hp => by
    have := hm.2 (shift s p) fun h => hp (by rw [prod, h, mul_zero])
    have h1 : p.1 (0 + s) = x := this.1
    have h2 : p.1 (n + s) = v := this.2
    rw [Nat.zero_add] at h1
    exact ⟨h1, by rw [show s + n = n + s by omega, h2]⟩
  constructor <;> funext p <;> show ratio μ _ _ p * prod s l m p = _ * prod s l m p <;>
    by_cases h0 : prod s l m p = 0
  · rw [h0, mul_zero, mul_zero]
  · rw [ratio, (h p h0).1, (h p h0).2]
  · rw [h0, mul_zero, mul_zero]
  · rw [ratio, (h p h0).1, (h p h0).2]

/-- **Morphisms in the left factor of a product**, up to a power of the quotient of the eigenvector
at the two ends of the right factor. -/
theorem gMap_tens_left_seg {x v : V} (b : ℕ) {m : IPath A → K} (hm : Seg x v (b + 1) m)
    {X Y : GObj T hε} (f : X ⟶ Y) : ∀ l : IPath A → K,
    gMap H hε (tensHom f (𝟙 (GObj.mk b))) (prod (Y.a + 1) l m) =
      (((μ x * (μ v)⁻¹) ^ (Y.a / 2) * ((μ x * (μ v)⁻¹) ^ (X.a / 2))⁻¹ : Kˣ) : K) •
        prod (X.a + 1) (gMap H hε f l) m := by
  refine glued_induction (T := T) (hε := hε)
    (fun {X Y} f => ∀ l, gMap H hε (tensHom f (𝟙 (GObj.mk b))) (prod (Y.a + 1) l m) =
      (((μ x * (μ v)⁻¹) ^ (Y.a / 2) * ((μ x * (μ v)⁻¹) ^ (X.a / 2))⁻¹ : Kˣ) : K) •
        prod (X.a + 1) (gMap H hε f l) m)
    (fun X l => by rw [tensHom_id, gMap_id, gMap_id, mul_inv_cancel, Units.val_one, one_smul])
    (fun {X Y} l => by
      rw [tensHom_zero_left, gMap_zero, gMap_zero]
      funext p; exact ((congrArg _ (zero_mul _)).trans (mul_zero _)).symm)
    (fun {X Y Z f g} hf hg l => by
      rw [← Category.comp_id (𝟙 (GObj.mk b)), tensHom_comp, gMap_comp, hg, map_smul, hf, gMap_comp,
        smul_smul, ← Units.val_mul]
      congr 2
      group)
    (fun M l => ?_) (fun M l => ?_) (fun N φ l => ?_) f
  · -- cup
    have e : gMap H hε (gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega)
        le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _)) l =
        ε • cap H.symm w (M + 1) l := by
      rw [gMap_up H hε M rfl, PQ, actQ_coe, P_two, act_smul, act_gen H (by omega),
        ring_inverse_eq hε, map_smul, cap_cup' H, smul_smul ε δ, mul_comm ε δ, hε, one_smul]
    rw [e, ← gl_id b, tensHom_gl]
    refine (gMap_up H hε (M + b + 1) (by omega) _ _ _).trans ?_
    rw [PQ, tensLvl_cup T hε rfl, cup_mul_zig, actQ_coe, act_smul, show b + 2 = b + 1 + 1 from rfl,
      act_zig H hμ _ (b + 1) (by omega), ring_inverse_eq hε, map_smul,
      show M + 1 + (b + 1) = M + b + 1 + 1 by omega, cap_cup' H, smul_smul ε δ, mul_comm ε δ, hε,
      one_smul]
    show ε • mulP _ (cap H.symm w (M + 1) (prod (M + 1 + 2) l m)) = _
    rw [cap_prod_left H.symm le_rfl, show M + b + 1 + 1 = M + 1 + (b + 1) by omega,
      (ratio_prod_seg (cap H.symm w (M + 1) l) hm).1, prod_smul_left, smul_comm]
    congr 2
    show _ = (_ ^ ((M + 1 + 1) / 2) * (_ ^ (M / 2))⁻¹ : Kˣ)
    rw [show (M + 1 + 1) / 2 = M / 2 + 1 by omega, pow_succ', mul_inv_cancel_right]
  · -- cap
    have e : gMap H hε (gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl
        (by omega) (by omega) (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _)) l =
        cup K A (M + 1) l := by
      rw [gMap_down H hε M rfl, PQ, actQ_coe, P_two, act_smul, act_gen H (by omega),
        ring_inverse_eq hε, cap_cup' H, map_smul, smul_smul, mul_comm ε δ, hε, one_smul]
    rw [e, ← gl_id b, tensHom_gl]
    refine (gMap_down H hε (M + b + 1) (by omega) _ _ _).trans ?_
    rw [PQ, tensLvl_cap T hε rfl, zag_mul_cap, actQ_coe, act_smul, show b + 2 = b + 1 + 1 from rfl,
      act_zag H hμ (b + 1) (by omega), ring_inverse_eq hε,
      show M + 1 + (b + 1) = M + b + 1 + 1 by omega, cap_cup' H, map_smul, map_smul, smul_smul,
      mul_comm ε δ, hε, one_smul]
    show cup K A (M + 1) (mulP _ (prod (M + 1) l m)) = _
    rw [show M + b + 1 + 1 = M + 1 + (b + 1) by omega, (ratio_prod_seg l hm).2, map_smul,
      cup_prod_left le_rfl]
    congr 2
    show _ = (_ ^ (M / 2) * (_ ^ ((M + 1 + 1) / 2))⁻¹ : Kˣ)
    rw [show (M + 1 + 1) / 2 = M / 2 + 1 by omega, pow_succ', mul_inv_rev, mul_inv_cancel_left,
      mul_inv_rev, inv_inv]
  · -- base
    obtain ⟨x, rfl⟩ := coe_surj T φ
    rw [gMap_base, ← gl_id b, tensHom_gl]
    refine (gMap_base H hε (N + b + 1) _ _).trans ?_
    rw [tensLvl_base T _ (one_mem_HomSp T b), ← RingCon.coe_one, tensQ_coe, tens_one_right,
      actQ_coe, act_pl_zero H, act_prod_left H]
    show _ = ((_ * _⁻¹ : Kˣ) : K) • _
    rw [mul_inv_cancel, Units.val_one, one_smul]
    rfl

theorem gMap_tens_left {v : V} (b : ℕ) {m : IPath A → K} (hm : Closed v (b + 1) m)
    {X Y : GObj T hε} (f : X ⟶ Y) (l : IPath A → K) :
    gMap H hε (tensHom f (𝟙 (GObj.mk b))) (prod (Y.a + 1) l m) =
      prod (X.a + 1) (gMap H hε f l) m := by
  rw [gMap_tens_left_seg H hε hμ b hm f l]
  simp

omit [Fintype V] [DecidableEq V] [DecidableRel A] hμ in
theorem tensQ_one_PQ (a M : ℕ) : tensQ T (1 : Q T a) (PQ T M (M + 1 + 1)) =
    ((pl (N := a + (M + 1 + 1) + 1) δ (a + 1) (M + 1 + 1) (by omega)
      (P δ M (M + 1 + 1)) : TLFin K δ _) :
      Q T (a + (M + 1 + 1) + 1)) :=
  (tensQ_one_coe T _).trans (congrArg _ (tens_one_left _))

omit hμ in
theorem gMap_tens_right (a : ℕ) {l : IPath A → K} (hl : Dep (a + 1) l)
    {X Y : GObj T hε} (g : X ⟶ Y) : ∀ m : IPath A → K,
    gMap H hε (tensHom (𝟙 (GObj.mk a)) g) (prod (a + 1) l m) = prod (a + 1) l (gMap H hε g m) := by
  refine glued_induction (T := T) (hε := hε)
    (fun {X Y} g => ∀ m, gMap H hε (tensHom (𝟙 (GObj.mk a)) g) (prod (a + 1) l m) =
      prod (a + 1) l (gMap H hε g m))
    (fun X m => by rw [tensHom_id, gMap_id, gMap_id])
    (fun {X Y} m => by
      rw [tensHom_zero_right, gMap_zero, gMap_zero]
      funext p; exact (mul_zero _).symm)
    (fun {X Y Z f g} hf hg m => by
      rw [← Category.comp_id (𝟙 (GObj.mk a)), tensHom_comp, gMap_comp, hg, hf, gMap_comp])
    (fun M m => ?_) (fun M m => ?_) (fun N φ m => ?_) g
  · rw [← gl_id a, tensHom_gl]
    refine (gMap_up H hε (a + M + 1) (by omega) _ _ _).trans ?_
    rw [tensLvl_base T _ (PQ_mem_up (hε := hε) M _), tensQ_one_PQ, actQ_coe,
      act_prod_right H _ _ hl, show a + M + 1 + 1 = a + 1 + (M + 1) by omega,
      cap_prod_right H.symm hl, ← prod_smul_right, gMap_up H hε M rfl]
    rfl
  · rw [← gl_id a, tensHom_gl]
    refine (gMap_down H hε (a + M + 1) (by omega) _ _ _).trans ?_
    rw [tensLvl_base T _ (PQ_mem_down (hε := hε) M _), tensQ_one_PQ, actQ_coe,
      show a + M + 1 + 1 = a + 1 + (M + 1) by omega, cup_prod_right hl,
      act_prod_right H _ _ hl, gMap_down H hε M rfl]
    rfl
  · obtain ⟨y, rfl⟩ := coe_surj T φ
    rw [gMap_base, ← gl_id a, tensHom_gl]
    refine (gMap_base H hε (a + N + 1) _ _).trans ?_
    rw [tensLvl_base T _ (mem_top N _), tensQ_one_coe, tens_one_left, actQ_coe,
      act_prod_right H _ _ hl]
    rfl

/-- **The product is natural**, up to a power of the quotient of the eigenvector at the two ends of
the second factor. -/
theorem gMap_tensHom_seg {u x v : V} {X Y X' Y' : GObj T hε} (f : X ⟶ Y) (g : X' ⟶ Y')
    {l m : IPath A → K} (hl : Seg u x (Y.a + 1) l) (hm : Seg x v (Y'.a + 1) m) :
    gMap H hε (tensHom f g) (prod (Y.a + 1) l m) =
      (((μ x * (μ v)⁻¹) ^ (Y.a / 2) * ((μ x * (μ v)⁻¹) ^ (X.a / 2))⁻¹ : Kˣ) : K) •
        prod (X.a + 1) (gMap H hε f l) (gMap H hε g m) := by
  have e : tensHom f g = tensHom f (𝟙 X') ≫ tensHom (𝟙 Y) g := by
    rw [← tensHom_comp, Category.comp_id, Category.id_comp]
  rw [e, gMap_comp, gMap_tens_right H hε Y.a hl.1 g,
    gMap_tens_left_seg H hε hμ X'.a (closed_gMap H hε v g hm) f]

/-- **The product of closed functions is natural.** -/
theorem gMap_tensHom {u v : V} {X Y X' Y' : GObj T hε} (f : X ⟶ Y) (g : X' ⟶ Y')
    {l m : IPath A → K} (hl : Seg u v (Y.a + 1) l) (hm : Closed v (Y'.a + 1) m) :
    gMap H hε (tensHom f g) (prod (Y.a + 1) l m) =
      prod (X.a + 1) (gMap H hε f l) (gMap H hε g m) := by
  rw [gMap_tensHom_seg H hε hμ f g hl hm]
  simp

/-! ### The unit -/

omit [Fintype V] [DecidableRel A] hμ in
variable (K A) in
/-- The unit: `1` on the paths that go from `v` to a neighbour and back. -/
def eta (v : V) : IPath A → K := cup K A 0 fun p => if p.1 0 = v then 1 else 0

omit [Fintype V] [DecidableRel A] hμ in
theorem closed_eta (v : V) : Closed v 2 (eta K A v) :=
  closed_cup le_rfl ⟨fun p q h => by dsimp only; rw [h 0 le_rfl], fun p hp => by
    dsimp only at hp
    split_ifs at hp with h
    · exact ⟨h, h⟩
    · exact absurd rfl hp⟩

omit hμ in
theorem gMap_vacIdem (v : V) :
    gMap H hε (vacIdem (T := T) (hε := hε)) (eta K A v) = eta K A v := by
  have h := gMap_base H hε 1 (vacQ (T := T)) (eta K A v)
  refine h.trans ?_
  rw [vacQ, actQ_coe, vacTL, act_smul, gen_of_lt (by omega), act_e, ring_inverse_eq hε]
  show ε • cup K A 0 (cap H.symm w 0 (cup K A 0 _)) = _
  rw [cap_cup' H, map_smul, smul_smul, mul_comm ε δ, hε, one_smul]; rfl

omit hμ in
/-- The right unitor is the product with `eta`. -/
theorem gMap_uR {u v : V} (a : ℕ) {l : IPath A → K} (hl : Seg u v (a + 1) l) :
    gMap H hε (uR (T := T) (hε := hε) a) l = prod (a + 1) l (eta K A v) := by
  refine (gMap_down H hε a rfl _ _ l).trans ?_
  rw [PQ, actQ_coe, P_two, act_smul, act_gen H (by omega),
    ring_inverse_eq hε, cap_cup' H, map_smul, smul_smul, mul_comm ε δ, hε, one_smul]
  have h := cup_prod_right (j := 0) hl.1 (fun p : IPath A => if p.1 0 = v then (1 : K) else 0)
  refine Eq.trans ?_ h
  congr 1
  funext p
  show l p = l p * if p.1 (0 + (a + 1)) = v then 1 else 0
  by_cases h0 : l p = 0
  · rw [h0, zero_mul]
  · rw [if_pos (by rw [Nat.zero_add]; exact (hl.2 p h0).2), mul_one]

/-- The left unitor is the product with `eta`, up to the quotient of the eigenvector at the two
ends. -/
theorem gMap_uL_seg {u v : V} (b : ℕ) {m : IPath A → K} (hm : Seg u v (b + 1) m) :
    gMap H hε (uL (T := T) (hε := hε) b) m =
      ((μ v * (μ u)⁻¹ : Kˣ) : K) • prod 2 (eta K A u) m := by
  unfold uL
  rw [gMap_comp, gMap_eqToHom]
  refine (gMap_down H hε b rfl _ _ m).trans ?_
  rw [actQ_coe, zV, act_smul, show b + 2 = b + 1 + 1 from rfl, act_zag H hμ (b + 1) (by omega),
    ring_inverse_eq hε, show 0 + (b + 1) = b + 1 by omega, cap_cup' H, map_smul, map_smul,
    smul_smul, mul_comm ε δ, hε, one_smul]
  have h1 : mulP (ratio μ (b + 1) 0) m = ((μ v * (μ u)⁻¹ : Kˣ) : K) • m := funext fun p => by
    show ratio μ _ _ p * m p = _ * m p
    by_cases h0 : m p = 0
    · rw [h0, mul_zero, mul_zero]
    · rw [ratio, (hm.2 p h0).1, (hm.2 p h0).2]
  rw [h1, map_smul]
  have h := cup_prod_left (K := K) (A := A) (i := 0) (s := 0) le_rfl
    (fun p => if p.1 0 = u then (1 : K) else 0) m
  refine congrArg _ (Eq.trans ?_ h)
  congr 1
  funext p
  show m p = (if p.1 0 = u then 1 else 0) * m p
  by_cases h0 : m p = 0
  · rw [h0, mul_zero]
  · rw [if_pos (hm.2 p h0).1, one_mul]

theorem gMap_uL {v : V} (b : ℕ) {m : IPath A → K} (hm : Closed v (b + 1) m) :
    gMap H hε (uL (T := T) (hε := hε) b) m = prod 2 (eta K A v) m := by
  rw [gMap_uL_seg H hε hμ b hm, mul_inv_cancel, Units.val_one, one_smul]

end QOU.HeckeTemperleyLieb.TLPathPresheaf
