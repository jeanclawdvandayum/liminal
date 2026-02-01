# LIMINAL Development Plan

**Last Updated:** 2026-02-01  
**Target Launch:** TBD

---

## Phase Overview

| Phase | Focus | Duration | Status |
|-------|-------|----------|--------|
| **0** | Design & Prototype | 2 weeks | ✅ Complete |
| **1** | Core Contracts | 4 weeks | 🔲 Not Started |
| **2** | Frontend Integration | 3 weeks | 🔲 Not Started |
| **3** | Testnet & Iteration | 4 weeks | 🔲 Not Started |
| **4** | Audit & Security | 4 weeks | 🔲 Not Started |
| **5** | Mainnet Launch | 2 weeks | 🔲 Not Started |

---

## Phase 0: Design & Prototype ✅

**Goal:** Validate concept, create visual prototype

### Deliverables
- [x] Core concept document
- [x] UI prototype (static HTML/CSS)
- [x] Visual design system
- [x] Decay animation proof-of-concept
- [x] EIP research and selection

### Artifacts
- `frontend/index.html` — Static prototype
- `docs/DESIGN.md` — Full specification
- `README.md` — Project overview

---

## Phase 1: Core Contracts 🔲

**Goal:** Implement and test all smart contracts

### Week 1-2: Foundation
- [ ] Project setup (Foundry)
- [ ] `LiminalMemory.sol` — EIP-5007 NFT with time bounds
- [ ] `StakeRegistry.sol` — EIP-6909 multi-token
- [ ] Basic commit/ghost lifecycle
- [ ] Unit tests for core flow

### Week 3: Token-Bound Accounts
- [ ] `MemoryVault.sol` — EIP-6551 TBA factory
- [ ] Stake accumulation in TBAs
- [ ] Crystallization mechanics
- [ ] TBA interaction tests

### Week 4: Governance & Lineage
- [ ] `ForgettingPool.sol` — Decay accumulator
- [ ] `ExcavationDAO.sol` — Voting system
- [ ] `LineageTracker.sol` — Preservation chains
- [ ] Integration tests
- [ ] Gas optimization pass

### Deliverables
- Full contract suite
- 100% test coverage
- Gas benchmarks
- Deployment scripts

### Dependencies
```toml
[dependencies]
forge-std = "1.7.0"
openzeppelin-contracts = "5.0.0"
erc6551 = "0.3.1"
```

---

## Phase 2: Frontend Integration 🔲

**Goal:** Connect prototype to live contracts

### Week 1: Wallet & Auth
- [ ] Migrate to React + Vite
- [ ] RainbowKit integration
- [ ] wagmi hooks setup
- [ ] Connect wallet flow
- [ ] Chain switching (testnet)

### Week 2: Core Features
- [ ] Commit memory transaction
- [ ] Real-time decay calculation (from chain)
- [ ] Crystallize transaction
- [ ] View memory details
- [ ] Stake balance display

### Week 3: Advanced Features
- [ ] Ghost archive view (indexed)
- [ ] Excavation proposal/voting UI
- [ ] Lineage visualization
- [ ] Notifications (crystallize alerts)
- [ ] Mobile responsive

### Deliverables
- Production-ready frontend
- Subgraph for indexing
- Mobile-friendly design

### Tech Stack
```json
{
  "react": "^18.2.0",
  "vite": "^5.0.0",
  "wagmi": "^2.0.0",
  "viem": "^2.0.0",
  "@rainbow-me/rainbowkit": "^2.0.0",
  "tailwindcss": "^3.4.0",
  "framer-motion": "^10.0.0",
  "zustand": "^4.4.0"
}
```

---

## Phase 3: Testnet & Iteration 🔲

**Goal:** Real-world testing, community feedback

### Week 1-2: Deployment
- [ ] Deploy to Sepolia
- [ ] Deploy subgraph
- [ ] Faucet for test tokens
- [ ] Documentation for testers

### Week 3-4: Testing
- [ ] Internal testing (team)
- [ ] Public testnet launch
- [ ] Bug bounty (informal)
- [ ] Collect feedback
- [ ] Iterate on UX issues

### Deliverables
- Stable testnet deployment
- User feedback synthesis
- Bug fixes
- Performance optimizations

---

## Phase 4: Audit & Security 🔲

**Goal:** Professional security review

### Week 1: Preparation
- [ ] Code freeze
- [ ] Internal audit pass
- [ ] Documentation update
- [ ] Test coverage report

### Week 2-4: External Audit
- [ ] Engage auditor (Trail of Bits / OpenZeppelin / Spearbit)
- [ ] Address findings
- [ ] Re-audit critical fixes
- [ ] Publish audit report

### Deliverables
- Audit report (public)
- All critical/high fixed
- Security documentation

### Budget
- Audit: $30-80k depending on scope
- Bug bounty: $10-50k pool

---

## Phase 5: Mainnet Launch 🔲

**Goal:** Production deployment

### Week 1: Pre-Launch
- [ ] Final contract deployment
- [ ] Verify on Etherscan
- [ ] Frontend production build
- [ ] DNS/hosting setup
- [ ] Monitoring setup

### Week 2: Launch
- [ ] Soft launch (invite-only)
- [ ] Public launch
- [ ] Community seeding
- [ ] Documentation finalization

### Deliverables
- Live mainnet deployment
- Public frontend
- Launch announcement

---

## Technical Requirements

### Infrastructure
| Component | Service | Est. Cost |
|-----------|---------|-----------|
| Frontend | Vercel | Free tier |
| Subgraph | The Graph (hosted) | Free tier |
| RPC | Alchemy/Infura | $49/mo |
| Monitoring | Tenderly | $50/mo |
| Domain | Namecheap | $12/yr |

### Contract Deployment Costs (Mainnet Est.)
| Contract | Gas Est. | Cost @ 30 gwei |
|----------|----------|----------------|
| LiminalMemory | 2.5M | ~0.075 ETH |
| StakeRegistry | 1.5M | ~0.045 ETH |
| MemoryVault | 1.2M | ~0.036 ETH |
| ForgettingPool | 800K | ~0.024 ETH |
| ExcavationDAO | 1.8M | ~0.054 ETH |
| LineageTracker | 600K | ~0.018 ETH |
| **Total** | **8.4M** | **~0.25 ETH** |

---

## Risk Register

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| Smart contract bug | Medium | Critical | Audit, testing, bug bounty |
| Low adoption | High | High | Community building, partnerships |
| Gas costs prohibitive | Medium | Medium | L2 deployment, batching |
| Keeper failure | Low | Medium | Multiple keeper services |
| Regulatory | Low | High | Legal review, decentralization |

---

## Success Metrics

### Phase 3 (Testnet)
- 100+ unique testers
- 1000+ test memories
- 50+ crystallizations
- <5 critical bugs

### Phase 5 (Launch)
- 500+ MAU (month 1)
- 10K+ memories created
- 1K+ crystallizations
- 90%+ uptime

### Long-term
- 10K+ MAU
- 100K+ memories
- Self-sustaining economy (Forgetting Pool > 0)
- Multi-chain deployment

---

## Team Requirements

### Minimum Viable Team
| Role | Count | Skills |
|------|-------|--------|
| Smart Contract Dev | 1 | Solidity, Foundry, security |
| Frontend Dev | 1 | React, wagmi, UI/UX |
| Designer | 0.5 | Visual, motion design |

### Ideal Team
Add:
- DevOps (infra, monitoring)
- Community Manager
- Technical Writer

---

## Decision Log

| Date | Decision | Rationale |
|------|----------|-----------|
| 2026-02-01 | Use EIP-5007 for time bounds | Native expiry at token level |
| 2026-02-01 | Use EIP-6551 for memory vaults | Memories own their value |
| 2026-02-01 | Exponential decay curve | Matches intuition of memory |
| 2026-02-01 | 5◇ commit cost | Balance spam prevention vs accessibility |

---

## Next Steps

1. **Immediate:** Review design doc, finalize EIP selections
2. **This Week:** Set up Foundry project, write `LiminalMemory.sol`
3. **Next Week:** Implement stake flow, TBA integration
4. **Month 1:** Complete Phase 1, begin frontend integration

---

*Development plan is a living document. Update as decisions are made.*
