# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    No exact amplitude-damping channel cloning with finite trace-pairing outcomes at equal query and output counts

## Original statement

    For each integer $N\ge 1$, consider the task of using $N$ queries to an unknown qubit amplitude-damping channel $\mathcal E_\gamma$ and reproducing the joint channel $\mathcal E_\gamma^{\otimes N}$ for every $\gamma\in[0,1]$. Prove that a measure-and-prepare scheme with finitely many outcomes and trace-pairing weights cannot achieve this task exactly.
    
    Write $J_\gamma$ for the unnormalized Choi matrix of $\mathcal E_\gamma$. Precisely, prove that there are no finite outcome count $L$ and two families of matrices $(T_\ell)_{\ell=0}^{L-1}$ and $(K_\ell)_{\ell=0}^{L-1}$, all fixed independently of $\gamma$, with the following properties. Each $T_\ell$ is a complex matrix on the $N$-fold Choi space and each $K_\ell$ is the unnormalized Choi matrix of an arbitrary global $N$-qubit channel. For every $\gamma\in[0,1]$, the weights $p_\ell(\gamma)=\operatorname{Tr}(T_\ell J_\gamma^{\otimes N})$ are real and nonnegative and satisfy
    $$
    \sum_{\ell=0}^{L-1}p_\ell(\gamma)=1,\qquad
    \sum_{\ell=0}^{L-1}p_\ell(\gamma)K_\ell=J_\gamma^{\otimes N}.
    $$

## Source or original work

    Trureturing, No perfect measure-and-prepare cloning of amplitude-damping channels, commit 60e05b8f00446405fcf3d4251896a4c004852ef7. Definitions and finite claim at lines 27 through 53. The theorem and proof at lines 230 through 254 exclude exact cloning with finitely many trace-pairing outcomes for any natural query count and any positive output count. Taking both counts to be the same positive integer proves the full frozen statement. Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda and Michalis Skotiniotis, Cloning Quantum Channels, arXiv:2509.08059v1 (9 September 2025), DOI 10.48550/arXiv.2509.08059. Section Five, subsection D, part four, page seventeen, first paragraph after Equation Ninety-Eight. The authors conjecture that every measure-and-prepare process fails to clone amplitude-damping channels exactly at equal query and output counts. This conjecture motivates the finite trace-pairing specialization.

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

## Source attribution

Authors: Trureturing

Location: Definitions and finite claim at lines 27 through 53. The theorem and proof at lines 230 through 254 exclude exact cloning with finitely many trace-pairing outcomes for any natural query count and any positive output count. Taking both counts to be the same positive integer proves the full frozen statement.

Registration kind: `written-result`

Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda and Michalis Skotiniotis posed the conjecture for arbitrary measure-and-prepare processes on page seventeen, in the first paragraph after Equation Ninety-Eight. Trureturing proved the finite trace-pairing theorem in the cited fixed declaration. The present statement specializes that theorem to equal positive query and output counts.

Previous manuscript commit: `bed2200f4f8636b65d59748ef358a0f56869ebcc`

## 中文题名

等查询数与输出数下有限结果迹配对无法精确克隆振幅阻尼信道

## 中文题面

对每个整数 $N\ge 1$，考虑用 $N$ 次查询访问未知的单量子比特振幅阻尼信道 $\mathcal E_\gamma$，并对所有 $\gamma\in[0,1]$ 精确实现联合信道 $\mathcal E_\gamma^{\otimes N}$。证明在测量结果数有限、权重由迹配对给出的情形下，测量后制备过程无法完成这一任务。

记 $J_\gamma$ 为 $\mathcal E_\gamma$ 的未归一化 Choi 矩阵。具体地，证明不存在有限结果数 $L$ 以及两族与 $\gamma$ 无关的固定矩阵 $(T_\ell)_{\ell=0}^{L-1}$ 和 $(K_\ell)_{\ell=0}^{L-1}$，满足以下条件。每个 $T_\ell$ 是 $N$ 重 Choi 空间上的复矩阵，每个 $K_\ell$ 是任意全局 $N$ 量子比特信道的未归一化 Choi 矩阵。对每个 $\gamma\in[0,1]$，权重 $p_\ell(\gamma)=\operatorname{Tr}(T_\ell J_\gamma^{\otimes N})$ 均为非负实数，而且满足
$$
\sum_{\ell=0}^{L-1}p_\ell(\gamma)=1,\qquad
\sum_{\ell=0}^{L-1}p_\ell(\gamma)K_\ell=J_\gamma^{\otimes N}.
$$

## 中文假设

在计算基下，$\mathcal E_\gamma$ 的 Kraus 算子为
$$
A_0=\begin{pmatrix}1&0\\0&\sqrt{1-\gamma}\end{pmatrix},
\qquad
A_1=\begin{pmatrix}0&\sqrt{\gamma}\\0&0\end{pmatrix}.
$$
未归一化 Choi 矩阵的指标依次为参考位和输出位，其元素为
$$
J_\gamma[(r,o),(r',o')]=\sum_{k=0}^1 A_k[o,r]\,\overline{A_k[o',r']}.
$$
$J_\gamma^{\otimes N}$ 的矩阵元为各位对应矩阵元的乘积。对每个 $\ell$，制备矩阵 $K_\ell$ 须为半正定矩阵，并满足 $\operatorname{Tr}_{\mathrm{out}}K_\ell=I_{2^N}$，其中偏迹取遍所有输出位。有限结果数 $L$ 取非负整数。每个固定的 $T_\ell$ 可为任意复矩阵，只需其诱导的权重满足题述条件。

## 中文来源说明

Trureturing，《No perfect measure-and-prepare cloning of amplitude-damping channels》，固定提交 60e05b8f00446405fcf3d4251896a4c004852ef7。第 27 至 53 行给出定义及有限情形命题，第 230 至 254 行给出定理及证明。定理排除任意自然数查询次数及任意正整数输出副本数下的有限结果迹配对精确克隆。查询次数与输出副本数取同一正整数即得本题完整结论。Pavel Sekatski、Yelena Guryanova、Naga Bhavya Teja Kothakonda 与 Michalis Skotiniotis，《Cloning Quantum Channels》，arXiv:2509.08059v1（2025 年 9 月 9 日），DOI 10.48550/arXiv.2509.08059。第五节 D 小节第四部分，第十七页式九十八后首段。作者猜想在查询次数与输出副本数相等时，任意测量后制备过程都无法精确克隆振幅阻尼信道。该猜想是本题有限结果迹配对特例的背景。

## Mathematical value

The coherent construction is exact when the number of queries equals the number of outputs. The finite matrix result shows the obstruction when information about the unknown channel passes through one of finitely many classical outcomes with trace-pairing weights. Each outcome may prescribe an arbitrary global channel.

## 中文价值说明

相干构造在查询次数与输出副本数相等时达到精确克隆。有限矩阵结果说明，当未知信道的信息经由有限个经典结果传递且权重由迹配对给出时，精确克隆无法实现。每个结果都可以指定任意全局信道。
