The standard periodic table organizes elements by :refterm[electron]{#meqou-standard-model:electron-knot}
configuration (rows = periods, columns = groups).  A
**knot-centric periodic table** reorganizes by the underlying
knot topology: nuclear Borromean shell structure and the electron
level words $e_n = \sigma_0\sigma_1\sigma_0\sigma_2\cdots\sigma_n$.  Under this reorganization shell
structure and magic numbers follow from one threshold, the level
$N = 3$ from which the highest-$j$ sub-level is lowered.
[The shell-transition reading](#meqou-standard-model:rem:shell-transition-knot-interpretation) reads that threshold as the number of strands of
the Borromean baryon.

**Organizing principles.**

1. **Rows**: nuclear HO level $N$ with magic splits
   ([shell-transition knot](#meqou-standard-model:prop:shell-transition-knot)).
   Each row boundary is a magic number (stability pair).

2. **Columns**: :refterm[proton]{#meqou-standard-model:categorical-proton} sub-shell filling order
   (Mayer--Jensen), left to right, with sub-shells
   separated by gaps and elements filling sequentially
   by $Z$ within each sub-shell (the left-to-right
   magic-receptive-to-magic pattern is detailed under
   *Column structure* below).

   The sub-shell capacities follow the spin-orbit
   splitting of the harmonic oscillator levels
   ([shell-transition knot](#meqou-standard-model:prop:shell-transition-knot)):
   each sub-level $nl_j$ accommodates $2j + 1$ protons.
   The electron shell structure is determined by the
   eigenvalues of the photon-electron transfer matrix
   $T_{\gamma e}(q)$
   ([shell structure eigenvalues](#meqou-empirics:prop:shell-structure-eigenvalues)):
   at the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$, the larger eigenvalue
   $\lambda_+ \approx 1.1073$ governs shell energy scaling via a
   Chebyshev recurrence.

3. **Color coding**: $k_\alpha$ (number of $\alpha$ sub-links
   in the :refterm[nucleus]{#meqou-standard-model:stable-nucleus}), magic-receptive status (whether the element
   is in a spin-orbit magic shell).

**Row structure (nuclear side).**

See [Table 1](#tbl:knot-centric-table-table1-data).

Rows 1--3 close at pure HO shell boundaries.  Rows 4--7
are magic shells created by spin-orbit coupling
(threshold $N = 3$, conjecturally the strand count of $\mathcal{B}_3$): the highest-$j$
sub-level drops into the previous HO shell, creating a
new stability pair.  Elements in these rows are
**magic-receptive**: they fill the spin-orbit-split
sub-shell that leads to the next magic number.

**Column structure (proton sub-shell filling).**

Within each row, elements fill left to right through the
Mayer--Jensen sub-shells.  The sub-shell sequence for
each row is:

See [Table 2](#tbl:knot-centric-table-table2-data).

Each sub-shell group is separated by a gap in the grid.
The first element in a row (far left) is the
magic-receptive element, the first proton past the
previous stability pair.  The last element (far right) is
the magic number that closes the shell.

**Transfer matrix backbone.**

The computational backbone of the table is the transfer matrix
product ([transfer matrix operator](#meqou-standard-model:def:transfer-matrix-operator)).
Each nucleon pair contributes a $2 \times 2$ matrix $T_{ij}(q)$
with three crossing types:

See [Table 3](#tbl:knot-centric-table-table3-data).

The nuclear Skein polynomial
$P_{\mathcal{N}}(q) = \prod_i \hat{V}_i(q)$
([Skein polynomial](#meqou-standard-model:prop:skein-polynomial-transfer-matrix))
is computed in factored form by $\binom{A}{2}$ matrix
multiplications.  :refterm[Beta decay]{#meqou-standard-model:beta-decay-skein} shifts each crossing by the
universal matrix $\Delta_\beta(q)$
([beta decay matrix](#meqou-standard-model:prop:beta-decay-transfer-matrix)),
independent of partner nucleon type.

**Knot coverage.**

The generation completeness theorem
([generation completeness](#meqou-geometry-and-mass:thm:generation-completeness))
guarantees that every knot with Seifert genus $\leq 4$ is
reachable from the seven torus generators via Skein crossing
changes.  Detection is complete via Alexander surjectivity and
Markov non-degeneracy
([knot exhaustiveness](#meqou-foundations:rem:knot-exhaustiveness)).

**Element card.**

Each element displays:

- **Symbol** and atomic number
- **Nuclear word**: $Z\mathcal{B}_3 \oplus N\mathcal{B}_3$
  with $k_\alpha$ sub-links highlighted
- **:refterm[Electron knot]{#meqou-standard-model:electron-knot}**: the level word $e_n = \sigma_0\sigma_1\sigma_0\sigma_2\cdots\sigma_n$
  of the outermost occupied shell, whose writhe $n + 2$ gives the shell $n$
- **Transfer matrix data**: $\binom{A}{2}$ steps,
  numerator span of $P_{\mathcal{N}}$ at most $(A-1)(A+3)$, denominator dividing $(q^2+1)^{A-1}$
- **Shell eigenvalues**: dominant $\lambda_+^n$ and Chebyshev
  index at the element's outermost shell
- **$N_{\mathrm{pred}}$ vs $N_{\mathrm{obs}}$**: predicted
  and observed :refterm[neutron]{#meqou-standard-model:categorical-neutron} number
- **Magic-receptive indicator**: a row labelled
  *(magic-receptive)* indicates the element is in a
  spin-orbit magic shell
