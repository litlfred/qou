import MathlibExt.QuantumCoordinate.Integrable

/-!
# The tensor product of integrable modules of a quantum group

* `IntMod.tg_rel`: the operators `Δ(E_i)`, `Δ(F_i)`, `Δ(K_i)` on `V ⊗ W` satisfy the relations of the quantum group;
* `IntMod.tens`: the tensor product of two integrable modules is integrable.

*Idea.* The Serre relation for a sum `a + b` follows from those for `a` and `b` if `b_i a_i = q_i² a_i b_i`, `b_i a_j = q_i^{a_{ij}} a_j b_i` and
`b_j a_i = q_i^{a_{ij}} a_i b_j` (`serre_add`). This is an identity of noncommutative polynomials for `a_{ij} = 0, −1, −2`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 3.1.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good pp UqG S S4)

variable {K : Type*} [CommRing K]

section Serre

variable {A : Type*} [Ring A] [Algebra K A] {a a' b b' : A} {p u : K}

/-- The cubic Serre relation for `a + b`, `a' + b'`, when the `b`'s commute with the `a`'s up to scalars. -/
theorem S_add (hu : u * p = 1) (h1 : b * a = u ^ 2 • (a * b)) (h2 : b * a' = p • (a' * b)) (h3 : b' * a = p • (a * b'))
    (ha : S p a a' = 0) (hb : S p b b' = 0) : S p (a + b) (a' + b') = 0 := by
  have e1 : ∀ z, b * (a * z) = u ^ 2 • (a * (b * z)) := fun z => by rw [← mul_assoc, h1, smul_mul_assoc, mul_assoc]
  have e2 : ∀ z, b * (a' * z) = p • (a' * (b * z)) := fun z => by rw [← mul_assoc, h2, smul_mul_assoc, mul_assoc]
  have e3 : ∀ z, b' * (a * z) = p • (a * (b' * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have ha' := ha
  have hb' := hb
  simp only [S, mul_assoc] at ha' hb'
  simp only [S, add_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_assoc, h1, h2, h3, e1, e2, e3, smul_add]
  linear_combination (norm := module) ha' + hb' + (-p^2*u - p) • (hu • (a * (b * b'))) + (p*u + 1) • (hu • (a * (a' * b))) + (p*u + 1) • (hu • (a * (b' * b))) + (-p^2*u - p) • (hu • (a' * (a * b)))

/-- The quartic Serre relation for `a + b`, `a' + b'`. -/
theorem S4_add (hu : u * p = 1) (h1 : b * a = u ^ 2 • (a * b)) (h2 : b * a' = p ^ 2 • (a' * b)) (h3 : b' * a = p ^ 2 • (a * b'))
    (ha : S4 p a a' = 0) (hb : S4 p b b' = 0) : S4 p (a + b) (a' + b') = 0 := by
  have e1 : ∀ z, b * (a * z) = u ^ 2 • (a * (b * z)) := fun z => by rw [← mul_assoc, h1, smul_mul_assoc, mul_assoc]
  have e2 : ∀ z, b * (a' * z) = p ^ 2 • (a' * (b * z)) := fun z => by rw [← mul_assoc, h2, smul_mul_assoc, mul_assoc]
  have e3 : ∀ z, b' * (a * z) = p ^ 2 • (a * (b' * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have ha' := ha
  have hb' := hb
  simp only [S4, mul_assoc] at ha' hb'
  simp only [S4, add_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_assoc, h1, h2, h3, e1, e2, e3, smul_add]
  linear_combination (norm := module) ha' + hb' + (p^7*u^3 + p^6*u^2 - p^3*u - p^2) • (hu • (a * (a * (b * b')))) + (p^3*u^3 + p^3*u + p^2*u^2 + p^2 + p*u + 1) • (hu • (a * (a * (a' * b)))) + (-p^5*u^3 - p^4*u^2 + p*u + 1) • (hu • (a * (a * (b' * b)))) + (-p^5*u^3 - p^4*u^2 - p^3*u^3 - p^3*u - p^2*u^2 - p^2) • (hu • (a * (b * (b * b')))) + (p^5*u^3 + p^5*u + p^4*u^2 + p^4 + p^3*u^3 + p^3*u + p^2*u^2 + p^2 + p*u^3 + p*u + u^2 + 1) • (hu • (a * (b * (b' * b)))) + (-p^5*u^3 - p^5*u - p^4*u^2 - p^4 - p^3*u^3 - p^3*u - p^2*u^2 - p^2 - p*u^3 - p*u - u^2 - 1) • (hu • (a * (a' * (a * b)))) + (p^5*u^3 + p^4*u^2 - p*u - 1) • (hu • (a * (a' * (b * b)))) + (-p^3*u^3 - p^3*u - p^2*u^2 - p^2 - p*u - 1) • (hu • (a * (b' * (b * b)))) + (p^5*u^3 + p^4*u^2 + p^3*u^3 + p^3*u + p^2*u^2 + p^2) • (hu • (a' * (a * (a * b)))) + (-p^7*u^3 - p^6*u^2 + p^3*u + p^2) • (hu • (a' * (a * (b * b))))

/-- Commuting factors in front. -/
theorem S_scale {k k' x y : A} (h1 : Commute k k') (h2 : Commute k x) (h3 : Commute k y) (h4 : Commute k' x)
    (h : S p x y = 0) : S p (k * x) (k' * y) = 0 := by
  have e : S p (k * x) (k' * y) = k * k * k' * S p x y := by
    have a1 : (k * x) * (k * x) * (k' * y) = k * k * k' * (x * x * y) := by
      rw [show (k * x) * (k * x) = k * k * (x * x) by rw [h2.symm.mul_mul_mul_comm], (h4.symm.mul_left h4.symm).mul_mul_mul_comm]
    have a2 : (k * x) * (k' * y) * (k * x) = k * k * k' * (x * y * x) := by
      rw [h4.symm.mul_mul_mul_comm, (h2.symm.mul_left h3.symm).mul_mul_mul_comm, mul_assoc k k' k, ← h1.eq]; simp only [mul_assoc]
    have a3 : (k' * y) * ((k * x) * (k * x)) = k * k * k' * (y * (x * x)) := by
      rw [show (k * x) * (k * x) = k * k * (x * x) by rw [h2.symm.mul_mul_mul_comm], (h3.symm.mul_right h3.symm).mul_mul_mul_comm,
        (h1.mul_left h1).eq]
    simp only [S, a1, a2, a3, mul_sub, mul_add, mul_smul_comm]
  rw [e, h, mul_zero]

theorem S4_scale {k k' x y : A} (h1 : Commute k k') (h2 : Commute k x) (h3 : Commute k y) (h4 : Commute k' x)
    (h : S4 p x y = 0) : S4 p (k * x) (k' * y) = 0 := by
  have hk2 : (k * x) * (k * x) = k * k * (x * x) := by rw [h2.symm.mul_mul_mul_comm]
  have hk3 : (k * x) * (k * x) * (k * x) = k * k * k * (x * x * x) := by rw [hk2, (h2.symm.mul_left h2.symm).mul_mul_mul_comm]
  have hy : (k * x) * (k' * y) = k * k' * (x * y) := h4.symm.mul_mul_mul_comm _ _
  have e : S4 p (k * x) (k' * y) = k * k * k * k' * S4 p x y := by
    have a1 : (k * x) * (k * x) * (k * x) * (k' * y) = k * k * k * k' * (x * x * x * y) := by
      rw [hk3, ((h4.symm.mul_left h4.symm).mul_left h4.symm).mul_mul_mul_comm]
    have a2 : (k * x) * (k * x) * (k' * y) * (k * x) = k * k * k * k' * (x * x * y * x) := by
      rw [hk2, (h4.symm.mul_left h4.symm).mul_mul_mul_comm, ((h2.symm.mul_left h2.symm).mul_left h3.symm).mul_mul_mul_comm,
        mul_assoc (k * k) k' k, ← h1.eq]; simp only [mul_assoc]
    have a3 : (k * x) * (k' * y) * (k * x) * (k * x) = k * k * k * k' * (x * y * x * x) := by
      rw [mul_assoc, hk2, hy, ((h2.symm.mul_right h2.symm).mul_left (h3.symm.mul_right h3.symm)).mul_mul_mul_comm, mul_assoc k k',
        ← (h1.mul_left h1).eq]
      simp only [mul_assoc]
    have a4 : (k' * y) * ((k * x) * (k * x) * (k * x)) = k * k * k * k' * (y * (x * x * x)) := by
      rw [hk3, ((h3.symm.mul_right h3.symm).mul_right h3.symm).mul_mul_mul_comm, ((h1.mul_left h1).mul_left h1).eq]
    simp only [S4, a1, a2, a3, a4, mul_sub, mul_add, mul_smul_comm]
  rw [e, h, mul_zero]

variable {I : Type*} {C : SymmCartan I} {q : Kˣ} (hC : Laced C)
include hC

/-- The quantum Serre relation for sums. -/
theorem serre_add {i j : I} (hij : i ≠ j) {a a' b b' : A} (h1 : b * a = pz (q ^ C.d i) 2 • (a * b))
    (h2 : b * a' = pz (q ^ C.d i) (C.A i j) • (a' * b)) (h3 : b' * a = pz (q ^ C.d i) (C.A i j) • (a * b'))
    (ha : serreElt C q i j a a' = 0) (hb : serreElt C q i j b b' = 0) : serreElt C q i j (a + b) (a' + b') = 0 := by
  have hq : ((q ^ C.d i : Kˣ) : K) * pp C q i = 1 := Lusztig.q_pp i
  have e2 : pz (q ^ C.d i) 2 = ((q ^ C.d i : Kˣ) : K) ^ 2 := pz_nat (q ^ C.d i) 2
  have m1 : pz (q ^ C.d i) (-1) = pp C q i := pz_neg_one _
  have m2 : pz (q ^ C.d i) (-2) = pp C q i ^ 2 := pz_neg_nat (q ^ C.d i) 2
  rw [e2] at h1
  rcases hC.entry i j hij with h | h | ⟨h, -⟩
  · rw [Lusztig.ser_zero h] at *
    rw [h, pz_zero, one_smul] at h2 h3
    simp only [add_mul, mul_add, ha, hb, h2, h3]; abel
  · rw [Lusztig.ser_one h] at *
    rw [h, m1] at h2 h3
    exact S_add hq h1 h2 h3 ha hb
  · rw [Lusztig.ser_two h] at *
    rw [h, m2] at h2 h3
    exact S4_add hq h1 h2 h3 ha hb

theorem serre_scale {i j : I} (hij : i ≠ j) {k k' x y : A} (h1 : Commute k k') (h2 : Commute k x) (h3 : Commute k y) (h4 : Commute k' x) (h : serreElt C q i j x y = 0) : serreElt C q i j (k * x) (k' * y) = 0 := by
  rcases hC.entry i j hij with h0 | h0 | ⟨h0, -⟩
  · rw [Lusztig.ser_zero h0] at *
    rw [h4.symm.mul_mul_mul_comm, h3.symm.mul_mul_mul_comm, h, h1.eq]
  · rw [Lusztig.ser_one h0] at *; exact S_scale h1 h2 h3 h4 h
  · rw [Lusztig.ser_two h0] at *; exact S4_scale h1 h2 h3 h4 h

end Serre

namespace IntMod

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {q : Kˣ}
variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (M : IntMod C q V) (M' : IntMod C q W)

theorem l_e (i j : I) : (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) * M.g.e j =
    pz (q ^ C.d i) (-C.A i j) • (M.g.e j * ((M.g.k i)⁻¹ : (Module.End K V)ˣ)) := by
  have := (M.rel.ke i j).inv'; rw [pz_pow, mul_neg]; exact this
theorem l_f (i j : I) : (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) * M.g.f j =
    pz (q ^ C.d i) (C.A i j) • (M.g.f j * ((M.g.k i)⁻¹ : (Module.End K V)ˣ)) := by
  have := (M.rel.kf i j).inv'; rw [neg_neg] at this; rw [pz_pow]; exact this

omit [DecidableEq I] in
theorem pz_symm (i j : I) (n : ℤ) : pz (q ^ C.d i) (n * C.A i j) = pz (q ^ C.d j) (n * C.A j i) := by
  rw [pz_pow, pz_pow]; congr 1; linear_combination n * C.symm i j

variable (G : Gen q) (hC : Laced C)

/-- The generators on `V ⊗ W`. -/
noncomputable def tg : Gens I (Module.End K (V ⊗[K] W)) where
  e i := IntSl2.tE (M.sl G i) (M'.sl G i)
  f i := IntSl2.tF (M.sl G i) (M'.sl G i)
  k i := ⟨TensorProduct.map (M.sl G i).k (M'.sl G i).k, TensorProduct.map (M.sl G i).l (M'.sl G i).l,
    ((M.sl G i).tens (M'.sl G i)).kl, ((M.sl G i).tens (M'.sl G i)).lk⟩

theorem tg_e (i : I) : (M.tg M' G).e i = TensorProduct.map (M.g.e i) 1 + TensorProduct.map (M.g.k i : Module.End K V) (M'.g.e i) := rfl
theorem tg_f (i : I) : (M.tg M' G).f i = TensorProduct.map 1 (M'.g.f i) +
    TensorProduct.map (M.g.f i) (((M'.g.k i)⁻¹ : (Module.End K W)ˣ) : Module.End K W) := add_comm _ _
theorem tg_k (i : I) : ((M.tg M' G).k i : Module.End K (V ⊗[K] W)) =
    TensorProduct.map (M.g.k i : Module.End K V) (M'.g.k i : Module.End K W) := rfl

theorem ll (i j : I) : Commute ((((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V)) ((((M.g.k j)⁻¹ : (Module.End K V)ˣ) : Module.End K V)) :=
  Lusztig.ll M.rel i j

omit [DecidableEq I] in
/-- `x ↦ x ⊗ 1` and `x ↦ 1 ⊗ x` keep the quantum Serre relations. -/
theorem serre_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] (φ : A →ₐ[K] B) {i j : I} {x y : A}
    (h : serreElt C q i j x y = 0) : serreElt C q i j (φ x) (φ y) = 0 := by
  have := congrArg φ h
  simpa only [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow, map_zero] using this

omit [DecidableEq I] in
theorem serre_left {i j : I} {x y : Module.End K V} (h : serreElt C q i j x y = 0) :
    serreElt C q i j (TensorProduct.map x (1 : Module.End K W)) (TensorProduct.map y (1 : Module.End K W)) = 0 := by
  have e : ∀ x : Module.End K V, Module.End.rTensorAlgHom K V W x = TensorProduct.map x (1 : Module.End K W) := fun x => rfl
  have h1 := serre_map (Module.End.rTensorAlgHom K V W) h
  rwa [e, e] at h1
omit [DecidableEq I] in
theorem serre_right {i j : I} {x y : Module.End K W} (h : serreElt C q i j x y = 0) :
    serreElt C q i j (TensorProduct.map (1 : Module.End K V) x) (TensorProduct.map (1 : Module.End K V) y) = 0 := by
  have e : ∀ x : Module.End K W, Module.End.lTensorAlgHom K W V x = TensorProduct.map (1 : Module.End K V) x := fun x => rfl
  have h1 := serre_map (Module.End.lTensorAlgHom K W V) h
  rwa [e, e] at h1

theorem map_split (f : Module.End K V) (g : Module.End K W) :
    TensorProduct.map f g = TensorProduct.map f 1 * TensorProduct.map 1 g ∧
      TensorProduct.map f g = TensorProduct.map 1 g * TensorProduct.map f 1 := by
  rw [← TensorProduct.map_mul, ← TensorProduct.map_mul]; simp

theorem map_comm_left {f f' : Module.End K V} (h : Commute f f') :
    Commute (TensorProduct.map f (1 : Module.End K W)) (TensorProduct.map f' (1 : Module.End K W)) := by
  rw [Commute, SemiconjBy, ← TensorProduct.map_mul, ← TensorProduct.map_mul, h.eq]
theorem map_comm_right {f f' : Module.End K W} (h : Commute f f') :
    Commute (TensorProduct.map (1 : Module.End K V) f) (TensorProduct.map (1 : Module.End K V) f') := by
  rw [Commute, SemiconjBy, ← TensorProduct.map_mul, ← TensorProduct.map_mul, h.eq]
theorem map_comm_mix (f : Module.End K V) (g : Module.End K W) :
    Commute (TensorProduct.map f (1 : Module.End K W)) (TensorProduct.map (1 : Module.End K V) g) :=
  (map_split f g).1.symm.trans (map_split f g).2

include hC in
theorem tg_rel : IsUq C q (rr C q) (M.tg M' G) where
  kk i j := Units.ext (by
    change TensorProduct.map _ _ * TensorProduct.map _ _ = TensorProduct.map _ _ * TensorProduct.map _ _
    rw [← TensorProduct.map_mul, ← TensorProduct.map_mul]
    exact congrArg₂ _ (M.k_comm i j) (M'.k_comm i j))
  ke i j := by
    change _ = pz q _ • _
    rw [← pz_pow, tg_k, tg_e, mul_add, add_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul,
      ← TensorProduct.map_mul, M.k_e, M'.k_e, M.k_comm, TensorProduct.map_smul_left, TensorProduct.map_smul_right, smul_add, one_mul, mul_one]
  kf i j := by
    change _ = pz q _ • _
    have h : (M'.g.k i : Module.End K W) * ((M'.g.k j)⁻¹ : (Module.End K W)ˣ) = ((M'.g.k j)⁻¹ : (Module.End K W)ˣ) * M'.g.k i :=
      Lusztig.kl M'.rel i j
    rw [← mul_neg, ← pz_pow, tg_k, tg_f, mul_add, add_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul,
      ← TensorProduct.map_mul, M.k_f, M'.k_f, h, TensorProduct.map_smul_left, TensorProduct.map_smul_right, smul_add, one_mul, mul_one]
  ef i j := by
    have h1 := M.rel.ef i j
    have h2 := M'.rel.ef i j
    have h3 := M.k_f i j
    have h4 := M'.l_e j i
    have h5 : pz (q ^ C.d i) (-C.A i j) = pz (q ^ C.d j) (-C.A j i) := by simpa using pz_symm (C := C) (q := q) i j (-1)
    have e : (M.tg M' G).e i * (M.tg M' G).f j - (M.tg M' G).f j * (M.tg M' G).e i =
        TensorProduct.map (M.g.e i * M.g.f j - M.g.f j * M.g.e i) (((M'.g.k j)⁻¹ : (Module.End K W)ˣ) : Module.End K W) +
        TensorProduct.map (M.g.k i : Module.End K V) (M'.g.e i * M'.g.f j - M'.g.f j * M'.g.e i) := by
      rw [tg_e, tg_f]
      simp only [mul_add, add_mul, ← TensorProduct.map_mul, one_mul, mul_one, h3, h4, h5, TensorProduct.map_smul_left,
        TensorProduct.map_smul_right, sub_eq_add_neg, TensorProduct.map_add_left, TensorProduct.map_add_right]
      rw [← neg_one_smul K (M.g.f j * M.g.e i), ← neg_one_smul K (M'.g.f j * M'.g.e i), TensorProduct.map_smul_left,
        TensorProduct.map_smul_right]
      module
    rw [e, h1, h2]
    by_cases hij : i = j
    · subst hij
      rw [if_pos rfl, if_pos rfl, if_pos rfl, TensorProduct.map_smul_left, TensorProduct.map_smul_right, ← smul_add]
      congr 1
      change _ = TensorProduct.map (M.g.k i : Module.End K V) (M'.g.k i : Module.End K W) -
        TensorProduct.map (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) (((M'.g.k i)⁻¹ : (Module.End K W)ˣ) : Module.End K W)
      refine TensorProduct.ext' fun v w => ?_
      simp only [LinearMap.add_apply, LinearMap.sub_apply, map_tmul, sub_tmul, tmul_sub]; abel
    · rw [if_neg hij, if_neg hij, if_neg hij]; simp
  se i j hij := by
    have h2 := M.k_e i i
    rw [C.diag] at h2
    have h3 := M.k_e j i
    have h4 : pz (q ^ C.d i) (C.A i j) = pz (q ^ C.d j) (C.A j i) := by simpa using pz_symm (C := C) (q := q) i j 1
    rw [tg_e, tg_e]
    refine serre_add hC hij ?_ ?_ ?_ ?_ ?_
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, h2, one_mul, mul_one, TensorProduct.map_smul_left]
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, M.k_e, one_mul, mul_one, TensorProduct.map_smul_left]
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, h3, one_mul, mul_one, TensorProduct.map_smul_left, h4]
    · exact serre_left (M.rel.se i j hij)
    · rw [(map_split (M.g.k i : Module.End K V) (M'.g.e i)).1, (map_split (M.g.k j : Module.End K V) (M'.g.e j)).1]
      exact serre_scale hC hij (map_comm_left (M.k_comm i j)) (map_comm_mix _ _) (map_comm_mix _ _) (map_comm_mix _ _)
        (serre_right (M'.rel.se i j hij))
  sf i j hij := by
    have h2 := M'.l_f i i
    rw [C.diag] at h2
    have h3 := M'.l_f j i
    have h4 : pz (q ^ C.d i) (C.A i j) = pz (q ^ C.d j) (C.A j i) := by simpa using pz_symm (C := C) (q := q) i j 1
    rw [tg_f, tg_f]
    refine serre_add hC hij ?_ ?_ ?_ ?_ ?_
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, h2, one_mul, mul_one, TensorProduct.map_smul_right]
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, M'.l_f, one_mul, mul_one, TensorProduct.map_smul_right]
    · rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, h3, one_mul, mul_one, TensorProduct.map_smul_right, h4]
    · exact serre_right (M'.rel.sf i j hij)
    · rw [(map_split (M.g.f i) (((M'.g.k i)⁻¹ : (Module.End K W)ˣ) : Module.End K W)).2,
        (map_split (M.g.f j) (((M'.g.k j)⁻¹ : (Module.End K W)ˣ) : Module.End K W)).2]
      exact serre_scale hC hij (map_comm_right (M'.ll i j)) (map_comm_mix _ _).symm (map_comm_mix _ _).symm (map_comm_mix _ _).symm
        (serre_left (M.rel.sf i j hij))

/-- **The tensor product of integrable modules.** -/
noncomputable def tens : IntMod C q (V ⊗[K] W) where
  g := M.tg M' G
  rel := M.tg_rel M' G hC
  span i := ((M.sl G i).tens (M'.sl G i)).span
  nilE i := ((M.sl G i).tens (M'.sl G i)).nilE
  nilF i := ((M.sl G i).tens (M'.sl G i)).nilF

theorem tens_sl (i : I) : (M.tens M' G hC).sl G i = (M.sl G i).tens (M'.sl G i) := rfl

theorem tens_T (i : I) (z : V ⊗[K] W) :
    (M.tens M' G hC).T G i z = IntSl2.Th (M.sl G i) (M'.sl G i) (TensorProduct.map (M.T G i) (M'.T G i) z) :=
  IntSl2.T_tens (M.sl G i) (M'.sl G i) (G.i i) z

end IntMod

end MathlibExt.QuantumCoordinate
