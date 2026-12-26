import HeckeTemperleyLieb.TLRectFibreMonoidal
import CompactQuantumMetrics.OqSU2RForm

/-!
# The fibre functor is braided: the Kauffman crossing goes to the R-matrix (M10, part 3)

`TLRectBraided.lean` braids `TLCat K δ` by the Kauffman crossing `σ = A·1 + A⁻¹·U`, and
`OqSU2RForm.lean` gives `O(SU_p(2))`, `p = s²`, the coquasitriangular structure `r = rForm s`.
This file braids `TPComod K (s²)` by the R-matrix of `r`, shows that `ρ` carries the Kauffman
braiding to it at `A = s`, `q = s⁻²`, and deduces that the Karoubi equivalence
`karoubiTLEquivComod` is a braided monoidal functor.

## Why it works

* **The R-matrix braiding.** For right comodules over a coquasitriangular bialgebra,
  `c(v ⊗ w) = Σ w₍₀₎ ⊗ v₍₀₎ r(v₍₁₎, w₍₁₎)` is a comodule map (by CQ3) satisfying both hexagons
  (by CQ1, CQ2) and natural in both variables. On the word basis this is `brLin s n m` with
  coefficient `r(T^{⊗n}_{x y}, T^{⊗m}_{x' y'})`: `isComod_brLin` (CQ3, through the matrix
  coproduct `coprod_tpow`), `brLin_hexR`/`brLin_hexL` (CQ1/CQ2: `r` of an ordered product of
  matrix coefficients splits as a sum over the intermediate word), `brLin_natL`/`brLin_natR`
  (the comodule equation of `F` moves `F` across one slot of `r`), `brLin_zero_left`/`_right`
  (CQ4: `r(1, x) = r(x, 1) = ε(x)`). The algebra elements always keep their order; nothing is
  commuted, and the braiding is not symmetric (`brC_sq_ne_id_A2`).
* **The base case.** On `V ⊗ V` the sixteen coefficients `r(t_{z₁ w₀}, t_{z₀ w₁})` of the
  R-matrix (`rForm_generators`) are those of `ρ(s·1 + s⁻¹·U)` at `q = s⁻²` (`brLin_one_one_eq`).
* **Induction.** Both braidings satisfy the hexagon recursions
  `β_{X⊗1, Y} = α ≫ X ◁ β_{1,Y} ≫ α⁻¹ ≫ β_{X,Y} ▷ 1 ≫ α` and its mirror, and the unit laws;
  `ρ` is strict monoidal (`TLRectFibreMonoidal.lean`), so the two agree on every pair of strand
  counts once they agree on `1 ⊗ 1` (`rhoS_braiding_one`, `rhoS_braiding`). Every object of
  `TLCat` is the unit or one strand more (`obj_induction`).
* **Inverse.** `brC` is invertible with inverse `ρ(β⁻¹)` (`brIsoC`), since `ρ(β) = brC`.
* **Karoubi envelopes.** The braiding of `Karoubi C` is `β ≫ (f ⊗ e)` (`KaroubiTLBraided`);
  `ρ` of it is `brC ≫ (ρf ⊗ ρe)`, and the tensorator `ρ(e ⊗ f)` moves across `brC` by naturality.

## Main statements

Parameters: `s : Kˣ`, `A = s`, `q = qS s = s⁻²`, `δ = δS s = −(s² + s⁻²) = −(q + q⁻¹)`,
`p = s² = q⁻¹`; `rhoS s = rhoC` at these parameters, `kaufS s = kaufBraided s rfl`.

* `brC s X Y : X ⊗ Y ⟶ Y ⊗ X` and `tpBraided s : BraidedCategory (TPComod K (s ^ 2))`.
* `rhoS_braiding : (rhoS s).map (β_ X Y).hom = brC s (ρX) (ρY)` (with `kaufS s`).
* `rhoSBraided s : (rhoS s).Braided` — `ρ` is a braided monoidal functor.
* `karoubiRhoSBraided s`, `karoubiTLEquivComodBraided s hg`: the functor of the Karoubi
  equivalence `Karoubi (TLCat K δ) ≌ Karoubi (TPComod K (s²))` is braided monoidal, for the
  braidings `karoubiKaufBraided` and `KaroubiBraided.braided (tpBraided s)`.
* Non-vacuity over `ℚ` at `s = 2` (`q = s⁻² = 2⁻²`): `isUnit_qint_A2` (every `[k + 1]` a unit), the
  braided Karoubi equivalence as an `example`, and `brC_sq_ne_id_A2` (`c_{1,1}² ≠ 1`).

## Not proved here

The dimension count `p_n ↦ V_n` is not proved: neither that the ordinary trace of `ρ(p_n)`
on `(K²)^{⊗n}` is `n + 1`, nor that its quantum trace (the trace weighted by
`diag(−q, −q⁻¹)^{⊗n}`, i.e. `ρ` of the Markov closure) is the Chebyshev number `[n + 1]`. The
second would follow from `tau_jw` once `ρ` of a closure is identified with that weighted trace;
the first needs the weight-space decomposition of `ρ(p_n)`.

No `sorry`, no axiom, no empirical input.

-- Ref: [kassel1995] Quantum Groups, ch. VIII (`SL_q(2)`), XIII (braided categories);
-- [kauffman-lins1994] Temperley–Lieb recoupling theory; [turaev1994] Quantum invariants, ch. XII.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory CategoryTheory.Idempotents MonoidalCategory RTL RTL.Assoc
open QOU.HeckeTemperleyLieb.TLRect QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open Coproduct QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 TensorProduct

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

/-! ## The R-form on matrix coefficients of tensor powers -/

section RForm

variable {K : Type u} [CommRing K] (s : Kˣ)

/-- The coproduct of a matrix coefficient of `V^{⊗n}` is the matrix product of coefficients:
`Δ(T^{⊗n}_{v w}) = Σ_x T^{⊗n}_{v x} ⊗ T^{⊗n}_{x w}`. -/
theorem coprod_tpow (n : ℕ) (v w : Fin n → Fin 2) :
    coprod (s ^ 2) (tpow (oqMatrix (s ^ 2)) n v w) =
      ∑ x, tpow (oqMatrix (s ^ 2)) n v x ⊗ₜ[K] tpow (oqMatrix (s ^ 2)) n x w := by
  rw [map_tpow]
  have h := (isMatrixCoproduct_iff _ _).1 (oqSU2_isMatrixCoproduct (R := K) (s ^ 2))
  simp only [h]
  exact tpow_tmul _ _ n v w

/-- The counit of a matrix coefficient of `V^{⊗n}` is the Kronecker delta. -/
theorem counit_tpow (n : ℕ) (v w : Fin n → Fin 2) :
    counit (s ^ 2) (tpow (oqMatrix (s ^ 2)) n v w) = if v = w then 1 else 0 := by
  rw [map_tpow]
  have h : (fun i j : Fin 2 => counit (s ^ 2) (oqMatrix (R := K) (s ^ 2) i j)) =
      fun i j => if i = j then (1 : K) else 0 := by
    funext i j
    fin_cases i <;> fin_cases j <;> simp [oqMatrix, diagCharAlgHom]
  rw [h, tpow_one]

/-- **CQ3 in Sweedler sums.** If `Δx = Σᵢ aᵢ ⊗ bᵢ` and `Δy = Σⱼ cⱼ ⊗ dⱼ`, then
`Σ r(bᵢ, dⱼ) cⱼ aᵢ = Σ r(aᵢ, cⱼ) bᵢ dⱼ`. The products of algebra elements keep their order. -/
theorem rForm_braiding_sum {ι κ : Type*} [Fintype ι] [Fintype κ] (x y : OqSU2 K (s ^ 2))
    (a b : ι → OqSU2 K (s ^ 2)) (c d : κ → OqSU2 K (s ^ 2))
    (hx : coprod (s ^ 2) x = ∑ i, a i ⊗ₜ[K] b i) (hy : coprod (s ^ 2) y = ∑ j, c j ⊗ₜ[K] d j) :
    ∑ i, ∑ j, rForm s (b i) (d j) • (c j * a i) = ∑ i, ∑ j, rForm s (a i) (c j) • (b i * d j) := by
  have h := rForm_braiding s x y
  rw [hx, hy] at h
  simp only [sum_tmul, tmul_sum, map_sum, tensorTensorTensorComm_tmul, map_tmul,
    LinearMap.comp_apply, LinearEquiv.coe_coe, comm_tmul, LinearMap.mul'_apply, lift.tmul,
    rid_tmul, lid_tmul] at h
  rw [Finset.sum_comm] at h
  rw [h, Finset.sum_comm]

end RForm

/-! ## The R-matrix braiding of tensor powers -/

section Braid

variable {K : Type u} [CommRing K] (s : Kˣ)

/-- **The braiding `c_{n,m} : V^{⊗n} ⊗ V^{⊗m} → V^{⊗m} ⊗ V^{⊗n}` of the comodules**, from the
R-form: `c(e_y ⊗ e_{y'}) = Σ e_{x'} ⊗ e_x · r(T^{⊗n}_{x y}, T^{⊗m}_{x' y'})`. This is the
standard braiding `c(v ⊗ w) = Σ w₍₀₎ ⊗ v₍₀₎ r(v₍₁₎, w₍₁₎)` of right comodules over a
coquasitriangular bialgebra, written on the word basis: the output word is `x' x` (the `m`
letters first), the input word `y y'`. -/
noncomputable def brLin (n m : ℕ) :
    ((Fin (n + m) → Fin 2) → K) →ₗ[K] ((Fin (m + n) → Fin 2) → K) :=
  ofCoeff fun z w => rForm s (tpow (oqMatrix (s ^ 2)) n (wr z) (wl w))
    (tpow (oqMatrix (s ^ 2)) m (wl z) (wr w))

theorem coeff_brLin (n m : ℕ) (z : Fin (m + n) → Fin 2) (w : Fin (n + m) → Fin 2) :
    coeff (brLin s n m) z w = rForm s (tpow (oqMatrix (s ^ 2)) n (wr z) (wl w))
      (tpow (oqMatrix (s ^ 2)) m (wl z) (wr w)) :=
  coeff_ofCoeff _ z w

/-- **The braiding is a comodule map.** On the word basis the comodule equation of `c_{n,m}`
is CQ3, `y₁ x₁ r(x₂, y₂) = r(x₁, y₁) x₂ y₂`, for the matrix coefficients
`x = T^{⊗n}_{x y}`, `y = T^{⊗m}_{x' y'}` with their matrix coproducts (`coprod_tpow`); the
tensor power of the corepresentation on a concatenated word is the ordered product
(`tpow_append`). The algebra elements are never reordered. -/
theorem isComod_brLin (n m : ℕ) :
    IsComod (OqSU2 K (s ^ 2)) (oqMatrix (s ^ 2)) (brLin s n m) := by
  rw [isComod_iff]
  intro w w'
  rw [← append_wl_wr w, ← append_wl_wr w', sum_words, sum_words]
  simp only [coeff_brLin, wl_append, wr_append, tpow_append]
  have h := rForm_braiding_sum s _ _ _ _ _ _ (coprod_tpow s n (wr w) (wl w'))
    (coprod_tpow s m (wl w) (wr w'))
  rw [Finset.sum_comm] at h
  exact h.symm

end Braid

/-! ## Applied forms -/

section Applied

variable {K : Type u} [CommRing K]

/-- Reorder a fourfold sum: `Σ_a Σ_b Σ_c Σ_d = Σ_d Σ_c Σ_a Σ_b`. -/
theorem sum_perm4 {M : Type*} [AddCommMonoid M] {α β γ ε : Type*} [Fintype α] [Fintype β]
    [Fintype γ] [Fintype ε] (f : α → β → γ → ε → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, f a b c d = ∑ d, ∑ c, ∑ a, ∑ b, f a b c d := by
  calc ∑ a, ∑ b, ∑ c, ∑ d, f a b c d = ∑ a, ∑ b, ∑ d, ∑ c, f a b c d :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ a, ∑ d, ∑ b, ∑ c, f a b c d := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ d, ∑ a, ∑ b, ∑ c, f a b c d := Finset.sum_comm
    _ = ∑ d, ∑ a, ∑ c, ∑ b, f a b c d :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ d, ∑ c, ∑ a, ∑ b, f a b c d := Finset.sum_congr rfl fun _ _ => Finset.sum_comm

theorem sum_rev3 {M : Type*} [AddCommMonoid M] {α β γ : Type*} [Fintype α] [Fintype β]
    [Fintype γ] (f : α → β → γ → M) :
    ∑ a, ∑ b, ∑ c, f a b c = ∑ c, ∑ b, ∑ a, f a b c := by
  calc ∑ a, ∑ b, ∑ c, f a b c = ∑ a, ∑ c, ∑ b, f a b c :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ c, ∑ a, ∑ b, f a b c := Finset.sum_comm
    _ = ∑ c, ∑ b, ∑ a, f a b c := Finset.sum_congr rfl fun _ _ => Finset.sum_comm

theorem sum_rot3 {M : Type*} [AddCommMonoid M] {α β γ : Type*} [Fintype α] [Fintype β]
    [Fintype γ] (f : α → β → γ → M) :
    ∑ a, ∑ b, ∑ c, f a b c = ∑ b, ∑ c, ∑ a, f a b c := by
  calc ∑ a, ∑ b, ∑ c, f a b c = ∑ b, ∑ a, ∑ c, f a b c := Finset.sum_comm
    _ = ∑ b, ∑ c, ∑ a, f a b c := Finset.sum_congr rfl fun _ _ => Finset.sum_comm

theorem exists_append {a b : ℕ} (z : Fin (a + b) → Fin 2) :
    ∃ u v, z = Fin.append u v := ⟨wl z, wr z, (append_wl_wr z).symm⟩

theorem reidx_apply {a b : ℕ} (e : a = b) (v : (Fin a → Fin 2) → K) (x : Fin b → Fin 2) :
    reidx e v x = v (x ∘ Fin.cast e) := rfl

theorem reidx_assoc_apply {a b c : ℕ} (v : (Fin (a + b + c) → Fin 2) → K) (x : Fin a → Fin 2)
    (y : Fin b → Fin 2) (z : Fin c → Fin 2) :
    reidx (Nat.add_assoc a b c) v (Fin.append x (Fin.append y z)) =
      v (Fin.append (Fin.append x y) z) := by
  rw [reidx_apply, Fin.append_assoc]

theorem reidx_assoc_symm_apply {a b c : ℕ} (v : (Fin (a + (b + c)) → Fin 2) → K)
    (x : Fin a → Fin 2) (y : Fin b → Fin 2) (z : Fin c → Fin 2) :
    reidx (Nat.add_assoc a b c).symm v (Fin.append (Fin.append x y) z) =
      v (Fin.append x (Fin.append y z)) := by
  rw [reidx_apply, Fin.append_assoc]
  congr 1

variable {n m n' m' : ℕ}

theorem tensLin_apply' (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) (v : (Fin (n + n') → Fin 2) → K)
    (x : Fin m → Fin 2) (x' : Fin m' → Fin 2) :
    tensLin F G v (Fin.append x x') =
      ∑ u, ∑ u', coeff F x u * coeff G x' u' * v (Fin.append u u') := by
  rw [tensLin, ofCoeff_apply, sum_words]
  simp only [wl_append, wr_append]

theorem tensLin_id_right_apply (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (v : (Fin (n + n') → Fin 2) → K) (x : Fin m → Fin 2) (x' : Fin n' → Fin 2) :
    tensLin F (LinearMap.id) v (Fin.append x x') = ∑ u, coeff F x u * v (Fin.append u x') := by
  rw [tensLin_apply']
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [coeff_id, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]

theorem tensLin_id_left_apply (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K))
    (v : (Fin (n + n') → Fin 2) → K) (x : Fin n → Fin 2) (x' : Fin m' → Fin 2) :
    tensLin (LinearMap.id) G v (Fin.append x x') = ∑ u', coeff G x' u' * v (Fin.append x u') := by
  rw [tensLin_apply', Finset.sum_comm]
  refine Finset.sum_congr rfl fun u' _ => ?_
  simp only [coeff_id, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]

variable (s : Kˣ)

theorem brLin_apply (v : (Fin (n + m) → Fin 2) → K) (x' : Fin m → Fin 2) (x : Fin n → Fin 2) :
    brLin s n m v (Fin.append x' x) =
      ∑ y, ∑ y', rForm s (tpow (oqMatrix (s ^ 2)) n x y) (tpow (oqMatrix (s ^ 2)) m x' y') *
        v (Fin.append y y') := by
  rw [brLin, ofCoeff_apply, sum_words]
  simp only [wl_append, wr_append]

end Applied

/-! ## Hexagons and naturality of the R-matrix braiding -/

section Hexagon

variable {K : Type u} [CommRing K] (s : Kˣ)

local notation "T" => tpow (oqMatrix (s ^ 2))

/-- `r(x, y₁y₂) = Σ_u r(x_{(1)}, y₂) r(x_{(2)}, y₁)` on matrix coefficients (CQ2). -/
theorem rForm_tpow_mul_right (n : ℕ) (x y : Fin n → Fin 2) (Y1 Y2 : OqSU2 K (s ^ 2)) :
    rForm s (T n x y) (Y1 * Y2) = ∑ u, rForm s (T n x u) Y2 * rForm s (T n u y) Y1 := by
  rw [rForm_mul_right, coprod_tpow, map_sum, map_sum]
  simp only [map_tmul, LinearMap.mul'_apply, LinearMap.flip_apply]

/-- `r(x₁x₂, y) = Σ_v r(x₁, y_{(1)}) r(x₂, y_{(2)})` on matrix coefficients (CQ1). -/
theorem rForm_tpow_mul_left (k : ℕ) (X1 X2 : OqSU2 K (s ^ 2)) (x y : Fin k → Fin 2) :
    rForm s (X1 * X2) (T k x y) = ∑ v, rForm s X1 (T k x v) * rForm s X2 (T k v y) := by
  rw [rForm_mul_left, coprod_tpow, map_sum, map_sum]
  simp only [map_tmul, LinearMap.mul'_apply]

/-- **First hexagon** for the R-matrix braiding, on linear maps: `c_{n, m+k}` is `c_{n,m}`
followed by `c_{n,k}`, with the associators (re-readings of words) in between. On coefficients
this is CQ2, `r(x, y₁ y₂) = r(x₁, y₂) r(x₂, y₁)`. -/
theorem brLin_hexR (n m k : ℕ) :
    brLin s n (m + k) = reidx (Nat.add_assoc m k n).symm ∘ₗ
      tensLin LinearMap.id (brLin s n k) ∘ₗ reidx (Nat.add_assoc m n k) ∘ₗ
        tensLin (brLin s n m) LinearMap.id ∘ₗ reidx (Nat.add_assoc n m k).symm := by
  refine LinearMap.ext fun v => funext fun z => ?_
  obtain ⟨z1, x, rfl⟩ := exists_append z
  obtain ⟨x1, x2, rfl⟩ := exists_append z1
  simp only [LinearMap.comp_apply, reidx_assoc_symm_apply, tensLin_id_left_apply, brLin_apply,
    sum_words (a := m), sum_words (a := n) (b := k), coeff_brLin, wl_append, wr_append,
    reidx_assoc_apply, tensLin_id_right_apply, tpow_append, rForm_tpow_mul_right,
    sum_words (a := n) (b := m), reidx_assoc_symm_apply, Finset.mul_sum, Finset.sum_mul]
  rw [sum_perm4]
  simp only [mul_assoc]

/-- **Second hexagon** for the R-matrix braiding, on linear maps: `c_{n+m, k}` is `c_{m,k}`
followed by `c_{n,k}`, with associators in between. On coefficients this is CQ1,
`r(x₁ x₂, y) = r(x₁, y₁) r(x₂, y₂)`. -/
theorem brLin_hexL (n m k : ℕ) :
    brLin s (n + m) k = reidx (Nat.add_assoc k n m) ∘ₗ
      tensLin (brLin s n k) LinearMap.id ∘ₗ reidx (Nat.add_assoc n k m).symm ∘ₗ
        tensLin LinearMap.id (brLin s m k) ∘ₗ reidx (Nat.add_assoc n m k) := by
  refine LinearMap.ext fun v => funext fun z => ?_
  obtain ⟨x', z1, rfl⟩ := exists_append z
  obtain ⟨x1, x2, rfl⟩ := exists_append z1
  simp only [LinearMap.comp_apply, reidx_assoc_apply, tensLin_id_right_apply, brLin_apply,
    sum_words (a := n) (b := m), sum_words (a := n) (b := k), sum_words (a := m) (b := k),
    coeff_brLin, wl_append, wr_append, reidx_assoc_symm_apply, tensLin_id_left_apply, tpow_append,
    rForm_tpow_mul_left, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  refine (Finset.sum_congr rfl fun d _ => Finset.sum_comm).trans ?_
  rw [Finset.sum_comm]
  simp only [mul_assoc]
  exact Finset.sum_congr rfl fun c _ => Finset.sum_comm

/-- `r(Σᵤ cᵤ Xᵤ, Y) = Σᵤ cᵤ r(Xᵤ, Y)`, and the comodule equation of `F` read through `r(·, Y)`:
`Σ_v F(x, v) r(T^{⊗n}_{v u}, Y) = Σ_v F(v, u) r(T^{⊗n'}_{x v}, Y)`. -/
theorem rForm_comod_left {n n' : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin n' → Fin 2) → K)}
    (hF : IsComod (OqSU2 K (s ^ 2)) (oqMatrix (s ^ 2)) F) (x : Fin n' → Fin 2)
    (u : Fin n → Fin 2) (Y : OqSU2 K (s ^ 2)) :
    ∑ v, coeff F x v * rForm s (T n v u) Y = ∑ v, coeff F v u * rForm s (T n' x v) Y := by
  have h := congrArg (fun X => rForm s X Y) ((isComod_iff F).1 hF x u)
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] at h
  exact h

theorem rForm_comod_right {m m' : ℕ} {G : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)}
    (hG : IsComod (OqSU2 K (s ^ 2)) (oqMatrix (s ^ 2)) G) (x : Fin m' → Fin 2)
    (u : Fin m → Fin 2) (X : OqSU2 K (s ^ 2)) :
    ∑ v, coeff G x v * rForm s X (T m v u) = ∑ v, coeff G v u * rForm s X (T m' x v) := by
  have h := congrArg (fun Y => rForm s X Y) ((isComod_iff G).1 hG x u)
  simp only [map_sum, map_smul, smul_eq_mul] at h
  exact h

/-- **Naturality of the R-matrix braiding in the first variable**, for every comodule map `F`:
`c_{n',m} ∘ (F ⊗ 1) = (1 ⊗ F) ∘ c_{n,m}`. The comodule equation of `F` moves `F` across the
first slot of `r` (`rForm_comod_left`). -/
theorem brLin_natL {n n' : ℕ} (m : ℕ)
    {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin n' → Fin 2) → K)}
    (hF : IsComod (OqSU2 K (s ^ 2)) (oqMatrix (s ^ 2)) F) :
    brLin s n' m ∘ₗ tensLin F LinearMap.id = tensLin LinearMap.id F ∘ₗ brLin s n m := by
  refine LinearMap.ext fun v => funext fun z => ?_
  obtain ⟨x', x, rfl⟩ := exists_append z
  simp only [LinearMap.comp_apply, brLin_apply, tensLin_id_right_apply, tensLin_id_left_apply,
    Finset.mul_sum]
  conv_lhs => rw [sum_rev3]
  conv_rhs => rw [sum_rot3]
  refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun y' _ => ?_
  have h := rForm_comod_left s hF x u (T m x' y')
  calc ∑ y, rForm s (T n' x y) (T m x' y') * (coeff F y u * v (Fin.append u y'))
      = (∑ y, coeff F y u * rForm s (T n' x y) (T m x' y')) * v (Fin.append u y') := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ = (∑ y, coeff F x y * rForm s (T n y u) (T m x' y')) * v (Fin.append u y') := by rw [h]
    _ = ∑ w, coeff F x w * (rForm s (T n w u) (T m x' y') * v (Fin.append u y')) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ => by ring

/-- **Naturality of the R-matrix braiding in the second variable**, for every comodule map `G`:
`c_{n,m'} ∘ (1 ⊗ G) = (G ⊗ 1) ∘ c_{n,m}`, through the second slot of `r`. -/
theorem brLin_natR (n : ℕ) {m m' : ℕ}
    {G : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)}
    (hG : IsComod (OqSU2 K (s ^ 2)) (oqMatrix (s ^ 2)) G) :
    brLin s n m' ∘ₗ tensLin LinearMap.id G = tensLin G LinearMap.id ∘ₗ brLin s n m := by
  refine LinearMap.ext fun v => funext fun z => ?_
  obtain ⟨x', x, rfl⟩ := exists_append z
  simp only [LinearMap.comp_apply, brLin_apply, tensLin_id_right_apply, tensLin_id_left_apply,
    Finset.mul_sum]
  conv_lhs => rw [Finset.sum_congr rfl fun y _ => Finset.sum_comm]
  conv_rhs => rw [sum_rot3]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun u _ => ?_
  have h := rForm_comod_right s hG x' u (T n x y)
  calc ∑ y', rForm s (T n x y) (T m' x' y') * (coeff G y' u * v (Fin.append y u))
      = (∑ y', coeff G y' u * rForm s (T n x y) (T m' x' y')) * v (Fin.append y u) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ = (∑ y', coeff G x' y' * rForm s (T n x y) (T m y' u)) * v (Fin.append y u) := by rw [h]
    _ = ∑ w, coeff G x' w * (rForm s (T n x y) (T m w u) * v (Fin.append y u)) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ => by ring

end Hexagon

/-! ## The two-strand braiding is `ρ` of the Kauffman crossing -/

section Base

variable {K : Type u} [CommRing K] (s : Kˣ)

local notation "T" => tpow (oqMatrix (s ^ 2))

theorem tpow_one_word (v w : Fin 1 → Fin 2) :
    T 1 v w = oqMatrix (s ^ 2) (v 0) (w 0) := by
  simp [tpow]

/-- The R-matrix on `V ⊗ V`, coefficient by coefficient: `c(e_{w₀} ⊗ e_{w₁})` has the
coefficient `r(t_{z₁ w₀}, t_{z₀ w₁})` at `e_{z₀} ⊗ e_{z₁}`. -/
theorem coeff_brLin_one_one (z w : Fin (1 + 1) → Fin 2) :
    coeff (brLin s 1 1) z w = rForm s (oqMatrix (s ^ 2) (z 1) (w 0)) (oqMatrix (s ^ 2) (z 0) (w 1)) := by
  rw [coeff_brLin, tpow_one_word, tpow_one_word]
  rfl

/-- **The R-matrix braiding on two strands is `ρ` of the Kauffman crossing at `A = s`.** With
`q = s⁻²` (so that `O_p(SU(2))`, `p = q⁻¹ = s²`, carries the R-form `rForm s`), the coefficients
`r(t_{z₁ w₀}, t_{z₀ w₁})` of the R-matrix (`rForm_generators`: `r(α, α) = r(δ, δ) = s`,
`r(α, δ) = r(δ, α) = s⁻¹`, `r(γ, β) = s − s⁻³`, the others `0`) are those of
`ρ(s·1 + s⁻¹·U) = s·1 + s⁻¹·(cup ∘ cap)` (`rho_Ugen`: the cap form `((0, 1), (−q⁻¹, 0))`, the cup
tensor `((0, −q), (1, 0))`). Checked on the sixteen pairs of two-letter words. -/
theorem brLin_one_one_eq {δ : K} {q : K} (hq : q = ((s⁻¹ : Kˣ) : K) ^ 2)
    (hqi : Ring.inverse q = (s : K) ^ 2) :
    rhoM (δ := δ) q (kauf δ s) = brLin s 1 1 := by
  have hss : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  obtain ⟨g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14, g15, g16⟩ :=
    rForm_generators (R := K) s
  refine ext_coeff fun z w => ?_
  rw [coeff_brLin_one_one, kauf, rhoM_add, rhoM_smul, rhoM_smul, rhoM_dg, coeff_add, coeff_smul,
    coeff_smul, coeff_rhoL]
  erw [rhoM_id]
  rw [coeff_id, rho_Ugen q (N := 2) (i := 0) (by norm_num) z w]
  have hoff : offI 2 0 = ∅ := by decide
  rw [hoff]
  simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true, if_true, mul_one]
  have hw0 : wordAt w 0 = w 0 := wordAt_of_lt w (show 0 < 2 by norm_num)
  have hw1 : wordAt w (0 + 1) = w 1 := wordAt_of_lt w (show 0 + 1 < 2 by norm_num)
  have hz0 : wordAt z 0 = z 0 := wordAt_of_lt z (show 0 < 2 by norm_num)
  have hz1 : wordAt z (0 + 1) = z 1 := wordAt_of_lt z (show 0 + 1 < 2 by norm_num)
  have hzw : (z = w) ↔ (z 0 = w 0 ∧ z 1 = w 1) := by
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h0, h1⟩; funext i; fin_cases i
      · exact h0
      · exact h1
  rw [hw0, hw1, hz0, hz1]
  simp only [hzw]
  generalize z 0 = a, z 1 = b, w 0 = c, w 1 = d
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [oqMatrix, capE, cupX, hqi, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13,
      g14, g15, g16]
  all_goals (try rw [hq])
  all_goals first
    | ring1
    | linear_combination (-(s : K)) * hss
    | linear_combination (((s⁻¹ : Kˣ) : K) * ((s : K) * ((s⁻¹ : Kˣ) : K) + 1)) * hss

end Base

section Units
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- The coefficients of a re-reading of words: `1` where the words agree, else `0`. -/
theorem coeff_reidx {a b : ℕ} (e : a = b) (z : Fin b → Fin 2) (w : Fin a → Fin 2) :
    coeff (reidx (K := K) e) z w = if z ∘ Fin.cast e = w then 1 else 0 := by
  simp [coeff, reidx, LinearMap.funLeft_apply, Pi.single_apply]

/-- Re-readings compose. -/
theorem reidx_comp {a b c : ℕ} (e1 : a = b) (e2 : b = c) :
    reidx (K := K) e2 ∘ₗ reidx e1 = reidx (e1.trans e2) := by
  subst e1 e2; simp [reidx_rfl]

/-- The tensor power `V^{⊗0}` has the single matrix coefficient `1` (empty product). -/
theorem tpow_zero_word (v w : Fin 0 → Fin 2) : tpow (oqMatrix (s ^ 2)) 0 v w = 1 := by
  simp [tpow]

/-- Re-reading a word along `n + 0 = 0 + n` compares its blocks. -/
theorem cast_eq_iff_right {n : ℕ} (e : n + 0 = 0 + n) (z : Fin (0 + n) → Fin 2)
    (w : Fin (n + 0) → Fin 2) : z ∘ Fin.cast e = w ↔ wr z = wl w := by
  simp only [funext_iff, wr, wl, Function.comp_apply]
  constructor
  · intro h j; rw [← h]; congr 1; ext; simp
  · intro h i
    have := h (Fin.cast (Nat.add_zero n) i)
    convert this using 2 <;> (try ext) <;> simp

/-- Re-reading a word along `0 + m = m + 0` compares its blocks. -/
theorem cast_eq_iff_left {m : ℕ} (e : 0 + m = m + 0) (z : Fin (m + 0) → Fin 2)
    (w : Fin (0 + m) → Fin 2) : z ∘ Fin.cast e = w ↔ wl z = wr w := by
  simp only [funext_iff, wr, wl, Function.comp_apply]
  constructor
  · intro h j; rw [← h]; congr 1; ext; simp
  · intro h i
    have := h (Fin.cast (Nat.zero_add m) i)
    convert this using 2 <;> (try ext) <;> simp

/-- The braiding with the unit object `(K²)^{⊗0} = K` is the re-reading of words: CQ4,
`r(x, 1) = ε(x)`, and `ε` of a matrix coefficient is the Kronecker delta. -/
theorem brLin_zero_right (n : ℕ) (e : n + 0 = 0 + n) : brLin s n 0 = reidx e := by
  refine ext_coeff fun z w => ?_
  rw [coeff_brLin, coeff_reidx, tpow_zero_word, rForm_one_right, counit_tpow]
  exact if_congr (cast_eq_iff_right e z w).symm rfl rfl

theorem brLin_zero_left (m : ℕ) (e : 0 + m = m + 0) : brLin s 0 m = reidx e := by
  refine ext_coeff fun z w => ?_
  rw [coeff_brLin, coeff_reidx, tpow_zero_word, rForm_one_left, counit_tpow]
  exact if_congr (cast_eq_iff_left e z w).symm rfl rfl

end Units

section BraidCat
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- Whiskering on the left is `id ⊗ g` on coefficients. -/
theorem TPComod.whiskerLeft_val {p : Kˣ} (X : TPComod K p) {Y Y' : TPComod K p} (g : Y ⟶ Y') :
    (X ◁ g).1 = tensLin LinearMap.id g.1 := rfl

/-- Whiskering on the right is `f ⊗ id` on coefficients. -/
theorem TPComod.whiskerRight_val {p : Kˣ} {X X' : TPComod K p} (f : X ⟶ X') (Y : TPComod K p) :
    (f ▷ Y).1 = tensLin f.1 LinearMap.id := rfl

/-- The R-matrix braiding as a morphism of `TPComod K (s²)`. -/
noncomputable def brC (X Y : TPComod K (s ^ 2)) : X ⊗ Y ⟶ Y ⊗ X :=
  ⟨brLin s X.n Y.n, isComod_brLin s X.n Y.n⟩

theorem brC_val (X Y : TPComod K (s ^ 2)) : (brC s X Y).1 = brLin s X.n Y.n := rfl

/-- The hexagon recursion of `brC` in the second variable, the category form of
`brLin_hexR` (CQ1). It has the shape of Mathlib's `braiding_tensor_right_hom`. -/
theorem brC_tensor_right (X Y Z : TPComod K (s ^ 2)) :
    brC s X (Y ⊗ Z) = (α_ X Y Z).inv ≫ brC s X Y ▷ Z ≫ (α_ Y X Z).hom ≫ Y ◁ brC s X Z ≫
      (α_ Y Z X).inv := by
  apply TPComod.hom_ext
  simp only [TPComod.comp_val, brC_val, TPComod.associator_hom, TPComod.associator_inv,
    TPComod.eqToHom_val, TPComod.whiskerLeft_val, TPComod.whiskerRight_val, LinearMap.comp_assoc]
  exact brLin_hexR s X.n Y.n Z.n

/-- The hexagon recursion of `brC` in the first variable, the category form of
`brLin_hexL` (CQ2). -/
theorem brC_tensor_left (X Y Z : TPComod K (s ^ 2)) :
    brC s (X ⊗ Y) Z = (α_ X Y Z).hom ≫ X ◁ brC s Y Z ≫ (α_ X Z Y).inv ≫ brC s X Z ▷ Y ≫
      (α_ Z X Y).hom := by
  apply TPComod.hom_ext
  simp only [TPComod.comp_val, brC_val, TPComod.associator_hom, TPComod.associator_inv,
    TPComod.eqToHom_val, TPComod.whiskerLeft_val, TPComod.whiskerRight_val, LinearMap.comp_assoc]
  exact brLin_hexL s X.n Y.n Z.n

/-- `brC` with the unit on the right is the composite of unitors (CQ4). -/
theorem brC_unit_right (X : TPComod K (s ^ 2)) : brC s X (𝟙_ _) = (ρ_ X).hom ≫ (λ_ X).inv := by
  apply TPComod.hom_ext
  simp only [TPComod.comp_val, brC_val, TPComod.rightUnitor_hom, TPComod.leftUnitor_inv,
    TPComod.eqToHom_val, reidx_comp]
  exact brLin_zero_right s X.n _

/-- `brC` with the unit on the left is the composite of unitors (CQ4). -/
theorem brC_unit_left (X : TPComod K (s ^ 2)) : brC s (𝟙_ _) X = (λ_ X).hom ≫ (ρ_ X).inv := by
  apply TPComod.hom_ext
  simp only [TPComod.comp_val, brC_val, TPComod.leftUnitor_hom, TPComod.rightUnitor_inv,
    TPComod.eqToHom_val, reidx_comp]
  exact brLin_zero_left s X.n _

/-- Naturality of `brC` in the first variable (`brLin_natL`). -/
theorem brC_natural_left {X X' : TPComod K (s ^ 2)} (f : X ⟶ X') (Y : TPComod K (s ^ 2)) :
    f ▷ Y ≫ brC s X' Y = brC s X Y ≫ Y ◁ f :=
  TPComod.hom_ext (brLin_natL s Y.n f.2)

/-- Naturality of `brC` in the second variable (`brLin_natR`). -/
theorem brC_natural_right (X : TPComod K (s ^ 2)) {Y Y' : TPComod K (s ^ 2)} (g : Y ⟶ Y') :
    X ◁ g ≫ brC s X Y' = brC s X Y ≫ g ▷ X :=
  TPComod.hom_ext (brLin_natR s X.n g.2)

end BraidCat

section Params
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- The fibre-functor parameter `q = s⁻²` attached to the Kauffman variable `A = s`. -/
def qS : K := ((s⁻¹ : Kˣ) : K) ^ 2

/-- The loop value `δ = −(s² + s⁻²)` of the Kauffman bracket at `A = s`. -/
def δS : K := -((s : K) ^ 2 + ((s⁻¹ : Kˣ) : K) ^ 2)

/-- `q = s⁻²` is the unit `(s²)⁻¹`. -/
theorem qS_eq_unit : qS s = (((s ^ 2)⁻¹ : Kˣ) : K) := by
  simp [qS]

/-- `q = s⁻²` is a unit, as `rhoC` requires. -/
theorem qS_isUnit : IsUnit (qS s) := by
  rw [qS_eq_unit]; exact Units.isUnit _

/-- `q⁻¹ = s²`. -/
theorem ringInverse_qS : Ring.inverse (qS s) = (s : K) ^ 2 := by
  rw [qS_eq_unit, Ring.inverse_unit, inv_inv, Units.val_pow_eq_pow_val]

/-- The Kauffman loop value is the fibre-functor loop value: `−(s² + s⁻²) = −(q + q⁻¹)`. Its
negative `q + q⁻¹` is the vacuum loop `d`, closed by the sign-twisted cup
(`TLRectFibre.loop_val_twisted`). -/
theorem δS_eq : δS s = -(qS s + Ring.inverse (qS s)) := by
  rw [ringInverse_qS, δS, qS]; ring

/-- The comodule parameter `p = s²` is `q⁻¹`, as `rhoC` requires. -/
theorem pS_eq : (((s ^ 2 : Kˣ)) : K) = Ring.inverse (qS s) := by
  rw [ringInverse_qS, Units.val_pow_eq_pow_val]

/-- The fibre functor `ρ : TLCat K δ ⥤ TPComod K (s²)` at `q = s⁻²`, `δ = −(s² + s⁻²)`. -/
noncomputable abbrev rhoS : TLCat K (δS s) ⥤ TPComod K (s ^ 2) :=
  rhoC (qS_isUnit s) (δS_eq s) (pS_eq s)

/-- The Kauffman braiding of `TLCat K δ` at `A = s`. -/
noncomputable abbrev kaufS : BraidedCategory (TLCat K (δS s)) := kaufBraided s rfl

/-- **Base case**: `ρ(σ) = c_{1,1}` (`kaufBraided_one_one`, `brLin_one_one_eq`). -/
theorem rhoS_kauf_one_one :
    (rhoS s).map ((kaufS s).braiding (obj (δS s) 1) (obj (δS s) 1)).hom = brC s ⟨1⟩ ⟨1⟩ := by
  apply TPComod.hom_ext
  rw [kaufBraided_one_one, rhoC_map_val, brC_val]
  exact brLin_one_one_eq s rfl (ringInverse_qS s)

end Params

section Ident
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- `ρ(β_{X,1}) = c_{X,1}`, by induction on `X` with the hexagon recursion in the first
variable; the unit case is `braiding_tensorUnit_left` against `brC_unit_left`. -/
theorem rhoS_braiding_one (X : TLCat K (δS s)) :
    letI := kaufS s
    (rhoS s).map (β_ X (obj (δS s) 1)).hom = brC s ((rhoS s).obj X) ⟨1⟩ := by
  letI := kaufS s
  induction X using obj_induction with
  | h0 =>
    rw [braiding_tensorUnit_left, Functor.map_comp, rhoC_map_leftUnitor_hom,
      rhoC_map_rightUnitor_inv]
    exact (brC_unit_left s _).symm
  | hs Z ih =>
    rw [BraidedCategory.braiding_tensor_left_hom]
    simp only [Functor.map_comp, rhoC_map_associator_hom, rhoC_map_associator_inv,
      rhoC_map_whiskerLeft, rhoC_map_whiskerRight, ih]
    erw [rhoS_kauf_one_one]
    exact (brC_tensor_left s _ _ _).symm

/-- **`ρ` sends the Kauffman braiding to the R-matrix braiding**, on every pair of strand
counts: induction on `Y` with the hexagon recursion in the second variable
(`braiding_tensor_right_hom` against `brC_tensor_right`), using `rhoS_braiding_one` for the new
strand; the unit case is `braiding_tensorUnit_right` against `brC_unit_right`. -/
theorem rhoS_braiding (X Y : TLCat K (δS s)) :
    letI := kaufS s
    (rhoS s).map (β_ X Y).hom = brC s ((rhoS s).obj X) ((rhoS s).obj Y) := by
  letI := kaufS s
  induction Y using obj_induction with
  | h0 =>
    rw [braiding_tensorUnit_right, Functor.map_comp, rhoC_map_rightUnitor_hom,
      rhoC_map_leftUnitor_inv]
    exact (brC_unit_right s _).symm
  | hs Z ih =>
    rw [BraidedCategory.braiding_tensor_right_hom]
    simp only [Functor.map_comp, rhoC_map_associator_hom, rhoC_map_associator_inv,
      rhoC_map_whiskerLeft, rhoC_map_whiskerRight, ih, rhoS_braiding_one]
    exact (brC_tensor_right s _ _ _).symm

end Ident

section TPBraided
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- The R-matrix braiding as an isomorphism: its inverse is `ρ(β⁻¹)`, because `ρ(β) = brC`
(`rhoS_braiding`) and `ρ` is a functor. -/
noncomputable def brIsoC (X Y : TPComod K (s ^ 2)) : X ⊗ Y ≅ Y ⊗ X where
  hom := brC s X Y
  inv := (rhoS s).map ((kaufS s).braiding (obj (δS s) X.n) (obj (δS s) Y.n)).inv
  hom_inv_id := by
    erw [← rhoS_braiding s (obj (δS s) X.n) (obj (δS s) Y.n), ← Functor.map_comp, Iso.hom_inv_id,
      CategoryTheory.Functor.map_id]
    rfl
  inv_hom_id := by
    erw [← rhoS_braiding s (obj (δS s) X.n) (obj (δS s) Y.n), ← Functor.map_comp, Iso.inv_hom_id,
      CategoryTheory.Functor.map_id]
    rfl

/-- **`TPComod K (s²)` is braided by the R-matrix of `rForm s`.** Naturality is
`brLin_natL`/`brLin_natR`; the hexagons are `brC_tensor_right`/`brC_tensor_left` (CQ1, CQ2)
with the associators cancelled. Not symmetric: `brC_sq_ne_id_A2`. -/
noncomputable def tpBraided : BraidedCategory (TPComod K (s ^ 2)) where
  braiding := brIsoC s
  braiding_naturality_right X _ _ g := brC_natural_right s X g
  braiding_naturality_left f Z := brC_natural_left s f Z
  hexagon_forward X Y Z := by
    show (α_ X Y Z).hom ≫ brC s X (Y ⊗ Z) ≫ (α_ Y Z X).hom =
      (brC s X Y ▷ Z) ≫ (α_ Y X Z).hom ≫ (Y ◁ brC s X Z)
    rw [brC_tensor_right]
    simp only [Iso.hom_inv_id_assoc, Category.assoc, Iso.inv_hom_id, Category.comp_id]
  hexagon_reverse X Y Z := by
    show (α_ X Y Z).inv ≫ brC s (X ⊗ Y) Z ≫ (α_ Z X Y).inv =
      (X ◁ brC s Y Z) ≫ (α_ X Z Y).inv ≫ (brC s X Z ▷ Y)
    rw [brC_tensor_left]
    simp only [Iso.inv_hom_id_assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id]

/-- The braiding of `tpBraided s` is `brC s`. -/
theorem tpBraided_braiding_hom (X Y : TPComod K (s ^ 2)) :
    ((tpBraided s).braiding X Y).hom = brC s X Y := rfl

/-- **`ρ` is a braided monoidal functor** from `(TLCat K δ, Kauffman braiding at A = s)` to
`(TPComod K (s²), R-matrix braiding)`. The tensorator is the identity, so the braided axiom
is `rhoS_braiding`. -/
noncomputable def rhoSBraided :
    letI := kaufS s
    letI := tpBraided s
    (rhoS s).Braided :=
  letI := kaufS s
  letI := tpBraided s
  { (rhoCCore (qS_isUnit s) (δS_eq s) (pS_eq s)).toMonoidal with
    braided := fun X Y => by
      show 𝟙 _ ≫ _ = _ ≫ 𝟙 _
      rw [Category.id_comp, Category.comp_id, rhoS_braiding]
      rfl }

end TPBraided
section KaroubiBraidedRho
open QOU.HeckeTemperleyLieb.KaroubiBraided
variable {K : Type u} [CommRing K] (s : Kˣ)

/-- Naturality of `brC` for a tensor product of morphisms. -/
@[reassoc]
theorem brC_naturality {X X' Y Y' : TPComod K (s ^ 2)} (f : X ⟶ X') (g : Y ⟶ Y') :
    (f ⊗ₘ g) ≫ brC s X' Y' = brC s X Y ≫ (g ⊗ₘ f) := by
  letI := tpBraided s
  exact BraidedCategory.braiding_naturality f g

/-- **`karoubiMap ρ` is a braided monoidal functor** between the Karoubi envelopes, with
the braidings `β ≫ (f ⊗ e)` induced by `kaufS s` and `tpBraided s`. -/
noncomputable def karoubiRhoSBraided :
    letI := karoubiKaufBraided s (δ := δS s) rfl
    letI : BraidedCategory (Karoubi (TPComod K (s ^ 2))) := @braided _ _ _ (tpBraided s)
    (karoubiMap (rhoS s)).Braided :=
  letI := karoubiKaufBraided s (δ := δS s) rfl
  letI : BraidedCategory (Karoubi (TPComod K (s ^ 2))) := @braided _ _ _ (tpBraided s)
  { (karoubiRhoCore (qS_isUnit s) (δS_eq s) (pS_eq s)).toMonoidal with
    braided := fun P Q => by
      apply Karoubi.hom_ext
      show (rhoS s).map (P.p ⊗ₘ Q.p) ≫ (rhoS s).map ((β_ P Q).hom.f) =
        (β_ ((karoubiMap (rhoS s)).obj P) ((karoubiMap (rhoS s)).obj Q)).hom.f ≫
          (rhoS s).map (Q.p ⊗ₘ P.p)
      rw [@braiding_hom_f _ _ _ (kaufS s) P Q,
        @braiding_hom_f _ _ _ (tpBraided s) ((karoubiMap (rhoS s)).obj P)]
      erw [Functor.map_comp, rhoS_braiding, tpBraided_braiding_hom]
      simp only [rhoC_map_tensorHom, karoubiMap_obj_p, karoubiMap_obj_X, Category.assoc]
      erw [brC_naturality_assoc]
      rfl }

/-- **The Karoubi equivalence is braided monoidal.** -/
noncomputable def karoubiTLEquivComodBraided [IsDomain K]
    (hg : ∀ k : ℕ, IsUnit (qint (δS s) (k + 1))) :
    letI := karoubiKaufBraided s (δ := δS s) rfl
    letI : BraidedCategory (Karoubi (TPComod K (s ^ 2))) := @braided _ _ _ (tpBraided s)
    (karoubiTLEquivComod (qS_isUnit s) (δS_eq s) (pS_eq s) hg).functor.Braided :=
  karoubiRhoSBraided s

end KaroubiBraidedRho

section Examples
open QOU.HeckeTemperleyLieb.KaroubiBraided


/-- At `s = 2` over `ℚ` (`q = 2⁻²`) every Chebyshev number `[k + 1]` is a unit: the
`q`-integer `1 + q² + ⋯ + q^{2k}` is positive. -/
theorem isUnit_qint_A2 (k : ℕ) : IsUnit (qint (δS A2) (k + 1)) := by
  refine isUnit_qint_of_qs (qS_isUnit A2) (δS_eq A2) ?_
  refine isUnit_iff_ne_zero.mpr (ne_of_gt ?_)
  have h0 : (0 : ℚ) < ((A2⁻¹ : ℚˣ) : ℚ) := by simp [A2]
  unfold qs
  exact Finset.sum_pos (fun i _ => pow_pos (pow_pos h0 2) _) ⟨0, by simp⟩

/-- At `s = 2` over `ℚ` the Karoubi equivalence is a braided monoidal functor. -/
noncomputable example :
    letI := karoubiKaufBraided A2 (δ := δS A2) rfl
    letI : BraidedCategory (Karoubi (TPComod ℚ (A2 ^ 2))) := @braided _ _ _ (tpBraided A2)
    (karoubiTLEquivComod (qS_isUnit A2) (δS_eq A2) (pS_eq A2) isUnit_qint_A2).functor.Braided :=
  karoubiTLEquivComodBraided A2 isUnit_qint_A2

/-- **The R-matrix braiding of `TPComod ℚ 4` is not symmetric**: `c_{1,1} ∘ c_{1,1} ≠ 1`. -/
theorem brC_sq_ne_id_A2 : brC A2 ⟨1⟩ ⟨1⟩ ≫ brC A2 ⟨1⟩ ⟨1⟩ ≠ 𝟙 _ := by
  intro h
  haveI := rhoC_faithful (qS_isUnit A2) (δS_eq A2) (pS_eq A2)
  apply braiding_sq_ne_id_rat
  apply (rhoS A2).map_injective
  rw [Functor.map_comp, CategoryTheory.Functor.map_id]
  erw [rhoS_kauf_one_one]
  exact h

end Examples
end QOU.HeckeTemperleyLieb.TLRectFibre
