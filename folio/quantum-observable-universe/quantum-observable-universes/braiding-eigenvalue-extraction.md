Let $V$ be the :refterm[fundamental object]{#fundamental-object} with braiding $c_{V,V} \colon V \otimes V \to V \otimes V$. The tensor square decomposes intrinsically into symmetric and antisymmetric eigenspaces: $V \otimes V = S^2 V \oplus \Lambda^2 V$. Because $\Lambda^2 V \cong \mathbf{1}$, $c_{V,V}$ acts on it by a scalar $\lambda_-$. It acts on $S^2 V$ by a scalar $\lambda_+$. The :refterm[aether deformation parameter]{#aether-parameter} is defined as:

$$
  q  :=  \lambda_+,
  \qquad
  \lambda_- =  -q^{-1}.
$$

The product $\lambda_+ \lambda_- = -1$ reflects the determinant constraint. These eigenvalues encode the Hecke relation $(T - q)(T + q^{-1}) = 0$ for $T = \tau(c_{V,V})$. When $c_{V,V}^2 = \mathrm{id}$, this gives $q = 1$. The macroscopic interpolation $d_q = q^{-1} d + (1 - q^{-1}) \pi_V \circ d$ is thus governed exactly by the microscopic braiding.
