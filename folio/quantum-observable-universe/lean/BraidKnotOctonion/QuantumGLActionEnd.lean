/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.TensorEmbeddingGLEnd
import BraidKnotOctonion.QuantumGLAction

/-!
# The `U_q(gl_d)` operators on `V^{⊗n}` as operators, and their commutation with `Ř`

The operator form of `QuantumGLAction`, over any commutative ring with `q · qi = 1`, with no
coordinate matrices. `V^{⊗n}` is the free module on words `Fin n → Fin d`.

* `siteOpE u v w`: the iterated coproduct `Δ⁽ⁿ⁾(X) = Σ_s 1^{⊗s} ⊗ X ⊗ w^{⊗(n−s−1)}` of the
  letter move `X : e_u ↦ e_v`, defined on the word basis.
* `raiseE i j = Δ⁽ⁿ⁾(E_i)`, `lowerE i j = Δ⁽ⁿ⁾(F_i)` (`j = i + 1`, tail weight `κ_i`), and the
  product-weight diagonals `cartanE c` (the Cartan `K_j` among them).

## Main results

* `rP_commute_delta2`: on `V ⊗ V`, Jimbo's `Ř` commutes with `Δ(E_i)` and `Δ(F_i)`.
* `braidAtE_commute_siteOpE`: at adjacent sites the `n`-site statement follows from the
  two-site one. The proof reads both sides through the two-site embedding `emb2` at each basis
  word: the terms at the two sites give `Δ(X)` on the pair, and every other term gives a
  symmetric diagonal weight on the pair, which `Ř` also commutes with.
* `strandBraidE_commute_raiseE`, `strandBraidE_commute_lowerE`,
  `strandBraidE_commute_cartanE`: the strand braidings commute with `E_i`, `F_i`, `K`.
* `toMatrix'_raiseE`, `toMatrix'_lowerE`, `toMatrix'_cartanE`: in the word basis these are
  `raiseOp`, `lowerOp`, `cartan` of `QuantumGLAction`, the bridge for coordinate consumers.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.SchurWeyl.QuantumGLEnd

open QOU.IwahoriHecke.TensorEmbedGLEnd

variable {R : Type*} [CommRing R] {d : ℕ} (q qi : R)

/-- Jimbo's `Ř` on `V ⊗ V`. -/
noncomputable def rP : Module.End R (Fin d × Fin d → R) :=
  (Pi.basisFun R _).constr R fun t => rVal q qi t.1 t.2 t t.swap

theorem rP_δ (t : Fin d × Fin d) : rP q qi (δ t) = rVal q qi t.1 t.2 t t.swap := by
  rw [rP, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

/-- `Δ(X) = X ⊗ w + 1 ⊗ X` for the letter move `X : e_u ↦ e_v`, on `V ⊗ V`. -/
noncomputable def delta2 (u v : Fin d) (w : Fin d → R) : Module.End R (Fin d × Fin d → R) :=
  (Pi.basisFun R _).constr R fun t =>
    (if t.1 = u then w t.2 • δ (v, t.2) else 0) + (if t.2 = u then δ (t.1, v) else 0)

theorem delta2_δ (u v : Fin d) (w : Fin d → R) (t : Fin d × Fin d) :
    delta2 u v w (δ t) =
      (if t.1 = u then w t.2 • δ (v, t.2) else 0) + (if t.2 = u then δ (t.1, v) else 0) := by
  rw [delta2, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

/-- The tail weight `κ_i` of `E_i`, `F_i`: `q` on `e_j`, `qi` on `e_i`, `1` elsewhere. -/
def kap (i j : Fin d) (x : Fin d) : R := if x = j then q else if x = i then qi else 1

set_option maxHeartbeats 4000000 in
theorem rP_commute_delta2 (hqi : q * qi = 1) {i j u v : Fin d} (hij : (j : ℕ) = i + 1)
    (huv : (u = i ∧ v = j) ∨ (u = j ∧ v = i)) :
    rP q qi * delta2 u v (kap q qi i j) = delta2 u v (kap q qi i j) * rP q qi := by
  have hadj : ∀ x : Fin d, ¬ (i < x ∧ x < j) := fun x hx => by
    rw [Fin.lt_iff_val_lt_val, Fin.lt_iff_val_lt_val] at hx; omega
  have tri : ∀ x : Fin d, x = i ∨ x = j ∨ x < i ∨ j < x := fun x => by
    rcases lt_trichotomy x i with h | h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inl h
    · rcases lt_trichotomy x j with h' | h' | h'
      · exact absurd ⟨h, h'⟩ (hadj x)
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr (Or.inr h'))
  apply ext_δ
  rintro ⟨y1, y2⟩
  simp only [Module.End.mul_apply]
  rcases huv with ⟨hu, hv⟩ | ⟨hu, hv⟩ <;> rw [hu, hv] <;>
  rcases tri y1 with h1 | h1 | h1 | h1 <;> rcases tri y2 with h2 | h2 | h2 | h2 <;>
  rcases lt_trichotomy y1 y2 with h12 | h12 | h12 <;>
  (try (exfalso; fin_omega)) <;> (try rw [h1]) <;> (try rw [h2]) <;> (try rw [h12]) <;>
  simp (disch := fin_omega) only [rP_δ, rVal, if_pos, if_neg, Prod.swap_prod_mk, map_add,
    map_smul, map_zero, delta2_δ, kap, if_true, if_false, ite_true, ite_false] <;>
  simp (disch := fin_omega) only [rP_δ, rVal, if_pos, if_neg, Prod.swap_prod_mk, map_add,
    map_smul, map_zero, smul_add, smul_zero, add_zero, zero_add, smul_smul, if_true, if_false,
    ite_true, ite_false] <;>
  (try match_scalars) <;>
  first
  | rfl
  | ring1
  | linear_combination hqi
  | linear_combination -hqi

/-- A diagonal operator `δ_t ↦ g t • δ_t` on `V ⊗ V`. -/
noncomputable def diag2 (g : Fin d × Fin d → R) : Module.End R (Fin d × Fin d → R) :=
  (Pi.basisFun R _).constr R fun t => g t • δ t

theorem diag2_δ (g : Fin d × Fin d → R) (t : Fin d × Fin d) : diag2 g (δ t) = g t • δ t := by
  rw [diag2, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis, Pi.basisFun_apply]

/-- `Ř` commutes with every symmetric diagonal, since it only exchanges the two letters. -/
theorem rP_commute_diag2 (g : Fin d × Fin d → R) (hg : ∀ x y, g (x, y) = g (y, x)) :
    rP q qi * diag2 g = diag2 g * rP q qi := by
  apply ext_δ
  rintro ⟨x, y⟩
  simp only [Module.End.mul_apply, diag2_δ, map_smul, rP_δ, rVal, Prod.swap_prod_mk]
  split_ifs <;> simp only [map_add, map_smul, diag2_δ, smul_add, smul_smul, hg y x, mul_comm]

section Sites

variable {n : ℕ}

/-- The letter move `e_u ↦ e_v` at site `s` of `V^{⊗n}`, with the weight `w` on every later
site: one term of the iterated coproduct. -/
noncomputable def siteTermE (u v : Fin d) (w : Fin d → R) (s : Fin n) :
    Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun b =>
    if b s = u then (∏ k ∈ Finset.Ioi s, w (b k)) • δ (Function.update b s v) else 0

theorem siteTermE_δ (u v : Fin d) (w : Fin d → R) (s : Fin n) (b : Fin n → Fin d) :
    siteTermE u v w s (δ b) =
      if b s = u then (∏ k ∈ Finset.Ioi s, w (b k)) • δ (Function.update b s v) else 0 := by
  rw [siteTermE, show (δ b : _ → R) = Pi.basisFun R _ b from (Pi.basisFun_apply R _ b).symm,
    Module.Basis.constr_basis]

/-- **The iterated coproduct** `Δ⁽ⁿ⁾(X) = Σ_s 1^{⊗s} ⊗ X ⊗ w^{⊗(n−s−1)}` of the letter move
`X : e_u ↦ e_v`, as an operator. -/
noncomputable def siteOpE (u v : Fin d) (w : Fin d → R) : Module.End R ((Fin n → Fin d) → R) :=
  ∑ s, siteTermE u v w s

/-- `b` with the pair `t` written at sites `i`, `j`. -/
def put2 (b : Fin n → Fin d) (i j : Fin n) (t : Fin d × Fin d) : Fin n → Fin d :=
  Function.update (Function.update b i t.1) j t.2

/-- The two-site embedding at `b`: `δ_t ↦ δ_{put2 b t}`. -/
noncomputable def emb2 (b : Fin n → Fin d) (i j : Fin n) :
    (Fin d × Fin d → R) →ₗ[R] ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun t => δ (put2 b i j t)

theorem emb2_δ (b : Fin n → Fin d) (i j : Fin n) (t : Fin d × Fin d) :
    emb2 (R := R) b i j (δ t) = δ (put2 b i j t) := by
  rw [emb2, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

variable {i j : Fin n}

theorem put2_i (hij : i ≠ j) (b : Fin n → Fin d) (t) : put2 b i j t i = t.1 := by
  simp [put2, hij]

theorem put2_j (b : Fin n → Fin d) (t) : put2 b i j t j = t.2 := by
  simp [put2]

theorem put2_of_ne {k : Fin n} (hki : k ≠ i) (hkj : k ≠ j) (b : Fin n → Fin d) (t) :
    put2 b i j t k = b k := by
  simp [put2, hki, hkj]

theorem put2_self (b : Fin n → Fin d) : put2 b i j (b i, b j) = b := by
  simp [put2]

theorem put2_swap (hij : i ≠ j) (b : Fin n → Fin d) (t : Fin d × Fin d) :
    put2 b i j t ∘ Equiv.swap i j = put2 b i j t.swap := by
  funext x
  simp only [Function.comp_apply, Equiv.swap_apply_def, put2, Function.update_apply,
    Prod.fst_swap, Prod.snd_swap]
  split_ifs <;> subst_vars <;> simp_all

theorem update_put2 {s : Fin n} (hsi : s ≠ i) (hsj : s ≠ j) (b : Fin n → Fin d) (x : Fin d) (t) :
    Function.update (put2 b i j t) s x = put2 (Function.update b s x) i j t := by
  simp only [put2]
  rw [Function.update_comm (Ne.symm hsj), Function.update_comm (Ne.symm hsi)]

theorem update_put2_i (hij : i ≠ j) (b : Fin n → Fin d) (x : Fin d) (t : Fin d × Fin d) :
    Function.update (put2 b i j t) i x = put2 b i j (x, t.2) := by
  simp only [put2]
  rw [Function.update_comm hij, Function.update_idem, Function.update_comm (Ne.symm hij)]

theorem update_put2_j (b : Fin n → Fin d) (x : Fin d) (t : Fin d × Fin d) :
    Function.update (put2 b i j t) j x = put2 b i j (t.1, x) := by
  simp only [put2, Function.update_idem]

theorem prod_put2 (hij : i ≠ j) (w : Fin d → R) (S : Finset (Fin n)) (b : Fin n → Fin d)
    (t : Fin d × Fin d) :
    ∏ k ∈ S, w (put2 b i j t k) = (∏ k ∈ (S.erase i).erase j, w (b k)) *
      ((if i ∈ S then w t.1 else 1) * (if j ∈ S then w t.2 else 1)) := by
  have hrest : ∏ k ∈ (S.erase i).erase j, w (put2 b i j t k)
      = ∏ k ∈ (S.erase i).erase j, w (b k) := by
    refine Finset.prod_congr rfl fun k hk => ?_
    simp only [Finset.mem_erase] at hk
    rw [put2_of_ne hk.2.1 hk.1]
  have hjS : j ∈ S.erase i ↔ j ∈ S := by simp [Finset.mem_erase, Ne.symm hij]
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S
  · rw [← Finset.mul_prod_erase S _ hi, ← Finset.mul_prod_erase (S.erase i) _ (hjS.mpr hj),
      hrest, put2_i hij, put2_j]
    simp only [hi, hj, if_true]; ring
  · have hj' : j ∉ S.erase i := mt hjS.mp hj
    rw [← Finset.mul_prod_erase S _ hi, put2_i hij]
    rw [Finset.erase_eq_of_notMem hj'] at hrest ⊢
    rw [hrest]
    simp only [hi, hj, if_true, if_false]; ring
  · have hj' : j ∈ S.erase i := hjS.mpr hj
    rw [Finset.erase_eq_of_notMem hi] at hrest hj' ⊢
    rw [← Finset.mul_prod_erase S _ hj', hrest, put2_j]
    simp only [hi, hj', if_true, if_false]; ring
  · rw [Finset.erase_eq_of_notMem hi] at hrest hjS ⊢
    rw [Finset.erase_eq_of_notMem hj] at hrest ⊢
    simp only [hi, hj, if_false, mul_one]
    exact hrest

theorem braidAtE_comp_emb2 (hij : i ≠ j) (b : Fin n → Fin d) :
    braidAtE (d := d) q qi i j ∘ₗ emb2 b i j = emb2 b i j ∘ₗ rP q qi := by
  refine (Pi.basisFun R _).ext fun t => ?_
  simp only [Pi.basisFun_apply, LinearMap.comp_apply]
  rw [emb2_δ, braidAtE_δ, put2_i hij, put2_j, put2_swap hij, show (Pi.single t 1 : _ → R) = δ t
    from rfl, rP_δ]
  unfold rVal
  split_ifs <;> simp only [map_add, map_smul, emb2_δ]

/-- **A term away from the pair.** At a site `s ∉ {i, j}`, the move acts on the two-site
embedding at `b` through the embedding at the moved word, after a diagonal weight on the
pair that records which of `i`, `j` lie after `s`. -/
theorem siteTermE_comp_emb2 (hij : i ≠ j) {s : Fin n} (hsi : s ≠ i) (hsj : s ≠ j)
    (u v : Fin d) (w : Fin d → R) (b : Fin n → Fin d) :
    siteTermE u v w s ∘ₗ emb2 b i j =
      if b s = u then
        (∏ k ∈ ((Finset.Ioi s).erase i).erase j, w (b k)) •
          (emb2 (Function.update b s v) i j ∘ₗ
            diag2 fun t => (if i ∈ Finset.Ioi s then w t.1 else 1) *
              (if j ∈ Finset.Ioi s then w t.2 else 1))
      else 0 := by
  refine (Pi.basisFun R _).ext fun t => ?_
  simp only [Pi.basisFun_apply, LinearMap.comp_apply]
  rw [show (Pi.single t 1 : _ → R) = δ t from rfl, emb2_δ, siteTermE_δ, put2_of_ne hsi hsj]
  by_cases hb : b s = u
  · simp only [hb, if_true]
    rw [LinearMap.smul_apply, LinearMap.comp_apply, diag2_δ, map_smul, emb2_δ, smul_smul,
      prod_put2 hij, update_put2 hsi hsj]
  · simp [hb]

/-- **The pair terms.** At adjacent sites `j = i + 1`, the terms at `i` and `j` act on the
two-site embedding at `b` as `Δ(X)` on the pair, times the weight of the sites after `j`. -/
theorem siteTermE_pair_comp_emb2 (hij : (j : ℕ) = i + 1) (u v : Fin d) (w : Fin d → R)
    (b : Fin n → Fin d) :
    (siteTermE u v w i + siteTermE u v w j) ∘ₗ emb2 b i j =
      (∏ k ∈ Finset.Ioi j, w (b k)) • (emb2 b i j ∘ₗ delta2 u v w) := by
  have hne : i ≠ j := fun h => by rw [h] at hij; omega
  have hIoi : (Finset.Ioi i).erase j = Finset.Ioi j := by
    ext k
    rw [Finset.mem_erase, Finset.mem_Ioi, Finset.mem_Ioi, Fin.lt_iff_val_lt_val,
      Fin.lt_iff_val_lt_val, ne_eq, Fin.ext_iff]
    omega
  have hiI : i ∉ Finset.Ioi i := by simp
  have hjI : j ∈ Finset.Ioi i := Finset.mem_Ioi.mpr (Fin.lt_iff_val_lt_val.mpr (by omega))
  have hiJ : i ∉ Finset.Ioi j := fun h => by
    have := Fin.lt_iff_val_lt_val.mp (Finset.mem_Ioi.mp h); omega
  have hjJ : j ∉ Finset.Ioi j := by simp
  refine (Pi.basisFun R _).ext fun t => ?_
  simp only [Pi.basisFun_apply, LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply]
  rw [show (Pi.single t 1 : _ → R) = δ t from rfl, emb2_δ, siteTermE_δ, siteTermE_δ, delta2_δ,
    put2_i hne, put2_j, prod_put2 hne, prod_put2 hne, update_put2_i hne, update_put2_j,
    Finset.erase_eq_of_notMem hiI, hIoi, Finset.erase_eq_of_notMem hiJ,
    Finset.erase_eq_of_notMem hjJ]
  simp only [hiI, hjI, hiJ, hjJ, if_true, if_false, one_mul, mul_one]
  split_ifs <;> simp only [map_add, map_smul, map_zero, emb2_δ, smul_add, smul_zero, add_zero,
    zero_add, smul_smul, mul_comm]

/-- **`Ř` at adjacent sites commutes with the iterated coproduct** of a letter move `X`,
whenever the two-site `Ř` commutes with `Δ(X) = X ⊗ w + 1 ⊗ X`. -/
theorem braidAtE_commute_siteOpE (hij : (j : ℕ) = i + 1) (u v : Fin d) (w : Fin d → R)
    (hD : rP q qi * delta2 u v w = delta2 u v w * rP q qi) :
    braidAtE (d := d) q qi i j * siteOpE u v w = siteOpE u v w * braidAtE q qi i j := by
  have hne : i ≠ j := fun h => by rw [h] at hij; omega
  have hR : ∀ b x, braidAtE (d := d) q qi i j (emb2 b i j x) = emb2 b i j (rP q qi x) :=
    fun b x => LinearMap.congr_fun (braidAtE_comp_emb2 q qi hne b) x
  apply ext_δ
  intro b
  rw [show (δ b : (Fin n → Fin d) → R) = emb2 b i j (δ (b i, b j)) by rw [emb2_δ, put2_self]]
  generalize (δ (b i, b j) : Fin d × Fin d → R) = x
  simp only [Module.End.mul_apply, hR, siteOpE, LinearMap.coeFn_sum, Finset.sum_apply, map_sum]
  have hjm : j ∈ (Finset.univ : Finset (Fin n)).erase i := by simp [Ne.symm hne]
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i), ← Finset.add_sum_erase _ _ hjm,
    ← Finset.add_sum_erase _ _ (Finset.mem_univ i), ← Finset.add_sum_erase _ _ hjm,
    ← add_assoc, ← add_assoc]
  congr 1
  · have hp := siteTermE_pair_comp_emb2 hij u v w b
    have h1 := LinearMap.congr_fun hp x
    have h2 := LinearMap.congr_fun hp (rP q qi x)
    simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply] at h1 h2
    rw [← map_add (braidAtE q qi i j), h1, h2, map_smul, hR, ← Module.End.mul_apply (rP q qi), hD,
      Module.End.mul_apply]
  · refine Finset.sum_congr rfl fun s hs => ?_
    simp only [Finset.mem_erase] at hs
    have hsi : s ≠ i := hs.2.1
    have hsj : s ≠ j := hs.1
    have hsym : (i ∈ Finset.Ioi s ↔ j ∈ Finset.Ioi s) := by
      rw [Finset.mem_Ioi, Finset.mem_Ioi, Fin.lt_iff_val_lt_val, Fin.lt_iff_val_lt_val]
      have := Fin.val_injective.ne hsi
      have := Fin.val_injective.ne hsj
      omega
    have hT := siteTermE_comp_emb2 hne hsi hsj u v w b
    have h1 := LinearMap.congr_fun hT x
    have h2 := LinearMap.congr_fun hT (rP q qi x)
    simp only [LinearMap.comp_apply] at h1 h2
    have hg := rP_commute_diag2 q qi (fun t : Fin d × Fin d =>
      (if i ∈ Finset.Ioi s then w t.1 else 1) * (if j ∈ Finset.Ioi s then w t.2 else 1))
      (fun x y => by
        by_cases h : i ∈ Finset.Ioi s
        · simp only [h, hsym.mp h, if_true, mul_comm]
        · simp only [h, mt hsym.mpr h, if_false])
    rw [h1, h2]
    by_cases hb : b s = u
    · simp only [hb, if_true, LinearMap.smul_apply, LinearMap.comp_apply, map_smul, hR]
      rw [← Module.End.mul_apply (rP q qi), hg, Module.End.mul_apply]
    · simp only [hb, if_false, LinearMap.zero_apply, map_zero]

end Sites

/-! ### The `U_q(gl_d)` operators on `V^{⊗n}` -/

section Operators

variable {n : ℕ}

/-- `Δ⁽ⁿ⁾(E_i)`: the move `e_i ↦ e_j` (`j = i + 1`) with tail weight `κ_i`. -/
noncomputable def raiseE (i j : Fin d) : Module.End R ((Fin n → Fin d) → R) :=
  siteOpE i j (kap q qi i j)

/-- `Δ⁽ⁿ⁾(F_i)`: the move `e_j ↦ e_i` (`j = i + 1`) with tail weight `κ_i`. -/
noncomputable def lowerE (i j : Fin d) : Module.End R ((Fin n → Fin d) → R) :=
  siteOpE j i (kap q qi i j)

/-- A product-weight diagonal `δ_a ↦ (∏_k c(a_k)) δ_a`; the Cartan `K_j` is
`c = fun x => if x = j then q else 1`. -/
noncomputable def cartanE (c : Fin d → R) : Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun a => (∏ k, c (a k)) • δ a

theorem cartanE_δ (c : Fin d → R) (a : Fin n → Fin d) :
    cartanE c (δ a) = (∏ k, c (a k)) • (δ a : (Fin n → Fin d) → R) := by
  rw [cartanE, show (δ a : _ → R) = Pi.basisFun R _ a from (Pi.basisFun_apply R _ a).symm,
    Module.Basis.constr_basis, Pi.basisFun_apply]

theorem cartanE_apply (c : Fin d → R) (v : (Fin n → Fin d) → R) (a : Fin n → Fin d) :
    cartanE c v a = (∏ k, c (a k)) * v a := by
  conv_lhs => rw [show v = ∑ b, v b • δ b from by
    funext x; simp [δ, Pi.single_apply, Finset.sum_apply]]
  simp only [map_sum, map_smul, cartanE_δ, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, δ,
    Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  ring

/-- **Every product-weight diagonal commutes with `Ř`** at any two sites: `Ř` only exchanges
two letters, and the weight is a product over all letters. -/
theorem braidAtE_commute_cartanE (c : Fin d → R) (i j : Fin n) :
    braidAtE (d := d) q qi i j * cartanE c = cartanE c * braidAtE q qi i j := by
  apply ext_δ
  intro a
  have hp : (∏ k, c ((a ∘ Equiv.swap i j) k)) = ∏ k, c (a k) :=
    Equiv.prod_comp (Equiv.swap i j) (fun k => c (a k))
  simp only [Module.End.mul_apply, cartanE_δ, map_smul, braidAtE_δ, rVal]
  split_ifs <;> simp only [map_add, map_smul, cartanE_δ, hp, smul_add, smul_comm (∏ k, c (a k))]

theorem braidAtE_commute_raiseE (hqi : q * qi = 1) {s t : Fin n} (hst : (t : ℕ) = s + 1)
    {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    braidAtE (d := d) q qi s t * raiseE q qi i j = raiseE q qi i j * braidAtE q qi s t :=
  braidAtE_commute_siteOpE q qi hst _ _ _ (rP_commute_delta2 q qi hqi hij (Or.inl ⟨rfl, rfl⟩))

theorem braidAtE_commute_lowerE (hqi : q * qi = 1) {s t : Fin n} (hst : (t : ℕ) = s + 1)
    {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    braidAtE (d := d) q qi s t * lowerE q qi i j = lowerE q qi i j * braidAtE q qi s t :=
  braidAtE_commute_siteOpE q qi hst _ _ _ (rP_commute_delta2 q qi hqi hij (Or.inr ⟨rfl, rfl⟩))

variable {m : ℕ}

/-- **`Ř` on strand `a` commutes with `Δ⁽ⁿ⁾(E_i)`.** -/
theorem strandBraidE_commute_raiseE (hqi : q * qi = 1) (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) :
    strandBraidE (d := d) q qi a * raiseE q qi i j = raiseE q qi i j * strandBraidE q qi a :=
  braidAtE_commute_raiseE q qi hqi (by simp) hij

/-- **`Ř` on strand `a` commutes with `Δ⁽ⁿ⁾(F_i)`.** -/
theorem strandBraidE_commute_lowerE (hqi : q * qi = 1) (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) :
    strandBraidE (d := d) q qi a * lowerE q qi i j = lowerE q qi i j * strandBraidE q qi a :=
  braidAtE_commute_lowerE q qi hqi (by simp) hij

/-- **`Ř` on strand `a` commutes with every product-weight diagonal.** -/
theorem strandBraidE_commute_cartanE (a : Fin m) (c : Fin d → R) :
    strandBraidE (d := d) q qi a * cartanE c = cartanE c * strandBraidE q qi a :=
  braidAtE_commute_cartanE q qi c _ _

end Operators

/-! ### Coordinate bridge -/

section Bridge

variable {n : ℕ}

theorem toMatrix'_siteTermE_apply (u v : Fin d) (w : Fin d → R) (s : Fin n)
    (a b : Fin n → Fin d) :
    LinearMap.toMatrix' (siteTermE u v w s) a b =
      if (∀ k, k ≠ s → a k = b k) then
        (if a s = v ∧ b s = u then 1 else 0) * ∏ k ∈ Finset.Ioi s, w (b k)
      else 0 := by
  rw [LinearMap.toMatrix'_apply,
    show (fun x => if x = b then (1 : R) else 0) = δ b from by
      funext x; simp [δ, Pi.single_apply],
    siteTermE_δ]
  by_cases hb : b s = u <;> by_cases hag : ∀ k, k ≠ s → a k = b k <;> by_cases has : a s = v <;>
    simp [hb, hag, has, δ, Pi.single_apply, Function.eq_update_iff]

/-- **Coordinate bridge for `E_i`.** -/
theorem toMatrix'_raiseE (i j : Fin d) :
    LinearMap.toMatrix' (raiseE (n := n) q qi i j) = QuantumGL.raiseOp q qi i j := by
  rw [raiseE, siteOpE, map_sum, QuantumGL.raiseOp, QuantumGL.siteOp]
  refine Finset.sum_congr rfl fun s _ => ?_
  ext a b
  rw [toMatrix'_siteTermE_apply]
  simp [QuantumGL.siteTerm, QuantumGL.single_apply', kap, QuantumGL.kap]

/-- **Coordinate bridge for `F_i`.** -/
theorem toMatrix'_lowerE (i j : Fin d) :
    LinearMap.toMatrix' (lowerE (n := n) q qi i j) = QuantumGL.lowerOp q qi i j := by
  rw [lowerE, siteOpE, map_sum, QuantumGL.lowerOp, QuantumGL.siteOp]
  refine Finset.sum_congr rfl fun s _ => ?_
  ext a b
  rw [toMatrix'_siteTermE_apply]
  simp [QuantumGL.siteTerm, QuantumGL.single_apply', kap, QuantumGL.kap]

/-- **Coordinate bridge for the Cartan diagonals.** -/
theorem toMatrix'_cartanE (c : Fin d → R) :
    LinearMap.toMatrix' (cartanE (n := n) c) = QuantumGL.cartan c := by
  ext a b
  rw [LinearMap.toMatrix'_apply, cartanE_apply, QuantumGL.cartan]
  by_cases h : a = b
  · subst h; simp
  · simp [h]

end Bridge

end QOU.SchurWeyl.QuantumGLEnd
