# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sekatski–Guryanova–Kothakonda–Skotiniotis conjecture on exact measure-and-prepare cloning of amplitude-damping channels

## Original statement

    Let $\mathcal D=\{\mathcal E_\gamma:\gamma\in[0,1]\}$ be the qubit amplitude-damping family. For each positive integer $N$, the authors conjecture that no deterministic measure-and-prepare process using $N$ queries of the same unknown $\mathcal E_\gamma$ can produce the joint channel $\mathcal E_\gamma^{\otimes N}$ exactly for every $\gamma\in[0,1]$.
    
    The measurement can have an arbitrary measurable outcome space $(\Omega,\Sigma)$, including continuous outcomes, and can use the query slots in a general process. If $\mu_\gamma$ is its outcome law and $K(\omega)$ is the unnormalized Choi matrix of the global channel prepared at outcome $\omega$, the exactness condition to rule out is
    $$
    \int_\Omega K(\omega)\,d\mu_\gamma(\omega)=J_\gamma^{\otimes N}
    \qquad\text{for every }\gamma\in[0,1].
    $$
    Here $J_\gamma$ is the unnormalized Choi matrix of $\mathcal E_\gamma$. One fixed measurement and one fixed conditional preparation must satisfy the equation simultaneously for the entire family.

## Source or original work

    Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda and Michalis Skotiniotis, Cloning Quantum Channels, arXiv:2509.08059v1, 9 September 2025, DOI 10.48550/arXiv.2509.08059. Section V D 4, page 17, first paragraph after Equation 98.

## Definitions and assumptions

    In the computational basis the Kraus matrices are
    $$
    A_0=\begin{pmatrix}1&0\\0&\sqrt{1-\gamma}\end{pmatrix},
    \qquad
    A_1=\begin{pmatrix}0&\sqrt{\gamma}\\0&0\end{pmatrix}.
    $$
    Use reference-first Choi coordinates, so
    $$
    J_\gamma[(r,o),(r',o')]=\sum_{k=0}^1 A_k[o,r]\,\overline{A_k[o',r']}.
    $$
    The measurement is represented by positive semidefinite effects $T(S)$ indexed by measurable events $S\in\Sigma$. The effects vanish on the empty set and are countably additive entrywise. For every independently chosen tuple of qubit channels $(C_i)_{i=1}^N$, the measurement gives a probability law determined by
    $$
    \mu_C(S)=\operatorname{Tr}\!\left(T(S)\bigotimes_{i=1}^N J(C_i)\right)
    \quad (S\in\Sigma).
    $$
    For the cloning task, $\mu_\gamma$ is the law for the tuple with every slot equal to $\mathcal E_\gamma$. The preparation $K$ is entrywise measurable. At each outcome it is positive semidefinite and satisfies $\operatorname{Tr}_{\mathrm{out}}K(\omega)=I_{2^N}$. All output sites are traced out. The preparation may be any global channel and the integral is taken entrywise.

## Source attribution

Authors: Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda, Michalis Skotiniotis

Location: Page 17, Section V D 4, first paragraph after Equation 98.

Registration kind: `open-question`

The authors posed the conjecture for arbitrary measure-and-prepare strategies. Trureturing contributors prove the finite trace-pairing special case.

Previous manuscript commit: `f6ed5f7342aa82d43267b81cdb1d49d84c098646`

## 中文题名

Sekatski、Guryanova、Kothakonda 与 Skotiniotis 关于振幅阻尼信道测量后制备精确克隆的猜想

## 中文题面

记 $\mathcal D=\{\mathcal E_\gamma:\gamma\in[0,1]\}$ 为单量子比特振幅阻尼信道族。对每个正整数 $N$，作者猜想，任何使用同一未知信道 $\mathcal E_\gamma$ 的 $N$ 次查询的确定性测量后制备过程，都无法对全部 $\gamma\in[0,1]$ 精确输出联合信道 $\mathcal E_\gamma^{\otimes N}$。

测量可取任意可测结果空间 $(\Omega,\Sigma)$，包括连续结果，并允许一般查询过程。记 $\mu_\gamma$ 为结果律，$K(\omega)$ 为结果 $\omega$ 所对应的全局制备信道的未归一化 Choi 矩阵。要排除的精确性条件为
$$
\int_\Omega K(\omega)\,d\mu_\gamma(\omega)=J_\gamma^{\otimes N}
\qquad\text{对所有 }\gamma\in[0,1].
$$
其中 $J_\gamma$ 为 $\mathcal E_\gamma$ 的未归一化 Choi 矩阵。同一套测量和条件制备必须对整个信道族同时满足等式。

## 中文假设

在计算基下，Kraus 矩阵为
$$
A_0=\begin{pmatrix}1&0\\0&\sqrt{1-\gamma}\end{pmatrix},
\qquad
A_1=\begin{pmatrix}0&\sqrt{\gamma}\\0&0\end{pmatrix}.
$$
Choi 矩阵指标依次为参考位和输出位，因此
$$
J_\gamma[(r,o),(r',o')]=\sum_{k=0}^1 A_k[o,r]\,\overline{A_k[o',r']}.
$$
测量由可测事件 $S\in\Sigma$ 上的正半定效应 $T(S)$ 表示。空集的效应为零，效应按矩阵元可数可加。对每个独立选择的单量子比特查询信道元组 $(C_i)_{i=1}^N$，测量给出概率律
$$
\mu_C(S)=\operatorname{Tr}\!\left(T(S)\bigotimes_{i=1}^N J(C_i)\right)
\quad (S\in\Sigma).
$$
在克隆任务中，$\mu_\gamma$ 是各槽都接入 $\mathcal E_\gamma$ 时的结果律。制备 $K$ 按矩阵元可测，在每个结果处均为正半定矩阵并满足 $\operatorname{Tr}_{\mathrm{out}}K(\omega)=I_{2^N}$。偏迹取遍所有输出位。制备可以是任意全局信道，积分按矩阵元取。

## 中文来源说明

Pavel Sekatski、Yelena Guryanova、Naga Bhavya Teja Kothakonda 与 Michalis Skotiniotis，《Cloning Quantum Channels》，arXiv:2509.08059v1，2025 年 9 月 9 日，DOI 10.48550/arXiv.2509.08059。第 17 页第五节 D 小节第四部分，式 (98) 后首段。

## Mathematical value

The coherent construction is exact when the number of queries equals the number of outputs. The finite matrix result shows the obstruction when information about the unknown channel passes through one of finitely many classical outcomes with trace-pairing weights. Each outcome may prescribe an arbitrary global channel.

## 中文价值说明

相干构造在查询次数与输出副本数相等时达到精确克隆。有限矩阵结果说明，当未知信道的信息经由有限个经典结果传递且权重由迹配对给出时，精确克隆无法实现。每个结果都可以指定任意全局信道。
