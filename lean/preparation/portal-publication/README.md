# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sekatski–Guryanova–Kothakonda–Skotiniotis conjecture on finite-outcome amplitude-damping cloning at equal counts

## Original statement

    For each integer $N\ge 1$, consider the task of using $N$ queries to an unknown qubit amplitude-damping channel $\mathcal E_\gamma$ and reproducing the joint channel $\mathcal E_\gamma^{\otimes N}$ for every $\gamma\in[0,1]$. Prove the finite-outcome, trace-pairing case of the conjecture that measure-and-prepare cannot achieve this task exactly.
    
    Write $J_\gamma$ for the unnormalized Choi matrix of $\mathcal E_\gamma$. Precisely, prove that there are no finite outcome count $L$ and two families of matrices $(T_\ell)_{\ell=0}^{L-1}$ and $(K_\ell)_{\ell=0}^{L-1}$, all fixed independently of $\gamma$, with the following properties. Each $T_\ell$ is a complex matrix on the $N$-fold Choi space and each $K_\ell$ is the unnormalized Choi matrix of an arbitrary global $N$-qubit channel. For every $\gamma\in[0,1]$, the weights $p_\ell(\gamma)=\operatorname{Tr}(T_\ell J_\gamma^{\otimes N})$ are real and nonnegative and satisfy
    $$
    \sum_{\ell=0}^{L-1}p_\ell(\gamma)=1,\qquad
    \sum_{\ell=0}^{L-1}p_\ell(\gamma)K_\ell=J_\gamma^{\otimes N}.
    $$

## Source or original work

    Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda and Michalis Skotiniotis, Cloning Quantum Channels, arXiv:2509.08059v1 (9 September 2025), DOI 10.48550/arXiv.2509.08059. § V D 4, p. 17, paragraph after Eq. (98), the conjecture at N = M. This registration takes the finite-outcome case with trace-pairing weights.

## Definitions and assumptions

    In the computational basis the Kraus operators of $\mathcal E_\gamma$ are
    $$
    A_0=\begin{pmatrix}1&0\\0&\sqrt{1-\gamma}\end{pmatrix},
    \qquad
    A_1=\begin{pmatrix}0&\sqrt{\gamma}\\0&0\end{pmatrix}.
    $$
    The unnormalized Choi matrix is indexed by reference and output pairs in that order, with
    $$
    J_\gamma[(r,o),(r',o')]=\sum_{k=0}^1 A_k[o,r]\,\overline{A_k[o',r']}.
    $$
    The entries of $J_\gamma^{\otimes N}$ are the products of the corresponding single-site entries. For each $\ell$, the preparation condition on $K_\ell$ is positive semidefiniteness and $\operatorname{Tr}_{\mathrm{out}}K_\ell=I_{2^N}$, where the trace is over all output sites. The finite count $L$ ranges over the nonnegative integers. Each fixed $T_\ell$ may be any complex matrix subject to the stated conditions on the weights.
