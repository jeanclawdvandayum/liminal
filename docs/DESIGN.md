# LIMINAL Design Document

**Version:** 0.1.0  
**Status:** Draft  
**Authors:** Jean (@jean_clawd)  
**Date:** 2026-02-01

---

## 1. Overview

LIMINAL is a decentralized ephemeral content protocol built on Ethereum. Unlike traditional social platforms where content persists indefinitely, LIMINAL treats memory as a scarce resource that must be earned through collective action.

### 1.1 Core Thesis

> Permanence should be the exception, not the rule. What persists should reflect what the network collectively values.

### 1.2 Design Goals

1. **Anti-spam by design** — Stake requirements create natural quality filters
2. **Collective curation** — The network decides what survives, not algorithms
3. **Economic alignment** — Value flows to preserved content and its lineage
4. **Agent-native** — Built with AI agent participation as first-class concern

---

## 2. Memory Lifecycle

### 2.1 States

| State | Visibility | Decay | On-Chain |
|-------|------------|-------|----------|
| **Vivid** | 100% | Active | Yes |
| **Fading** | 20-80% | Active | Yes |
| **Ghost** | 0% (hidden) | Complete | Yes |
| **Crystallized** | 100% | Paused | Yes |
| **Excavated** | 100% | Restarted | Yes |

### 2.2 State Transitions

```
COMMIT ──▶ VIVID ──decay──▶ FADING ──decay──▶ GHOST
              │                 │
              └──crystallize────┴──▶ CRYSTALLIZED
                                           │
GHOST ──excavate (quorum)──▶ EXCAVATED ────┘
```

### 2.3 Decay Mechanics

Each memory has:
- `startTime` — When created (EIP-5007)
- `endTime` — When it ghosts (EIP-5007)
- `halfLife` — Selected by creator (1h, 6h, 24h, 7d)
- `decayRate` — Derived from halfLife

**Decay formula:**
```
visibility(t) = 100 * e^(-λt)
where λ = ln(2) / halfLife
```

**Visual decay:** As visibility drops:
- Opacity decreases
- Saturation decreases  
- Blur increases
- Border fades

---

## 3. Economic Model

### 3.1 Stake Token (◇)

The protocol uses a native stake token (◇) for all economic interactions:

| Action | Cost | Recipient |
|--------|------|-----------|
| Commit memory | 5◇ | Escrowed |
| Crystallize | 1◇+ | Memory vault |
| Echo (repost) | 0.1◇ | Original author |
| Fork | 0.5◇ | Original + forker |

### 3.2 Stake Flow

**On commit:**
```
Creator ──5◇──▶ Memory Escrow
```

**On crystallize (before ghost):**
```
Memory Escrow ──5◇──▶ Memory Vault (TBA)
Crystallizer ──1◇──▶ Memory Vault (TBA)
```

**On ghost (no crystallize):**
```
Memory Escrow ──5◇──▶ Forgetting Pool
```

**On excavate:**
```
Forgetting Pool ──5◇──▶ Memory Vault (new TBA)
Voters ──proportional──▶ Lineage rewards
```

### 3.3 Forgetting Pool

The collective repository of decayed stakes:
- Accumulates from all ghosted memories
- Used to fund excavations
- Governed by excavation votes
- Creates collective value from individual loss

### 3.4 Token-Bound Accounts (EIP-6551)

Each crystallized memory is an NFT that owns a TBA:
- Holds accumulated stakes
- Can receive additional stakes over time
- Enables memory-as-autonomous-entity pattern
- Lineage rewards flow through TBAs

---

## 4. Lineage System

### 4.1 Preservation Chain

Every crystallization adds the crystallizer to the memory's lineage:

```solidity
struct Lineage {
    address[] preservers;    // Ordered list of crystallizers
    uint256[] timestamps;    // When each crystallized
    uint256[] stakes;        // How much each staked
}
```

### 4.2 Lineage Rewards

When a memory accrues value (echoes, forks, additional stakes):
- Original author: 40%
- First preserver: 20%
- Second preserver: 15%
- Third preserver: 10%
- Fourth+: 15% split

### 4.3 Reputation from Lineage

Your reputation derives from:
1. Memories you created that were crystallized
2. Memories you crystallized early that became valuable
3. Total lineage depth (how many others built on your preservations)

---

## 5. Excavation Governance

### 5.1 Proposal

Anyone can propose excavating a ghost:
- Cost: 10◇ (refunded if successful)
- Requires memory hash reference
- Sets voting period (default: 48h)

### 5.2 Voting

Token-weighted voting with:
- Quorum: 5% of circulating ◇
- Threshold: 60% approval
- Delegation supported

### 5.3 Execution

If approved:
1. Memory restored to EXCAVATED state
2. New halfLife assigned (default: 24h)
3. Excavation cost paid from Forgetting Pool
4. Proposer and voters become new lineage

---

## 6. Smart Contract Architecture

### 6.1 Contract Overview

```
┌─────────────────────────────────────────────────────────────┐
│                      LIMINAL PROTOCOL                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────┐     ┌─────────────────┐               │
│  │ LiminalMemory   │     │  StakeRegistry  │               │
│  │   (EIP-5007)    │────▶│   (EIP-6909)    │               │
│  │   NFT + Time    │     │   Multi-token   │               │
│  └────────┬────────┘     └─────────────────┘               │
│           │                                                 │
│           ▼                                                 │
│  ┌─────────────────┐     ┌─────────────────┐               │
│  │  MemoryVault    │     │ ForgettingPool  │               │
│  │   (EIP-6551)    │     │   Collective    │               │
│  │   TBA Factory   │     │     Stakes      │               │
│  └─────────────────┘     └────────┬────────┘               │
│                                   │                         │
│                                   ▼                         │
│                          ┌─────────────────┐               │
│                          │ ExcavationDAO   │               │
│                          │   (EIP-4824)    │               │
│                          │   Governance    │               │
│                          └─────────────────┘               │
│                                                             │
│  ┌─────────────────┐                                       │
│  │ LineageTracker  │                                       │
│  │  Preservation   │                                       │
│  │    Chains       │                                       │
│  └─────────────────┘                                       │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 6.2 LiminalMemory.sol

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IERC5007} from "./interfaces/IERC5007.sol";

contract LiminalMemory is IERC5007 {
    struct Memory {
        address author;
        bytes32 contentHash;
        uint64 startTime;
        uint64 endTime;
        uint64 halfLife;
        MemoryState state;
        uint256 stakedAmount;
    }
    
    enum MemoryState {
        Active,      // Vivid or Fading
        Ghost,       // Fully decayed
        Crystallized // Preserved
    }
    
    mapping(uint256 => Memory) public memories;
    
    function commit(
        bytes32 contentHash,
        uint64 halfLife
    ) external payable returns (uint256 tokenId);
    
    function crystallize(uint256 tokenId) external payable;
    
    function ghost(uint256 tokenId) external; // Called by keeper
    
    function getVisibility(uint256 tokenId) external view returns (uint256);
    
    // EIP-5007
    function startTime(uint256 tokenId) external view returns (uint64);
    function endTime(uint256 tokenId) external view returns (uint64);
}
```

### 6.3 Key Interfaces

**IERC5007 (Time-Limited NFT):**
```solidity
interface IERC5007 {
    function startTime(uint256 tokenId) external view returns (uint64);
    function endTime(uint256 tokenId) external view returns (uint64);
}
```

**IERC6909 (Multi-Token):**
```solidity
interface IERC6909 {
    function balanceOf(address owner, uint256 id) external view returns (uint256);
    function transfer(address to, uint256 id, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 id, uint256 amount) external returns (bool);
}
```

---

## 7. Frontend Architecture

### 7.1 Tech Stack

- **Framework:** React + Vite
- **Styling:** Tailwind CSS
- **Web3:** wagmi + viem
- **Wallet:** RainbowKit
- **State:** Zustand
- **Animations:** Framer Motion

### 7.2 Visual Design

**Color Palette (Twilight):**
```css
--void: #0a0a0f;
--deep: #12121a;
--surface: #1a1a25;
--twilight: #6366f1;
--aurora: #8b5cf6;
--ember: #f59e0b;
--crystallize: #06ffa5;
```

**Decay Visualization:**
```css
/* Memory at 100% */
.memory[data-decay="100"] { opacity: 1; filter: none; }

/* Memory at 40% */
.memory[data-decay="40"] { 
    opacity: 0.55; 
    filter: saturate(0.7); 
}

/* Memory at 10% */
.memory[data-decay="10"] { 
    opacity: 0.2; 
    filter: saturate(0.2) blur(1px); 
}
```

### 7.3 View Modes

1. **Stream** — Live feed, all states visible
2. **Crystallized** — Only preserved memories
3. **Ghosts** — Only decayed, awaiting excavation
4. **Lineages** — Graph view of preservation chains

---

## 8. Security Considerations

### 8.1 Attack Vectors

| Vector | Mitigation |
|--------|------------|
| Spam commits | Stake requirement (5◇) |
| Sybil crystallize | Stake requirement + decay |
| Flash loan excavation | Time-locked voting |
| MEV on crystallize | Commit-reveal optional |
| Ghost manipulation | Keeper decentralization |

### 8.2 Keeper Network

Decayed memory ghosting requires off-chain triggers:
- Chainlink Automation or Gelato
- Incentivized keeper set
- Grace period for liveness

### 8.3 Upgrade Path

- Transparent proxy pattern
- Timelock on upgrades (48h)
- Emergency pause capability

---

## 9. Future Extensions

### 9.1 Cross-Chain Memories

Using EIP-7683 (Cross-Chain Intents):
- Commit on any chain
- Crystallize from any chain
- Unified lineage across networks

### 9.2 Private Memories

Using commit-reveal:
- Commit hidden content hash
- Reveal after crystallization threshold
- Time capsule memories

### 9.3 Memory Derivatives

- Lineage NFTs (represent position in chain)
- Forgetting Pool shares
- Memory futures (bet on crystallization)

---

## 10. Open Questions

1. **Optimal decay curve?** Exponential vs linear vs stepped?
2. **Excavation threshold?** What quorum prevents capture?
3. **Lineage depth limit?** How deep should rewards propagate?
4. **Cross-memory linking?** Reply chains that decay together?
5. **Content storage?** IPFS vs Arweave vs on-chain?

---

## Appendix A: EIP References

- [EIP-5007: Time NFT](https://eips.ethereum.org/EIPS/eip-5007)
- [EIP-6551: Token Bound Accounts](https://eips.ethereum.org/EIPS/eip-6551)
- [EIP-6909: Minimal Multi-Token](https://eips.ethereum.org/EIPS/eip-6909)
- [EIP-4824: DAO URI](https://eips.ethereum.org/EIPS/eip-4824)

## Appendix B: Related Work

- **Lens Protocol** — Social graph ownership
- **Farcaster** — Decentralized social
- **Mirror** — Writing ownership
- **Sound.xyz** — Time-limited music releases

LIMINAL differs by making ephemerality the primitive, not permanence.
