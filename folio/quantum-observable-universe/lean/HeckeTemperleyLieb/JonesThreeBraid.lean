import HeckeTemperleyLieb.SkeinTraceValues

/-!
# The Jones polynomial of a closed 3-braid from its Conway polynomial and its exponent sum

For a braid `b` on three strands with exponent sum `e`, over every commutative ring and at every unit `√t = s`,

  `t^{−e} V(b) = s^e + (t + 1 + t⁻¹) ((−s)^{−e} − ∇(b))`,

where `V` is the Jones polynomial and `∇` the Conway polynomial at `z = s − s⁻¹` of the closed braid (`jones_three_braid`).
For a knot `e` is even, and this is the formula of Jones 1985, Theorem 21:
`V(t) = t^{e/2} (1 + t^e + t + 1/t − t^{e/2 − 1} (1 + t + t²) Δ(t))` (`jones_three_braid_of_even`).

Both sides, as functions of `b`, satisfy the skein relation of the Hecke algebra on three strands and do not change when `b`
is conjugated. Such a function is determined by its values at unlinks (`BraidSkein.eq_zero_of_increasing`), here three values.

Cited result: s0273-0979-1985-15304-2#theorem:21 (closed-braid form)
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.OcneanuTraceAnyRing

variable {R : Type*} [CommRing R] {s : Rˣ}

/-! ## Theorem 21 -/

/-- **Jones 1985, Theorem 21, for every closed 3-braid** with exponent sum `e`:
`t^{−e} V = s^e + (t + 1 + t⁻¹) ((−s)^{−e} − ∇)`. -/
theorem jones_three_braid {V D : BraidClosure → R} (hV : IsJones s V) (hD : IsConway s D) (b : Braid 2) :
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 b)) : R) * V (close ⟨2, b⟩)
      = ↑(s ^ Multiplicative.toAdd (writhe 2 b))
        + ((s : R) ^ 2 + 1 + (↑s⁻¹ : R) ^ 2) * (↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 2 b)) - D (close ⟨2, b⟩)) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  rw [← sub_eq_zero]
  refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b =>
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 b)) : R) * V (close ⟨2, b⟩)
      - (↑(s ^ Multiplicative.toAdd (writhe 2 b)) + ((s : R) ^ 2 + 1 + (↑s⁻¹ : R) ^ 2)
        * (↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 2 b)) - D (close ⟨2, b⟩)))) ?_ ?_ ?_ b
  · intro β γ i
    have h1 := hV.skein 2 β γ i
    have h2 := hD.skein 2 β γ i
    have i1 : ((s⁻¹ ^ 2)⁻¹ : Rˣ) = s ^ 2 := by group
    simp only [writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul, i1, inv_neg, inv_inv, Units.val_neg]
    set F := (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 (β * γ))) : R)
    linear_combination F * h1 + ((s : R) ^ 2 + 1 + (↑s⁻¹ : R) ^ 2) * h2
  · intro i _ y
    simp only [writhe_mul_comm _ y, close_mul_comm _ y]
  · intro k w hw
    beta_reduce
    rw [hw.jones hV, hw.conway hD, hw.writhe_eq]
    have := hw.le
    interval_cases k <;> simp only [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_neg]
    · norm_num; linear_combination 2 * hi
    · norm_num; linear_combination ((s : R) - ↑s⁻¹) * hi
    · norm_num; linear_combination -((s : R) * ↑s⁻¹ + 1) * hi

/-- The sign `(−1)^{p − 1}` of a closed braid on `m + 1` strands with exponent sum `e` is `(−1)^{e + m}`. -/
theorem closureSign_eq_writhe (m : ℕ) (b : Braid m) :
    closureSign (close ⟨m, b⟩) = ((-1 : ℤˣ) ^ Multiplicative.toAdd (writhe m b) : ℤˣ) * (-1) ^ m := by
  rw [closureSign_close, braidSign]
  congr 2
  have h : (Equiv.Perm.sign.comp (permHom m)) = (zpowersHom ℤˣ (-1)).comp (writhe m) := hom_ext fun i => by
    simp only [MonoidHom.comp_apply, permHom_σ, sign_genPerm, writhe_σ, zpowersHom_apply, toAdd_ofAdd, zpow_one]
  exact DFunLike.congr_fun h b

/-- The exponent sum of a 3-braid whose closure is a knot is even. -/
theorem even_writhe_of_knot {b : Braid 2} (hb : components (close ⟨2, b⟩) = 1) :
    Even (Multiplicative.toAdd (writhe 2 b)) := by
  have h := closureSign_eq_writhe 2 b
  rw [closureSign_eq, hb, Nat.sub_self, pow_zero] at h
  by_contra h'
  have h1 : (-1 : ℤˣ) ^ Multiplicative.toAdd (writhe 2 b) = -1 := Int.negOnePow_odd _ (Int.not_even_iff_odd.1 h')
  rw [h1] at h
  norm_num at h

/-- **Jones 1985, Theorem 21, as printed, on closed braids.** For a closed 3-braid with even exponent sum `e`, so for every
knot (`even_writhe_of_knot`): `V = t^{e/2} (1 + t^e + t + 1/t − t^{e/2 − 1} (1 + t + t²) ∇)`, with `t = s²`. -/
theorem jones_three_braid_of_even {V D : BraidClosure → R} (hV : IsJones s V) (hD : IsConway s D) {b : Braid 2}
    {k : ℤ} (hk : Multiplicative.toAdd (writhe 2 b) = 2 * k) :
    V (close ⟨2, b⟩) = ↑((s ^ 2) ^ k) * (1 + ↑((s ^ 2) ^ (2 * k)) + (↑(s ^ 2) : R) + ↑(s ^ 2)⁻¹
      - ↑((s ^ 2) ^ (k - 1)) * (1 + (↑(s ^ 2) : R) + (↑(s ^ 2) : R) ^ 2) * D (close ⟨2, b⟩)) := by
  have h := jones_three_braid hV hD b
  set u := (s ^ 2) ^ k
  have a1 : (s⁻¹ ^ 2) ^ (2 * k) = u⁻¹ ^ 2 := by simp only [u]; group
  have a2 : s ^ (2 * k) = u := by simp only [u]; rw [zpow_mul]; rfl
  have a3 : (-s⁻¹) ^ (2 * k) = u⁻¹ := by rw [(even_two_mul k).neg_zpow, inv_zpow, a2]
  have a4 : (s ^ 2) ^ (2 * k) = u ^ 2 := by simp only [u]; group
  have a5 : (s ^ 2) ^ (k - 1) = u * s⁻¹ ^ 2 := by simp only [u]; rw [zpow_sub_one, inv_pow]
  have a6 : ((s ^ 2)⁻¹ : Rˣ) = s⁻¹ ^ 2 := (inv_pow s 2).symm
  rw [hk, a1, a2, a3] at h
  rw [a4, a5, a6]
  simp only [Units.val_mul, Units.val_pow_eq_pow_val] at h ⊢
  have hu : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  set v := V (close ⟨2, b⟩)
  set d := D (close ⟨2, b⟩)
  linear_combination (u : R) ^ 2 * h + (-(((u : R) * ↑u⁻¹ + 1) * v) + u * ((s : R) ^ 2 + 1 + (↑s⁻¹ : R) ^ 2)) * hu
    + (u : R) ^ 2 * d * ((s : R) * ↑s⁻¹ + 1) * (1 + (s : R) ^ 2) * hi

end QOU.LinkCarrier
