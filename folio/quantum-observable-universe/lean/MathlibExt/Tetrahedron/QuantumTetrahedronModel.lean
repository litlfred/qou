import MathlibExt.Tetrahedron.QuantumTetrahedronSlots

/-!
# The tetrahedron equation of the quantum 3D R

`tetrahedron`: over every commutative ring with a unit `q`,

  `R₃₅₆ R₂₄₆ R₁₄₅ R₁₂₃ = R₁₂₃ R₁₄₅ R₂₄₆ R₃₅₆`

for the 3D R of Kuniba and Okado (slots `0..5` for `1..6`; the rightmost factor acts first).

**Proof.** The positive part of quantum `sl₄` acts by left multiplication on its ordered monomials.
Written out, this gives explicit operators on the free module on six occupation numbers, and the
relations of `System` are checked on basis vectors (`system`). The ordered monomial with occupation
numbers `n` sends the vacuum to the basis vector `|n⟩` (`first_vac`), so the map of the first order is
injective, and the equation follows from `System.two_chains`.

## Base ring (§7c)

Every commutative ring with a unit `q`; roots of unity included.

-- Ref: [kuniba-okado2012] eq. (2.40), Thm 2.3.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset

variable {K : Type*} [CommRing K] (q : Kˣ)

namespace Model

/-- The free module on `|n₁, …, n₆⟩`, in the order `α₁, α₁+α₂, α₁+α₂+α₃, α₂, α₂+α₃, α₃`. -/
abbrev G6 (K : Type*) [CommRing K] := (ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) →₀ K

variable (K) in
/-- A basis vector. -/
noncomputable def vec (n₁ n₂ n₃ n₄ n₅ n₆ : ℕ) : G6 K := Finsupp.single (n₁, n₂, n₃, n₄, n₅, n₆) 1

/-- The operator with prescribed values on the basis. -/
noncomputable def op (f : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → G6 K) : Module.End K (G6 K) :=
  Finsupp.linearCombination K fun n => f n.1 n.2.1 n.2.2.1 n.2.2.2.1 n.2.2.2.2.1 n.2.2.2.2.2

@[simp] theorem op_vec (f : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → G6 K) (n₁ n₂ n₃ n₄ n₅ n₆ : ℕ) :
    op f (vec K n₁ n₂ n₃ n₄ n₅ n₆) = f n₁ n₂ n₃ n₄ n₅ n₆ := by
  simp [op, vec, Finsupp.linearCombination_single]

theorem ext_vec {f g : Module.End K (G6 K)}
    (h : ∀ n₁ n₂ n₃ n₄ n₅ n₆, f (vec K n₁ n₂ n₃ n₄ n₅ n₆) = g (vec K n₁ n₂ n₃ n₄ n₅ n₆)) : f = g :=
  Finsupp.lhom_ext' fun n => LinearMap.ext_ring
    (h n.1 n.2.1 n.2.2.1 n.2.2.2.1 n.2.2.2.2.1 n.2.2.2.2.2)

/-- Left multiplication by the root vector of `α₁`. -/
noncomputable def a : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (-n₁) • vec K (n₁ + 1) n₂ n₃ n₄ n₅ n₆

/-- Left multiplication by the root vector of `α₁ + α₂`. -/
noncomputable def x : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (-n₁ - n₂) • vec K n₁ (n₂ + 1) n₃ n₄ n₅ n₆

/-- Left multiplication by the root vector of `α₁ + α₂ + α₃`. -/
noncomputable def e : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (-n₁ - n₂ - n₃) • vec K n₁ n₂ (n₃ + 1) n₄ n₅ n₆

/-- Left multiplication by the root vector of `α₂`. -/
noncomputable def b : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (n₁ - n₂ - n₄) • vec K n₁ n₂ n₃ (n₄ + 1) n₅ n₆
    + (pw q (-n₂) * br q n₁) • vec K (n₁ - 1) (n₂ + 1) n₃ n₄ n₅ n₆

/-- Left multiplication by the root vector of `α₂ + α₃`. -/
noncomputable def d : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (n₁ - n₃ - n₄ - n₅) • vec K n₁ n₂ n₃ n₄ (n₅ + 1) n₆
    + (pw q (-n₂ - n₃) * br q n₁) • vec K (n₁ - 1) n₂ (n₃ + 1) n₄ n₅ n₆
    + (pw q (n₁ - n₂ - n₃ - n₄) * br q n₂) • vec K n₁ (n₂ - 1) (n₃ + 1) (n₄ + 1) n₅ n₆

/-- Left multiplication by the root vector of `α₃`. -/
noncomputable def c : Module.End K (G6 K) := op fun n₁ n₂ n₃ n₄ n₅ n₆ =>
  pw q (n₂ - n₃ + n₄ - n₅ - n₆) • vec K n₁ n₂ n₃ n₄ n₅ (n₆ + 1)
    + (pw q (-n₃) * br q n₂) • vec K n₁ (n₂ - 1) (n₃ + 1) n₄ n₅ n₆
    + (pw q (n₂ - n₃ - n₅) * br q n₄) • vec K n₁ n₂ n₃ (n₄ - 1) (n₅ + 1) n₆

/-- Checks a relation on a basis vector: expand, merge the powers of `q`, compare. -/
macro "qcheck" : tactic => `(tactic| (
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    a, x, e, b, d, c, op_vec, map_add, map_smul, br_zero, mul_zero, zero_smul, add_zero, zero_add,
    smul_zero, Nat.add_sub_cancel]
  simp only [br, mul_sub, sub_mul, mul_one, one_mul, pw_mul, smul_add, smul_smul, sub_smul,
    smul_sub]
  push_cast
  ring_nf
  try module))

theorem axb : IsTriple q (a q) (x q) (b q) where
  xz := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by qcheck
  zy := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by rcases n₁ with _ | n₁ <;> qcheck
  yx := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by rcases n₁ with _ | n₁ <;> qcheck

theorem b_mul_d : b q * d q = pw q 1 • (d q * b q) := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
  rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem c_mul_b_zero (n₁ n₂ n₃ n₅ n₆ : ℕ) : (c q * b q) (vec K n₁ n₂ n₃ 0 n₅ n₆)
    = (pw q 1 • (b q * c q) + br q 1 • d q) (vec K n₁ n₂ n₃ 0 n₅ n₆) := by
  rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem c_mul_b_succ (n₁ n₂ n₃ n₄ n₅ n₆ : ℕ) : (c q * b q) (vec K n₁ n₂ n₃ (n₄ + 1) n₅ n₆)
    = (pw q 1 • (b q * c q) + br q 1 • d q) (vec K n₁ n₂ n₃ (n₄ + 1) n₅ n₆) := by
  rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem d_mul_c_zero (n₁ n₂ n₃ n₅ n₆ : ℕ) : (d q * c q) (vec K n₁ n₂ n₃ 0 n₅ n₆)
    = (pw q 1 • (c q * d q)) (vec K n₁ n₂ n₃ 0 n₅ n₆) := by
  rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem d_mul_c_succ (n₁ n₂ n₃ n₄ n₅ n₆ : ℕ) : (d q * c q) (vec K n₁ n₂ n₃ (n₄ + 1) n₅ n₆)
    = (pw q 1 • (c q * d q)) (vec K n₁ n₂ n₃ (n₄ + 1) n₅ n₆) := by
  rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem bdc : IsTriple q (b q) (d q) (c q) where
  xz := b_mul_d q
  zy := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₄ with _ | n₄
    · exact d_mul_c_zero q n₁ n₂ n₃ n₅ n₆
    · exact d_mul_c_succ q n₁ n₂ n₃ n₄ n₅ n₆
  yx := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₄ with _ | n₄
    · exact c_mul_b_zero q n₁ n₂ n₃ n₅ n₆
    · exact c_mul_b_succ q n₁ n₂ n₃ n₄ n₅ n₆

theorem xec : IsTriple q (x q) (e q) (c q) where
  xz := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by qcheck
  zy := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₂ with _ | n₂ <;> rcases n₄ with _ | n₄ <;> qcheck
  yx := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₂ with _ | n₂ <;> rcases n₄ with _ | n₄ <;> qcheck

theorem aed : IsTriple q (a q) (e q) (d q) where
  xz := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by qcheck
  zy := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck
  yx := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem ac : Commute (a q) (c q) := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
  rcases n₂ with _ | n₂ <;> rcases n₄ with _ | n₄ <;> qcheck

theorem eb : Commute (e q) (b q) := ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
  rcases n₁ with _ | n₁ <;> qcheck

theorem dx : pw q 1 • (d q * x q - x q * d q) = br q 1 • (b q * e q) :=
  ext_vec fun n₁ n₂ n₃ n₄ n₅ n₆ => by
    rcases n₁ with _ | n₁ <;> rcases n₂ with _ | n₂ <;> qcheck

theorem system : System q (a q) (x q) (e q) (b q) (d q) (c q) where
  axb := axb q
  bdc := bdc q
  xec := xec q
  aed := aed q
  ac := ac q
  eb := eb q
  dx := dx q

theorem npow_step {f : Module.End K (G6 K)} {v : ℕ → G6 K}
    (h : ∀ m : ℕ, f (v m) = pw q (-m) • v (m + 1)) (m : ℕ) : npow q f m (v 0) = v m := by
  have key : (f ^ m) (v 0) = pw q (-tri m) • v m := by
    induction m with
    | zero => simp [tri_zero, pw_zero]
    | succ m ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, h, smul_smul, pw_mul, tri_succ]
      congr 2
      ring
  rw [npow, LinearMap.smul_apply, key, smul_smul, pw_mul_cancel, one_smul]

/-- The ordered monomial sends the vacuum to the basis vector. -/
theorem first_vac (n : Fin 6 → ℕ) :
    wordVal q [(0, a q), (1, x q), (3, e q), (2, b q), (4, d q), (5, c q)] n (vec K 0 0 0 0 0 0)
      = vec K (n 0) (n 1) (n 3) (n 2) (n 4) (n 5) := by
  simp only [wordVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
    Module.End.mul_apply]
  rw [npow_step q (f := c q) (v := fun m => vec K 0 0 0 0 0 m) (fun m => by simp [c, br_zero]),
    npow_step q (f := d q) (v := fun m => vec K 0 0 0 0 m (n 5)) (fun m => by simp [d, br_zero]),
    npow_step q (f := b q) (v := fun m => vec K 0 0 0 m (n 4) (n 5))
      (fun m => by simp [b, br_zero]),
    npow_step q (f := e q) (v := fun m => vec K 0 0 m (n 2) (n 4) (n 5)) (fun m => by simp [e]),
    npow_step q (f := x q) (v := fun m => vec K 0 m (n 3) (n 2) (n 4) (n 5))
      (fun m => by simp [x]),
    npow_step q (f := a q) (v := fun m => vec K m (n 1) (n 3) (n 2) (n 4) (n 5))
      (fun m => by simp [a])]

theorem first_injective : Function.Injective
    (wordMap q [(0, a q), (1, x q), (3, e q), (2, b q), (4, d q), (5, c q)]) := by
  have hj : Function.Injective
      (fun n : Fin 6 → ℕ => (n 0, n 1, n 3, n 2, n 4, n 5)) := fun n m h => by
    simp only [Prod.mk.injEq] at h
    funext i
    fin_cases i <;> simp_all
  have hc : ∀ v : F6 K, wordMap q [(0, a q), (1, x q), (3, e q), (2, b q), (4, d q), (5, c q)] v
      (vec K 0 0 0 0 0 0) = Finsupp.lmapDomain K K
        (fun n : Fin 6 → ℕ => (n 0, n 1, n 3, n 2, n 4, n 5)) v := fun v => by
    suffices hs : (LinearMap.applyₗ (vec K 0 0 0 0 0 0)).comp
        (wordMap q [(0, a q), (1, x q), (3, e q), (2, b q), (4, d q), (5, c q)])
        = Finsupp.lmapDomain K K (fun n : Fin 6 → ℕ => (n 0, n 1, n 3, n 2, n 4, n 5)) from
      LinearMap.congr_fun hs v
    refine Finsupp.lhom_ext' fun n => LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, wordMap,
      Finsupp.linearCombination_single, one_smul, LinearMap.applyₗ_apply_apply, first_vac,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  intro v w h
  refine Finsupp.mapDomain_injective hj ?_
  have h' := LinearMap.congr_fun h (vec K 0 0 0 0 0 0)
  rwa [hc, hc] at h'

end Model

/-- **The tetrahedron equation of the quantum 3D R** (Kuniba–Okado (2.40)), over every commutative
ring with a unit `q`. -/
theorem tetrahedron (v : F6 K) :
    slotR q 2 4 5 (slotR q 1 3 5 (slotR q 0 3 4 (slotR q 0 1 2 v)))
      = slotR q 0 1 2 (slotR q 0 3 4 (slotR q 1 3 5 (slotR q 2 4 5 v))) :=
  Model.first_injective q ((Model.system q).two_chains v)

end MathlibExt.Tetrahedron.QuantumR
