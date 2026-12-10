# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Klavžar et al.’s Conjecture on Mobile General Position in Seven- and Ten-Cycle Cylinders

## Original statement

    Prove that for every integer $s\ge 5$, the two cylinders have mobile general position number $4$:
    
    $$\operatorname{Mob}_{\mathrm{gp}}(C_7\square P_s)=\operatorname{Mob}_{\mathrm{gp}}(C_{10}\square P_s)=4.$$

## Source or original work

    Sandi Klavžar, Aditi Krishnakumar, Dorota Kuziak, Ethan Shallcross, James Tuite and Ismael G. Yero, Moving through Cartesian products, coronas and joins in general position, arXiv:2505.00535v2 (2025). Journal publication: Discrete Applied Mathematics 379 (2026), 768–780, DOI 10.1016/j.dam.2025.10.041. §3, first paragraph after the proof of Proposition 3.7, printed and PDF p. 15. The question is restated in §5, fourth bullet, p. 19.

## Definitions and assumptions

    Here $C_r$ is the cycle on $r$ vertices, $P_s$ is the path on $s$ vertices, and $\square$ denotes the Cartesian product of graphs.
    
    A set of occupied vertices is in general position if no three distinct occupied vertices lie on a common shortest path. A legal move takes one robot along an edge to an unoccupied vertex and preserves general position. A general position set is mobile if some finite sequence of legal moves from that initial configuration visits every vertex at least once, counting the initially occupied vertices. The mobile general position number $\operatorname{Mob}_{\mathrm{gp}}(G)$ is the largest size of such a set in $G$.
