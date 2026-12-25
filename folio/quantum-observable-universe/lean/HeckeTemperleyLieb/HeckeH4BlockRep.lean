import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# QOU.Machinery.HeckeH4BlockRep — the three matrix blocks of H₄(q)

Wenzl-bridge **A2-s2** (bean `qou-xzaq`, approach `qou-pk7l`, milestone
`qou-lv5t`): the Hoefsmit seminormal matrix data for the three
higher-dimensional Wedderburn blocks of the rank-4 Iwahori–Hecke algebra
$H_4(q)$ — partitions $(2,2)$ (2-dimensional), $(3,1)$ (3-dimensional)
and $(2,1,1)$ (3-dimensional).  Together with the two characters
$\chi_+ : \sigma_i \mapsto q$ (partition $(4)$) and
$\chi_- : \sigma_i \mapsto -q^{-1}$ (partition $(1^4)$) these are the
block *data* of $H_4(q) \cong K \times K \times M_2 \times M_3 \times M_3$.

Convention: Hecke quadratic $S^2 = (q - q^{-1})\,S + 1$, eigenvalues
$q$ and $-q^{-1}$; each $2\times 2$ mixing block is b-normalized
($b$-entry $= 1$, $\det = -1$, trace $= q - q^{-1}$), the
`HeckeH3BlockRep.S1` pattern.  Two mixing blocks occur:

* the **axial-distance $-2$** block — *identical* to
  `QOU.Machinery.H3.S1` (`HeckeH3BlockRep`), it is the $\sigma_1$-edge
  mixing block of all three partitions here; genericity denominator
  $q^2 + 1$;
* the **axial-distance $-3$** block — the $\sigma_2$-edge of $(3,1)$
  and $(2,1,1)$, with $a = -1/(q(q^4+q^2+1))$,
  $c = (q^2+1)^2(q^4+1)/(q^4+q^2+1)^2$, $d = q^5/(q^4+q^2+1)$; this is
  where the $[4]$-type factor $q^4 + 1$ enters the rank-4 picture
  (matching its appearance in the determinant of the 24×24 coordinate
  matrix).

For each block we prove, as sorry-free matrix identities: the Hecke
quadratic for $S_0, S_1, S_2$, both adjacent braid relations
$S_0 S_1 S_0 = S_1 S_0 S_1$ and $S_1 S_2 S_1 = S_2 S_1 S_2$, and the
far commutation $S_0 S_2 = S_2 S_0$.

Data provenance: derived and verified symbolically (sympy, exact over
$\mathbb{Q}(q)$) in `computations/h4_wedderburn/` (`derive.py` →
`hecke-h4-wedderburn-seminormal.data.json`; human summary
`docs/audits/2026-07-19-h4-wedderburn-seminormal-data.md`).  Every
matrix entry below is transcribed from that data file.

Base ring (§7c): any commutative ring, with `Ring.inverse`; no
archimedean construct.  Genericity hypotheses as needed per theorem:
`q`, `q ^ 2 + 1`, `q ^ 4 + q ^ 2 + 1` are units.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01239526
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001
-/

namespace QOU.Machinery.H4

variable {R : Type*} [CommRing R]

/-! ## Partition (2,2) — 2-dimensional block

Tableaux order `[12|34], [13|24]`. -/

/-- $(2,2)$ block, $S_0 = \mathrm{diag}(q, -q^{-1})$. -/
noncomputable def S0_22 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.of ![![q, 0], ![0, -(Ring.inverse q)]]

/-- $(2,2)$ block, $S_1$ — the axial-distance $-2$ mixing block,
    *identical* to `QOU.Machinery.H3.S1` (`HeckeH3BlockRep`). -/
noncomputable def S1_22 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.of ![![-((Ring.inverse (q ^ 2 + 1)) * (Ring.inverse q)), 1],
              ![(q ^ 4 + q ^ 2 + 1) * (Ring.inverse (q ^ 2 + 1)) ^ 2, q ^ 3 * (Ring.inverse (q ^ 2 + 1))]]

/-- $(2,2)$ block, $S_2 = \mathrm{diag}(q, -q^{-1}) = S_0$. -/
noncomputable def S2_22 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.of ![![q, 0], ![0, -(Ring.inverse q)]]

/-- $(2,2)$: $S_0$ satisfies the Hecke quadratic (sorry-free). -/
theorem S0_22_hecke (q : R) (hq : IsUnit q) :
    S0_22 q * S0_22 q = (q - (Ring.inverse q)) • S0_22 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_22, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e1
  · linear_combination (1) * e1

/-- $(2,2)$: $S_1$ satisfies the Hecke quadratic (sorry-free). -/
theorem S1_22_hecke (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S1_22 q * S1_22 q = (q - (Ring.inverse q)) • S1_22 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_22, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (-q^5*(Ring.inverse q)*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A)^2
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2 - q^2*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - q*A*(Ring.inverse q)^3*(Ring.inverse A)^2
      + q*(Ring.inverse q)^3*(Ring.inverse A) - q*(Ring.inverse q)*(Ring.inverse A)^2 - q*(Ring.inverse q)*(Ring.inverse A) + q*(Ring.inverse q) - A*(Ring.inverse q)^2*(Ring.inverse A)^2 + (Ring.inverse q)^2*(Ring.inverse A) - (Ring.inverse A)^2
      + 1) * e1 + (-q^2*(Ring.inverse q)^2*(q*(Ring.inverse q)*(Ring.inverse A) - A*(Ring.inverse A) - (Ring.inverse q)^2*(Ring.inverse A) - 1)) * e2 + (-(Ring.inverse q)^2*(Ring.inverse A)^2*(q^4
      + q^2*A + 1)) * hA
  · linear_combination (-q^3*(Ring.inverse A) + q + A*(Ring.inverse q)*(Ring.inverse A) - (Ring.inverse q)) * e1 + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * e2
      + (-(Ring.inverse q)*(Ring.inverse A)*(q - 1)*(q + 1)) * hA
  · linear_combination (-(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*(Ring.inverse A) - q - A*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse q))) * e1
      + (q*(Ring.inverse q)*(Ring.inverse A)^2*(q - (Ring.inverse q))*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-(Ring.inverse q)*(Ring.inverse A)^3*(q - 1)*(q
      + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * hA
  · linear_combination (-q^6*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 + q^4*(Ring.inverse A)
      + q^3*A*(Ring.inverse q)*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - (Ring.inverse A)^2 + 1) * e1
      + (q*(Ring.inverse q)*(q^4*(Ring.inverse A) - q^3*(Ring.inverse q)*(Ring.inverse A) + A*(Ring.inverse A) + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^2*(q^4 + A + 1)) * hA

/-- $(2,2)$: $S_2$ satisfies the Hecke quadratic (sorry-free). -/
theorem S2_22_hecke (q : R) (hq : IsUnit q) :
    S2_22 q * S2_22 q = (q - (Ring.inverse q)) • S2_22 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S2_22, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e1
  · linear_combination (1) * e1

/-- $(2,2)$: braid relation $S_0 S_1 S_0 = S_1 S_0 S_1$ (sorry-free). -/
theorem S0_S1_braid_22 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S0_22 q * S1_22 q * S0_22 q = S1_22 q * S0_22 q * S1_22 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_22, S1_22, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (-(Ring.inverse q)*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)*(Ring.inverse A) - q^3*(Ring.inverse q) + q^2*(Ring.inverse A) - q^2 + (Ring.inverse A))) * e1
      + (q^4*(Ring.inverse q)^3*(Ring.inverse A)) * e2 + (-q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA
  · linear_combination (-q*(Ring.inverse q)*(A*(Ring.inverse A) - 1)) * e1 + (q^2*(Ring.inverse q)^2) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)) * hA
  · linear_combination (-q*(Ring.inverse q)*(Ring.inverse A)^2*(A*(Ring.inverse A) - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * e1
      + (q^2*(Ring.inverse q)^2*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^3*(q^2 - q + 1)*(q^2 + q
      + 1)) * hA
  · linear_combination (q*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)^3*(Ring.inverse A) - q^3*(Ring.inverse q)^3 + q^3*(Ring.inverse q)*(Ring.inverse A)
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse q)^2 + q^2*(Ring.inverse A) + q*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse A))) * e1 + (-q^5*(Ring.inverse q)^4*(Ring.inverse A)) * e2
      + (q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA

/-- $(2,2)$: braid relation $S_1 S_2 S_1 = S_2 S_1 S_2$ (sorry-free). -/
theorem S1_S2_braid_22 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S1_22 q * S2_22 q * S1_22 q = S2_22 q * S1_22 q * S2_22 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_22, S2_22, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination ((Ring.inverse q)*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)*(Ring.inverse A) - q^3*(Ring.inverse q) + q^2*(Ring.inverse A) - q^2 + (Ring.inverse A))) * e1
      + (-q^4*(Ring.inverse q)^3*(Ring.inverse A)) * e2 + (q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA
  · linear_combination (q*(Ring.inverse q)*(A*(Ring.inverse A) - 1)) * e1 + (-q^2*(Ring.inverse q)^2) * e2 + (q*(Ring.inverse q)*(Ring.inverse A)) * hA
  · linear_combination (q*(Ring.inverse q)*(Ring.inverse A)^2*(A*(Ring.inverse A) - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * e1
      + (-q^2*(Ring.inverse q)^2*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (q*(Ring.inverse q)*(Ring.inverse A)^3*(q^2 - q + 1)*(q^2 + q
      + 1)) * hA
  · linear_combination (-q*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)^3*(Ring.inverse A) - q^3*(Ring.inverse q)^3 + q^3*(Ring.inverse q)*(Ring.inverse A)
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse q)^2 + q^2*(Ring.inverse A) + q*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse A))) * e1 + (q^5*(Ring.inverse q)^4*(Ring.inverse A)) * e2
      + (-q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA

/-- $(2,2)$: far commutation $S_0 S_2 = S_2 S_0$ (trivial here — both
    diagonal; sorry-free). -/
theorem S0_S2_comm_22 (q : R) :
    S0_22 q * S2_22 q = S2_22 q * S0_22 q := by
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_22, S2_22, Matrix.mul_apply, Fin.sum_univ_two]

/-! ## Partition (3,1) — 3-dimensional block

Tableaux order `[123|4], [124|3], [134|2]`. -/

/-- $(3,1)$ block, $S_0 = \mathrm{diag}(q, q, -q^{-1})$. -/
noncomputable def S0_31 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![q, 0, 0], ![0, q, 0], ![0, 0, -(Ring.inverse q)]]

/-- $(3,1)$ block, $S_1 = (q) \oplus$ [axial-distance $-2$ mixing block
    on rows 2–3] — the mixing block is `HeckeH3BlockRep.S1`. -/
noncomputable def S1_31 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![q, 0, 0],
              ![0, -((Ring.inverse (q ^ 2 + 1)) * (Ring.inverse q)), 1],
              ![0, (q ^ 4 + q ^ 2 + 1) * (Ring.inverse (q ^ 2 + 1)) ^ 2, q ^ 3 * (Ring.inverse (q ^ 2 + 1))]]

/-- $(3,1)$ block, $S_2 =$ [axial-distance $-3$ mixing block on rows
    1–2] $\oplus (q)$ — the $c$-entry carries the $[4]$-type factor
    $q^4 + 1$. -/
noncomputable def S2_31 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![-((Ring.inverse (q ^ 4 + q ^ 2 + 1)) * (Ring.inverse q)), 1, 0],
              ![(q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
                q ^ 5 * (Ring.inverse (q ^ 4 + q ^ 2 + 1)), 0],
              ![0, 0, q]]

/-- $(3,1)$: $S_0$ satisfies the Hecke quadratic (sorry-free). -/
theorem S0_31_hecke (q : R) (hq : IsUnit q) :
    S0_31 q * S0_31 q = (q - (Ring.inverse q)) • S0_31 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_31, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (1) * e1
  · linear_combination (1) * e1
  · linear_combination (1) * e1

/-- $(3,1)$: $S_1$ satisfies the Hecke quadratic (sorry-free). -/
theorem S1_31_hecke (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S1_31 q * S1_31 q = (q - (Ring.inverse q)) • S1_31 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_31, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (1) * e1
  · linear_combination (-q^5*(Ring.inverse q)*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A)^2
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2 - q^2*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - q*A*(Ring.inverse q)^3*(Ring.inverse A)^2
      + q*(Ring.inverse q)^3*(Ring.inverse A) - q*(Ring.inverse q)*(Ring.inverse A)^2 - q*(Ring.inverse q)*(Ring.inverse A) + q*(Ring.inverse q) - A*(Ring.inverse q)^2*(Ring.inverse A)^2 + (Ring.inverse q)^2*(Ring.inverse A) - (Ring.inverse A)^2
      + 1) * e1 + (-q^2*(Ring.inverse q)^2*(q*(Ring.inverse q)*(Ring.inverse A) - A*(Ring.inverse A) - (Ring.inverse q)^2*(Ring.inverse A) - 1)) * e2 + (-(Ring.inverse q)^2*(Ring.inverse A)^2*(q^4
      + q^2*A + 1)) * hA
  · linear_combination (-q^3*(Ring.inverse A) + q + A*(Ring.inverse q)*(Ring.inverse A) - (Ring.inverse q)) * e1 + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * e2
      + (-(Ring.inverse q)*(Ring.inverse A)*(q - 1)*(q + 1)) * hA
  · linear_combination (-(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*(Ring.inverse A) - q - A*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse q))) * e1
      + (q*(Ring.inverse q)*(Ring.inverse A)^2*(q - (Ring.inverse q))*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-(Ring.inverse q)*(Ring.inverse A)^3*(q - 1)*(q
      + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * hA
  · linear_combination (-q^6*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 + q^4*(Ring.inverse A)
      + q^3*A*(Ring.inverse q)*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - (Ring.inverse A)^2 + 1) * e1
      + (q*(Ring.inverse q)*(q^4*(Ring.inverse A) - q^3*(Ring.inverse q)*(Ring.inverse A) + A*(Ring.inverse A) + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^2*(q^4 + A + 1)) * hA

/-- $(3,1)$: $S_2$ satisfies the Hecke quadratic (sorry-free). -/
theorem S2_31_hecke (q : R) (hq : IsUnit q) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    S2_31 q * S2_31 q = (q - (Ring.inverse q)) • S2_31 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e3 := Ring.mul_inverse_cancel _ h3
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S2_31, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set B := q ^ 4 + q ^ 2 + 1 with hB
  · linear_combination (-q^9*(Ring.inverse q)*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2 - 2*q^7*(Ring.inverse q)*(Ring.inverse B)^2 - 2*q^6*(Ring.inverse B)^2
      - 2*q^5*(Ring.inverse q)*(Ring.inverse B)^2 - 2*q^4*(Ring.inverse B)^2 - 2*q^3*(Ring.inverse q)*(Ring.inverse B)^2
      + q^2*B*(Ring.inverse q)^2*(Ring.inverse B)^2 - q^2*(Ring.inverse q)^2*(Ring.inverse B) - 2*q^2*(Ring.inverse B)^2 - q*B*(Ring.inverse q)^3*(Ring.inverse B)^2
      + q*(Ring.inverse q)^3*(Ring.inverse B) - q*(Ring.inverse q)*(Ring.inverse B)^2 - q*(Ring.inverse q)*(Ring.inverse B) + q*(Ring.inverse q) - B*(Ring.inverse q)^2*(Ring.inverse B)^2 + (Ring.inverse q)^2*(Ring.inverse B) - (Ring.inverse B)^2
      + 1) * e1 + (-q^2*(Ring.inverse q)^2*(q*(Ring.inverse q)*(Ring.inverse B) - B*(Ring.inverse B) - (Ring.inverse q)^2*(Ring.inverse B) - 1)) * e3 + (-(Ring.inverse q)^2*(Ring.inverse B)^2*(q^6
      + q^4 + q^2*B + 1)) * hB
  · linear_combination (-q^5*(Ring.inverse B) + q + B*(Ring.inverse q)*(Ring.inverse B) - (Ring.inverse q)) * e1 + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * e3
      + (-(Ring.inverse q)*(Ring.inverse B)*(q - 1)*(q + 1)) * hB
  · linear_combination (-(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(q^5*(Ring.inverse B) - q - B*(Ring.inverse q)*(Ring.inverse B) + (Ring.inverse q))) * e1
      + (q*(Ring.inverse q)*(Ring.inverse B)^2*(q - (Ring.inverse q))*(q^2 + 1)^2*(q^4 + 1)) * e3 + (-(Ring.inverse q)*(Ring.inverse B)^3*(q - 1)*(q + 1)*(q^2
      + 1)^2*(q^4 + 1)) * hB
  · linear_combination (-q^10*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2 - 2*q^6*(Ring.inverse B)^2 + q^6*(Ring.inverse B)
      + q^5*B*(Ring.inverse q)*(Ring.inverse B)^2 - q^5*(Ring.inverse q)*(Ring.inverse B) - 2*q^4*(Ring.inverse B)^2 - 2*q^2*(Ring.inverse B)^2 - (Ring.inverse B)^2 + 1) * e1
      + (q*(Ring.inverse q)*(q^6*(Ring.inverse B) - q^5*(Ring.inverse q)*(Ring.inverse B) + B*(Ring.inverse B) + 1)) * e3 + (-q*(Ring.inverse q)*(Ring.inverse B)^2*(q^6 + q^2 + B + 1)) * hB
  · linear_combination (1) * e1

/-- $(3,1)$: braid relation $S_0 S_1 S_0 = S_1 S_0 S_1$ (sorry-free). -/
theorem S0_S1_braid_31 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S0_31 q * S1_31 q * S0_31 q = S1_31 q * S0_31 q * S1_31 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_31, S1_31, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (-(Ring.inverse q)*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)*(Ring.inverse A) - q^3*(Ring.inverse q) + q^2*(Ring.inverse A) - q^2 + (Ring.inverse A))) * e1
      + (q^4*(Ring.inverse q)^3*(Ring.inverse A)) * e2 + (-q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA
  · linear_combination (-q*(Ring.inverse q)*(A*(Ring.inverse A) - 1)) * e1 + (q^2*(Ring.inverse q)^2) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)) * hA
  · linear_combination (-q*(Ring.inverse q)*(Ring.inverse A)^2*(A*(Ring.inverse A) - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * e1
      + (q^2*(Ring.inverse q)^2*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^3*(q^2 - q + 1)*(q^2 + q
      + 1)) * hA
  · linear_combination (q*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)^3*(Ring.inverse A) - q^3*(Ring.inverse q)^3 + q^3*(Ring.inverse q)*(Ring.inverse A)
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse q)^2 + q^2*(Ring.inverse A) + q*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse A))) * e1 + (-q^5*(Ring.inverse q)^4*(Ring.inverse A)) * e2
      + (q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA

set_option maxHeartbeats 1000000 in
/-- $(3,1)$: braid relation $S_1 S_2 S_1 = S_2 S_1 S_2$ (sorry-free) —
    the cross-edge identity mixing the $d=-2$ and $d=-3$ blocks. -/
theorem S1_S2_braid_31 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    S1_31 q * S2_31 q * S1_31 q = S2_31 q * S1_31 q * S2_31 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  -- see `S2_31_hecke` for why the regrouped nonzero fact is needed
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_31, S2_31, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  all_goals set B := q ^ 4 + q ^ 2 + 1 with hB
  · linear_combination (-(Ring.inverse q)*(Ring.inverse B)*(q^8*(Ring.inverse A)*(Ring.inverse B) + 2*q^6*(Ring.inverse A)*(Ring.inverse B) + 2*q^4*(Ring.inverse A)*(Ring.inverse B)
      + q^3*A*B*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - q^3*(Ring.inverse q) + q^2*A*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse q)^2*(Ring.inverse B) + 2*q^2*(Ring.inverse A)*(Ring.inverse B) - q^2
      + q*A*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - q*(Ring.inverse q)*(Ring.inverse B) + (Ring.inverse A)*(Ring.inverse B))) * e1 + (q^3*(Ring.inverse q)^3*(Ring.inverse B)*(q + (Ring.inverse q)*(Ring.inverse B))) * e2
      + ((Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^2*(q^6 + q^4*A + q^4 - q^3*B*(Ring.inverse q) + q^2 - q*(Ring.inverse q) + A + 1)) * hA
      + (q^4*A*(Ring.inverse q)^3*(Ring.inverse A)*(Ring.inverse B)) * e3 + (-q^3*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)^2*(q^2 + 1)) * hB
  · linear_combination (q*(Ring.inverse q)*(A*(Ring.inverse A)*(Ring.inverse B) - B*(Ring.inverse A)*(Ring.inverse B) + (Ring.inverse A) - (Ring.inverse B))) * e1
      + (-q^2*(Ring.inverse q)^2*(B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A) + (Ring.inverse B))) * e2 + (q*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hA
      + (q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2) * e3 + (-q*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hB
  · linear_combination (q*(Ring.inverse q)*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(A*(Ring.inverse A)*(Ring.inverse B) - B*(Ring.inverse A)*(Ring.inverse B)
      + (Ring.inverse A) - (Ring.inverse B))) * e1 + (-q^2*(Ring.inverse q)^2*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A) + (Ring.inverse B))) * e2
      + (q*(Ring.inverse q)*(Ring.inverse B)^2*(q^4 + 1)*(q^6*(Ring.inverse A)*(Ring.inverse B) + q^4*A*(Ring.inverse A)*(Ring.inverse B) + 2*q^4*(Ring.inverse A)*(Ring.inverse B)
      + 2*q^2*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse A) + q^2*(Ring.inverse B) - A*(Ring.inverse A) + A*(Ring.inverse B) + (Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A) + (Ring.inverse B))) * hA
      + (q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)) * e3 + (-q*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^3*(q^2 + 1)^2*(q^4
      + 1)) * hB
  · linear_combination (q*(q^10*A*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^10*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)^2 - q^9*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^2
      + q^9*(Ring.inverse q)*(Ring.inverse B)^2 + q^8*(Ring.inverse B)^2 + 2*q^7*(Ring.inverse q)*(Ring.inverse B)^2 + 2*q^6*(Ring.inverse B)^2
      + q^5*B*(Ring.inverse q)^3*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^5*(Ring.inverse q)^3*(Ring.inverse A)^2*(Ring.inverse B) - q^5*(Ring.inverse q)*(Ring.inverse A)^2 + 2*q^5*(Ring.inverse q)*(Ring.inverse B)^2
      + q^4*B*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^4*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B) - q^4*(Ring.inverse A)^2 + 2*q^4*(Ring.inverse B)^2 - q^3*(Ring.inverse q)*(Ring.inverse A)^2
      + 2*q^3*(Ring.inverse q)*(Ring.inverse B)^2 - q^2*(Ring.inverse A)^2 + 2*q^2*(Ring.inverse B)^2 - q*(Ring.inverse q)*(Ring.inverse A)^2 + q*(Ring.inverse q)*(Ring.inverse B)^2 - (Ring.inverse A)^2
      + (Ring.inverse B)^2)) * e1
      + (-q^3*(Ring.inverse q)^2*(q^9*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^2 - q^8*A*(Ring.inverse A)*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2 - 2*q^6*A*(Ring.inverse A)*(Ring.inverse B)^2
      - 2*q^6*(Ring.inverse B)^2 - q^4*A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2 - q^4*A*B*(Ring.inverse q)^2*(Ring.inverse A)^3*(Ring.inverse B)^2 + q^4*A*(Ring.inverse q)^2*(Ring.inverse A)^3*(Ring.inverse B)
      + q^4*A*(Ring.inverse A)^3 - 2*q^4*A*(Ring.inverse A)*(Ring.inverse B)^2 - q^4*B^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^4*B*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2
      + q^4*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B) + q^4*(Ring.inverse A)^2 - 2*q^4*(Ring.inverse B)^2 - q^2*A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2
      + q^2*A*(Ring.inverse A)^3 - 2*q^2*A*(Ring.inverse A)*(Ring.inverse B)^2 - q^2*B^2*(Ring.inverse A)^2*(Ring.inverse B)^2
      + q^2*(Ring.inverse A)^2 - 2*q^2*(Ring.inverse B)^2 - A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2 + A*(Ring.inverse A)^3 - A*(Ring.inverse A)*(Ring.inverse B)^2 - B^2*(Ring.inverse A)^2*(Ring.inverse B)^2
      + (Ring.inverse A)^2 - (Ring.inverse B)^2)) * e2 + (-q*(Ring.inverse B)^2*(q^12*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^10*A*(Ring.inverse q)^2*(Ring.inverse A)^2
      + 2*q^10*(Ring.inverse q)^2*(Ring.inverse A)^2 + 2*q^8*A*(Ring.inverse q)^2*(Ring.inverse A)^2 + 4*q^8*(Ring.inverse q)^2*(Ring.inverse A)^2 + 2*q^6*A*(Ring.inverse q)^2*(Ring.inverse A)^2
      + 4*q^6*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^6 + 2*q^4*A*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^4*A + 3*q^4*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^4
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^2*(Ring.inverse q)^2*(Ring.inverse A)^2 + q^2 + A + 1)) * hA
      + (-q^3*A^2*(Ring.inverse q)^2*(Ring.inverse A)^4*(q^4*B*(Ring.inverse B) + q^4*(Ring.inverse q)^2*(Ring.inverse B) + q^4 + q^2*B*(Ring.inverse B) + q^2 + B*(Ring.inverse B)
      + 1)) * e3 + (q*(Ring.inverse A)^2*(q^10*(Ring.inverse q)^2*(Ring.inverse B)^2 + 2*q^8*(Ring.inverse q)^2*(Ring.inverse B)^2 + q^6*B*(Ring.inverse q)^2*(Ring.inverse B)^2
      + 3*q^6*(Ring.inverse q)^2*(Ring.inverse B)^2 + q^4*B*(Ring.inverse q)^2*(Ring.inverse B)^2 + 3*q^4*(Ring.inverse q)^2*(Ring.inverse B)^2 + q^2*B*(Ring.inverse q)^2*(Ring.inverse B)^2
      + q^2*(Ring.inverse q)^2*(Ring.inverse B)^2 + 1)) * hB
  · linear_combination (q^4*(q^2*(Ring.inverse B) - (Ring.inverse A))) * e1 + (q^5*(Ring.inverse q)*(q^2*(Ring.inverse B) + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A))) * e2
      + (-q^7*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hA + (-q^5*A*(Ring.inverse q)*(Ring.inverse A)^2) * e3 + (q^5*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hB
  · ring
  · linear_combination (q^4*(Ring.inverse A)^2*(q^2*(Ring.inverse B) - (Ring.inverse A))*(q^2 - q + 1)*(q^2 + q + 1)) * e1
      + (q^5*(Ring.inverse q)*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^2*(Ring.inverse B) + A^2*B*(Ring.inverse A)^3*(Ring.inverse B) - A^2*(Ring.inverse A)^3
      + A*B*(Ring.inverse A)^2*(Ring.inverse B) - A*(Ring.inverse A)^2 + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A))) * e2 + (-q^7*(Ring.inverse q)*(Ring.inverse A)^3*(Ring.inverse B)*(q^2 - q + 1)*(q^2
      + q + 1)) * hA + (-q^5*A^3*(Ring.inverse q)*(Ring.inverse A)^6*(q^2 - q + 1)*(q^2 + q + 1)) * e3
      + (q^4*(Ring.inverse A)^2*(q^5*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse B) + (Ring.inverse A))) * hB
  · linear_combination (q^5*(Ring.inverse A)*(q^2*A*B*(Ring.inverse A)^2*(Ring.inverse B) - q^2*A*(Ring.inverse A)^2
      + q^2*B*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse A) - A*B*(Ring.inverse A)*(Ring.inverse B) + A*(Ring.inverse A) + 1)) * e2 + (-q^5*B*(Ring.inverse A)^2*(Ring.inverse B)) * hA
      + (-q^5*A^2*(Ring.inverse A)^3*(q^2*(Ring.inverse A) - 1)) * e3

/-- $(3,1)$: far commutation $S_0 S_2 = S_2 S_0$ ($S_0$ is scalar $q$
    on the rows the $S_2$ mixing block occupies; sorry-free). -/
theorem S0_S2_comm_31 (q : R) :
    S0_31 q * S2_31 q = S2_31 q * S0_31 q := by
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_31, S2_31, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals try ring

/-! ## Partition (2,1,1) — 3-dimensional block (mirror of (3,1))

Tableaux order `[12|3|4], [13|2|4], [14|2|3]`. -/

/-- $(2,1,1)$ block, $S_0 = \mathrm{diag}(q, -q^{-1}, -q^{-1})$. -/
noncomputable def S0_211 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![q, 0, 0], ![0, -(Ring.inverse q), 0], ![0, 0, -(Ring.inverse q)]]

/-- $(2,1,1)$ block, $S_1 =$ [axial-distance $-2$ mixing block on rows
    1–2] $\oplus (-q^{-1})$ — the mixing block is `HeckeH3BlockRep.S1`. -/
noncomputable def S1_211 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![-((Ring.inverse (q ^ 2 + 1)) * (Ring.inverse q)), 1, 0],
              ![(q ^ 4 + q ^ 2 + 1) * (Ring.inverse (q ^ 2 + 1)) ^ 2, q ^ 3 * (Ring.inverse (q ^ 2 + 1)), 0],
              ![0, 0, -(Ring.inverse q)]]

/-- $(2,1,1)$ block, $S_2 = (-q^{-1}) \oplus$ [axial-distance $-3$
    mixing block on rows 2–3] — the $c$-entry carries the $[4]$-type
    factor $q^4 + 1$. -/
noncomputable def S2_211 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![-(Ring.inverse q), 0, 0],
              ![0, -((Ring.inverse (q ^ 4 + q ^ 2 + 1)) * (Ring.inverse q)), 1],
              ![0, (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
                q ^ 5 * (Ring.inverse (q ^ 4 + q ^ 2 + 1))]]

/-- $(2,1,1)$: $S_0$ satisfies the Hecke quadratic (sorry-free). -/
theorem S0_211_hecke (q : R) (hq : IsUnit q) :
    S0_211 q * S0_211 q = (q - (Ring.inverse q)) • S0_211 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_211, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (1) * e1
  · linear_combination (1) * e1
  · linear_combination (1) * e1

/-- $(2,1,1)$: $S_1$ satisfies the Hecke quadratic (sorry-free). -/
theorem S1_211_hecke (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S1_211 q * S1_211 q = (q - (Ring.inverse q)) • S1_211 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_211, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (-q^5*(Ring.inverse q)*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A)^2
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A)^2 - q^2*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - q*A*(Ring.inverse q)^3*(Ring.inverse A)^2
      + q*(Ring.inverse q)^3*(Ring.inverse A) - q*(Ring.inverse q)*(Ring.inverse A)^2 - q*(Ring.inverse q)*(Ring.inverse A) + q*(Ring.inverse q) - A*(Ring.inverse q)^2*(Ring.inverse A)^2 + (Ring.inverse q)^2*(Ring.inverse A) - (Ring.inverse A)^2
      + 1) * e1 + (-q^2*(Ring.inverse q)^2*(q*(Ring.inverse q)*(Ring.inverse A) - A*(Ring.inverse A) - (Ring.inverse q)^2*(Ring.inverse A) - 1)) * e2 + (-(Ring.inverse q)^2*(Ring.inverse A)^2*(q^4
      + q^2*A + 1)) * hA
  · linear_combination (-q^3*(Ring.inverse A) + q + A*(Ring.inverse q)*(Ring.inverse A) - (Ring.inverse q)) * e1 + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * e2
      + (-(Ring.inverse q)*(Ring.inverse A)*(q - 1)*(q + 1)) * hA
  · linear_combination (-(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*(Ring.inverse A) - q - A*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse q))) * e1
      + (q*(Ring.inverse q)*(Ring.inverse A)^2*(q - (Ring.inverse q))*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-(Ring.inverse q)*(Ring.inverse A)^3*(q - 1)*(q
      + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * hA
  · linear_combination (-q^6*(Ring.inverse A)^2 - q^4*(Ring.inverse A)^2 + q^4*(Ring.inverse A)
      + q^3*A*(Ring.inverse q)*(Ring.inverse A)^2 - q^3*(Ring.inverse q)*(Ring.inverse A) - q^2*(Ring.inverse A)^2 - (Ring.inverse A)^2 + 1) * e1
      + (q*(Ring.inverse q)*(q^4*(Ring.inverse A) - q^3*(Ring.inverse q)*(Ring.inverse A) + A*(Ring.inverse A) + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^2*(q^4 + A + 1)) * hA
  · linear_combination (1) * e1

/-- $(2,1,1)$: $S_2$ satisfies the Hecke quadratic (sorry-free). -/
theorem S2_211_hecke (q : R) (hq : IsUnit q) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    S2_211 q * S2_211 q = (q - (Ring.inverse q)) • S2_211 q + 1 := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e3 := Ring.mul_inverse_cancel _ h3
  -- see `S2_31_hecke` for why the regrouped nonzero fact is needed
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S2_211, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set B := q ^ 4 + q ^ 2 + 1 with hB
  · linear_combination (1) * e1
  · linear_combination (-q^9*(Ring.inverse q)*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2 - 2*q^7*(Ring.inverse q)*(Ring.inverse B)^2 - 2*q^6*(Ring.inverse B)^2
      - 2*q^5*(Ring.inverse q)*(Ring.inverse B)^2 - 2*q^4*(Ring.inverse B)^2 - 2*q^3*(Ring.inverse q)*(Ring.inverse B)^2
      + q^2*B*(Ring.inverse q)^2*(Ring.inverse B)^2 - q^2*(Ring.inverse q)^2*(Ring.inverse B) - 2*q^2*(Ring.inverse B)^2 - q*B*(Ring.inverse q)^3*(Ring.inverse B)^2
      + q*(Ring.inverse q)^3*(Ring.inverse B) - q*(Ring.inverse q)*(Ring.inverse B)^2 - q*(Ring.inverse q)*(Ring.inverse B) + q*(Ring.inverse q) - B*(Ring.inverse q)^2*(Ring.inverse B)^2 + (Ring.inverse q)^2*(Ring.inverse B) - (Ring.inverse B)^2
      + 1) * e1 + (-q^2*(Ring.inverse q)^2*(q*(Ring.inverse q)*(Ring.inverse B) - B*(Ring.inverse B) - (Ring.inverse q)^2*(Ring.inverse B) - 1)) * e3 + (-(Ring.inverse q)^2*(Ring.inverse B)^2*(q^6
      + q^4 + q^2*B + 1)) * hB
  · linear_combination (-q^5*(Ring.inverse B) + q + B*(Ring.inverse q)*(Ring.inverse B) - (Ring.inverse q)) * e1 + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * e3
      + (-(Ring.inverse q)*(Ring.inverse B)*(q - 1)*(q + 1)) * hB
  · linear_combination (-(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(q^5*(Ring.inverse B) - q - B*(Ring.inverse q)*(Ring.inverse B) + (Ring.inverse q))) * e1
      + (q*(Ring.inverse q)*(Ring.inverse B)^2*(q - (Ring.inverse q))*(q^2 + 1)^2*(q^4 + 1)) * e3 + (-(Ring.inverse q)*(Ring.inverse B)^3*(q - 1)*(q + 1)*(q^2
      + 1)^2*(q^4 + 1)) * hB
  · linear_combination (-q^10*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2 - 2*q^6*(Ring.inverse B)^2 + q^6*(Ring.inverse B)
      + q^5*B*(Ring.inverse q)*(Ring.inverse B)^2 - q^5*(Ring.inverse q)*(Ring.inverse B) - 2*q^4*(Ring.inverse B)^2 - 2*q^2*(Ring.inverse B)^2 - (Ring.inverse B)^2 + 1) * e1
      + (q*(Ring.inverse q)*(q^6*(Ring.inverse B) - q^5*(Ring.inverse q)*(Ring.inverse B) + B*(Ring.inverse B) + 1)) * e3 + (-q*(Ring.inverse q)*(Ring.inverse B)^2*(q^6 + q^2 + B + 1)) * hB

/-- $(2,1,1)$: braid relation $S_0 S_1 S_0 = S_1 S_0 S_1$ (sorry-free). -/
theorem S0_S1_braid_211 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    S0_211 q * S1_211 q * S0_211 q = S1_211 q * S0_211 q * S1_211 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_211, S1_211, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  · linear_combination (-(Ring.inverse q)*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)*(Ring.inverse A) - q^3*(Ring.inverse q) + q^2*(Ring.inverse A) - q^2 + (Ring.inverse A))) * e1
      + (q^4*(Ring.inverse q)^3*(Ring.inverse A)) * e2 + (-q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA
  · linear_combination (-q*(Ring.inverse q)*(A*(Ring.inverse A) - 1)) * e1 + (q^2*(Ring.inverse q)^2) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)) * hA
  · linear_combination (-q*(Ring.inverse q)*(Ring.inverse A)^2*(A*(Ring.inverse A) - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * e1
      + (q^2*(Ring.inverse q)^2*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e2 + (-q*(Ring.inverse q)*(Ring.inverse A)^3*(q^2 - q + 1)*(q^2 + q
      + 1)) * hA
  · linear_combination (q*(Ring.inverse A)*(q^4*(Ring.inverse A) + q^3*A*(Ring.inverse q)^3*(Ring.inverse A) - q^3*(Ring.inverse q)^3 + q^3*(Ring.inverse q)*(Ring.inverse A)
      + q^2*A*(Ring.inverse q)^2*(Ring.inverse A) - q^2*(Ring.inverse q)^2 + q^2*(Ring.inverse A) + q*(Ring.inverse q)*(Ring.inverse A) + (Ring.inverse A))) * e1 + (-q^5*(Ring.inverse q)^4*(Ring.inverse A)) * e2
      + (q^3*(Ring.inverse q)^2*(Ring.inverse A)^2) * hA

set_option maxHeartbeats 1000000 in
/-- $(2,1,1)$: braid relation $S_1 S_2 S_1 = S_2 S_1 S_2$ (sorry-free) —
    the cross-edge identity mixing the $d=-2$ and $d=-3$ blocks. -/
theorem S1_S2_braid_211 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    S1_211 q * S2_211 q * S1_211 q = S2_211 q * S1_211 q * S2_211 q := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  -- see `S2_31_hecke` for why the regrouped nonzero fact is needed
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S1_211, S2_211, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals set A := q ^ 2 + 1 with hA
  all_goals set B := q ^ 4 + q ^ 2 + 1 with hB
  · linear_combination ((Ring.inverse q)*(Ring.inverse A)*(q^5*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + q^4*(Ring.inverse A)*(Ring.inverse B) + q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)
      + q^2*A*B*(Ring.inverse q)^4*(Ring.inverse A)*(Ring.inverse B) - q^2*B*(Ring.inverse q)^4*(Ring.inverse A)*(Ring.inverse B) + q^2*(Ring.inverse q)^4*(Ring.inverse A) - q^2*(Ring.inverse q)^4 + q^2*(Ring.inverse A)*(Ring.inverse B)
      + q*A*B*(Ring.inverse q)^3*(Ring.inverse A)*(Ring.inverse B) - q*B*(Ring.inverse q)^3*(Ring.inverse A)*(Ring.inverse B) + q*(Ring.inverse q)^3*(Ring.inverse A) - q*(Ring.inverse q)^3 + q*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)
      + A*B*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - B*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) + (Ring.inverse q)^2*(Ring.inverse A) - (Ring.inverse q)^2 + (Ring.inverse A)*(Ring.inverse B))) * e1
      + (-q^3*(Ring.inverse q)^6*(Ring.inverse A)*(A*B*(Ring.inverse A)^2*(Ring.inverse B) - A*B*(Ring.inverse A)*(Ring.inverse B) - A*(Ring.inverse A)^2 + A*(Ring.inverse A) + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A)
      + 1)) * e2 + (B*(Ring.inverse q)^3*(Ring.inverse A)^2*(Ring.inverse B)) * hA + (q^3*A^2*(Ring.inverse q)^6*(Ring.inverse A)^3*((Ring.inverse A) - 1)) * e3
      + ((Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)*(q*(Ring.inverse q) - 1)*(q*(Ring.inverse q) + 1)) * hB
  · linear_combination ((Ring.inverse q)*(q^3*(Ring.inverse A)*(Ring.inverse B) - q*A*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) + q*B*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - q*(Ring.inverse q)^2*(Ring.inverse A)
      + q*(Ring.inverse q)^2*(Ring.inverse B) - A*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + B*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse q)*(Ring.inverse A) + (Ring.inverse q)*(Ring.inverse B))) * e1
      + (q^2*(Ring.inverse q)^4*(B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A) + (Ring.inverse B))) * e2 + (-(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)) * hA
      + (-q^2*A*(Ring.inverse q)^4*(Ring.inverse A)^2) * e3 + ((Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)) * hB
  · linear_combination ((Ring.inverse q)*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*(Ring.inverse A)*(Ring.inverse B) - q*A*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)
      + q*B*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - q*(Ring.inverse q)^2*(Ring.inverse A) + q*(Ring.inverse q)^2*(Ring.inverse B) - A*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + B*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse q)*(Ring.inverse A)
      + (Ring.inverse q)*(Ring.inverse B))) * e1 + (q^2*(Ring.inverse q)^4*(Ring.inverse A)^2*(q^2 - q + 1)*(q^2 + q
      + 1)*(A^2*B*(Ring.inverse A)^3*(Ring.inverse B) - A^2*(Ring.inverse A)^3 + A*B*(Ring.inverse A)^2*(Ring.inverse B) - A*(Ring.inverse A)^2 + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A) + (Ring.inverse B))) * e2
      + (-(Ring.inverse q)^2*(Ring.inverse A)^3*(Ring.inverse B)*(q^2 - q + 1)*(q^2 + q + 1)) * hA + (-q^2*A^3*(Ring.inverse q)^4*(Ring.inverse A)^6*(q^2 - q
      + 1)*(q^2 + q + 1)) * e3 + ((Ring.inverse q)*(Ring.inverse A)^2*(q^4*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - q^3*(Ring.inverse A)*(Ring.inverse B) + q^2*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)
      + (Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + (Ring.inverse q)*(Ring.inverse A) - (Ring.inverse q)*(Ring.inverse B))) * hB
  · linear_combination ((Ring.inverse q)*(q^9*A^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^9*(Ring.inverse q)*(Ring.inverse B)^2 - q^8*(Ring.inverse B)^2
      + 2*q^7*A^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^7*B*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 + q^7*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B) - 2*q^7*(Ring.inverse q)*(Ring.inverse B)^2
      + q^6*(Ring.inverse A)^2*(Ring.inverse B) - 2*q^6*(Ring.inverse B)^2 + 2*q^5*A^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^5*B^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2
      + q^5*(Ring.inverse q)*(Ring.inverse A)^2 - 2*q^5*(Ring.inverse q)*(Ring.inverse B)^2 - q^4*A*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2 + q^4*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)^2
      + q^4*(Ring.inverse A)^2 - 2*q^4*(Ring.inverse B)^2
      + 2*q^3*A^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^3*A*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^3*B^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2
      + q^3*(Ring.inverse q)*(Ring.inverse A)^2 + q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^2 - 2*q^3*(Ring.inverse q)*(Ring.inverse B)^2 + q^2*(Ring.inverse A)^2 - 2*q^2*(Ring.inverse B)^2
      + q*A^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 - q*B^2*(Ring.inverse q)*(Ring.inverse A)^2*(Ring.inverse B)^2 + q*(Ring.inverse q)*(Ring.inverse A)^2 - q*(Ring.inverse q)*(Ring.inverse B)^2
      + (Ring.inverse A)^2 - (Ring.inverse B)^2)) * e1 + (-q^2*(Ring.inverse q)^3*(q^8*A*(Ring.inverse A)*(Ring.inverse B)^2 + q^8*(Ring.inverse B)^2
      + q^6*A*B*(Ring.inverse A)^3*(Ring.inverse B)^2 - q^6*A*(Ring.inverse A)^3*(Ring.inverse B) + 2*q^6*A*(Ring.inverse A)*(Ring.inverse B)^2
      + q^6*B*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^6*(Ring.inverse A)^2*(Ring.inverse B) + 2*q^6*(Ring.inverse B)^2 + q^4*A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2 - q^4*A*(Ring.inverse A)^3
      + 2*q^4*A*(Ring.inverse A)*(Ring.inverse B)^2 + q^4*B^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^4*(Ring.inverse A)^2 + 2*q^4*(Ring.inverse B)^2 - q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^2
      + q^2*A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2 - q^2*A*(Ring.inverse A)^3 + 2*q^2*A*(Ring.inverse A)*(Ring.inverse B)^2 + q^2*B^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - q^2*(Ring.inverse A)^2
      + 2*q^2*(Ring.inverse B)^2 + A*B^2*(Ring.inverse A)^3*(Ring.inverse B)^2 - A*(Ring.inverse A)^3 + A*(Ring.inverse A)*(Ring.inverse B)^2 + B^2*(Ring.inverse A)^2*(Ring.inverse B)^2 - (Ring.inverse A)^2
      + (Ring.inverse B)^2)) * e2 + ((Ring.inverse q)*(Ring.inverse B)^2*(q^11*(Ring.inverse q)*(Ring.inverse A)^2 + q^9*A*(Ring.inverse q)*(Ring.inverse A)^2 + 3*q^9*(Ring.inverse q)*(Ring.inverse A)^2
      + 2*q^7*A*(Ring.inverse q)*(Ring.inverse A)^2 + 4*q^7*(Ring.inverse q)*(Ring.inverse A)^2 + q^6 + 2*q^5*A*(Ring.inverse q)*(Ring.inverse A)^2 + 4*q^5*(Ring.inverse q)*(Ring.inverse A)^2 + q^4*A
      + q^4 + 2*q^3*A*(Ring.inverse q)*(Ring.inverse A)^2 + 2*q^3*(Ring.inverse q)*(Ring.inverse A)^2 + q^2 + q*A*(Ring.inverse q)*(Ring.inverse A)^2 + q*(Ring.inverse q)*(Ring.inverse A)^2 + A
      + 1)) * hA + (q^2*A^2*(Ring.inverse q)^3*(Ring.inverse A)^4*(q^6*(Ring.inverse B) + q^4*B*(Ring.inverse B) + q^4 + q^2*B*(Ring.inverse B) + q^2 + B*(Ring.inverse B)
      + 1)) * e3 + (-(Ring.inverse q)*(Ring.inverse A)^2*(q^9*(Ring.inverse q)*(Ring.inverse B)^2 + 3*q^7*(Ring.inverse q)*(Ring.inverse B)^2 + q^5*B*(Ring.inverse q)*(Ring.inverse B)^2
      + 3*q^5*(Ring.inverse q)*(Ring.inverse B)^2 + q^3*B*(Ring.inverse q)*(Ring.inverse B)^2 + 2*q^3*(Ring.inverse q)*(Ring.inverse B)^2 + q*B*(Ring.inverse q)*(Ring.inverse B)^2 + q*(Ring.inverse q)*(Ring.inverse B)^2 + 1)) * hB
  · linear_combination (q^3*(Ring.inverse q)*(q^2*A*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse B) - B*(Ring.inverse A)*(Ring.inverse B) + (Ring.inverse A))) * e1
      + (-q^4*(Ring.inverse q)^2*(q^2*(Ring.inverse B) + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A))) * e2 + (q^5*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hA
      + (q^4*A*(Ring.inverse q)^2*(Ring.inverse A)^2) * e3 + (-q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)) * hB
  · ring
  · linear_combination (q^3*(Ring.inverse q)*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(q^2*A*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse B) - B*(Ring.inverse A)*(Ring.inverse B)
      + (Ring.inverse A))) * e1 + (-q^4*(Ring.inverse q)^2*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)*(q^2*(Ring.inverse B) + B*(Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A))) * e2
      + (q^3*(Ring.inverse q)*(Ring.inverse B)^2*(q^4 + 1)*(q^6*(Ring.inverse A)*(Ring.inverse B) + 2*q^4*(Ring.inverse A)*(Ring.inverse B) + q^4*(Ring.inverse B) + q^2*A*(Ring.inverse B)
      + 2*q^2*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse A) + q^2*(Ring.inverse B) + A*(Ring.inverse A)*(Ring.inverse B) - A*(Ring.inverse A) + (Ring.inverse A)*(Ring.inverse B) - (Ring.inverse A))) * hA
      + (q^4*A*(Ring.inverse q)^2*(Ring.inverse A)^2*(Ring.inverse B)^2*(q^2 + 1)^2*(q^4 + 1)) * e3 + (-q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)^3*(q^2
      + 1)^2*(q^4 + 1)) * hB
  · linear_combination (q^3*(Ring.inverse B)*(q^9*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + q^8*A*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - q^8*(Ring.inverse q)^2*(Ring.inverse B)
      + q^8*(Ring.inverse A)*(Ring.inverse B) + 2*q^7*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) - q^7*(Ring.inverse q)*(Ring.inverse B) + 2*q^6*(Ring.inverse A)*(Ring.inverse B) + 2*q^5*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)
      + 2*q^4*(Ring.inverse A)*(Ring.inverse B) + q^3*A*B*(Ring.inverse q)^3*(Ring.inverse A)*(Ring.inverse B) - q^3*(Ring.inverse q)^3 + 2*q^3*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B)
      + q^2*A*B*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B) - q^2*(Ring.inverse q)^2 + 2*q^2*(Ring.inverse A)*(Ring.inverse B) + q*(Ring.inverse q)*(Ring.inverse A)*(Ring.inverse B) + (Ring.inverse A)*(Ring.inverse B))) * e1
      + (-q^7*(Ring.inverse q)^3*(Ring.inverse B)*(q^5*(Ring.inverse B) + (Ring.inverse q))) * e2 + (q^3*(Ring.inverse A)*(Ring.inverse B)^2*(q^8*(Ring.inverse q)^2 - q^6 - q^4*A - q^4
      + q^2*B*(Ring.inverse q)^2 - q^2 - A - 1)) * hA + (-q^7*A*(Ring.inverse q)^4*(Ring.inverse A)*(Ring.inverse B)) * e3
      + (q^5*(Ring.inverse q)^2*(Ring.inverse A)*(Ring.inverse B)^2*(q^2 + 1)) * hB

/-- $(2,1,1)$: far commutation $S_0 S_2 = S_2 S_0$ ($S_0$ is scalar
    $-q^{-1}$ on the rows the $S_2$ mixing block occupies; sorry-free). -/
theorem S0_S2_comm_211 (q : R) :
    S0_211 q * S2_211 q = S2_211 q * S0_211 q := by
  ext i j
  fin_cases i <;> fin_cases j
  all_goals simp [S0_211, S2_211, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals try ring

end QOU.Machinery.H4
