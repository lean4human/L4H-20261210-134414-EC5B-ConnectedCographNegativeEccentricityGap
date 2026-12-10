# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The sharp negative eccentricity gap for connected cographs (Manna–Mandal–Tura, Open Problem 14.3)

## Original statement

    Determine the sharp eigenvalue-free interval on the negative side between $-1-\sqrt{2}$ and $-2$ for finite connected cographs, using the survey’s maximum-rule eccentricity matrix $E_{\max}$.
    
    The Lean target states the answer that there is no nonempty open interval in the stated band that is free of eigenvalues uniformly over the class. For every $a,b\in\mathbb R$ with $-1-\sqrt{2}\le a<b\le -2$, there exist a finite connected cograph $G$ with vertex set $V$, a real eigenvalue $\lambda\in(a,b)$, and a nonzero vector $v\in\mathbb R^V$ such that
    $$E_{\max}(G)v=\lambda v.$$

## Source or original work

    Pallabi Manna, Santanu Mandal and Fernando C. Tura, The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix, arXiv:2611.06981v1 (2026), Open Problem 14.3, p. 22, general cograph interval branch.

## Definitions and assumptions

    A cograph is a finite simple undirected graph with no induced four-vertex path $P_4$. For a connected graph $G$, write $d_G(u,w)$ for graph distance and $e_G(u)=\max_{w\in V}d_G(u,w)$ for the eccentricity of $u$. The survey defines
    $$
    (E_{\max}(G))_{uw}=
    \begin{cases}
    d_G(u,w),&d_G(u,w)=\max\{e_G(u),e_G(w)\},\\
    0,&\text{otherwise}.
    \end{cases}
    $$
    The standard minimum-rule matrix $E_{\min}$ uses the same distance entry when $d_G(u,w)=\min\{e_G(u),e_G(w)\}$ and zero elsewhere. The maximum rule specifies the target. The cited proof gives the same graph, eigenvalue and nonzero vector for both rules.
