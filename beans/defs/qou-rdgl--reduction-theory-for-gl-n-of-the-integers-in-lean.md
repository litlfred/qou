---
# qou-rdgl
$schema: bean/1.0.0
title: Reduction theory for GL_N of the integers and of rings of integers, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:07:54Z
updated_at: 2026-12-23T00:50:00Z
parent: qou-g7f9
---

Part 5 of the list on qou-g7f9 (Borel's rank theorem, issue #17599). Interface agreed with the lead thread; the torus coordinates and all constants stay explicit, because Borel's growth conditions on forms need them.

## Slices

- [ ] S1: Hermite and Minkowski. Let K be an Archimedean ordered field, V a K-module with a positive definite symmetric form, L the lattice spanned by finitely many linearly independent vectors. L has a basis with Gram-Schmidt coefficients at most 1/2 and d_i <= (4/3) d_(i+1), d_i the squared Gram-Schmidt lengths. Archimedean is needed: Z^2 with Q(x,y) = (x + a y)^2 + e y^2, a irrational and e infinitesimal, has no shortest nonzero vector.
- [ ] S1b: the group form GL_N(K) = (Siegel set) * GL_N(Z), on KTheory.levelGL.
- [ ] S2: only finitely many g in GL_N(Z) move a Siegel set to meet itself, with an explicit bound on the entries.
- [ ] S3: SL_N(Z)\SL_N(R) has finite volume.
- [ ] S4: the same for GL_N of the ring of integers of a number field (finitely many cusps, indexed by ideal classes).

## Done when

S1 to S4 are proved in Lean with no sorry and no new axioms, and merged. No slice is a finished result on its own.

## 2026-12-22T23:07:54Z — claimed
Session https://claude.ai/code/session_01Qmmkt9J5MeiMNVLvKaDomP, project thread "Prove reduction theory for integral GL_N". Any math PR waits for an owner card.

## 2026-12-23T00:10:00Z — progress
S1, S1b, S2 proved (no sorry, standard axioms) on branch claude/siegel-reduction-2026-12-22, waiting on the owner's card: exists_basis_isSiegel, exists_equiv_isSiegel, exists_det_one_isSiegel (SL_n(Z)), exists_mul_mem_siegelSet, finite_siegelSet_inter, finite_coeff_isSiegel with explicit entry bound. S3 proved on branch claude/siegel-covolume-2026-12-23 (stacked): exists_isFundamentalDomain_SLZ, fundamental domain inside a Siegel set with finite measure for every Haar measure. Not merged, so none of these slices is done.
S4 scope from the lead thread: G^1 inside prod_v GL_N(F_v), Siegel sets relative to the upper triangular group over F, a finite set C in GL_N(F) with G^1 = GL_N(O_F) C S, finiteness per c, finite Haar measure; torus coordinates explicit. Route: reduction for O_F-lattices of rank N in (F ⊗ R)^N, with class group finiteness and Dirichlet's unit theorem.

## 2026-12-23T00:50:00Z — S4 design
Literature: Borel, Introduction aux groupes arithmetiques (1969); Humphreys, Arithmetic Groups (LNM 789); Fieker-Stehle 2010, Short bases of lattices over number fields (pseudo-bases); Weil, Adeles and algebraic groups (adelic reduction for GL_N). Plan, each a separate Lean slice with no sorry:
- S4a unit balancing: for y in (R_{>0})^{places}, a unit u makes every y_w |u|_w^2 comparable to the mean, with an explicit constant; from Mathlib's fundamentalCone (exists_unit_smul_mem, bounded ZSpan fundamental domain).
- S4b Minkowski for O_K-lattices of rank N in (K tensor R)^N: a nonzero vector of height prod_w |v|_w^{e_w} bounded by covolume; from Mathlib's convex body theorem.
- S4c reduction: every O_K-lattice has a pseudo-basis (a_i, b_i), a_i from a fixed finite set of ideal representatives (class group), size-reduced modulo O_K at every place, torus coordinates balanced by S4a and with N(d_i) <= t N(d_{i+1}); induction by a vector of least height and the quotient by its K-line, as in exists_basis_cons.
- S4d group form G^1 = GL_N(O_K) C S, finiteness per pair in C, finite Haar measure of S in G^1, hence finite covolume.
Pushed state: S1-S3 on branches claude/siegel-reduction-2026-12-22 and claude/siegel-covolume-2026-12-23, each waiting on an owner card.
