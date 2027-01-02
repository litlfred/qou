Let the Markov trace of a nuclear configuration $\mathcal{N}(Z, N)$ factor into generator volumes, $\mathrm{tr}_{\mathrm{Markov}}(\mathcal{N}(Z, N)) = \prod_{i=0}^{A-2}\hat{V}_i$ with $\hat{V}_i = z \cdot a_i + b_i$ ([factorization theorem](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)), and suppose no $\hat{V}_i$ vanishes. The **:defterm[quantum dilogarithm volume]{#quantum-dilogarithm-volume}** of $\mathcal{N}(Z, N)$ is

$$
  \Phi_q(\mathcal{N}(Z, N))
   := 
  \sum_{i=0}^{A-2} \log |z \cdot a_i + b_i|
  = 
  \log \prod_{i=0}^{A-2} |\hat{V}_i|.
$$

By the factorization theorem it is the logarithm of the Markov trace itself,

$$
  \Phi_q(\mathcal{N}(Z, N)) = \log\bigl|\mathrm{tr}_{\mathrm{Markov}}(\mathcal{N}(Z, N))\bigr|.
$$

$\Phi_q$ is read as a $q$-deformation of the hyperbolic volume.
