import MathlibExt.Tetrahedron.QuantumThreeDR

/-!
# The 3D R on three of six slots, and the two chains of moves

`slotR q p r s` is the 3D R on the slots `p, r, s` of the free module on six occupation numbers.
A word is a list of pairs (slot, element of an algebra), and `wordMap` sends `|n⟩` to the ordered
product of the normalised powers. Two moves relate the maps of two words: exchanging neighbours
which commute changes nothing (`wordMap_swap`), and replacing `x, z, y` by `y, x y - q z, x` composes
the map with the 3D R on these slots (`wordMap_move`).

`System` lists relations of the six root vectors of the positive part of quantum `sl₄` in one convex
order. Two chains of four moves each lead from this order to the opposite one, and both end at the
same six elements, so

  `wordMap ∘ (R₁₂₃ R₁₄₅ R₂₄₆ R₃₅₆) = wordMap ∘ (R₃₅₆ R₂₄₆ R₁₄₅ R₁₂₃)`

for the map of the first order (`System.two_chains`).

## Base ring (§7c)

Every commutative ring with a unit `q`.

-- Ref: [kuniba-okado2012] eq. (2.40)
-- Ref: [kuniba-okado-yamada2013] Thm 5.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The free module on six occupation numbers. -/
abbrev F6 (K : Type*) [CommRing K] := (Fin 6 → ℕ) →₀ K

/-- New occupation numbers in the slots `p, r, s`. -/
def upd (n : Fin 6 → ℕ) (p r s : Fin 6) (i j k : ℕ) : Fin 6 → ℕ :=
  Function.update (Function.update (Function.update n p i) r j) s k

/-- **The 3D R on the slots `p, r, s`.** -/
noncomputable def slotR (p r s : Fin 6) : F6 K →ₗ[K] F6 K :=
  Finsupp.linearCombination K fun n =>
    lift (fun i j k => Finsupp.single (upd n p r s i j k) 1) (col q (n p) (n r) (n s))

variable {A : Type*} [Ring A] [Algebra K A]

/-- The normalised power `⟨m⟩ x^m`. -/
def npow (x : A) (m : ℕ) : A := pw q (tri m) • x ^ m

/-- The ordered product of a word at the occupation numbers `n`. -/
def wordVal (w : List (Fin 6 × A)) (n : Fin 6 → ℕ) : A := (w.map fun t => npow q t.2 (n t.1)).prod

/-- The map of a word. -/
noncomputable def wordMap (w : List (Fin 6 × A)) : F6 K →ₗ[K] A :=
  Finsupp.linearCombination K (wordVal q w)

variable {q}

theorem wordVal_congr {w : List (Fin 6 × A)} {n m : Fin 6 → ℕ} (h : ∀ t ∈ w, n t.1 = m t.1) :
    wordVal q w n = wordVal q w m := by
  rw [wordVal, wordVal, List.map_congr_left fun t ht => by rw [h t ht]]

theorem commute_npow {x y : A} (h : Commute x y) (m n : ℕ) :
    npow q x m * npow q y n = npow q y n * npow q x m := by
  simp only [npow, smul_mul_smul_comm, (h.pow_pow m n).eq, mul_comm (pw q (tri m))]

/-- Exchanging neighbours which commute. -/
theorem wordMap_swap (L M : List (Fin 6 × A)) (s t : Fin 6) {x y : A} (h : Commute x y) :
    wordMap q (L ++ (s, x) :: (t, y) :: M) = wordMap q (L ++ (t, y) :: (s, x) :: M) := by
  rw [wordMap, wordMap]
  congr 1
  funext n
  simp only [wordVal, List.map_append, List.map_cons, List.prod_append, List.prod_cons]
  rw [← mul_assoc (npow q x _), commute_npow h, mul_assoc (npow q y _)]

/-- Replacing `x, z, y` by `y, x y - q z, x`. -/
theorem wordMap_move (L M : List (Fin 6 × A)) {p r s : Fin 6} (hpr : p ≠ r) (hps : p ≠ s)
    (hrs : r ≠ s) (hL : ∀ t ∈ L ++ M, t.1 ≠ p ∧ t.1 ≠ r ∧ t.1 ≠ s) {x z y z' : A}
    (h : IsTriple q x z y) (hz : z' = x * y - pw q 1 • z) :
    wordMap q (L ++ (s, y) :: (r, z') :: (p, x) :: M)
      = (wordMap q (L ++ (p, x) :: (r, z) :: (s, y) :: M)).comp (slotR q p r s) := by
  subst hz
  refine Finsupp.lhom_ext' fun n => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, slotR, wordMap,
    Finsupp.linearCombination_single, one_smul]
  have hup : ∀ i j k, ∀ t ∈ L ++ M, upd n p r s i j k t.1 = n t.1 := fun i j k t ht => by
    obtain ⟨h1, h2, h3⟩ := hL t ht
    rw [upd, Function.update_of_ne h3, Function.update_of_ne h2, Function.update_of_ne h1]
  have e : (Finsupp.linearCombination K
        (wordVal q (L ++ (p, x) :: (r, z) :: (s, y) :: M))).comp
        (lift fun i j k => Finsupp.single (upd n p r s i j k) 1)
      = ((LinearMap.mulLeft K (wordVal q L n)).comp (LinearMap.mulRight K (wordVal q M n))).comp
        (lift (mon q x z y)) := by
    refine ext_ket fun i j k => ?_
    have h1 : wordVal q L (upd n p r s i j k) = wordVal q L n :=
      wordVal_congr fun t ht => hup i j k t (List.mem_append_left _ ht)
    have h2 : wordVal q M (upd n p r s i j k) = wordVal q M n :=
      wordVal_congr fun t ht => hup i j k t (List.mem_append_right _ ht)
    have u1 : upd n p r s i j k p = i := by
      rw [upd, Function.update_of_ne hps, Function.update_of_ne hpr, Function.update_self]
    have u2 : upd n p r s i j k r = j := by
      rw [upd, Function.update_of_ne hrs, Function.update_self]
    have u3 : upd n p r s i j k s = k := by rw [upd, Function.update_self]
    simp only [wordVal] at h1 h2
    simp only [LinearMap.comp_apply, lift_ket, Finsupp.linearCombination_single, one_smul, wordVal,
      List.map_append, List.map_cons, List.prod_append, List.prod_cons, h1, h2, u1, u2, u3,
      LinearMap.mulLeft_apply, LinearMap.mulRight_apply, mon]
    simp only [npow, smul_mul_assoc, mul_smul_comm, smul_smul, pw_mul, mul_assoc]
    congr 2
    ring
  have e' := LinearMap.congr_fun e (col q (n p) (n r) (n s))
  simp only [LinearMap.comp_apply] at e'
  rw [e', ← transition h]
  simp only [wordVal, List.map_append, List.map_cons, List.prod_append, List.prod_cons,
    LinearMap.mulLeft_apply, LinearMap.mulRight_apply, npow, smul_mul_assoc, mul_smul_comm,
    smul_smul, pw_mul, mul_assoc]

/-- `wordMap_move` on a vector, with the words written out. -/
theorem wordMap_move_apply {w w' : List (Fin 6 × A)} (L M : List (Fin 6 × A)) {p r s : Fin 6}
    {x z y z' : A} (h : IsTriple q x z y) (hz : z' = x * y - pw q 1 • z)
    (hw : w = L ++ (p, x) :: (r, z) :: (s, y) :: M)
    (hw' : w' = L ++ (s, y) :: (r, z') :: (p, x) :: M)
    (hd : p ≠ r ∧ p ≠ s ∧ r ≠ s) (hL : ∀ t ∈ L ++ M, t.1 ≠ p ∧ t.1 ≠ r ∧ t.1 ≠ s) (v : F6 K) :
    wordMap q w' v = wordMap q w (slotR q p r s v) := by
  subst hw hw'
  rw [wordMap_move L M hd.1 hd.2.1 hd.2.2 hL h hz, LinearMap.comp_apply]

/-- `wordMap_swap` with the words written out. -/
theorem wordMap_swap_apply {w w' : List (Fin 6 × A)} (L M : List (Fin 6 × A)) (s t : Fin 6) {x y : A}
    (h : Commute x y) (hw : w = L ++ (s, x) :: (t, y) :: M)
    (hw' : w' = L ++ (t, y) :: (s, x) :: M) (v : F6 K) : wordMap q w' v = wordMap q w v := by
  subst hw hw'
  rw [wordMap_swap L M s t h]

variable (q) in
/-- Relations of the root vectors `a = α₁, x = α₁+α₂, e = α₁+α₂+α₃, b = α₂, d = α₂+α₃, c = α₃` of
the positive part of quantum `sl₄`, for the convex order in which they are listed. -/
structure System (a x e b d c : A) : Prop where
  axb : IsTriple q a x b
  bdc : IsTriple q b d c
  xec : IsTriple q x e c
  aed : IsTriple q a e d
  ac : Commute a c
  eb : Commute e b
  dx : pw q 1 • (d * x - x * d) = br q 1 • (b * e)

namespace System

variable {a x e b d c : A} (h : System q a x e b d c)
include h

/-- `x' = a b - q x` commutes with `d`. -/
theorem commute_x'_d : Commute (a * b - pw q 1 • x) d := by
  have h1 : a * b * d = pw q 1 • (a * d * b) := by
    rw [mul_assoc, h.bdc.xz, mul_smul_comm, mul_assoc]
  have h2 : d * (a * b) = pw q 1 • (a * d * b) + br q 1 • (b * e) := by
    rw [← mul_assoc, h.aed.yx, add_mul, smul_mul_assoc, smul_mul_assoc, h.eb.eq]
  rw [Commute, SemiconjBy, sub_mul, mul_sub, h1, h2, ← h.dx, smul_mul_assoc, mul_smul_comm]
  module

/-- `x` commutes with `d' = b c - q d`. -/
theorem commute_x_d' : Commute x (b * c - pw q 1 • d) := by
  have h1 : x * (b * c) = pw q 1 • (b * x * c) := by
    rw [← mul_assoc, h.axb.zy, smul_mul_assoc]
  have h2 : b * c * x = pw q 1 • (b * x * c) + br q 1 • (b * e) := by
    rw [mul_assoc, h.xec.yx, mul_add, mul_smul_comm, mul_smul_comm, mul_assoc]
  rw [Commute, SemiconjBy, mul_sub, sub_mul, h1, h2, ← h.dx, smul_mul_assoc, mul_smul_comm]
  module

/-- The triple of `x' = a b - q x`, `e' = a d - q e` and `c`. -/
theorem triple_x' : IsTriple q (a * b - pw q 1 • x) (a * d - pw q 1 • e) c where
  xz := by
    have h1 : (a * b - pw q 1 • x) * a = pw q 1 • (a * (a * b - pw q 1 • x)) := h.axb.reverse.zy
    have h2 : (a * b - pw q 1 • x) * e = pw q 1 • (e * (a * b - pw q 1 • x)) := by
      rw [sub_mul, mul_sub, mul_assoc, ← h.eb.eq, ← mul_assoc, h.aed.xz, smul_mul_assoc,
        smul_mul_assoc, h.xec.xz, mul_smul_comm, mul_assoc]
      module
    rw [mul_sub, ← mul_assoc, h1, smul_mul_assoc, mul_assoc a, h.commute_x'_d.eq, mul_smul_comm, h2,
      sub_mul, ← mul_assoc, smul_mul_assoc]
    module
  zy := by
    rw [sub_mul, mul_sub, mul_assoc, h.bdc.zy, mul_smul_comm, ← mul_assoc a, h.ac.eq, mul_assoc c,
      smul_mul_assoc, h.xec.zy, mul_smul_comm]
    module
  yx := by
    rw [mul_sub, ← mul_assoc, ← h.ac.eq, mul_assoc a, h.bdc.yx, mul_smul_comm, h.xec.yx, sub_mul,
      mul_add, mul_smul_comm, mul_smul_comm, smul_mul_assoc, mul_assoc a b c]
    module

/-- The triple of `a`, `e₁ = x c - q e` and `d' = b c - q d`. -/
theorem triple_d' : IsTriple q a (x * c - pw q 1 • e) (b * c - pw q 1 • d) where
  xz := by
    rw [mul_sub, sub_mul, ← mul_assoc, h.axb.xz, mul_smul_comm, h.aed.xz, smul_mul_assoc,
      smul_mul_assoc, mul_assoc x a c, h.ac.eq, mul_assoc x c a]
    module
  zy := by
    have h1 : c * (b * c - pw q 1 • d) = pw q 1 • ((b * c - pw q 1 • d) * c) := h.bdc.reverse.xz
    have h2 : e * (b * c - pw q 1 • d) = pw q 1 • ((b * c - pw q 1 • d) * e) := by
      rw [sub_mul, mul_sub, ← mul_assoc, h.eb.eq, mul_assoc, h.xec.zy, mul_smul_comm, mul_smul_comm,
        h.aed.zy, smul_mul_assoc, mul_assoc b c e]
      module
    rw [sub_mul, mul_assoc, h1, mul_smul_comm, ← mul_assoc, h.commute_x_d'.eq, smul_mul_assoc, h2,
      mul_sub, mul_assoc, mul_smul_comm]
    module
  yx := by
    rw [sub_mul, mul_assoc, ← h.ac.eq, ← mul_assoc, h.axb.yx, smul_mul_assoc, h.aed.yx, mul_sub,
      add_mul, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_assoc a b c]
    module

omit h in
/-- The two last root vectors of height three agree. -/
theorem e_eq : a * (b * c - pw q 1 • d) - pw q 1 • (x * c - pw q 1 • e)
    = (a * b - pw q 1 • x) * c - pw q 1 • (a * d - pw q 1 • e) := by
  rw [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
  module

/-- `b` commutes with the last root vector of height three. -/
theorem commute_b_e : Commute b ((a * b - pw q 1 • x) * c - pw q 1 • (a * d - pw q 1 • e)) := by
  have h1 : b * (a * b * c) = pw q 1 • (a * b * b * c) + br q 1 • (x * b * c) := by
    rw [← mul_assoc, ← mul_assoc, h.axb.yx, add_mul, add_mul]
    simp only [smul_mul_assoc]
  have h2 : b * (x * c) = pw q (-1) • (x * b * c) := by
    rw [← mul_assoc, h.axb.y_mul_z, smul_mul_assoc]
  have h3 : b * (a * d) = pw q 1 • (a * b * d) + br q 1 • (x * d) := by
    rw [← mul_assoc, h.axb.yx, add_mul]
    simp only [smul_mul_assoc]
  have h4 : a * b * c * b = pw q 1 • (a * b * b * c) + br q 1 • (a * b * d) := by
    rw [mul_assoc, h.bdc.yx, mul_add, mul_smul_comm, mul_smul_comm]
    simp only [mul_assoc]
  have h5 : x * c * b = pw q 1 • (x * b * c) + br q 1 • (x * d) := by
    rw [mul_assoc, h.bdc.yx, mul_add, mul_smul_comm, mul_smul_comm, mul_assoc]
  have h6 : a * d * b = pw q (-1) • (a * b * d) := by
    rw [mul_assoc, h.bdc.z_mul_x, mul_smul_comm, mul_assoc]
  have k : pw q 1 * pw q (-1) = 1 := pw_mul_cancel q 1
  have k2 : pw q 1 * pw q (-1) * pw q 1 = pw q 1 := by rw [k, one_mul]
  rw [Commute, SemiconjBy]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_sub]
  rw [h1, h2, h3, h4, h5, h6, h.eb.eq]
  simp only [smul_add, smul_smul, k, br_one]
  module

end System

attribute [local irreducible] wordMap slotR

/-- The first chain of moves, from the order `a, x, e, b, d, c` to the opposite one. -/
theorem chain_one {a x e b d c x' d' e' f : A} (h : System q a x e b d c)
    (hx : x' = a * b - pw q 1 • x) (he : e' = a * d - pw q 1 • e) (hf : f = x' * c - pw q 1 • e')
    (hd : d' = b * c - pw q 1 • d) (v : F6 K) :
    wordMap q [(5, c), (4, d'), (3, f), (2, b), (1, x'), (0, a)] v
      = wordMap q [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]
          (slotR q 0 1 2 (slotR q 0 3 4 (slotR q 1 3 5 (slotR q 2 4 5 v)))) := by
  have t : IsTriple q x' e' c := by subst hx he; exact h.triple_x'
  have k1 : Commute x' d := by subst hx; exact h.commute_x'_d
  have k2 : Commute b f := by subst hf hx he; exact h.commute_b_e
  refine (wordMap_swap_apply (w := [(5, c), (4, d'), (2, b), (3, f), (1, x'), (0, a)]) [(5, c),
    (4, d')] [(1, x'), (0, a)] 2 3 k2 rfl rfl _).trans ?_
  refine (wordMap_move_apply (w := [(2, b), (4, d), (5, c), (3, f), (1, x'), (0, a)]) (p := 2) (r
    := 4) (s := 5) [] [(3, f), (1, x'), (0, a)] h.bdc hd rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_move_apply (w := [(2, b), (4, d), (1, x'), (3, e'), (5, c), (0, a)]) (p := 1) (r
    := 3) (s := 5) [(2, b), (4, d)] [(0, a)] t hf rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_swap_apply (w := [(2, b), (4, d), (1, x'), (3, e'), (0, a), (5, c)]) [(2, b),
    (4, d), (1, x'), (3, e')] [] 0 5 h.ac rfl rfl _).trans ?_
  refine (wordMap_swap_apply (w := [(2, b), (1, x'), (4, d), (3, e'), (0, a), (5, c)]) [(2, b)]
    [(3, e'), (0, a), (5, c)] 1 4 k1 rfl rfl _).trans ?_
  refine (wordMap_move_apply (w := [(2, b), (1, x'), (0, a), (3, e), (4, d), (5, c)]) (p := 0) (r
    := 3) (s := 4) [(2, b), (1, x')] [(5, c)] h.aed he rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_move_apply (w := [(0, a), (1, x), (2, b), (3, e), (4, d), (5, c)]) (p := 0) (r
    := 1) (s := 2) [] [(3, e), (4, d), (5, c)] h.axb hx rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_swap_apply (w := [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]) [(0, a), (1,
    x)] [(4, d), (5, c)] 3 2 h.eb rfl rfl _).trans ?_
  rfl

/-- The second chain of moves, between the same two orders. -/
theorem chain_two {a x e b d c x' d' e₁ f : A} (h : System q a x e b d c)
    (hx : x' = a * b - pw q 1 • x) (he : e₁ = x * c - pw q 1 • e) (hf : f = a * d' - pw q 1 • e₁)
    (hd : d' = b * c - pw q 1 • d) (v : F6 K) :
    wordMap q [(5, c), (4, d'), (3, f), (2, b), (1, x'), (0, a)] v
      = wordMap q [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]
          (slotR q 2 4 5 (slotR q 1 3 5 (slotR q 0 3 4 (slotR q 0 1 2 v)))) := by
  have t : IsTriple q a e₁ d' := by subst hd he; exact h.triple_d'
  have k1 : Commute x d' := by subst hd; exact h.commute_x_d'
  refine (wordMap_move_apply (w := [(5, c), (4, d'), (3, f), (0, a), (1, x), (2, b)]) (p := 0) (r
    := 1) (s := 2) [(5, c), (4, d'), (3, f)] [] h.axb hx rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_move_apply (w := [(5, c), (0, a), (3, e₁), (4, d'), (1, x), (2, b)]) (p := 0) (r
    := 3) (s := 4) [(5, c)] [(1, x), (2, b)] t hf rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_swap_apply (w := [(5, c), (0, a), (3, e₁), (1, x), (4, d'), (2, b)]) [(5, c),
    (0, a), (3, e₁)] [(2, b)] 1 4 k1 rfl rfl _).trans ?_
  refine (wordMap_swap_apply (w := [(0, a), (5, c), (3, e₁), (1, x), (4, d'), (2, b)]) [] [(3,
    e₁), (1, x), (4, d'), (2, b)] 0 5 h.ac rfl rfl _).trans ?_
  refine (wordMap_move_apply (w := [(0, a), (1, x), (3, e), (5, c), (4, d'), (2, b)]) (p := 1) (r
    := 3) (s := 5) [(0, a)] [(4, d'), (2, b)] h.xec he rfl rfl (by decide) (by simp) _).trans ?_
  refine (wordMap_move_apply (w := [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]) (p := 2) (r
    := 4) (s := 5) [(0, a), (1, x), (3, e)] [] h.bdc hd rfl rfl (by decide) (by simp) _).trans ?_
  rfl

/-- **The two chains of moves have the same end.** -/
theorem System.two_chains {a x e b d c : A} (h : System q a x e b d c) (v : F6 K) :
    wordMap q [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]
        (slotR q 2 4 5 (slotR q 1 3 5 (slotR q 0 3 4 (slotR q 0 1 2 v))))
      = wordMap q [(0, a), (1, x), (3, e), (2, b), (4, d), (5, c)]
        (slotR q 0 1 2 (slotR q 0 3 4 (slotR q 1 3 5 (slotR q 2 4 5 v)))) := by
  rw [← chain_two h rfl rfl System.e_eq.symm rfl v, ← chain_one h rfl rfl rfl rfl v]

end MathlibExt.Tetrahedron.QuantumR
